
class Admin::ProductsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!
  before_action :set_product, only: [ :edit, :update, :destroy ]

  def index
    @products = Product.includes(:category).order(created_at: :desc)
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)

    if @product.save
      redirect_to admin_products_path, notice: "Product created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @product.update(product_params)
      redirect_to admin_products_path, notice: "Product updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @product.order_items.exists? || @product.wishlist_items.exists?
      redirect_to admin_products_path, alert: "Product is linked to existing records."
    else
      @product.destroy
      redirect_to admin_products_path, notice: "Product deleted successfully."
    end
  end

  private

  def set_product
    @product = Product.find(params[:id])
  end

  def product_params
  params.require(:product).permit(
    :name, :description, :price, :sku,
    :category_id, :image_path, :active, :image
  )
end
end
