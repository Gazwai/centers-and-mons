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

<!-- index -->

<div class="container mt-3">
  <div class="d-flex justify-content-between align-items-center">
    <h1>PokeCenters</h1>
  </div>
  <hr>
  <div class="row">
    <% @pokecenters.each do |pokecenter| %>
      <div class="col-4">
        <%= link_to pokecenter_path(pokecenter), html_options = {class: "text-decoration-none"}  do %>
          <div class="card mb-3">
            <%= image_tag("#{pokecenter.location}.webp", size: "300x300" ,alt: "pewter city", class: "card-img-top", style: "object-fit: cover;") %>
            <div class="card-body">
              <h5 class="card-title text-decoration-none"><%= pokecenter.capitalize_location %></h5>
              <p class="card-text text-decoration-none"><small class="text-body-secondary">Healing <%= pokecenter.pokemon.count %> Pokemon</small></p>
            </div>
          </div>
        <% end %>
      </div>
    <% end %>
  </div>
</div>

<!-- show -->

<div class="container mt-3">
  <div class="card bg-dark text-white">
    <%= image_tag("#{@pokecenter.location}.webp", size: "300x300" ,alt: "pewter city", class: "card-img", style: "object-fit: cover;") %>
    <div class="card-img-overlay">
      <h1 class="card-title"> <%= @pokecenter.capitalize_location %>  PokeCenter</h1>
    </div>
  </div>
  <div class="d-flex justify-content-between align-items-center">
  </div>
  <hr>
  <div class="row">
    <% @pokecenter.pokemon.each do |pokemon| %>
      <div class="col-4">
        <div class="card mb-3">
          <%= image_tag(pokemon.image, size: "300x300" ,alt: "pewter city", class: "card-img-top", style: "object-fit: contain;") %>
          <div class="card-body">
            <h5 class="card-title text-decoration-none"><%= pokemon.name %></h5>
            <div class="progress">
              <div class="progress-bar progress-bar-striped progress-bar-animated <%= pokemon.health == 100 ? "bg-success" : "bg-danger" %>" role="progressbar" style="width: <%= pokemon.health %>%; transition: 1s" aria-valuenow="10" aria-valuemin="0" aria-valuemax="100"></div>
            </div>
            <% if pokemon.health == 100 %>
              <%= link_to "Return Pokemon",
                pokemon_path(pokemon),
                class: "text-decoration-none",
                data: {turbo_method: :delete}
              %>
            <% else %>
              <%= link_to "Heal",
                pokemon_path(pokemon),
                class: "text-decoration-none",
                data: {turbo_method: :patch}
              %>
            <% end %>
          </div>
        </div>
      </div>
    <% end %>
    <div class="col-4">
      <%= link_to new_pokecenter_pokemon_path(@pokecenter), html_options = {class: "text-decoration-none"}  do %>
        <div class="card mb-3">
          <%= image_tag("https://c.tenor.com/Pgfwt7YefwoAAAAd/tenor.gif", size: "300x300" ,alt: "pewter city", class: "card-img-top", style: "object-fit: contain;") %>
          <div class="card-body">
            <h1 class="d-flex card-title text-decoration-none justify-content-center">Admit a pokemon</h1>
          </div>
        </div>
      <% end %>
    </div>
  </div>
</div>

<!-- pokemon new -->

<div class="container">
  <%= image_tag(@pokemon.image, size: "300x300" ,alt: "pewter city", class: "card-img", style: "object-fit: contain;") %>
  <%= simple_form_for [@pokecenter, @pokemon] do |f| %>
    <%= f.input :name %>
    <%= f.input :image, as: :hidden %>
    <%= f.input :health, as: :hidden %>
    <div class="progress">
      <div class="progress-bar progress-bar-striped progress-bar-animated <%= @pokemon.health == 100 ? "bg-success" : "bg-danger" %>" role="progressbar" style="width: <%= @pokemon.health %>%; transition: 1s" aria-valuenow="10" aria-valuemin="0" aria-valuemax="100"></div>
    </div>
    <%= f.submit "Admit #{@pokemon.name}", class: "btn btn-primary mt-4" %>
  <% end %>
</div>
