class GenerationSettingsController < ApplicationController
  def edit
    @generation_setting = GenerationSetting.first
  end

  def update
    @generation_setting = GenerationSetting.first

    if @generation_setting.update(generation_setting_params)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def generation_setting_params
    params.require(:generation_setting).permit(:prompt, :image_width, :image_height)
  end
end
