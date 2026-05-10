class EditorsController < ApplicationController
  def show
    @categories =  Category.includes(:tags)

    @selected_category =
      Category.find_by(name: params[:selected_category]) || @categories.first

    @tags = @selected_category.tags

    # https://docs.ruby-lang.org/ja/latest/method/Array/i/to_h.html
    # タグのname - id・display_nameのマップ（JSで使用）
    @tag_all_map = Tag.all.to_h do |tag|
      [ tag.name, {
        id: tag.id,
        display_name: tag.display_name
        }
      ]
    end

    # カテゴリのname - id・display_name・image_colorのマップ（JSで使用）
    @category_all_map = Category.all.to_h do |category|
      [ category.name, {
        id: category.id,
        display_name: category.display_name,
        image_color: category.image_color
        }
      ]
    end

    # 各カテゴリと紐づくタグのハッシュ
    @category_tag_list = {}
    @categories.each do |category|
      @category_tag_list[category.name] = category.tags.map(&:name)
    end

    # プリセットの保存データ（タグと紐づくカテゴリをJSに渡す）
    @preset = Preset.includes(tags: :category).find_by(id: params[:preset_id])
    @preset_data = {
      id: @preset&.id,
      name: @preset&.name,
      tag_ids: @preset ? @preset.tags.map(&:id) : [],
      tags: @preset ? @preset.tags.map do |tag|
        {
          id: tag.id,
          name: tag.name,
          display_name: tag.display_name,
          category_name: tag.category.name
        }
      end : [] ,
      category_colors:
        @preset&.category_colors&.each_with_object({}) do |color, hash|
          hash[color.category.name] = {
            main: color.main_color,
            sub: color.sub_color,
            accent: color.accent_color
          }.compact
      end || {}
    }

    # 「設定」画面のプロンプトや画像サイズを得るための情報
    @generation_setting = GenerationSetting.first_or_create!(
      prompt: "このJSONのcharacter_dataとgeneration_settingsを参照して、指定されたキャラクターアイコン画像を生成してください。",
      image_width: 48,
      image_height: 48
    )
  end
end
