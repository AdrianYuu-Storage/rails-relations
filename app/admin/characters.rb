ActiveAdmin.register Character do
  belongs_to :anime
  menu false

  permit_params :name, :description, :anime_id

  form do |f|
    f.inputs do
      f.input :name
      f.input :description
    end
    f.actions do
      f.action :submit
      f.cancel_link admin_studio_anime_path(resource.anime.studio, resource.anime)
    end
  end
end
