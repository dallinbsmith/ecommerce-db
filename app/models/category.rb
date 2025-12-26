class Category < ApplicationRecord
  # Self-referential association for hierarchical categories
  belongs_to :parent, class_name: 'Category', optional: true
  has_many :subcategories, class_name: 'Category', foreign_key: 'parent_id', dependent: :destroy
  has_many :products, dependent: :restrict_with_error

  # Validations
  validates :name, presence: true, uniqueness: { scope: :parent_id }

  # Scopes
  scope :root_categories, -> { where(parent_id: nil) }
  scope :with_products, -> { joins(:products).distinct }

  # Instance methods
  def full_path
    return name if parent.nil?
    "#{parent.full_path} > #{name}"
  end

  def product_count
    products.count
  end

  # Get all products including subcategories
  def all_products
    Product.where(category_id: [id] + subcategory_ids)
  end

  def subcategory_ids
    subcategories.map(&:id) + subcategories.flat_map(&:subcategory_ids)
  end
end
