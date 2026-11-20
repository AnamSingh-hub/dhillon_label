class Product < ApplicationRecord
  belongs_to :category

  validates :name, presence: true
  validates :price, numericality: { greater_than: 0 }
  validates :sku, presence: true, uniqueness: true
end