class AddHasColorsToCategories < ActiveRecord::Migration[8.1]
  def change
    add_column :categories, :has_colors, :boolean, default: false, null: false
  end
end
