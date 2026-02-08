# app/models/room_mermbership.rb
class RoomMembership < ApplicationRecord
  self.implicit_order_column = "created_at"

  belongs_to :profile
  belongs_to :chat_room
  enum :role, { member: 0, admin: 1 }
end
