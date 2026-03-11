class AddCodeToAffiliates < ActiveRecord::Migration[8.1]
  def change
    add_column :affiliates, :code, :string
  end
end
