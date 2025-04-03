ActiveAdmin.register Category do
  permit_params :category

  form do |f|
    f.inputs do
      f.input :category, label: "Category Name"
    end
    f.actions
  end
end
