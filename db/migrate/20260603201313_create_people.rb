class CreatePeople < ActiveRecord::Migration[8.1]
  def change
    create_table :people do |t|
      t.references :bill, null: false, foreign_key: true
      t.string :name, null: false
      t.string :color, null: false

      t.timestamps
    end

    add_index :people, [ :bill_id, :name ], unique: true
  end
end
