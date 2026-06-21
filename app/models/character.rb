class Character < ApplicationRecord
  belongs_to :anime

  validates :name, :description, presence: true
end
