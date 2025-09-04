require 'spec_helper'

RSpec.describe Inventory do
  # BASIC INVENTORY SPECS (25 specs) - EASY DIFFICULTY

  # 1. [EASY] expect that an Inventory can be created with required attributes (Basic Expectations, Object Creation)

  # 2. [EASY] expect that an Inventory instance has an id attribute (Basic Expectations, Attribute Access)

  # 3. [EASY] expect that an Inventory instance has a shoe_id attribute (Basic Expectations, Attribute Access)

  # 4. [EASY] expect that an Inventory instance has a quantity attribute that defaults to 0 (Basic Expectations, Default Values, Equality Matchers)

  # 5. [EASY] expect that an Inventory instance has a reorder_level attribute that defaults to 5 (Basic Expectations, Default Values, Equality Matchers)

  # 6. [EASY] expect that an Inventory instance has a location attribute that defaults to 'Warehouse A' (Basic Expectations, Default Values, String Matchers)

  # 7. [EASY] expect that creating an Inventory adds it to Inventory.all (Basic Expectations, Array Matchers, Class Methods)

  # 8. [EASY] expect that Inventory.all returns array of all inventory records (Basic Expectations, Array Matchers, Class Methods)

  # 9. [EASY] expect that each new Inventory gets a unique id (Basic Expectations, Equality Matchers, Uniqueness)

  # 10. [EASY] expect that Inventory.find returns inventory with given id (Basic Expectations, Class Methods, Equality Matchers)

  # 11. [EASY] expect that Inventory.find returns nil when no inventory found (Basic Expectations, Class Methods, Nil Matchers)

  # 12. [EASY] expect that Inventory.find_by_shoe returns inventory for given shoe_id (Basic Expectations, Class Methods, Equality Matchers)

  # 13. [EASY] expect that Inventory.low_stock_items returns items at or below reorder level (but > 0) (Basic Expectations, Array Matchers, Class Methods, Comparison Matchers)

  # 14. [EASY] expect that Inventory.out_of_stock_items returns items with quantity <= 0 (Basic Expectations, Array Matchers, Class Methods, Comparison Matchers)

  # 15. [EASY] expect that Inventory.clear_all removes all inventory records (Basic Expectations, Array Matchers, Class Methods)

  # 16. [EASY] expect that Inventory.clear_all resets id counter (Basic Expectations, Class Methods, Equality Matchers)

  # 17. [EASY] expect that shoe returns Shoe object for shoe_id (Basic Expectations, Object Relationships, Instance Methods)

  # 18. [EASY] expect that quantity is converted to integer during initialization (Basic Expectations, Type Checking, be_a Matcher)

  # 19. [EASY] expect that reorder_level is converted to integer during initialization (Basic Expectations, Type Checking, be_a Matcher)

  # 20. [EASY] expect that in_stock? returns true when quantity > 0 (Basic Expectations, Predicate Matchers, Boolean Matchers)

  # 21. [EASY] expect that in_stock? returns false when quantity <= 0 (Basic Expectations, Predicate Matchers, Boolean Matchers)

  # 22. [EASY] expect that out_of_stock? returns true when quantity <= 0 (Basic Expectations, Predicate Matchers, Boolean Matchers)

  # 23. [EASY] expect that out_of_stock? returns false when quantity > 0 (Basic Expectations, Predicate Matchers, Boolean Matchers)

  # 24. [EASY] expect that low_stock? returns true when quantity <= reorder_level and > 0 (Basic Expectations, Predicate Matchers, Boolean Matchers)

  # 25. [EASY] expect that low_stock? returns false when quantity > reorder_level (Basic Expectations, Predicate Matchers, Boolean Matchers)

  # INTERMEDIATE INVENTORY SPECS (5 specs) - MEDIUM DIFFICULTY

  # 26. [MEDIUM] expect that sufficient_stock? returns false when quantity <= reorder_level (Basic Expectations, Predicate Matchers, Boolean Matchers)

  # 27. [MEDIUM] expect that add_stock returns true and increases quantity for positive amounts (Basic Expectations, Change Matchers, Boolean Matchers)

  # 28. [MEDIUM] expect that remove_stock returns true and decreases quantity for valid amounts (Basic Expectations, Change Matchers, Boolean Matchers)

  # 29. [MEDIUM] expect that valid? returns true for inventory with valid attributes (Basic Expectations, Predicate Matchers, Boolean Matchers)

  # 30. [MEDIUM] expect that two inventory records with same id are considered equal (Basic Expectations, Equality Matchers, Object Comparison)
end
