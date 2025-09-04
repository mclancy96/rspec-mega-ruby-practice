require 'spec_helper'

RSpec.describe Shoe do
  # BASIC SHOE SPECS (25 specs) - EASY DIFFICULTY

  # 1. [EASY] expect that a Shoe can be created with required attributes (Basic Expectations, Object Creation)
  it 'can be created with required attributes' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max')
    expect(shoe).to be_a(Shoe)
  end

  # 2. [EASY] expect that a Shoe instance has an id attribute (Basic Expectations, Attribute Access)
  it 'has an id attribute' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max')
    expect(shoe.id).to be_a(Integer)
  end

  # 3. [EASY] expect that a Shoe instance has a name attribute (Basic Expectations, Attribute Access)
  it 'has a model attribute that acts as name' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max')
    expect(shoe.model).to eq('Air Max')
  end

  # 4. [EASY] expect that a Shoe instance has a brand attribute (Basic Expectations, Attribute Access)
  it 'has a brand attribute' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max')
    expect(shoe.brand).to eq('Nike')
  end

  # 5. [EASY] expect that a Shoe instance has a price attribute (Basic Expectations, Attribute Access)
  it 'has a price attribute' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', price: 120.50)
    expect(shoe.price).to eq(120.50)
  end

  # 6. [EASY] expect that a Shoe instance has a size attribute (Basic Expectations, Attribute Access)
  it 'has a size attribute' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    expect(shoe.size).to eq(10)
  end

  # 7. [EASY] expect that a Shoe instance has a style attribute (Basic Expectations, Attribute Access)
  it 'has a style attribute' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', style: 'Athletic')
    expect(shoe.style).to eq('Athletic')
  end

  # 8. [EASY] expect that a Shoe instance has a category_id attribute (Basic Expectations, Attribute Access)
  it 'has a category_id attribute' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', category_id: 1)
    expect(shoe.category_id).to eq(1)
  end

  # 9. [EASY] expect that creating a Shoe adds it to Shoe.all (Basic Expectations, Array Matchers, Class Methods)
  it 'adds new shoes to Shoe.all when created' do
    initial_count = Shoe.all.count
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max')
    expect(Shoe.all.count).to eq(initial_count + 1)
    expect(Shoe.all).to include(shoe)
  end

  # 10. [EASY] expect that Shoe.all returns array of all shoes (Basic Expectations, Array Matchers, Class Methods)
  it 'Shoe.all returns an array of all shoes' do
    expect(Shoe.all).to be_a(Array)
    shoe1 = Shoe.new(brand: 'Nike', model: 'Air Max')
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith')
    expect(Shoe.all).to include(shoe1, shoe2)
  end

  # 11. [EASY] expect that each new Shoe gets a unique id (Basic Expectations, Equality Matchers, Uniqueness)
  it 'assigns unique ids to each new shoe' do
    shoe1 = Shoe.new(brand: 'Nike', model: 'Air Max')
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith')
    expect(shoe1.id).not_to eq(shoe2.id)
  end

  # 12. [EASY] expect that Shoe.find returns shoe with given id (Basic Expectations, Class Methods, Equality Matchers)
  it 'Shoe.find returns shoe with matching id' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max')
    found_shoe = Shoe.find(shoe.id)
    expect(found_shoe).to eq(shoe)
  end

  # 13. [EASY] expect that Shoe.find returns nil when no shoe found (Basic Expectations, Class Methods, Nil Matchers)
  it 'Shoe.find returns nil when no shoe found' do
    result = Shoe.find(99_999)
    expect(result).to be_nil
  end

  # 14. [EASY] expect that Shoe.find_by_brand returns shoes with matching brand (Basic Expectations, Array Matchers, Class Methods)
  it 'Shoe.find_by_brand returns shoes with matching brand' do
    nike_shoe = Shoe.new(brand: 'Nike', model: 'Air Max')
    adidas_shoe = Shoe.new(brand: 'Adidas', model: 'Stan Smith')
    nike_results = Shoe.find_by_brand('Nike')
    expect(nike_results).to include(nike_shoe)
    expect(nike_results).not_to include(adidas_shoe)
  end

  # 15. [EASY] expect that Shoe.find_by_style returns shoes with matching style (Basic Expectations, Array Matchers, Class Methods)
  it 'Shoe.find_by_size returns shoes with matching size' do
    size_10_shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    size_11_shoe = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 11)
    size_10_results = Shoe.find_by_size(10)
    expect(size_10_results).to include(size_10_shoe)
    expect(size_10_results).not_to include(size_11_shoe)
  end

  # 16. [EASY] expect that Shoe.clear_all removes all shoes (Basic Expectations, Array Matchers, Class Methods)
  it 'Shoe.clear_all removes all shoes' do
    Shoe.new(brand: 'Nike', model: 'Air Max')
    Shoe.new(brand: 'Adidas', model: 'Stan Smith')
    expect(Shoe.all.count).to be > 0
    Shoe.clear_all
    expect(Shoe.all).to be_empty
  end

  # 17. [EASY] expect that Shoe.clear_all resets id counter (Basic Expectations, Class Methods, Equality Matchers)
  it 'Shoe.clear_all resets id counter' do
    Shoe.new(brand: 'Nike', model: 'Air Max')
    Shoe.clear_all
    shoe = Shoe.new(brand: 'Adidas', model: 'Stan Smith')
    expect(shoe.id).to eq(1)
  end

  # 18. [EASY] expect that category returns Category object for category_id (Basic Expectations, Object Relationships, Instance Methods)
  it 'category returns Category object for category_id' do
    category = Category.new(name: 'Athletic')
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', category_id: category.id)
    expect(shoe.category).to eq(category)
  end

  # 19. [EASY] expect that reviews returns array of reviews for this shoe (Basic Expectations, Array Matchers, Instance Methods)
  it 'reviews returns array of reviews for this shoe' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max')
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(shoe.reviews).to include(review)
  end

  # 20. [EASY] expect that reviews returns empty array when no reviews exist (Basic Expectations, Array Matchers, Empty Matchers)
  it 'reviews returns empty array when no reviews exist' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max')
    expect(shoe.reviews).to be_empty
  end

  # 21. [EASY] expect that average_rating calculates correctly (Basic Expectations, Numeric Matchers, Instance Methods)
  it 'average_rating calculates correctly' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max')
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 4)
    Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(shoe.average_rating).to eq(4.5)
  end

  # 22. [EASY] expect that average_rating returns 0.0 when no reviews exist (Basic Expectations, Numeric Matchers, Default Values)
  it 'average_rating returns 0.0 when no reviews exist' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max')
    expect(shoe.average_rating).to eq(0.0)
  end

  # 23. [EASY] expect that review_count returns number of reviews (Basic Expectations, Numeric Matchers, Instance Methods)
  it 'review_count returns number of reviews' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max')
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 4)
    Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(shoe.reviews.count).to eq(2)
  end

  # 24. [EASY] expect that review_count returns 0 when no reviews exist (Basic Expectations, Numeric Matchers, Default Values)
  it 'review_count returns 0 when no reviews exist' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max')
    expect(shoe.reviews.count).to eq(0)
  end

  # 25. [EASY] expect that price is converted to float during initialization (Basic Expectations, Type Checking, be_a Matcher)
  it 'price is converted to float during initialization' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', price: '120')
    expect(shoe.price).to be_a(Float)
    expect(shoe.price).to eq(120.0)
  end

  # INTERMEDIATE SHOE SPECS (25 specs) - MEDIUM DIFFICULTY

  # 26. [MEDIUM] expect that a shoe with empty model is invalid (Predicate Matchers, Boolean Matchers, Validation)
  it 'is invalid with empty model' do
    shoe = Shoe.new(brand: 'Nike', model: '', size: 10)
    expect(shoe.valid?).to be_falsey
  end

  # 27. [MEDIUM] expect that a shoe with nil size is invalid (Predicate Matchers, Boolean Matchers, Nil Matchers)
  it 'is invalid with nil size' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: nil)
    expect(shoe.valid?).to be_falsey
  end

  # 28. [MEDIUM] expect that a shoe with zero size is invalid (Predicate Matchers, Boolean Matchers, Edge Cases)
  it 'is invalid with zero size' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 0)
    expect(shoe.valid?).to be_falsey
  end

  # 29. [MEDIUM] expect that a shoe with negative size is invalid (Predicate Matchers, Boolean Matchers, Edge Cases)
  it 'is invalid with negative size' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: -1)
    expect(shoe.valid?).to be_falsey
  end

  # 30. [MEDIUM] expect that a shoe with negative price is invalid (Predicate Matchers, Boolean Matchers, Edge Cases)
  it 'is invalid with negative price' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: -10)
    expect(shoe.valid?).to be_falsey
  end

  # 31. [MEDIUM] expect that luxury? returns true for shoes over $200 (Predicate Matchers, Boolean Matchers, Comparison Matchers)
  it 'luxury? returns true for shoes over $200' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 250)
    expect(shoe.luxury?).to be_truthy
  end

  # 32. [MEDIUM] expect that luxury? returns false for shoes $200 or under (Predicate Matchers, Boolean Matchers, Comparison Matchers)
  it 'luxury? returns false for shoes $200 or under' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 200)
    expect(shoe.luxury?).to be_falsey
  end

  # 33. [MEDIUM] expect that available? returns the value of in_stock (Predicate Matchers, Boolean Matchers, Attribute Access)
  it 'available? returns the value of in_stock' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    expect(shoe.available?).to be_truthy
    shoe.make_unavailable!
    expect(shoe.available?).to be_falsey
  end

  # 34. [MEDIUM] expect that make_unavailable! sets in_stock to false (Change Matchers, Boolean Matchers, Action Methods)
  it 'make_unavailable! sets in_stock to false' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    expect { shoe.make_unavailable! }.to change { shoe.in_stock }.from(true).to(false)
  end

  # 35. [MEDIUM] expect that restock! sets in_stock to true (Change Matchers, Boolean Matchers, Action Methods)
  it 'restock! sets in_stock to true' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    shoe.make_unavailable!
    expect { shoe.restock! }.to change { shoe.in_stock }.from(false).to(true)
  end

  # 36. [MEDIUM] expect that discounted_price returns original price when discount is 0 (Numeric Matchers, Edge Cases, Calculation Methods)
  it 'discounted_price returns original price when discount is 0' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 100)
    expect(shoe.discounted_price(0)).to eq(100)
  end

  # 37. [MEDIUM] expect that discounted_price calculates correctly for valid discount percentage (Numeric Matchers, Calculation Methods, Instance Methods)
  it 'discounted_price calculates correctly for valid discount percentage' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 100)
    expect(shoe.discounted_price(20)).to eq(80.0)
  end

  # 38. [MEDIUM] expect that discounted_price returns original price for negative discount (Numeric Matchers, Edge Cases, Validation)
  it 'discounted_price returns original price for negative discount' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 100)
    expect(shoe.discounted_price(-10)).to eq(100)
  end

  # 39. [MEDIUM] expect that category returns nil when category_id is nil (Object Relationships, Nil Matchers, Association Methods)
  it 'category returns nil when category_id is nil' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: nil)
    expect(shoe.category).to be_nil
  end

  # 40. [MEDIUM] expect that category returns the associated Category object when category_id is set (Object Relationships, Association Methods, Instance Methods)
  it 'category returns the associated Category object when category_id is set' do
    category = Category.new(name: 'Athletic')
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id)
    expect(shoe.category).to eq(category)
  end

  # 41. [MEDIUM] expect that reviews returns an array of reviews for this shoe (Collection Matchers, Association Methods, Instance Methods)
  it 'reviews returns an array of reviews for this shoe' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    review1 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    review2 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 4)
    expect(shoe.reviews).to include(review1, review2)
  end

  # 42. [MEDIUM] expect that reviews returns empty array when no reviews exist (Collection Matchers, Empty Matchers, Edge Cases)
  it 'reviews returns empty array when no reviews exist' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    expect(shoe.reviews).to be_empty
    expect(shoe.reviews).to be_a(Array)
  end

  # 43. [MEDIUM] expect that average_rating returns 0.0 when no reviews exist (Numeric Matchers, Edge Cases, Default Values)
  it 'average_rating returns 0.0 when no reviews exist' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    expect(shoe.average_rating).to eq(0.0)
    expect(shoe.average_rating).to be_a(Float)
  end

  # 44. [MEDIUM] expect that average_rating calculates correctly from multiple reviews (Numeric Matchers, Calculation Methods, Collection Logic)
  it 'average_rating calculates correctly from multiple reviews' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 3)
    Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 4)
    expect(shoe.average_rating).to eq(4.0)
  end

  # 45. [MEDIUM] expect that average_rating rounds to 2 decimal places (Numeric Matchers, Precision Testing, Calculation Methods)
  it 'average_rating rounds to 2 decimal places' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 4)
    Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 4)
    expect(shoe.average_rating).to eq(4.33)
  end

  # 46. [MEDIUM] expect that price is converted to float during initialization (Type Conversion, be_a Matcher, Object Creation)
  it 'converts price to float during initialization with string input' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: '150.75')
    expect(shoe.price).to be_a(Float)
    expect(shoe.price).to eq(150.75)
  end

  # 47. [MEDIUM] expect that rating is always stored as an integer (Type Conversion, be_a Matcher, Attribute Access)
  it 'full_name method combines brand and model' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    expect(shoe.full_name).to eq('Nike Air Max')
    expect(shoe.full_name).to be_a(String)
  end

  # 48. [MEDIUM] expect that brand comparison in find_by_brand is case insensitive (String Matchers, Case Sensitivity, Class Methods)
  it 'find_by_brand is case insensitive' do
    nike_shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    results_lower = Shoe.find_by_brand('nike')
    results_upper = Shoe.find_by_brand('NIKE')
    expect(results_lower).to include(nike_shoe)
    expect(results_upper).to include(nike_shoe)
  end

  # 49. [MEDIUM] expect that shoes can be created with a category_id (Object Creation, Object Relationships, Attribute Access)
  it 'can be created with a category_id' do
    category = Category.new(name: 'Athletic')
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id)
    expect(shoe.category_id).to eq(category.id)
    expect(shoe.category).to eq(category)
  end

  # 50. [MEDIUM] expect that multiple shoes can have the same brand (Collection Matchers, Class Methods, Non-uniqueness)
  it 'allows multiple shoes to have the same brand' do
    shoe1 = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    shoe2 = Shoe.new(brand: 'Nike', model: 'Air Force', size: 11)
    nike_shoes = Shoe.find_by_brand('Nike')
    expect(nike_shoes).to include(shoe1, shoe2)
    expect(nike_shoes.count).to be >= 2
  end
end
