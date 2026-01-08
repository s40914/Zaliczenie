class CreateKsiazkaAutors < ActiveRecord::Migration[8.1]
  def change
    create_table :ksiazka_autors do |t|
      t.references :ksiazka, null: false, foreign_key: true
      t.references :autor, null: false, foreign_key: true

      t.timestamps
    end
  end
end
