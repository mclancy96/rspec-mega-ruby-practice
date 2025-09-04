class Customer
  attr_accessor :id, :first_name, :last_name, :email, :phone, :preferred_brands, :vip_status

  @@all = []
  @@next_id = 1

  def initialize(first_name:, last_name:, email:, phone: nil)
    @id = @@next_id
    @@next_id += 1
    @first_name = first_name
    @last_name = last_name
    @email = email
    @phone = phone
    @preferred_brands = []
    @vip_status = false

    @@all << self
  end

  def self.all
    @@all
  end

  def self.find(id)
    @@all.find { |customer| customer.id == id }
  end

  def self.find_by_email(email)
    @@all.find { |customer| customer.email.downcase == email.downcase }
  end

  def self.vip_customers
    @@all.select { |customer| customer.vip_status }
  end

  def self.clear_all
    @@all.clear
    @@next_id = 1
  end

  def full_name
    "#{@first_name} #{@last_name}"
  end

  def orders
    Order.all.select { |order| order.customer_id == @id }
  end

  def total_spent
    orders.sum { |order| order.total }
  end

  def total_orders
    orders.length
  end

  def reviews
    Review.all.select { |review| review.customer_id == @id }
  end

  def add_preferred_brand(brand)
    @preferred_brands << brand unless @preferred_brands.include?(brand)
  end

  def remove_preferred_brand(brand)
    @preferred_brands.delete(brand)
  end

  def prefers_brand?(brand)
    @preferred_brands.include?(brand)
  end

  def make_vip!
    @vip_status = true
  end

  def remove_vip!
    @vip_status = false
  end

  def frequent_shopper?
    total_orders >= 5
  end

  def big_spender?
    total_spent >= 500
  end

  def valid?
    return false if @first_name.nil? || @first_name.strip.empty?
    return false if @last_name.nil? || @last_name.strip.empty?
    return false if @email.nil? || !valid_email?

    true
  end

  def recent_orders(days = 30)
    cutoff_date = Date.today - days
    orders.select { |order| order.order_date >= cutoff_date }
  end

  def ==(other)
    return false unless other.is_a?(Customer)

    @id == other.id
  end

  private

  def valid_email?
    @email.match?(/\A[\w+\-.]+@[a-z\d-]+(\.[a-z\d-]+)*\.[a-z]+\z/i)
  end
end
