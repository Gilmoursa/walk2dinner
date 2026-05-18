# encoding: UTF-8
# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 20160101000002) do

  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "restaurants", force: :cascade do |t|
    t.string   "name"
    t.string   "address"
    t.string   "city"
    t.string   "state"
    t.string   "zip"
    t.string   "phone"
    t.string   "cuisine"
    t.string   "image_url"
    t.string   "rating"
    t.string   "snippet"
    t.string   "url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "trips", force: :cascade do |t|
    t.integer  "weather_id"
    t.integer  "restaurant_id"
    t.integer  "user_id"
    t.datetime "created_at",    null: false
    t.datetime "updated_at",    null: false
  end

  add_index "trips", ["restaurant_id"], name: "index_trips_on_restaurant_id", using: :btree
  add_index "trips", ["user_id"],       name: "index_trips_on_user_id",       using: :btree
  add_index "trips", ["weather_id"],    name: "index_trips_on_weather_id",    using: :btree

  create_table "users", force: :cascade do |t|
    t.string   "name"
    t.string   "email"
    t.string   "password_digest"
    t.string   "address"
    t.string   "city"
    t.string   "state"
    t.string   "zip"
    t.string   "phone"
    t.datetime "created_at",      null: false
    t.datetime "updated_at",      null: false
  end

  create_table "weathers", force: :cascade do |t|
    t.integer  "temp_min"
    t.integer  "temp_max"
    t.string   "description"
    t.string   "icon"
    t.integer  "rain_chance"
    t.integer  "sunset"
    t.integer  "wind_speed"
    t.integer  "humidity"
    t.datetime "created_at",  null: false
    t.datetime "updated_at",  null: false
  end

end
