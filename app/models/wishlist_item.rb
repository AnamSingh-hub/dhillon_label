class WishlistItem < ApplicationRecord
  belongs_to :user
  belongs_to :product

  validates :user_id, presence: true
  validates :product_id, presence: true
  validates :product_id, uniqueness: {
    scope: :user_id,
    message: "is already in your wishlist"
  }
end
