class Pokecenter < ApplicationRecord
  has_many :pokemon, dependent: :destroy
  validates :location, presence: true

  LOCATIONS = [
    "celadon_city",
    "cerulean_city",
    "cinnabar_island",
    "fuchsia_city",
    "pewter_city",
    "saffron_city",
    "vermilion_city",
    "viridian_city", # rubocop:disable Style/TrailingCommaInArrayLiteral
  ]

  def capitalize_location
    location.split("_").map { |n| n.capitalize }.join(" ")
  end
end
