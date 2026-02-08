# app/models/room_message.rb
class RoomMessage < ApplicationRecord
  self.implicit_order_column = "created_at"

  # Activityとの紐付け（実体側）
  has_one :activity, as: :actable, dependent: :destroy

  # バリデーション
  validates :content, presence: true
end
