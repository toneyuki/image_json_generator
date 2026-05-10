# db\seeds.rb
# 設定画面
GenerationSetting.find_or_create_by!(id: 1) do |setting|
  setting.prompt = "このJSONのcharacter_dataとgeneration_settingsを参照して、指定されたキャラクターアイコン画像を生成してください。"
  setting.image_width  = 48
  setting.image_height = 48
end

# 【カテゴリ・タグ】カラーパレット（カテゴリ用）
COLORS = {
  pal_pink:    "#ff6b9d",
  pal_blue:    "#74b9ff",
  pal_orange:  "#ffa94d",
  pal_amber:   "#ffe066",
  pal_purple:  "#b197fc",
  pal_cyan:    "#56cfc5",
  pal_indigo:  "#748ffc",
  pal_gold:    "#ffd43b",
  pal_teal:    "#4ecdc4",
  pal_magenta: "#f06595",
  pal_slate:   "#adb5bd",
  pal_green:   "#69db7c",
  pal_dark:    "#495057"
}

character = Category.find_or_initialize_by(name: "character") do |c|
  c.display_name = "キャラクター"
  c.image_color = COLORS[:pal_pink]
  c.save!
end

role = Category.find_or_initialize_by(name: "role") do |c|
  c.display_name = "役割・職業"
  c.image_color = COLORS[:pal_blue]
  c.save!
end

personality = Category.find_or_initialize_by(name: "personality") do |c|
  c.display_name = "性格"
  c.image_color = COLORS[:pal_orange]
  c.save!
end

expression_pose = Category.find_or_initialize_by(name: "expression_pose") do |c|
  c.display_name = "表情・ポーズ"
  c.image_color = COLORS[:pal_amber]
  c.save!
end

hair = Category.find_or_initialize_by(name: "hair") do |c|
  c.display_name = "髪型"
  c.image_color = COLORS[:pal_purple]
  c.has_colors = true
  c.save!
end

eyes = Category.find_or_initialize_by(name: "eyes") do |c|
  c.display_name = "目"
  c.image_color = COLORS[:pal_cyan]
  c.has_colors = true
  c.save!
end

outfit = Category.find_or_initialize_by(name: "outfit") do |c|
  c.display_name = "服装"
  c.image_color = COLORS[:pal_indigo]
  c.has_colors = true
  c.save!
end

accessory = Category.find_or_initialize_by(name: "accessory") do |c|
  c.display_name = "アクセサリー"
  c.image_color = COLORS[:pal_gold]
  c.has_colors = true
  c.save!
end

background = Category.find_or_initialize_by(name: "background") do |c|
  c.display_name = "背景"
  c.image_color = COLORS[:pal_teal]
  c.has_colors = true
  c.save!
end

style = Category.find_or_initialize_by(name: "style") do |c|
  c.display_name = "スタイル"
  c.image_color = COLORS[:pal_magenta]
  c.save!
end

rendering = Category.find_or_initialize_by(name: "rendering") do |c|
  c.display_name = "描画表現"
  c.image_color = COLORS[:pal_slate]
  c.save!
end

composition = Category.find_or_initialize_by(name: "composition") do |c|
  c.display_name = "構図"
  c.image_color = COLORS[:pal_green]
  c.save!
end

negative = Category.find_or_initialize_by(name: "negative") do |c|
  c.display_name = "除外"
  c.image_color = COLORS[:pal_dark]
  c.save!
end

#

CHARACTER_DEFAULT_DATA = [
  { name: "girl",               display_name: "女の子" },
  { name: "boy",                display_name: "男の子" },
  { name: "female",             display_name: "女性" },
  { name: "male",               display_name: "男性" },
  { name: "androgynous",        display_name: "中性的" },
  { name: "animal_ears",        display_name: "ケモミミ" },
  { name: "cat_ears",           display_name: "猫耳" },
  { name: "fox_ears",           display_name: "狐耳" },
  { name: "android_character",  display_name: "アンドロイド" },
  { name: "elf_character",      display_name: "エルフ" }
]

CHARACTER_DEFAULT_DATA.each do |d|
  character.tags.find_or_initialize_by(name: d[:name]) do |tag|
    tag.display_name = d[:display_name]
    tag.save!
  end
end

ROLE_DEFAULT_DATA = [
  { name: "high_school_student", display_name: "高校生" },
  { name: "middle_school_student", display_name: "中学生" },
  { name: "college_student", display_name: "大学生" },
  { name: "office_worker", display_name: "会社員" },
  { name: "teacher", display_name: "先生" },
  { name: "idol", display_name: "アイドル" },
  { name: "vtuber", display_name: "VTuber" },
  { name: "maid", display_name: "メイド" },
  { name: "adventurer", display_name: "冒険者" },
  { name: "knight", display_name: "騎士" },
  { name: "wizard", display_name: "魔法使い" },
  { name: "ninja", display_name: "忍者" },
  { name: "detective", display_name: "探偵" },
  { name: "police_officer", display_name: "警察官" },
  { name: "nurse", display_name: "看護師" },
  { name: "athlete", display_name: "アスリート" },
  { name: "gamer", display_name: "ゲーマー" },
  { name: "mechanic", display_name: "メカニック" }
]

ROLE_DEFAULT_DATA.each do |d|
  role.tags.find_or_initialize_by(name: d[:name]) do |tag|
    tag.display_name = d[:display_name]
    tag.save!
  end
end

PERSONALITY_DEFAULT_DATA = [
  { name: "cheerful", display_name: "元気" },
  { name: "mysterious", display_name: "ミステリアス" },
  { name: "energetic", display_name: "活発" },
  { name: "calm", display_name: "落ち着いた" },
  { name: "brave", display_name: "勇敢" },
  { name: "shy", display_name: "内気" },
  { name: "confident", display_name: "自信家" },
  { name: "playful", display_name: "いたずら好き" },
  { name: "serious", display_name: "真面目" },
  { name: "kind", display_name: "優しい" },
  { name: "mischievous", display_name: "やんちゃ" },
  { name: "gentle", display_name: "穏やか" },
  { name: "happy", display_name: "幸せ" }
]

PERSONALITY_DEFAULT_DATA.each do |d|
  personality.tags.find_or_initialize_by(name: d[:name]) do |tag|
    tag.display_name = d[:display_name]
    tag.save!
  end
end

EXPRESSION_POSE_DEFAULT_DATA = [
  { name: "smiling", display_name: "笑顔" },
  { name: "winking", display_name: "ウィンク" },
  { name: "peace_sign", display_name: "ピースサイン" },
  { name: "pointing", display_name: "指差し" },
  { name: "saluting", display_name: "敬礼" },
  { name: "embarrassed", display_name: "照れ顔" },
  { name: "laughing", display_name: "笑い" },
  { name: "surprised", display_name: "驚き" },
  { name: "thinking", display_name: "考え中" },
  { name: "crossed_arms", display_name: "腕組み" },
  { name: "waving", display_name: "手を振る" },
  { name: "hands_on_hips", display_name: "腰に手を当てる" },
  { name: "determined", display_name: "決意に満ちた顔" },
  { name: "sleepy", display_name: "眠たげな" },
  { name: "doya", display_name: "ドヤ顔" },
  { name: "open_mouth", display_name: "開いた口" },
  { name: "expressive_face", display_name: "豊かな表情" },
  { name: "blush", display_name: "チーク" }
]

EXPRESSION_POSE_DEFAULT_DATA.each do |d|
  expression_pose.tags.find_or_initialize_by(name: d[:name]) do |tag|
    tag.display_name = d[:display_name]
    tag.save!
  end
end

HAIR_DEFAULT_DATA = [
  { name: "long_hair", display_name: "ロング" },
  { name: "short_hair", display_name: "ショート" },
  { name: "ponytail", display_name: "ポニーテール" },
  { name: "bob_cut", display_name: "ボブカット" },
  { name: "twin_tails", display_name: "ツインテール" },
  { name: "braids", display_name: "三つ編み" },
  { name: "side_tail", display_name: "サイドテール" },
  { name: "bun", display_name: "お団子" },
  { name: "pixie_cut", display_name: "ベリーショート" },
  { name: "undercut", display_name: "刈り上げ" },
  { name: "curly_hair", display_name: "くせ毛" },
  { name: "straight_hair", display_name: "ストレートヘア" },
  { name: "messy_hair", display_name: "無造作ヘア" },
  { name: "ahoge", display_name: "アホ毛" },
  { name: "antenna_hair", display_name: "触覚ヘア" },
  { name: "hair_shine", display_name: "髪のツヤ"}
]

HAIR_DEFAULT_DATA.each do |d|
  hair.tags.find_or_initialize_by(name: d[:name]) do |tag|
    tag.display_name = d[:display_name]
    tag.save!
  end
end

EYES_DEFAULT_DATA = [
  { name: "sharp", display_name: "つり目" },
  { name: "large", display_name: "大きな目" },
  { name: "round", display_name: "丸め" },
  { name: "sleepy", display_name: "眠たげ" },
  { name: "droopy_eyes", display_name: "たれ目" },
  { name: "slanted_eyes", display_name: "ジト目" },
  { name: "heart_eyes", display_name: "ハート目" },
  { name: "star_eyes", display_name: "星" },
  { name: "gradient_eyes", display_name: "グラデーション" },
  { name: "heterochromia", display_name: "オッドアイ" },
  { name: "vertical_pupils", display_name: "猫目" },
  { name: "dilated_pupils", display_name: "瞳孔が開いた目" },
  { name: "impressive_eyes", display_name: "印象的な瞳" }
]

EYES_DEFAULT_DATA.each do |d|
  eyes.tags.find_or_initialize_by(name: d[:name]) do |tag|
    tag.display_name = d[:display_name]
    tag.save!
  end
end

OUTFIT_DEFAULT_DATA = [
  { name: "sailor_uniform", display_name: "セーラー服" },
  { name: "hoodie", display_name: "パーカー" },
  { name: "fantasy_armor", display_name: "ファンタジー鎧" },
  { name: "track_suit", display_name: "ジャージ" },
  { name: "suit_and_tie", display_name: "スーツ" },
  { name: "tie", display_name: "ネクタイ" },
  { name: "trench_coat", display_name: "トレンチコート" },
  { name: "maid_outfit", display_name: "メイド服" },
  { name: "kimono", display_name: "着物" },
  { name: "cyberpunk_jacket", display_name: "サイバーパンクジャケット" },
  { name: "oversized_shirt", display_name: "オーバーサイズシャツ" },
  { name: "cloak", display_name: "マント" },
  { name: "street_wear", display_name: "ストリートウェア" }
]

OUTFIT_DEFAULT_DATA.each do |d|
  outfit.tags.find_or_initialize_by(name: d[:name]) do |tag|
    tag.display_name = d[:display_name]
    tag.save!
  end
end

ACCESSORY_DEFAULT_DATA = [
  { name: "headphones", display_name: "ヘッドホン" },
  { name: "glasses", display_name: "メガネ" },
  { name: "ribbon", display_name: "リボン" },
  { name: "hairpin", display_name: "ヘアピン" },
  { name: "cat_ears", display_name: "ケモ耳（猫耳）" },
  { name: "halo", display_name: "天使の輪" },
  { name: "choker", display_name: "チョーカー" },
  { name: "piercings", display_name: "ピアス" },
  { name: "beret", display_name: "ベレー帽" },
  { name: "eye_patch", display_name: "眼帯" },
  { name: "scarf", display_name: "マフラー・スカーフ" },
  { name: "horn", display_name: "角" },
  { name: "mask", display_name: "マスク" }
]

ACCESSORY_DEFAULT_DATA.each do |d|
  accessory.tags.find_or_initialize_by(name: d[:name]) do |tag|
    tag.display_name = d[:display_name]
    tag.save!
  end
end

BACKGROUND_DEFAULT_DATA = [
  { name: "simple_background", display_name: "シンプル背景" },
  { name: "transparent_background", display_name: "透過背景" },
  { name: "pixel_sky", display_name: "ドット絵の空" },
  { name: "retro_room", display_name: "レトロな部屋" },
  { name: "night_city", display_name: "夜の街" },
  { name: "cyber_space", display_name: "サイバー空間" },
  { name: "forest_background", display_name: "森背景" },
  { name: "fantasy_castle", display_name: "ファンタジー城" },
  { name: "classroom", display_name: "教室" },
  { name: "bedroom", display_name: "部屋" },
  { name: "street_background", display_name: "街並み" },
  { name: "sunset_background", display_name: "夕焼け背景" },
  { name: "space_background", display_name: "宇宙背景" },
  { name: "magic_circle", display_name: "魔法陣背景" },
  { name: "neon_background", display_name: "ネオン背景" }
]

BACKGROUND_DEFAULT_DATA.each do |d|
  background.tags.find_or_initialize_by(name: d[:name]) do |tag|
    tag.display_name = d[:display_name]
    tag.save!
  end
end

STYLE_DEFAULT_DATA = [
  { name: "pixel_art", display_name: "ピクセルアート" },
  { name: "chibi_style", display_name: "ちびキャラ風" },
  { name: "game_icon", display_name: "ゲームアイコン風" },
  { name: "retro_game_style", display_name: "レトロゲーム風" },
  { name: "icon", display_name: "アイコン風" },
  { name: "16bit_aesthetic", display_name: "16bit風" },
  { name: "anime_style", display_name: "アニメ風" },
  { name: "modern_pixel_art", display_name: "モダンピクセルアート" },
  { name: "low_resolution_style", display_name: "低解像度風" },
  { name: "game_sprite_style", display_name: "ゲームスプライト風" },
  { name: "jrpg_style", display_name: "JRPG風" },
  { name: "fantasy_rpg_style", display_name: "ファンタジーRPG風" },
  { name: "isometric_style", display_name: "アイソメトリック風" },
  { name: "isometric_pixel_art", display_name: "アイソメ風ドット絵" },
  { name: "pixel_outline_only", display_name: "輪郭線重視" },
  { name: "cute_style", display_name: "かわいい系" },
  { name: "cool_style", display_name: "クール系" },
  { name: "dark_fantasy_style", display_name: "ダークファンタジー風" },
  { name: "mobile_game_style", display_name: "ソシャゲ風" },
  { name: "handheld_game_style", display_name: "携帯ゲーム風" },
  { name: "classic_arcade_style", display_name: "アーケードゲーム風" },
  { name: "fantasy_pixel_style", display_name: "ファンタジードット風" },
  { name: "cyberpunk_style", display_name: "サイバーパンク風" },
  { name: "high_detail_pixel_art", display_name: "高密度ドット絵"}
]

STYLE_DEFAULT_DATA.each do |d|
  style.tags.find_or_initialize_by(name: d[:name]) do |tag|
    tag.display_name = d[:display_name]
    tag.save!
  end
end

RENDERING_DEFAULT_DATA = [
  { name: "simple_shading", display_name: "シンプル陰影" },
  { name: "flat_shading", display_name: "フラット塗り" },
  { name: "minimal_shading", display_name: "最小限の陰影" },
  { name: "limited_colors", display_name: "限定色数" },
  { name: "low_color_palette", display_name: "少ないカラーパレット" },
  { name: "sharp_pixels", display_name: "シャープなピクセル" },
  { name: "clean_pixel_edges", display_name: "綺麗なピクセル境界" },
  { name: "no_anti_aliasing", display_name: "アンチエイリアスなし" },
  { name: "1px_outline", display_name: "1pxアウトライン" },
  { name: "bold_outline", display_name: "太めの輪郭線" },
  { name: "high_contrast", display_name: "高コントラスト" },
  { name: "simple_lighting", display_name: "シンプルなライティング" },
  { name: "minimal_detail", display_name: "ディテール控えめ" },
  { name: "pixel_perfect", display_name: "ピクセルパーフェクト" },
  { name: "crispy_edges", display_name: "くっきりした輪郭" },
  { name: "soft_shading", display_name: "やわらかめの陰影" },
  { name: "subtle_gradient_shading", display_name: "なめらか色変化" },
  { name: "clean_lineart", display_name: "きれいな線" },
  { name: "vibrant_colors", display_name: "鮮やかな配色" },
]

RENDERING_DEFAULT_DATA.each do |d|
  rendering.tags.find_or_initialize_by(name: d[:name]) do |tag|
    tag.display_name = d[:display_name]
    tag.save!
  end
end

COMPOSITION_DEFAULT_DATA = [
  { name: "centered", display_name: "中央配置" },
  { name: "head_and_shoulders", display_name: "バストアップ" },
  { name: "icon_composition", display_name: "アイコン構図" },
  { name: "front_view", display_name: "正面構図" },
  { name: "symmetrical_composition", display_name: "左右対称構図" },
  { name: "close_up", display_name: "クローズアップ" },
  { name: "upper_body", display_name: "上半身構図" },
  { name: "full_body", display_name: "全身構図" },
  { name: "portrait_composition", display_name: "ポートレート構図" },
  { name: "dynamic_angle", display_name: "ダイナミック構図" },
  { name: "looking_at_viewer", display_name: "視線あり" },
  { name: "side_view", display_name: "横向き構図" },
  { name: "three_quarter_view", display_name: "斜め向き構図" },
  { name: "face_focus", display_name: "顔中心構図" },
  { name: "simple_background_focus", display_name: "背景控えめ構図" }
]

COMPOSITION_DEFAULT_DATA.each do |d|
  composition.tags.find_or_initialize_by(name: d[:name]) do |tag|
    tag.display_name = d[:display_name]
    tag.save!
  end
end

NEGATIVE_DEFAULT_DATA = [
  { name: "realistic", display_name: "リアル調" },
  { name: "photorealistic", display_name: "写真風" },
  { name: "detailed_shading", display_name: "細かい陰影" },
  { name: "soft_lighting", display_name: "柔らかいライティング" },
  { name: "high_resolution", display_name: "高解像度表現" },
  { name: "blur", display_name: "ぼかし" },
  { name: "textured", display_name: "質感強調" },
  { name: "weapons", display_name: "武器" },
  { name: "violence", display_name: "暴力表現" },
  { name: "nsfw", display_name: "NSFW" },
  { name: "gore", display_name: "流血表現" },
  { name: "dark_themes", display_name: "ダークテーマ" }
]

NEGATIVE_DEFAULT_DATA.each do |d|
  negative.tags.find_or_initialize_by(name: d[:name]) do |tag|
    tag.display_name = d[:display_name]
    tag.save!
  end
end

#

# =========================
# サンプルプリセット
# =========================

PRESET_SAMPLE_DATA = [
  { name: "元気な制服少女",
    description: "テスト用のサンプルプリセット",
    tags: [
      "girl",
      "high_school_student",
      "cheerful",
      "smiling",
      "long_hair",
      "blue_eyes",
      "sailor_uniform",
      "simple_background",
      "pixel_art",
      "chibi_style",
      "icon"
    ],
    colors: {
      hair: {
        main: "#ffcc00",
        sub: "#fff0a0"
      },
      eyes: {
        main: "#4dabf7"
      },
      outfit: {
        main: "#1c7ed6",
        accent: "#ffffff"
      },
      background: {
        main: "#74c0fc"
      }
    }
  }
]

PRESET_SAMPLE_DATA.each do |preset_data|
  preset = Preset.find_or_initialize_by(name: preset_data[:name])
  preset.description = preset_data[:description]
  preset.tags = Tag.where(name: preset_data[:tags])
  preset.save!
end
