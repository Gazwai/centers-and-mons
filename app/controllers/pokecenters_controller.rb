class PokecentersController < ApplicationController
  before_action :set_pokecenter, only: [:show]

  def index
    @pokecenters = Pokecenter.all
  end

  def show
  end

  private

  def set_pokecenter
    @pokecenter = Pokecenter.find(params[:id])
  end
end
