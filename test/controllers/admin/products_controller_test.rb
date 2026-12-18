require "test_helper"

class Admin::ProductsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  # GUEST ACCESS TESTS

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
      product: {
        name: "Test Product",
        category_id: categories(:one).id,
        price: 29.99,
        sku: "TEST-GUEST"
      }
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

  # REGULAR CUSTOMER ACCESS TESTS

  test "regular customer cannot access admin products" do
    sign_in users(:two)

    get admin_products_path

    assert_redirected_to root_path
  end

  test "regular customer cannot create a product" do
    sign_in users(:two)

    post admin_products_path, params: {
      product: {
        name: "Unauthorized Product",
        category_id: categories(:one).id,
        price: 29.99,
        sku: "TEST-CUSTOMER"
      }
    }

    assert_redirected_to root_path
    assert_not Product.exists?(sku: "TEST-CUSTOMER")
  end

  # ADMIN ACCESS TESTS

  test "admin can access product index" do
    sign_in users(:one)

    get admin_products_path

    assert_response :success
  end

  test "admin can access new product page" do
    sign_in users(:one)

    get new_admin_product_path

    assert_response :success
  end

  test "admin can create a product" do
    sign_in users(:one)

    assert_difference("Product.count", 1) do
      post admin_products_path, params: {
        product: {
          name: "Luxury Test Jacket",
          description: "Test jacket for admin CRUD",
          category_id: categories(:one).id,
          price: 149.99,
          sku: "ADMIN-TEST-001",
          active: true
        }
      }
    end

    assert_redirected_to admin_products_path

    product = Product.find_by(sku: "ADMIN-TEST-001")
    assert_not_nil product
    assert_equal "Luxury Test Jacket", product.name
  end

  test "admin can access edit product page" do
    sign_in users(:one)

    get edit_admin_product_path(products(:one))

    assert_response :success
  end

  test "admin can update a product" do
    sign_in users(:one)

    patch admin_product_path(products(:one)), params: {
      product: {
        name: "Updated Classic T-Shirt"
      }
    }

    assert_redirected_to admin_products_path

    products(:one).reload
    assert_equal "Updated Classic T-Shirt", products(:one).name
  end

  test "admin can delete an unlinked product" do
    sign_in users(:one)

    product = Product.create!(
      name: "Delete Test Product",
      description: "Temporary product for delete test",
      category: categories(:one),
      price: 19.99,
      sku: "ADMIN-DELETE-001",
      active: true
    )

    assert_difference("Product.count", -1) do
      delete admin_product_path(product)
    end

    assert_redirected_to admin_products_path
  end
end
