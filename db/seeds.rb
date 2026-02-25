# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require 'faker'

puts "Nettoyage de la base de données..."
Flat.destroy_all

puts "Création de 4 appartements magnifiques..."

4.times do |i|
  flat = Flat.create!(
    name: "#{Faker::Address.city} #{['Loft', 'Studio', 'Garden Flat', 'Penthouse'].sample}",
    address: Faker::Address.full_address,
    description: "A lovely feel for this #{Faker::Adjective.positive} dwelling. Includes #{rand(1..4)} bedrooms, open plan living area, and a #{Faker::Construction.material.downcase} kitchen.",
    price_per_night: rand(50..250),
    number_of_guests: rand(1..6)
  )
  puts " Appartement '#{flat.name}' créé !"
end

puts "Terminé ! #{Flat.count} appartements disponibles."
