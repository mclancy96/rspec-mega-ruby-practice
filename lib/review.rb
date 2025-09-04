require 'date'

class Review
  attr_accessor :id, :customer_id, :shoe_id, :rating, :comment, :review_date, :helpful_votes, :verified_purchase

  @@all = []
  @@next_id = 1

  def initialize(customer_id:, shoe_id:, rating:, comment: '', review_date: Date.today, verified_purchase: false)
    @id = @@next_id
    @@next_id += 1
    @customer_id = customer_id
    @shoe_id = shoe_id
    @rating = rating.to_i
    @comment = comment
    @review_date = review_date
    @helpful_votes = 0
    @verified_purchase = verified_purchase

    @@all << self
  end

  def self.all
    @@all
  end

  def self.find(id)
    @@all.find { |review| review.id == id }
  end

  def self.find_by_customer(customer_id)
    @@all.select { |review| review.customer_id == customer_id }
  end

  def self.find_by_shoe(shoe_id)
    @@all.select { |review| review.shoe_id == shoe_id }
  end

  def self.verified_purchases
    @@all.select { |review| review.verified_purchase }
  end

  def self.clear_all
    @@all.clear
    @@next_id = 1
  end

  def customer
    Customer.find(@customer_id)
  end

  def shoe
    Shoe.find(@shoe_id)
  end

  def positive?
    @rating >= 4
  end

  def negative?
    @rating <= 2
  end

  def neutral?
    @rating == 3
  end

  def add_helpful_vote!
    @helpful_votes += 1
  end

  def remove_helpful_vote!
    @helpful_votes = [@helpful_votes - 1, 0].max
  end

  def helpful?
    @helpful_votes >= 3
  end

  def recent?(days = 30)
    @review_date >= (Date.today - days)
  end

  def detailed?
    @comment.length >= 50
  end

  def valid?
    return false if @customer_id.nil? || @shoe_id.nil?
    return false unless Customer.find(@customer_id)
    return false unless Shoe.find(@shoe_id)
    return false unless (1..5).include?(@rating)

    true
  end

  def update_rating(new_rating)
    return false unless (1..5).include?(new_rating)

    @rating = new_rating
    true
  end

  def update_comment(new_comment)
    @comment = new_comment
  end

  def days_since_review
    (Date.today - @review_date).to_i
  end

  def ==(other)
    return false unless other.is_a?(Review)

    @id == other.id
  end

  def to_s
    "#{@rating}/5 stars - #{@comment[0..50]}#{'...' if @comment.length > 50}"
  end
end
