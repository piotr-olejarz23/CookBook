Recipe.delete_all

file_path = Rails.root.join("db/recipes.json")
data = JSON.parse(File.read(file_path))

data.each do |row|
  Recipe.create!(
    title: row["title"],
    cook_time: row["cook_time"],
    prep_time: row["prep_time"],
    ratings: row["ratings"],
    cuisine: row["cuisine"],
    category: row["category"],
    author: row["author"],
    image: row["image"],
    ingredients: row["ingredients"]
  )
end
