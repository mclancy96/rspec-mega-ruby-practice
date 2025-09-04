require_relative '../lib/shantels_shoe_warehouse'

RSpec.configure do |config|
  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end

  config.mock_with :rspec do |mocks|
    mocks.verify_partial_doubles = true
  end

  config.shared_context_metadata_behavior = :apply_to_host_groups

  # Clear all data before each test
  config.before(:each) do
    Shoe.clear_all
    Customer.clear_all
    Order.clear_all
    Category.clear_all
    Review.clear_all
    Inventory.clear_all
    Discount.clear_all
  end
end
