class CreateCommitteeMembers < ActiveRecord::Migration[8.0]
  def change
    create_table :committee_members do |t|
      t.references :defense, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :role

      t.timestamps
    end

    add_index :committee_members, [ :defense_id, :user_id ], unique: true
  end
end
