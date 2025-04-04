# AdminUser.create!(email: 'admin@example.com', password: 'password', password_confirmation: 'password') if Rails.env.development?

Category.find_each do |category|
  20.times do
    Product.create!(
      name: Faker::Commerce.product_name,
      description: Faker::Lorem.sentence(word_count: 15),
      price: Faker::Commerce.price(range: 10.99..500.99),
      stock_quantity: Faker::Number.between(from: 10, to: 100),
      category: category
    )
  end
end

puts "Products created for #{Category.count} categories!"

# StaticPage.find_or_create_by(title: "About") do |page|
#   page.content = "Welcome to the About page!"
# end

# StaticPage.find_or_create_by(title: "Contact") do |page|
#   page.content = "Welcome to the Contact page!"
# end
