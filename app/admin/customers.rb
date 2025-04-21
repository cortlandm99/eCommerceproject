ActiveAdmin.register Customer do
  permit_params :name, :email, :address, :phone_number

  form do |f|
    f.inputs do
      f.input :name
      f.input :email
      f.input :address
      f.input :phone_number
    end
    f.actions
  end
end
