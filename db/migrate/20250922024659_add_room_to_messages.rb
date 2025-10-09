# db/migrate/20250922024659_add_room_to_messages.rb
class AddRoomToMessages < ActiveRecord::Migration[7.1]
  def change
    add_reference(:messages, :room, foreign_key: true)
  end
end