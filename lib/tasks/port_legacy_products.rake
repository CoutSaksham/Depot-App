namespace :port_legacy_products do
  desc "Assign the first category to uncategorized products"

  task assign_category: :environment do
    first_category = Category.first

    if first_category.nil?
      puts "No categories found. Please create a category first."
      next
    end

    failures = []

    Product.where(category_id: nil).find_each do |product|
      unless product.update(category: first_category)
        failures << "Product #{product.id}: #{product.errors.full_messages.to_sentence}"
      end
    end

    abort "Failed to assign category to some products:\n#{failures.join("\n")}" if failures.any?

    puts "Successfully assigned #{first_category.name} to all uncategorized products."
  end
end
