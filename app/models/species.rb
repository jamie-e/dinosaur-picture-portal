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

  def self.ransackable_attributes(_auth_object = nil)
    %w[name classification active]
  end

  def self.ransackable_associations(auth_object = nil)
    []
  end
end
