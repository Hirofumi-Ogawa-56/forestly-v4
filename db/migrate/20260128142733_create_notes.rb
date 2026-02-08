# db/migrate/xxxx_create_notes.rb
class CreateNotes < ActiveRecord::Migration[7.2]
  def change
    create_table :notes, id: :uuid do |t|
      t.text :body

      t.timestamps
    end
  end
end
