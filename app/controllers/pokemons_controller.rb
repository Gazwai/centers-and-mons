class PokemonsController < ApplicationController
  def update
    @pokemon = Pokemon.find(params[:id])
    @pokemon.health = 100
    @pokemon.save
    redirect_to pokecenter_path(@pokemon.pokecenter)
  end

  def destroy
    @pokemon = Pokemon.find(params[:id])
    @pokemon.destroy
    redirect_to pokecenter_path(@pokemon.pokecenter)
  end

  def new
    @pokemon = Pokemon.new
    @pokecenter = Pokecenter.find(params[:pokecenter_id])
    @pokemon.pokecenter = @pokecenter

    pokemon = FetchPokemon.fetch_pokemon_by_id(rand(200))

    @pokemon.image = pokemon["sprites"]["other"]["official-artwork"]["front_default"]
    @pokemon.name = Faker::Name.name
    @pokemon.health = rand(1..99)
  end

  def create
    @pokemon = Pokemon.new(pokemon_param)
    @pokecenter = Pokecenter.find(params[:pokecenter_id])
    @pokemon.pokecenter = @pokecenter

    @pokemon.save

    redirect_to pokecenter_path(@pokemon.pokecenter)
  end

  def pokemon_param
    params.require(:pokemon).permit(:name, :image, :health)
  end
end
