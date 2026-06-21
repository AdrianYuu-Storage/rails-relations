class Studio < ApplicationRecord
  validates :name, :founded_year, :headquarters, presence: true
  validates :name, uniqueness: true
  validates :founded_year, numericality: { only_integer: true, less_than_or_equal_to: -> { Date.current.year } }
end
