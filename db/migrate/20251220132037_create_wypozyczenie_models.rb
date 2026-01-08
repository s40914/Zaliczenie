class CreateWypozyczenieModels < ActiveRecord::Migration[8.1]
  def change
    create_table :wypozyczenie_models do |t|
      t.references :ksiazka, null: false, foreign_key: true
      t.references :wypozyczajacy, null: false, foreign_key: true
      t.date :data_wypozyczenia

      t.timestamps
    end
  end
end
