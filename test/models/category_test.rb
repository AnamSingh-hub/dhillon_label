require "test_helper"

class CategoryTest < ActiveSupport::TestCase
  test "should be valid with a name" do
    category = Category.new(name: "Unique Test Category 48291")
    assert category.valid?
  end

  test "should require a name" do
    category = Category.new(name: nil)
    assert_not category.valid?
  end

  test "should require a unique name" do
    Category.create!(name: "Women")

    duplicate = Category.new(name: "Women")
    assert_not duplicate.valid?
  end
end
