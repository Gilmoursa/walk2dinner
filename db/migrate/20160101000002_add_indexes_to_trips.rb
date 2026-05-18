class AddIndexesToTrips < ActiveRecord::Migration
  def change
    add_index :trips, :restaurant_id
    add_index :trips, :weather_id
  end
end
