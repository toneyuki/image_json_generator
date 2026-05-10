class AddUniqueToCategoryColors < ActiveRecord::Migration[8.1]
  def change
    add_index :category_colors,
              [ :preset_id, :category_id ],
              unique: true
  end
end
