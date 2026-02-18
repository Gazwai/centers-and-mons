class PokemonsController < ApplicationController
  before_action :set_pokemon, only: ["update", "destroy"]

  def update
    @pokemon.health = 100

    @pokemon.save
    redirect_to pokecenter_path(@pokemon.pokecenter)
  end

  def destroy
    @pokemon.destroy
    redirect_to pokecenter_path(@pokemon.pokecenter)
  end

  def new
    @pokemon = Pokemon.new
    @pokecenter = Pokecenter.find(params[:pokecenter_id])

    @pokemon.pokecenter = @pokecenter

    pokemon = FetchPokemon.fetch_pokemon_by_id(rand(1025))
    pokemon_image = pokemon["sprites"]["other"]["official-artwork"]["front_default"]
    name = Faker::Name.name
    health = rand(1..99)

    @pokemon.image = pokemon_image
    @pokemon.name = name
    @pokemon.health = health
  end

  def create
    @pokemon = Pokemon.new(pokemon_params)

    @pokecenter = Pokecenter.find(params[:pokecenter_id])

    @pokemon.pokecenter = @pokecenter

    if @pokemon.save
      redirect_to pokecenter_path(@pokemon.pokecenter)
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def pokemon_params
    params.require(:pokemon).permit(:name, :image, :health)
  end

  def set_pokemon
    @pokemon = Pokemon.find(params[:id])
  end
end
