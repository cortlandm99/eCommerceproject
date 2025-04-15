ActiveAdmin.register Customer do
  permit_params :name, :email, :password, :address, :phone_number

  form do |f|
    f.inputs do
      f.input :name
      f.input :email
      f.input :password
      f.input :address
      f.input :phone_number
    end
    f.actions
  end
end
