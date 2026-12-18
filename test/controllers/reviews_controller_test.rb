require "test_helper"

class ReviewsControllerTest < ActionDispatch::IntegrationTest
  test "guest cannot create a review" do
    product = products(:one)

    post product_reviews_path(product), params: {
      review: {
        rating: 5,
        title: "Great product",
        comment: "Excellent quality."
      }
    }

    assert_redirected_to new_user_session_path
  end

  test "guest cannot update a review" do
    product = products(:one)

    patch product_review_path(product, reviews(:one)), params: {
      review: { title: "Updated title" }
    }

    assert_redirected_to new_user_session_path
  end

  test "guest cannot delete a review" do
    product = products(:one)

    delete product_review_path(product, reviews(:one))

    assert_redirected_to new_user_session_path
  end
end
