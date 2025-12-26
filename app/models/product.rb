class Product < ApplicationRecord
  # Associations
  belongs_to :category
  has_many :order_items, dependent: :restrict_with_error
  has_many :orders, through: :order_items
  has_many :reviews, dependent: :destroy
  has_many :reviewers, through: :reviews, source: :customer

  # Validations
  validates :name, presence: true
  validates :sku, presence: true, uniqueness: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :stock_quantity, numericality: { greater_than_or_equal_to: 0 }

  # Scopes
  scope :in_stock, -> { where('stock_quantity > 0') }
  scope :out_of_stock, -> { where(stock_quantity: 0) }
  scope :low_stock, ->(threshold = 10) { where('stock_quantity > 0 AND stock_quantity <= ?', threshold) }
  scope :price_range, ->(min, max) { where(price: min..max) }
  scope :by_category, ->(category_id) { where(category_id: category_id) }
  scope :recent, -> { order(created_at: :desc) }
  scope :popular, -> { joins(:order_items).group('products.id').order('SUM(order_items.quantity) DESC') }

  # Full-text search
  scope :search, ->(query) {
    where("to_tsvector('english', name) @@ plainto_tsquery('english', ?)", query)
  }

  # Instance methods
  def average_rating
    reviews.average(:rating)&.round(2) || 0
  end

  def review_count
    reviews.count
  end

  def total_sold
    order_items.sum(:quantity)
  end

  def revenue_generated
    order_items.sum(:subtotal)
  end

  def in_stock?
    stock_quantity > 0
  end

  def decrement_stock!(quantity)
    update!(stock_quantity: stock_quantity - quantity)
  end

  def increment_stock!(quantity)
    update!(stock_quantity: stock_quantity + quantity)
  end
end
