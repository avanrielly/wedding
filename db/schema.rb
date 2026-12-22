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

ActiveRecord::Schema[8.1].define(version: 2019_05_07_191440) do
  create_table "guests", force: :cascade do |t|
    t.integer "invite_id"
    t.string "name", null: false
    t.string "email"
  end

  create_table "invites", force: :cascade do |t|
    t.integer "invites", default: 0, null: false
    t.integer "coming", default: 0
    t.text "people"
    t.text "comments"
    t.boolean "confirmed"
  end
end
