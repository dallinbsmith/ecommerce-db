require "test_helper"

class Api::CustomersControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get api_customers_index_url
    assert_response :success
  end

  test "should get show" do
    get api_customers_show_url
    assert_response :success
  end
end
