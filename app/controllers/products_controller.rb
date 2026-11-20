
class ProductsController < ApplicationController
  def index
    @products = Product.includes(:category).where(active: true)
    @categories = Category.all

    # Filter by category ID
    if params[:category_id].present?
      @products = @products.where(category_id: params[:category_id])
    end

    # Filter by category name
    if params[:category].present?
      @products = @products.joins(:category)
                           .where("categories.name ILIKE ?", params[:category])
    end

    # Search products by name or description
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
  @reviews = @product.reviews.includes(:user).order(created_at: :desc)
  @review = current_user ? @product.reviews.find_by(user: current_user) || @product.reviews.new : @product.reviews.new
end
end
