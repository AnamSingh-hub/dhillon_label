class Review < ApplicationRecord
  belongs_to :user
  belongs_to :product

  validates :rating, inclusion: { in: 1..5 }
  validates :title, presence: true, length: { maximum: 100 }
  validates :comment, length: { maximum: 1000 }

  validates :user_id, uniqueness: { scope: :product_id }
end
