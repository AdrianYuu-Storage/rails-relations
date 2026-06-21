class CreateAnimes < ActiveRecord::Migration[8.1]
  def change
    create_table :animes do |t|
      t.string :title
      t.integer :episodes
      t.string :genre
      t.string :release_season
      t.references :studio, foreign_key: true
      
      t.timestamps
    end
  end
end
