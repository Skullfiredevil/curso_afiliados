class AddNameAndBalanceToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :name, :string
    add_column :users, :balance, :decimal, precision: 10, scale: 2, default: 50.00
  end
end
