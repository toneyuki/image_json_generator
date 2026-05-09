class CreateCategoryColors < ActiveRecord::Migration[8.1]
  def change
    create_table :category_colors do |t|
      t.references :preset, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true
      t.string :main_color
      t.string :sub_color
      t.string :accent_color

      t.timestamps
    end
  end
end
