# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
bill = Bill.create!(
  name: "Sushi Night",
  event_date: Date.current,
  service_amount: 480
)

people = %w[Иван Маша Антон Лена].map do |name|
  bill.people.create!(name: name)
end

items = [
  [ "Филадельфия", 890, people[0], people[1] ],
  [ "Том ям", 720, people[2] ],
  [ "Лимонад", 350, people[1], people[3] ],
  [ "Сет роллов", 2400, people[0], people[1], people[2], people[3] ],
  [ "Десерт", 540, people[3] ]
]

items.each do |name, price, *eaters|
  item = bill.items.create!(name: name, price: price, quantity: 1)
  eaters.each { |person| item.shares.create!(person: person) }
end
