class CreateNotifications < ActiveRecord::Migration[8.0]
  def change
    create_table :notifications do |t|
      t.string :title
      t.text :content
      t.boolean :is_read, default: false
      t.references :notificable, polymorphic: true, null: false
      t.references :user
      t.timestamps
    end
  end
end
