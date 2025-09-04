require 'spec_helper'

RSpec.describe RecommendationEngine do
  let(:customer) { Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com') }
  let(:customer2) { Customer.new(first_name: 'Jane', last_name: 'Smith', email: 'jane@example.com') }
  let(:category1) { Category.new(name: 'Athletic') }
  let(:category2) { Category.new(name: 'Casual') }
  let(:shoe1) do
    Shoe.new(brand: 'Nike', model: 'Air Force', price: 100.0, style: 'Athletic', category_id: category1.id)
  end
  let(:shoe2) do
    Shoe.new(brand: 'Adidas', model: 'Stan Smith', price: 80.0, style: 'Casual', category_id: category2.id)
  end
  let(:shoe3) { Shoe.new(brand: 'Nike', model: 'Air Max', price: 120.0, style: 'Athletic', category_id: category1.id) }
  let(:engine) { RecommendationEngine.new(customer) }

  before do
    Shoe.clear_all
    Customer.clear_all
    Order.clear_all
    Category.clear_all
    Review.clear_all
  end

  # ADVANCED SERVICE OBJECT SPECS WITH COMPLEX LOGIC (35 specs) - HARD DIFFICULTY

  # 1. [MEDIUM] expect that RecommendationEngine can be initialized with a customer (Object Creation, Basic Expectations, Service Object Pattern)
  it 'RecommendationEngine can be initialized with a customer' do
    expect(engine.customer).to eq(customer)
    expect(engine).to be_a(RecommendationEngine)
  end

  it 'recommend_shoes returns array of recommended shoes' do
    recommendations = engine.recommend_shoes
    expect(recommendations).to be_a(Array)
  end

  it 'recommend_shoes limits results to specified number' do
    recommendations = engine.recommend_shoes(limit: 3)
    expect(recommendations.length).to be <= 3
  end

  it 'recommend_shoes returns empty array for customer with no data' do
    new_customer = Customer.new(first_name: 'New', last_name: 'User', email: 'new@example.com')
    new_engine = RecommendationEngine.new(new_customer)

    recommendations = new_engine.recommend_shoes
    expect(recommendations).to be_empty
  end

  it 'recommend_shoes includes shoes from preferred brands' do
    customer.add_preferred_brand('Nike')

    recommendations = engine.recommend_shoes
    nike_shoes = recommendations.select { |shoe| shoe.brand == 'Nike' }
    expect(nike_shoes).not_to be_empty
  end

  it 'recommend_shoes excludes shoes already purchased' do
    Order.new(customer_id: customer.id, shoes: [shoe1])

    recommendations = engine.recommend_shoes
    expect(recommendations).not_to include(shoe1)
  end

  it 'recommend_shoes includes similar shoes to purchased ones' do
    Order.new(customer_id: customer.id, shoes: [shoe1])

    recommendations = engine.recommend_shoes
    similar_shoes = recommendations.select { |shoe| shoe.brand == shoe1.brand || shoe.style == shoe1.style }
    expect(similar_shoes).not_to be_empty
  end

  it 'recommend_shoes includes popular shoes in price range' do
    # Make shoe2 popular by creating multiple orders
    5.times { Order.new(customer_id: customer2.id, shoes: [shoe2]) }

    recommendations = engine.recommend_shoes(price_range: 70..90)
    expect(recommendations).to include(shoe2)
  end

  it 'recommend_shoes removes duplicates from results' do
    recommendations = engine.recommend_shoes
    unique_shoes = recommendations.uniq
    expect(recommendations.length).to eq(unique_shoes.length)
  end

  it 'recommend_categories returns relevant categories' do
    recommendations = engine.recommend_categories
    expect(recommendations).to be_a(Array)
    expect(recommendations.first).to be_a(Category) if recommendations.any?
  end

  it 'recommend_categories includes categories from purchased shoes' do
    Order.new(customer_id: customer.id, shoes: [shoe1])

    recommendations = engine.recommend_categories
    expect(recommendations).to include(category1)
  end

  it 'recommend_categories includes popular categories' do
    # Make category2 popular
    5.times { Order.new(customer_id: customer2.id, shoes: [shoe2]) }

    recommendations = engine.recommend_categories
    expect(recommendations).to include(category2)
  end

  it 'recommend_categories excludes already purchased categories' do
    Order.new(customer_id: customer.id, shoes: [shoe1, shoe2])

    recommendations = engine.recommend_categories(exclude_purchased: true)
    expect(recommendations).not_to include(category1, category2)
  end

  it 'calculate_similarity_score returns 0.0 for nil inputs' do
    score = engine.calculate_similarity_score(nil, shoe1)
    expect(score).to eq(0.0)

    score = engine.calculate_similarity_score(shoe1, nil)
    expect(score).to eq(0.0)
  end

  it 'calculate_similarity_score considers brand similarity' do
    nike_shoe1 = Shoe.new(brand: 'Nike', model: 'Model1', price: 100.0)
    nike_shoe2 = Shoe.new(brand: 'Nike', model: 'Model2', price: 100.0)
    adidas_shoe = Shoe.new(brand: 'Adidas', model: 'Model1', price: 100.0)

    same_brand_score = engine.calculate_similarity_score(nike_shoe1, nike_shoe2)
    different_brand_score = engine.calculate_similarity_score(nike_shoe1, adidas_shoe)

    expect(same_brand_score).to be > different_brand_score
  end

  it 'calculate_similarity_score considers category similarity' do
    score = engine.calculate_similarity_score(shoe1, shoe3)
    expect(score).to be > 0.0 # Both athletic shoes
  end

  it 'calculate_similarity_score considers price similarity' do
    similar_price_shoe = Shoe.new(brand: 'Puma', model: 'Test', price: 105.0)
    different_price_shoe = Shoe.new(brand: 'Puma', model: 'Test', price: 200.0)

    similar_price_score = engine.calculate_similarity_score(shoe1, similar_price_shoe)
    different_price_score = engine.calculate_similarity_score(shoe1, different_price_shoe)

    expect(similar_price_score).to be > different_price_score
  end

  it 'calculate_similarity_score considers style similarity' do
    athletic_shoe = Shoe.new(brand: 'Puma', model: 'Athletic', price: 100.0, style: 'Athletic')
    casual_shoe = Shoe.new(brand: 'Puma', model: 'Casual', price: 100.0, style: 'Casual')

    same_style_score = engine.calculate_similarity_score(shoe1, athletic_shoe)
    different_style_score = engine.calculate_similarity_score(shoe1, casual_shoe)

    expect(same_style_score).to be > different_style_score
  end

  it 'calculate_similarity_score returns value between 0.0 and 1.0' do
    score = engine.calculate_similarity_score(shoe1, shoe2)
    expect(score).to be >= 0.0
    expect(score).to be <= 1.0
  end

  it 'trending_shoes returns shoes with high ratings and recent reviews' do
    Review.new(customer_id: customer.id, shoe_id: shoe1.id, rating: 5, comment: 'Great!')
    Review.new(customer_id: customer2.id, shoe_id: shoe1.id, rating: 5, comment: 'Awesome!')

    trending = engine.trending_shoes
    expect(trending).to be_a(Array)
    expect(trending).to include(shoe1)
  end

  it 'trending_shoes limits results correctly' do
    trending = engine.trending_shoes(limit: 2)
    expect(trending.length).to be <= 2
  end

  it 'trending_shoes excludes shoes without recent reviews' do
    old_review = Review.new(customer_id: customer.id, shoe_id: shoe2.id, rating: 5, comment: 'Old review')
    old_review.instance_variable_set(:@created_at, Time.now - (100 * 24 * 60 * 60))

    trending = engine.trending_shoes(days: 30)
    expect(trending).not_to include(shoe2)
  end

  it 'global_recommendations returns most popular shoes across customers' do
    # Make shoe1 popular
    3.times { Order.new(customer_id: customer.id, shoes: [shoe1]) }
    2.times { Order.new(customer_id: customer2.id, shoes: [shoe1]) }

    global_recs = RecommendationEngine.global_recommendations
    expect(global_recs).to be_a(Array)
    expect(global_recs).to include(shoe1)
  end

  it 'global_recommendations considers order frequency' do
    # Create multiple orders for different shoes
    5.times { Order.new(customer_id: customer.id, shoes: [shoe1]) }
    2.times { Order.new(customer_id: customer2.id, shoes: [shoe2]) }

    global_recs = RecommendationEngine.global_recommendations
    expect(global_recs.first).to eq(shoe1) # Should be first due to higher frequency
  end

  it 'global_recommendations handles empty data gracefully' do
    global_recs = RecommendationEngine.global_recommendations
    expect(global_recs).to be_a(Array)
  end

  it 'recommendation engine works with customer preferences' do
    customer.add_preferred_brand('Nike')
    customer.add_preferred_brand('Adidas')

    recommendations = engine.recommend_shoes
    preferred_shoes = recommendations.select { |shoe| customer.preferred_brands.include?(shoe.brand) }
    expect(preferred_shoes.length).to be > 0
  end

  it 'recommendation engine adapts to customer purchase history' do
    Order.new(customer_id: customer.id, shoes: [shoe1])  # Athletic Nike

    recommendations = engine.recommend_shoes
    athletic_shoes = recommendations.select { |shoe| shoe.style == 'Athletic' }
    nike_shoes = recommendations.select { |shoe| shoe.brand == 'Nike' }

    expect(athletic_shoes.length + nike_shoes.length).to be > 0
  end

  it 'recommendation engine considers price ranges appropriately' do
    Order.new(customer_id: customer.id, shoes: [shoe1])  # $100 shoe

    recommendations = engine.recommend_shoes(price_range: 80..120)
    out_of_range_shoes = recommendations.select { |shoe| shoe.price < 80 || shoe.price > 120 }
    expect(out_of_range_shoes).to be_empty
  end

  it 'recommendation engine filters out unavailable shoes' do
    allow(Inventory).to receive(:in_stock?).with(shoe1).and_return(false)
    allow(Inventory).to receive(:in_stock?).with(shoe2).and_return(true)
    allow(Inventory).to receive(:in_stock?).with(shoe3).and_return(true)

    recommendations = engine.recommend_shoes(in_stock_only: true)
    expect(recommendations).not_to include(shoe1)
  end

  it 'similarity scoring handles identical shoes correctly' do
    score = engine.calculate_similarity_score(shoe1, shoe1)
    expect(score).to eq(1.0)
  end

  it 'similarity scoring handles completely different shoes correctly' do
    different_shoe = Shoe.new(brand: 'NewBrand', model: 'NewModel', price: 500.0, style: 'Formal')
    score = engine.calculate_similarity_score(shoe1, different_shoe)
    expect(score).to be < 0.5 # Should be low similarity
  end

  it 'recommendation engine handles customers with varied preferences' do
    customer.add_preferred_brand('Nike')
    customer.add_preferred_brand('Adidas')
    Order.new(customer_id: customer.id, shoes: [shoe1, shoe2]) # Athletic and Casual

    recommendations = engine.recommend_shoes
    brands = recommendations.map(&:brand).uniq
    styles = recommendations.map(&:style).uniq

    expect(brands.length).to be > 1
    expect(styles.length).to be > 1
  end

  it 'trending calculation considers both rating and recency' do
    # Recent high-rated review
    recent_review = Review.new(customer_id: customer.id, shoe_id: shoe1.id, rating: 5, comment: 'Recent great!')

    # Old high-rated review
    old_review = Review.new(customer_id: customer2.id, shoe_id: shoe2.id, rating: 5, comment: 'Old great!')
    old_review.instance_variable_set(:@created_at, Time.now - (60 * 24 * 60 * 60))

    trending = engine.trending_shoes(days: 30)
    expect(trending.index(shoe1)).to be < trending.index(shoe2) if trending.include?(shoe2)
  end

  it 'global recommendations reflect actual purchase patterns' do
    # Create realistic purchase patterns
    10.times { Order.new(customer_id: customer.id, shoes: [shoe1]) }
    5.times { Order.new(customer_id: customer2.id, shoes: [shoe2]) }
    1.times { Order.new(customer_id: customer.id, shoes: [shoe3]) }

    global_recs = RecommendationEngine.global_recommendations(limit: 3)
    expect(global_recs.first).to eq(shoe1) # Most purchased
    expect(global_recs.second).to eq(shoe2) # Second most purchased
  end

  it 'recommendation engine integrates multiple data sources correctly' do
    # Purchase history
    Order.new(customer_id: customer.id, shoes: [shoe1])

    # Preferences
    customer.add_preferred_brand('Nike')

    # Reviews
    Review.new(customer_id: customer.id, shoe_id: shoe3.id, rating: 5, comment: 'Love it!')

    recommendations = engine.recommend_shoes

    # Should consider all data sources
    expect(recommendations).to be_a(Array)
    expect(recommendations.length).to be > 0
  end
end
