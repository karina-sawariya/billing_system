# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Product.create!(
  name: "Pen",
  product_code: "PEN001",
  available_stock: 100,
  price: 10.0,
  tax_percentage: 5
)

Product.create!(
  name: "Notebook",
  product_code: "NOTE001",
  available_stock: 50,
  price: 50.0,
  tax_percentage: 12
)

Denomination.create(value:500, available_count:40)
Denomination.create(value:200, available_count:25)
Denomination.create!(value: 100, available_count: 35)
Denomination.create!(value: 50, available_count: 28)
Denomination.create!(value: 20, available_count: 60)
Denomination.create!(value: 10, available_count: 30)
Denomination.create(value:5, available_count:35)
Denomination.create(value:2, available_count:28)
Denomination.create(value:1, available_count:78)