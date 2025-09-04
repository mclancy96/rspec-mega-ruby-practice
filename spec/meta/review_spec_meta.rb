require 'spec_helper'

RSpec.describe '[LAB CHECKER] Review Spec Requirements' do
  let(:student_spec_file) { File.join(File.dirname(__FILE__), '..', 'student', 'review_spec.rb') }
  let(:spec_content) { File.read(student_spec_file) }

  it 'has the required number of review specs' do
    it_blocks = spec_content.scan(/^\s*it\s+['"][^'"]*['"]/).length
    expect(it_blocks).to eq(40), "Expected 40 implemented review specs (it blocks), found #{it_blocks}"
  end

  it 'includes basic review attribute specs' do
    customer_id_tests = spec_content.scan(/it\s+['"][^'"]*customer_id[^'"]*['"].*?expect/m).length
    shoe_id_tests = spec_content.scan(/it\s+['"][^'"]*shoe_id[^'"]*['"].*?expect/m).length
    rating_tests = spec_content.scan(/it\s+['"][^'"]*rating[^'"]*['"].*?expect/m).length
    comment_tests = spec_content.scan(/it\s+['"][^'"]*comment[^'"]*['"].*?expect/m).length

    expect(customer_id_tests).to be >= 1, 'Missing implemented tests for customer_id attribute'
    expect(shoe_id_tests).to be >= 1, 'Missing implemented tests for shoe_id attribute'
    expect(rating_tests).to be >= 1, 'Missing implemented tests for rating attribute'
    expect(comment_tests).to be >= 1, 'Missing implemented tests for comment attribute'
  end

  it 'includes review validation specs' do
    validation_tests = spec_content.scan(/it\s+['"][^'"]*valid\?[^'"]*['"].*?expect/m).length
    expect(validation_tests).to be >= 1, 'Missing implemented tests for valid? method'
  end

  it 'includes review class method specs' do
    all_tests = spec_content.scan(/it\s+['"][^'"]*Review\.all[^'"]*['"].*?expect/m).length
    find_tests = spec_content.scan(/it\s+['"][^'"]*Review\.find[^'"]*['"].*?expect/m).length
    find_by_customer_tests = spec_content.scan(/it\s+['"][^'"]*find_by_customer[^'"]*['"].*?expect/m).length
    find_by_shoe_tests = spec_content.scan(/it\s+['"][^'"]*find_by_shoe[^'"]*['"].*?expect/m).length
    verified_purchases_tests = spec_content.scan(/it\s+['"][^'"]*verified_purchases[^'"]*['"].*?expect/m).length

    expect(all_tests).to be >= 1, 'Missing implemented tests for Review.all'
    expect(find_tests).to be >= 1, 'Missing implemented tests for Review.find'
    expect(find_by_customer_tests).to be >= 1, 'Missing implemented tests for Review.find_by_customer'
    expect(find_by_shoe_tests).to be >= 1, 'Missing implemented tests for Review.find_by_shoe'
    expect(verified_purchases_tests).to be >= 1, 'Missing implemented tests for Review.verified_purchases'
  end

  it 'includes review relationship specs' do
    customer_tests = spec_content.scan(/it\s+['"][^'"]*customer[^'"]*['"].*?expect/m).length
    shoe_tests = spec_content.scan(/it\s+['"][^'"]*shoe[^'"]*['"].*?expect/m).length

    expect(customer_tests).to be >= 1, 'Missing implemented tests for customer relationship'
    expect(shoe_tests).to be >= 1, 'Missing implemented tests for shoe relationship'
  end

  it 'includes review sentiment specs' do
    positive_tests = spec_content.scan(/it\s+['"][^'"]*positive\?[^'"]*['"].*?expect/m).length
    negative_tests = spec_content.scan(/it\s+['"][^'"]*negative\?[^'"]*['"].*?expect/m).length
    neutral_tests = spec_content.scan(/it\s+['"][^'"]*neutral\?[^'"]*['"].*?expect/m).length

    expect(positive_tests).to be >= 1, 'Missing implemented tests for positive? method'
    expect(negative_tests).to be >= 1, 'Missing implemented tests for negative? method'
    expect(neutral_tests).to be >= 1, 'Missing implemented tests for neutral? method'
  end

  it 'includes review interaction specs' do
    helpful_votes_tests = spec_content.scan(/it\s+['"][^'"]*helpful_votes[^'"]*['"].*?expect/m).length
    add_helpful_tests = spec_content.scan(/it\s+['"][^'"]*add_helpful_vote![^'"]*['"].*?expect/m).length
    remove_helpful_tests = spec_content.scan(/it\s+['"][^'"]*remove_helpful_vote![^'"]*['"].*?expect/m).length
    helpful_predicate_tests = spec_content.scan(/it\s+['"][^'"]*helpful\?[^'"]*['"].*?expect/m).length

    expect(helpful_votes_tests).to be >= 1, 'Missing implemented tests for helpful_votes functionality'
    expect(add_helpful_tests).to be >= 1, 'Missing implemented tests for add_helpful_vote! method'
    expect(remove_helpful_tests).to be >= 1, 'Missing implemented tests for remove_helpful_vote! method'
    expect(helpful_predicate_tests).to be >= 1, 'Missing implemented tests for helpful? method'
  end

  it 'includes review timing specs' do
    recent_tests = spec_content.scan(/it\s+['"][^'"]*recent\?[^'"]*['"].*?expect/m).length
    days_since_tests = spec_content.scan(/it\s+['"][^'"]*days_since_review[^'"]*['"].*?expect/m).length

    expect(recent_tests).to be >= 1, 'Missing implemented tests for recent? method'
    expect(days_since_tests).to be >= 1, 'Missing implemented tests for days_since_review method'
  end

  it 'follows proper RSpec structure' do
    expect(spec_content).to include('RSpec.describe Review')
    expect_count = spec_content.scan('expect(').length
    expect(expect_count).to be >= 40, "Expected at least 40 expect statements, found #{expect_count}"
  end
end
