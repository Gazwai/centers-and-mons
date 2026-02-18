class Pokemon < ApplicationRecord
  belongs_to :pokecenter

  validates :name, presence: true
  validates :image, presence: true
end
