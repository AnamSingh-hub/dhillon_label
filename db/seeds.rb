
# --------------------------------------------------
# DHILLON LABEL - DATABASE SEEDS
# --------------------------------------------------

# Create store categories
categories = {
  "Men" => "Modern essentials for men.",
  "Women" => "Contemporary styles for women.",
  "Footwear" => "Shoes for every occasion.",
  "Accessories" => "Details that complete your look."
}

categories.each do |name, description|
  Category.find_or_create_by!(name: name) do |category|
    category.description = description
  end
end

# --------------------------------------------------
# DHILLON LABEL - ORIGINAL SAMPLE PRODUCTS
# --------------------------------------------------

products = [
  {
    name: "Classic Oversized T-Shirt",
    category: "Men",
    price: 39.99,
    sku: "DL-MEN-001",
    description: "A clean everyday essential.",
    image_path: "classic-oversized-tshirt.jpg"
  },
  {
    name: "Minimal Hoodie",
    category: "Men",
    price: 69.99,
    sku: "DL-MEN-002",
    description: "Comfort meets modern style.",
    image_path: "minimal-hoodie.jpg"
  },
  {
    name: "Everyday Women's Top",
    category: "Women",
    price: 44.99,
    sku: "DL-WOM-001",
    description: "A versatile wardrobe essential.",
    image_path: "womens-top.jpg"
  },
  {
    name: "Classic Women's Jacket",
    category: "Women",
    price: 89.99,
    sku: "DL-WOM-002",
    description: "A timeless layering piece.",
    image_path: "womens-jacket.jpg"
  },
  {
    name: "Urban Sneakers",
    category: "Footwear",
    price: 79.99,
    sku: "DL-FTW-001",
    description: "Designed for everyday movement.",
    image_path: "urban-sneakers.jpg"
  },
  {
    name: "Minimal Crossbody Bag",
    category: "Accessories",
    price: 49.99,
    sku: "DL-ACC-001",
    description: "A simple finishing touch.",
    image_path: "crossbody-bag.jpg"
  }
]

products.each do |attributes|
  category = Category.find_by!(name: attributes[:category])

  product = Product.find_or_initialize_by(sku: attributes[:sku])

  product.assign_attributes(
    name: attributes[:name],
    category: category,
    price: attributes[:price],
    description: attributes[:description],
    image_path: attributes[:image_path],
    active: true
  )

  product.save!
end

puts "DHILLON LABEL sample products created successfully!"

# --------------------------------------------------
# IMPORT FASHION PRODUCTS FROM DUMMYJSON
# Source: https://dummyjson.com/docs/products
# --------------------------------------------------

dummyjson_file = Rails.root.join("db/data/dummyjson_products.json")

if File.exist?(dummyjson_file)
  dummyjson_data = JSON.parse(File.read(dummyjson_file))

      category_mapping = {
    "mens-shirts" => "Men",
    "mens-watches" => "Men",
    "mens-shoes" => "Footwear",
    "womens-shoes" => "Footwear",
    "womens-bags" => "Women",
    "womens-dresses" => "Women",
    "womens-jewellery" => "Women",
    "womens-watches" => "Women",
    "tops" => "Women",
    "fragrances" => "Accessories",
    "sunglasses" => "Accessories",
    "sports-accessories" => "Accessories",
    "beauty" => "Accessories",
    "skin-care" => "Accessories",
    "mobile-accessories" => "Accessories"
  }

  fashion_categories = category_mapping.keys


  imported_products = dummyjson_data["products"].select do |item|
    fashion_categories.include?(item["category"])
  end

  imported_products.each do |item|
    store_category_name = category_mapping[item["category"]]
    store_category = Category.find_by!(name: store_category_name)

    product = Product.find_or_initialize_by(
      sku: "DUMMYJSON-#{item['id']}"
    )

    product.assign_attributes(
      name: item["title"],
      description: item["description"],
      price: item["price"],
      category: store_category,
      image_path: item["thumbnail"],
      active: true
    )

    product.save!
  end

  puts "DummyJSON fashion products imported: #{imported_products.length}"
else
  puts "DummyJSON dataset not found at db/data/dummyjson_products.json"
  puts "Skipping external product import."
end

# --------------------------------------------------
# FAKER - THIRD DATA SOURCE
# --------------------------------------------------

Faker::Config.random = Random.new(2026)

# Create 35 demo customers
35.times do |index|
  email = "demo.customer.#{index + 1}@dhillonlabel.com"

  user = User.find_or_initialize_by(email: email)


  if user.new_record?
    user.assign_attributes(
      first_name: Faker::Name.first_name,
      last_name: Faker::Name.last_name,
      phone: Faker::PhoneNumber.cell_phone,
      password: "DhillonDemo2026!",
      admin: false
    )
    user.save!
  end
end

# Create 30 product reviews
demo_users = User.where("email LIKE ?", "demo.customer.%@dhillonlabel.com").order(:email)
demo_products = Product.order(:id).limit(50)

30.times do |index|
  user = demo_users[index]
  product = demo_products[index]

  review = Review.find_or_initialize_by(
    user: user,
    product: product
  )

  review.assign_attributes(
    rating: (index % 5) + 1,
    title: Faker::Lorem.words(number: 3).join(" ").titleize,
    comment: Faker::Lorem.paragraph(sentence_count: 2)
  )

  review.save!
end

# Create 20 wishlist entries
20.times do |index|
  user = demo_users[index]
  product = demo_products[index + 30]

  WishlistItem.find_or_create_by!(
    user: user,
    product: product
  )
end

puts "Faker customers created: #{demo_users.count}"
puts "Faker reviews created: #{Review.count}"
puts "Faker wishlist entries created: #{WishlistItem.count}"

# --------------------------------------------------
# SEED SUMMARY
# --------------------------------------------------

puts "DHILLON LABEL seeding completed!"
puts "Total categories: #{Category.count}"
puts "Total products: #{Product.count}"
