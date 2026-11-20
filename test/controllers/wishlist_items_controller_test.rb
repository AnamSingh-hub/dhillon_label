
require "test_helper"

class WishlistItemsControllerTest < ActionDispatch::IntegrationTest
  test "should redirect to login when accessing wishlist" do
    get wishlist_items_url
    assert_redirected_to new_user_session_url
  end

  test "should redirect to login when adding a wishlist item" do
    post wishlist_items_url, params: { product_id: products(:one).id }
    assert_redirected_to new_user_session_url
  end
end
