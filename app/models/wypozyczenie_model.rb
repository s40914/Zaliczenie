class WypozyczenieModel < ApplicationRecord
  belongs_to :ksiazka
  belongs_to :wypozyczajacy
end
