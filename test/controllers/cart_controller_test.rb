
require "test_helper"

class CartControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get cart_url
    assert_response :success
  end

  test "should add a product to cart" do
    product = products(:one)

    post add_cart_url(product)
    assert_redirected_to cart_url

    follow_redirect!
    assert_select ".cart-item-info h3", text: product.name
  end

  test "should update product quantity" do
    product = products(:one)

    post add_cart_url(product)
    patch update_cart_url(product), params: { quantity: 3 }

    follow_redirect!
    assert_select ".cart-summary", text: /89\.97/
  end

  test "should remove a product from cart" do
    product = products(:one)

    post add_cart_url(product)
    delete remove_cart_url(product)

    follow_redirect!
    assert_select ".empty-cart h2", text: "Your cart is empty."
  end
end
