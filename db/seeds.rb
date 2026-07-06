
# 1. Buat satu akun utama
User.create!(name:  "Admin Bali",
             email: "admin@gmail.com",
             password:              "password123",
             password_confirmation: "password123",
             admin: true,
             activated: true,
             activated_at: Time.zone.now)

# 2. Perintahkan Faker membuat 50 akun palsu
50.times do |n|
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

# 3. Perintahkan Faker membuat 5 microposts untuk setiap akun
users = User.order(:created_at).limit(50) 

users.each do |user|
  5.times do
    content = Faker::Lorem.sentence(word_count: 5)
    user.microposts.create!(content: content)
  end
end
