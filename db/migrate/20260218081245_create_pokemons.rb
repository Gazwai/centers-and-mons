class CreatePokemons < ActiveRecord::Migration[8.1]
  def change
    create_table :pokemons do |t|
      t.string :name
      t.string :image
      t.integer :health, default: 1
      t.references :pokecenter, null: false, foreign_key: true

      t.timestamps
    end
  end
end
