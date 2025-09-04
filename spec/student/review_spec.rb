require 'spec_helper'

RSpec.describe Review do
  let(:customer) { Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com') }
  let(:shoe) { Shoe.new(brand: 'Nike', model: 'Air Max', size: 10) }

  # BASIC REVIEW SPECS (30 specs) - EASY DIFFICULTY

  # 1. [EASY] expect that a Review can be created with required attributes (Object Creation, Basic Expectations, Attribute Access)
  it 'can be created with required attributes' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review).to be_a(Review)
    expect(review.customer_id).to eq(customer.id)
    expect(review.shoe_id).to eq(shoe.id)
    expect(review.rating).to eq(5)
  end

  # 2. [EASY] expect that a Review instance has an id attribute (Attribute Access, Basic Expectations, Object Methods)
  it 'has an id attribute' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review.id).to be_a(Integer)
    expect(review.id).to be > 0
  end

  # 3. [EASY] expect that a Review instance has a customer_id attribute (Attribute Access, Basic Expectations, Object Methods)
  it 'has a customer_id attribute' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review.customer_id).to eq(customer.id)
  end

  # 4. [EASY] expect that a Review instance has a shoe_id attribute (Attribute Access, Basic Expectations, Object Methods)
  it 'has a shoe_id attribute' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review.shoe_id).to eq(shoe.id)
  end

  # 5. [EASY] expect that a Review instance has a rating attribute (Attribute Access, Basic Expectations, Object Methods)
  it 'has a rating attribute' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review.rating).to eq(5)
  end

  # 6. [EASY] expect that a Review instance has a comment attribute that defaults to empty string (Attribute Access, Basic Expectations, Default Values)
  it 'has a comment attribute that defaults to empty string' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review.comment).to eq('')
  end

  # 7. [EASY] expect that a Review instance has a review_date attribute that defaults to today (Attribute Access, Basic Expectations, Default Values)
  it 'has a review_date attribute that defaults to today' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review.review_date).to eq(Date.today)
  end

  # 8. [EASY] expect that a Review instance has helpful_votes attribute that defaults to 0 (Attribute Access, Basic Expectations, Default Values)
  it 'has helpful_votes attribute that defaults to 0' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review.helpful_votes).to eq(0)
  end

  # 9. [EASY] expect that a Review instance has verified_purchase attribute that defaults to false (Attribute Access, Basic Expectations, Default Values)
  it 'has verified_purchase attribute that defaults to false' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review.verified_purchase).to be false
  end

  # 10. [EASY] expect that creating a Review adds it to Review.all (Basic Expectations, Collection Matchers, Class Methods)
  it 'adds new reviews to Review.all when created' do
    initial_count = Review.all.count
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(Review.all.count).to eq(initial_count + 1)
    expect(Review.all).to include(review)
  end

  # 11. [EASY] expect that Review.all returns array of all reviews (Basic Expectations, Collection Matchers, Class Methods)
  it 'Review.all returns an array of all reviews' do
    expect(Review.all).to be_a(Array)
    review1 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    review2 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 4)
    expect(Review.all).to include(review1, review2)
  end

  # 12. [EASY] expect that each new Review gets a unique id (Basic Expectations, Object Creation, Attribute Access)
  it 'assigns unique ids to each new review' do
    review1 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    review2 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 4)
    expect(review1.id).not_to eq(review2.id)
  end

  # 13. [EASY] expect that Review.find returns review with given id (Basic Expectations, Class Methods, Object Methods)
  it 'Review.find returns review with matching id' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    found_review = Review.find(review.id)
    expect(found_review).to eq(review)
  end

  # 14. [EASY] expect that Review.find returns nil when no review found (Basic Expectations, Class Methods, Nil Matchers)
  it 'Review.find returns nil when no review found' do
    result = Review.find(99_999)
    expect(result).to be_nil
  end

  # 15. [EASY] expect that Review.find_by_customer returns reviews for given customer_id (Basic Expectations, Collection Matchers, Class Methods)
  it 'Review.find_by_customer returns reviews for given customer_id' do
    review1 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    review2 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 4)
    customer2 = Customer.new(first_name: 'Jane', last_name: 'Smith', email: 'jane@example.com')
    review3 = Review.new(customer_id: customer2.id, shoe_id: shoe.id, rating: 3)

    customer_reviews = Review.find_by_customer(customer.id)
    expect(customer_reviews).to include(review1, review2)
    expect(customer_reviews).not_to include(review3)
  end

  # 16. [EASY] expect that Review.find_by_shoe returns reviews for given shoe_id (Basic Expectations, Collection Matchers, Class Methods)
  it 'Review.find_by_shoe returns reviews for given shoe_id' do
    review1 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9)
    review2 = Review.new(customer_id: customer.id, shoe_id: shoe2.id, rating: 4)

    shoe_reviews = Review.find_by_shoe(shoe.id)
    expect(shoe_reviews).to include(review1)
    expect(shoe_reviews).not_to include(review2)
  end

  # 17. [EASY] expect that Review.verified_purchases returns only verified purchase reviews (Basic Expectations, Collection Matchers, Filtering Methods)
  it 'Review.verified_purchases returns only verified purchase reviews' do
    verified_review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5, verified_purchase: true)
    unverified_review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 4, verified_purchase: false)

    verified_reviews = Review.verified_purchases
    expect(verified_reviews).to include(verified_review)
    expect(verified_reviews).not_to include(unverified_review)
  end

  # 18. [EASY] expect that Review.clear_all removes all reviews (Basic Expectations, Collection Matchers, Class Methods)
  it 'Review.clear_all removes all reviews' do
    Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 4)
    expect(Review.all.count).to be > 0
    Review.clear_all
    expect(Review.all).to be_empty
  end

  # 19. [EASY] expect that Review.clear_all resets id counter (Basic Expectations, Numeric Matchers, Class Methods)
  it 'Review.clear_all resets id counter' do
    Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    Review.clear_all
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review.id).to eq(1)
  end

  # 20. [EASY] expect that customer returns Customer object for customer_id (Basic Expectations, Object Relationships, Association Methods)
  it 'customer returns Customer object for customer_id' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review.customer).to eq(customer)
  end

  # 21. [EASY] expect that shoe returns Shoe object for shoe_id (Basic Expectations, Object Relationships, Association Methods)
  it 'shoe returns Shoe object for shoe_id' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review.shoe).to eq(shoe)
  end

  # 22. [EASY] expect that rating is converted to integer during initialization (Basic Expectations, Type Conversion, Object Creation)
  it 'rating is converted to integer during initialization' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: '5')
    expect(review.rating).to eq(5)
    expect(review.rating).to be_a(Integer)
  end

  # 23. [EASY] expect that positive? returns true for ratings >= 4 (Basic Expectations, Boolean Matchers, Predicate Methods)
  it 'positive? returns true for ratings >= 4' do
    review4 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 4)
    review5 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review4.positive?).to be true
    expect(review5.positive?).to be true
  end

  # 24. [EASY] expect that positive? returns false for ratings < 4 (Basic Expectations, Boolean Matchers, Predicate Methods)
  it 'positive? returns false for ratings < 4' do
    review1 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 1)
    review3 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 3)
    expect(review1.positive?).to be false
    expect(review3.positive?).to be false
  end

  # 25. [EASY] expect that negative? returns true for ratings <= 2 (Basic Expectations, Boolean Matchers, Predicate Methods)
  it 'negative? returns true for ratings <= 2' do
    review1 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 1)
    review2 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 2)
    expect(review1.negative?).to be true
    expect(review2.negative?).to be true
  end

  # 26. [EASY] expect that negative? returns false for ratings > 2 (Basic Expectations, Boolean Matchers, Predicate Methods)
  it 'negative? returns false for ratings > 2' do
    review3 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 3)
    review5 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review3.negative?).to be false
    expect(review5.negative?).to be false
  end

  # 27. [EASY] expect that neutral? returns true for rating == 3 (Basic Expectations, Boolean Matchers, Predicate Methods)
  it 'neutral? returns true for rating == 3' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 3)
    expect(review.neutral?).to be true
  end

  # 28. [EASY] expect that neutral? returns false for rating != 3 (Basic Expectations, Boolean Matchers, Predicate Methods)
  it 'neutral? returns false for rating != 3' do
    review1 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 1)
    review5 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review1.neutral?).to be false
    expect(review5.neutral?).to be false
  end

  # 29. [EASY] expect that add_helpful_vote! increments helpful_votes by 1 (Basic Expectations, Numeric Matchers, Action Methods)
  it 'add_helpful_vote! increments helpful_votes by 1' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    initial_votes = review.helpful_votes
    review.add_helpful_vote!
    expect(review.helpful_votes).to eq(initial_votes + 1)
  end

  # 30. [EASY] expect that remove_helpful_vote! decrements helpful_votes by 1 (Basic Expectations, Numeric Matchers, Action Methods)
  it 'remove_helpful_vote! decrements helpful_votes by 1' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    review.add_helpful_vote!
    review.add_helpful_vote!
    initial_votes = review.helpful_votes
    review.remove_helpful_vote!
    expect(review.helpful_votes).to eq(initial_votes - 1)
  end

  # INTERMEDIATE REVIEW SPECS (10 specs) - MEDIUM DIFFICULTY

  # 31. [MEDIUM] expect that helpful? returns true when helpful_votes >= 3 (Predicate Matchers, Boolean Matchers, Comparison Matchers)
  it 'helpful? returns true when helpful_votes >= 3' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    3.times { review.add_helpful_vote! }
    expect(review.helpful?).to be true
  end

  # 32. [MEDIUM] expect that recent? returns true for reviews within 30 days by default (Predicate Matchers, Boolean Matchers, Date/Time Logic)
  it 'recent? returns true for reviews within 30 days by default' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5, review_date: Date.today - 20)
    expect(review.recent?).to be true

    old_review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5, review_date: Date.today - 40)
    expect(old_review.recent?).to be false
  end

  # 33. [MEDIUM] expect that valid? returns true for review with valid attributes (Predicate Matchers, Boolean Matchers, Validation)
  it 'valid? returns true for review with valid attributes' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(review.valid?).to be true
  end

  # 34. [MEDIUM] expect that valid? returns false when rating is not between 1-5 (Predicate Matchers, Boolean Matchers, Range Validation)
  it 'valid? returns false when rating is not between 1-5' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 6)
    expect(review.valid?).to be false

    review2 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 0)
    expect(review2.valid?).to be false
  end

  # 35. [MEDIUM] expect that update_rating returns true for valid rating (1-5) (Boolean Matchers, Change Matchers, Validation)
  it 'update_rating returns true for valid rating (1-5)' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    result = review.update_rating(3)
    expect(result).to be true
    expect(review.rating).to eq(3)
  end

  # 36. [MEDIUM] expect that days_since_review calculates correctly (Numeric Matchers, Date/Time Logic, Calculation Methods)
  it 'days_since_review calculates correctly' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    review.review_date = Date.today - 7
    expect(review.days_since_review).to eq(7)
  end

  # 37. [MEDIUM] expect that two reviews with same id are considered equal (Equality Matchers, Object Comparison, Complex Logic)
  it 'two reviews with same id are considered equal' do
    review1 = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    review2 = Review.find(review1.id)
    expect(review1).to eq(review2)
  end

  # 38. [MEDIUM] expect that to_s returns formatted rating and comment preview (String Matchers, Object Methods, String Formatting)
  it 'to_s returns formatted rating and comment preview' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5, comment: 'Great shoes!')
    expect(review.to_s).to include('5/5 stars')
    expect(review.to_s).to include('Great shoes!')
  end

  # 39. [MEDIUM] expect that verified_purchase can be set during initialization (Boolean Matchers, Object Creation, Attribute Access)
  it 'verified_purchase can be set during initialization' do
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5, verified_purchase: true)
    expect(review.verified_purchase).to be true
  end

  # 40. [MEDIUM] expect that Review.find_by_customer returns empty array when no reviews found (Collection Matchers, Empty Matchers, Class Methods)
  it 'Review.find_by_customer returns empty array when no reviews found' do
    result = Review.find_by_customer(99_999)
    expect(result).to be_empty
  end
end
