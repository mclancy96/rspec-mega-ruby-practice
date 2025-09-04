require 'spec_helper'

RSpec.describe '[LAB CHECKER] Shoe Spec Requirements' do
  let(:student_spec_file) { File.join(File.dirname(__FILE__), '..', 'student', 'shoe_spec.rb') }
  let(:spec_content) { File.read(student_spec_file) }

  it 'has the required number of shoe specs' do
    it_blocks = spec_content.scan(/^\s*it\s+['"][^'"]*['"]/).length
    expect(it_blocks).to eq(50), "Expected 50 implemented shoe specs (it blocks), found #{it_blocks}"
  end

  it 'includes basic shoe attribute specs' do
    brand_tests = spec_content.scan(/it\s+['"][^'"]*brand[^'"]*['"].*?expect/m).length
    name_tests = spec_content.scan(/it\s+['"][^'"]*name[^'"]*['"].*?expect/m).length
    size_tests = spec_content.scan(/it\s+['"][^'"]*size[^'"]*['"].*?expect/m).length
    price_tests = spec_content.scan(/it\s+['"][^'"]*price[^'"]*['"].*?expect/m).length

    expect(brand_tests).to be >= 1, 'Missing implemented tests for brand attribute'
    expect(name_tests).to be >= 1, 'Missing implemented tests for name attribute'
    expect(size_tests).to be >= 1, 'Missing implemented tests for size attribute'
    expect(price_tests).to be >= 1, 'Missing implemented tests for price attribute'
  end

  it 'includes shoe validation specs' do
    validation_tests = spec_content.scan(/it\s+['"][^'"]*valid[^'"]*['"].*?expect/m).length
    expect(validation_tests).to be >= 1, 'Missing implemented tests for validation'
  end

  it 'includes shoe class method specs' do
    all_tests = spec_content.scan(/it\s+['"][^'"]*Shoe\.all[^'"]*['"].*?expect/m).length
    find_tests = spec_content.scan(/it\s+['"][^'"]*Shoe\.find[^'"]*['"].*?expect/m).length
    clear_all_tests = spec_content.scan(/it\s+['"][^'"]*clear_all[^'"]*['"].*?expect/m).length

    expect(all_tests).to be >= 1, 'Missing implemented tests for Shoe.all'
    expect(find_tests).to be >= 1, 'Missing implemented tests for Shoe.find'
    expect(clear_all_tests).to be >= 1, 'Missing implemented tests for clear_all'
  end

  it 'includes shoe instance method specs' do
    full_name_tests = spec_content.scan(/it\s+['"][^'"]*full_name[^'"]*['"].*?expect/m).length
    luxury_tests = spec_content.scan(/it\s+['"][^'"]*luxury\?[^'"]*['"].*?expect/m).length
    available_tests = spec_content.scan(/it\s+['"][^'"]*available\?[^'"]*['"].*?expect/m).length
    rating_tests = spec_content.scan(/it\s+['"][^'"]*average_rating[^'"]*['"].*?expect/m).length

    expect(full_name_tests).to be >= 1, 'Missing implemented tests for full_name method'
    expect(luxury_tests).to be >= 1, 'Missing implemented tests for luxury? method'
    expect(available_tests).to be >= 1, 'Missing implemented tests for available? method'
    expect(rating_tests).to be >= 1, 'Missing implemented tests for average_rating method'
  end

  it 'includes shoe relationship specs' do
    category_tests = spec_content.scan(/it\s+['"][^'"]*category[^'"]*['"].*?expect/m).length
    reviews_tests = spec_content.scan(/it\s+['"][^'"]*reviews[^'"]*['"].*?expect/m).length

    expect(category_tests).to be >= 1, 'Missing implemented tests for category relationship'
    expect(reviews_tests).to be >= 1, 'Missing implemented tests for reviews relationship'
  end

  it 'tests edge cases and error conditions' do
    expect(spec_content).to include('nil')
    expect(spec_content).to include('empty')
    expect(spec_content).to include('negative')
  end

  it 'follows proper RSpec structure' do
    expect(spec_content).to include('RSpec.describe Shoe')
    expect(spec_content).to include('expect')
  end
end
