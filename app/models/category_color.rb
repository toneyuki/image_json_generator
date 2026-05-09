# app\models\category_color.rb

class CategoryColor < ApplicationRecord
  belongs_to :preset
  belongs_to :category

  validates :category_id, uniqueness: { scope: :preset_id }
end
