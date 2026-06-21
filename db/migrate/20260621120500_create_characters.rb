class CreateCharacters < ActiveRecord::Migration[8.1]
  def change
    create_table :characters do |t|
      t.string :name
      t.string :description
      t.references :anime, foreign_key: true
      
      t.timestamps
    end
  end
end
