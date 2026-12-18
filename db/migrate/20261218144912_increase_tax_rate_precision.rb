class IncreaseTaxRatePrecision < ActiveRecord::Migration[7.2]
  def change
    [ :provinces, :orders ].each do |table|
      [ :gst_rate, :pst_rate, :hst_rate ].each do |column|
        change_column table, column, :decimal,
                      precision: 7, scale: 4, default: 0
      end
    end
  end
end
