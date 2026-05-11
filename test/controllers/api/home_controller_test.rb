require "test_helper"

class Api::HomeControllerTest < ActionDispatch::IntegrationTest
  test "returns featured agents and categories" do
    get api_home_url
    assert_response :success

    body = response.parsed_body
    assert body.key?("featured_agents")
    assert body.key?("categories")
  end

  test "featured_agents contains expected fields" do
    get api_home_url
    agents = response.parsed_body["featured_agents"]
    agents.each do |agent|
      assert agent.key?("id")
      assert agent.key?("name")
      assert agent.key?("price")
      assert agent.key?("category_name")
    end
  end
end
