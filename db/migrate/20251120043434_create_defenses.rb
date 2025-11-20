class CreateDefenses < ActiveRecord::Migration[8.0]
  def change
    create_table :defenses do |t|
      t.references :thesis, null: false, foreign_key: true
      t.datetime :scheduled_at
      t.integer :duration_minutes
      t.string :location
      t.string :status

      t.timestamps
    end
    add_index :defenses, :scheduled_at
  end
end
