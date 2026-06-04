class CreateBills < ActiveRecord::Migration[8.1]
  def change
    create_table :bills do |t|
      t.string :name, null: false
      t.date :event_date, null: false
      t.decimal :service_amount, precision: 10, scale: 2, null: false, default: 0

      t.timestamps
    end
  end
end
