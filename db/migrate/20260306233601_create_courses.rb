class CreateCourses < ActiveRecord::Migration[8.1]
  def change
    create_table :courses do |t|
      t.string :title
      t.text :description
      t.decimal :price, precision: 10, scale: 2
      t.references :instrutor, null: false, foreign_key: { to_table: :users }
      t.string :slug
      t.boolean :archived, default: false

      t.timestamps
    end
    add_index :courses, :slug, unique: true
  end
end
