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

ActiveRecord::Schema[8.1].define(version: 2025_12_20_132829) do
  create_table "autors", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "imie"
    t.string "nazwisko"
    t.datetime "updated_at", null: false
  end

  create_table "ksiazka_autors", force: :cascade do |t|
    t.integer "autor_id", null: false
    t.datetime "created_at", null: false
    t.integer "ksiazka_id", null: false
    t.datetime "updated_at", null: false
    t.index ["autor_id"], name: "index_ksiazka_autors_on_autor_id"
    t.index ["ksiazka_id"], name: "index_ksiazka_autors_on_ksiazka_id"
  end

  create_table "ksiazkas", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "rok"
    t.string "tytul"
    t.datetime "updated_at", null: false
  end

  create_table "wypozyczajacies", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "imie"
    t.string "nazwisko"
    t.datetime "updated_at", null: false
  end

  create_table "wypozyczenie_models", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "data_wypozyczenia"
    t.integer "ksiazka_id", null: false
    t.datetime "updated_at", null: false
    t.integer "wypozyczajacy_id", null: false
    t.index ["ksiazka_id"], name: "index_wypozyczenie_models_on_ksiazka_id"
    t.index ["wypozyczajacy_id"], name: "index_wypozyczenie_models_on_wypozyczajacy_id"
  end

  add_foreign_key "ksiazka_autors", "autors"
  add_foreign_key "ksiazka_autors", "ksiazkas"
  add_foreign_key "wypozyczenie_models", "ksiazkas"
  add_foreign_key "wypozyczenie_models", "wypozyczajacies"
end
