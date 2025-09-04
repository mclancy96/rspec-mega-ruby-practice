require 'spec_helper'

RSpec.describe '[LAB CHECKER] Customer Spec Requirements' do
  let(:student_spec_file) { File.join(File.dirname(__FILE__), '..', 'student', 'customer_spec.rb') }
  let(:spec_content) { File.read(student_spec_file) }

  it 'has the required number of customer specs' do
    it_blocks = spec_content.scan(/^\s*it\s+['"][^'"]*['"]/).length
    expect(it_blocks).to eq(55), "Expected 55 implemented customer specs (it blocks), found #{it_blocks}"
  end

  it 'includes basic customer attribute specs' do
    first_name_tests = spec_content.scan(/it\s+['"][^'"]*first_name[^'"]*['"].*?expect/m).length
    last_name_tests = spec_content.scan(/it\s+['"][^'"]*last_name[^'"]*['"].*?expect/m).length
    email_tests = spec_content.scan(/it\s+['"][^'"]*email[^'"]*['"].*?expect/m).length
    phone_tests = spec_content.scan(/it\s+['"][^'"]*phone[^'"]*['"].*?expect/m).length

    expect(first_name_tests).to be >= 1, 'Missing implemented tests for first_name attribute'
    expect(last_name_tests).to be >= 1, 'Missing implemented tests for last_name attribute'
    expect(email_tests).to be >= 1, 'Missing implemented tests for email attribute'
    expect(phone_tests).to be >= 1, 'Missing implemented tests for phone attribute'
  end

  it 'includes customer validation specs' do
    validation_tests = spec_content.scan(/it\s+['"][^'"]*valid\?[^'"]*['"].*?expect/m).length
    email_validation_tests = spec_content.scan(/it\s+['"][^'"]*email.*validation[^'"]*['"].*?expect/m).length

    expect(validation_tests).to be >= 1, 'Missing implemented tests for valid? method'
    expect(email_validation_tests).to be >= 1, 'Missing implemented tests for email validation'
  end

  it 'includes customer class method specs' do
    all_tests = spec_content.scan(/it\s+['"][^'"]*Customer\.all[^'"]*['"].*?expect/m).length
    find_tests = spec_content.scan(/it\s+['"][^'"]*Customer\.find[^'"]*['"].*?expect/m).length
    find_by_email_tests = spec_content.scan(/it\s+['"][^'"]*find_by_email[^'"]*['"].*?expect/m).length
    vip_customers_tests = spec_content.scan(/it\s+['"][^'"]*vip_customers[^'"]*['"].*?expect/m).length

    expect(all_tests).to be >= 1, 'Missing implemented tests for Customer.all'
    expect(find_tests).to be >= 1, 'Missing implemented tests for Customer.find'
    expect(find_by_email_tests).to be >= 1, 'Missing implemented tests for Customer.find_by_email'
    expect(vip_customers_tests).to be >= 1, 'Missing implemented tests for Customer.vip_customers'
  end

  it 'includes customer instance method specs' do
    full_name_tests = spec_content.scan(/it\s+['"][^'"]*full_name[^'"]*['"].*?expect/m).length
    total_spent_tests = spec_content.scan(/it\s+['"][^'"]*total_spent[^'"]*['"].*?expect/m).length
    total_orders_tests = spec_content.scan(/it\s+['"][^'"]*total_orders[^'"]*['"].*?expect/m).length
    frequent_shopper_tests = spec_content.scan(/it\s+['"][^'"]*frequent_shopper\?[^'"]*['"].*?expect/m).length
    big_spender_tests = spec_content.scan(/it\s+['"][^'"]*big_spender\?[^'"]*['"].*?expect/m).length

    expect(full_name_tests).to be >= 1, 'Missing implemented tests for full_name method'
    expect(total_spent_tests).to be >= 1, 'Missing implemented tests for total_spent method'
    expect(total_orders_tests).to be >= 1, 'Missing implemented tests for total_orders method'
    expect(frequent_shopper_tests).to be >= 1, 'Missing implemented tests for frequent_shopper? method'
    expect(big_spender_tests).to be >= 1, 'Missing implemented tests for big_spender? method'
  end

  it 'includes customer relationship specs' do
    orders_tests = spec_content.scan(/it\s+['"][^'"]*orders[^'"]*['"].*?expect/m).length
    reviews_tests = spec_content.scan(/it\s+['"][^'"]*reviews[^'"]*['"].*?expect/m).length

    expect(orders_tests).to be >= 1, 'Missing implemented tests for orders relationship'
    expect(reviews_tests).to be >= 1, 'Missing implemented tests for reviews relationship'
  end

  it 'includes preferred brands functionality' do
    add_brand_tests = spec_content.scan(/it\s+['"][^'"]*add_preferred_brand[^'"]*['"].*?expect/m).length
    remove_brand_tests = spec_content.scan(/it\s+['"][^'"]*remove_preferred_brand[^'"]*['"].*?expect/m).length
    prefers_brand_tests = spec_content.scan(/it\s+['"][^'"]*prefers_brand\?[^'"]*['"].*?expect/m).length

    expect(add_brand_tests).to be >= 1, 'Missing implemented tests for add_preferred_brand method'
    expect(remove_brand_tests).to be >= 1, 'Missing implemented tests for remove_preferred_brand method'
    expect(prefers_brand_tests).to be >= 1, 'Missing implemented tests for prefers_brand? method'
  end

  it 'includes VIP functionality' do
    make_vip_tests = spec_content.scan(/it\s+['"][^'"]*make_vip![^'"]*['"].*?expect/m).length
    remove_vip_tests = spec_content.scan(/it\s+['"][^'"]*remove_vip![^'"]*['"].*?expect/m).length

    expect(make_vip_tests).to be >= 1, 'Missing implemented tests for make_vip! method'
    expect(remove_vip_tests).to be >= 1, 'Missing implemented tests for remove_vip! method'
  end

  it 'follows proper RSpec structure' do
    expect(spec_content).to include('RSpec.describe Customer')
    expect_count = spec_content.scan('expect(').length
    expect(expect_count).to be >= 55, "Expected at least 55 expect statements, found #{expect_count}"
  end
end
