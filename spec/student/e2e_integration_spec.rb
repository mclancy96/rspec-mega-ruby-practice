require 'spec_helper'

RSpec.describe 'Full E2E Shopping Experience' do
  let(:customer) { Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com') }
  let(:customer2) { Customer.new(first_name: 'Jane', last_name: 'Smith', email: 'jane@example.com') }
  let(:athletic_category) { Category.new(name: 'Athletic') }
  let(:casual_category) { Category.new(name: 'Casual') }
  let(:nike_shoe) { Shoe.new(brand: 'Nike', model: 'Air Force', price: 100.0, category_id: athletic_category.id) }
  let(:adidas_shoe) { Shoe.new(brand: 'Adidas', model: 'Stan Smith', price: 80.0, category_id: casual_category.id) }
  let(:puma_shoe) { Shoe.new(brand: 'Puma', model: 'Suede', price: 120.0, category_id: casual_category.id) }
  let(:discount) { Discount.new(code: 'SAVE10', percentage: 10) }

  before do
    Shoe.clear_all
    Customer.clear_all
    Order.clear_all
    Category.clear_all
    Review.clear_all
    Discount.clear_all
    Inventory.clear_all
  end

  # END-TO-END INTEGRATION SPECS (50 specs) - HARD DIFFICULTY

  # 1. [HARD] expect that a customer can browse shoes by category (Integration Testing, Complex Logic, Behavior Verification)
  it 'a customer can browse shoes by category' do
    shoes = Category.find_by_name('Athletic').shoes
    expect(shoes).to include(nike_shoe)
    expect(shoes).not_to include(adidas_shoe)
  end

  it 'a customer can view shoe details including reviews' do
    Review.new(customer_id: customer.id, shoe_id: nike_shoe.id, rating: 5, comment: 'Excellent!')

    expect(nike_shoe.reviews).not_to be_empty
    expect(nike_shoe.average_rating).to eq(5.0)
  end

  it 'a customer can add shoes to an order' do
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe, adidas_shoe])

    expect(order.shoes).to include(nike_shoe, adidas_shoe)
    expect(order.subtotal).to eq(180.0)
  end

  it 'a customer can apply discounts to an order' do
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe], discount_code: discount.code)

    expect(order.total).to eq(90.0)
    expect(order.discount_amount).to eq(10.0)
  end

  it 'a customer can complete an order successfully' do
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe])
    processor = OrderProcessor.new(order)

    result = processor.process!
    expect(result).to be true
    expect(order.status).to eq('processed')
  end

  it 'completing an order updates inventory' do
    Inventory.add_stock(nike_shoe, 10)
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe])

    expect do
      OrderProcessor.new(order).process!
    end.to change { Inventory.stock_level(nike_shoe) }.by(-1)
  end

  it 'completing an order affects customer metrics' do
    expect do
      order = Order.new(customer_id: customer.id, shoes: [nike_shoe])
      OrderProcessor.new(order).process!
    end.to change { customer.total_spent }.from(0).to(100.0)
                                          .and change { customer.total_orders }.from(0).to(1)
  end

  it 'a customer can leave reviews for purchased shoes' do
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe])
    OrderProcessor.new(order).process!

    review = Review.new(customer_id: customer.id, shoe_id: nike_shoe.id, rating: 5, comment: 'Great shoe!')

    expect(review.verified_purchase?).to be true
    expect(nike_shoe.reviews).to include(review)
  end

  it 'reviews affect shoe average ratings' do
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe])
    OrderProcessor.new(order).process!

    expect do
      Review.new(customer_id: customer.id, shoe_id: nike_shoe.id, rating: 5, comment: 'Excellent!')
      Review.new(customer_id: customer2.id, shoe_id: nike_shoe.id, rating: 3, comment: 'Okay')
    end.to change { nike_shoe.average_rating }.from(0.0).to(4.0)
  end

  it 'customer can view their order history' do
    order1 = Order.new(customer_id: customer.id, shoes: [nike_shoe])
    order2 = Order.new(customer_id: customer.id, shoes: [adidas_shoe])

    history = customer.orders
    expect(history).to include(order1, order2)
    expect(history.length).to eq(2)
  end

  it 'customer can track order status changes' do
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe])

    expect(order.status).to eq('pending')

    order.ship!
    expect(order.status).to eq('shipped')

    order.deliver!
    expect(order.status).to eq('delivered')
  end

  it 'customer receives recommendations based on purchases' do
    Order.new(customer_id: customer.id, shoes: [nike_shoe])
    engine = RecommendationEngine.new(customer)

    recommendations = engine.recommend_shoes
    athletic_shoes = recommendations.select { |shoe| shoe.category_id == athletic_category.id }
    expect(athletic_shoes).not_to be_empty
  end

  it 'complete Shopping Experience workflow functions correctly' do
    # Browse shoes by category
    athletic_shoes = athletic_category.shoes
    expect(athletic_shoes).to include(nike_shoe)

    # Add to order and apply discount
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe], discount_code: discount.code)
    expect(order.total).to eq(90.0)

    # Process order successfully
    processor = OrderProcessor.new(order)
    expect(processor.process!).to be true

    # Leave review
    review = Review.new(customer_id: customer.id, shoe_id: nike_shoe.id, rating: 5,
                        comment: 'Great shopping experience!')
    expect(review.verified_purchase?).to be true
  end

  it 'out-of-stock shoes cannot be ordered' do
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe])
    processor = OrderProcessor.new(order)

    expect(processor.process!).to be false
    expect(processor.errors).to include('Insufficient inventory')
  end

  it 'low stock triggers reorder notifications' do
    Inventory.add_stock(nike_shoe, 2)

    expect(Inventory.low_stock?(nike_shoe)).to be true
    expect(Inventory.quantity_needed_for_reorder(nike_shoe)).to be > 0
  end

  it 'discounts have usage limits and expiry dates' do
    limited_discount = Discount.new(code: 'LIMITED', percentage: 20, usage_limit: 1)

    order1 = Order.new(customer_id: customer.id, shoes: [nike_shoe], discount_code: limited_discount.code)
    expect(order1.total).to eq(80.0)

    order2 = Order.new(customer_id: customer2.id, shoes: [nike_shoe], discount_code: limited_discount.code)
    expect(order2.total).to eq(100.0) # Discount not applied due to usage limit
  end

  it 'invalid discount codes are rejected' do
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe], discount_code: 'INVALID')

    expect(order.total).to eq(100.0)
    expect(order.discount_amount).to eq(0.0)
  end

  it 'minimum purchase requirements are enforced for discounts' do
    min_discount = Discount.new(code: 'BIG50', percentage: 50, minimum_purchase: 200)

    small_order = Order.new(customer_id: customer.id, shoes: [nike_shoe], discount_code: min_discount.code)
    expect(small_order.total).to eq(100.0)  # Discount not applied

    large_order = Order.new(customer_id: customer.id, shoes: [nike_shoe, adidas_shoe, puma_shoe],
                            discount_code: min_discount.code)
    expect(large_order.total).to eq(150.0)  # 50% discount applied
  end

  it 'customers can cancel orders in appropriate statuses' do
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe])
    processor = OrderProcessor.new(order)

    expect(processor.cancel!).to be true
    expect(order.status).to eq('cancelled')

    # Cannot cancel delivered orders
    delivered_order = Order.new(customer_id: customer.id, shoes: [adidas_shoe])
    delivered_order.ship!
    delivered_order.deliver!
    delivered_processor = OrderProcessor.new(delivered_order)

    expect(delivered_processor.cancel!).to be false
  end

  it 'cancelled orders restore inventory' do
    Inventory.add_stock(nike_shoe, 10)
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe])
    processor = OrderProcessor.new(order)

    processor.process!
    expect(Inventory.stock_level(nike_shoe)).to eq(9)

    processor.cancel!
    expect(Inventory.stock_level(nike_shoe)).to eq(10)
  end

  it 'VIP customers get special treatment' do
    customer.make_vip!

    expect(customer.vip?).to be true
    expect(Customer.vip_customers).to include(customer)
  end

  it 'frequent shoppers are identified correctly' do
    5.times { Order.new(customer_id: customer.id, shoes: [nike_shoe]) }

    expect(customer.frequent_shopper?).to be true
  end

  it 'big spenders are identified correctly' do
    expensive_shoes = [nike_shoe, adidas_shoe, puma_shoe]
    Order.new(customer_id: customer.id, shoes: expensive_shoes)

    expect(customer.big_spender?).to be true
  end

  it 'customer preferences influence recommendations' do
    customer.add_preferred_brand('Nike')
    engine = RecommendationEngine.new(customer)

    recommendations = engine.recommend_shoes
    nike_shoes = recommendations.select { |shoe| shoe.brand == 'Nike' }
    expect(nike_shoes).not_to be_empty
  end

  it 'popular shoes are promoted appropriately' do
    # Make nike_shoe popular
    5.times { Order.new(customer_id: customer2.id, shoes: [nike_shoe]) }

    global_recs = RecommendationEngine.global_recommendations
    expect(global_recs).to include(nike_shoe)
  end

  it 'shoe categories help with organization' do
    athletic_shoes = athletic_category.shoes
    casual_shoes = casual_category.shoes

    expect(athletic_shoes).to include(nike_shoe)
    expect(casual_shoes).to include(adidas_shoe, puma_shoe)
    expect(athletic_shoes & casual_shoes).to be_empty
  end

  it 'inactive categories don\'t interfere with operations' do
    athletic_category.deactivate!

    expect(Category.active_categories).not_to include(athletic_category)
    expect(Category.active_categories).to include(casual_category)
  end

  it 'premium categories are identified correctly' do
    expensive_shoe = Shoe.new(brand: 'Luxury', model: 'Premium', price: 500.0, category_id: athletic_category.id)

    expect(athletic_category.premium?).to be true
  end

  it 'inventory management prevents stockouts' do
    Inventory.add_stock(nike_shoe, 5)

    expect(Inventory.in_stock?(nike_shoe)).to be true

    6.times do
      break unless Inventory.sufficient_stock?(nike_shoe, 1)

      Inventory.remove_stock(nike_shoe, 1)
    end

    expect(Inventory.out_of_stock?(nike_shoe)).to be true
  end

  it 'review system provides useful feedback' do
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe])
    OrderProcessor.new(order).process!

    review = Review.new(customer_id: customer.id, shoe_id: nike_shoe.id, rating: 5, comment: 'Amazing quality!')

    expect(review.positive?).to be true
    expect(review.verified_purchase?).to be true
  end

  it 'verified purchase reviews are distinguished' do
    # Customer who bought the shoe
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe])
    OrderProcessor.new(order).process!
    verified_review = Review.new(customer_id: customer.id, shoe_id: nike_shoe.id, rating: 5, comment: 'Great!')

    # Customer who didn't buy the shoe
    unverified_review = Review.new(customer_id: customer2.id, shoe_id: nike_shoe.id, rating: 3, comment: 'Meh')

    expect(verified_review.verified_purchase?).to be true
    expect(unverified_review.verified_purchase?).to be false
  end

  it 'helpful reviews get more visibility' do
    review = Review.new(customer_id: customer.id, shoe_id: nike_shoe.id, rating: 5, comment: 'Detailed review')

    5.times { review.mark_helpful! }

    expect(review.helpful_votes).to eq(5)
    expect(review.helpful?).to be true
  end

  it 'order processing handles payment failures gracefully' do
    expensive_order = Order.new(customer_id: customer.id,
                                shoes: [Shoe.new(brand: 'Luxury', model: 'Expensive',
                                                 price: 1100.0)])
    processor = OrderProcessor.new(expensive_order)

    expect(processor.process!).to be false
    expect(processor.errors).to include('Payment processing failed')
  end

  it 'bulk order processing works efficiently' do
    orders = [
      Order.new(customer_id: customer.id, shoes: [nike_shoe]),
      Order.new(customer_id: customer2.id, shoes: [adidas_shoe])
    ]

    results = OrderProcessor.process_bulk_orders(orders)
    expect(results.length).to eq(2)
    expect(results.all? { |r| r.key?(:success) }).to be true
  end

  it 'delivery estimation provides accurate timelines' do
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe])
    order.ship!
    processor = OrderProcessor.new(order)

    estimated_date = processor.estimate_delivery_date
    expect(estimated_date).to be > Date.today
  end

  it 'recommendation engine learns from customer behavior' do
    # Customer buys athletic shoes
    Order.new(customer_id: customer.id, shoes: [nike_shoe])
    Order.new(customer_id: customer.id, shoes: [nike_shoe])

    engine = RecommendationEngine.new(customer)
    recommendations = engine.recommend_shoes

    athletic_recommendations = recommendations.select { |shoe| shoe.category_id == athletic_category.id }
    expect(athletic_recommendations.length).to be > 0
  end

  it 'trending shoes reflect current popularity' do
    # Make nike_shoe trending with recent reviews
    3.times { Review.new(customer_id: customer.id, shoe_id: nike_shoe.id, rating: 5, comment: 'Trending!') }

    engine = RecommendationEngine.new(customer)
    trending = engine.trending_shoes
    expect(trending).to include(nike_shoe)
  end

  it 'global recommendations show overall trends' do
    # Create purchase patterns
    5.times { Order.new(customer_id: customer.id, shoes: [nike_shoe]) }
    3.times { Order.new(customer_id: customer2.id, shoes: [adidas_shoe]) }

    global_recs = RecommendationEngine.global_recommendations
    expect(global_recs.first).to eq(nike_shoe)
  end

  it 'similarity scoring improves recommendations' do
    Order.new(customer_id: customer.id, shoes: [nike_shoe])
    engine = RecommendationEngine.new(customer)

    # Similar athletic shoes should score higher
    similar_shoe = Shoe.new(brand: 'Nike', model: 'Air Max', price: 110.0, category_id: athletic_category.id)
    different_shoe = Shoe.new(brand: 'Formal', model: 'Dress', price: 200.0)

    similar_score = engine.calculate_similarity_score(nike_shoe, similar_shoe)
    different_score = engine.calculate_similarity_score(nike_shoe, different_shoe)

    expect(similar_score).to be > different_score
  end

  it 'the system handles data clearing correctly' do
    Order.new(customer_id: customer.id, shoes: [nike_shoe])
    Review.new(customer_id: customer.id, shoe_id: nike_shoe.id, rating: 5, comment: 'Test')

    expect(Order.all.length).to be > 0
    expect(Review.all.length).to be > 0

    Order.clear_all
    Review.clear_all

    expect(Order.all).to be_empty
    expect(Review.all).to be_empty
  end

  it 'complex discount scenarios work correctly' do
    # Stackable discounts
    discount1 = Discount.new(code: 'FIRST10', percentage: 10)
    discount2 = Discount.new(code: 'EXTRA5', percentage: 5)

    order = Order.new(customer_id: customer.id, shoes: [nike_shoe])
    processor = OrderProcessor.new(order)

    # Apply multiple discounts
    order.instance_variable_set(:@discount_code, 'FIRST10,EXTRA5')
    total = processor.calculate_total_with_discounts

    expect(total).to be < 100.0
  end

  it 'multiple customers don\'t interfere with each other' do
    customer1_order = Order.new(customer_id: customer.id, shoes: [nike_shoe])
    customer2_order = Order.new(customer_id: customer2.id, shoes: [adidas_shoe])

    expect(customer.total_spent).to eq(100.0)
    expect(customer2.total_spent).to eq(80.0)
    expect(customer.orders).not_to include(customer2_order)
    expect(customer2.orders).not_to include(customer1_order)
  end

  it 'inventory transfers maintain data integrity' do
    Inventory.add_stock(nike_shoe, 10)
    initial_stock = Inventory.stock_level(nike_shoe)

    Inventory.remove_stock(nike_shoe, 3)
    Inventory.add_stock(nike_shoe, 2)

    expected_stock = initial_stock - 3 + 2
    expect(Inventory.stock_level(nike_shoe)).to eq(expected_stock)
  end

  it 'order status workflows are enforced' do
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe])

    # Can't deliver before shipping
    expect { order.deliver! }.to raise_error

    # Proper workflow
    order.ship!
    expect { order.deliver! }.not_to raise_error
  end

  it 'customer data validation prevents corrupt records' do
    expect do
      Customer.new(first_name: '', last_name: 'Test', email: 'invalid-email')
    end.to raise_error
  end

  it 'shoe data validation prevents corrupt records' do
    expect do
      Shoe.new(brand: '', model: 'Test', price: -10)
    end.to raise_error
  end

  it 'the system scales with large numbers of records' do
    # Create many records
    100.times do |i|
      customer = Customer.new(first_name: "Customer#{i}", last_name: 'Test', email: "test#{i}@example.com")
      Order.new(customer_id: customer.id, shoes: [nike_shoe])
    end

    expect(Customer.all.length).to be >= 100
    expect(Order.all.length).to be >= 100
  end

  it 'edge cases are handled gracefully throughout' do
    # Nil inputs
    expect { Order.new(customer_id: nil, shoes: []) }.not_to raise_error
    expect { Review.new(customer_id: nil, shoe_id: nil, rating: nil, comment: nil) }.not_to raise_error

    # Empty arrays
    empty_order = Order.new(customer_id: customer.id, shoes: [])
    expect(empty_order.subtotal).to eq(0.0)
  end

  it 'all model relationships work bidirectionally' do
    order = Order.new(customer_id: customer.id, shoes: [nike_shoe])
    review = Review.new(customer_id: customer.id, shoe_id: nike_shoe.id, rating: 5, comment: 'Great!')

    # Customer -> Orders
    expect(customer.orders).to include(order)
    # Order -> Customer
    expect(order.customer).to eq(customer)

    # Customer -> Reviews
    expect(customer.reviews).to include(review)
    # Review -> Customer
    expect(review.customer).to eq(customer)

    # Shoe -> Reviews
    expect(nike_shoe.reviews).to include(review)
    # Review -> Shoe
    expect(review.shoe).to eq(nike_shoe)
  end

  it 'the complete system maintains consistency under stress' do
    # Simulate concurrent operations
    customers = 10.times.map do |i|
      Customer.new(first_name: "Stress#{i}", last_name: 'Test', email: "stress#{i}@example.com")
    end

    # Multiple orders, reviews, inventory operations
    customers.each do |customer|
      order = Order.new(customer_id: customer.id, shoes: [nike_shoe, adidas_shoe])
      Review.new(customer_id: customer.id, shoe_id: nike_shoe.id, rating: rand(1..5), comment: 'Stress test')
      Inventory.add_stock(nike_shoe, 1)
    end

    # System should remain consistent
    expect(Customer.all.length).to be >= 10
    expect(Order.all.length).to be >= 10
    expect(Review.all.length).to be >= 10
    expect(Inventory.stock_level(nike_shoe)).to be >= 10
  end
end
