class PresetsController < ApplicationController
  def index
    @presets = Preset.all
  end

  def create
    preset = Preset.new(preset_params)

    if preset.save
      render json: {
        id: preset.id,
        name: preset.name,
        message: "プリセットを保存しました"
      }, status: :created
    else
      render json: {
        errors: preset.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  def update
    preset = Preset.find(params[:id])

    if preset.update(preset_params)
      render json: {
        message: "プリセットを更新しました"
      }, status: :ok
    else
      render json: {
        errors: preset.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  def duplicate
    org_preset = Preset.find(params[:id])

    new_preset = Preset.create!(
      name: "#{org_preset.name} のコピー",
      description: org_preset.description
    )

    new_preset.tags = org_preset.tags

    head :created
  end

  def destroy
    @preset = Preset.find(params[:id])
    @preset.destroy

    head :ok
  end

  private

  def preset_params
    params.require(:preset).permit(:name, :description, tag_ids: [])
  end

  def save_category_colors!(preset, category_colors)
    category_colors.each do |category_name, colors|
      category = Category.find_by!(name: category_name)

      category_color = preset.category_colors.find_or_initialize_by(category:)

      category_color.main_color = colors["main"]
      category_color.sub_color = colors["sub"]
      category_color.accent_color = colors["accent"]

      category_color.save!
    end
  end
end
