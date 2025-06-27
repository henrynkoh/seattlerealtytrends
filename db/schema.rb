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

ActiveRecord::Schema[7.1].define(version: 2025_06_27_023544) do
  create_table "listings", force: :cascade do |t|
    t.string "listing_id"
    t.string "address"
    t.integer "price"
    t.integer "beds"
    t.integer "baths"
    t.string "neighborhood"
    t.integer "days_on_market"
    t.float "rental_yield"
    t.float "roi"
    t.float "cash_flow"
    t.integer "bep_offer_price"
    t.string "source_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["listing_id"], name: "index_listings_on_listing_id"
  end

  create_table "videos", force: :cascade do |t|
    t.integer "listing_id", null: false
    t.text "script"
    t.string "video_path"
    t.string "thumbnail_path"
    t.string "youtube_id"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["listing_id"], name: "index_videos_on_listing_id"
  end

  add_foreign_key "videos", "listings"
end
