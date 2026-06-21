ActiveAdmin.register Studio do
  permit_params :name, :founded_year, :headquarters

  show do
    attributes_table do
      row :name
      row :founded_year
      row :headquarters
    end

    panel "Animes" do
      table_for studio.animes do
        column :title do |anime|
          link_to anime.title, admin_studio_anime_path(studio, anime)
        end
        column :episodes
        column :genre
        column :release_season
      end

      strong { link_to "New Anime", new_admin_studio_anime_path(studio) }
    end
  end
end
