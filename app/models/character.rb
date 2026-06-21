# == Schema Information
#
# Table name: characters
#
#  id          :integer          not null, primary key
#  name        :string
#  description :string
#  anime_id    :integer
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#

class Character < ApplicationRecord
  belongs_to :anime

  validates :name, :description, presence: true
end
