# db/migrate/timestamp_assign_room_to_existing_messages.rb
class AssignRoomToExistingMessages < ActiveRecord::Migration[7.1]
  def change
    if Room.none?
      default_room = Room.create!
    else
      default_room = Room.first
    end
    
    Message.where(room_id: nil).update_all(room_id: default_room.id)
  end
end