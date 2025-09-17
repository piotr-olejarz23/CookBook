class AddIndexToRecipes < ActiveRecord::Migration[8.0]
  def change
    add_index :recipes,
               "to_tsvector('english', ingredients::text)",
               name: "index_recipes_on_ingredients",
               using: :gin
  end
end
