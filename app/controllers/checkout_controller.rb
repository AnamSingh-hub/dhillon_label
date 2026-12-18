require "stripe"

class CheckoutController < ApplicationController
  before_action :authenticate_user!

  def new
    @provinces = Province.order(:name)

    @order = current_user.orders.new(
      full_name: [ current_user.first_name, current_user.last_name ].compact.join(" "),
      email: current_user.email,
      phone: current_user.phone,
      shipping_address: current_user.address_line,
      city: current_user.city,
      province: current_user.province,
      province_id: current_user.province_id,
      postal_code: current_user.postal_code
    )

    @cart_items = session[:cart] || {}

    if @cart_items.empty? && params[:payment_cancelled].blank?
      redirect_to cart_path, alert: "Your cart is empty."
      return
    end

    if params[:payment_cancelled].present?
      flash.now[:alert] = "Payment was cancelled. Your cart is still available."
    end
  end

  def create
    cart_items = session[:cart] || {}

    if cart_items.empty?
      redirect_to cart_path, alert: "Your cart is empty."
      return
    end

    @provinces = Province.order(:name)
    @order = current_user.orders.new(order_params)

    selected_province = Province.find(@order.province_id)
    @order.province = selected_province.name

    ActiveRecord::Base.transaction do
      @order.save!

      cart_items.each do |product_id, quantity|
        product = Product.find(product_id)
        quantity = quantity.to_i

        unless product.active? && quantity.positive?
          raise ActiveRecord::RecordInvalid.new(@order)
        end

        @order.order_items.create!(
          product: product,
          quantity: quantity,
          unit_price: product.price
        )
      end

      @order.calculate_totals!

      current_user.update!(
        address_line: @order.shipping_address,
        city: @order.city,
        province: selected_province.name,
        province_id: selected_province.id,
        postal_code: @order.postal_code,
        phone: @order.phone
      )
    end

    stripe_session = Stripe::Checkout::Session.create(
      {
        mode: "payment",
        payment_method_types: [ "card" ],
        line_items: [
          {
            price_data: {
              currency: "cad",
              product_data: {
                name: "Dhillon Label Order ##{@order.id}",
                description: "Order subtotal and applicable GST, PST or HST"
              },
              unit_amount: (@order.total * 100).round
            },
            quantity: 1
          }
        ],
        metadata: {
          order_id: @order.id.to_s,
          user_id: current_user.id.to_s
        },
        success_url: "#{request.base_url}#{checkout_path}?session_id={CHECKOUT_SESSION_ID}",
        cancel_url: "#{request.base_url}#{new_checkout_path}?payment_cancelled=true"
      }
    )

    @order.update!(stripe_checkout_session_id: stripe_session.id)

    redirect_to stripe_session.url, allow_other_host: true

  rescue ActiveRecord::RecordInvalid, ActiveRecord::RecordNotFound
    @cart_items = session[:cart] || {}
    flash.now[:alert] = "We couldn't create your order. Please check your details and province."
    render :new, status: :unprocessable_entity

  rescue Stripe::StripeError => e
    Rails.logger.error("Stripe Checkout error: #{e.message}")
    @cart_items = session[:cart] || {}
    flash.now[:alert] = "We couldn't start payment. Please try again."
    render :new, status: :unprocessable_entity
  end

  def show
    stripe_session_id = params[:session_id]

    if stripe_session_id.blank?
      redirect_to root_path, alert: "No payment session was provided."
      return
    end

    @order = current_user.orders
      .includes(order_items: :product)
      .find_by(stripe_checkout_session_id: stripe_session_id)

    unless @order
      redirect_to root_path, alert: "Order not found."
      return
    end

    if @order.status == "paid"
      session[:cart] = {}
      flash.now[:notice] = "Your payment was successful. Thank you for shopping with Dhillon Label!"
    else
      flash.now[:notice] = "Payment is being confirmed. Your order is currently #{@order.status}."
    end
  end

  private

  def order_params
    params.require(:order).permit(
      :full_name,
      :email,
      :phone,
      :shipping_address,
      :city,
      :province_id,
      :postal_code
    )
  end
end
