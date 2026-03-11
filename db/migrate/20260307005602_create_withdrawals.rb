class CreateWithdrawals < ActiveRecord::Migration[8.1]
  def change
    create_table :withdrawals do |t|
      t.references :affiliate, null: false, foreign_key: true
      t.decimal :amount
      t.string :status
      t.text :notes
      t.references :processed_by, null: true, foreign_key: { to_table: :users }
      t.datetime :processed_at

      t.timestamps
    end
  end
end
