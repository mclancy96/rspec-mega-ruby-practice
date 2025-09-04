require 'spec_helper'

RSpec.describe Category do
  # BASIC CATEGORY SPECS (20 specs) - EASY DIFFICULTY

  # 1. [EASY] expect that a Category can be created with required attributes (Basic Expectations, Object Creation)

  # 2. [EASY] expect that a Category instance has an id attribute (Basic Expectations, Attribute Access)

  # 3. [EASY] expect that a Category instance has a name attribute (Basic Expectations, Attribute Access)

  # 4. [EASY] expect that a Category instance has a description attribute that defaults to empty string (Basic Expectations, Default Values, String Matchers)

  # 5. [EASY] expect that a Category instance has an active attribute that defaults to true (Basic Expectations, Default Values, Boolean Matchers)

  # 6. [EASY] expect that creating a Category adds it to Category.all (Basic Expectations, Array Matchers, Class Methods)

  # 7. [EASY] expect that Category.all returns array of all categories (Basic Expectations, Array Matchers, Class Methods)

  # 8. [EASY] expect that each new Category gets a unique id (Basic Expectations, Equality Matchers, Uniqueness)

  # 9. [EASY] expect that Category.find returns category with given id (Basic Expectations, Class Methods, Equality Matchers)

  # 10. [EASY] expect that Category.find returns nil when no category found (Basic Expectations, Class Methods, Nil Matchers)

  # 11. [EASY] expect that Category.find_by_name returns category with matching name (case insensitive) (Basic Expectations, Class Methods, String Matchers, Case Insensitivity)

  # 12. [EASY] expect that Category.active_categories returns only active categories (Basic Expectations, Array Matchers, Class Methods, Filtering)

  # 13. [EASY] expect that Category.clear_all removes all categories (Basic Expectations, Array Matchers, Class Methods)

  # 14. [EASY] expect that Category.clear_all resets id counter (Basic Expectations, Class Methods, Equality Matchers)

  # 15. [EASY] expect that shoes returns array of shoes in this category (Basic Expectations, Array Matchers, Instance Methods, Object Relationships)

  # 16. [EASY] expect that shoes returns empty array when no shoes in category (Basic Expectations, Array Matchers, Empty Matchers)

  # 17. [EASY] expect that shoe_count returns number of shoes in category (Basic Expectations, Numeric Matchers, Instance Methods)

  # 18. [EASY] expect that average_shoe_price calculates correctly (Basic Expectations, Numeric Matchers, Instance Methods)

  # 19. [EASY] expect that average_shoe_price returns 0.0 when no shoes in category (Basic Expectations, Numeric Matchers, Edge Cases)

  # 20. [EASY] expect that average_shoe_price rounds to 2 decimal places (Basic Expectations, Numeric Matchers, Precision)

  # INTERMEDIATE CATEGORY SPECS (15 specs) - MEDIUM DIFFICULTY

  # 21. [MEDIUM] expect that deactivate! sets active to false (Change Matchers, State Changes, Instance Methods)

  # 22. [MEDIUM] expect that activate! sets active to true (Change Matchers, State Changes, Instance Methods)

  # 23. [MEDIUM] expect that valid? returns true for category with valid name (Predicate Matchers, Boolean Matchers, Validation)

  # 24. [MEDIUM] expect that valid? returns false when name is nil (Predicate Matchers, Boolean Matchers, Validation)

  # 25. [MEDIUM] expect that valid? returns false when name is empty string (Predicate Matchers, Boolean Matchers, Validation)

  # 26. [MEDIUM] expect that popular? returns true when shoe_count >= 5 (Predicate Matchers, Boolean Matchers, Complex Logic)

  # 27. [MEDIUM] expect that popular? returns false when shoe_count < 5 (Predicate Matchers, Boolean Matchers, Complex Logic)

  # 28. [MEDIUM] expect that premium? returns true when average_shoe_price > 150 (Predicate Matchers, Boolean Matchers, Complex Logic)

  # 29. [MEDIUM] expect that premium? returns false when average_shoe_price <= 150 (Predicate Matchers, Boolean Matchers, Complex Logic)

  # 30. [MEDIUM] expect that two categories with same id are considered equal (Basic Expectations, Equality Matchers, Object Comparison)

  # 31. [MEDIUM] expect that to_s returns the category name (Basic Expectations, String Matchers, Instance Methods)

  # 32. [MEDIUM] expect that Category.find_by_name is case insensitive (Basic Expectations, String Matchers, Case Insensitivity)

  # 33. [MEDIUM] expect that Category.active_categories excludes inactive categories (Basic Expectations, Array Matchers, Filtering)

  # 34. [MEDIUM] expect that shoe_count updates when shoes are added to category (Change Matchers, State Changes, Integration Testing)

  # 35. [MEDIUM] expect that average_shoe_price updates when shoe prices change (Change Matchers, State Changes, Integration Testing)
end
