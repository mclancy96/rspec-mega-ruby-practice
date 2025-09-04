class Discount
  attr_accessor :id, :code, :percentage, :active, :expiry_date, :minimum_purchase, :usage_limit, :usage_count

  @@all = []
  @@next_id = 1

  def initialize(code:, percentage:, expiry_date: nil, minimum_purchase: 0.0, usage_limit: nil, active: true)
    @id = @@next_id
    @@next_id += 1
    @code = code.upcase
    @percentage = percentage.to_f
    @active = active
    @expiry_date = expiry_date
    @minimum_purchase = minimum_purchase.to_f
    @usage_limit = usage_limit
    @usage_count = 0

    @@all << self
  end

  def self.all
    @@all
  end

  def self.find(id)
    @@all.find { |discount| discount.id == id }
  end

  def self.find_by_code(code)
    @@all.find { |discount| discount.code == code.upcase }
  end

  def self.active_discounts
    @@all.select { |discount| discount.active? }
  end

  def self.clear_all
    @@all.clear
    @@next_id = 1
  end

  def active?
    return false unless @active
    return false if expired?
    return false if usage_limit_reached?

    true
  end

  def expired?
    return false if @expiry_date.nil?

    Date.today > @expiry_date
  end

  def usage_limit_reached?
    return false if @usage_limit.nil?

    @usage_count >= @usage_limit
  end

  def applicable_to_order?(order_total)
    return false unless active?

    order_total >= @minimum_purchase
  end

  def apply_to_order(order_total)
    return 0.0 unless applicable_to_order?(order_total)

    discount_amount = order_total * (@percentage / 100.0)
    use_discount!
    discount_amount
  end

  def use_discount!
    @usage_count += 1
  end

  def deactivate!
    @active = false
  end

  def activate!
    @active = true
  end

  def extend_expiry(new_date)
    return false if new_date <= Date.today

    @expiry_date = new_date
    true
  end

  def update_percentage(new_percentage)
    return false if new_percentage <= 0 || new_percentage > 100

    @percentage = new_percentage
    true
  end

  def days_until_expiry
    return nil if @expiry_date.nil?

    (@expiry_date - Date.today).to_i
  end

  def usage_remaining
    return nil if @usage_limit.nil?

    [@usage_limit - @usage_count, 0].max
  end

  def valid?
    return false if @code.nil? || @code.strip.empty?
    return false if @percentage <= 0 || @percentage > 100
    return false if @minimum_purchase < 0
    return false if @usage_limit && @usage_limit <= 0

    true
  end

  def high_value?
    @percentage >= 20
  end

  def exclusive?
    !@usage_limit.nil? && @usage_limit <= 10
  end

  def ==(other)
    return false unless other.is_a?(Discount)

    @id == other.id
  end

  def to_s
    "#{@code}: #{@percentage}% off"
  end
end
