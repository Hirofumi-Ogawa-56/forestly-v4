# db/migrate/xxxx_create_schedules.rb
class CreateSchedules < ActiveRecord::Migration[7.2]
  def change
    create_table :schedules, id: :uuid do |t|
      t.datetime :schedule_at
      t.text :describe
      t.integer :invitation_status
      t.integer :join_status

      t.timestamps
    end
  end
end
