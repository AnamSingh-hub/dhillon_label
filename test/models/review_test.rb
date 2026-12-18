require "test_helper"

class ReviewTest < ActiveSupport::TestCase
  test "valid review" do
    assert reviews(:one).valid?
  end

  test "rating must be between 1 and 5" do
    review = reviews(:one)
    review.rating = 6

    assert_not review.valid?
  end

  test "title is required" do
    review = reviews(:one)
    review.title = ""

    assert_not review.valid?
  end

  test "user can only review a product once" do
    review = Review.new(
      user: reviews(:one).user,
      product: reviews(:one).product,
      rating: 4,
      title: "Another review"
    )

    assert_not review.valid?
  end
end
