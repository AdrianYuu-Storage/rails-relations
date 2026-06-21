require "rails_helper"

RSpec.describe Studio, type: :model do
  it 'has columns' do
    should have_db_column(:name).of_type(:string)
    should have_db_column(:founded_year).of_type(:integer)
    should have_db_column(:headquarters).of_type(:string)
  end

  it 'has validations' do
    should validate_presence_of(:name)
    should validate_uniqueness_of(:name)
    should validate_presence_of(:founded_year)
    should validate_numericality_of(:founded_year).only_integer
    should validate_presence_of(:headquarters)
  end
end
