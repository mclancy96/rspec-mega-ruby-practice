require 'spec_helper'

RSpec.describe '[LAB CHECKER] Integration Spec Requirements' do
  let(:e2e_spec_file) { File.join(File.dirname(__FILE__), '..', 'student', 'e2e_integration_spec.rb') }
  let(:shoe_category_file) { File.join(File.dirname(__FILE__), '..', 'student', 'shoe_category_integration_spec.rb') }
  let(:customer_order_file) { File.join(File.dirname(__FILE__), '..', 'student', 'customer_order_integration_spec.rb') }
  let(:order_processor_file) { File.join(File.dirname(__FILE__), '..', 'student', 'order_processor_spec.rb') }
  let(:recommendation_engine_file) do
    File.join(File.dirname(__FILE__), '..', 'student', 'recommendation_engine_spec.rb')
  end

  it 'has the required E2E integration specs' do
    e2e_content = File.read(e2e_spec_file)
    it_blocks = e2e_content.scan(/^\s*it\s+['"][^'"]*['"]/).length
    expect(it_blocks).to eq(50), "Expected 50 implemented E2E specs (it blocks), found #{it_blocks}"
  end

  it 'has the required Shoe-Category integration specs' do
    shoe_category_content = File.read(shoe_category_file)
    it_blocks = shoe_category_content.scan(/^\s*it\s+['"][^'"]*['"]/).length
    expect(it_blocks).to eq(30), "Expected 30 implemented Shoe-Category specs (it blocks), found #{it_blocks}"
  end

  it 'has the required Customer-Order integration specs' do
    customer_order_content = File.read(customer_order_file)
    it_blocks = customer_order_content.scan(/^\s*it\s+['"][^'"]*['"]/).length
    expect(it_blocks).to eq(35), "Expected 35 implemented Customer-Order specs (it blocks), found #{it_blocks}"
  end

  it 'has the required OrderProcessor specs' do
    processor_content = File.read(order_processor_file)
    it_blocks = processor_content.scan(/^\s*it\s+['"][^'"]*['"]/).length
    expect(it_blocks).to eq(40), "Expected 40 implemented OrderProcessor specs (it blocks), found #{it_blocks}"
  end

  it 'has the required RecommendationEngine specs' do
    recommendation_content = File.read(recommendation_engine_file)
    it_blocks = recommendation_content.scan(/^\s*it\s+['"][^'"]*['"]/).length
    expect(it_blocks).to eq(35), "Expected 35 implemented RecommendationEngine specs (it blocks), found #{it_blocks}"
  end

  it 'includes proper service object testing' do
    processor_content = File.read(order_processor_file)
    process_tests = processor_content.scan(/it\s+['"][^'"]*process![^'"]*['"].*?expect/m).length
    cancel_tests = processor_content.scan(/it\s+['"][^'"]*cancel![^'"]*['"].*?expect/m).length
    errors_tests = processor_content.scan(/it\s+['"][^'"]*errors[^'"]*['"].*?expect/m).length

    expect(process_tests).to be >= 1, 'Missing implemented tests for process! method'
    expect(cancel_tests).to be >= 1, 'Missing implemented tests for cancel! method'
    expect(errors_tests).to be >= 1, 'Missing implemented tests for errors functionality'
  end

  it 'includes complex integration scenarios' do
    e2e_content = File.read(e2e_spec_file)
    shopping_tests = e2e_content.scan(/it\s+['"][^'"]*[Ss]hopping.*[Ee]xperience[^'"]*['"].*?expect/m).length
    inventory_tests = e2e_content.scan(/it\s+['"][^'"]*inventory[^'"]*['"].*?expect/m).length
    recommendations_tests = e2e_content.scan(/it\s+['"][^'"]*recommendations[^'"]*['"].*?expect/m).length

    expect(shopping_tests).to be >= 1, 'Missing implemented tests for Shopping Experience scenarios'
    expect(inventory_tests).to be >= 1, 'Missing implemented tests for inventory integration'
    expect(recommendations_tests).to be >= 1, 'Missing implemented tests for recommendations integration'
  end

  it 'tests relationships between models' do
    shoe_category_content = File.read(shoe_category_file)
    category_shoes_tests = shoe_category_content.scan(/it\s+['"][^'"]*category\.shoes[^'"]*['"].*?expect/m).length
    shoe_category_tests = shoe_category_content.scan(/it\s+['"][^'"]*shoe\.category[^'"]*['"].*?expect/m).length

    expect(category_shoes_tests).to be >= 1, 'Missing implemented tests for category.shoes relationship'
    expect(shoe_category_tests).to be >= 1, 'Missing implemented tests for shoe.category relationship'
  end

  it 'includes end-to-end workflows' do
    e2e_content = File.read(e2e_spec_file)
    browse_tests = e2e_content.scan(/it\s+['"][^'"]*browse[^'"]*['"].*?expect/m).length
    order_tests = e2e_content.scan(/it\s+['"][^'"]*order[^'"]*['"].*?expect/m).length
    review_tests = e2e_content.scan(/it\s+['"][^'"]*review[^'"]*['"].*?expect/m).length

    expect(browse_tests).to be >= 1, 'Missing implemented tests for browse workflow'
    expect(order_tests).to be >= 1, 'Missing implemented tests for order workflow'
    expect(review_tests).to be >= 1, 'Missing implemented tests for review workflow'
  end

  it 'follows proper RSpec structure for all integration specs' do
    [e2e_spec_file, shoe_category_file, customer_order_file, order_processor_file,
     recommendation_engine_file].each do |file|
      content = File.read(file)
      expect(content).to include('RSpec.describe')
      expect_count = content.scan('expect(').length
      expect(expect_count).to be >= 10,
                              "Expected at least 10 expect statements in #{File.basename(file)}, found #{expect_count}"
    end
  end
end
