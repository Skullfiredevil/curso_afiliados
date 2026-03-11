class CreateLessonComments < ActiveRecord::Migration[8.1]
  def change
    create_table :lesson_comments do |t|
      t.references :user, null: false, foreign_key: true
      t.references :lesson, null: false, foreign_key: true
      t.references :review, null: false, foreign_key: true
      t.text :comment

      t.timestamps
    end
  end
end
