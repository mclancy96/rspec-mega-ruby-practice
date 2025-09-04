require 'spec_helper'

RSpec.describe Category do
  # BASIC CATEGORY SPECS (20 specs) - EASY DIFFICULTY

  # 1. [EASY] expect that a Category can be created with required attributes (Basic Expectations, Object Creation)
  it 'can be created with required attributes' do
    category = Category.new(name: 'Athletic')
    expect(category).to be_a(Category)
  end

  # 2. [EASY] expect that a Category instance has an id attribute (Basic Expectations, Attribute Access)
  it 'has an id attribute' do
    category = Category.new(name: 'Athletic')
    expect(category.id).to be_a(Integer)
  end

  # 3. [EASY] expect that a Category instance has a name attribute (Basic Expectations, Attribute Access)
  it 'has a name attribute' do
    category = Category.new(name: 'Athletic')
    expect(category.name).to eq('Athletic')
  end

  # 4. [EASY] expect that a Category instance has a description attribute that defaults to empty string (Basic Expectations, Default Values, String Matchers)
  it 'has a description attribute that defaults to empty string' do
    category = Category.new(name: 'Athletic')
    expect(category.description).to eq('')
    expect(category.description).to be_a(String)
  end

  # 5. [EASY] expect that a Category instance has an active attribute that defaults to true (Basic Expectations, Default Values, Boolean Matchers)
  it 'has an active attribute that defaults to true' do
    category = Category.new(name: 'Athletic')
    expect(category.active).to be_truthy
  end

  # 6. [EASY] expect that creating a Category adds it to Category.all (Basic Expectations, Array Matchers, Class Methods)
  it 'adds new categories to Category.all when created' do
    initial_count = Category.all.count
    category = Category.new(name: 'Athletic')
    expect(Category.all.count).to eq(initial_count + 1)
    expect(Category.all).to include(category)
  end

  # 7. [EASY] expect that Category.all returns array of all categories (Basic Expectations, Array Matchers, Class Methods)
  it 'Category.all returns an array of all categories' do
    expect(Category.all).to be_a(Array)
    category1 = Category.new(name: 'Athletic')
    category2 = Category.new(name: 'Casual')
    expect(Category.all).to include(category1, category2)
  end

  # 8. [EASY] expect that each new Category gets a unique id (Basic Expectations, Equality Matchers, Uniqueness)
  it 'assigns unique ids to each new category' do
    category1 = Category.new(name: 'Athletic')
    category2 = Category.new(name: 'Casual')
    expect(category1.id).not_to eq(category2.id)
  end

  # 9. [EASY] expect that Category.find returns category with given id (Basic Expectations, Class Methods, Equality Matchers)
  it 'Category.find returns category with matching id' do
    category = Category.new(name: 'Athletic')
    found_category = Category.find(category.id)
    expect(found_category).to eq(category)
  end

  # 10. [EASY] expect that Category.find returns nil when no category found (Basic Expectations, Class Methods, Nil Matchers)
  it 'Category.find returns nil when no category found' do
    result = Category.find(99_999)
    expect(result).to be_nil
  end

  # 11. [EASY] expect that Category.find_by_name returns category with matching name (case insensitive) (Basic Expectations, Class Methods, String Matchers, Case Insensitivity)
  it 'Category.find_by_name returns category with matching name (case insensitive)' do
    category = Category.new(name: 'Athletic')
    found_category = Category.find_by_name('ATHLETIC')
    expect(found_category).to eq(category)
  end

  # 12. [EASY] expect that Category.active_categories returns only active categories (Basic Expectations, Array Matchers, Class Methods, Filtering)
  it 'Category.active_categories returns only active categories' do
    active_category = Category.new(name: 'Athletic')
    inactive_category = Category.new(name: 'Casual')
    inactive_category.deactivate!
    active_categories = Category.active_categories
    expect(active_categories).to include(active_category)
    expect(active_categories).not_to include(inactive_category)
  end

  # 13. [EASY] expect that Category.clear_all removes all categories (Basic Expectations, Array Matchers, Class Methods)
  it 'Category.clear_all removes all categories' do
    Category.new(name: 'Athletic')
    Category.new(name: 'Casual')
    expect(Category.all.count).to be > 0
    Category.clear_all
    expect(Category.all).to be_empty
  end

  # 14. [EASY] expect that Category.clear_all resets id counter (Basic Expectations, Class Methods, Equality Matchers)
  it 'Category.clear_all resets id counter' do
    Category.new(name: 'Athletic')
    Category.clear_all
    category = Category.new(name: 'Casual')
    expect(category.id).to eq(1)
  end

  # 15. [EASY] expect that shoes returns array of shoes in this category (Basic Expectations, Array Matchers, Instance Methods, Object Relationships)
  it 'shoes returns array of shoes in this category' do
    category = Category.new(name: 'Athletic')
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id)
    expect(category.shoes).to include(shoe)
  end

  # 16. [EASY] expect that shoes returns empty array when no shoes in category (Basic Expectations, Array Matchers, Empty Matchers)
  it 'shoes returns empty array when no shoes in category' do
    category = Category.new(name: 'Athletic')
    expect(category.shoes).to be_empty
  end

  # 17. [EASY] expect that shoe_count returns number of shoes in category (Basic Expectations, Numeric Matchers, Instance Methods)
  it 'shoe_count returns number of shoes in category' do
    category = Category.new(name: 'Athletic')
    Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id)
    Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9, category_id: category.id)
    expect(category.shoe_count).to eq(2)
  end

  # 18. [EASY] expect that average_shoe_price calculates correctly (Basic Expectations, Numeric Matchers, Instance Methods)
  it 'average_shoe_price calculates correctly' do
    category = Category.new(name: 'Athletic')
    Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 100, category_id: category.id)
    Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9, price: 80, category_id: category.id)
    expect(category.average_shoe_price).to eq(90.0)
  end

  # 19. [EASY] expect that average_shoe_price returns 0.0 when no shoes in category (Basic Expectations, Numeric Matchers, Edge Cases)
  it 'average_shoe_price returns 0.0 when no shoes in category' do
    category = Category.new(name: 'Athletic')
    expect(category.average_shoe_price).to eq(0.0)
  end

  # 20. [EASY] expect that average_shoe_price rounds to 2 decimal places (Basic Expectations, Numeric Matchers, Precision)
  it 'average_shoe_price rounds to 2 decimal places' do
    category = Category.new(name: 'Athletic')
    Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 100, category_id: category.id)
    Shoe.new(brand: 'Adidas', model: 'Stan Smith', size: 9, price: 80, category_id: category.id)
    Shoe.new(brand: 'Puma', model: 'Suede', size: 8, price: 85, category_id: category.id)
    expect(category.average_shoe_price).to eq(88.33)
  end

  # INTERMEDIATE CATEGORY SPECS (15 specs) - MEDIUM DIFFICULTY

  # 21. [MEDIUM] expect that deactivate! sets active to false (Change Matchers, State Changes, Instance Methods)
  it 'deactivate! sets active to false' do
    category = Category.new(name: 'Athletic')
    expect { category.deactivate! }.to change { category.active }.from(true).to(false)
  end

  # 22. [MEDIUM] expect that activate! sets active to true (Change Matchers, State Changes, Instance Methods)
  it 'activate! sets active to true' do
    category = Category.new(name: 'Athletic')
    category.deactivate!
    expect { category.activate! }.to change { category.active }.from(false).to(true)
  end

  # 23. [MEDIUM] expect that valid? returns true for category with valid name (Predicate Matchers, Boolean Matchers, Validation)
  it 'valid? returns true for category with valid name' do
    category = Category.new(name: 'Athletic')
    expect(category.valid?).to be_truthy
  end

  # 24. [MEDIUM] expect that valid? returns false when name is nil (Predicate Matchers, Boolean Matchers, Validation)
  it 'valid? returns false when name is nil' do
    category = Category.new(name: 'Athletic')
    category.name = nil
    expect(category.valid?).to be_falsey
  end

  # 25. [MEDIUM] expect that valid? returns false when name is empty string (Predicate Matchers, Boolean Matchers, Validation)
  it 'valid? returns false when name is empty string' do
    category = Category.new(name: 'Athletic')
    category.name = ''
    expect(category.valid?).to be_falsey
  end

  # 26. [MEDIUM] expect that popular? returns true when shoe_count >= 5 (Predicate Matchers, Boolean Matchers, Complex Logic)
  it 'popular? returns true when shoe_count >= 5' do
    category = Category.new(name: 'Athletic')
    5.times { |i| Shoe.new(brand: "Brand#{i}", model: "Model#{i}", size: 10, category_id: category.id) }
    expect(category.popular?).to be_truthy
  end

  # 27. [MEDIUM] expect that popular? returns false when shoe_count < 5 (Predicate Matchers, Boolean Matchers, Complex Logic)
  it 'popular? returns false when shoe_count < 5' do
    category = Category.new(name: 'Athletic')
    3.times { |i| Shoe.new(brand: "Brand#{i}", model: "Model#{i}", size: 10, category_id: category.id) }
    expect(category.popular?).to be_falsey
  end

  # 28. [MEDIUM] expect that premium? returns true when average_shoe_price > 150 (Predicate Matchers, Boolean Matchers, Complex Logic)
  it 'premium? returns true when average_shoe_price > 150' do
    category = Category.new(name: 'Athletic')
    Shoe.new(brand: 'Luxury', model: 'Expensive', size: 10, price: 200, category_id: category.id)
    expect(category.premium?).to be_truthy
  end

  # 29. [MEDIUM] expect that premium? returns false when average_shoe_price <= 150 (Predicate Matchers, Boolean Matchers, Complex Logic)
  it 'premium? returns false when average_shoe_price <= 150' do
    category = Category.new(name: 'Athletic')
    Shoe.new(brand: 'Budget', model: 'Affordable', size: 10, price: 100, category_id: category.id)
    expect(category.premium?).to be_falsey
  end

  # 30. [MEDIUM] expect that two categories with same id are considered equal (Basic Expectations, Equality Matchers, Object Comparison)
  it 'two categories with same id are considered equal' do
    category1 = Category.new(name: 'Athletic')
    category2 = Category.new(name: 'Casual')
    category2.instance_variable_set(:@id, category1.id)
    expect(category1).to eq(category2)
  end

  # 31. [MEDIUM] expect that to_s returns the category name (Basic Expectations, String Matchers, Instance Methods)
  it 'to_s returns the category name' do
    category = Category.new(name: 'Athletic')
    expect(category.to_s).to eq('Athletic')
  end

  # 32. [MEDIUM] expect that Category.find_by_name is case insensitive (Basic Expectations, String Matchers, Case Insensitivity)
  it 'Category.find_by_name is case insensitive' do
    category = Category.new(name: 'Athletic')
    found_lower = Category.find_by_name('athletic')
    found_upper = Category.find_by_name('ATHLETIC')
    expect(found_lower).to eq(category)
    expect(found_upper).to eq(category)
  end

  # 33. [MEDIUM] expect that Category.active_categories excludes inactive categories (Basic Expectations, Array Matchers, Filtering)
  it 'Category.active_categories excludes inactive categories' do
    active_category = Category.new(name: 'Athletic')
    inactive_category = Category.new(name: 'Casual', active: false)
    active_categories = Category.active_categories
    expect(active_categories).to include(active_category)
    expect(active_categories).not_to include(inactive_category)
  end

  # 34. [MEDIUM] expect that shoe_count updates when shoes are added to category (Change Matchers, State Changes, Integration Testing)
  it 'shoe_count updates when shoes are added to category' do
    category = Category.new(name: 'Athletic')
    expect { Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, category_id: category.id) }.to change {
      category.shoe_count
    }.by(1)
  end

  # 35. [MEDIUM] expect that average_shoe_price updates when shoe prices change (Change Matchers, State Changes, Integration Testing)
  it 'average_shoe_price updates when shoe prices change' do
    category = Category.new(name: 'Athletic')
    shoe = Shoe.new(brand: 'Nike', model: 'Air Max', size: 10, price: 100, category_id: category.id)
    initial_price = category.average_shoe_price
    shoe.price = 200
    expect(category.average_shoe_price).not_to eq(initial_price)
    expect(category.average_shoe_price).to eq(200.0)
  end
end
