require "test_helper"

class SpeciesTest < ActiveSupport::TestCase
  test "should be valid" do
    species = Species.new(name: "Ceratosaurus", classification: "dinosaur", active: true)
    assert species.valid?
  end

  test "should be invalid without a name" do
    species = Species.new(classification: "dinosaur", active: true)
    assert_not species.valid?
  end

  test "should be invalid without a classification" do
    species = Species.new(name: "Ceratosaurus", active: true)
    assert_not species.valid?
  end
end
