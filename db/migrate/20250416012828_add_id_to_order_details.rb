class AddIdToOrderDetails < ActiveRecord::Migration[8.0]
  def change
    add_column :order_details, :order_id, :integer
    add_column :order_details, :product_id, :integer
  end
end
