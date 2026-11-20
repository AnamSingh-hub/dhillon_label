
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
