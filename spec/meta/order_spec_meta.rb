require 'spec_helper'

RSpec.describe '[LAB CHECKER] Order Spec Requirements' do
  let(:student_spec_file) { File.join(File.dirname(__FILE__), '..', 'student', 'order_spec.rb') }
  let(:spec_content) { File.read(student_spec_file) }

  it 'has the required number of order specs' do
    it_blocks = spec_content.scan(/^\s*it\s+['"][^'"]*['"]/).length
    expect(it_blocks).to eq(70), "Expected 70 implemented order specs (it blocks), found #{it_blocks}"
  end

  it 'includes basic order attribute specs' do
    customer_id_tests = spec_content.scan(/it\s+['"][^'"]*customer_id[^'"]*['"].*?expect/m).length
    shoe_ids_tests = spec_content.scan(/it\s+['"][^'"]*shoe_ids[^'"]*['"].*?expect/m).length
    status_tests = spec_content.scan(/it\s+['"][^'"]*status[^'"]*['"].*?expect/m).length
    order_date_tests = spec_content.scan(/it\s+['"][^'"]*order_date[^'"]*['"].*?expect/m).length

    expect(customer_id_tests).to be >= 1, 'Missing implemented tests for customer_id attribute'
    expect(shoe_ids_tests).to be >= 1, 'Missing implemented tests for shoe_ids attribute'
    expect(status_tests).to be >= 1, 'Missing implemented tests for status attribute'
    expect(order_date_tests).to be >= 1, 'Missing implemented tests for order_date attribute'
  end

  it 'includes order calculation specs' do
    subtotal_tests = spec_content.scan(/it\s+['"][^'"]*subtotal[^'"]*['"].*?expect/m).length
    total_tests = spec_content.scan(/it\s+['"][^'"]*total[^'"]*['"].*?expect/m).length
    discount_amount_tests = spec_content.scan(/it\s+['"][^'"]*discount_amount[^'"]*['"].*?expect/m).length

    expect(subtotal_tests).to be >= 1, 'Missing implemented tests for subtotal calculation'
    expect(total_tests).to be >= 1, 'Missing implemented tests for total calculation'
    expect(discount_amount_tests).to be >= 1, 'Missing implemented tests for discount_amount calculation'
  end

  it 'includes order status management specs' do
    update_status_tests = spec_content.scan(/it\s+['"][^'"]*update_status[^'"]*['"].*?expect/m).length
    cancel_tests = spec_content.scan(/it\s+['"][^'"]*cancel![^'"]*['"].*?expect/m).length
    ship_tests = spec_content.scan(/it\s+['"][^'"]*ship![^'"]*['"].*?expect/m).length
    deliver_tests = spec_content.scan(/it\s+['"][^'"]*deliver![^'"]*['"].*?expect/m).length

    expect(update_status_tests).to be >= 1, 'Missing implemented tests for update_status method'
    expect(cancel_tests).to be >= 1, 'Missing implemented tests for cancel! method'
    expect(ship_tests).to be >= 1, 'Missing implemented tests for ship! method'
    expect(deliver_tests).to be >= 1, 'Missing implemented tests for deliver! method'
  end

  it 'includes order validation specs' do
    validation_tests = spec_content.scan(/it\s+['"][^'"]*valid\?[^'"]*['"].*?expect/m).length
    expect(validation_tests).to be >= 1, 'Missing implemented tests for valid? method'
  end

  it 'includes order class method specs' do
    all_tests = spec_content.scan(/it\s+['"][^'"]*Order\.all[^'"]*['"].*?expect/m).length
    find_tests = spec_content.scan(/it\s+['"][^'"]*Order\.find[^'"]*['"].*?expect/m).length
    find_by_customer_tests = spec_content.scan(/it\s+['"][^'"]*find_by_customer[^'"]*['"].*?expect/m).length
    find_by_status_tests = spec_content.scan(/it\s+['"][^'"]*find_by_status[^'"]*['"].*?expect/m).length

    expect(all_tests).to be >= 1, 'Missing implemented tests for Order.all'
    expect(find_tests).to be >= 1, 'Missing implemented tests for Order.find'
    expect(find_by_customer_tests).to be >= 1, 'Missing implemented tests for Order.find_by_customer'
    expect(find_by_status_tests).to be >= 1, 'Missing implemented tests for Order.find_by_status'
  end

  it 'includes order relationship specs' do
    customer_tests = spec_content.scan(/it\s+['"][^'"]*customer[^'"]*['"].*?expect/m).length
    shoes_tests = spec_content.scan(/it\s+['"][^'"]*shoes[^'"]*['"].*?expect/m).length

    expect(customer_tests).to be >= 1, 'Missing implemented tests for customer relationship'
    expect(shoes_tests).to be >= 1, 'Missing implemented tests for shoes relationship'
  end

  it 'includes shoe management specs' do
    add_shoe_tests = spec_content.scan(/it\s+['"][^'"]*add_shoe[^'"]*['"].*?expect/m).length
    remove_shoe_tests = spec_content.scan(/it\s+['"][^'"]*remove_shoe[^'"]*['"].*?expect/m).length
    shoe_count_tests = spec_content.scan(/it\s+['"][^'"]*shoe_count[^'"]*['"].*?expect/m).length

    expect(add_shoe_tests).to be >= 1, 'Missing implemented tests for add_shoe method'
    expect(remove_shoe_tests).to be >= 1, 'Missing implemented tests for remove_shoe method'
    expect(shoe_count_tests).to be >= 1, 'Missing implemented tests for shoe_count method'
  end

  it 'includes order status inquiry specs' do
    pending_tests = spec_content.scan(/it\s+['"][^'"]*pending\?[^'"]*['"].*?expect/m).length
    completed_tests = spec_content.scan(/it\s+['"][^'"]*completed\?[^'"]*['"].*?expect/m).length
    cancelled_tests = spec_content.scan(/it\s+['"][^'"]*cancelled\?[^'"]*['"].*?expect/m).length

    expect(pending_tests).to be >= 1, 'Missing implemented tests for pending? method'
    expect(completed_tests).to be >= 1, 'Missing implemented tests for completed? method'
    expect(cancelled_tests).to be >= 1, 'Missing implemented tests for cancelled? method'
  end

  it 'includes order analysis specs' do
    large_order_tests = spec_content.scan(/it\s+['"][^'"]*large_order\?[^'"]*['"].*?expect/m).length
    expensive_order_tests = spec_content.scan(/it\s+['"][^'"]*expensive_order\?[^'"]*['"].*?expect/m).length
    days_since_tests = spec_content.scan(/it\s+['"][^'"]*days_since_order[^'"]*['"].*?expect/m).length

    expect(large_order_tests).to be >= 1, 'Missing implemented tests for large_order? method'
    expect(expensive_order_tests).to be >= 1, 'Missing implemented tests for expensive_order? method'
    expect(days_since_tests).to be >= 1, 'Missing implemented tests for days_since_order method'
  end

  it 'follows proper RSpec structure' do
    expect(spec_content).to include('RSpec.describe Order')
    expect_count = spec_content.scan('expect(').length
    expect(expect_count).to be >= 70, "Expected at least 70 expect statements, found #{expect_count}"
  end
end
