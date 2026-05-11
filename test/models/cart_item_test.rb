require "test_helper"

class CartItemTest < ActiveSupport::TestCase
  test "fixture is valid" do
    assert cart_items(:one).valid?
  end

  test "requires session_id" do
    item = cart_items(:one)
    item.session_id = nil
    assert_not item.valid?
    assert_includes item.errors[:session_id], "can't be blank"
  end

  test "rejects quantity of zero" do
    item = cart_items(:one)
    item.quantity = 0
    assert_not item.valid?
  end

  test "rejects negative quantity" do
    item = cart_items(:one)
    item.quantity = -1
    assert_not item.valid?
  end

  test "accepts quantity of one" do
    item = cart_items(:one)
    item.quantity = 1
    assert item.valid?
  end

  test "belongs to agent" do
    assert_equal agents(:one), cart_items(:one).agent
  end
end
