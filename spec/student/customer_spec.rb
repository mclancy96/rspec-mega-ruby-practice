require 'spec_helper'

RSpec.describe Customer do
  # BASIC CUSTOMER SPECS (30 specs) - EASY DIFFICULTY

  # 1. [EASY] expect that a Customer can be created with required attributes (Basic Expectations, Object Creation)
  it 'can be created with required attributes' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer).to be_a(Customer)
  end

  # 2. [EASY] expect that a Customer instance has an id attribute (Basic Expectations, Attribute Access)
  it 'has an id attribute' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer.id).to be_a(Integer)
  end

  # 3. [EASY] expect that a Customer instance has a first_name attribute (Basic Expectations, Attribute Access)
  it 'has a first_name attribute' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer.first_name).to eq('John')
  end

  # 4. [EASY] expect that a Customer instance has a last_name attribute (Basic Expectations, Attribute Access)
  it 'has a last_name attribute' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer.last_name).to eq('Doe')
  end

  # 5. [EASY] expect that a Customer instance has an email attribute (Basic Expectations, Attribute Access)
  it 'has an email attribute' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer.email).to eq('john@example.com')
  end

  # 6. [EASY] expect that a Customer instance has an optional phone attribute (Basic Expectations, Attribute Access, Nil Matchers)
  it 'has an optional phone attribute' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer.phone).to be_nil
  end

  # 7. [EASY] expect that a Customer instance has preferred_brands as empty array by default (Basic Expectations, Array Matchers, Default Values)
  it 'has preferred_brands as empty array by default' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer.preferred_brands).to be_a(Array)
    expect(customer.preferred_brands).to be_empty
  end

  # 8. [EASY] expect that a Customer instance has vip_status as false by default (Basic Expectations, Boolean Matchers, Default Values)
  it 'has vip_status as false by default' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer.vip_status).to be_falsey
  end

  # 9. [EASY] expect that creating a Customer adds it to Customer.all (Basic Expectations, Array Matchers, Class Methods)
  it 'adds new customers to Customer.all when created' do
    initial_count = Customer.all.count
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(Customer.all.count).to eq(initial_count + 1)
    expect(Customer.all).to include(customer)
  end

  # 10. [EASY] expect that Customer.all returns array of all customers (Basic Expectations, Array Matchers, Class Methods)
  it 'Customer.all returns an array of all customers' do
    expect(Customer.all).to be_a(Array)
    customer1 = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer2 = Customer.new(first_name: 'Jane', last_name: 'Smith', email: 'jane@example.com')
    expect(Customer.all).to include(customer1, customer2)
  end

  # 11. [EASY] expect that each new Customer gets a unique id (Basic Expectations, Equality Matchers, Uniqueness)
  it 'assigns unique ids to each new customer' do
    customer1 = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer2 = Customer.new(first_name: 'Jane', last_name: 'Smith', email: 'jane@example.com')
    expect(customer1.id).not_to eq(customer2.id)
  end

  # 12. [EASY] expect that Customer.find returns customer with given id (Basic Expectations, Class Methods, Equality Matchers)
  it 'Customer.find returns customer with matching id' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    found_customer = Customer.find(customer.id)
    expect(found_customer).to eq(customer)
  end

  # 13. [EASY] expect that Customer.find returns nil when no customer found (Basic Expectations, Class Methods, Nil Matchers)
  it 'Customer.find returns nil when no customer found' do
    result = Customer.find(99_999)
    expect(result).to be_nil
  end

  # 14. [EASY] expect that Customer.find_by_email returns customer with matching email (case insensitive) (Basic Expectations, Class Methods, String Matchers, Case Insensitivity)
  it 'Customer.find_by_email returns customer with matching email (case insensitive)' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    found_customer = Customer.find_by_email('JOHN@EXAMPLE.COM')
    expect(found_customer).to eq(customer)
  end

  # 15. [EASY] expect that Customer.find_by_email returns nil when no match found (Basic Expectations, Class Methods, Nil Matchers)
  it 'Customer.find_by_email returns nil when no match found' do
    result = Customer.find_by_email('nonexistent@example.com')
    expect(result).to be_nil
  end

  # 16. [EASY] expect that Customer.vip_customers returns only customers with vip_status true (Basic Expectations, Array Matchers, Class Methods, Filtering)
  it 'Customer.vip_customers returns only customers with vip_status true' do
    customer1 = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer2 = Customer.new(first_name: 'Jane', last_name: 'Smith', email: 'jane@example.com')
    customer2.make_vip!
    vip_customers = Customer.vip_customers
    expect(vip_customers).to include(customer2)
    expect(vip_customers).not_to include(customer1)
  end

  # 17. [EASY] expect that Customer.clear_all removes all customers (Basic Expectations, Array Matchers, Class Methods)
  it 'Customer.clear_all removes all customers' do
    Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    Customer.new(first_name: 'Jane', last_name: 'Smith', email: 'jane@example.com')
    expect(Customer.all.count).to be > 0
    Customer.clear_all
    expect(Customer.all).to be_empty
  end

  # 18. [EASY] expect that Customer.clear_all resets id counter (Basic Expectations, Class Methods, Equality Matchers)
  it 'Customer.clear_all resets id counter' do
    Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    Customer.clear_all
    customer = Customer.new(first_name: 'Jane', last_name: 'Smith', email: 'jane@example.com')
    expect(customer.id).to eq(1)
  end

  # 19. [EASY] expect that full_name returns "first_name last_name" (Basic Expectations, String Matchers, String Interpolation)
  it "full_name returns 'first_name last_name'" do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer.full_name).to eq('John Doe')
  end

  # 20. [EASY] expect that orders returns array of orders for this customer (Basic Expectations, Array Matchers, Instance Methods)
  it 'orders returns array of orders for this customer' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    order = Order.new(customer_id: customer.id)
    expect(customer.orders).to include(order)
  end

  # 21. [EASY] expect that orders returns empty array when no orders exist (Basic Expectations, Array Matchers, Empty Matchers)
  it 'orders returns empty array when no orders exist' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer.orders).to be_empty
  end

  # 22. [EASY] expect that total_spent calculates sum of all order totals (Basic Expectations, Numeric Matchers, Instance Methods)
  it 'total_spent calculates sum of all order totals' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    order1 = Order.new(customer_id: customer.id)
    order2 = Order.new(customer_id: customer.id)
    # Assuming orders have a total method that returns a numeric value
    allow(order1).to receive(:total).and_return(100.0)
    allow(order2).to receive(:total).and_return(150.0)
    expect(customer.total_spent).to eq(250.0)
  end

  # 23. [EASY] expect that total_spent returns 0 when no orders exist (Basic Expectations, Numeric Matchers, Default Values)
  it 'total_spent returns 0 when no orders exist' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer.total_spent).to eq(0)
  end

  # 24. [EASY] expect that total_orders returns count of customer's orders (Basic Expectations, Numeric Matchers, Instance Methods)
  it "total_orders returns count of customer's orders" do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    Order.new(customer_id: customer.id)
    Order.new(customer_id: customer.id)
    expect(customer.total_orders).to eq(2)
  end

  # 25. [EASY] expect that total_orders returns 0 when no orders exist (Basic Expectations, Numeric Matchers, Default Values)
  it 'total_orders returns 0 when no orders exist' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer.total_orders).to eq(0)
  end

  # 26. [EASY] expect that reviews returns array of reviews by this customer (Basic Expectations, Array Matchers, Instance Methods)
  it 'reviews returns array of reviews by this customer' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10)
    review = Review.new(customer_id: customer.id, shoe_id: shoe.id, rating: 5)
    expect(customer.reviews).to include(review)
  end

  # 27. [EASY] expect that add_preferred_brand adds brand to preferred_brands array (Basic Expectations, Array Matchers, Change Matchers)
  it 'add_preferred_brand adds brand to preferred_brands array' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect { customer.add_preferred_brand('Nike') }.to change { customer.preferred_brands.count }.by(1)
    expect(customer.preferred_brands).to include('Nike')
  end

  # 28. [EASY] expect that add_preferred_brand doesn't add duplicate brands (Basic Expectations, Array Matchers, Uniqueness)
  it "add_preferred_brand doesn't add duplicate brands" do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.add_preferred_brand('Nike')
    expect { customer.add_preferred_brand('Nike') }.not_to(change { customer.preferred_brands.count })
    expect(customer.preferred_brands.count('Nike')).to eq(1)
  end

  # 29. [EASY] expect that remove_preferred_brand removes brand from preferred_brands (Basic Expectations, Array Matchers, Change Matchers)
  it 'remove_preferred_brand removes brand from preferred_brands' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.add_preferred_brand('Nike')
    expect { customer.remove_preferred_brand('Nike') }.to change { customer.preferred_brands.count }.by(-1)
    expect(customer.preferred_brands).not_to include('Nike')
  end

  # 30. [EASY] expect that prefers_brand? returns true if brand is in preferred_brands (Basic Expectations, Predicate Matchers, Boolean Matchers)
  it 'prefers_brand? returns true if brand is in preferred_brands' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.add_preferred_brand('Nike')
    expect(customer.prefers_brand?('Nike')).to be_truthy
  end

  # INTERMEDIATE CUSTOMER SPECS (25 specs) - MEDIUM DIFFICULTY

  # 31. [MEDIUM] expect that prefers_brand? returns false if brand is not in preferred_brands (Predicate Matchers, Boolean Matchers, Collection Logic)
  it 'prefers_brand? returns false if brand is not in preferred_brands' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer.prefers_brand?('Nike')).to be_falsey
  end

  # 32. [MEDIUM] expect that make_vip! sets vip_status to true (Change Matchers, Boolean Matchers, Action Methods)
  it 'make_vip! sets vip_status to true' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect { customer.make_vip! }.to change { customer.vip_status }.from(false).to(true)
  end

  # 33. [MEDIUM] expect that remove_vip! sets vip_status to false (Change Matchers, Boolean Matchers, Action Methods)
  it 'remove_vip! sets vip_status to false' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.make_vip!
    expect { customer.remove_vip! }.to change { customer.vip_status }.from(true).to(false)
  end

  # 34. [MEDIUM] expect that frequent_shopper? returns true when customer has 5 or more orders (Predicate Matchers, Boolean Matchers, Comparison Matchers)
  it 'frequent_shopper? returns true when customer has 5 or more orders' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    5.times { Order.new(customer_id: customer.id) }
    expect(customer.frequent_shopper?).to be_truthy
  end

  # 35. [MEDIUM] expect that frequent_shopper? returns false when customer has fewer than 5 orders (Predicate Matchers, Boolean Matchers, Comparison Matchers)
  it 'frequent_shopper? returns false when customer has fewer than 5 orders' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    3.times { Order.new(customer_id: customer.id) }
    expect(customer.frequent_shopper?).to be_falsey
  end

  # 36. [MEDIUM] expect that big_spender? returns true when total_spent is 500 or more (Predicate Matchers, Boolean Matchers, Comparison Matchers)
  it 'big_spender? returns true when total_spent is 500 or more' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    order = Order.new(customer_id: customer.id)
    allow(order).to receive(:total).and_return(500.0)
    expect(customer.big_spender?).to be_truthy
  end

  # 37. [MEDIUM] expect that big_spender? returns false when total_spent is less than 500 (Predicate Matchers, Boolean Matchers, Comparison Matchers)
  it 'big_spender? returns false when total_spent is less than 500' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    order = Order.new(customer_id: customer.id)
    allow(order).to receive(:total).and_return(400.0)
    expect(customer.big_spender?).to be_falsey
  end

  # 38. [MEDIUM] expect that valid? returns true for customer with valid attributes (Predicate Matchers, Boolean Matchers, Validation)
  it 'valid? returns true for customer with valid attributes' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer.valid?).to be_truthy
  end

  # 39. [MEDIUM] expect that valid? returns false when first_name is nil (Predicate Matchers, Boolean Matchers, Nil Matchers)
  it 'valid? returns false when first_name is nil' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.first_name = nil
    expect(customer.valid?).to be_falsey
  end

  # 40. [MEDIUM] expect that valid? returns false when first_name is empty string (Predicate Matchers, Boolean Matchers, String Validation)
  it 'valid? returns false when first_name is empty string' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.first_name = ''
    expect(customer.valid?).to be_falsey
  end

  # 41. [MEDIUM] expect that valid? returns false when last_name is nil (Predicate Matchers, Boolean Matchers, Nil Matchers)
  it 'valid? returns false when last_name is nil' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.last_name = nil
    expect(customer.valid?).to be_falsey
  end

  # 42. [MEDIUM] expect that valid? returns false when last_name is empty string (Predicate Matchers, Boolean Matchers, String Validation)
  it 'valid? returns false when last_name is empty string' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.last_name = ''
    expect(customer.valid?).to be_falsey
  end

  # 43. [MEDIUM] expect that valid? returns false when email is nil (Predicate Matchers, Boolean Matchers, Nil Matchers)
  it 'valid? returns false when email is nil' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.email = nil
    expect(customer.valid?).to be_falsey
  end

  # 44. [MEDIUM] expect that valid? returns false when email format is invalid (Predicate Matchers, Boolean Matchers, String Validation)
  it 'valid? returns false when email format is invalid' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.email = 'invalid-email'
    expect(customer.valid?).to be_falsey
  end

  # 45. [MEDIUM] expect that recent_orders returns orders from last 30 days by default (Collection Matchers, Date/Time Logic, Filtering)
  it 'recent_orders returns orders from last 30 days by default' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    recent_order = Order.new(customer_id: customer.id)
    old_order = Order.new(customer_id: customer.id)

    allow(recent_order).to receive(:order_date).and_return(Date.today - 10)
    allow(old_order).to receive(:order_date).and_return(Date.today - 40)

    recent_orders = customer.recent_orders
    expect(recent_orders).to include(recent_order)
    expect(recent_orders).not_to include(old_order)
  end

  # 46. [MEDIUM] expect that recent_orders accepts custom number of days (Collection Matchers, Date/Time Logic, Parameter Handling)
  it 'recent_orders accepts custom number of days' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    order = Order.new(customer_id: customer.id)

    allow(order).to receive(:order_date).and_return(Date.today - 5)

    recent_orders_7_days = customer.recent_orders(7)
    recent_orders_3_days = customer.recent_orders(3)

    expect(recent_orders_7_days).to include(order)
    expect(recent_orders_3_days).not_to include(order)
  end

  # 47. [MEDIUM] expect that recent_orders returns empty array when no recent orders (Collection Matchers, Empty Matchers, Edge Cases)
  it 'recent_orders returns empty array when no recent orders' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(customer.recent_orders).to be_empty
  end

  # 48. [MEDIUM] expect that two customers with same id are considered equal (Equality Matchers, Object Comparison, Complex Logic)
  it 'two customers with same id are considered equal' do
    customer1 = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer2 = Customer.new(first_name: 'Jane', last_name: 'Smith', email: 'jane@example.com')
    customer2.instance_variable_set(:@id, customer1.id)
    expect(customer1).to eq(customer2)
  end

  # 49. [MEDIUM] expect that email validation requires @ symbol (String Matchers, Validation, Regular Expressions)
  it 'email validation requires @ symbol' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.email = 'johnexample.com'
    expect(customer.valid?).to be_falsey
  end

  # 50. [MEDIUM] expect that email validation requires domain extension (String Matchers, Validation, Regular Expressions)
  it 'email validation requires domain extension' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.email = 'john@example'
    expect(customer.valid?).to be_falsey
  end

  # 51. [MEDIUM] expect that Customer.vip_customers returns empty array when no VIPs exist (Collection Matchers, Empty Matchers, Class Methods)
  it 'Customer.vip_customers returns empty array when no VIPs exist' do
    Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    expect(Customer.vip_customers).to be_empty
  end

  # 52. [MEDIUM] expect that add_preferred_brand adds to preferred_brands list (Array Matchers, State Modification, Instance Methods)
  it 'add_preferred_brand adds to preferred_brands list' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.add_preferred_brand('Nike')
    customer.add_preferred_brand('Adidas')
    customer.add_preferred_brand('Puma')
    expect(customer.preferred_brands).to include('Nike', 'Adidas', 'Puma')
    expect(customer.preferred_brands.count).to eq(3)
  end

  # 53. [MEDIUM] expect that add_preferred_brand adds to preferred_brands list (Array Matchers, State Modification, Instance Methods)
  it 'add_preferred_brand adds to preferred_brands list' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.add_preferred_brand('Nike')
    customer.add_preferred_brand('Adidas')
    customer.add_preferred_brand('Puma')
    expect(customer.preferred_brands).to include('Nike', 'Adidas', 'Puma')
    expect(customer.preferred_brands.count).to eq(3)
  end

  # 54. [MEDIUM] expect that preferred_brands can store multiple brands (Collection Matchers, Array Manipulation, State Management)
  it 'preferred_brands can store multiple brands' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.add_preferred_brand('Nike')
    customer.add_preferred_brand('Adidas')
    expect(customer.preferred_brands).to include('Nike', 'Adidas')
    expect(customer.preferred_brands.count).to eq(2)
  end

  # 55. [MEDIUM] expect that preferred_brands maintains order of addition (Collection Matchers, Array Order, State Management)
  it 'preferred_brands maintains order of addition' do
    customer = Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com')
    customer.add_preferred_brand('Nike')
    customer.add_preferred_brand('Adidas')
    customer.add_preferred_brand('Puma')
    expect(customer.preferred_brands).to eq(%w[Nike Adidas Puma])
  end
end
