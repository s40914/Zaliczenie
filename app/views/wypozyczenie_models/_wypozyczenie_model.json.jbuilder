json.extract! wypozyczenie_model, :id, :ksiazka_id, :wypozyczajacy_id, :data_wypozyczenia, :created_at, :updated_at
json.url wypozyczenie_model_url(wypozyczenie_model, format: :json)
