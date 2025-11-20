class CreateStudents < ActiveRecord::Migration[8.0]
  def change
    create_table :students do |t|
      t.string :name
      t.string :registration_number
      t.string :email

      t.timestamps
    end
    add_index :students, :registration_number, unique: true
  end
end
