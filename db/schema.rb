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

ActiveRecord::Schema[8.1].define(version: 2026_04_05_074336) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "batted_balls", force: :cascade do |t|
    t.string "batter_hand"
    t.string "batter_name"
    t.datetime "created_at", null: false
    t.float "exit_velocity"
    t.date "game_date"
    t.string "hit_type"
    t.float "launch_angle"
    t.integer "season"
    t.integer "section"
    t.float "spray_angle"
    t.datetime "updated_at", null: false
    t.index ["batter_hand"], name: "index_batted_balls_on_batter_hand"
    t.index ["hit_type"], name: "index_batted_balls_on_hit_type"
    t.index ["section"], name: "index_batted_balls_on_section"
  end

  create_table "splash_hits", force: :cascade do |t|
    t.string "batter_name"
    t.datetime "created_at", null: false
    t.float "distance"
    t.float "exit_velocity"
    t.date "game_date"
    t.string "pitcher_name"
    t.integer "season"
    t.datetime "updated_at", null: false
    t.string "video_url"
    t.index ["season"], name: "index_splash_hits_on_season"
  end
end
