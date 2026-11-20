require "test_helper"

class CheckoutControllerTest < ActionDispatch::IntegrationTest
  test "checkout page redirects guest users to sign in" do
    get new_checkout_path
    assert_redirected_to new_user_session_path
  end

  test "order confirmation redirects guest users to sign in" do
    get checkout_path
    assert_redirected_to new_user_session_path
  end
end