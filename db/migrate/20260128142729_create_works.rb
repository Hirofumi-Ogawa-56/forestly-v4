# db/migrate/xxxx_create_works.rb
class CreateWorks < ActiveRecord::Migration[7.2]
  def change
    create_table :works, id: :uuid do |t|
      t.references :actable, polymorphic: true, null: false, type: :uuid

      t.timestamps
    end
  end
end
