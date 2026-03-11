class CreateAffiliates < ActiveRecord::Migration[8.1]
  def change
    create_table :affiliates do |t|
      t.references :user, null: false, foreign_key: true
      t.decimal :commission_rate
      t.decimal :balance

      t.timestamps
    end
  end
end
