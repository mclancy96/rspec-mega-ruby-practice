require 'spec_helper'

RSpec.describe '[LAB CHECKER] Overall Spec Requirements' do
  let(:spec_dir) { File.join(File.dirname(__FILE__), '..', 'student') }
  let(:all_spec_files) do
    Dir.glob(File.join(spec_dir, '**', '*_spec.rb'))
  end

  it 'has the correct total number of specs across all files' do
    total_it_blocks = 0
    all_spec_files.each do |file|
      content = File.read(file)
      total_it_blocks += content.scan(/^\s*it\s+['"][^'"]*['"]/).length
    end
    expect(total_it_blocks).to eq(500), "Expected 500 total implemented specs (it blocks), found #{total_it_blocks}"
  end

  it 'includes all required spec files' do
    expected_files = [
      'shoe_spec.rb',
      'customer_spec.rb',
      'order_spec.rb',
      'category_spec.rb',
      'review_spec.rb',
      'inventory_spec.rb',
      'discount_spec.rb',
      'shoe_category_integration_spec.rb',
      'customer_order_integration_spec.rb',
      'order_processor_spec.rb',
      'recommendation_engine_spec.rb',
      'e2e_integration_spec.rb'
    ]

    expected_files.each do |expected_file|
      file_path = File.join(spec_dir, expected_file)
      expect(File.exist?(file_path)).to be(true), "Expected #{expected_file} to exist"
    end
  end

  it 'covers basic RSpec concepts in easier specs' do
    basic_files = ['shoe_spec.rb', 'customer_spec.rb', 'category_spec.rb']
    basic_files.each do |file|
      content = File.read(File.join(spec_dir, file))
      it_blocks = content.scan(/^\s*it\s+['"][^'"]*['"]/).length
      expect_statements = content.scan('expect(').length
      expect(it_blocks).to be > 0, "#{file} should have implemented it blocks"
      expect(expect_statements).to be > 0, "#{file} should have expect statements"
    end
  end

  it 'covers intermediate RSpec concepts' do
    intermediate_files = ['order_spec.rb', 'review_spec.rb', 'inventory_spec.rb']
    intermediate_files.each do |file|
      content = File.read(File.join(spec_dir, file))
      it_blocks = content.scan(/^\s*it\s+['"][^'"]*['"]/).length
      expect_statements = content.scan('expect(').length
      expect(it_blocks).to be > 0, "#{file} should have implemented it blocks"
      expect(expect_statements).to be > 0, "#{file} should have expect statements"
    end
  end

  it 'covers advanced RSpec concepts in integration specs' do
    advanced_files = ['order_processor_spec.rb', 'recommendation_engine_spec.rb', 'e2e_integration_spec.rb']
    advanced_files.each do |file|
      content = File.read(File.join(spec_dir, file))
      it_blocks = content.scan(/^\s*it\s+['"][^'"]*['"]/).length
      expect_statements = content.scan('expect(').length
      expect(it_blocks).to be > 0, "#{file} should have implemented it blocks"
      expect(expect_statements).to be > 0, "#{file} should have expect statements"
    end
  end

  it 'includes proper distribution of spec complexity' do
    # 200 basic specs (single concepts)
    basic_it_blocks = 0
    ['shoe_spec.rb', 'customer_spec.rb', 'category_spec.rb', 'review_spec.rb'].each do |file|
      content = File.read(File.join(spec_dir, file))
      basic_it_blocks += content.scan(/^\s*it\s+['"][^'"]*['"]/).length
    end
    expect(basic_it_blocks).to be >= 150, "Expected at least 150 basic implemented specs, found #{basic_it_blocks}"

    # Integration specs
    integration_it_blocks = 0
    ['shoe_category_integration_spec.rb', 'customer_order_integration_spec.rb',
     'e2e_integration_spec.rb'].each do |file|
      content = File.read(File.join(spec_dir, file))
      integration_it_blocks += content.scan(/^\s*it\s+['"][^'"]*['"]/).length
    end
    expect(integration_it_blocks).to be >= 100,
                                     "Expected at least 100 integration implemented specs, found #{integration_it_blocks}"
  end

  it 'follows consistent commenting format' do
    all_spec_files.each do |file|
      content = File.read(file)
      # Check that specs are commented with numbered format
      numbered_comments = content.scan(/^\s*#\s*\d+\.\s*\[.*\]\s*expect that/)
      expect(numbered_comments.length).to be > 0, "#{File.basename(file)} should have numbered expect comments"
    end
  end

  it 'includes specs that cover the full curriculum' do
    all_content = all_spec_files.map { |file| File.read(file) }.join

    # Unit 1-2: Foundations and Core Practices
    expect(all_content).to include('describe')
    expect(all_content).to include('expect')

    # Unit 5: Matchers
    expect(all_content).to include('eq')
    expect(all_content).to include('be')
    expect(all_content).to include('include')

    # Various testing concepts should be covered across all specs
    expect(all_content).to include('valid')
    expect(all_content).to include('invalid')
    expect(all_content).to include('nil')
    expect(all_content).to include('empty')
  end
end
