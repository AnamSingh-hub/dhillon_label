require "test_helper"
require "ostruct"
require "minitest/mock"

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

  test "signed in user can create an order and redirect to Stripe" do
    sign_in users(:one)

    product = products(:one)

    post add_cart_path(product.id)

    fake_stripe_session = OpenStruct.new(
      id: "cs_test_fake_session_123",
      url: "https://checkout.stripe.com/c/pay/cs_test_fake_session_123"
    )

    Stripe::Checkout::Session.stub(
      :create,
      fake_stripe_session
    ) do
      assert_difference("Order.count", 1) do
        assert_difference("OrderItem.count", 1) do
          post checkout_path, params: {
            order: {
              full_name: "Test Customer",
              email: "customer@example.com",
              phone: "2045551234",
              shipping_address: "123 Main Street",
              city: "Winnipeg",
              province_id: provinces(:manitoba).id,
              postal_code: "R3B 1A1"
            }
          }
        end
      end
    end

    order = Order.last

    assert_equal "cs_test_fake_session_123", order.stripe_checkout_session_id
    assert_equal "pending", order.status
    assert_equal "https://checkout.stripe.com/c/pay/cs_test_fake_session_123", response.location
    assert_response :redirect
  end
end
