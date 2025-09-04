require 'spec_helper'

RSpec.describe Inventory do
  let(:shoe) { Shoe.new(brand: 'Nike', model: 'Air Max', size: 10) }

  # BASIC INVENTORY SPECS (25 specs) - EASY DIFFICULTY

  # 1. [EASY] expect that an Inventory can be created with required attributes (Basic Expectations, Object Creation)
  it 'can be created with required attributes' do
    inventory = Inventory.new(shoe_id: shoe.id)
    expect(inventory).to be_a(Inventory)
    expect(inventory.shoe_id).to eq(shoe.id)
  end

  # 2. [EASY] expect that an Inventory instance has an id attribute (Basic Expectations, Attribute Access)
  it 'has an id attribute' do
    inventory = Inventory.new(shoe_id: shoe.id)
    expect(inventory.id).to be_a(Integer)
    expect(inventory.id).to be > 0
  end

  # 3. [EASY] expect that an Inventory instance has a shoe_id attribute (Basic Expectations, Attribute Access)
  it 'has a shoe_id attribute' do
    inventory = Inventory.new(shoe_id: shoe.id)
    expect(inventory.shoe_id).to eq(shoe.id)
  end

  # 4. [EASY] expect that an Inventory instance has a quantity attribute that defaults to 0 (Basic Expectations, Default Values, Equality Matchers)
  it 'has a quantity attribute that defaults to 0' do
    inventory = Inventory.new(shoe_id: shoe.id)
    expect(inventory.quantity).to eq(0)
  end

  # 5. [EASY] expect that an Inventory instance has a reorder_level attribute that defaults to 5 (Basic Expectations, Default Values, Equality Matchers)
  it 'has a reorder_level attribute that defaults to 5' do
    inventory = Inventory.new(shoe_id: shoe.id)
    expect(inventory.reorder_level).to eq(5)
  end

  # 6. [EASY] expect that an Inventory instance has a location attribute that defaults to 'Warehouse A' (Basic Expectations, Default Values, String Matchers)
  it "has a location attribute that defaults to 'Warehouse A'" do
    inventory = Inventory.new(shoe_id: shoe.id)
    expect(inventory.location).to eq('Warehouse A')
  end

  # 7. [EASY] expect that creating an Inventory adds it to Inventory.all (Basic Expectations, Array Matchers, Class Methods)
  it 'adds new inventory records to Inventory.all when created' do
    initial_count = Inventory.all.count
    inventory = Inventory.new(shoe_id: shoe.id)
    expect(Inventory.all.count).to eq(initial_count + 1)
    expect(Inventory.all).to include(inventory)
  end

  # 8. [EASY] expect that Inventory.all returns array of all inventory records (Basic Expectations, Array Matchers, Class Methods)
  it 'Inventory.all returns array of all inventory records' do
    expect(Inventory.all).to be_a(Array)
    inventory1 = Inventory.new(shoe_id: shoe.id)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9)
    inventory2 = Inventory.new(shoe_id: shoe2.id)
    expect(Inventory.all).to include(inventory1, inventory2)
  end

  # 9. [EASY] expect that each new Inventory gets a unique id (Basic Expectations, Equality Matchers, Uniqueness)
  it 'assigns unique ids to each new inventory record' do
    inventory1 = Inventory.new(shoe_id: shoe.id)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9)
    inventory2 = Inventory.new(shoe_id: shoe2.id)
    expect(inventory1.id).not_to eq(inventory2.id)
  end

  # 10. [EASY] expect that Inventory.find returns inventory with given id (Basic Expectations, Class Methods, Equality Matchers)
  it 'Inventory.find returns inventory with matching id' do
    inventory = Inventory.new(shoe_id: shoe.id)
    found_inventory = Inventory.find(inventory.id)
    expect(found_inventory).to eq(inventory)
  end

  # 11. [EASY] expect that Inventory.find returns nil when no inventory found (Basic Expectations, Class Methods, Nil Matchers)
  it 'Inventory.find returns nil when no inventory found' do
    result = Inventory.find(99_999)
    expect(result).to be_nil
  end

  # 12. [EASY] expect that Inventory.find_by_shoe returns inventory for given shoe_id (Basic Expectations, Class Methods, Equality Matchers)
  it 'Inventory.find_by_shoe returns inventory for given shoe_id' do
    inventory = Inventory.new(shoe_id: shoe.id)
    found_inventory = Inventory.find_by_shoe(shoe.id)
    expect(found_inventory).to eq(inventory)
  end

  # 13. [EASY] expect that Inventory.low_stock_items returns items at or below reorder level (but > 0) (Basic Expectations, Array Matchers, Class Methods, Comparison Matchers)
  it 'Inventory.low_stock_items returns items at or below reorder level (but > 0)' do
    low_stock_inventory = Inventory.new(shoe_id: shoe.id, quantity: 3, reorder_level: 5)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9)
    high_stock_inventory = Inventory.new(shoe_id: shoe2.id, quantity: 10, reorder_level: 5)

    low_stock_items = Inventory.low_stock_items
    expect(low_stock_items).to include(low_stock_inventory)
    expect(low_stock_items).not_to include(high_stock_inventory)
  end

  # 14. [EASY] expect that Inventory.out_of_stock_items returns items with quantity <= 0 (Basic Expectations, Array Matchers, Class Methods, Comparison Matchers)
  it 'Inventory.out_of_stock_items returns items with quantity <= 0' do
    out_of_stock_inventory = Inventory.new(shoe_id: shoe.id, quantity: 0)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9)
    in_stock_inventory = Inventory.new(shoe_id: shoe2.id, quantity: 10)

    out_of_stock_items = Inventory.out_of_stock_items
    expect(out_of_stock_items).to include(out_of_stock_inventory)
    expect(out_of_stock_items).not_to include(in_stock_inventory)
  end

  # 15. [EASY] expect that Inventory.clear_all removes all inventory records (Basic Expectations, Array Matchers, Class Methods)
  it 'Inventory.clear_all removes all inventory records' do
    Inventory.new(shoe_id: shoe.id)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9)
    Inventory.new(shoe_id: shoe2.id)
    expect(Inventory.all.count).to be > 0
    Inventory.clear_all
    expect(Inventory.all).to be_empty
  end

  # 16. [EASY] expect that reserve_stock removes stock when sufficient quantity available (Basic Expectations, Change Matchers, State Changes)
  it 'reserve_stock removes stock when sufficient quantity available' do
    inventory = Inventory.new(shoe_id: shoe.id, quantity: 10)
    result = inventory.reserve_stock(5)
    expect(result).to be true
    expect(inventory.quantity).to eq(5)
  end

  # 17. [EASY] expect that can_fulfill_order? returns true when sufficient stock available (Basic Expectations, Predicate Matchers, Boolean Matchers)
  it 'can_fulfill_order? returns true when sufficient stock available' do
    inventory = Inventory.new(shoe_id: shoe.id, quantity: 10)
    expect(inventory.can_fulfill_order?(5)).to be true
    expect(inventory.can_fulfill_order?(15)).to be false
  end

  # 18. [EASY] expect that quantity is converted to integer during initialization (Basic Expectations, Type Checking, be_a Matcher)
  it 'quantity is converted to integer during initialization' do
    inventory = Inventory.new(shoe_id: shoe.id, quantity: '10')
    expect(inventory.quantity).to be_a(Integer)
    expect(inventory.quantity).to eq(10)
  end

  # 19. [EASY] expect that reorder_level is converted to integer during initialization (Basic Expectations, Type Checking, be_a Matcher)
  it 'reorder_level is converted to integer during initialization' do
    inventory = Inventory.new(shoe_id: shoe.id, reorder_level: '8')
    expect(inventory.reorder_level).to be_a(Integer)
    expect(inventory.reorder_level).to eq(8)
  end

  # 20. [EASY] expect that in_stock? returns true when quantity > 0 (Basic Expectations, Predicate Matchers, Boolean Matchers)
  it 'in_stock? returns true when quantity > 0' do
    inventory = Inventory.new(shoe_id: shoe.id, quantity: 5)
    expect(inventory.in_stock?).to be true
  end

  # 21. [EASY] expect that in_stock? returns false when quantity <= 0 (Basic Expectations, Predicate Matchers, Boolean Matchers)
  it 'in_stock? returns false when quantity <= 0' do
    inventory = Inventory.new(shoe_id: shoe.id, quantity: 0)
    expect(inventory.in_stock?).to be false
  end

  # 22. [EASY] expect that out_of_stock? returns true when quantity <= 0 (Basic Expectations, Predicate Matchers, Boolean Matchers)
  it 'out_of_stock? returns true when quantity <= 0' do
    inventory = Inventory.new(shoe_id: shoe.id, quantity: 0)
    expect(inventory.out_of_stock?).to be true
  end

  # 23. [EASY] expect that out_of_stock? returns false when quantity > 0 (Basic Expectations, Predicate Matchers, Boolean Matchers)
  it 'out_of_stock? returns false when quantity > 0' do
    inventory = Inventory.new(shoe_id: shoe.id, quantity: 5)
    expect(inventory.out_of_stock?).to be false
  end

  # 24. [EASY] expect that low_stock? returns true when quantity <= reorder_level and > 0 (Basic Expectations, Predicate Matchers, Boolean Matchers)
  it 'low_stock? returns true when quantity <= reorder_level and > 0' do
    inventory = Inventory.new(shoe_id: shoe.id, quantity: 3, reorder_level: 5)
    expect(inventory.low_stock?).to be true
  end

  # 25. [EASY] expect that low_stock? returns false when quantity > reorder_level (Basic Expectations, Predicate Matchers, Boolean Matchers)
  it 'low_stock? returns false when quantity > reorder_level' do
    inventory = Inventory.new(shoe_id: shoe.id, quantity: 10, reorder_level: 5)
    expect(inventory.low_stock?).to be false
  end

  # INTERMEDIATE INVENTORY SPECS (5 specs) - MEDIUM DIFFICULTY

  # 26. [MEDIUM] expect that sufficient_stock? returns false when quantity <= reorder_level (Basic Expectations, Predicate Matchers, Boolean Matchers)
  it 'sufficient_stock? returns false when quantity <= reorder_level' do
    inventory = Inventory.new(shoe_id: shoe.id, quantity: 3, reorder_level: 5)
    expect(inventory.sufficient_stock?).to be false
  end

  # 27. [MEDIUM] expect that add_stock returns true and increases quantity for positive amounts (Basic Expectations, Change Matchers, Boolean Matchers)
  it 'add_stock returns true and increases quantity for positive amounts' do
    inventory = Inventory.new(shoe_id: shoe.id, quantity: 5)
    initial_quantity = inventory.quantity
    result = inventory.add_stock(10)
    expect(result).to be true
    expect(inventory.quantity).to eq(initial_quantity + 10)
  end

  # 28. [MEDIUM] expect that remove_stock returns true and decreases quantity for valid amounts (Basic Expectations, Change Matchers, Boolean Matchers)
  it 'remove_stock returns true and decreases quantity for valid amounts' do
    inventory = Inventory.new(shoe_id: shoe.id, quantity: 10)
    initial_quantity = inventory.quantity
    result = inventory.remove_stock(5)
    expect(result).to be true
    expect(inventory.quantity).to eq(initial_quantity - 5)
  end

  # 29. [MEDIUM] expect that quantity_needed_for_reorder calculates reorder amount correctly (Basic Expectations, Numeric Matchers, Complex Logic)
  it 'quantity_needed_for_reorder calculates reorder amount correctly' do
    inventory = Inventory.new(shoe_id: shoe.id, quantity: 2, reorder_level: 5)
    needed = inventory.quantity_needed_for_reorder
    expect(needed).to eq(8) # (5 * 2) - 2 = 8
  end

  # 30. [MEDIUM] expect that restock_to_level restocks inventory to specified level (Basic Expectations, Change Matchers, State Modification)
  it 'restock_to_level restocks inventory to specified level' do
    inventory = Inventory.new(shoe_id: shoe.id, quantity: 2)
    expect {
      inventory.restock_to_level(10)
    }.to change { inventory.quantity }.from(2).to(10)
  end
end
