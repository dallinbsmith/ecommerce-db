class Review < ApplicationRecord
  # Associations
  belongs_to :product
  belongs_to :customer

  # Validations
  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :product_id, uniqueness: { scope: :customer_id }

  # Scopes
  scope :recent, -> { order(created_at: :desc) }
  scope :by_rating, ->(rating) { where(rating: rating) }
  scope :positive, -> { where('rating >= ?', 4) }
  scope :negative, -> { where('rating <= ?', 2) }
  scope :with_comments, -> { where.not(comment: nil) }
end
