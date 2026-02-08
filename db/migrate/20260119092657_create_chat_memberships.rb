# db/migrate/xxxx_create_chat_memberships.rb
class CreateChatMemberships < ActiveRecord::Migration[7.2]
  def change
    create_table :chat_memberships, id: :uuid do |t|
      t.references :profile, null: false, foreign_key: true, type: :uuid
      t.references :chat_room, null: false, foreign_key: true, type: :uuid
      t.integer :role

      t.timestamps
    end
  end
end
