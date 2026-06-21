ActiveAdmin.register Anime do
  permit_params :title, :episodes, :genre, :release_season, :studio_id
end
