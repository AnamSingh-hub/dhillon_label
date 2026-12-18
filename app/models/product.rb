class Product < ApplicationRecord
  belongs_to :category

  has_many :wishlist_items, dependent: :destroy
  has_many :order_items, dependent: :destroy
  has_many :reviews, dependent: :destroy

  validates :name, presence: true
  validates :price, numericality: { greater_than: 0 }
  validates :sku, presence: true, uniqueness: true
  has_one_attached :image
end