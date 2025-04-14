class ChangeTotalAmountToIntegerOrders < ActiveRecord::Migration[8.0]
  def change
    change_column :orders, :total_amount, :integer
  end
end
