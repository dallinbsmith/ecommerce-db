class OrderItem < ApplicationRecord
  # Associations
  belongs_to :order
  belongs_to :product

  # Validations
  validates :quantity, presence: true, numericality: { greater_than: 0, only_integer: true }
  validates :unit_price, presence: true, numericality: { greater_than: 0 }
  validates :subtotal, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :product_id, uniqueness: { scope: :order_id }

  # Callbacks
  before_validation :set_unit_price, :calculate_subtotal

  private

  def set_unit_price
    self.unit_price ||= product.price if product
  end

  def calculate_subtotal
    self.subtotal = (unit_price || 0) * (quantity || 0)
  end
end
