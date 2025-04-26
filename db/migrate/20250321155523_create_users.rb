class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users, primary_key: :id do |t|
      t.string :first_name
      t.string :last_name
      t.string :full_name
      t.string :email
      t.integer :age
      t.string :password_digest
      t.timestamps
    end
  end
end
