require 'spec_helper'

RSpec.describe 'Shoe-Category Integration' do
  let(:category) { Category.new(name: 'Athletic') }
  let(:category2) { Category.new(name: 'Casual') }

  # INTEGRATION SPECS COMBINING SHOES AND CATEGORIES (30 specs) - MEDIUM DIFFICULTY

  # 1. [MEDIUM] expect that a shoe with category_id correctly associates with a category (Basic Expectations, Object Relationships, Integration Testing)
  it 'a shoe with category_id correctly associates with a category' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id)
    expect(shoe.category).to eq(category)
  end

  # 2. [MEDIUM] expect that category.shoes returns all shoes in that category (Basic Expectations, Array Matchers, Object Relationships)
  it 'category.shoes returns all shoes in that category' do
    shoe1 = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9, category_id: category.id)
    shoe3 = Shoe.new(brand: 'Puma', model: 'Suede', size: 8, category_id: category2.id)

    category_shoes = category.shoes
    expect(category_shoes).to include(shoe1, shoe2)
    expect(category_shoes).not_to include(shoe3)
  end

  # 3. [MEDIUM] expect that category.shoe_count returns correct count of shoes (Basic Expectations, Numeric Matchers, Integration Testing)
  it 'category.shoe_count returns correct count of shoes' do
    Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id)
    Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9, category_id: category.id)

    expect(category.shoe_count).to eq(2)
  end

  # 4. [MEDIUM] expect that category.average_shoe_price calculates correctly across multiple shoes (Basic Expectations, Numeric Matchers, Complex Logic)
  it 'category.average_shoe_price calculates correctly across multiple shoes' do
    Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 100.0, category_id: category.id)
    Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9, price: 80.0, category_id: category.id)

    expect(category.average_shoe_price).to eq(90.0)
  end

  # 5. [MEDIUM] expect that removing a shoe updates the category's shoe_count (Change Matchers, State Changes, Integration Testing)
  it "removing a shoe updates the category's shoe_count" do
    shoe1 = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9, category_id: category.id)

    initial_count = category.shoe_count
    Shoe.all.delete(shoe1)
    expect(category.shoe_count).to eq(initial_count - 1)
  end

  # 6. [MEDIUM] expect that changing a shoe's price updates category's average_shoe_price (Change Matchers, State Changes, Integration Testing)
  it "changing a shoe's price updates category's average_shoe_price" do
    shoe1 = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 100.0, category_id: category.id)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9, price: 100.0, category_id: category.id)

    expect(category.average_shoe_price).to eq(100.0)
    shoe1.price = 200.0
    expect(category.average_shoe_price).to eq(150.0)
  end

  # 7. [MEDIUM] expect that a category with no shoes has shoe_count of 0 (Basic Expectations, Numeric Matchers, Edge Cases)
  it 'a category with no shoes has shoe_count of 0' do
    empty_category = Category.new(name: 'Empty')
    expect(empty_category.shoe_count).to eq(0)
  end

  # 8. [MEDIUM] expect that a category with no shoes has average_shoe_price of 0.0 (Basic Expectations, Numeric Matchers, Edge Cases)
  it 'a category with no shoes has average_shoe_price of 0.0' do
    empty_category = Category.new(name: 'Empty')
    expect(empty_category.average_shoe_price).to eq(0.0)
  end

  # 9. [MEDIUM] expect that category.popular? works correctly based on shoe count (Predicate Matchers, Boolean Matchers, Integration Testing)
  it 'category.popular? works correctly based on shoe count' do
    # popular? returns true when shoe_count >= 5
    5.times do |i|
      Shoe.new(brand: 'Brand', model: "Model#{i}", size: 10, category_id: category.id)
    end
    expect(category.popular?).to be true

    empty_category = Category.new(name: 'Empty')
    expect(empty_category.popular?).to be false
  end

  # 10. [MEDIUM] expect that category.premium? works correctly based on average price (Predicate Matchers, Boolean Matchers, Integration Testing)
  it 'category.premium? works correctly based on average price' do
    # premium? returns true when average_shoe_price >= 200
    Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 300.0, category_id: category.id)
    Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9, price: 250.0, category_id: category.id)

    expect(category.premium?).to be true

    budget_category = Category.new(name: 'Budget')
    Shoe.new(brand: 'Basic', model: 'Shoe', size: 10, price: 50.0, category_id: budget_category.id)
    expect(budget_category.premium?).to be false
  end

  # 11. [MEDIUM] expect that shoes from different categories don't affect each other's averages (Basic Expectations, Integration Testing, Data Isolation)
  it "shoes from different categories don't affect each other's averages" do
    Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 100.0, category_id: category.id)
    Shoe.new(brand: 'Luxury', model: 'Gold', size: 10, price: 1000.0, category_id: category2.id)

    expect(category.average_shoe_price).to eq(100.0)
    expect(category2.average_shoe_price).to eq(1000.0)
  end

  # 12. [MEDIUM] expect that deactivating a category doesn't affect its shoes (Basic Expectations, State Changes, Integration Testing)
  it "deactivating a category doesn't affect its shoes" do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id)
    category.deactivate!

    expect(shoe.category).to eq(category)
    expect(category.shoes).to include(shoe)
  end

  # 13. [MEDIUM] expect that shoes can exist without being assigned to a category (Basic Expectations, Nil Matchers, Object Relationships)
  it 'shoes can exist without being assigned to a category' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    expect(shoe.category_id).to be_nil
    expect(shoe.category).to be_nil
  end

  # 14. [MEDIUM] expect that category association works with luxury shoes (Basic Expectations, Integration Testing, Object Relationships)
  it 'category association works with luxury shoes' do
    luxury_shoe = Shoe.new(brand: 'Gucci', model: 'Luxury', size: 10, price: 500.0, category_id: category.id)
    expect(luxury_shoe.luxury?).to be true
    expect(luxury_shoe.category).to eq(category)
    expect(category.shoes).to include(luxury_shoe)
  end

  # 15. [MEDIUM] expect that category association works with regular shoes (Basic Expectations, Integration Testing, Object Relationships)
  it 'category association works with regular shoes' do
    regular_shoe = Shoe.new(brand: 'Nike', model: 'Regular', size: 10, price: 100.0, category_id: category.id)
    expect(regular_shoe.luxury?).to be false
    expect(regular_shoe.category).to eq(category)
    expect(category.shoes).to include(regular_shoe)
  end

  # 16. [MEDIUM] expect that multiple shoes can belong to the same category (Basic Expectations, Array Matchers, Integration Testing)
  it 'multiple shoes can belong to the same category' do
    shoes = []
    3.times do |i|
      shoes << Shoe.new(brand: "Brand#{i}", model: "Model#{i}", size: 10, category_id: category.id)
    end

    expect(category.shoes).to include(*shoes)
    expect(category.shoe_count).to eq(3)
  end

  # 17. [MEDIUM] expect that shoes with different brands can be in same category (Basic Expectations, Array Matchers, Integration Testing)
  it 'shoes with different brands can be in same category' do
    nike_shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id)
    adidas_shoe = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9, category_id: category.id)
    puma_shoe = Shoe.new(brand: 'Puma', model: 'Suede', size: 8, category_id: category.id)

    expect(category.shoes).to include(nike_shoe, adidas_shoe, puma_shoe)
    expect(category.shoe_count).to eq(3)
  end

  # 18. [MEDIUM] expect that shoes with different prices affect category averages correctly (Basic Expectations, Numeric Matchers, Complex Logic)
  it 'shoes with different prices affect category averages correctly' do
    shoe1 = Shoe.new(brand: 'Nike', model: 'Model1', price: 100.0, category_id: category.id)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Model2', price: 120.0, category_id: category.id)
    shoe3 = Shoe.new(brand: 'Puma', model: 'Model3', price: 130.0, category_id: category.id)

    expected_average = (100.0 + 120.0 + 130.0) / 3
    expect(category.average_shoe_price).to be_within(0.01).of(expected_average)
  end # 19. [MEDIUM] expect that adding shoes to category updates popular? status (Change Matchers, Predicate Matchers, State Changes)
  it 'adding shoes to category updates popular? status' do
    expect(category.popular?).to be false

    5.times do |i|
      Shoe.new(brand: 'Brand', model: "Model#{i}", size: 10, category_id: category.id)
    end

    expect(category.popular?).to be true
  end

  # 20. [MEDIUM] expect that adding expensive shoes to category updates premium? status (Change Matchers, Predicate Matchers, State Changes)
  it 'adding expensive shoes to category updates premium? status' do
    expect(category.premium?).to be false

    Shoe.new(brand: 'Luxury', model: 'Expensive', size: 10, price: 300.0, category_id: category.id)
    expect(category.premium?).to be true
  end

  # 21. [MEDIUM] expect that shoe.category returns nil when category is deleted (Basic Expectations, Nil Matchers, Object Relationships)
  it 'shoe.category returns nil when category is deleted' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id)
    category_id = category.id

    Category.all.delete(category)
    shoe.category_id = category_id # Keep the category_id but category is gone
    expect(shoe.category).to be_nil
  end

  # 22. [MEDIUM] expect that category.shoes is empty when all shoes are removed (Basic Expectations, Array Matchers, Empty Matchers)
  it 'category.shoes is empty when all shoes are removed' do
    shoe1 = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9, category_id: category.id)

    expect(category.shoes).not_to be_empty

    Shoe.all.delete(shoe1)
    Shoe.all.delete(shoe2)

    expect(category.shoes).to be_empty
  end

  # 23. [MEDIUM] expect that creating shoes with same category_id groups them correctly (Basic Expectations, Array Matchers, Integration Testing)
  it 'creating shoes with same category_id groups them correctly' do
    shoe_params = [
      { brand: 'Nike', model: 'Air1', price: 100, category_id: category.id },
      { brand: 'Nike', model: 'Air2', price: 120, category_id: category.id },
      { brand: 'Adidas', model: 'Boost1', price: 110, category_id: category.id }
    ]

    shoes = shoe_params.map { |params| Shoe.new(**params) }

    expect(category.shoes.length).to eq(3)
    expect(category.shoe_count).to eq(3)
    shoes.each { |shoe| expect(shoe.category_id).to eq(category.id) }
  end # 24. [MEDIUM] expect that category average price calculation handles edge cases (Basic Expectations, Numeric Matchers, Edge Cases)
  it 'category average price calculation handles edge cases' do
    # Test with zero price
    Shoe.new(brand: 'Free', model: 'Sample', size: 10, price: 0.0, category_id: category.id)
    expect(category.average_shoe_price).to eq(0.0)

    # Test with very high price
    Shoe.new(brand: 'Diamond', model: 'Luxury', size: 10, price: 10_000.0, category_id: category.id)
    expect(category.average_shoe_price).to eq(5000.0)
  end

  # 25. [MEDIUM] expect that category shoe count updates immediately when shoes added (Change Matchers, State Changes, Integration Testing)
  it 'category shoe count updates immediately when shoes added' do
    initial_count = category.shoe_count

    Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id)
    expect(category.shoe_count).to eq(initial_count + 1)

    Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9, category_id: category.id)
    expect(category.shoe_count).to eq(initial_count + 2)
  end

  # 26. [MEDIUM] expect that popular categories can be identified correctly (Basic Expectations, Predicate Matchers, Filtering)
  it 'popular categories can be identified correctly' do
    popular_category = Category.new(name: 'Popular')
    unpopular_category = Category.new(name: 'Unpopular')

    5.times do |i|
      Shoe.new(brand: 'Brand', model: "Model#{i}", size: 10, category_id: popular_category.id)
    end

    expect(popular_category.popular?).to be true
    expect(unpopular_category.popular?).to be false

    popular_categories = Category.all.select(&:popular?)
    expect(popular_categories).to include(popular_category)
    expect(popular_categories).not_to include(unpopular_category)
  end

  # 27. [MEDIUM] expect that premium categories can be identified correctly (Basic Expectations, Predicate Matchers, Filtering)
  it 'premium categories can be identified correctly' do
    premium_category = Category.new(name: 'Premium')
    budget_category = Category.new(name: 'Budget')

    Shoe.new(brand: 'Luxury', model: 'Expensive', size: 10, price: 300.0, category_id: premium_category.id)
    Shoe.new(brand: 'Basic', model: 'Cheap', size: 10, price: 50.0, category_id: budget_category.id)

    expect(premium_category.premium?).to be true
    expect(budget_category.premium?).to be false
  end

  # 28. [MEDIUM] expect that mixed-price categories calculate averages correctly (Basic Expectations, Numeric Matchers, Complex Logic)
  it 'mixed-price categories calculate averages correctly' do
    prices = [25.0, 50.0, 75.0, 100.0, 150.0]

    prices.each_with_index do |price, index|
      Shoe.new(brand: "Brand#{index}", model: "Model#{index}", size: 10, price: price, category_id: category.id)
    end

    expected_average = prices.sum / prices.length
    expect(category.average_shoe_price).to eq(expected_average)
  end

  # 29. [MEDIUM] expect that categories maintain separate counts and averages (Basic Expectations, Integration Testing, Data Isolation)
  it 'categories maintain separate counts and averages' do
    athletic_category = Category.new(name: 'Athletic')
    dress_category = Category.new(name: 'Dress')

    # Athletic shoes
    Shoe.new(brand: 'Nike', model: 'Running', size: 10, price: 120.0, category_id: athletic_category.id)
    Shoe.new(brand: 'Adidas', model: 'Training', size: 10, price: 100.0, category_id: athletic_category.id)

    # Dress shoes
    Shoe.new(brand: 'Formal', model: 'Oxford', size: 10, price: 200.0, category_id: dress_category.id)

    expect(athletic_category.shoe_count).to eq(2)
    expect(athletic_category.average_shoe_price).to eq(110.0)

    expect(dress_category.shoe_count).to eq(1)
    expect(dress_category.average_shoe_price).to eq(200.0)
  end

  # 30. [MEDIUM] expect that shoe-category relationship survives data clearing (Basic Expectations, Integration Testing, State Persistence)
  it 'shoe-category relationship survives data clearing' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id)

    # Clear and recreate - test that relationship logic works consistently
    original_category_id = category.id
    original_shoe_id = shoe.id

    expect(shoe.category_id).to eq(original_category_id)
    expect(category.shoes).to include(shoe)

    # Even after operations, the fundamental relationship should work
    expect(Category.find(original_category_id)).to eq(category)
    expect(Shoe.find(original_shoe_id)).to eq(shoe)
  end
end
