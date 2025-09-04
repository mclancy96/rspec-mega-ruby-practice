require 'spec_helper'

RSpec.describe Review do
  # BASIC REVIEW SPECS (30 specs) - EASY DIFFICULTY

  # 1. [EASY] expect that a Review can be created with required attributes (Object Creation, Basic Expectations, Attribute Access)

  # 2. [EASY] expect that a Review instance has an id attribute (Attribute Access, Basic Expectations, Object Methods)

  # 3. [EASY] expect that a Review instance has a customer_id attribute (Attribute Access, Basic Expectations, Object Methods)

  # 4. [EASY] expect that a Review instance has a shoe_id attribute (Attribute Access, Basic Expectations, Object Methods)

  # 5. [EASY] expect that a Review instance has a rating attribute (Attribute Access, Basic Expectations, Object Methods)

  # 6. [EASY] expect that a Review instance has a comment attribute that defaults to empty string (Attribute Access, Basic Expectations, Default Values)

  # 7. [EASY] expect that a Review instance has a review_date attribute that defaults to today (Attribute Access, Basic Expectations, Default Values)

  # 8. [EASY] expect that a Review instance has helpful_votes attribute that defaults to 0 (Attribute Access, Basic Expectations, Default Values)

  # 9. [EASY] expect that a Review instance has verified_purchase attribute that defaults to false (Attribute Access, Basic Expectations, Default Values)

  # 10. [EASY] expect that creating a Review adds it to Review.all (Basic Expectations, Collection Matchers, Class Methods)

  # 11. [EASY] expect that Review.all returns array of all reviews (Basic Expectations, Collection Matchers, Class Methods)

  # 12. [EASY] expect that each new Review gets a unique id (Basic Expectations, Object Creation, Attribute Access)

  # 13. [EASY] expect that Review.find returns review with given id (Basic Expectations, Class Methods, Object Methods)

  # 14. [EASY] expect that Review.find returns nil when no review found (Basic Expectations, Class Methods, Nil Matchers)

  # 15. [EASY] expect that Review.find_by_customer returns reviews for given customer_id (Basic Expectations, Collection Matchers, Class Methods)

  # 16. [EASY] expect that Review.find_by_shoe returns reviews for given shoe_id (Basic Expectations, Collection Matchers, Class Methods)

  # 17. [EASY] expect that Review.verified_purchases returns only verified purchase reviews (Basic Expectations, Collection Matchers, Filtering Methods)

  # 18. [EASY] expect that Review.clear_all removes all reviews (Basic Expectations, Collection Matchers, Class Methods)

  # 19. [EASY] expect that Review.clear_all resets id counter (Basic Expectations, Numeric Matchers, Class Methods)

  # 20. [EASY] expect that customer returns Customer object for customer_id (Basic Expectations, Object Relationships, Association Methods)

  # 21. [EASY] expect that shoe returns Shoe object for shoe_id (Basic Expectations, Object Relationships, Association Methods)

  # 22. [EASY] expect that rating is converted to integer during initialization (Basic Expectations, Type Conversion, Object Creation)

  # 23. [EASY] expect that positive? returns true for ratings >= 4 (Basic Expectations, Boolean Matchers, Predicate Methods)

  # 24. [EASY] expect that positive? returns false for ratings < 4 (Basic Expectations, Boolean Matchers, Predicate Methods)

  # 25. [EASY] expect that negative? returns true for ratings <= 2 (Basic Expectations, Boolean Matchers, Predicate Methods)

  # 26. [EASY] expect that negative? returns false for ratings > 2 (Basic Expectations, Boolean Matchers, Predicate Methods)

  # 27. [EASY] expect that neutral? returns true for rating == 3 (Basic Expectations, Boolean Matchers, Predicate Methods)

  # 28. [EASY] expect that neutral? returns false for rating != 3 (Basic Expectations, Boolean Matchers, Predicate Methods)

  # 29. [EASY] expect that add_helpful_vote! increments helpful_votes by 1 (Basic Expectations, Numeric Matchers, Action Methods)

  # 30. [EASY] expect that remove_helpful_vote! decrements helpful_votes by 1 (Basic Expectations, Numeric Matchers, Action Methods)

  # INTERMEDIATE REVIEW SPECS (10 specs) - MEDIUM DIFFICULTY

  # 31. [MEDIUM] expect that helpful? returns true when helpful_votes >= 3 (Predicate Matchers, Boolean Matchers, Comparison Matchers)

  # 32. [MEDIUM] expect that recent? returns true for reviews within 30 days by default (Predicate Matchers, Boolean Matchers, Date/Time Logic)

  # 33. [MEDIUM] expect that valid? returns true for review with valid attributes (Predicate Matchers, Boolean Matchers, Validation)

  # 34. [MEDIUM] expect that valid? returns false when rating is not between 1-5 (Predicate Matchers, Boolean Matchers, Range Validation)

  # 35. [MEDIUM] expect that update_rating returns true for valid rating (1-5) (Boolean Matchers, Change Matchers, Validation)

  # 36. [MEDIUM] expect that days_since_review calculates correctly (Numeric Matchers, Date/Time Logic, Calculation Methods)

  # 37. [MEDIUM] expect that two reviews with same id are considered equal (Equality Matchers, Object Comparison, Complex Logic)

  # 38. [MEDIUM] expect that to_s returns formatted rating and comment preview (String Matchers, Object Methods, String Formatting)

  # 39. [MEDIUM] expect that verified_purchase can be set during initialization (Boolean Matchers, Object Creation, Attribute Access)

  # 40. [MEDIUM] expect that Review.find_by_customer returns empty array when no reviews found (Collection Matchers, Empty Matchers, Class Methods)
end
