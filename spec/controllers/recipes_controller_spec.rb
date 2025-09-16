describe RecipesController, type: :controller do
  let(:recipe) { Recipe.create!(title: "Cheese Pizza", ingredients: [ "cheese", "dough", "tomato" ]) }

  describe '#index' do
    it 'returns a successful response' do
      get :index
      expect(response).to be_successful
    end
  end

  describe '#show' do
    it 'returns a successful response' do
      get :show, params: { id: recipe.id }
      expect(response).to be_successful
    end

    it 'returns an error when ID does not exist' do
      expect { get :show, params: { id: 999999 } }.not_to raise_error(ActiveRecord::RecordNotFound)
      expect(response).to have_http_status(:not_found)
    end
  end
end
