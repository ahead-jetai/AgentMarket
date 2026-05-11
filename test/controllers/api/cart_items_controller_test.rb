require "test_helper"

class Api::CartItemsControllerTest < ActionDispatch::IntegrationTest
  test "creates a new cart item" do
    agent = agents(:one)
    assert_difference "CartItem.count", 1 do
      post api_cart_items_url, params: { agent_id: agent.id, quantity: 1 }, as: :json
    end
    assert_response :success
    assert response.parsed_body["ok"]
  end

  test "increments quantity when adding existing item" do
    agent = agents(:one)
    post api_cart_items_url, params: { agent_id: agent.id, quantity: 1 }, as: :json
    assert_no_difference "CartItem.count" do
      post api_cart_items_url, params: { agent_id: agent.id, quantity: 2 }, as: :json
    end

    item = CartItem.last
    assert_equal 3, item.quantity
  end

  test "updates cart item quantity" do
    agent = agents(:one)
    post api_cart_items_url, params: { agent_id: agent.id, quantity: 1 }, as: :json
    item = CartItem.last

    patch api_cart_item_url(item), params: { quantity: 5 }, as: :json
    assert_response :success
    assert_equal 5, item.reload.quantity
  end

  test "destroys cart item" do
    agent = agents(:one)
    post api_cart_items_url, params: { agent_id: agent.id, quantity: 1 }, as: :json
    item = CartItem.last

    assert_difference "CartItem.count", -1 do
      delete api_cart_item_url(item)
    end
    assert_response :success
  end

  test "cannot update another session's cart item" do
    other_item = cart_items(:one)
    patch api_cart_item_url(other_item), params: { quantity: 99 }, as: :json
    assert_response :not_found
  end

  test "cannot destroy another session's cart item" do
    other_item = cart_items(:one)
    delete api_cart_item_url(other_item)
    assert_response :not_found
  end
end
