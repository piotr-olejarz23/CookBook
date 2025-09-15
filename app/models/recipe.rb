class Recipe < ApplicationRecord
  include PgSearch::Model

  pg_search_scope :search_by_ingredients,
    against: :ingredients,
    using: {
      tsearch: {
        any_word: false,
        prefix: true,
        dictionary: "english"
      }
    }
end
