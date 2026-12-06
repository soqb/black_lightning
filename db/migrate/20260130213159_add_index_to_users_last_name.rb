class AddIndexToUsersLastName < ActiveRecord::Migration[8.1]
  def change
    add_index :users, :name
  end
end
