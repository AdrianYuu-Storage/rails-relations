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

ActiveRecord::Schema[8.1].define(version: 2026_06_21_120500) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "animes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "episodes"
    t.string "genre"
    t.string "release_season"
    t.bigint "studio_id"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["studio_id"], name: "index_animes_on_studio_id"
  end

  create_table "characters", force: :cascade do |t|
    t.bigint "anime_id"
    t.datetime "created_at", null: false
    t.string "description"
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["anime_id"], name: "index_characters_on_anime_id"
  end

  create_table "studios", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "founded_year"
    t.string "headquarters"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "animes", "studios"
  add_foreign_key "characters", "animes"
end
