# db/migrate/xxxx_create_team_membership_requests.rb
class CreateTeamMembershipRequests < ActiveRecord::Migration[7.2]
  def change
      create_table :team_membership_requests, id: :uuid do |t|
      t.references :team, null: false, foreign_key: true, type: :uuid
      t.references :profile, null: false, foreign_key: true, type: :uuid
      t.integer :status, default: 0 # 0: pending, 1: accepted, 2: rejected, 3: canceled
      t.timestamps
    end
  end
end
