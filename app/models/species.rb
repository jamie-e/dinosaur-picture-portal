class Species < ApplicationRecord
  enum :classification, %i[
    dinosaur
    fish
    flying_reptile
    mammal
    marine_reptile
    synapsid
    miscellaneous
  ]

  validates :name, presence: true
  validates :classification, presence: true
end
