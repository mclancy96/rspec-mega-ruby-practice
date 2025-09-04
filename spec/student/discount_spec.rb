require 'spec_helper'

RSpec.describe Discount do
  # BASIC DISCOUNT SPECS (25 specs) - EASY DIFFICULTY

  # 1. [EASY] expect that a Discount can be created with required attributes (Basic Expectations, Object Creation)

  # 2. [EASY] expect that a Discount instance has an id attribute (Basic Expectations, Attribute Access)

  # 3. [EASY] expect that a Discount instance has a code attribute (converted to uppercase) (Basic Expectations, Attribute Access, String Transformation)

  # 4. [EASY] expect that a Discount instance has a percentage attribute (Basic Expectations, Attribute Access)

  # 5. [EASY] expect that a Discount instance has an active attribute that defaults to true (Basic Expectations, Default Values, Boolean Matchers)

  # 6. [EASY] expect that a Discount instance has an expiry_date attribute (Basic Expectations, Attribute Access)

  # 7. [EASY] expect that a Discount instance has a minimum_purchase attribute that defaults to 0.0 (Basic Expectations, Default Values, Numeric Matchers)

  # 8. [EASY] expect that a Discount instance has a usage_limit attribute (Basic Expectations, Attribute Access)

  # 9. [EASY] expect that a Discount instance has a usage_count attribute that defaults to 0 (Basic Expectations, Default Values, Numeric Matchers)

  # 10. [EASY] expect that creating a Discount adds it to Discount.all (Basic Expectations, Array Matchers, Class Methods)

  # 11. [EASY] expect that Discount.all returns array of all discounts (Basic Expectations, Array Matchers, Class Methods)

  # 12. [EASY] expect that each new Discount gets a unique id (Basic Expectations, Equality Matchers, Uniqueness)

  # 13. [EASY] expect that Discount.find returns discount with given id (Basic Expectations, Class Methods, Equality Matchers)

  # 14. [EASY] expect that Discount.find returns nil when no discount found (Basic Expectations, Class Methods, Nil Matchers)

  # 15. [EASY] expect that Discount.find_by_code returns discount with matching code (case insensitive) (Basic Expectations, Class Methods, String Matchers, Case Insensitivity)

  # 16. [EASY] expect that Discount.active_discounts returns only active discounts (Basic Expectations, Array Matchers, Class Methods, Filtering)

  # 17. [EASY] expect that Discount.clear_all removes all discounts (Basic Expectations, Array Matchers, Class Methods)

  # 18. [EASY] expect that Discount.clear_all resets id counter (Basic Expectations, Class Methods, Equality Matchers)

  # 19. [EASY] expect that code is converted to uppercase during initialization (Basic Expectations, String Matchers, String Transformation)

  # 20. [EASY] expect that percentage is converted to float during initialization (Basic Expectations, Type Checking, be_a Matcher)

  # 21. [EASY] expect that minimum_purchase is converted to float during initialization (Basic Expectations, Type Checking, be_a Matcher)

  # 22. [EASY] expect that active? returns true for active, non-expired, non-usage-limited discounts (Predicate Matchers, Boolean Matchers, Complex Logic)

  # 23. [EASY] expect that active? returns false when active is false (Predicate Matchers, Boolean Matchers)

  # 24. [EASY] expect that expired? returns true when current date > expiry_date (Predicate Matchers, Boolean Matchers, Date/Time Logic)

  # 25. [EASY] expect that expired? returns false when expiry_date is nil (Predicate Matchers, Boolean Matchers, Nil Matchers)

  # INTERMEDIATE DISCOUNT SPECS (5 specs) - MEDIUM DIFFICULTY

  # 26. [MEDIUM] expect that expired? returns false when current date <= expiry_date (Predicate Matchers, Boolean Matchers, Date/Time Logic)

  # 27. [MEDIUM] expect that usage_limit_reached? returns true when usage_count >= usage_limit (Predicate Matchers, Boolean Matchers, Comparison Matchers)

  # 28. [MEDIUM] expect that usage_limit_reached? returns false when usage_limit is nil (Predicate Matchers, Boolean Matchers, Nil Matchers)

  # 29. [MEDIUM] expect that applicable_to_order? returns true when active and order_total >= minimum_purchase (Predicate Matchers, Boolean Matchers, Complex Logic)

  # 30. [MEDIUM] expect that apply_to_order calculates discount amount correctly (Basic Expectations, Numeric Matchers, Complex Logic)
end
