class ProductsController < ApplicationController
  def index
    @products = Product.includes(:category).where(active: true)
    @categories = Category.all

    if params[:category_id].present?
      @products = @products.where(category_id: params[:category_id])
    end
  end

  def show
    @product = Product.find(params[:id])
  end
end