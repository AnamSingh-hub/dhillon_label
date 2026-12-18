
class User < ApplicationRecord
  has_many :wishlist_items, dependent: :destroy
  has_many :orders, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many :wishlisted_products, through: :wishlist_items, source: :product
  has_many :products, through: :order_items

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
end
