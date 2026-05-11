class AddIndexToCartItemsSessionId < ActiveRecord::Migration[8.1]
  def change
    add_index :cart_items, :session_id
  end
end
