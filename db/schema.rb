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

ActiveRecord::Schema[7.0].define(version: 2026_12_17_062952) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "categories", force: :cascade do |t|
    t.bigint "event_id", null: false
    t.string "title", default: "", null: false
    t.string "smile", default: "", null: false
    t.string "lap", default: "", null: false
    t.string "age", default: "", null: false
    t.string "color", default: "", null: false
    t.string "kind", default: "", null: false
    t.integer "price", default: 0, null: false
    t.integer "price_max", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_categories_on_event_id"
  end

  create_table "data_migrations", primary_key: "version", id: :string, force: :cascade do |t|
  end

  create_table "events", force: :cascade do |t|
    t.datetime "date_start", null: false
    t.string "title"
    t.string "kind", default: "pedal_storm", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "preview_title", default: "", null: false
    t.string "preview_description", default: "", null: false
    t.string "protocol_title", default: "", null: false
  end

  create_table "requests", force: :cascade do |t|
    t.bigint "event_id", null: false
    t.string "name", default: "", null: false
    t.string "last_name", default: "", null: false
    t.string "email", default: "", null: false
    t.string "phone", default: "", null: false
    t.date "birthday"
    t.string "gender", default: "male"
    t.string "category_code", default: "", null: false
    t.boolean "accepted_rules", default: true, null: false
    t.boolean "paid", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "approved", default: false, null: false
    t.string "team"
    t.string "city"
    t.bigint "category_id"
    t.index ["category_id"], name: "index_requests_on_category_id"
    t.index ["event_id", "email"], name: "index_requests_on_event_id_and_email", unique: true
    t.index ["event_id"], name: "index_requests_on_event_id"
  end

  add_foreign_key "categories", "events"
  add_foreign_key "requests", "categories"
  add_foreign_key "requests", "events"
end
