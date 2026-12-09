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

ActiveRecord::Schema[8.1].define(version: 2026_12_09_081328) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "charms", force: :cascade do |t|
    t.string "body", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "fortune_draws", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "fortune_id", null: false
    t.bigint "song_id", null: false
    t.bigint "charm_id", null: false
    t.date "drawn_on", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["charm_id"], name: "index_fortune_draws_on_charm_id"
    t.index ["fortune_id"], name: "index_fortune_draws_on_fortune_id"
    t.index ["song_id"], name: "index_fortune_draws_on_song_id"
    t.index ["user_id", "drawn_on"], name: "index_fortune_draws_on_user_id_and_drawn_on", unique: true
    t.index ["user_id"], name: "index_fortune_draws_on_user_id"
  end

  create_table "fortunes", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_fortunes_on_name", unique: true
  end

  create_table "songs", force: :cascade do |t|
    t.string "title", null: false
    t.string "youtube_music_url", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "fortune_draws", "charms"
  add_foreign_key "fortune_draws", "fortunes"
  add_foreign_key "fortune_draws", "songs"
  add_foreign_key "fortune_draws", "users"
end
