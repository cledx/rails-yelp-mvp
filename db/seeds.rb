# 1. Clean the database 🗑️
puts "Cleaning database..."
Restaurant.destroy_all

# 2. Create the instances 🏗️
puts "Creating restaurants..."

CATEGORIES = ["chinese", "italian", "japanese", "french", "belgian"]
REVIEWS = [
  "The food was absolutely delicious and the service was wonderful.",
  "Everything arrived cold and the staff seemed annoyed to help us.",
  "Great portions and great flavours made this a fantastic meal.",
  "The restaurant was dirty and the food tasted rushed and bland.",
  "Lovely atmosphere with food that exceeded expectations.",
  "It took forever to get our order and it wasn’t even correct.",
  "One of the best dining experiences I’ve had in years.",
  "The dishes were overpriced for the quality we received.",
  "Fresh ingredients and beautifully prepared meals throughout.",
  "Service was slow but the food was pretty good overall.",
  "Incredible flavours that kept us talking about the meal afterward.",
  "The server forgot our drinks and the food was undercooked.",
  "Affordable prices with surprisingly high quality food.",
  "Everything tasted like it came from a freezer.",
  "Warm welcoming staff and excellent home-style cooking.",
  "The food was okay but nothing memorable.",
  "Perfectly cooked dishes and fast friendly service.",
  "Long wait times with very small portions.",
  "A hidden gem with amazing flavours.",
  "The meal was disappointing and not worth the price.",
  "Fantastic presentation and even better taste.",
  "Food arrived late and lacked seasoning.",
  "Great value for money with consistently good meals.",
  "Poor service ruined what could have been a good dinner.",
  "Absolutely loved everything we ordered."
]
RATINGS = [
  5,  # delicious and wonderful
  1,  # cold food and rude staff
  5,  # fantastic meal
  1,  # dirty and bland
  5,  # exceeded expectations
  1,  # slow and wrong order
  5,  # best experience
  2,  # overpriced and poor quality
  5,  # fresh and beautiful
  3,  # slow but decent food
  5,  # incredible flavours
  1,  # forgotten drinks and undercooked
  4,  # affordable and good quality
  1,  # freezer food
  5,  # warm staff and great cooking
  3,  # just okay
  5,  # perfect dishes
  2,  # long waits and small portions
  5,  # hidden gem
  1,  # disappointing meal
  5,  # fantastic presentation
  2,  # late and bland
  4,  # great value
  1,  # poor service
  5   # loved everything
]


10.times do
  new_restaurant = Restaurant.new(
    name: Faker::Restaurant.name,
    address: Faker::Address.full_address,
    phone_number: Faker::PhoneNumber.cell_phone,
    category: CATEGORIES.sample
  )
  new_restaurant.save!
  puts "Restaurant: #{new_restaurant.name}"
  puts "Category: #{new_restaurant.category}"
  puts "Phone Number: #{new_restaurant.phone_number}"
  puts "Address: #{new_restaurant.address}"
  puts "-----------------------------------------------------------"
  5.times do
    i = rand(25)
    new_review = Review.new(
      content: REVIEWS[i],
      rating: RATINGS[i],
      restaurant_id: new_restaurant[:id]
    )
    new_review.save!
    puts "New Review:"
    puts "#{new_review.content}"
    puts "Rating: #{new_review.rating}"
    puts "Restaurant ID: #{new_review[:restaurant_id]}"
    puts '**************************************************************'
  end
end

# 3. Display a message 🎉
puts "Finished! Created #{Restaurant.count} restaurants."


