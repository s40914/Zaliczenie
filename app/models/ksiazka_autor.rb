class KsiazkaAutor < ApplicationRecord
  belongs_to :ksiazka
  belongs_to :autor
end
