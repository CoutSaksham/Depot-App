class Category < ApplicationRecord
  belongs_to :parent, class_name: "Category", optional: true
  has_many :sub_categories, class_name: "Category", foreign_key: :parent_id, dependent: :destroy
  has_many :products, dependent: :restrict_with_error
  has_many :subcategory_products, through: :sub_categories, source: :products

  validates :name, presence: true
  validates :name, uniqueness: { scope: :parent_id }, allow_blank: true
  validate :is_parent_a_sub_category?, if: -> { parent_id.present? }

  before_destroy :ensure_subcategory_not_referenced_by_any_product, prepend: true

  private def ensure_subcategory_not_referenced_by_any_product
    sub_categories.each do |cat|
      if cat.products_count > 0
        errors.add(:base, "Cannot delete category because a Product is associated with a subcategory")
        throw :abort
      end
    end
  end

  private def is_parent_a_sub_category?
    errors.add(:parent, "Cannot make a subcategory the parent category") if parent.parent_id.present?
  end
end
