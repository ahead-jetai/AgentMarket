class AddUniqueIndexToAgentsSku < ActiveRecord::Migration[8.1]
  def change
    add_index :agents, :sku, unique: true
  end
end
