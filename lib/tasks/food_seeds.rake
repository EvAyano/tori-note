namespace :db do
  desc "Seed some example foods"
  task seed_foods: :environment do
    samples = [
      { name: "Chicken Curry", category: "Indian" },
      { name: "Chicken Tacos", category: "Mexican" },
      { name: "Grilled Chicken Salad", category: "no category" },
    ]

    created = 0
    samples.each do |attrs|
      food = Food.find_or_create_by(name: attrs[:name]) do |f|
        f.category = attrs[:category]
      end
      created += 1 if food.persisted?
    end

    puts "Seeded #{created} foods"
  end
end


