# db/migrate/xxxx_create_activities.rb
class CreateActivities < ActiveRecord::Migration[7.2]
  def change
    create_table :activities, id: :uuid do |t|
      # foreign_key: true を削除、または
      # もし profiles テーブルと紐付けたいなら以下の書き方に変更
      t.references :owner_profile, null: false, foreign_key: { to_table: :profiles }, type: :uuid

      t.references :team, null: false, foreign_key: true, type: :uuid
      t.string :title
      t.integer :status
      t.integer :visibility_range
      t.references :actable, polymorphic: true, null: false, type: :uuid

      t.timestamps
    end
  end
end
