<!-- index -->

<h1></h1>
<div class="container mt-3">
  <div class="d-flex justify-content-between align-items-center">
    <h1>PokeCenters</h1>
  </div>
  <hr>
  <div class="row">
    <div class="col-4">
      <%= link_to "#", html_options = {class: "text-decoration-none"}  do %>
        <div class="card mb-3">
          <%= image_tag("pewter_city.webp", alt: "pewter city", class: "card-img-top", style: "object-fit: contain;") %>
          <div class="card-body">
            <h5 class="card-title text-decoration-none">Pewter City</h5>
            <p class="card-text text-decoration-none"><small class="text-body-secondary">Healing 1 Pokemon</small></p>
          </div>
        </div>
      <% end %>
    </div>
  </div>
</div>


<!-- seeds -->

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

  (1..4).each do |n|
    pokemon = FetchPokemon.fetch_pokemon_by_id(rand(1025))

    pokemon_image = pokemon["sprites"]["other"]["official-artwork"]["front_default"]
    name = Faker::Name.name
    health = rand(1..99)

    Pokemon.create({ name: name, image: pokemon_image, pokecenter: pokecenter, health: health })
  end

  puts "#{pokecenter.capitalize_location} is created"
end
