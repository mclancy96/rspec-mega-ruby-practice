require 'spec_helper'

RSpec.describe '[LAB CHECKER] Discount Spec Requirements' do
  let(:student_spec_file) { File.join(File.dirname(__FILE__), '..', 'student', 'discount_spec.rb') }
  let(:spec_content) { File.read(student_spec_file) }

  it 'has the required number of discount specs' do
    it_blocks = spec_content.scan(/^\s*it\s+['"][^'"]*['"]/).length
    expect(it_blocks).to eq(30), "Expected 30 implemented discount specs (it blocks), found #{it_blocks}"
  end

  it 'includes basic discount attribute specs' do
    code_tests = spec_content.scan(/it\s+['"][^'"]*code[^'"]*['"].*?expect/m).length
    percentage_tests = spec_content.scan(/it\s+['"][^'"]*percentage[^'"]*['"].*?expect/m).length
    active_tests = spec_content.scan(/it\s+['"][^'"]*active[^'"]*['"].*?expect/m).length

    expect(code_tests).to be >= 1, 'Missing implemented tests for code attribute'
    expect(percentage_tests).to be >= 1, 'Missing implemented tests for percentage attribute'
    expect(active_tests).to be >= 1, 'Missing implemented tests for active attribute'
  end

  it 'includes discount validation specs' do
    validation_tests = spec_content.scan(/it\s+['"][^'"]*valid\?[^'"]*['"].*?expect/m).length
    expect(validation_tests).to be >= 1, 'Missing implemented tests for valid? method'
  end

  it 'includes discount class method specs' do
    all_tests = spec_content.scan(/it\s+['"][^'"]*Discount\.all[^'"]*['"].*?expect/m).length
    find_tests = spec_content.scan(/it\s+['"][^'"]*Discount\.find[^'"]*['"].*?expect/m).length
    find_by_code_tests = spec_content.scan(/it\s+['"][^'"]*find_by_code[^'"]*['"].*?expect/m).length
    active_discounts_tests = spec_content.scan(/it\s+['"][^'"]*active_discounts[^'"]*['"].*?expect/m).length

    expect(all_tests).to be >= 1, 'Missing implemented tests for Discount.all'
    expect(find_tests).to be >= 1, 'Missing implemented tests for Discount.find'
    expect(find_by_code_tests).to be >= 1, 'Missing implemented tests for Discount.find_by_code'
    expect(active_discounts_tests).to be >= 1, 'Missing implemented tests for Discount.active_discounts'
  end

  it 'includes discount status specs' do
    active_predicate_tests = spec_content.scan(/it\s+['"][^'"]*active\?[^'"]*['"].*?expect/m).length
    expired_tests = spec_content.scan(/it\s+['"][^'"]*expired\?[^'"]*['"].*?expect/m).length
    usage_limit_tests = spec_content.scan(/it\s+['"][^'"]*usage_limit_reached\?[^'"]*['"].*?expect/m).length

    expect(active_predicate_tests).to be >= 1, 'Missing implemented tests for active? method'
    expect(expired_tests).to be >= 1, 'Missing implemented tests for expired? method'
    expect(usage_limit_tests).to be >= 1, 'Missing implemented tests for usage_limit_reached? method'
  end

  it 'includes discount application specs' do
    applicable_tests = spec_content.scan(/it\s+['"][^'"]*applicable_to_order\?[^'"]*['"].*?expect/m).length
    apply_tests = spec_content.scan(/it\s+['"][^'"]*apply_to_order[^'"]*['"].*?expect/m).length
    use_discount_tests = spec_content.scan(/it\s+['"][^'"]*use_discount![^'"]*['"].*?expect/m).length

    expect(applicable_tests).to be >= 1, 'Missing implemented tests for applicable_to_order? method'
    expect(apply_tests).to be >= 1, 'Missing implemented tests for apply_to_order method'
    expect(use_discount_tests).to be >= 1, 'Missing implemented tests for use_discount! method'
  end

  it 'includes discount management specs' do
    activate_tests = spec_content.scan(/it\s+['"][^'"]*activate![^'"]*['"].*?expect/m).length
    deactivate_tests = spec_content.scan(/it\s+['"][^'"]*deactivate![^'"]*['"].*?expect/m).length
    extend_expiry_tests = spec_content.scan(/it\s+['"][^'"]*extend_expiry[^'"]*['"].*?expect/m).length
    update_percentage_tests = spec_content.scan(/it\s+['"][^'"]*update_percentage[^'"]*['"].*?expect/m).length

    expect(activate_tests).to be >= 1, 'Missing implemented tests for activate! method'
    expect(deactivate_tests).to be >= 1, 'Missing implemented tests for deactivate! method'
    expect(extend_expiry_tests).to be >= 1, 'Missing implemented tests for extend_expiry method'
    expect(update_percentage_tests).to be >= 1, 'Missing implemented tests for update_percentage method'
  end

  it 'includes discount analysis specs' do
    high_value_tests = spec_content.scan(/it\s+['"][^'"]*high_value\?[^'"]*['"].*?expect/m).length
    exclusive_tests = spec_content.scan(/it\s+['"][^'"]*exclusive\?[^'"]*['"].*?expect/m).length
    days_until_expiry_tests = spec_content.scan(/it\s+['"][^'"]*days_until_expiry[^'"]*['"].*?expect/m).length
    usage_remaining_tests = spec_content.scan(/it\s+['"][^'"]*usage_remaining[^'"]*['"].*?expect/m).length

    expect(high_value_tests).to be >= 1, 'Missing implemented tests for high_value? method'
    expect(exclusive_tests).to be >= 1, 'Missing implemented tests for exclusive? method'
    expect(days_until_expiry_tests).to be >= 1, 'Missing implemented tests for days_until_expiry method'
    expect(usage_remaining_tests).to be >= 1, 'Missing implemented tests for usage_remaining method'
  end

  it 'follows proper RSpec structure' do
    expect(spec_content).to include('RSpec.describe Discount')
    expect_count = spec_content.scan('expect(').length
    expect(expect_count).to be >= 30, "Expected at least 30 expect statements, found #{expect_count}"
  end
end
