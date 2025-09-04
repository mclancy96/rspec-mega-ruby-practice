require 'spec_helper'

RSpec.describe Order do
  let(:customer) { Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com') }

  # BASIC ORDER SPECS (40 specs) - EASY DIFFICULTY

  # 1. [EASY] expect that an Order can be created with required attributes (Object Creation, Basic Expectations, Attribute Access)
  it 'can be created with required attributes' do
    order = Order.new(customer_id: customer.id)
    expect(order).to be_a(Order)
  end

  # 2. [EASY] expect that an Order instance has an id attribute (Attribute Access, Basic Expectations, Object Methods)
  it 'has an id attribute' do
    order = Order.new(customer_id: customer.id)
    expect(order.id).to be_a(Integer)
  end

  # 3. [EASY] expect that an Order instance has a customer_id attribute (Attribute Access, Basic Expectations, Object Methods)
  it 'has a customer_id attribute' do
    order = Order.new(customer_id: customer.id)
    expect(order.customer_id).to eq(customer.id)
  end

  # 4. [EASY] expect that an Order instance has a shoe_ids attribute that defaults to empty array (Attribute Access, Basic Expectations, Default Values)
  it 'has a shoe_ids attribute that defaults to empty array' do
    order = Order.new(customer_id: customer.id)
    expect(order.shoe_ids).to be_a(Array)
    expect(order.shoe_ids).to be_empty
  end

  # 5. [EASY] expect that an Order instance has a status attribute that defaults to 'pending' (Attribute Access, Basic Expectations, Default Values)
  it "has a status attribute that defaults to 'pending'" do
    order = Order.new(customer_id: customer.id)
    expect(order.status).to eq('pending')
  end

  # 6. [EASY] expect that an Order instance has an order_date attribute that defaults to today (Attribute Access, Basic Expectations, Default Values)
  it 'has an order_date attribute that defaults to today' do
    order = Order.new(customer_id: customer.id)
    expect(order.order_date).to eq(Date.today)
  end

  # 7. [EASY] expect that an Order instance has a shipping_address attribute (Attribute Access, Basic Expectations, Object Methods)
  it 'has a shipping_address attribute' do
    order = Order.new(customer_id: customer.id, shipping_address: '123 Main St')
    expect(order.shipping_address).to eq('123 Main St')
  end

  # 8. [EASY] expect that an Order instance has a discount_applied attribute that defaults to 0.0 (Attribute Access, Basic Expectations, Default Values)
  it 'has a discount_applied attribute that defaults to 0.0' do
    order = Order.new(customer_id: customer.id)
    expect(order.discount_applied).to eq(0.0)
  end

  # 9. [EASY] expect that creating an Order adds it to Order.all (Basic Expectations, Collection Matchers, Class Methods)
  it 'adds new orders to Order.all when created' do
    initial_count = Order.all.count
    order = Order.new(customer_id: customer.id)
    expect(Order.all.count).to eq(initial_count + 1)
    expect(Order.all).to include(order)
  end

  # 10. [EASY] expect that Order.all returns array of all orders (Basic Expectations, Collection Matchers, Class Methods)
  it 'Order.all returns an array of all orders' do
    expect(Order.all).to be_a(Array)
    order1 = Order.new(customer_id: customer.id)
    order2 = Order.new(customer_id: customer.id)
    expect(Order.all).to include(order1, order2)
  end

  # 11. [EASY] expect that each new Order gets a unique id (Basic Expectations, Object Creation, Attribute Access)
  it 'assigns unique ids to each new order' do
    order1 = Order.new(customer_id: customer.id)
    order2 = Order.new(customer_id: customer.id)
    expect(order1.id).not_to eq(order2.id)
  end

  # 12. [EASY] expect that Order.find returns order with given id (Basic Expectations, Class Methods, Object Methods)
  it 'Order.find returns order with matching id' do
    order = Order.new(customer_id: customer.id)
    found_order = Order.find(order.id)
    expect(found_order).to eq(order)
  end

  # 13. [EASY] expect that Order.find returns nil when no order found (Basic Expectations, Class Methods, Nil Matchers)
  it 'Order.find returns nil when no order found' do
    result = Order.find(99_999)
    expect(result).to be_nil
  end

  # 14. [EASY] expect that Order.find_by_customer returns orders for given customer_id (Basic Expectations, Collection Matchers, Class Methods)
  it 'Order.find_by_customer returns orders for given customer_id' do
    order1 = Order.new(customer_id: customer.id)
    order2 = Order.new(customer_id: customer.id)
    customer2 = Customer.new(first_name: 'Jane', last_name: 'Smith', email: 'jane@example.com')
    order3 = Order.new(customer_id: customer2.id)

    customer_orders = Order.find_by_customer(customer.id)
    expect(customer_orders).to include(order1, order2)
    expect(customer_orders).not_to include(order3)
  end

  # 15. [EASY] expect that Order.find_by_status returns orders with given status (Basic Expectations, Collection Matchers, Class Methods)
  it 'Order.find_by_status returns orders with given status' do
    pending_order = Order.new(customer_id: customer.id, status: 'pending')
    shipped_order = Order.new(customer_id: customer.id, status: 'shipped')

    pending_orders = Order.find_by_status('pending')
    expect(pending_orders).to include(pending_order)
    expect(pending_orders).not_to include(shipped_order)
  end

  # 16. [EASY] expect that Order.clear_all removes all orders (Basic Expectations, Collection Matchers, Class Methods)
  it 'Order.clear_all removes all orders' do
    Order.new(customer_id: customer.id)
    Order.new(customer_id: customer.id)
    expect(Order.all.count).to be > 0
    Order.clear_all
    expect(Order.all).to be_empty
  end

  # 17. [EASY] expect that Order.clear_all resets id counter (Basic Expectations, Numeric Matchers, Class Methods)
  it 'Order.clear_all resets id counter' do
    Order.new(customer_id: customer.id)
    Order.clear_all
    order = Order.new(customer_id: customer.id)
    expect(order.id).to eq(1)
  end

  # 18. [EASY] expect that customer returns Customer object for customer_id (Basic Expectations, Object Relationships, Association Methods)
  it 'customer returns Customer object for customer_id' do
    order = Order.new(customer_id: customer.id)
    expect(order.customer).to eq(customer)
  end

  # 19. [EASY] expect that customer returns nil when customer_id doesn't exist (Basic Expectations, Object Relationships, Nil Matchers)
  it "customer returns nil when customer_id doesn't exist" do
    order = Order.new(customer_id: customer.id)
    order.customer_id = 99_999
    expect(order.customer).to be_nil
  end

  # 20. [EASY] expect that shoes returns array of Shoe objects for shoe_ids (Basic Expectations, Collection Matchers, Association Methods)
  it 'shoes returns array of Shoe objects for shoe_ids' do
    shoe1 = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9)
    order = Order.new(customer_id: customer.id, shoe_ids: [shoe1.id, shoe2.id])
    expect(order.shoes).to include(shoe1, shoe2)
  end

  # 21. [EASY] expect that shoes returns empty array when shoe_ids is empty (Basic Expectations, Collection Matchers, Empty Matchers)
  it 'shoes returns empty array when shoe_ids is empty' do
    order = Order.new(customer_id: customer.id)
    expect(order.shoes).to be_empty
  end

  # 22. [EASY] expect that shoes filters out invalid shoe_ids (Basic Expectations, Collection Matchers, Array Filtering)
  it 'shoes filters out invalid shoe_ids' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    order = Order.new(customer_id: customer.id, shoe_ids: [shoe.id, 99_999])
    expect(order.shoes).to include(shoe)
    expect(order.shoes.count).to eq(1)
  end

  # 23. [EASY] expect that add_shoe adds shoe_id to shoe_ids array (Basic Expectations, Collection Matchers, Array Modification)
  it 'add_shoe adds shoe_id to shoe_ids array' do
    order = Order.new(customer_id: customer.id)
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    order.add_shoe(shoe.id)
    expect(order.shoe_ids).to include(shoe.id)
  end

  # 24. [EASY] expect that add_shoe doesn't add duplicate shoe_ids (Basic Expectations, Collection Matchers, Unique Values)
  it "add_shoe doesn't add duplicate shoe_ids" do
    order = Order.new(customer_id: customer.id)
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    order.add_shoe(shoe.id)
    order.add_shoe(shoe.id)
    expect(order.shoe_ids.count(shoe.id)).to eq(1)
  end

  # 25. [EASY] expect that remove_shoe removes shoe_id from shoe_ids array (Basic Expectations, Collection Matchers, Array Modification)
  it 'remove_shoe removes shoe_id from shoe_ids array' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    order = Order.new(customer_id: customer.id, shoe_ids: [shoe.id])
    order.remove_shoe(shoe.id)
    expect(order.shoe_ids).not_to include(shoe.id)
  end

  # 26. [EASY] expect that subtotal calculates sum of all shoe prices (Basic Expectations, Numeric Matchers, Calculation Methods)
  it 'subtotal calculates sum of all shoe prices' do
    shoe1 = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 150.0)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9, price: 80.0)
    order = Order.new(customer_id: customer.id, shoe_ids: [shoe1.id, shoe2.id])
    expect(order.subtotal).to eq(230.0)
  end

  # 27. [EASY] expect that subtotal returns 0 when no shoes in order (Basic Expectations, Numeric Matchers, Edge Cases)
  it 'subtotal returns 0 when no shoes in order' do
    order = Order.new(customer_id: customer.id)
    expect(order.subtotal).to eq(0.0)
  end

  # 28. [EASY] expect that discount_amount calculates correctly based on discount_applied percentage (Basic Expectations, Numeric Matchers, Calculation Methods)
  it 'discount_amount calculates correctly based on discount_applied percentage' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 100.0)
    order = Order.new(customer_id: customer.id, shoe_ids: [shoe.id])
    order.apply_discount(20.0)
    expect(order.discount_amount).to eq(20.0)
  end

  # 29. [EASY] expect that total returns subtotal minus discount_amount (Basic Expectations, Numeric Matchers, Calculation Methods)
  it 'total returns subtotal minus discount_amount' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 100.0)
    order = Order.new(customer_id: customer.id, shoe_ids: [shoe.id])
    order.apply_discount(10.0)
    expect(order.total).to eq(90.0)
  end

  # 30. [EASY] expect that apply_discount sets discount_applied percentage (Basic Expectations, Attribute Access, Value Assignment)
  it 'apply_discount sets discount_applied percentage' do
    order = Order.new(customer_id: customer.id)
    order.apply_discount(15.0)
    expect(order.discount_applied).to eq(15.0)
  end

  # 31. [EASY] expect that apply_discount doesn't allow negative percentages (Basic Expectations, Validation, Edge Cases)
  it "apply_discount doesn't allow negative percentages" do
    order = Order.new(customer_id: customer.id)
    order.apply_discount(-5.0)
    expect(order.discount_applied).to eq(0.0)
  end

  # 32. [EASY] expect that shoe_count returns number of shoes in order (Basic Expectations, Numeric Matchers, Count Methods)
  it 'shoe_count returns number of shoes in order' do
    shoe1 = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9)
    order = Order.new(customer_id: customer.id, shoe_ids: [shoe1.id, shoe2.id])
    expect(order.shoe_count).to eq(2)
  end

  # 33. [EASY] expect that update_status returns true for valid status (Basic Expectations, Boolean Matchers, Status Methods)
  it 'update_status returns true for valid status' do
    order = Order.new(customer_id: customer.id)
    result = order.update_status('processing')
    expect(result).to be true
  end

  # 34. [EASY] expect that update_status returns false for invalid status (Basic Expectations, Boolean Matchers, Status Methods)
  it 'update_status returns false for invalid status' do
    order = Order.new(customer_id: customer.id)
    result = order.update_status('invalid_status')
    expect(result).to be false
  end

  # 35. [EASY] expect that update_status changes the order status (Basic Expectations, Attribute Access, Value Assignment)
  it 'update_status changes the order status' do
    order = Order.new(customer_id: customer.id)
    order.update_status('processing')
    expect(order.status).to eq('processing')
  end

  # 36. [EASY] expect that VALID_STATUSES constant contains expected statuses (Basic Expectations, Collection Matchers, Constants)
  it 'VALID_STATUSES constant contains expected statuses' do
    expected_statuses = %w[pending processing shipped delivered cancelled returned]
    expect(Order::VALID_STATUSES).to eq(expected_statuses)
  end

  # 37. [EASY] expect that cancel! returns true when order can be cancelled (Basic Expectations, Boolean Matchers, Action Methods)
  it 'cancel! returns true when order can be cancelled' do
    order = Order.new(customer_id: customer.id, status: 'pending')
    result = order.cancel!
    expect(result).to be true
  end

  # 38. [EASY] expect that cancel! returns false when order cannot be cancelled (Basic Expectations, Boolean Matchers, Action Methods)
  it 'cancel! returns false when order cannot be cancelled' do
    order = Order.new(customer_id: customer.id, status: 'delivered')
    result = order.cancel!
    expect(result).to be false
  end

  # 39. [EASY] expect that cancel! sets status to 'cancelled' (Basic Expectations, Attribute Access, Action Methods)
  it "cancel! sets status to 'cancelled'" do
    order = Order.new(customer_id: customer.id, status: 'pending')
    order.cancel!
    expect(order.status).to eq('cancelled')
  end

  # 40. [EASY] expect that ship! returns true when order status is 'processing' (Basic Expectations, Boolean Matchers, Action Methods)
  it "ship! returns true when order status is 'processing'" do
    order = Order.new(customer_id: customer.id, status: 'processing')
    result = order.ship!
    expect(result).to be true
  end

  # INTERMEDIATE ORDER SPECS (30 specs) - MEDIUM DIFFICULTY

  # 41. [MEDIUM] expect that ship! returns false when order status is not 'processing' (Boolean Matchers, Predicate Matchers, Complex Logic)
  it "ship! returns false when order status is not 'processing'" do
    order = Order.new(customer_id: customer.id, status: 'pending')
    result = order.ship!
    expect(result).to be false
  end

  # 42. [MEDIUM] expect that ship! sets status to 'shipped' (Change Matchers, Attribute Access, Action Methods)
  it "ship! sets status to 'shipped'" do
    order = Order.new(customer_id: customer.id, status: 'processing')
    order.ship!
    expect(order.status).to eq('shipped')
  end

  # 43. [MEDIUM] expect that deliver! returns true when order status is 'shipped' (Boolean Matchers, Predicate Matchers, Action Methods)
  it "deliver! returns true when order status is 'shipped'" do
    order = Order.new(customer_id: customer.id, status: 'shipped')
    result = order.deliver!
    expect(result).to be true
  end

  # 44. [MEDIUM] expect that deliver! returns false when order status is not 'shipped' (Boolean Matchers, Predicate Matchers, Complex Logic)
  it "deliver! returns false when order status is not 'shipped'" do
    order = Order.new(customer_id: customer.id, status: 'pending')
    result = order.deliver!
    expect(result).to be false
  end

  # 45. [MEDIUM] expect that deliver! sets status to 'delivered' (Change Matchers, Attribute Access, Action Methods)
  it "deliver! sets status to 'delivered'" do
    order = Order.new(customer_id: customer.id, status: 'shipped')
    order.deliver!
    expect(order.status).to eq('delivered')
  end

  # 46. [MEDIUM] expect that valid? returns true for order with valid attributes (Predicate Matchers, Boolean Matchers, Validation)
  it 'valid? returns true for order with valid attributes' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    order = Order.new(customer_id: customer.id, shoe_ids: [shoe.id])
    expect(order.valid?).to be true
  end

  # 47. [MEDIUM] expect that valid? returns false when customer_id is nil (Predicate Matchers, Boolean Matchers, Nil Matchers)
  it 'valid? returns false when customer_id is nil' do
    order = Order.new(customer_id: nil)
    expect(order.valid?).to be false
  end

  # 48. [MEDIUM] expect that valid? returns false when customer doesn't exist (Predicate Matchers, Boolean Matchers, Object Relationships)
  it "valid? returns false when customer doesn't exist" do
    order = Order.new(customer_id: 99_999)
    expect(order.valid?).to be false
  end

  # 49. [MEDIUM] expect that valid? returns false when status is not in VALID_STATUSES (Predicate Matchers, Boolean Matchers, Collection Validation)
  it 'valid? returns false when status is not in VALID_STATUSES' do
    order = Order.new(customer_id: customer.id, status: 'invalid_status')
    expect(order.valid?).to be false
  end

  # 50. [MEDIUM] expect that valid? returns false when shoe_ids is empty (Predicate Matchers, Boolean Matchers, Empty Matchers)
  it 'valid? returns false when shoe_ids is empty' do
    order = Order.new(customer_id: customer.id, shoe_ids: [])
    expect(order.valid?).to be false
  end

  # 51. [MEDIUM] expect that pending? returns true when status is 'pending' (Predicate Matchers, Boolean Matchers, Status Methods)
  it "pending? returns true when status is 'pending'" do
    order = Order.new(customer_id: customer.id, status: 'pending')
    expect(order.pending?).to be true
  end

  # 52. [MEDIUM] expect that pending? returns false when status is not 'pending' (Predicate Matchers, Boolean Matchers, Status Methods)
  it "pending? returns false when status is not 'pending'" do
    order = Order.new(customer_id: customer.id, status: 'shipped')
    expect(order.pending?).to be false
  end

  # 53. [MEDIUM] expect that completed? returns true when status is 'delivered' (Predicate Matchers, Boolean Matchers, Status Methods)
  it "completed? returns true when status is 'delivered'" do
    order = Order.new(customer_id: customer.id, status: 'delivered')
    expect(order.completed?).to be true
  end

  # 54. [MEDIUM] expect that completed? returns false when status is not 'delivered' (Predicate Matchers, Boolean Matchers, Status Methods)
  it "completed? returns false when status is not 'delivered'" do
    order = Order.new(customer_id: customer.id, status: 'pending')
    expect(order.completed?).to be false
  end

  # 55. [MEDIUM] expect that cancelled? returns true when status is 'cancelled' (Predicate Matchers, Boolean Matchers, Status Methods)
  it "cancelled? returns true when status is 'cancelled'" do
    order = Order.new(customer_id: customer.id, status: 'cancelled')
    expect(order.cancelled?).to be true
  end

  # 56. [MEDIUM] expect that cancelled? returns false when status is not 'cancelled' (Predicate Matchers, Boolean Matchers, Status Methods)
  it "cancelled? returns false when status is not 'cancelled'" do
    order = Order.new(customer_id: customer.id, status: 'pending')
    expect(order.cancelled?).to be false
  end

  # 57. [MEDIUM] expect that days_since_order calculates correctly (Numeric Matchers, Date/Time Logic, Calculation Methods)
  it 'days_since_order calculates correctly' do
    order = Order.new(customer_id: customer.id)
    order.order_date = Date.today - 5
    expect(order.days_since_order).to eq(5)
  end

  # 58. [MEDIUM] expect that days_since_order returns 0 for today's order (Numeric Matchers, Date/Time Logic, Edge Cases)
  it "days_since_order returns 0 for today's order" do
    order = Order.new(customer_id: customer.id)
    expect(order.days_since_order).to eq(0)
  end

  # 59. [MEDIUM] expect that large_order? returns true when shoe_count >= 3 (Predicate Matchers, Boolean Matchers, Comparison Matchers)
  it 'large_order? returns true when shoe_count >= 3' do
    shoe1 = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9)
    shoe3 = Shoe.new(brand: 'Puma', model: 'Suede', size: 8)
    order = Order.new(customer_id: customer.id, shoe_ids: [shoe1.id, shoe2.id, shoe3.id])
    expect(order.large_order?).to be true
  end

  # 60. [MEDIUM] expect that large_order? returns false when shoe_count < 3 (Predicate Matchers, Boolean Matchers, Comparison Matchers)
  it 'large_order? returns false when shoe_count < 3' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    order = Order.new(customer_id: customer.id, shoe_ids: [shoe.id])
    expect(order.large_order?).to be false
  end

  # 61. [MEDIUM] expect that expensive_order? returns true when total >= 300 (Predicate Matchers, Boolean Matchers, Comparison Matchers)
  it 'expensive_order? returns true when total >= 300' do
    shoe1 = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 200.0)
    shoe2 = Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9, price: 150.0)
    order = Order.new(customer_id: customer.id, shoe_ids: [shoe1.id, shoe2.id])
    expect(order.expensive_order?).to be true
  end

  # 62. [MEDIUM] expect that expensive_order? returns false when total < 300 (Predicate Matchers, Boolean Matchers, Comparison Matchers)
  it 'expensive_order? returns false when total < 300' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 100.0)
    order = Order.new(customer_id: customer.id, shoe_ids: [shoe.id])
    expect(order.expensive_order?).to be false
  end

  # 63. [MEDIUM] expect that two orders with same id are considered equal (Equality Matchers, Object Comparison, Complex Logic)
  it 'two orders with same id are considered equal' do
    order1 = Order.new(customer_id: customer.id)
    order2 = Order.find(order1.id)
    expect(order1).to eq(order2)
  end

  # 64. [MEDIUM] expect that discount_amount returns 0 when no discount applied (Numeric Matchers, Edge Cases, Calculation Methods)
  it 'discount_amount returns 0 when no discount applied' do
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 100.0)
    order = Order.new(customer_id: customer.id, shoe_ids: [shoe.id])
    expect(order.discount_amount).to eq(0.0)
  end

  # 65. [MEDIUM] expect that apply_discount accepts 0 as valid percentage (Numeric Matchers, Edge Cases, Validation)
  it 'apply_discount accepts 0 as valid percentage' do
    order = Order.new(customer_id: customer.id)
    order.apply_discount(0.0)
    expect(order.discount_applied).to eq(0.0)
  end

  # 66. [MEDIUM] expect that cancel! cannot cancel delivered orders (Boolean Matchers, Complex Logic, Status Methods)
  it 'cancel! cannot cancel delivered orders' do
    order = Order.new(customer_id: customer.id, status: 'delivered')
    result = order.cancel!
    expect(result).to be false
    expect(order.status).to eq('delivered')
  end

  # 67. [MEDIUM] expect that cancel! cannot cancel already cancelled orders (Boolean Matchers, Complex Logic, Status Methods)
  it 'cancel! cannot cancel already cancelled orders' do
    order = Order.new(customer_id: customer.id, status: 'cancelled')
    result = order.cancel!
    expect(result).to be false
    expect(order.status).to eq('cancelled')
  end

  # 68. [MEDIUM] expect that cancel! cannot cancel returned orders (Boolean Matchers, Complex Logic, Status Methods)
  it 'cancel! cannot cancel returned orders' do
    order = Order.new(customer_id: customer.id, status: 'returned')
    result = order.cancel!
    expect(result).to be false
    expect(order.status).to eq('returned')
  end

  # 69. [MEDIUM] expect that Order.find_by_customer returns empty array when no orders found (Collection Matchers, Empty Matchers, Class Methods)
  it 'Order.find_by_customer returns empty array when no orders found' do
    result = Order.find_by_customer(99_999)
    expect(result).to be_empty
  end

  # 70. [MEDIUM] expect that Order.find_by_status returns empty array when no orders found (Collection Matchers, Empty Matchers, Class Methods)
  it 'Order.find_by_status returns empty array when no orders found' do
    result = Order.find_by_status('nonexistent_status')
    expect(result).to be_empty
  end
end
