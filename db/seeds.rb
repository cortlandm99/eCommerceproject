# AdminUser.create!(email: 'admin@example.com', password: 'password', password_confirmation: 'password') if Rails.env.development?
require "uri"
require "open-uri"

Product.destroy_all

image_client = Pexels::Client.new

Category.find_each do |category|
  20.times do
    p = Product.create!(
        name: Faker::Commerce.product_name,
        description: Faker::Lorem.sentence(word_count: 15),
        price: Faker::Commerce.price(range: 1000..100_000).to_i,
        stock_quantity: Faker::Number.between(from: 10, to: 100),
        category: category
    )

    pexel_response = image_client.photos.search(p.name)
    downloaded_image = URI.parse(pexel_response.photos[0].src["medium"]).open
    p.image.attach(io: downloaded_image, filename: "m-#{p.name}.jpg")
  end
end

puts "Products created for #{Category.count} categories!"

# StaticPage.find_or_create_by(title: "About") do |page|
#   page.content = "Welcome to the About page!"
# end

# StaticPage.find_or_create_by(title: "Contact") do |page|
#   page.content = "Welcome to the Contact page!"
# end
