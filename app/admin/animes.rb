ActiveAdmin.register Anime do
  belongs_to :studio
  menu false

  permit_params :title, :episodes, :genre, :release_season, :studio_id

  show do
    attributes_table do
      row :title
      row :episodes
      row :genre
      row :release_season
      row :studio
    end

    panel "Characters" do
      table_for anime.characters do
        column :name do |character|
          link_to character.name, admin_anime_character_path(anime, character)
        end
        column :description
      end

      strong { link_to "New Character", new_admin_anime_character_path(anime) }
    end
  end
end
