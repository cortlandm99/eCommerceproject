ActiveAdmin.register Product do
  permit_params :name, :description, :price, :stock_quantity, :category_id, :image

  remove_filter :image_attachment, :image_blob

  form do |f|
    f.inputs do
      f.input :category, as: :select, collection: Category.all.map { |c| [ c.category, c.id ] }
      f.input :name
      f.input :description
      f.input :price
      f.input :stock_quantity
      f.input :image, as: :file
    end
    f.actions
  end
end
