# db/migrate/xxxx_add_parent_activity_to_activities.rb
class AddParentActivityToActivities < ActiveRecord::Migration[7.2]
  def change
    add_column :activities, :parent_activity_id, :string
    add_index :activities, :parent_activity_id
  end
end
