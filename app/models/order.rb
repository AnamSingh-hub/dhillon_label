
class Order < ApplicationRecord
  belongs_to :user

  has_many :order_items, dependent: :destroy

  validates :full_name, presence: true
  validates :email, presence: true
  validates :phone, presence: true
  validates :shipping_address, presence: true
  validates :city, presence: true
  validates :province, presence: true
  validates :postal_code, presence: true

  validates :status, presence: true
  validates :total, numericality: { greater_than_or_equal_to: 0 }

  before_validation :set_default_status, on: :create

  private

  def set_default_status
    self.status ||= "pending"
  end
end
