# app/models/task_assignee.rb
class TaskAssignee < ApplicationRecord
  self.implicit_order_column = "created_at"

  belongs_to :task
  belongs_to :profile
end
