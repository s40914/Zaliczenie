require "test_helper"

class WypozyczajaciesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @wypozyczajacy = wypozyczajacies(:one)
  end

  test "should get index" do
    get wypozyczajacies_url
    assert_response :success
  end

  test "should get new" do
    get new_wypozyczajacy_url
    assert_response :success
  end

  test "should create wypozyczajacy" do
    assert_difference("Wypozyczajacy.count") do
      post wypozyczajacies_url, params: { wypozyczajacy: { imie: @wypozyczajacy.imie, nazwisko: @wypozyczajacy.nazwisko } }
    end

    assert_redirected_to wypozyczajacy_url(Wypozyczajacy.last)
  end

  test "should show wypozyczajacy" do
    get wypozyczajacy_url(@wypozyczajacy)
    assert_response :success
  end

  test "should get edit" do
    get edit_wypozyczajacy_url(@wypozyczajacy)
    assert_response :success
  end

  test "should update wypozyczajacy" do
    patch wypozyczajacy_url(@wypozyczajacy), params: { wypozyczajacy: { imie: @wypozyczajacy.imie, nazwisko: @wypozyczajacy.nazwisko } }
    assert_redirected_to wypozyczajacy_url(@wypozyczajacy)
  end

  test "should destroy wypozyczajacy" do
    assert_difference("Wypozyczajacy.count", -1) do
      delete wypozyczajacy_url(@wypozyczajacy)
    end

    assert_redirected_to wypozyczajacies_url
  end
end
