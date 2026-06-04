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

ActiveRecord::Schema[8.1].define(version: 2026_06_03_201315) do
  create_table "bills", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "event_date", null: false
    t.string "name", null: false
    t.decimal "service_amount", precision: 10, scale: 2, default: "0.0", null: false
    t.datetime "updated_at", null: false
  end

  create_table "items", force: :cascade do |t|
    t.integer "bill_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.decimal "price", precision: 10, scale: 2, default: "0.0", null: false
    t.integer "quantity", default: 1, null: false
    t.datetime "updated_at", null: false
    t.index ["bill_id"], name: "index_items_on_bill_id"
  end

  create_table "people", force: :cascade do |t|
    t.integer "bill_id", null: false
    t.string "color", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["bill_id", "name"], name: "index_people_on_bill_id_and_name", unique: true
    t.index ["bill_id"], name: "index_people_on_bill_id"
  end

  create_table "shares", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "item_id", null: false
    t.integer "person_id", null: false
    t.datetime "updated_at", null: false
    t.index ["item_id", "person_id"], name: "index_shares_on_item_id_and_person_id", unique: true
    t.index ["item_id"], name: "index_shares_on_item_id"
    t.index ["person_id"], name: "index_shares_on_person_id"
  end

  add_foreign_key "items", "bills"
  add_foreign_key "people", "bills"
  add_foreign_key "shares", "items"
  add_foreign_key "shares", "people"
end
