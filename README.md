# 👟Shantel's Shoe Warehouse: The Ultimate RSpec Practice Adventure

Welcome to the most stylish coding challenge you'll ever encounter! Shantel's Shoe Warehouse isn't just any ordinary shoe store - it's a Ruby testing bootcamp disguised as a fabulous footwear empire. Get ready to lace up your coding boots and step into the world of RSpec mastery!

## 🎯 Your Mission (Should You Choose to Accept It)

Shantel has built an impressive shoe empire, but there's one tiny problem: her entire codebase is completely untested! 😱 As her newly hired Senior Testing Engineer (yes, that's you!), your job is to write **500 comprehensive RSpec specs** that will ensure her business runs smoother than a pair of silk stockings.

## 🏗️ The Warehouse Architecture

Shantel's empire consists of several interconnected Ruby classes:

- **Shoe**: The stars of the show - from basic sneakers to luxury heels
- **Customer**: The fabulous folks who keep the business running
- **Order**: Where the magic happens - tracking purchases from cart to doorstep
- **Category**: Organizing shoes like a well-curated closet
- **Review**: Customer feedback that's worth its weight in gold
- **Inventory**: Keeping track of every single shoe in stock
- **Discount**: Because everyone loves a good deal
- **OrderProcessor**: The behind-the-scenes hero that makes orders happen
- **RecommendationEngine**: The AI-powered stylist that knows what customers want

## 📋 Your Spec Writing Assignment

You need to implement **exactly 500 specs** distributed across the following files in the `spec/student/` directory:

### Basic Class Specs (315 specs total)

- `shoe_spec.rb` - 50 specs testing the Shoe class
- `customer_spec.rb` - 55 specs testing the Customer class
- `order_spec.rb` - 70 specs testing the Order class
- `category_spec.rb` - 35 specs testing the Category class
- `review_spec.rb` - 40 specs testing the Review class
- `inventory_spec.rb` - 30 specs testing the Inventory class
- `discount_spec.rb` - 30 specs testing the Discount class

### Integration Specs (190 specs total)

- `shoe_category_integration_spec.rb` - 30 specs testing Shoe-Category relationships
- `customer_order_integration_spec.rb` - 35 specs testing Customer-Order interactions
- `order_processor_spec.rb` - 40 specs testing the OrderProcessor service
- `recommendation_engine_spec.rb` - 35 specs testing the RecommendationEngine service
- `e2e_integration_spec.rb` - 50 specs testing end-to-end workflows

### Meta Validation Specs (labelled as [LAB CHECKER])

The `spec/meta/` directory contains validation specs that verify student implementations meet all requirements. **Students should NOT edit these files** - they are automated tests to check that your 500 specs cover all necessary functionality properly.

## 🎪 Spec Difficulty Levels

Your specs will range from "baby's first test" to "RSpec ninja master":

### 👶 **Beginner Specs (200 specs)**

Focus on single concepts:

- Basic attribute testing
- Simple validations
- Class method functionality
- Instance method behavior

### 🚀 **Intermediate Specs (200 specs)**

Combine 2-3 concepts:

- Complex validations with multiple conditions
- Method interactions within a class
- Edge case handling
- Data relationship testing

### 🧙 **Advanced Specs (100 specs)**

Multi-class integration and complex scenarios:

- End-to-end workflows
- Service object testing
- Complex business logic
- Error handling across multiple classes

## 🧪 What Your Specs Should Cover

Each spec should test specific behaviors mentioned in the comments. You'll be covering:

### Core RSpec Skills

- `describe`, `context`, and `it` blocks
- `expect` with various matchers
- `before` and `after` hooks
- `let` and `let!` for DRY setup
- Subject declarations (implicit and explicit)

### Matcher Mastery

- Equality matchers (`eq`, `eql`, `equal`)
- Predicate matchers (`be_truthy`, `be_falsey`, `be_nil`)
- Collection matchers (`include`, `contain_exactly`)
- Change matchers (`change`, `raise_error`)
- Custom matcher usage

### Advanced Techniques

- Shared examples and shared contexts
- Test doubles and mocking
- Spies for interaction verification
- Custom error messages
- Complex expectation chains

## 🚦 Getting Started

1. **Install dependencies**: Run `bundle install`
2. **Run the tests**: Use `bin/rspec` to run all specs
3. **Check your progress**: The meta validation specs in `spec/meta/` will automatically verify your work
4. **Follow the comments**: Each spec file has numbered comments describing what to implement

## 🏆 Success Criteria

Your implementation will be considered complete when:

- All 500 specs are implemented and passing
- Meta validation specs confirm your coverage is complete
- Tests follow RSpec best practices
- Code demonstrates progressive difficulty
- All curriculum topics are covered

## 🎨 Style Guidelines

- Use descriptive spec descriptions
- Follow the "one expectation per spec" guideline when possible
- Use proper RSpec idioms (`subject`, `let`, etc.)
- Keep specs DRY but prioritize readability (DAMP over DRY)
- Write specs that would help other developers understand the codebase

## 🐛 Debugging Tips

- Read RSpec failure messages carefully - they're your best friends
- Use `puts` statements in specs to debug data
- Use `pry` to pause execution and inspect state
- Run single specs with `rspec spec/path/to/file_spec.rb:line_number`
- Check the meta validation specs to see what might be missing

## 🎉 Ready to Begin?

Time to transform Shantel's Shoe Warehouse from an untested mess into a fortress of reliability! Remember: every spec you write is a step toward ensuring that customers get their perfect pair of shoes without any hiccups.

Happy testing, and may your specs be ever green! 💚

---

*P.S. - Shantel says if you complete all 500 specs, you get a 50% discount on any pair of shoes in the warehouse. Unfortunately, since this is a coding exercise, those shoes exist only in Ruby objects. But hey, they're very stylish Ruby objects!*
