require 'spec_helper'

RSpec.describe '[LAB CHECKER] Inventory Spec Requirements' do
  let(:student_spec_file) { File.join(File.dirname(__FILE__), '..', 'student', 'inventory_spec.rb') }
  let(:spec_content) { File.read(student_spec_file) }

  it 'has the required number of inventory specs' do
    spec_count = spec_content.scan(/^\s*#\s*\d+\./).length
    expect(spec_count).to eq(30), "Expected 30 inventory specs, found #{spec_count}"
  end

  it 'includes basic inventory attribute specs' do
    expect(spec_content).to include('shoe_id')
    expect(spec_content).to include('quantity')
    expect(spec_content).to include('reorder_level')
    expect(spec_content).to include('location')
  end

  it 'includes inventory validation specs' do
    expect(spec_content).to include('valid?')
  end

  it 'includes inventory class method specs' do
    expect(spec_content).to include('Inventory.all')
    expect(spec_content).to include('Inventory.find')
    expect(spec_content).to include('Inventory.find_by_shoe')
    expect(spec_content).to include('Inventory.low_stock_items')
    expect(spec_content).to include('Inventory.out_of_stock_items')
  end

  it 'includes inventory relationship specs' do
    expect(spec_content).to include('shoe')
  end

  it 'includes stock status specs' do
    expect(spec_content).to include('in_stock?')
    expect(spec_content).to include('out_of_stock?')
    expect(spec_content).to include('low_stock?')
    expect(spec_content).to include('sufficient_stock?')
  end

  it 'includes stock management specs' do
    add_stock_tests = spec_content.scan(/it\s+['"][^'"]*add_stock[^'"]*['"].*?expect/m).length
    remove_stock_tests = spec_content.scan(/it\s+['"][^'"]*remove_stock[^'"]*['"].*?expect/m).length
    restock_to_level_tests = spec_content.scan(/it\s+['"][^'"]*restock_to_level[^'"]*['"].*?expect/m).length
    reserve_stock_tests = spec_content.scan(/it\s+['"][^'"]*reserve_stock[^'"]*['"].*?expect/m).length

    expect(add_stock_tests).to be >= 1, 'Missing implemented tests for add_stock method'
    expect(remove_stock_tests).to be >= 1, 'Missing implemented tests for remove_stock method'
    expect(restock_to_level_tests).to be >= 1, 'Missing implemented tests for restock_to_level method'
    expect(reserve_stock_tests).to be >= 1, 'Missing implemented tests for reserve_stock method'
  end

  it 'includes reorder management specs' do
    reorder_level_tests = spec_content.scan(/it\s+['"][^'"]*reorder_level[^'"]*['"].*?expect/m).length
    quantity_needed_tests = spec_content.scan(/it\s+['"][^'"]*quantity_needed_for_reorder[^'"]*['"].*?expect/m).length
    can_fulfill_tests = spec_content.scan(/it\s+['"][^'"]*can_fulfill_order\?[^'"]*['"].*?expect/m).length

    expect(reorder_level_tests).to be >= 1, 'Missing implemented tests for reorder_level functionality'
    expect(quantity_needed_tests).to be >= 1, 'Missing implemented tests for quantity_needed_for_reorder method'
    expect(can_fulfill_tests).to be >= 1, 'Missing implemented tests for can_fulfill_order? method'
  end

  it 'follows proper RSpec structure' do
    expect(spec_content).to include('RSpec.describe Inventory')
    expect(spec_content).to include('expect')
  end
end
