
require "test_helper"

class WishlistItemTest < ActiveSupport::TestCase
  test "should create a valid wishlist item" do
    wishlist_item = WishlistItem.new(
      user: users(:two),
      product: products(:one)
    )

    assert wishlist_item.valid?
  end

  test "should not allow the same product twice for one user" do
    wishlist_item = WishlistItem.new(
      user: users(:one),
      product: products(:one)
    )

    assert_not wishlist_item.valid?
    assert_includes wishlist_item.errors[:product_id],
                    "is already in your wishlist"
  end

  test "should belong to a user" do
    assert_equal users(:one), wishlist_items(:one).user
  end

  test "should belong to a product" do
    assert_equal products(:one), wishlist_items(:one).product
  end
end

