class IncreaseQuebecTaxRatePrecision < ActiveRecord::Migration[7.2]
  def change
    change_column :provinces, :gst_rate, :decimal, precision: 8, scale: 5
    change_column :provinces, :pst_rate, :decimal, precision: 8, scale: 5
    change_column :provinces, :hst_rate, :decimal, precision: 8, scale: 5

    change_column :orders, :gst_rate, :decimal, precision: 8, scale: 5
    change_column :orders, :pst_rate, :decimal, precision: 8, scale: 5
    change_column :orders, :hst_rate, :decimal, precision: 8, scale: 5
  end
end
