class AddCategoryToCourses < ActiveRecord::Migration[8.1]
  def change
    add_reference :courses, :category, null: false, foreign_key: true
  end
end
