class CreateLocations < ActiveRecord::Migration[8.1]
  def change
    create_table :locations do |t|
      t.time :opening_time
      t.time :closing_time

      t.timestamps
    end
  end
end
