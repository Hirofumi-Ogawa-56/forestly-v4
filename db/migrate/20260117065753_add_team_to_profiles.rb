# db/migrate/xxxx_add_team_to_profiles.rb
class AddTeamToProfiles < ActiveRecord::Migration[7.2]
  def change
    add_reference :profiles, :team, foreign_key: true, type: :uuid
    add_column :profiles, :team_role, :integer # 0: member, 1: admin
    add_column :profiles, :profile_id, :string # 招待時に検索で使うID
    add_index :profiles, :profile_id, unique: true
  end
end
