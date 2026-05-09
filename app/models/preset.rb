class Preset < ApplicationRecord
  has_many :preset_tags, dependent: :destroy
  has_many :tags, through: :preset_tags
  has_many :categories, through: :tags
  has_many :category_colors, dependent: :destroy

  validates :name, presence: true
end
