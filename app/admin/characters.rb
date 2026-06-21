ActiveAdmin.register Character do
  belongs_to :anime
  menu false

  permit_params :name, :description, :anime_id
end
