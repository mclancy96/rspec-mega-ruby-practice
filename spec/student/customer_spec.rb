require 'spec_helper'

RSpec.describe Customer do
  # BASIC CUSTOMER SPECS (30 specs) - EASY DIFFICULTY

  # 1. [EASY] expect that a Customer can be created with required attributes (Basic Expectations, Object Creation)

  # 2. [EASY] expect that a Customer instance has an id attribute (Basic Expectations, Attribute Access)

  # 3. [EASY] expect that a Customer instance has a first_name attribute (Basic Expectations, Attribute Access)

  # 4. [EASY] expect that a Customer instance has a last_name attribute (Basic Expectations, Attribute Access)

  # 5. [EASY] expect that a Customer instance has an email attribute (Basic Expectations, Attribute Access)

  # 6. [EASY] expect that a Customer instance has an optional phone attribute (Basic Expectations, Attribute Access, Nil Matchers)

  # 7. [EASY] expect that a Customer instance has preferred_brands as empty array by default (Basic Expectations, Array Matchers, Default Values)

  # 8. [EASY] expect that a Customer instance has vip_status as false by default (Basic Expectations, Boolean Matchers, Default Values)

  # 9. [EASY] expect that creating a Customer adds it to Customer.all (Basic Expectations, Array Matchers, Class Methods)

  # 10. [EASY] expect that Customer.all returns array of all customers (Basic Expectations, Array Matchers, Class Methods)

  # 11. [EASY] expect that each new Customer gets a unique id (Basic Expectations, Equality Matchers, Uniqueness)

  # 12. [EASY] expect that Customer.find returns customer with given id (Basic Expectations, Class Methods, Equality Matchers)

  # 13. [EASY] expect that Customer.find returns nil when no customer found (Basic Expectations, Class Methods, Nil Matchers)

  # 14. [EASY] expect that Customer.find_by_email returns customer with matching email (case insensitive) (Basic Expectations, Class Methods, String Matchers, Case Insensitivity)

  # 15. [EASY] expect that Customer.find_by_email returns nil when no match found (Basic Expectations, Class Methods, Nil Matchers)

  # 16. [EASY] expect that Customer.vip_customers returns only customers with vip_status true (Basic Expectations, Array Matchers, Class Methods, Filtering)

  # 17. [EASY] expect that Customer.clear_all removes all customers (Basic Expectations, Array Matchers, Class Methods)

  # 18. [EASY] expect that Customer.clear_all resets id counter (Basic Expectations, Class Methods, Equality Matchers)

  # 19. [EASY] expect that full_name returns "first_name last_name" (Basic Expectations, String Matchers, String Interpolation)

  # 20. [EASY] expect that orders returns array of orders for this customer (Basic Expectations, Array Matchers, Instance Methods)

  # 21. [EASY] expect that orders returns empty array when no orders exist (Basic Expectations, Array Matchers, Empty Matchers)

  # 22. [EASY] expect that total_spent calculates sum of all order totals (Basic Expectations, Numeric Matchers, Instance Methods)

  # 23. [EASY] expect that total_spent returns 0 when no orders exist (Basic Expectations, Numeric Matchers, Default Values)

  # 24. [EASY] expect that total_orders returns count of customer's orders (Basic Expectations, Numeric Matchers, Instance Methods)

  # 25. [EASY] expect that total_orders returns 0 when no orders exist (Basic Expectations, Numeric Matchers, Default Values)

  # 26. [EASY] expect that reviews returns array of reviews by this customer (Basic Expectations, Array Matchers, Instance Methods)

  # 27. [EASY] expect that add_preferred_brand adds brand to preferred_brands array (Basic Expectations, Array Matchers, Change Matchers)

  # 28. [EASY] expect that add_preferred_brand doesn't add duplicate brands (Basic Expectations, Array Matchers, Uniqueness)

  # 29. [EASY] expect that remove_preferred_brand removes brand from preferred_brands (Basic Expectations, Array Matchers, Change Matchers)

  # 30. [EASY] expect that prefers_brand? returns true if brand is in preferred_brands (Basic Expectations, Predicate Matchers, Boolean Matchers)

  # INTERMEDIATE CUSTOMER SPECS (25 specs) - MEDIUM DIFFICULTY

  # 31. [MEDIUM] expect that prefers_brand? returns false if brand is not in preferred_brands (Predicate Matchers, Boolean Matchers, Collection Logic)

  # 32. [MEDIUM] expect that make_vip! sets vip_status to true (Change Matchers, Boolean Matchers, Action Methods)

  # 33. [MEDIUM] expect that remove_vip! sets vip_status to false (Change Matchers, Boolean Matchers, Action Methods)

  # 34. [MEDIUM] expect that frequent_shopper? returns true when customer has 5 or more orders (Predicate Matchers, Boolean Matchers, Comparison Matchers)

  # 35. [MEDIUM] expect that frequent_shopper? returns false when customer has fewer than 5 orders (Predicate Matchers, Boolean Matchers, Comparison Matchers)

  # 36. [MEDIUM] expect that big_spender? returns true when total_spent is 500 or more (Predicate Matchers, Boolean Matchers, Comparison Matchers)

  # 37. [MEDIUM] expect that big_spender? returns false when total_spent is less than 500 (Predicate Matchers, Boolean Matchers, Comparison Matchers)

  # 38. [MEDIUM] expect that valid? returns true for customer with valid attributes (Predicate Matchers, Boolean Matchers, Validation)

  # 39. [MEDIUM] expect that valid? returns false when first_name is nil (Predicate Matchers, Boolean Matchers, Nil Matchers)

  # 40. [MEDIUM] expect that valid? returns false when first_name is empty string (Predicate Matchers, Boolean Matchers, String Validation)

  # 41. [MEDIUM] expect that valid? returns false when last_name is nil (Predicate Matchers, Boolean Matchers, Nil Matchers)

  # 42. [MEDIUM] expect that valid? returns false when last_name is empty string (Predicate Matchers, Boolean Matchers, String Validation)

  # 43. [MEDIUM] expect that valid? returns false when email is nil (Predicate Matchers, Boolean Matchers, Nil Matchers)

  # 44. [MEDIUM] expect that valid? returns false when email format is invalid (Predicate Matchers, Boolean Matchers, String Validation)

  # 45. [MEDIUM] expect that recent_orders returns orders from last 30 days by default (Collection Matchers, Date/Time Logic, Filtering)

  # 46. [MEDIUM] expect that recent_orders accepts custom number of days (Collection Matchers, Date/Time Logic, Parameter Handling)

  # 47. [MEDIUM] expect that recent_orders returns empty array when no recent orders (Collection Matchers, Empty Matchers, Edge Cases)

  # 48. [MEDIUM] expect that two customers with same id are considered equal (Equality Matchers, Object Comparison, Complex Logic)

  # 49. [MEDIUM] expect that email validation requires @ symbol (String Matchers, Validation, Regular Expressions)

  # 50. [MEDIUM] expect that email validation requires domain extension (String Matchers, Validation, Regular Expressions)

  # 51. [MEDIUM] expect that Customer.vip_customers returns empty array when no VIPs exist (Collection Matchers, Empty Matchers, Class Methods)

  # 52. [MEDIUM] expect that phone attribute can be nil (Attribute Access, Nil Matchers, Optional Fields)

  # 53. [MEDIUM] expect that phone attribute can be set to string value (Attribute Access, String Matchers, Type Checking)

  # 54. [MEDIUM] expect that preferred_brands can store multiple brands (Collection Matchers, Array Manipulation, State Management)

  # 55. [MEDIUM] expect that preferred_brands maintains order of addition (Collection Matchers, Array Order, State Management)
end
