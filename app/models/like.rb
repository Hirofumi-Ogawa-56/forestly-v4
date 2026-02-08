# app/models/like.rb
class Like < ApplicationRecord
  self.implicit_order_column = "created_at"
  has_one :activity, as: :actable, dependent: :destroy
end
