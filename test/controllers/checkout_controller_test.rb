require "test_helper"

class CheckoutControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "checkout page redirects guest users to sign in" do
    get new_checkout_path
    assert_redirected_to new_user_session_path
  end

  test "order confirmation redirects guest users to sign in" do
    get checkout_path
    assert_redirected_to new_user_session_path
  end

  test "signed in user can place an order" do
    sign_in users(:one)

    product = products(:one)

    post add_cart_path(product.id)

    assert_difference("Order.count", 1) do
      assert_difference("OrderItem.count", 1) do
        post checkout_path, params: {
          order: {
            full_name: "Test Customer",
            email: "customer@example.com",
            phone: "2045551234",
            shipping_address: "123 Main Street",
            city: "Winnipeg",
            province: "Manitoba",
            postal_code: "R3B 1A1"
          }
        }
      end
    end

    assert_redirected_to checkout_path

    follow_redirect!
    assert_response :success
    assert_select "h1", "ORDER CONFIRMED"
  end
end