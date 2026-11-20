class User < ApplicationRecord
  has_many :wishlist_items, dependent: :destroy

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
end