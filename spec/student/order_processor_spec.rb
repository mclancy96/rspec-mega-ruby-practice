require 'spec_helper'

RSpec.describe OrderProcessor do
  let(:customer) { Customer.new(first_name: 'John', last_name: 'Doe', email: 'john@example.com') }
  let(:shoe1) { Shoe.new(brand: 'Nike', model: 'Air Force', price: 100.0) }
  let(:shoe2) { Shoe.new(brand: 'Adidas', model: 'Stan Smith', price: 80.0) }
  let(:order) { Order.new(customer_id: customer.id, shoes: [shoe1, shoe2]) }
  let(:processor) { OrderProcessor.new(order) }

  before do
    Shoe.clear_all
    Customer.clear_all
    Order.clear_all
  end

  # COMPLEX SERVICE OBJECT SPECS (40 specs) - MEDIUM/HARD DIFFICULTY

  # 1. [MEDIUM] expect that OrderProcessor can be initialized with an order (Basic Expectations, Object Creation, Dependency Injection)
  it 'OrderProcessor can be initialized with an order' do
    expect(processor.order).to eq(order)
    expect(processor).to be_a(OrderProcessor)
  end

  # 2. [MEDIUM] expect that process! returns true for valid order processing (Basic Expectations, Boolean Matchers, Service Object Pattern)
  it 'process! returns true for valid order processing' do
    allow(processor).to receive(:validate_order).and_return(true)
    allow(processor).to receive(:check_inventory).and_return(true)
    allow(processor).to receive(:process_payment).and_return(true)
    allow(processor).to receive(:update_inventory)
    allow(processor).to receive(:update_order_status)
    allow(processor).to receive(:send_confirmation)

    expect(processor.process!).to be true
  end

  it 'process! returns false when order validation fails' do
    allow(processor).to receive(:validate_order).and_return(false)

    expect(processor.process!).to be false
  end

  it 'process! validates order has shoes' do
    empty_order = Order.new(customer_id: customer.id, shoes: [])
    processor = OrderProcessor.new(empty_order)

    expect(processor.process!).to be false
    expect(processor.errors).to include('Order must have at least one shoe')
  end

  it 'process! validates order has customer' do
    invalid_order = Order.new(customer_id: nil, shoes: [shoe1])
    processor = OrderProcessor.new(invalid_order)

    expect(processor.process!).to be false
    expect(processor.errors).to include('Order must have a valid customer')
  end

  it 'process! checks inventory availability' do
    allow(processor).to receive(:validate_order).and_return(true)
    allow(processor).to receive(:check_inventory).and_return(false)

    expect(processor.process!).to be false
    expect(processor.errors).to include('Insufficient inventory')
  end

  it 'process! handles payment processing' do
    allow(processor).to receive(:validate_order).and_return(true)
    allow(processor).to receive(:check_inventory).and_return(true)
    allow(processor).to receive(:process_payment).and_return(false)

    expect(processor.process!).to be false
    expect(processor.errors).to include('Payment processing failed')
  end

  it 'process! updates inventory after successful processing' do
    allow(processor).to receive(:validate_order).and_return(true)
    allow(processor).to receive(:check_inventory).and_return(true)
    allow(processor).to receive(:process_payment).and_return(true)

    expect(processor).to receive(:update_inventory)
    processor.process!
  end

  it 'process! updates order status after successful processing' do
    allow(processor).to receive(:validate_order).and_return(true)
    allow(processor).to receive(:check_inventory).and_return(true)
    allow(processor).to receive(:process_payment).and_return(true)

    expect do
      processor.process!
    end.to change { order.status }.from('pending').to('processed')
  end

  it 'process! sends confirmation after successful processing' do
    allow(processor).to receive(:validate_order).and_return(true)
    allow(processor).to receive(:check_inventory).and_return(true)
    allow(processor).to receive(:process_payment).and_return(true)

    expect(processor).to receive(:send_confirmation)
    processor.process!
  end

  it 'cancel! returns true for cancellable orders' do
    expect(processor.cancel!).to be true
  end

  it 'cancel! returns false for non-cancellable orders' do
    order.ship!
    order.deliver!

    expect(processor.cancel!).to be false
  end

  it 'cancel! restores inventory for processing orders' do
    order.instance_variable_set(:@status, 'processed')

    expect(processor).to receive(:restore_inventory)
    processor.cancel!
  end

  it 'cancel! updates order status to cancelled' do
    expect do
      processor.cancel!
    end.to change { order.status }.from('pending').to('cancelled')
  end

  it 'cancel! sends cancellation notice' do
    expect(processor).to receive(:send_cancellation_notice)
    processor.cancel!
  end

  it 'errors array is populated when processing fails' do
    allow(processor).to receive(:validate_order).and_return(false)

    processor.process!
    expect(processor.errors).not_to be_empty
    expect(processor.errors).to be_a(Array)
  end

  it 'errors array contains specific error messages' do
    empty_order = Order.new(customer_id: customer.id, shoes: [])
    processor = OrderProcessor.new(empty_order)

    processor.process!
    expect(processor.errors).to include('Order must have at least one shoe')
  end

  it 'calculate_total_with_discounts applies single discount correctly' do
    discount = Discount.new(code: 'SAVE10', percentage: 10)
    order.instance_variable_set(:@discount_code, discount.code)

    total = processor.calculate_total_with_discounts
    expected = order.subtotal * 0.9
    expect(total).to eq(expected)
  end

  it 'calculate_total_with_discounts applies multiple discounts correctly' do
    order.instance_variable_set(:@discount_code, 'MULTI10')
    allow(processor).to receive(:find_discounts).and_return([
                                                              Discount.new(code: 'SAVE10', percentage: 10),
                                                              Discount.new(code: 'EXTRA5', percentage: 5)
                                                            ])

    total = processor.calculate_total_with_discounts
    expected = order.subtotal * 0.9 * 0.95
    expect(total).to be_within(0.01).of(expected)
  end

  it 'calculate_total_with_discounts ignores invalid discount codes' do
    order.instance_variable_set(:@discount_code, 'INVALID')

    total = processor.calculate_total_with_discounts
    expect(total).to eq(order.subtotal)
  end

  it 'calculate_total_with_discounts doesn\'t go below 0' do
    massive_discount = Discount.new(code: 'HUGE150', percentage: 150)
    order.instance_variable_set(:@discount_code, massive_discount.code)

    total = processor.calculate_total_with_discounts
    expect(total).to be >= 0
  end

  it 'estimate_delivery_date returns correct dates based on status' do
    order.ship!

    estimated_date = processor.estimate_delivery_date
    expect(estimated_date).to be_a(Date)
    expect(estimated_date).to be > Date.today
  end

  it 'estimate_delivery_date returns nil for invalid statuses' do
    order.cancel!

    estimated_date = processor.estimate_delivery_date
    expect(estimated_date).to be_nil
  end

  it 'process_bulk_orders handles multiple orders' do
    order2 = Order.new(customer_id: customer.id, shoes: [shoe1])
    orders = [order, order2]

    results = OrderProcessor.process_bulk_orders(orders)
    expect(results).to be_a(Array)
    expect(results.length).to eq(2)
  end

  it 'process_bulk_orders returns results array' do
    orders = [order]

    results = OrderProcessor.process_bulk_orders(orders)
    expect(results).to be_a(Array)
    expect(results.first).to have_key(:order)
    expect(results.first).to have_key(:success)
  end

  it 'process_bulk_orders handles mix of valid and invalid orders' do
    invalid_order = Order.new(customer_id: nil, shoes: [])
    orders = [order, invalid_order]

    results = OrderProcessor.process_bulk_orders(orders)
    expect(results.length).to eq(2)
    expect(results.map { |r| r[:success] }).to include(true, false)
  end

  it 'payment processing fails for orders over $1000' do
    expensive_shoe = Shoe.new(brand: 'Luxury', model: 'Premium', price: 1100.0)
    expensive_order = Order.new(customer_id: customer.id, shoes: [expensive_shoe])
    processor = OrderProcessor.new(expensive_order)

    expect(processor.send(:process_payment)).to be false
  end

  it 'payment processing succeeds for orders under $1000' do
    expect(processor.send(:process_payment)).to be true
  end

  it 'inventory checking fails when shoes out of stock' do
    allow(Inventory).to receive(:sufficient_stock?).and_return(false)

    expect(processor.send(:check_inventory)).to be false
  end

  it 'inventory checking succeeds when shoes in stock' do
    allow(Inventory).to receive(:sufficient_stock?).and_return(true)

    expect(processor.send(:check_inventory)).to be true
  end

  it 'order validation fails for empty shoe list' do
    empty_order = Order.new(customer_id: customer.id, shoes: [])
    processor = OrderProcessor.new(empty_order)

    expect(processor.send(:validate_order)).to be false
  end

  it 'order validation fails for invalid customer' do
    invalid_order = Order.new(customer_id: nil, shoes: [shoe1])
    processor = OrderProcessor.new(invalid_order)

    expect(processor.send(:validate_order)).to be false
  end

  it 'successful processing updates all related objects' do
    allow(processor).to receive(:validate_order).and_return(true)
    allow(processor).to receive(:check_inventory).and_return(true)
    allow(processor).to receive(:process_payment).and_return(true)

    expect(processor).to receive(:update_inventory)
    expect(processor).to receive(:update_order_status)
    expect(processor).to receive(:send_confirmation)

    processor.process!
  end

  it 'failed processing doesn\'t update any objects' do
    allow(processor).to receive(:validate_order).and_return(false)

    expect(processor).not_to receive(:update_inventory)
    expect(processor).not_to receive(:update_order_status)
    expect(processor).not_to receive(:send_confirmation)

    processor.process!
  end

  it 'cancel! only works for appropriate order statuses' do
    order.ship!
    order.deliver!

    expect(processor.cancel!).to be false
    expect(order.status).to eq('delivered')
  end

  it 'inventory restoration works correctly on cancellation' do
    order.instance_variable_set(:@status, 'processed')

    expect(processor).to receive(:restore_inventory).with(order.shoes)
    processor.cancel!
  end

  it 'delivery date estimation accounts for weekends' do
    order.ship!

    # Mock a Friday ship date to test weekend logic
    allow(Date).to receive(:today).and_return(Date.new(2024, 1, 5)) # Friday

    estimated_date = processor.estimate_delivery_date
    expect(estimated_date.wday).not_to eq(0) # Not Sunday
    expect(estimated_date.wday).not_to eq(6) # Not Saturday
  end

  it 'bulk processing handles errors gracefully' do
    invalid_order = Order.new(customer_id: nil, shoes: [])
    orders = [order, invalid_order]

    expect { OrderProcessor.process_bulk_orders(orders) }.not_to raise_error

    results = OrderProcessor.process_bulk_orders(orders)
    expect(results.length).to eq(2)
  end

  it 'discount calculations handle edge cases' do
    # Zero amount order
    free_shoe = Shoe.new(brand: 'Free', model: 'Sample', price: 0.0)
    free_order = Order.new(customer_id: customer.id, shoes: [free_shoe])
    processor = OrderProcessor.new(free_order)

    total = processor.calculate_total_with_discounts
    expect(total).to eq(0.0)
  end

  it 'service object maintains proper state throughout operations' do
    initial_state = processor.instance_variables.map { |var| [var, processor.instance_variable_get(var)] }.to_h

    processor.process!

    # Order should be set and errors should be initialized
    expect(processor.order).to eq(order)
    expect(processor.errors).to be_a(Array)
  end
end
