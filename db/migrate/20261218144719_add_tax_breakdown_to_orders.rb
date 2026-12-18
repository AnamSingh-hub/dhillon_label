class AddTaxBreakdownToOrders < ActiveRecord::Migration[7.2]
  def change
    add_column :orders, :gst_rate, :decimal, precision: 5, scale: 4, default: 0
    add_column :orders, :pst_rate, :decimal, precision: 5, scale: 4, default: 0
    add_column :orders, :hst_rate, :decimal, precision: 5, scale: 4, default: 0

    add_column :orders, :gst_amount, :decimal, precision: 10, scale: 2, default: 0
    add_column :orders, :pst_amount, :decimal, precision: 10, scale: 2, default: 0
    add_column :orders, :hst_amount, :decimal, precision: 10, scale: 2, default: 0
  end
end
