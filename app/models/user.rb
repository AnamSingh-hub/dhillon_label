class User < ApplicationRecord
  belongs_to :province_record, class_name: "Province",
                             foreign_key: "province_id",
                             optional: true
  has_many :wishlist_items, dependent: :destroy
  has_many :orders, dependent: :destroy
  has_many :order_items, through: :orders
  has_many :reviews, dependent: :destroy
  has_many :wishlisted_products, through: :wishlist_items, source: :product
  has_many :products, through: :order_items

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
end
