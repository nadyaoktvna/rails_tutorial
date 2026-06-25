# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# 1. Buat satu akun utama milikmu (Bisa disesuaikan nama dan emailnya)
User.create!(name:  "Admin Bali",
             email: "admin@gmail.com",
             password:              "password123",
             password_confirmation: "password123",
             admin: true,
             activated: true,
             activated_at: Time.zone.now)

# 2. Perintahkan Faker membuat 99 akun palsu
99.times do |n|
  name  = Faker::Name.name
  email = "pengguna-#{n+1}@example.com"
  password = "password123"

  User.create!(name:  name,
               email: email,
               password:              password,
               password_confirmation: password,
               activated: true,
               activated_at: Time.zone.now  )
end
