# db/migrate/xxxx_create_task_assignees.rb
class CreateTaskAssignees < ActiveRecord::Migration[7.2]
  def change
    create_table :task_assignees, id: :uuid do |t|
      t.references :task, null: false, foreign_key: true, type: :uuid
      t.references :profile, null: false, foreign_key: true, type: :uuid

      t.timestamps
    end
  end
end
