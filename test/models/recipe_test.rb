require "test_helper"

class RecipeTest < ActiveSupport::TestCase
  setup do
    @recipe = Recipe.new(
      name: "Chocolate Cake",
      ingredients: "Flour, Sugar, Cocoa Powder, Eggs, Milk",
      made_by: "John Doe",
      time: 60,
      instruction: "Mix all ingredients and bake for 60 minutes"
    )
  end

  test "recipe should be valid" do
    assert @recipe.valid?
  end

  test "name should be present" do
    @recipe.name = ""
    assert_not @recipe.valid?
  end

  test "ingredients should be present" do
    @recipe.ingredients = ""
    assert_not @recipe.valid?
  end

  test "made_by should be present" do
    @recipe.made_by = ""
    assert_not @recipe.valid?
  end

  test "time should be present" do
    @recipe.time = nil
    assert_not @recipe.valid?
  end

  test "instruction should be present" do
    @recipe.instruction = ""
    assert_not @recipe.valid?
  end

  test "time should be a positive integer" do
    @recipe.time = -1
    assert_not @recipe.valid?
    @recipe.time = 0
    assert_not @recipe.valid?
    @recipe.time = 1
    assert @recipe.valid?
  end

  test "name should not be too long" do
    @recipe.name = "a" * 101
    assert_not @recipe.valid?
  end

  test "made_by should not be too long" do
    @recipe.made_by = "a" * 101
    assert_not @recipe.valid?
  end
end
