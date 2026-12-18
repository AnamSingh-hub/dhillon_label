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

  test "should show new arrivals first" do
    old_product = products(:one)

    old_product.update_columns(
      created_at: 5.days.ago,
      updated_at: 5.days.ago
    )

    new_product = Product.create!(
      category: old_product.category,
      name: "New Arrival Test",
      description: "New product",
      price: 39.99,
      sku: "DL-NEW-001",
      active: true,
      created_at: 2.days.ago,
      updated_at: 2.days.ago
    )

    get products_url, params: { filter: "new_arrivals" }

    assert_response :success

    displayed_names = css_select(".product-card h3").map(&:text)
    assert_equal new_product.name, displayed_names.first
  end

  test "should show recently updated products first" do
    old_product = products(:one)

    updated_product = Product.create!(
      category: old_product.category,
      name: "Recently Updated Test",
      description: "Updated product",
      price: 49.99,
      sku: "DL-UPD-001",
      active: true,
      created_at: 3.days.ago,
      updated_at: Time.current
    )

    get products_url, params: { filter: "recently_updated" }

    assert_response :success

    displayed_names = css_select(".product-card h3").map(&:text)
    assert_equal updated_product.name, displayed_names.first
  end
end
