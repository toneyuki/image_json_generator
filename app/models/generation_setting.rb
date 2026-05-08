# app/models/generation_setting.rb

class GenerationSetting < ApplicationRecord
  validate :single_row_only

  IMAGE_SIZE_OPTIONS = [ 32, 48, 64, 128, 256, 512 ].freeze

  validates :image_width,
    inclusion: { in: IMAGE_SIZE_OPTIONS }

  validates :image_height,
    inclusion: { in: IMAGE_SIZE_OPTIONS }

  def image_size
    "#{image_width}x#{image_height}"
  end

  private

  def single_row_only
    return unless GenerationSetting.exists? && new_record?
    errors.add(:base, "設定は1件のみ可能です")
  end

  def generation_setting_params
    params.require(:generation_setting)
          .permit(
            :prompt,
            :image_width,
            :image_height
          )
  end
end
