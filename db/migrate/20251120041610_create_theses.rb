class CreateTheses < ActiveRecord::Migration[8.0]
  def change
    create_table :theses do |t|
      t.references :advisor, null: false, foreign_key: true
      t.string :title
      t.text :description
      t.string :thesis_type
      t.string :status

      t.timestamps
    end
  end
end
