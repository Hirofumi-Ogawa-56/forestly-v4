# db/migrate/xxxx_create_likes.rb
class CreateLikes < ActiveRecord::Migration[7.2]
  def change
    create_table :likes, id: :uuid do |t|
      t.timestamps
    end
  end
end
