class Inventory
  attr_accessor :id, :shoe_id, :quantity, :reorder_level, :location

  @@all = []
  @@next_id = 1

  def initialize(shoe_id:, quantity: 0, reorder_level: 5, location: 'Warehouse A')
    @id = @@next_id
    @@next_id += 1
    @shoe_id = shoe_id
    @quantity = quantity.to_i
    @reorder_level = reorder_level.to_i
    @location = location

    @@all << self
  end

  def self.all
    @@all
  end

  def self.find(id)
    @@all.find { |inventory| inventory.id == id }
  end

  def self.find_by_shoe(shoe_id)
    @@all.find { |inventory| inventory.shoe_id == shoe_id }
  end

  def self.low_stock_items
    @@all.select { |inventory| inventory.low_stock? }
  end

  def self.out_of_stock_items
    @@all.select { |inventory| inventory.out_of_stock? }
  end

  def self.clear_all
    @@all.clear
    @@next_id = 1
  end

  def shoe
    Shoe.find(@shoe_id)
  end

  def in_stock?
    @quantity > 0
  end

  def out_of_stock?
    @quantity <= 0
  end

  def low_stock?
    @quantity <= @reorder_level && @quantity > 0
  end

  def sufficient_stock?
    @quantity > @reorder_level
  end

  def add_stock(amount)
    return false if amount <= 0

    @quantity += amount
    true
  end

  def remove_stock(amount)
    return false if amount <= 0 || amount > @quantity

    @quantity -= amount
    true
  end

  def restock_to_level(target_quantity)
    return false if target_quantity <= @quantity

    @quantity = target_quantity
    true
  end

  def update_reorder_level(new_level)
    return false if new_level < 0

    @reorder_level = new_level
    true
  end

  def quantity_needed_for_reorder
    return 0 if @quantity > @reorder_level

    (@reorder_level * 2) - @quantity
  end

  def can_fulfill_order?(requested_quantity)
    @quantity >= requested_quantity
  end

  def reserve_stock(amount)
    return false unless can_fulfill_order?(amount)

    remove_stock(amount)
  end

  def valid?
    return false if @shoe_id.nil?
    return false unless Shoe.find(@shoe_id)
    return false if @quantity < 0
    return false if @reorder_level < 0
    return false if @location.nil? || @location.strip.empty?

    true
  end

  def transfer_to_location(new_location)
    return false if new_location.nil? || new_location.strip.empty?

    @location = new_location
    true
  end

  def ==(other)
    return false unless other.is_a?(Inventory)

    @id == other.id
  end

  def to_s
    "#{shoe&.full_name || 'Unknown Shoe'}: #{@quantity} units in #{@location}"
  end
end
