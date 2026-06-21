require "rails_helper"

RSpec.describe Character, type: :model do
  it 'has columns' do
    should have_db_column(:name).of_type(:string)
    should have_db_column(:description).of_type(:string)
    should have_db_column(:anime_id).of_type(:integer)
  end

  it 'has validations' do
    should validate_presence_of(:name)
    should validate_presence_of(:description)
  end

  it 'has associations' do
    should belong_to(:anime)
  end
end
