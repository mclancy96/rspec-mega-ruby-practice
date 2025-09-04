require 'spec_helper'

RSpec.describe Shoe do
  # BASIC SHOE SPECS (25 specs) - EASY DIFFICULTY

  # 1. [EASY] expect that a Shoe can be created with required attributes (Basic Expectations, Object Creation)

  # 2. [EASY] expect that a Shoe instance has an id attribute (Basic Expectations, Attribute Access)

  # 3. [EASY] expect that a Shoe instance has a name attribute (Basic Expectations, Attribute Access)

  # 4. [EASY] expect that a Shoe instance has a brand attribute (Basic Expectations, Attribute Access)

  # 5. [EASY] expect that a Shoe instance has a price attribute (Basic Expectations, Attribute Access)

  # 6. [EASY] expect that a Shoe instance has a size attribute (Basic Expectations, Attribute Access)

  # 7. [EASY] expect that a Shoe instance has a style attribute (Basic Expectations, Attribute Access)

  # 8. [EASY] expect that a Shoe instance has a category_id attribute (Basic Expectations, Attribute Access)

  # 9. [EASY] expect that creating a Shoe adds it to Shoe.all (Basic Expectations, Array Matchers, Class Methods)

  # 10. [EASY] expect that Shoe.all returns array of all shoes (Basic Expectations, Array Matchers, Class Methods)

  # 11. [EASY] expect that each new Shoe gets a unique id (Basic Expectations, Equality Matchers, Uniqueness)

  # 12. [EASY] expect that Shoe.find returns shoe with given id (Basic Expectations, Class Methods, Equality Matchers)

  # 13. [EASY] expect that Shoe.find returns nil when no shoe found (Basic Expectations, Class Methods, Nil Matchers)

  # 14. [EASY] expect that Shoe.find_by_brand returns shoes with matching brand (Basic Expectations, Array Matchers, Class Methods)

  # 15. [EASY] expect that Shoe.find_by_style returns shoes with matching style (Basic Expectations, Array Matchers, Class Methods)

  # 16. [EASY] expect that Shoe.clear_all removes all shoes (Basic Expectations, Array Matchers, Class Methods)

  # 17. [EASY] expect that Shoe.clear_all resets id counter (Basic Expectations, Class Methods, Equality Matchers)

  # 18. [EASY] expect that category returns Category object for category_id (Basic Expectations, Object Relationships, Instance Methods)

  # 19. [EASY] expect that reviews returns array of reviews for this shoe (Basic Expectations, Array Matchers, Instance Methods)

  # 20. [EASY] expect that reviews returns empty array when no reviews exist (Basic Expectations, Array Matchers, Empty Matchers)

  # 21. [EASY] expect that average_rating calculates correctly (Basic Expectations, Numeric Matchers, Instance Methods)

  # 22. [EASY] expect that average_rating returns 0.0 when no reviews exist (Basic Expectations, Numeric Matchers, Default Values)

  # 23. [EASY] expect that review_count returns number of reviews (Basic Expectations, Numeric Matchers, Instance Methods)

  # 24. [EASY] expect that review_count returns 0 when no reviews exist (Basic Expectations, Numeric Matchers, Default Values)

  # 25. [EASY] expect that price is converted to float during initialization (Basic Expectations, Type Checking, be_a Matcher)

  # INTERMEDIATE SHOE SPECS (25 specs) - MEDIUM DIFFICULTY

  # 26. [MEDIUM] expect that a shoe with empty model is invalid (Predicate Matchers, Boolean Matchers, Validation)

  # 27. [MEDIUM] expect that a shoe with nil size is invalid (Predicate Matchers, Boolean Matchers, Nil Matchers)

  # 28. [MEDIUM] expect that a shoe with zero size is invalid (Predicate Matchers, Boolean Matchers, Edge Cases)

  # 29. [MEDIUM] expect that a shoe with negative size is invalid (Predicate Matchers, Boolean Matchers, Edge Cases)

  # 30. [MEDIUM] expect that a shoe with negative price is invalid (Predicate Matchers, Boolean Matchers, Edge Cases)

  # 31. [MEDIUM] expect that luxury? returns true for shoes over $200 (Predicate Matchers, Boolean Matchers, Comparison Matchers)

  # 32. [MEDIUM] expect that luxury? returns false for shoes $200 or under (Predicate Matchers, Boolean Matchers, Comparison Matchers)

  # 33. [MEDIUM] expect that available? returns the value of in_stock (Predicate Matchers, Boolean Matchers, Attribute Access)

  # 34. [MEDIUM] expect that make_unavailable! sets in_stock to false (Change Matchers, Boolean Matchers, Action Methods)

  # 35. [MEDIUM] expect that restock! sets in_stock to true (Change Matchers, Boolean Matchers, Action Methods)

  # 36. [MEDIUM] expect that discounted_price returns original price when discount is 0 (Numeric Matchers, Edge Cases, Calculation Methods)

  # 37. [MEDIUM] expect that discounted_price calculates correctly for valid discount percentage (Numeric Matchers, Calculation Methods, Instance Methods)

  # 38. [MEDIUM] expect that discounted_price returns original price for negative discount (Numeric Matchers, Edge Cases, Validation)

  # 39. [MEDIUM] expect that category returns nil when category_id is nil (Object Relationships, Nil Matchers, Association Methods)

  # 40. [MEDIUM] expect that category returns the associated Category object when category_id is set (Object Relationships, Association Methods, Instance Methods)

  # 41. [MEDIUM] expect that reviews returns an array of reviews for this shoe (Collection Matchers, Association Methods, Instance Methods)

  # 42. [MEDIUM] expect that reviews returns empty array when no reviews exist (Collection Matchers, Empty Matchers, Edge Cases)

  # 43. [MEDIUM] expect that average_rating returns 0.0 when no reviews exist (Numeric Matchers, Edge Cases, Default Values)

  # 44. [MEDIUM] expect that average_rating calculates correctly from multiple reviews (Numeric Matchers, Calculation Methods, Collection Logic)

  # 45. [MEDIUM] expect that average_rating rounds to 2 decimal places (Numeric Matchers, Precision Testing, Calculation Methods)

  # 46. [MEDIUM] expect that price is converted to float during initialization (Type Conversion, be_a Matcher, Object Creation)

  # 47. [MEDIUM] expect that rating is always stored as an integer (Type Conversion, be_a Matcher, Attribute Access)

  # 48. [MEDIUM] expect that brand comparison in find_by_brand is case insensitive (String Matchers, Case Sensitivity, Class Methods)

  # 49. [MEDIUM] expect that shoes can be created with a category_id (Object Creation, Object Relationships, Attribute Access)

  # 50. [MEDIUM] expect that multiple shoes can have the same brand (Collection Matchers, Class Methods, Non-uniqueness)
end
