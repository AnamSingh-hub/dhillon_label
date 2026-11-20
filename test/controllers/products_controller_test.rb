
require "test_helper"

class ProductsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get products_url
    assert_response :success
  end

  test "should get show" do
    get product_url(products(:one))
    assert_response :success
  end

  test "should search products by name" do
    get products_url, params: { search: "T-Shirt" }

    assert_response :success
    assert_select ".product-card h3", text: "Classic T-Shirt"
  end

  test "should filter products by category" do
    get products_url, params: { category_id: categories(:one).id }

    assert_response :success
    assert_select ".product-card h3", text: "Classic T-Shirt"
  end

  test "should show empty message when no products match" do
    get products_url, params: { search: "NonexistentProduct" }

    assert_response :success
    assert_select ".empty-products", text: "No products available yet."
  end
end
