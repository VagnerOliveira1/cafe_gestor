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

ActiveRecord::Schema[8.0].define(version: 2026_06_05_231538) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "activities", force: :cascade do |t|
    t.bigint "plot_id", null: false
    t.string "activity_type"
    t.datetime "occurred_at"
    t.text "description"
    t.decimal "cost"
    t.decimal "quantity"
    t.string "unit"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["plot_id"], name: "index_activities_on_plot_id"
  end

  create_table "collaborators", force: :cascade do |t|
    t.string "name"
    t.string "cpf"
    t.string "phone"
    t.boolean "active", default: true
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id", "name"], name: "index_collaborators_on_user_id_and_name", unique: true
    t.index ["user_id"], name: "index_collaborators_on_user_id"
  end

  create_table "farms", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "name"
    t.string "city"
    t.string "state"
    t.decimal "total_area"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_farms_on_user_id"
  end

  create_table "harvest_daily_records", force: :cascade do |t|
    t.bigint "harvest_id", null: false
    t.bigint "collaborator_id", null: false
    t.date "worked_on"
    t.integer "baskets"
    t.integer "liters"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["collaborator_id"], name: "index_harvest_daily_records_on_collaborator_id"
    t.index ["harvest_id"], name: "index_harvest_daily_records_on_harvest_id"
  end

  create_table "harvests", force: :cascade do |t|
    t.bigint "plot_id", null: false
    t.date "harvested_on"
    t.integer "crop_year"
    t.decimal "bags"
    t.decimal "productivity_per_hectare"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "raw_bags", precision: 10, scale: 2
    t.decimal "processed_bags", precision: 10, scale: 2
    t.decimal "yield_ratio", precision: 10, scale: 2
    t.decimal "harvest_price_per_bag", precision: 10, scale: 2
    t.decimal "harvest_total_cost", precision: 10, scale: 2
    t.index ["plot_id"], name: "index_harvests_on_plot_id"
  end

  create_table "plots", force: :cascade do |t|
    t.bigint "farm_id", null: false
    t.string "name"
    t.string "coffee_type"
    t.string "variety"
    t.decimal "area"
    t.decimal "spacing_between_rows"
    t.decimal "spacing_between_plants"
    t.integer "plant_quantity"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["farm_id"], name: "index_plots_on_farm_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "activities", "plots"
  add_foreign_key "collaborators", "users"
  add_foreign_key "farms", "users"
  add_foreign_key "harvest_daily_records", "collaborators"
  add_foreign_key "harvest_daily_records", "harvests"
  add_foreign_key "harvests", "plots"
  add_foreign_key "plots", "farms"
end
