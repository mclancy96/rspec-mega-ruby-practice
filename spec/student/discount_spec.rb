require 'spec_helper'

RSpec.describe Discount do
  # BASIC DISCOUNT SPECS (25 specs) - EASY DIFFICULTY

  # 1. [EASY] expect that a Discount can be created with required attributes (Basic Expectations, Object Creation)
  it 'can be created with required attributes' do
    discount = Discount.new(code: 'SAVE10', percentage: 10)
    expect(discount).to be_a(Discount)
    expect(discount.code).to eq('SAVE10')
    expect(discount.percentage).to eq(10.0)
  end

  # 2. [EASY] expect that a Discount instance has an id attribute (Basic Expectations, Attribute Access)
  it 'has an id attribute' do
    discount = Discount.new(code: 'SAVE10', percentage: 10)
    expect(discount.id).to be_a(Integer)
    expect(discount.id).to be > 0
  end

  # 3. [EASY] expect that a Discount instance has a code attribute (converted to uppercase) (Basic Expectations, Attribute Access, String Transformation)
  it 'has a code attribute (converted to uppercase)' do
    discount = Discount.new(code: 'save10', percentage: 10)
    expect(discount.code).to eq('SAVE10')
  end

  # 4. [EASY] expect that a Discount instance has a percentage attribute (Basic Expectations, Attribute Access)
  it 'has a percentage attribute' do
    discount = Discount.new(code: 'SAVE10', percentage: 15.5)
    expect(discount.percentage).to eq(15.5)
  end

  # 5. [EASY] expect that a Discount instance has an active attribute that defaults to true (Basic Expectations, Default Values, Boolean Matchers)
  it 'has an active attribute that defaults to true' do
    discount = Discount.new(code: 'SAVE10', percentage: 10)
    expect(discount.active).to be true
  end

  # 10. [EASY] expect that apply_to_order calculates discount correctly (Basic Expectations, Numeric Matchers)
  it 'apply_to_order calculates discount correctly' do
    discount = Discount.new(code: 'SAVE10', percentage: 10)
    order_total = 100.0
    discounted_total = discount.apply_to_order(order_total)
    expect(discounted_total).to eq(90.0)
  end

  # 11. [EASY] expect that Discount.all returns array of all discounts (Basic Expectations, Array Matchers, Class Methods)
  it 'Discount.all returns array of all discounts' do
    expect(Discount.all).to be_a(Array)
    discount1 = Discount.new(code: 'SAVE10', percentage: 10)
    discount2 = Discount.new(code: 'SAVE20', percentage: 20)
    expect(Discount.all).to include(discount1, discount2)
  end

  # 12. [EASY] expect that each new Discount gets a unique id (Basic Expectations, Equality Matchers, Uniqueness)
  it 'assigns unique ids to each new discount' do
    discount1 = Discount.new(code: 'SAVE10', percentage: 10)
    discount2 = Discount.new(code: 'SAVE20', percentage: 20)
    expect(discount1.id).not_to eq(discount2.id)
  end

  # 13. [EASY] expect that Discount.find returns discount with given id (Basic Expectations, Class Methods, Equality Matchers)
  it 'Discount.find returns discount with matching id' do
    discount = Discount.new(code: 'SAVE10', percentage: 10)
    found_discount = Discount.find(discount.id)
    expect(found_discount).to eq(discount)
  end

  # 14. [EASY] expect that Discount.find returns nil when no discount found (Basic Expectations, Class Methods, Nil Matchers)
  it 'Discount.find returns nil when no discount found' do
    result = Discount.find(99_999)
    expect(result).to be_nil
  end

  # 15. [EASY] expect that Discount.find_by_code returns discount with matching code (case insensitive) (Basic Expectations, Class Methods, String Matchers, Case Insensitivity)
  it 'Discount.find_by_code returns discount with matching code (case insensitive)' do
    discount = Discount.new(code: 'SAVE10', percentage: 10)
    found_discount = Discount.find_by_code('save10')
    expect(found_discount).to eq(discount)
  end

  # 16. [EASY] expect that Discount.active_discounts returns only active discounts (Basic Expectations, Array Matchers, Class Methods, Filtering)
  it 'Discount.active_discounts returns only active discounts' do
    active_discount = Discount.new(code: 'SAVE10', percentage: 10, active: true)
    inactive_discount = Discount.new(code: 'SAVE20', percentage: 20, active: false)

    active_discounts = Discount.active_discounts
    expect(active_discounts).to include(active_discount)
    expect(active_discounts).not_to include(inactive_discount)
  end

  # 17. [EASY] expect that Discount.clear_all removes all discounts (Basic Expectations, Array Matchers, Class Methods)
  it 'Discount.clear_all removes all discounts' do
    Discount.new(code: 'SAVE10', percentage: 10)
    Discount.new(code: 'SAVE20', percentage: 20)
    expect(Discount.all.count).to be > 0
    Discount.clear_all
    expect(Discount.all).to be_empty
  end

  # 18. [EASY] expect that Discount.clear_all resets id counter (Basic Expectations, Class Methods, Equality Matchers)
  it 'Discount.clear_all resets id counter' do
    Discount.new(code: 'SAVE10', percentage: 10)
    Discount.clear_all
    discount = Discount.new(code: 'SAVE10', percentage: 10)
    expect(discount.id).to eq(1)
  end

  # [EASY] expect that active? returns true for active, non-expired, non-usage-limited discounts (Predicate Matchers, Boolean Matchers, Complex Logic)
  it 'active? returns true for active, non-expired, non-usage-limited discounts' do
    discount = Discount.new(code: 'SAVE10', percentage: 10, expiry_date: Date.today + 30)
    expect(discount.active?).to be true
  end

  # [EASY] expect that active? returns false when active is false (Predicate Matchers, Boolean Matchers)
  it 'active? returns false when active is false' do
    discount = Discount.new(code: 'SAVE10', percentage: 10, active: false)
    expect(discount.active?).to be false
  end

  # [EASY] expect that expired? returns true when current date > expiry_date (Predicate Matchers, Boolean Matchers, Date/Time Logic)
  it 'expired? returns true when current date > expiry_date' do
    discount = Discount.new(code: 'SAVE10', percentage: 10, expiry_date: Date.today - 1)
    expect(discount.expired?).to be true
  end

  # 26. [MEDIUM] expect that expired? returns false when current date <= expiry_date (Predicate Matchers, Boolean Matchers, Date/Time Logic)
  it 'expired? returns false when current date <= expiry_date' do
    discount = Discount.new(code: 'SAVE10', percentage: 10, expiry_date: Date.today + 1)
    expect(discount.expired?).to be false

    discount_today = Discount.new(code: 'SAVE20', percentage: 20, expiry_date: Date.today)
    expect(discount_today.expired?).to be false
  end

  # 26. [MEDIUM] expect that usage_limit_reached? returns true when usage_count >= usage_limit (Predicate Matchers, Boolean Matchers, Comparison Matchers)
  it 'usage_limit_reached? returns true when usage_count >= usage_limit' do
    discount = Discount.new(code: 'SAVE10', percentage: 10, usage_limit: 1)
    discount.use_discount!
    expect(discount.usage_limit_reached?).to be true
  end

  # 28. [MEDIUM] expect that valid? returns true for valid discount (Predicate Matchers, Validation Logic)
  it 'valid? returns true for valid discount' do
    discount = Discount.new(code: 'SAVE20', percentage: 20, active: true)
    expect(discount.valid?).to be true
  end

  # 29. [MEDIUM] expect that use_discount! increments usage count (Change Matchers, State Modification)
  it 'use_discount! increments usage count' do
    discount = Discount.new(code: 'SAVE20', percentage: 20, active: true)
    initial_count = discount.usage_count
    discount.use_discount!
    expect(discount.usage_count).to eq(initial_count + 1)
  end

  # 30. [MEDIUM] expect that applicable_to_order? checks if discount can be applied to order (Predicate Matchers, Complex Logic)
  it 'applicable_to_order? checks if discount can be applied to order' do
    discount = Discount.new(code: 'SAVE10', percentage: 10, minimum_purchase: 50)
    high_value_order = double('order', total: 100)
    low_value_order = double('order', total: 30)

    expect(discount.applicable_to_order?(high_value_order)).to be true
    expect(discount.applicable_to_order?(low_value_order)).to be false
  end

  # 31. [MEDIUM] expect that activate! makes discount active (Change Matchers, State Modification)
  it 'activate! makes discount active' do
    discount = Discount.new(code: 'SAVE10', percentage: 10, active: false)
    expect do
      discount.activate!
    end.to change { discount.active }.from(false).to(true)
  end

  # 32. [MEDIUM] expect that exclusive? returns true for high-value discounts (Predicate Matchers, Complex Logic)
  it 'exclusive? returns true for high-value discounts' do
    exclusive_discount = Discount.new(code: 'VIP50', percentage: 50)
    regular_discount = Discount.new(code: 'SAVE10', percentage: 10)

    expect(exclusive_discount.exclusive?).to be true
    expect(regular_discount.exclusive?).to be false
  end

  # [MEDIUM] expect that deactivate! makes discount inactive (Change Matchers, State Modification)
  it 'deactivate! makes discount inactive' do
    discount = Discount.new(code: 'SAVE10', percentage: 10, active: true)
    expect do
      discount.deactivate!
    end.to change { discount.active }.from(true).to(false)
  end

  # [MEDIUM] expect that extend_expiry extends the expiry date (Date/Time Logic, State Modification)
  it 'extend_expiry extends the expiry date' do
    discount = Discount.new(code: 'SAVE10', percentage: 10, expiry_date: Date.today + 7)
    original_expiry = discount.expiry_date
    discount.extend_expiry(7)
    expect(discount.expiry_date).to eq(original_expiry + 7)
  end

  # [MEDIUM] expect that update_percentage changes the discount percentage (State Modification)
  it 'update_percentage changes the discount percentage' do
    discount = Discount.new(code: 'SAVE10', percentage: 10)
    expect do
      discount.update_percentage(20)
    end.to change { discount.percentage }.from(10.0).to(20.0)
  end

  # [MEDIUM] expect that high_value? returns true for high percentage discounts (Predicate Matchers, Complex Logic)
  it 'high_value? returns true for high percentage discounts' do
    high_discount = Discount.new(code: 'BIG30', percentage: 30)
    low_discount = Discount.new(code: 'SMALL5', percentage: 5)

    expect(high_discount.high_value?).to be true
    expect(low_discount.high_value?).to be false
  end

  # [MEDIUM] expect that days_until_expiry returns correct number of days (Date/Time Logic)
  it 'days_until_expiry returns correct number of days' do
    discount = Discount.new(code: 'SAVE10', percentage: 10, expiry_date: Date.today + 7)
    expect(discount.days_until_expiry).to eq(7)
  end

  # [MEDIUM] expect that usage_remaining returns correct number of uses left (Complex Logic)
  it 'usage_remaining returns correct number of uses left' do
    discount = Discount.new(code: 'SAVE10', percentage: 10, usage_limit: 5)
    discount.use_discount!
    expect(discount.usage_remaining).to eq(4)
  end
end
