# db/migrate/xxxx_create_profiles.rb
class CreateProfiles < ActiveRecord::Migration[7.2]
  def change
    create_table :profiles, id: :uuid do |t|
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.string :label
      t.string :name

      t.timestamps
    end
  end
end
