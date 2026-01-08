class CreateKsiazkas < ActiveRecord::Migration[8.1]
  def change
    create_table :ksiazkas do |t|
      t.string :tytul
      t.integer :rok

      t.timestamps
    end
  end
end
