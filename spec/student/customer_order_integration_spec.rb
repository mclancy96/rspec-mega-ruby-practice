require 'spec_helper'

RSpec.describe 'Customer-Order Integration' do
  let(:customer) { Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com') }
  let(:customer2) { Customer.new(first_name: 'Jane', last_name: 'Smith', email: 'jane@example.com') }
  let(:shoe1) { Shoe.new(brand: 'Nike', model: 'Air Force', price: 100.0) }
  let(:shoe2) { Shoe.new(brand: 'Adidas', model: 'Stan Smith', price: 80.0) }
  let(:shoe3) { Shoe.new(brand: 'Puma', model: 'Suede', price: 120.0) }

  before do
    Shoe.clear_all
    Customer.clear_all
    Order.clear_all
  end

  # INTEGRATION SPECS COMBINING CUSTOMERS AND ORDERS (35 specs) - MEDIUM DIFFICULTY

  # 1. [MEDIUM] expect that customer.orders returns all orders for that customer (Basic Expectations, Array Matchers, Object Relationships)
  it 'customer.orders returns all orders for that customer' do
    order1 = Order.new(customer_id: customer.id, shoes: [shoe1])
    order2 = Order.new(customer_id: customer.id, shoes: [shoe2])
    Order.new(customer_id: customer2.id, shoes: [shoe3])

    expect(customer.orders).to include(order1, order2)
    expect(customer.orders.length).to eq(2)
  end

  # 2. [MEDIUM] expect that customer.total_spent calculates correctly across multiple orders (Basic Expectations, Numeric Matchers, Complex Logic)
  it 'customer.total_spent calculates correctly across multiple orders' do
    Order.new(customer_id: customer.id, shoes: [shoe1])
    Order.new(customer_id: customer.id, shoes: [shoe2])

    expected_total = shoe1.price + shoe2.price
    expect(customer.total_spent).to eq(expected_total)
  end

  # 3. [MEDIUM] expect that customer.total_orders returns correct count (Basic Expectations, Numeric Matchers, Integration Testing)
  it 'customer.total_orders returns correct count' do
    Order.new(customer_id: customer.id, shoes: [shoe1])
    Order.new(customer_id: customer.id, shoes: [shoe2])
    Order.new(customer_id: customer2.id, shoes: [shoe3])

    expect(customer.total_orders).to eq(2)
    expect(customer2.total_orders).to eq(1)
  end

  # 4. [MEDIUM] expect that customer.frequent_shopper? works based on order count (Predicate Matchers, Boolean Matchers, Integration Testing)
  it 'customer.frequent_shopper? works based on order count' do
    expect(customer.frequent_shopper?).to be false

    5.times { |i| Order.new(customer_id: customer.id, shoes: [shoe1]) }

    expect(customer.frequent_shopper?).to be true
  end

  # 5. [MEDIUM] expect that customer.big_spender? works based on total spent (Predicate Matchers, Boolean Matchers, Integration Testing)
  it 'customer.big_spender? works based on total spent' do
    expect(customer.big_spender?).to be false

    Order.new(customer_id: customer.id, shoes: [shoe1, shoe2, shoe3])

    expect(customer.big_spender?).to be true
  end

  it 'order.customer returns correct Customer object' do
    order = Order.new(customer_id: customer.id, shoes: [shoe1])

    expect(order.customer).to eq(customer)
    expect(order.customer.email).to eq('john@example.com')
  end

  it 'creating orders for customer updates their totals' do
    expect do
      Order.new(customer_id: customer.id, shoes: [shoe1])
    end.to change { customer.total_orders }.from(0).to(1)
                                           .and change { customer.total_spent }.from(0).to(100.0)
  end

  it 'cancelling orders affects customer total_spent' do
    order = Order.new(customer_id: customer.id, shoes: [shoe1])

    expect do
      order.cancel!
    end.to change { customer.total_spent }.from(100.0).to(0.0)
  end

  it 'customer.recent_orders returns orders from specified timeframe' do
    old_order = Order.new(customer_id: customer.id, shoes: [shoe1])
    old_order.instance_variable_set(:@created_at, Time.now - (30 * 24 * 60 * 60))

    recent_order = Order.new(customer_id: customer.id, shoes: [shoe2])

    recent_orders = customer.recent_orders(days: 7)
    expect(recent_orders).to include(recent_order)
    expect(recent_orders).not_to include(old_order)
  end

  it 'customer with no orders has total_spent of 0' do
    expect(customer.total_spent).to eq(0.0)
  end

  it 'customer with no orders has total_orders of 0' do
    expect(customer.total_orders).to eq(0)
  end

  it 'customer with no orders is not frequent_shopper' do
    expect(customer.frequent_shopper?).to be false
  end

  it 'customer with no orders is not big_spender' do
    expect(customer.big_spender?).to be false
  end

  it 'customer.make_vip! affects their status correctly' do
    expect do
      customer.make_vip!
    end.to change { customer.vip? }.from(false).to(true)
  end

  it 'vip customers can be filtered correctly' do
    customer.make_vip!
    vip_customers = Customer.vip_customers

    expect(vip_customers).to include(customer)
    expect(vip_customers).not_to include(customer2)
  end

  it 'order totals with discounts affect customer total_spent' do
    discount = Discount.new(code: 'SAVE10', percentage: 10)
    order = Order.new(customer_id: customer.id, shoes: [shoe1], discount_code: discount.code)

    expected_spent = shoe1.price * 0.9
    expect(customer.total_spent).to eq(expected_spent)
  end

  it 'multiple orders for same customer accumulate correctly' do
    Order.new(customer_id: customer.id, shoes: [shoe1])
    Order.new(customer_id: customer.id, shoes: [shoe2])
    Order.new(customer_id: customer.id, shoes: [shoe3])

    expected_total = shoe1.price + shoe2.price + shoe3.price
    expect(customer.total_spent).to eq(expected_total)
    expect(customer.total_orders).to eq(3)
  end

  it 'expensive orders trigger big_spender status' do
    expensive_shoe = Shoe.new(brand: 'Luxury', model: 'Premium', price: 500.0)

    expect do
      Order.new(customer_id: customer.id, shoes: [expensive_shoe])
    end.to change { customer.big_spender? }.from(false).to(true)
  end

  it 'many small orders trigger frequent_shopper status' do
    cheap_shoe = Shoe.new(brand: 'Budget', model: 'Basic', price: 20.0)

    expect do
      6.times { Order.new(customer_id: customer.id, shoes: [cheap_shoe]) }
    end.to change { customer.frequent_shopper? }.from(false).to(true)
  end

  it 'orders from different customers don\'t cross-contaminate' do
    Order.new(customer_id: customer.id, shoes: [shoe1])
    Order.new(customer_id: customer2.id, shoes: [shoe2, shoe3])

    expect(customer.total_spent).to eq(shoe1.price)
    expect(customer2.total_spent).to eq(shoe2.price + shoe3.price)
    expect(customer.total_orders).to eq(1)
    expect(customer2.total_orders).to eq(1)
  end

  it 'customer.recent_orders handles different date ranges' do
    # Order from 2 days ago
    order1 = Order.new(customer_id: customer.id, shoes: [shoe1])
    order1.instance_variable_set(:@created_at, Time.now - (2 * 24 * 60 * 60))

    # Order from 10 days ago
    order2 = Order.new(customer_id: customer.id, shoes: [shoe2])
    order2.instance_variable_set(:@created_at, Time.now - (10 * 24 * 60 * 60))

    recent_7_days = customer.recent_orders(days: 7)
    recent_14_days = customer.recent_orders(days: 14)

    expect(recent_7_days).to include(order1)
    expect(recent_7_days).not_to include(order2)
    expect(recent_14_days).to include(order1, order2)
  end

  it 'deleting customer doesn\'t break order references' do
    order = Order.new(customer_id: customer.id, shoes: [shoe1])
    customer_id = customer.id

    Customer.instance_variable_get(:@customers).delete(customer_id)

    expect(order.customer_id).to eq(customer_id)
    expect(order.customer).to be_nil
  end

  it 'Order.find_by_customer works correctly' do
    order1 = Order.new(customer_id: customer.id, shoes: [shoe1])
    order2 = Order.new(customer_id: customer.id, shoes: [shoe2])
    Order.new(customer_id: customer2.id, shoes: [shoe3])

    customer_orders = Order.find_by_customer(customer.id)
    expect(customer_orders).to include(order1, order2)
    expect(customer_orders.length).to eq(2)
  end

  it 'customer order history updates in real-time' do
    expect(customer.orders).to be_empty

    order = Order.new(customer_id: customer.id, shoes: [shoe1])
    expect(customer.orders).to include(order)

    order.cancel!
    expect(customer.orders).to include(order)
    expect(order.status).to eq('cancelled')
  end

  it 'customers can have orders in different statuses' do
    order1 = Order.new(customer_id: customer.id, shoes: [shoe1])
    order2 = Order.new(customer_id: customer.id, shoes: [shoe2])
    order3 = Order.new(customer_id: customer.id, shoes: [shoe3])

    order1.ship!
    order2.cancel!
    # order3 remains pending

    orders = customer.orders
    statuses = orders.map(&:status)
    expect(statuses).to include('shipped', 'cancelled', 'pending')
  end

  it 'only completed orders affect some customer metrics' do
    order1 = Order.new(customer_id: customer.id, shoes: [shoe1])
    order2 = Order.new(customer_id: customer.id, shoes: [shoe2])

    order1.ship!
    order1.deliver!
    order2.cancel!

    completed_spent = customer.completed_orders_total
    expect(completed_spent).to eq(shoe1.price)
  end

  it 'pending orders are included in customer totals' do
    Order.new(customer_id: customer.id, shoes: [shoe1])
    Order.new(customer_id: customer.id, shoes: [shoe2])

    expect(customer.total_spent).to eq(shoe1.price + shoe2.price)
    expect(customer.total_orders).to eq(2)
  end

  it 'cancelled orders don\'t affect customer metrics' do
    order1 = Order.new(customer_id: customer.id, shoes: [shoe1])
    order2 = Order.new(customer_id: customer.id, shoes: [shoe2])

    order2.cancel!

    expect(customer.total_spent).to eq(shoe1.price)
    expect(customer.total_orders).to eq(1)
  end

  it 'customer status updates when crossing thresholds' do
    expect(customer.frequent_shopper?).to be false
    expect(customer.big_spender?).to be false

    # Create orders to cross thresholds
    5.times { Order.new(customer_id: customer.id, shoes: [shoe1]) }

    expect(customer.frequent_shopper?).to be true
    expect(customer.big_spender?).to be true
  end

  it 'customer.recent_orders excludes old orders correctly' do
    # Recent order
    recent_order = Order.new(customer_id: customer.id, shoes: [shoe1])

    # Old order
    old_order = Order.new(customer_id: customer.id, shoes: [shoe2])
    old_order.instance_variable_set(:@created_at, Time.now - (60 * 24 * 60 * 60))

    recent_orders = customer.recent_orders(days: 30)
    expect(recent_orders).to include(recent_order)
    expect(recent_orders).not_to include(old_order)
  end

  it 'Order.find_by_customer handles non-existent customers' do
    non_existent_id = 99_999
    orders = Order.find_by_customer(non_existent_id)
    expect(orders).to be_empty
  end

  it 'customer metrics update when order status changes' do
    order = Order.new(customer_id: customer.id, shoes: [shoe1])

    expect(customer.total_spent).to eq(shoe1.price)

    order.cancel!
    expect(customer.total_spent).to eq(0.0)
  end

  it 'large order customers get appropriate recognition' do
    expensive_shoes = [
      Shoe.new(brand: 'Luxury1', model: 'Premium1', price: 300.0),
      Shoe.new(brand: 'Luxury2', model: 'Premium2', price: 400.0)
    ]

    Order.new(customer_id: customer.id, shoes: expensive_shoes)

    expect(customer.big_spender?).to be true
    expect(customer.total_spent).to eq(700.0)
  end

  it 'customer order patterns can be analyzed' do
    # Mix of small and large orders
    Order.new(customer_id: customer.id, shoes: [shoe1])  # 100
    Order.new(customer_id: customer.id, shoes: [shoe2])  # 80
    Order.new(customer_id: customer.id, shoes: [shoe3])  # 120

    expect(customer.total_orders).to eq(3)
    expect(customer.total_spent).to eq(300.0)
    expect(customer.average_order_value).to eq(100.0)
  end

  it 'customer-order relationships handle edge cases' do
    # Customer with many orders
    10.times { |i| Order.new(customer_id: customer.id, shoes: [shoe1]) }

    expect(customer.orders.length).to eq(10)
    expect(customer.total_orders).to eq(10)

    # Empty customer
    expect(customer2.orders).to be_empty
    expect(customer2.total_orders).to eq(0)
    expect(customer2.total_spent).to eq(0.0)
  end
end
