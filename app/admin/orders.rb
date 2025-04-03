ActiveAdmin.register Order do
  permit_params :order_date, :total_amount
end
