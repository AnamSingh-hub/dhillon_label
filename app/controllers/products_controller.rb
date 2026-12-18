class ProductsController < ApplicationController
  def index
    @products = Product.includes(:category).where(active: true)
    @categories = Category.all

    if params[:category_id].present?
      @products = @products.where(category_id: params[:category_id])
    end

    if params[:category].present?
      @products = @products.joins(:category)
                           .where("categories.name ILIKE ?", params[:category])
    end

    if params[:search].present?
      search_term = "%#{Product.sanitize_sql_like(params[:search].strip)}%"

      @products = @products.where(
        "products.name ILIKE :term OR products.description ILIKE :term",
        term: search_term
      )
    end

    case params[:filter]
    when "new_arrivals"
      @products = @products.order(created_at: :desc)
    when "recently_updated"
      @products = @products.order(updated_at: :desc)
    else
      @products = @products.order(:id)
    end

    @products = @products.page(params[:page]).per(12)
  end

  def show
    @product = Product.find(params[:id])
    @reviews = @product.reviews.includes(:user).order(created_at: :desc)
    @average_rating = @reviews.average(:rating)

    @review = current_user ?
      @product.reviews.find_by(user: current_user) || @product.reviews.new :
      @product.reviews.new
  end
end
