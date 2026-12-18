require "test_helper"

class ProductTest < ActiveSupport::TestCase
  setup do
    @category = categories(:one)
  end

  test "should be valid with a name" do
  category = Category.new(
    name: "Brand New Category 48291",
    description: "Test category"
  )

  assert category.valid?, category.errors.full_messages.to_s
end

  test "should require a name" do
    product = Product.new(
      category: @category,
      price: 29.99,
      sku: "TEST-002"
    )

    assert_not product.valid?
  end

  test "should require a positive price" do
    product = Product.new(
      category: @category,
      name: "Jacket",
      price: 0,
      sku: "TEST-003"
    )

    assert_not product.valid?
  end
end
