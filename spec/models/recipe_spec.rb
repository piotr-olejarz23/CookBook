describe Recipe do
  context "validations" do
    subject { Recipe.new(title: "Delicious Pizza", ingredients: [ "cheese", "dough" ]) }

    it "is valid with valid attributes" do
      expect(subject).to be_valid
    end

    it "is not valid without a title" do
      subject.title = nil
      expect(subject).not_to be_valid
    end

    it "is not valid without ingredients" do
      subject.ingredients = nil
      expect(subject).not_to be_valid
    end
  end

  context ".search_by_ingredients" do
    let(:cheese_pizza) { Recipe.create!(title: "Cheese Pizza", ingredients: [ "cheese", "dough", "tomato" ]) }
    let(:pepper_pizza) { Recipe.create!(title: "Pepperoni Pizza", ingredients: [ "pepperoni", "cheese", "dough" ]) }
    let(:chicken_soup) { Recipe.create!(title: "Chicken Soup", ingredients: [ "chicken", "noodles", "water" ]) }

    it "returns recipes containing a single matching ingredient" do
      results = Recipe.search_by_ingredients("cheese")
      expect(results).to contain_exactly(cheese_pizza, pepper_pizza)
    end

    it "returns recipes containing ALL matching ingredients (AND logic)" do
      results = Recipe.search_by_ingredients("cheese dough")
      expect(results).to contain_exactly(cheese_pizza, pepper_pizza)
    end

    it "returns only recipes that contain all specified ingredients" do
      results = Recipe.search_by_ingredients("pepperoni cheese")
      expect(results).to contain_exactly(pepper_pizza)
    end

    it "returns an empty collection if no recipes match all ingredients" do
      results = Recipe.search_by_ingredients("cheese chicken")
      expect(results).to be_empty
    end

    it "returns recipes matching a prefix" do
      results = Recipe.search_by_ingredients("chick")
      expect(results).to contain_exactly(chicken_soup)
    end

    it "returns an empty collection when no recipes match" do
      results = Recipe.search_by_ingredients("pineapple")
      expect(results).to be_empty
    end
  end
end
