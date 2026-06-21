# == Schema Information
#
# Table name: animes
#
#  id             :integer          not null, primary key
#  title          :string
#  episodes       :integer
#  genre          :string
#  release_season :string
#  studio_id      :integer
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#

class Anime < ApplicationRecord
  belongs_to :studio
  has_many :characters, dependent: :destroy

  validates :title, :episodes, :genre, :release_season, presence: true
  validates :episodes, numericality: { only_integer: true, greater_than: 0 }
end
