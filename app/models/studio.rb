# == Schema Information
#
# Table name: studios
#
#  id           :integer          not null, primary key
#  name         :string
#  founded_year :integer
#  headquarters :string
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#

class Studio < ApplicationRecord
  has_many :animes, dependent: :destroy

  validates :name, :founded_year, :headquarters, presence: true
  validates :name, uniqueness: true
  validates :founded_year, numericality: { only_integer: true, less_than_or_equal_to: -> { Date.current.year } }
end
