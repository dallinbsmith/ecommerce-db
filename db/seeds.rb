# Clear existing data
puts "Clearing existing data..."
[Review, OrderItem, Order, Product, Category, Customer].each(&:delete_all)

puts "Creating categories..."
# Create hierarchical categories
electronics = Category.create!(name: "Electronics", description: "Electronic devices and accessories")
computers = Category.create!(name: "Computers", description: "Laptops and desktops", parent: electronics)
Category.create!(name: "Laptops", description: "Portable computers", parent: computers)
Category.create!(name: "Desktops", description: "Desktop computers", parent: computers)

phones = Category.create!(name: "Phones", description: "Mobile phones and accessories", parent: electronics)
Category.create!(name: "Smartphones", description: "Smart mobile phones", parent: phones)
Category.create!(name: "Phone Cases", description: "Protective phone cases", parent: phones)

clothing = Category.create!(name: "Clothing", description: "Apparel and fashion")
Category.create!(name: "Men's Clothing", description: "Clothing for men", parent: clothing)
Category.create!(name: "Women's Clothing", description: "Clothing for women", parent: clothing)

books = Category.create!(name: "Books", description: "Physical and digital books")
Category.create!(name: "Fiction", description: "Fiction books", parent: books)
Category.create!(name: "Non-Fiction", description: "Non-fiction books", parent: books)

puts "Created #{Category.count} categories"

puts "Creating products..."
products_data = [
  { name: "MacBook Pro 16", category: Category.find_by(name: "Laptops"), price: 2499.99, sku: "MBP16-001", stock: 25 },
  { name: "Dell XPS 15", category: Category.find_by(name: "Laptops"), price: 1899.99, sku: "DXPS15-001", stock: 30 },
  { name: "ThinkPad X1 Carbon", category: Category.find_by(name: "Laptops"), price: 1699.99, sku: "TPX1C-001", stock: 20 },
  { name: "iPhone 15 Pro", category: Category.find_by(name: "Smartphones"), price: 999.99, sku: "IP15P-001", stock: 50 },
  { name: "Samsung Galaxy S24", category: Category.find_by(name: "Smartphones"), price: 899.99, sku: "SGS24-001", stock: 45 },
  { name: "Google Pixel 8", category: Category.find_by(name: "Smartphones"), price: 699.99, sku: "GP8-001", stock: 35 },
  { name: "Leather Phone Case", category: Category.find_by(name: "Phone Cases"), price: 29.99, sku: "LPC-001", stock: 100 },
  { name: "Silicone Phone Case", category: Category.find_by(name: "Phone Cases"), price: 19.99, sku: "SPC-001", stock: 150 },
  { name: "Men's T-Shirt", category: Category.find_by(name: "Men's Clothing"), price: 24.99, sku: "MTS-001", stock: 200 },
  { name: "Men's Jeans", category: Category.find_by(name: "Men's Clothing"), price: 59.99, sku: "MJ-001", stock: 120 },
  { name: "Women's Dress", category: Category.find_by(name: "Women's Clothing"), price: 79.99, sku: "WD-001", stock: 80 },
  { name: "Women's Blouse", category: Category.find_by(name: "Women's Clothing"), price: 44.99, sku: "WB-001", stock: 90 },
  { name: "The Great Gatsby", category: Category.find_by(name: "Fiction"), price: 14.99, sku: "TGG-001", stock: 60 },
  { name: "1984", category: Category.find_by(name: "Fiction"), price: 13.99, sku: "1984-001", stock: 55 },
  { name: "Sapiens", category: Category.find_by(name: "Non-Fiction"), price: 18.99, sku: "SAP-001", stock: 40 },
  { name: "Educated", category: Category.find_by(name: "Non-Fiction"), price: 16.99, sku: "EDU-001", stock: 45 }
]

products = products_data.map do |data|
  Product.create!(
    name: data[:name],
    category: data[:category],
    price: data[:price],
    sku: data[:sku],
    stock_quantity: data[:stock],
    description: "High-quality #{data[:name]}"
  )
end

puts "Created #{Product.count} products"

puts "Creating customers..."
customers_data = [
  { name: "John Doe", email: "john.doe@example.com", city: "New York", state: "NY", phone: "555-0101" },
  { name: "Jane Smith", email: "jane.smith@example.com", city: "Los Angeles", state: "CA", phone: "555-0102" },
  { name: "Bob Johnson", email: "bob.johnson@example.com", city: "Chicago", state: "IL", phone: "555-0103" },
  { name: "Alice Williams", email: "alice.williams@example.com", city: "Houston", state: "TX", phone: "555-0104" },
  { name: "Charlie Brown", email: "charlie.brown@example.com", city: "Phoenix", state: "AZ", phone: "555-0105" },
  { name: "Diana Prince", email: "diana.prince@example.com", city: "Philadelphia", state: "PA", phone: "555-0106" },
  { name: "Eve Davis", email: "eve.davis@example.com", city: "San Antonio", state: "TX", phone: "555-0107" },
  { name: "Frank Miller", email: "frank.miller@example.com", city: "San Diego", state: "CA", phone: "555-0108" },
  { name: "Grace Lee", email: "grace.lee@example.com", city: "Dallas", state: "TX", phone: "555-0109" },
  { name: "Henry Wilson", email: "henry.wilson@example.com", city: "San Jose", state: "CA", phone: "555-0110" }
]

customers = customers_data.map { |data| Customer.create!(data) }

puts "Created #{Customer.count} customers"

puts "Creating orders and order items..."
order_count = 0
30.times do |i|
  customer = customers.sample
  order_date = rand(90).days.ago

  order = Order.create!(
    customer: customer,
    order_date: order_date,
    status: [:pending, :processing, :shipped, :delivered].sample
  )

  # Each order has 1-4 items
  selected_products = products.sample(rand(1..4))
  selected_products.each do |product|
    quantity = rand(1..3)

    OrderItem.create!(
      order: order,
      product: product,
      quantity: quantity
    )
  end

  # Update order total after items are added
  order.update_total!
  order_count += 1
end

puts "Created #{Order.count} orders with #{OrderItem.count} order items"

puts "Creating reviews..."
review_count = 0
products.each do |product|
  # Each product gets 2-5 reviews from different customers
  rand(2..5).times do
    customer = customers.sample
    next if Review.exists?(product: product, customer: customer)

    Review.create!(
      product: product,
      customer: customer,
      rating: rand(1..5),
      comment: ["Great product!", "Excellent quality", "Very satisfied", "Could be better", "Not what I expected"].sample
    )
    review_count += 1
  end
end

puts "Created #{Review.count} reviews"

puts "\n=== Database Seeding Complete ==="
puts "Categories: #{Category.count}"
puts "Products: #{Product.count}"
puts "Customers: #{Customer.count}"
puts "Orders: #{Order.count}"
puts "Order Items: #{OrderItem.count}"
puts "Reviews: #{Review.count}"
