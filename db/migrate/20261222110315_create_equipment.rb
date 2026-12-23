class CreateEquipment < ActiveRecord::Migration[8.1]
  def change
    create_table :equipment do |t|
      t.string :name, null: false
      t.integer :price_per_day, null: false
      t.integer :category, default: 0
      t.integer :add_on, default: 0
      t.integer :deposit, null: false

      t.timestamps
    end
  end
end
