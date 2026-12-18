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
  validates :subtotal, numericality: { greater_than_or_equal_to: 0 }
  validates :tax_amount, numericality: { greater_than_or_equal_to: 0 }
  validates :total, numericality: { greater_than_or_equal_to: 0 }

  before_validation :set_default_status, on: :create

  def calculate_totals!
    self.subtotal = order_items.sum do |item|
      item.unit_price * item.quantity
    end

    # Manitoba GST (5%) + PST (7%) = 12%
    self.tax_amount = (subtotal * 0.12).round(2)
    self.total = subtotal + tax_amount

    save!
  end

  private

  def set_default_status
    self.status ||= "pending"
  end
end
