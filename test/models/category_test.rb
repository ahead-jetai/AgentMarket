require "test_helper"

class CategoryTest < ActiveSupport::TestCase
  test "fixture is valid" do
    assert categories(:one).valid?
  end

  test "requires name" do
    category = categories(:one)
    category.name = nil
    assert_not category.valid?
    assert_includes category.errors[:name], "can't be blank"
  end

  test "requires slug" do
    category = categories(:one)
    category.slug = nil
    assert_not category.valid?
    assert_includes category.errors[:slug], "can't be blank"
  end

  test "enforces unique slug" do
    duplicate = categories(:one).dup
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:slug], "has already been taken"
  end

  test "has many agents" do
    assert_respond_to categories(:one), :agents
  end

  test "destroying category cascades to agents" do
    category = categories(:one)
    initial_agent_count = Agent.count
    agents_in_category = category.agents.count
    category.destroy
    assert_equal initial_agent_count - agents_in_category, Agent.count
  end
end
