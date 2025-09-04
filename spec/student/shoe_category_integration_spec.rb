require 'spec_helper'

RSpec.describe 'Shoe-Category Integration' do
  # INTEGRATION SPECS COMBINING SHOES AND CATEGORIES (30 specs) - MEDIUM DIFFICULTY

  # 1. [MEDIUM] expect that a shoe with category_id correctly associates with a category (Basic Expectations, Object Relationships, Integration Testing)

  # 2. [MEDIUM] expect that category.shoes returns all shoes in that category (Basic Expectations, Array Matchers, Object Relationships)

  # 3. [MEDIUM] expect that category.shoe_count returns correct count of shoes (Basic Expectations, Numeric Matchers, Integration Testing)

  # 4. [MEDIUM] expect that category.average_shoe_price calculates correctly across multiple shoes (Basic Expectations, Numeric Matchers, Complex Logic)

  # 5. [MEDIUM] expect that removing a shoe updates the category's shoe_count (Change Matchers, State Changes, Integration Testing)

  # 6. [MEDIUM] expect that changing a shoe's price updates category's average_shoe_price (Change Matchers, State Changes, Integration Testing)

  # 7. [MEDIUM] expect that a category with no shoes has shoe_count of 0 (Basic Expectations, Numeric Matchers, Edge Cases)

  # 8. [MEDIUM] expect that a category with no shoes has average_shoe_price of 0.0 (Basic Expectations, Numeric Matchers, Edge Cases)

  # 9. [MEDIUM] expect that category.popular? works correctly based on shoe count (Predicate Matchers, Boolean Matchers, Integration Testing)

  # 10. [MEDIUM] expect that category.premium? works correctly based on average price (Predicate Matchers, Boolean Matchers, Integration Testing)

  # 11. [MEDIUM] expect that shoes from different categories don't affect each other's averages (Basic Expectations, Integration Testing, Data Isolation)

  # 12. [MEDIUM] expect that deactivating a category doesn't affect its shoes (Basic Expectations, State Changes, Integration Testing)

  # 13. [MEDIUM] expect that shoes can exist without being assigned to a category (Basic Expectations, Nil Matchers, Object Relationships)

  # 14. [MEDIUM] expect that category association works with luxury shoes (Basic Expectations, Integration Testing, Object Relationships)

  # 15. [MEDIUM] expect that category association works with regular shoes (Basic Expectations, Integration Testing, Object Relationships)

  # 16. [MEDIUM] expect that multiple shoes can belong to the same category (Basic Expectations, Array Matchers, Integration Testing)

  # 17. [MEDIUM] expect that shoes with different brands can be in same category (Basic Expectations, Array Matchers, Integration Testing)

  # 18. [MEDIUM] expect that shoes with different prices affect category averages correctly (Basic Expectations, Numeric Matchers, Complex Logic)

  # 19. [MEDIUM] expect that adding shoes to category updates popular? status (Change Matchers, Predicate Matchers, State Changes)

  # 20. [MEDIUM] expect that adding expensive shoes to category updates premium? status (Change Matchers, Predicate Matchers, State Changes)

  # 21. [MEDIUM] expect that shoe.category returns nil when category is deleted (Basic Expectations, Nil Matchers, Object Relationships)

  # 22. [MEDIUM] expect that category.shoes is empty when all shoes are removed (Basic Expectations, Array Matchers, Empty Matchers)

  # 23. [MEDIUM] expect that creating shoes with same category_id groups them correctly (Basic Expectations, Array Matchers, Integration Testing)

  # 24. [MEDIUM] expect that category average price calculation handles edge cases (Basic Expectations, Numeric Matchers, Edge Cases)

  # 25. [MEDIUM] expect that category shoe count updates immediately when shoes added (Change Matchers, State Changes, Integration Testing)

  # 26. [MEDIUM] expect that popular categories can be identified correctly (Basic Expectations, Predicate Matchers, Filtering)

  # 27. [MEDIUM] expect that premium categories can be identified correctly (Basic Expectations, Predicate Matchers, Filtering)

  # 28. [MEDIUM] expect that mixed-price categories calculate averages correctly (Basic Expectations, Numeric Matchers, Complex Logic)

  # 29. [MEDIUM] expect that categories maintain separate counts and averages (Basic Expectations, Integration Testing, Data Isolation)

  # 30. [MEDIUM] expect that shoe-category relationship survives data clearing (Basic Expectations, Integration Testing, State Persistence)
end
