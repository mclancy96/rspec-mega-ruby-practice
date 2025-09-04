class OrderProcessor
  attr_reader :order, :errors

  def initialize(order)
    @order = order
    @errors = []
  end

  def process!
    return false unless validate_order
    return false unless check_inventory
    return false unless process_payment

    update_inventory!
    update_order_status!
    send_confirmation!
    true
  end

  def cancel!
    return false unless @order.pending? || @order.status == 'processing'

    restore_inventory! if @order.status == 'processing'
    @order.cancel!
    send_cancellation_notice!
    true
  end

  def calculate_total_with_discounts(discount_codes = [])
    subtotal = @order.subtotal
    total_discount = 0.0

    discount_codes.each do |code|
      discount = Discount.find_by_code(code)
      next unless discount&.applicable_to_order?(subtotal)

      total_discount += discount.apply_to_order(subtotal)
    end

    [subtotal - total_discount, 0.0].max
  end

  def estimate_delivery_date
    case @order.status
    when 'pending'
      Date.today + 7
    when 'processing'
      Date.today + 5
    when 'shipped'
      Date.today + 2
    else
      nil
    end
  end

  def self.process_bulk_orders(orders)
    results = []
    orders.each do |order|
      processor = new(order)
      results << { order: order, success: processor.process!, errors: processor.errors }
    end
    results
  end

  private

  def validate_order
    if @order.shoe_ids.empty?
      @errors << 'Order must contain at least one shoe'
      return false
    end

    unless @order.customer
      @errors << 'Order must have a valid customer'
      return false
    end

    true
  end

  def check_inventory
    @order.shoes.each do |shoe|
      inventory = Inventory.find_by_shoe(shoe.id)
      unless inventory&.in_stock?
        @errors << "Shoe #{shoe.full_name} is out of stock"
        return false
      end
    end
    true
  end

  def process_payment
    # Simulate payment processing
    if @order.total <= 0
      @errors << 'Order total must be greater than zero'
      return false
    end

    # Simulate payment failure for orders over $1000
    if @order.total > 1000
      @errors << 'Payment failed for high-value order'
      return false
    end

    true
  end

  def update_inventory!
    @order.shoes.each do |shoe|
      inventory = Inventory.find_by_shoe(shoe.id)
      inventory.remove_stock(1) if inventory
    end
  end

  def restore_inventory!
    @order.shoes.each do |shoe|
      inventory = Inventory.find_by_shoe(shoe.id)
      inventory.add_stock(1) if inventory
    end
  end

  def update_order_status!
    @order.update_status('processing')
  end

  def send_confirmation!
    # Simulate sending confirmation email
    puts "Confirmation sent to #{@order.customer.email}"
  end

  def send_cancellation_notice!
    # Simulate sending cancellation notice
    puts "Cancellation notice sent to #{@order.customer.email}"
  end
end
