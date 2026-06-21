require "rails_helper"

RSpec.describe Anime, type: :model do
  it 'has columns' do
    should have_db_column(:title).of_type(:string)
    should have_db_column(:episodes).of_type(:integer)
    should have_db_column(:genre).of_type(:string)
    should have_db_column(:release_season).of_type(:string)
    should have_db_column(:studio_id).of_type(:integer)
  end

  it 'has validations' do
    should validate_presence_of(:title)
    should validate_presence_of(:episodes)
    should validate_numericality_of(:episodes).only_integer.is_greater_than(0)
    should validate_presence_of(:genre)
    should validate_presence_of(:release_season)
  end

  it 'has associations' do
    should belong_to(:studio)
    should have_many(:characters).dependent(:destroy)
  end
end
