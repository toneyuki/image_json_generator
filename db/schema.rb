# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_05_09_021206) do
  create_table "categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "display_name", null: false
    t.boolean "has_colors"
    t.string "image_color", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
  end

  create_table "category_colors", force: :cascade do |t|
    t.string "accent_color"
    t.integer "category_id", null: false
    t.datetime "created_at", null: false
    t.string "main_color"
    t.integer "preset_id", null: false
    t.string "sub_color"
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_category_colors_on_category_id"
    t.index ["preset_id", "category_id"], name: "index_category_colors_on_preset_id_and_category_id", unique: true
    t.index ["preset_id"], name: "index_category_colors_on_preset_id"
  end

  create_table "generation_settings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "image_height"
    t.integer "image_width"
    t.text "prompt"
    t.datetime "updated_at", null: false
  end

  create_table "preset_tags", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "preset_id", null: false
    t.integer "tag_id", null: false
    t.datetime "updated_at", null: false
    t.index ["preset_id", "tag_id"], name: "index_preset_tags_on_preset_id_and_tag_id", unique: true
    t.index ["preset_id"], name: "index_preset_tags_on_preset_id"
    t.index ["tag_id"], name: "index_preset_tags_on_tag_id"
  end

  create_table "presets", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.datetime "updated_at", null: false
  end

  create_table "tags", force: :cascade do |t|
    t.integer "category_id", null: false
    t.datetime "created_at", null: false
    t.string "display_name", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id", "name"], name: "index_tags_on_category_id_and_name", unique: true
    t.index ["category_id"], name: "index_tags_on_category_id"
  end

  add_foreign_key "category_colors", "categories"
  add_foreign_key "category_colors", "presets"
  add_foreign_key "preset_tags", "presets"
  add_foreign_key "preset_tags", "tags"
  add_foreign_key "tags", "categories"
end
