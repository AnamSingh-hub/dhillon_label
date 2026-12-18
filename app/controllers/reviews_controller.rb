class ReviewsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_product
  before_action :set_review, only: [ :update, :destroy ]

  def create
    @review = @product.reviews.new(review_params)
    @review.user = current_user

    if @review.save
      redirect_to product_path(@product), notice: "Review submitted successfully."
    else
      redirect_to product_path(@product), alert: @review.errors.full_messages.to_sentence
    end
  end

  def update
    if @review.update(review_params)
      redirect_to product_path(@product), notice: "Review updated successfully."
    else
      redirect_to product_path(@product), alert: @review.errors.full_messages.to_sentence
    end
  end

  def destroy
    @review.destroy
    redirect_to product_path(@product), notice: "Review deleted."
  end

  private

  def set_product
    @product = Product.find(params[:product_id])
  end

  def set_review
    @review = @product.reviews.find_by!(user: current_user)
  end

  def review_params
    params.require(:review).permit(:rating, :title, :comment)
  end
end
