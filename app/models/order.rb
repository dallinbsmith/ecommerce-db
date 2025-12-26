class Order < ApplicationRecord
  # Associations
  belongs_to :customer
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items

  # Enums
  enum :status, {
    pending: 0,
    processing: 1,
    shipped: 2,
    delivered: 3,
    cancelled: 4
  }

  # Validations
  validates :order_number, presence: true, uniqueness: true
  validates :total_amount, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :order_date, presence: true

  # Callbacks
  before_validation :generate_order_number, on: :create
  before_validation :set_default_total, on: :create

  # Scopes
  scope :recent, -> { order(order_date: :desc) }
  scope :by_status, ->(status) { where(status: status) }
  scope :by_date_range, ->(start_date, end_date) { where(order_date: start_date..end_date) }
  scope :high_value, ->(threshold = 100) { where('total_amount >= ?', threshold) }

  # Instance methods
  def calculate_total
    self.total_amount = order_items.sum(:subtotal)
  end

  def item_count
    order_items.sum(:quantity)
  end

  def update_total!
    update!(total_amount: calculate_total)
  end

  private

  def generate_order_number
    self.order_number ||= "ORD-#{Time.current.strftime('%Y%m%d')}-#{SecureRandom.hex(4).upcase}"
  end

  def set_default_total
    self.total_amount ||= 0
  end
end
