
class ProductsController < ApplicationController
  def index
    @products = Product.includes(:category).where(active: true)
    @categories = Category.all

    if params[:category_id].present?
      @products = @products.where(category_id: params[:category_id])
    end

    if params[:search].present?
      search_term = "%#{Product.sanitize_sql_like(params[:search].strip)}%"

      @products = @products.where(
        "products.name ILIKE :term OR products.description ILIKE :term",
        term: search_term
      )
    end
  end

  def show
    @product = Product.find(params[:id])
  end
end
