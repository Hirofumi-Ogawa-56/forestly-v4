# db/migrate/xxxx_create_room_memberships.rb
class CreateRoomMemberships < ActiveRecord::Migration[7.2]
  def change
    # この1行を追加します！
    return if table_exists?(:room_memberships)

    create_table :room_memberships, id: :uuid do |t|
      t.references :profile, null: false, foreign_key: true, type: :uuid
      t.references :chat_room, null: false, foreign_key: true, type: :uuid
      t.integer :role, default: 0, null: false

      t.timestamps
    end
  end
end
