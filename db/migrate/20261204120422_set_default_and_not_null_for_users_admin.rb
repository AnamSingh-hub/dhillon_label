class SetDefaultAndNotNullForUsersAdmin < ActiveRecord::Migration[7.2]
  def up
    change_column_default :users, :admin, false
    User.reset_column_information
    User.where(admin: nil).update_all(admin: false)
    change_column_null :users, :admin, false
  end

  def down
    change_column_null :users, :admin, true
    change_column_default :users, :admin, nil
  end
end
