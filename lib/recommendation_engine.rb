class RecommendationEngine
  def initialize(customer)
    @customer = customer
  end

  def recommend_shoes(limit = 5)
    return [] unless @customer

    recommended = []

    # Recommend based on preferred brands
    recommended.concat(shoes_by_preferred_brands)

    # Recommend based on past purchases
    recommended.concat(shoes_similar_to_purchased)

    # Recommend popular shoes in similar price range
    recommended.concat(popular_shoes_in_price_range)

    # Remove duplicates and shoes already purchased
    recommended.uniq { |shoe| shoe.id }
               .reject { |shoe| customer_has_purchased?(shoe) }
               .first(limit)
  end

  def recommend_categories
    return [] unless @customer

    categories = []

    # Categories from purchased shoes
    purchased_categories = @customer.orders
                                    .flat_map(&:shoes)
                                    .map(&:category)
                                    .compact
                                    .uniq

    # Popular categories
    popular_categories = Category.all
                                 .select { |cat| cat.popular? }
                                 .reject { |cat| purchased_categories.include?(cat) }

    (purchased_categories + popular_categories).first(3)
  end

  def calculate_similarity_score(shoe1, shoe2)
    return 0.0 if shoe1.nil? || shoe2.nil?

    score = 0.0

    # Brand similarity
    score += 0.3 if shoe1.brand == shoe2.brand

    # Category similarity
    score += 0.3 if shoe1.category_id == shoe2.category_id

    # Price similarity (within 20%)
    price_diff = (shoe1.price - shoe2.price).abs
    score += 0.2 if price_diff <= (shoe1.price * 0.2)

    # Style similarity
    score += 0.2 if shoe1.style == shoe2.style

    score
  end

  def trending_shoes(limit = 10)
    # Shoes with high average ratings and recent reviews
    Shoe.all.select do |shoe|
      shoe.average_rating >= 4.0 &&
        shoe.reviews.any? { |review| review.recent?(30) }
    end.first(limit)
  end

  def self.global_recommendations(limit = 10)
    # Most popular shoes across all customers
    shoe_popularity = Hash.new(0)

    Order.all.each do |order|
      order.shoes.each { |shoe| shoe_popularity[shoe.id] += 1 }
    end

    shoe_popularity.sort_by { |_, count| -count }
                   .first(limit)
                   .map { |shoe_id, _| Shoe.find(shoe_id) }
                   .compact
  end

  private

  def shoes_by_preferred_brands
    return [] if @customer.preferred_brands.empty?

    Shoe.all.select do |shoe|
      @customer.preferred_brands.include?(shoe.brand) && shoe.available?
    end
  end

  def shoes_similar_to_purchased
    purchased_shoes = @customer.orders.flat_map(&:shoes).uniq
    return [] if purchased_shoes.empty?

    similar_shoes = []

    purchased_shoes.each do |purchased_shoe|
      Shoe.all.each do |shoe|
        next if shoe == purchased_shoe || !shoe.available?

        similarity = calculate_similarity_score(purchased_shoe, shoe)
        similar_shoes << [shoe, similarity] if similarity >= 0.5
      end
    end

    similar_shoes.sort_by { |_, score| -score }.map { |shoe, _| shoe }
  end

  def popular_shoes_in_price_range
    return [] if @customer.orders.empty?

    avg_spent = @customer.total_spent / @customer.total_orders
    price_range = (avg_spent * 0.8)..(avg_spent * 1.2)

    Shoe.all.select do |shoe|
      price_range.include?(shoe.price) &&
        shoe.available? &&
        shoe.average_rating >= 3.5
    end
  end

  def customer_has_purchased?(shoe)
    @customer.orders.any? { |order| order.shoe_ids.include?(shoe.id) }
  end
end
