require "test_helper"

class Api::AgentsControllerTest < ActionDispatch::IntegrationTest
  test "returns agent JSON for valid id" do
    agent = agents(:one)
    get api_agents_url(id: agent.id)
    assert_response :success

    body = response.parsed_body
    assert_equal agent.id, body["agent"]["id"]
    assert_equal agent.name, body["agent"]["name"]
    assert_equal agent.sku, body["agent"]["sku"]
    assert_equal agent.price, body["agent"]["price"]
    assert body["agent"].key?("category_name")
  end

  test "raises 404 for unknown id" do
    get api_agents_url(id: 0)
    assert_response :not_found
  end
end
