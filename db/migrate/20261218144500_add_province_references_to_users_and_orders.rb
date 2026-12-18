class AddProvinceReferencesToUsersAndOrders < ActiveRecord::Migration[7.2]
  def change
    add_reference :users, :province, foreign_key: true
    add_reference :orders, :province, foreign_key: true
  end
end
