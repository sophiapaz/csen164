# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Cartitem.destroy_all
Cart.destroy_all

User.destroy_all
#seeding users
#Admin user
User.create!(
    userid: "admin",
    password: "123",
    admin: true
)

#Regular User
User.create!(
    userid: "user1",
    password: "456",
    admin: false
)

User.create!(
    userid: "user2",
    password: "789",
    admin: false
)

#creating products
Product.delete_all
Product.create!(name: "Ice Cold Boba", 
    description: 
    %{
        Pingu's favorite drink during the summer! 
    },
    image: "boba.jpg",
    price: 6.99)

Product.create!(name: "Digi Camera",
    description:
    %{
        Capture fun memories with this awesome camera!
    },
    image: "camera.jpg",
    price: 20.99)

Product.create!(name: "Blueberry Popcisle",
    description:
    %{
        A sweet treat to cool you down!
    },
    image: "pop.jpg",
    price: 4.99)

Product.create!(name: "Ocean Tea",
    description:
    %{
        Tea as cool as the ocean!
    },
    image: "tea.jpg",
    price: 2.99)