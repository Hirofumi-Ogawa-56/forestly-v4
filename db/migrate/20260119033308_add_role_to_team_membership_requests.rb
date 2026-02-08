# db/migrate/xxxx_add_role_to_team_membership_requests.rb
class AddRoleToTeamMembershipRequests < ActiveRecord::Migration[7.2]
  def change
    add_column :team_membership_requests, :role, :integer
  end
end
