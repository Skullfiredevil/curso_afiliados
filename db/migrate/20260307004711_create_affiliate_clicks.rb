class CreateAffiliateClicks < ActiveRecord::Migration[8.1]
  def change
    create_table :affiliate_clicks do |t|
      t.references :affiliate, null: false, foreign_key: true
      t.references :course, null: false, foreign_key: true
      t.string :ip_address
      t.string :user_agent

      t.timestamps
    end
  end
end
