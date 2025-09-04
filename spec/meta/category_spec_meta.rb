require 'spec_helper'

RSpec.describe '[LAB CHECKER] Category Spec Requirements' do
  let(:student_spec_file) { File.join(File.dirname(__FILE__), '..', 'student', 'category_spec.rb') }
  let(:spec_content) { File.read(student_spec_file) }

  it 'has the required number of category specs' do
    it_blocks = spec_content.scan(/^\s*it\s+['"][^'"]*['"]/).length
    expect(it_blocks).to eq(35), "Expected 35 implemented category specs (it blocks), found #{it_blocks}"
  end

  it 'includes basic category attribute specs' do
    # Check for actual implemented tests, not just comments
    name_tests = spec_content.scan(/it\s+['"][^'"]*name[^'"]*['"].*?expect/m).length
    description_tests = spec_content.scan(/it\s+['"][^'"]*description[^'"]*['"].*?expect/m).length
    active_tests = spec_content.scan(/it\s+['"][^'"]*active[^'"]*['"].*?expect/m).length

    expect(name_tests).to be >= 1, 'Missing implemented tests for name attribute'
    expect(description_tests).to be >= 1, 'Missing implemented tests for description attribute'
    expect(active_tests).to be >= 1, 'Missing implemented tests for active attribute'
  end

  it 'includes category validation specs' do
    validation_tests = spec_content.scan(/it\s+['"][^'"]*valid\?[^'"]*['"].*?expect/m).length
    expect(validation_tests).to be >= 1, 'Missing implemented tests for valid? method'
  end

  it 'includes category class method specs' do
    all_tests = spec_content.scan(/it\s+['"][^'"]*Category\.all[^'"]*['"].*?expect/m).length
    find_tests = spec_content.scan(/it\s+['"][^'"]*Category\.find[^'"]*['"].*?expect/m).length
    find_by_name_tests = spec_content.scan(/it\s+['"][^'"]*find_by_name[^'"]*['"].*?expect/m).length
    active_categories_tests = spec_content.scan(/it\s+['"][^'"]*active_categories[^'"]*['"].*?expect/m).length

    expect(all_tests).to be >= 1, 'Missing implemented tests for Category.all'
    expect(find_tests).to be >= 1, 'Missing implemented tests for Category.find'
    expect(find_by_name_tests).to be >= 1, 'Missing implemented tests for Category.find_by_name'
    expect(active_categories_tests).to be >= 1, 'Missing implemented tests for Category.active_categories'
  end

  it 'includes category-shoe relationship specs' do
    shoes_tests = spec_content.scan(/it\s+['"][^'"]*shoes[^'"]*['"].*?expect/m).length
    shoe_count_tests = spec_content.scan(/it\s+['"][^'"]*shoe_count[^'"]*['"].*?expect/m).length
    avg_price_tests = spec_content.scan(/it\s+['"][^'"]*average_shoe_price[^'"]*['"].*?expect/m).length

    expect(shoes_tests).to be >= 1, 'Missing implemented tests for shoes relationship'
    expect(shoe_count_tests).to be >= 1, 'Missing implemented tests for shoe_count method'
    expect(avg_price_tests).to be >= 1, 'Missing implemented tests for average_shoe_price method'
  end

  it 'includes category status specs' do
    popular_tests = spec_content.scan(/it\s+['"][^'"]*popular\?[^'"]*['"].*?expect/m).length
    premium_tests = spec_content.scan(/it\s+['"][^'"]*premium\?[^'"]*['"].*?expect/m).length
    activate_tests = spec_content.scan(/it\s+['"][^'"]*activate![^'"]*['"].*?expect/m).length
    deactivate_tests = spec_content.scan(/it\s+['"][^'"]*deactivate![^'"]*['"].*?expect/m).length

    expect(popular_tests).to be >= 1, 'Missing implemented tests for popular? method'
    expect(premium_tests).to be >= 1, 'Missing implemented tests for premium? method'
    expect(activate_tests).to be >= 1, 'Missing implemented tests for activate! method'
    expect(deactivate_tests).to be >= 1, 'Missing implemented tests for deactivate! method'
  end

  it 'follows proper RSpec structure' do
    expect(spec_content).to include('RSpec.describe Category')
    expect_count = spec_content.scan('expect(').length
    expect(expect_count).to be >= 35, "Expected at least 35 expect statements, found #{expect_count}"
  end
end
