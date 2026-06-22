ActiveAdmin.register Studio do
  preserve_default_filters!
  remove_filter :animes
  
  permit_params :name, :founded_year, :headquarters

  show do
    attributes_table do
      row :name
      row :founded_year
      row :headquarters
      row :created_at
      row :updated_at
    end

    panel "Animes" do
      strong { link_to "New Anime", new_admin_studio_anime_path(studio) }
      
      table_for studio.animes do
        column :title do |anime|
          link_to anime.title, admin_studio_anime_path(studio, anime)
        end
        column :episodes
        column :genre
        column :release_season
      end
    end
  end
end
