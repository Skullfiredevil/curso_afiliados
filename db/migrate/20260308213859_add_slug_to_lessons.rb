class AddSlugToLessons < ActiveRecord::Migration[8.1]
  def change
    add_column :lessons, :slug, :string
  end
end
