class ProductFormPresenter
  def initialize(product)
    @product = product
  end

  def category_options
    Category.pluck(:name, :id)
  end

  def selected_category_id
    @product.category_id
  end
end
