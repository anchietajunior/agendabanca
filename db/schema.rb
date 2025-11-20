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

ActiveRecord::Schema[8.0].define(version: 2025_11_20_045018) do
  create_table "availabilities", force: :cascade do |t|
    t.integer "user_id", null: false
    t.datetime "start_time"
    t.datetime "end_time"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["start_time"], name: "index_availabilities_on_start_time"
    t.index ["user_id"], name: "index_availabilities_on_user_id"
  end

  create_table "committee_members", force: :cascade do |t|
    t.integer "defense_id", null: false
    t.integer "user_id", null: false
    t.string "role"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["defense_id", "user_id"], name: "index_committee_members_on_defense_id_and_user_id", unique: true
    t.index ["defense_id"], name: "index_committee_members_on_defense_id"
    t.index ["user_id"], name: "index_committee_members_on_user_id"
  end

  create_table "defenses", force: :cascade do |t|
    t.integer "thesis_id", null: false
    t.datetime "scheduled_at"
    t.integer "duration_minutes"
    t.string "location"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["scheduled_at"], name: "index_defenses_on_scheduled_at"
    t.index ["thesis_id"], name: "index_defenses_on_thesis_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "students", force: :cascade do |t|
    t.string "name"
    t.string "registration_number"
    t.string "email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["registration_number"], name: "index_students_on_registration_number", unique: true
  end

  create_table "theses", force: :cascade do |t|
    t.integer "advisor_id", null: false
    t.string "title"
    t.text "description"
    t.string "thesis_type"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["advisor_id"], name: "index_theses_on_advisor_id"
  end

  create_table "thesis_students", force: :cascade do |t|
    t.integer "thesis_id", null: false
    t.integer "student_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["student_id"], name: "index_thesis_students_on_student_id"
    t.index ["thesis_id"], name: "index_thesis_students_on_thesis_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email_address", null: false
    t.string "name", null: false
    t.string "role", default: "professor", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "availabilities", "users"
  add_foreign_key "committee_members", "defenses"
  add_foreign_key "committee_members", "users"
  add_foreign_key "defenses", "theses"
  add_foreign_key "sessions", "users"
  add_foreign_key "theses", "users", column: "advisor_id"
  add_foreign_key "thesis_students", "students"
  add_foreign_key "thesis_students", "theses"
end
