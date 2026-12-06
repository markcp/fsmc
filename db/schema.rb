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

ActiveRecord::Schema[6.1].define(version: 2026_12_05_225135) do

  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "formats", id: :serial, force: :cascade do |t|
    t.string "name", limit: 255
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["name"], name: "index_formats_on_name"
  end

  create_table "movies", id: :serial, force: :cascade do |t|
    t.string "title", limit: 255
    t.string "title_index", limit: 255
    t.string "director", limit: 255
    t.integer "year"
    t.integer "current_rating"
    t.integer "skandies_year"
    t.boolean "short", default: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["skandies_year", "current_rating"], name: "index_movies_on_skandies_year_and_current_rating"
    t.index ["skandies_year", "title_index"], name: "index_movies_on_skandies_year_and_title_index"
    t.index ["title_index"], name: "index_movies_on_title_index"
    t.index ["year", "current_rating"], name: "index_movies_on_year_and_current_rating"
  end

  create_table "users", id: :serial, force: :cascade do |t|
    t.string "name", limit: 255
    t.string "email", limit: 255
    t.string "password_digest", limit: 255
    t.string "remember_token", limit: 255
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["remember_token"], name: "index_users_on_remember_token"
  end

  create_table "viewings", id: :serial, force: :cascade do |t|
    t.integer "movie_id"
    t.datetime "date"
    t.integer "format_id"
    t.string "rating", limit: 255
    t.text "notes"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["date"], name: "index_viewings_on_date"
  end

end
