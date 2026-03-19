ActiveAdmin.register Customer do
  permit_params :full_name, :phone_number, :email_address, :notes, :image

  filter :full_name
  filter :phone_number
  filter :email_address
  filter :notes
  filter :created_at

  index do
    selectable_column
    id_column
    column :full_name
    column :phone_number
    column :email_address
    column :notes
    column :image do |customer|
      if customer.image.attached?
        image_tag url_for(customer.image), style: "max-width: 80px; height: auto;"
      end
    end
    actions
  end

  form do |form|
    form.inputs do
      form.input :full_name
      form.input :phone_number
      form.input :email_address
      form.input :notes
      form.input :image,
                 as: :file,
                 hint: (image_tag(url_for(form.object.image), style: "max-width: 120px; height: auto;") if form.object.image.attached?)
    end
    form.actions
  end

  show do
    attributes_table do
      row :id
      row :full_name
      row :phone_number
      row :email_address
      row :notes
      row :image do |customer|
        if customer.image.attached?
          image_tag url_for(customer.image), style: "max-width: 200px; height: auto;"
        end
      end
      row :created_at
      row :updated_at
    end
  end
end
