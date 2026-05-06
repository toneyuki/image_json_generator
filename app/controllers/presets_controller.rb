class PresetsController < ApplicationController
  def index
    @presets = Preset.all
  end

  def create
    preset = Preset.new(preset_params)

    if preset.save
      preset.tag_ids = params[:preset][:tag_ids] || []

      render json: {
        id: preset.id,
        name: preset.name,
        message: "プリセットを保存しました"
      }

    else
      render json: {
        errors: preset.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  private

  def preset_params
    params.require(:preset).permit(:name, :memo)
  end
end
