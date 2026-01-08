require "test_helper"

class WypozyczenieModelsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @wypozyczenie_model = wypozyczenie_models(:one)
  end

  test "should get index" do
    get wypozyczenie_models_url
    assert_response :success
  end

  test "should get new" do
    get new_wypozyczenie_model_url
    assert_response :success
  end

  test "should create wypozyczenie_model" do
    assert_difference("WypozyczenieModel.count") do
      post wypozyczenie_models_url, params: { wypozyczenie_model: { data_wypozyczenia: @wypozyczenie_model.data_wypozyczenia, ksiazka_id: @wypozyczenie_model.ksiazka_id, wypozyczajacy_id: @wypozyczenie_model.wypozyczajacy_id } }
    end

    assert_redirected_to wypozyczenie_model_url(WypozyczenieModel.last)
  end

  test "should show wypozyczenie_model" do
    get wypozyczenie_model_url(@wypozyczenie_model)
    assert_response :success
  end

  test "should get edit" do
    get edit_wypozyczenie_model_url(@wypozyczenie_model)
    assert_response :success
  end

  test "should update wypozyczenie_model" do
    patch wypozyczenie_model_url(@wypozyczenie_model), params: { wypozyczenie_model: { data_wypozyczenia: @wypozyczenie_model.data_wypozyczenia, ksiazka_id: @wypozyczenie_model.ksiazka_id, wypozyczajacy_id: @wypozyczenie_model.wypozyczajacy_id } }
    assert_redirected_to wypozyczenie_model_url(@wypozyczenie_model)
  end

  test "should destroy wypozyczenie_model" do
    assert_difference("WypozyczenieModel.count", -1) do
      delete wypozyczenie_model_url(@wypozyczenie_model)
    end

    assert_redirected_to wypozyczenie_models_url
  end
end
