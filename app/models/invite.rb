class Invite < ApplicationRecord
  has_many :guests, dependent: :destroy
end
