class PokecentersController < ApplicationController
  def index
    @pokecenters = Pokecenter.all
  end

  def show
    @pokecenter = Pokecenter.find(params[:id])
  end
end
