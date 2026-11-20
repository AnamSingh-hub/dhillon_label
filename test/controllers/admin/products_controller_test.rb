require "test_helper"

class Admin::ProductsControllerTest < ActionDispatch::IntegrationTest
  test "guest cannot access admin product index" do
    get admin_products_path
    assert_redirected_to new_user_session_path
  end

  test "guest cannot access new product page" do
    get new_admin_product_path
    assert_redirected_to new_user_session_path
  end

  test "guest cannot create a product" do
    post admin_products_path, params: {
      product: { name: "Test Product" }
    }

    assert_redirected_to new_user_session_path
  end

  test "guest cannot edit a product" do
    get edit_admin_product_path(products(:one))
    assert_redirected_to new_user_session_path
  end

  test "guest cannot update a product" do
    patch admin_product_path(products(:one)), params: {
      product: { name: "Updated Product" }
    }

    assert_redirected_to new_user_session_path
  end

  test "guest cannot delete a product" do
    delete admin_product_path(products(:one))
    assert_redirected_to new_user_session_path
  end
end