require "test_helper"

class Api::CartControllerTest < ActionDispatch::IntegrationTest
  test "returns empty cart for new session" do
    get api_cart_url
    assert_response :success

    body = response.parsed_body
    assert_equal [], body["items"]
    assert_equal 0, body["subtotal"]
  end

  test "returns items and subtotal after adding to cart" do
    agent = agents(:one)
    post api_cart_items_url, params: { agent_id: agent.id, quantity: 2 }, as: :json

    get api_cart_url
    body = response.parsed_body

    assert_equal 1, body["items"].length
    assert_equal 2, body["items"].first["quantity"]
    assert_equal agent.price * 2, body["subtotal"]
  end
end
