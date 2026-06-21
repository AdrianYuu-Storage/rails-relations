class Anime < ApplicationRecord
  belongs_to :studio
  has_many :characters, dependent: :destroy

  validates :title, :episodes, :genre, :release_season, presence: true
  validates :episodes, numericality: { only_integer: true, greater_than: 0 }
end
