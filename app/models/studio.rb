class Studio < ApplicationRecord
  has_many :animes, dependent: :destroy

  validates :name, :founded_year, :headquarters, presence: true
  validates :name, uniqueness: true
  validates :founded_year, numericality: { only_integer: true, less_than_or_equal_to: -> { Date.current.year } }
end
