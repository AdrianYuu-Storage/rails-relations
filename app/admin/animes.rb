ActiveAdmin.register Anime do
  belongs_to :studio
  menu false

  permit_params :title, :episodes, :genre, :release_season, :studio_id

  form do |f|
    f.inputs do
      f.input :title
      f.input :episodes
      f.input :genre
      f.input :release_season
    end
    f.actions do
      f.action :submit
      f.cancel_link admin_studio_path(resource.studio)
    end
  end

  show do
    attributes_table do
      row :title
      row :episodes
      row :genre
      row :release_season
      row :studio
      row :created_at
      row :updated_at
    end

    panel "Characters" do
      strong { link_to "New Character", new_admin_anime_character_path(anime) }

      table_for anime.characters do
        column :name do |character|
          link_to character.name, admin_anime_character_path(anime, character)
        end
        column :description
      end
    end
  end
end
