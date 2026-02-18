class Pokecenter < ApplicationRecord
  has_many :pokemon, dependent: :destroy

  validates :location, presence: true

  def capitalize_location
    location.split("_").map { |l| l.capitalize }.join(" ")
  end
end
