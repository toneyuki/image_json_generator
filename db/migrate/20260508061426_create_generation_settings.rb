class CreateGenerationSettings < ActiveRecord::Migration[8.1]
  def change
    create_table :generation_settings do |t|
      t.text :prompt, null: false
      t.string :image_size, null: false

      t.timestamps
    end
  end
end
