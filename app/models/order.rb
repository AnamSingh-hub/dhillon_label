class Order < ApplicationRecord
  belongs_to :user
  belongs_to :province_record, class_name: "Province",
                               foreign_key: "province_id",
                               optional: true

  has_many :order_items, dependent: :destroy

  validates :full_name, :email, :phone, :shipping_address,
            :city, :province, :postal_code, :status, presence: true

  validates :subtotal, :tax_amount, :total,
            numericality: { greater_than_or_equal_to: 0 }

  before_validation :set_default_status, on: :create

  def calculate_totals!
    self.subtotal = order_items.sum do |item|
      item.unit_price * item.quantity
    end

    selected_province = province_record || Province.find_by(name: province)

    raise "Please select a valid province." unless selected_province

    self.gst_rate = selected_province.gst_rate
    self.pst_rate = selected_province.pst_rate
    self.hst_rate = selected_province.hst_rate

    self.gst_amount = (subtotal * gst_rate / 100).round(2)
    self.pst_amount = (subtotal * pst_rate / 100).round(2)
    self.hst_amount = (subtotal * hst_rate / 100).round(2)

    self.tax_amount = gst_amount + pst_amount + hst_amount
    self.total = subtotal + tax_amount

    save!
  end

  private

  def set_default_status
    self.status ||= "pending"
  end
end