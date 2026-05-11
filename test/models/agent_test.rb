require "test_helper"

class AgentTest < ActiveSupport::TestCase
  test "fixture is valid" do
    assert agents(:one).valid?
  end

  test "requires name" do
    agent = agents(:one)
    agent.name = nil
    assert_not agent.valid?
    assert_includes agent.errors[:name], "can't be blank"
  end

  test "requires sku" do
    agent = agents(:one)
    agent.sku = nil
    assert_not agent.valid?
    assert_includes agent.errors[:sku], "can't be blank"
  end

  test "requires price" do
    agent = agents(:one)
    agent.price = nil
    assert_not agent.valid?
    assert_includes agent.errors[:price], "can't be blank"
  end

  test "requires image_url" do
    agent = agents(:one)
    agent.image_url = nil
    assert_not agent.valid?
    assert_includes agent.errors[:image_url], "can't be blank"
  end

  test "requires description" do
    agent = agents(:one)
    agent.description = nil
    assert_not agent.valid?
    assert_includes agent.errors[:description], "can't be blank"
  end

  test "enforces unique sku" do
    duplicate = agents(:one).dup
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:sku], "has already been taken"
  end

  test "belongs to category" do
    assert_equal categories(:one), agents(:one).category
  end

  test "destroying agent removes its cart items" do
    agent = agents(:one)
    agent.cart_items.create!(session_id: "test-session", quantity: 1)
    assert_difference "CartItem.count", -1 do
      agent.destroy
    end
  end
end
