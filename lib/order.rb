require 'date'

class Order
  attr_accessor :id, :customer_id, :shoe_ids, :status, :order_date, :shipping_address, :discount_applied

  @@all = []
  @@next_id = 1
  VALID_STATUSES = %w[pending processing shipped delivered cancelled returned].freeze

  def initialize(customer_id:, shoe_ids: [], status: 'pending', order_date: Date.today, shipping_address: nil)
    @id = @@next_id
    @@next_id += 1
    @customer_id = customer_id
    @shoe_ids = shoe_ids
    @status = status
    @order_date = order_date
    @shipping_address = shipping_address
    @discount_applied = 0.0

    @@all << self
  end

  def self.all
    @@all
  end

  def self.find(id)
    @@all.find { |order| order.id == id }
  end

  def self.find_by_customer(customer_id)
    @@all.select { |order| order.customer_id == customer_id }
  end

  def self.find_by_status(status)
    @@all.select { |order| order.status == status }
  end

  def self.clear_all
    @@all.clear
    @@next_id = 1
  end

  def customer
    Customer.find(@customer_id)
  end

  def shoes
    @shoe_ids.map { |shoe_id| Shoe.find(shoe_id) }.compact
  end

  def add_shoe(shoe_id)
    @shoe_ids << shoe_id unless @shoe_ids.include?(shoe_id)
  end

  def remove_shoe(shoe_id)
    @shoe_ids.delete(shoe_id)
  end

  def subtotal
    shoes.sum { |shoe| shoe.price }
  end

  def discount_amount
    subtotal * (@discount_applied / 100.0)
  end

  def total
    subtotal - discount_amount
  end

  def apply_discount(percentage)
    @discount_applied = [percentage, 0].max
  end

  def shoe_count
    @shoe_ids.length
  end

  def update_status(new_status)
    return false unless VALID_STATUSES.include?(new_status)

    @status = new_status
    true
  end

  def cancel!
    return false if %w[delivered cancelled returned].include?(@status)

    @status = 'cancelled'
    true
  end

  def ship!
    return false unless @status == 'processing'

    @status = 'shipped'
    true
  end

  def deliver!
    return false unless @status == 'shipped'

    @status = 'delivered'
    true
  end

  def valid?
    return false if @customer_id.nil?
    return false unless Customer.find(@customer_id)
    return false unless VALID_STATUSES.include?(@status)
    return false if @shoe_ids.empty?

    true
  end

  def pending?
    @status == 'pending'
  end

  def completed?
    @status == 'delivered'
  end

  def cancelled?
    @status == 'cancelled'
  end

  def days_since_order
    (Date.today - @order_date).to_i
  end

  def large_order?
    shoe_count >= 3
  end

  def expensive_order?
    total >= 300
  end

  def ==(other)
    return false unless other.is_a?(Order)

    @id == other.id
  end
end
