class WishlistItemsController < ApplicationController
  before_action :authenticate_user!

  def index
    @wishlist_items = current_user.wishlist_items.includes(product: :category)
  end

  def create
    product = Product.find(params[:product_id])

    current_user.wishlist_items.find_or_create_by(product: product)

    redirect_to wishlist_items_path, notice: "Product added to your wishlist."
  end

  def destroy
    wishlist_item = current_user.wishlist_items.find(params[:id])
    wishlist_item.destroy

    redirect_to wishlist_items_path, notice: "Product removed from your wishlist."
  end
end
