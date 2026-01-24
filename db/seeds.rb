require 'faker'

puts "Cleaning database..."
Product.destroy_all

puts "Creating products..."

10.times do
  product = Product.create!(
    name: Faker::Book.title,
    description: Faker::Lorem.paragraph,
    completed: Faker::Boolean.boolean
  )

  puts "Created product: #{product.name}"
end

puts "Done! Total products: #{Product.count}"