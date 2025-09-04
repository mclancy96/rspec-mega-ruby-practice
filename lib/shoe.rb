class Shoe
  attr_accessor :id, :brand, :model, :size, :color, :price, :style, :category_id, :in_stock

  @@all = []
  @@next_id = 1

  def initialize(brand:, model:, size: nil, color: 'Black', price: 0.0, style: 'Casual', category_id: nil)
    @id = @@next_id
    @@next_id += 1
    @brand = brand
    @model = model
    @size = size
    @color = color
    @price = price.to_f
    @style = style
    @category_id = category_id
    @in_stock = true

    @@all << self
  end

  def self.all
    @@all
  end

  def self.find(id)
    @@all.find { |shoe| shoe.id == id }
  end

  def self.find_by_brand(brand)
    @@all.select { |shoe| shoe.brand.downcase == brand.downcase }
  end

  def self.find_by_size(size)
    @@all.select { |shoe| shoe.size == size }
  end

  def self.clear_all
    @@all.clear
    @@next_id = 1
  end

  def category
    return nil unless @category_id

    Category.find(@category_id)
  end

  def reviews
    Review.all.select { |review| review.shoe_id == @id }
  end

  def average_rating
    shoe_reviews = reviews
    return 0.0 if shoe_reviews.empty?

    total = shoe_reviews.sum { |review| review.rating }
    (total.to_f / shoe_reviews.length).round(2)
  end

  def discounted_price(discount_percentage = 0)
    return @price if discount_percentage <= 0

    @price * (1 - (discount_percentage / 100.0))
  end

  def valid?
    return false if @brand.nil? || @brand.strip.empty?
    return false if @model.nil? || @model.strip.empty?
    return false if @size.nil? || @size <= 0
    return false if @price < 0

    true
  end

  def luxury?
    @price > 200
  end

  def available?
    @in_stock
  end

  def make_unavailable!
    @in_stock = false
  end

  def restock!
    @in_stock = true
  end

  def full_name
    "#{@brand} #{@model}"
  end

  def ==(other)
    return false unless other.is_a?(Shoe)

    @id == other.id
  end

  def to_s
    "#{full_name} (Size #{@size}) - $#{@price}"
  end
end
