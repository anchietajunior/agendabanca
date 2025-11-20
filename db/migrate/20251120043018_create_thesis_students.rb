class CreateThesisStudents < ActiveRecord::Migration[8.0]
  def change
    create_table :thesis_students do |t|
      t.references :thesis, null: false, foreign_key: true
      t.references :student, null: false, foreign_key: true

      t.timestamps
    end
  end
end
