class RecipesController < ApplicationController
  def index
    if query.present?
      @pagy, @recipes = pagy(Recipe.search_by_ingredients(query))
    else
      @recipes = []
    end
  end

  def show
    @recipe = Recipe.find(params[:id])
  end

  private

  def query
    params[:query]
  end
end
