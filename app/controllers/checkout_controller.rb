class CheckoutController < ApplicationController
  before_action :authenticate_user!

  def new
    @order = current_user.orders.new
    @cart_items = session[:cart] || {}
    redirect_to cart_path, alert: "Your cart is empty." if @cart_items.empty?
  end

  def create
    cart_items = session[:cart] || {}

    if cart_items.empty?
      redirect_to cart_path, alert: "Your cart is empty."
      return
    end

    @order = current_user.orders.new(order_params)
    @order.total = 0

    ActiveRecord::Base.transaction do
      @order.save!

      cart_items.each do |product_id, quantity|
        product = Product.find(product_id)
        quantity = quantity.to_i

        raise ActiveRecord::RecordInvalid.new(@order) unless product.active? && quantity.positive?

        @order.order_items.create!(
          product: product,
          quantity: quantity,
          unit_price: product.price
        )

        @order.total += product.price * quantity
      end

      @order.save!
    end

    session[:cart] = {}
    redirect_to checkout_path, notice: "Your order was placed successfully."
  rescue ActiveRecord::RecordInvalid, ActiveRecord::RecordNotFound
    @cart_items = session[:cart] || {}
    flash.now[:alert] = "We couldn't place your order. Please check your details and cart."
    render :new, status: :unprocessable_entity
  end

  def show
    @order = current_user.orders.includes(order_items: :product).order(created_at: :desc).first
    redirect_to root_path, alert: "No order found." unless @order
  end

  private

  def order_params
    params.require(:order).permit(
      :full_name, :email, :phone, :shipping_address,
      :city, :province, :postal_code
    )
  end
end