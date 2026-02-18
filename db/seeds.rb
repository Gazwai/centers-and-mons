puts "Cleaning the DB..."
Pokecenter.destroy_all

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

LOCATIONS.each do |location|
  pokecenter = Pokecenter.create({ location: location })

  (rand(1..4)).times do |n|
    pokemon = FetchPokemon.fetch_pokemon_by_id(rand(1025))

    pokemon_image = pokemon["sprites"]["other"]["official-artwork"]["front_default"]
    name = Faker::Name.name
    health = rand(1..99)

    Pokemon.create({ name: name, image: pokemon_image, pokecenter: pokecenter, health: health })
  end

  puts "#{pokecenter.capitalize_location} is created"
end
