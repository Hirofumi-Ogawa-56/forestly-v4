# db/migrate/xxxx_create_room_messages.rb
class CreateRoomMessages < ActiveRecord::Migration[7.2]
  def change
    create_table :room_messages, id: :uuid do |t|
      t.text :content

      t.timestamps
    end
  end
end
