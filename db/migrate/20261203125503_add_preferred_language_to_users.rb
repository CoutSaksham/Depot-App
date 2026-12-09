class AddPreferredLanguageToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :preferred_language, :integer, default: 0, null: false
  end
end