class CreatePokecenters < ActiveRecord::Migration[8.1]
  def change
    create_table :pokecenters do |t|
      t.string :location

      t.timestamps
    end
  end
end
