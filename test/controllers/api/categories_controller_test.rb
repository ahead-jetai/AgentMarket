require "test_helper"

class Api::CategoriesControllerTest < ActionDispatch::IntegrationTest
  test "returns category and agents for valid slug" do
    category = categories(:one)
    get api_categories_url(slug: category.slug)
    assert_response :success

    body = response.parsed_body
    assert_equal category.name, body["category"]["name"]
    assert_equal category.slug, body["category"]["slug"]
    assert body.key?("agents")
  end

  test "raises 404 for unknown slug" do
    get api_categories_url(slug: "does-not-exist")
    assert_response :not_found
  end
end
