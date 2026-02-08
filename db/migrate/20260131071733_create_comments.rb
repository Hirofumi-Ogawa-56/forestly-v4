# db/migrate/xxxx_create_comments.rb
class CreateComments < ActiveRecord::Migration[7.2]
  def change
    create_table :comments, id: :uuid do |t|
      t.text :content
      t.string :parent_id

      t.timestamps
    end
    add_index :comments, :parent_id
  end
end
