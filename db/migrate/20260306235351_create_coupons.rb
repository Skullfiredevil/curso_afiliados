class CreateCoupons < ActiveRecord::Migration[8.1]
  def change
    create_table :coupons do |t|
      t.string :code
      t.string :discount_type
      t.decimal :discount_value
      t.decimal :minimum_amount
      t.integer :usage_limit
      t.integer :used_count
      t.datetime :expires_at
      t.boolean :active

      t.timestamps
    end
    add_index :coupons, :code, unique: true
  end
end
