ActiveAdmin.register Order do
  permit_params :order_date, :total_amount

  index do
    selectable_column
    column :id
    column :customer
    column :total_amount
    column "Payment ID", :stripe_payment_id
    column :created_at
    actions
  end
end
