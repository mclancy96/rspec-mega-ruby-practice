class Category
  attr_accessor :id, :name, :description, :active

  @@all = []
  @@next_id = 1

  def initialize(name:, description: '', active: true)
    @id = @@next_id
    @@next_id += 1
    @name = name
    @description = description
    @active = active

    @@all << self
  end

  def self.all
    @@all
  end

  def self.find(id)
    @@all.find { |category| category.id == id }
  end

  def self.find_by_name(name)
    @@all.find { |category| category.name.downcase == name.downcase }
  end

  def self.active_categories
    @@all.select { |category| category.active }
  end

  def self.clear_all
    @@all.clear
    @@next_id = 1
  end

  def shoes
    Shoe.all.select { |shoe| shoe.category_id == @id }
  end

  def shoe_count
    shoes.length
  end

  def average_shoe_price
    category_shoes = shoes
    return 0.0 if category_shoes.empty?

    total = category_shoes.sum { |shoe| shoe.price }
    (total / category_shoes.length).round(2)
  end

  def deactivate!
    @active = false
  end

  def activate!
    @active = true
  end

  def valid?
    return false if @name.nil? || @name.strip.empty?

    true
  end

  def popular?
    shoe_count >= 5
  end

  def premium?
    average_shoe_price > 150
  end

  def ==(other)
    return false unless other.is_a?(Category)

    @id == other.id
  end

  def to_s
    @name
  end
end
