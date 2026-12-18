class AddTaxAndPaymentFieldsToOrders < ActiveRecord::Migration[7.2]
  def change
    add_column :orders, :subtotal, :decimal, precision: 10, scale: 2, default: 0.0, null: false
    add_column :orders, :tax_amount, :decimal, precision: 10, scale: 2, default: 0.0, null: false
    add_column :orders, :stripe_checkout_session_id, :string
    add_column :orders, :paid_at, :datetime
  end
end
