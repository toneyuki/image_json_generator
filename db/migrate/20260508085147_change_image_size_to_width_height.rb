class ChangeImageSizeToWidthHeight < ActiveRecord::Migration[8.1]
  def change
    remove_column :generation_settings, :image_size, :string

    add_column :generation_settings, :image_width,  :integer
    add_column :generation_settings, :image_height, :integer
  end
end
