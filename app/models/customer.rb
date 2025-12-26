class Customer < ApplicationRecord
  # Associations
  has_many :orders, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many :reviewed_products, through: :reviews, source: :product

  # Validations
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :name, presence: true

  # Scopes
  scope :from_city, ->(city) { where(city: city) }
  scope :from_state, ->(state) { where(state: state) }
  scope :recent, -> { order(created_at: :desc) }

  # Instance methods
  def total_spent
    orders.sum(:total_amount)
  end

  def order_count
    orders.count
  end

  def average_order_value
    return 0 if orders.empty?
    total_spent / order_count
  end
end
