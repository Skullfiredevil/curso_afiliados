class CreateAffiliateSales < ActiveRecord::Migration[8.1]
  def change
    create_table :affiliate_sales do |t|
      t.references :affiliate, null: false, foreign_key: true
      t.references :course, null: false, foreign_key: true
      t.references :enrollment, null: false, foreign_key: true
      t.decimal :commission

      t.timestamps
    end
  end
end
