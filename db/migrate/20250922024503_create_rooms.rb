# db/migrate/timestamp_create_rooms.rb
class CreateRooms < ActiveRecord::Migration[7.1]
  def change
    create_table :rooms do |t|
      t.timestamps
    end
  end
end