class CreateWypozyczajacies < ActiveRecord::Migration[8.1]
  def change
    create_table :wypozyczajacies do |t|
      t.string :imie
      t.string :nazwisko

      t.timestamps
    end
  end
end
