class FixThesesAdvisorForeignKey < ActiveRecord::Migration[8.0]
  def change
    remove_foreign_key :theses, :advisors if foreign_key_exists?(:theses, :advisors)
    add_foreign_key :theses, :users, column: :advisor_id
  end
end
