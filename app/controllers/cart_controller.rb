
class CartController < ApplicationController
  def show
    @cart_items = cart_products
    @total = calculate_total
  end

  def add
    product = Product.find(params[:product_id])
    session[:cart] ||= {}
    session[:cart][product.id.to_s] ||= 0
    session[:cart][product.id.to_s] += 1

    redirect_to cart_path, notice: "#{product.name} added to your cart."
  end

  def update
    product_id = params[:product_id].to_s
    quantity = params[:quantity].to_i

    if quantity <= 0
      session[:cart]&.delete(product_id)
    elsif Product.exists?(id: product_id)
      session[:cart] ||= {}
      session[:cart][product_id] = quantity
    end

    redirect_to cart_path, notice: "Cart updated."
  end

  def remove
    session[:cart]&.delete(params[:product_id].to_s)
    redirect_to cart_path, notice: "Product removed from cart."
  end

  private

  def cart_products
    cart = session[:cart] || {}

    Product.where(id: cart.keys).map do |product|
      {
        product: product,
        quantity: cart[product.id.to_s].to_i
      }
    end
  end

  def calculate_total
    cart_products.sum do |item|
      item[:product].price * item[:quantity]
    end
  end
end
