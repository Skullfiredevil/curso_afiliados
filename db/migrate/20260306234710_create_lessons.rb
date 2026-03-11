class CreateLessons < ActiveRecord::Migration[8.1]
  def change
    create_table :lessons do |t|
      t.string :title
      t.integer :position
      t.boolean :is_preview
      t.references :course_module, null: false, foreign_key: true

      t.timestamps
    end
  end
end
