class CreateCustomers < ActiveRecord::Migration[8.1]
  def change
    create_table :customers do |t|
      t.string :email, null: false
      t.string :name, null: false
      t.string :phone
      t.text :address
      t.string :city
      t.string :state
      t.string :zip_code

      t.timestamps
    end

    add_index :customers, :email, unique: true
    add_index :customers, [:city, :state] # For geographic queries
    add_index :customers, :created_at # For customer acquisition reports
  end
end
