class CreateUnavailableInventoryItems < ActiveRecord::Migration[8.1]
  def change
    create_table :unavailable_inventory_items do |t|
      t.references :inventory, null: false, foreign_key: true
      t.datetime :start, null: false
      t.datetime :end
      t.integer :status

      t.timestamps
    end
  end
end
