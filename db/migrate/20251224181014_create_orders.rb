class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.references :customer, null: false, foreign_key: true
      t.string :order_number, null: false
      t.integer :status, default: 0, null: false # 0: pending, 1: processing, 2: shipped, 3: delivered, 4: cancelled
      t.decimal :total_amount, precision: 10, scale: 2, null: false
      t.datetime :order_date, null: false
      t.datetime :shipped_date

      t.timestamps
    end

    add_index :orders, :order_number, unique: true
    add_index :orders, [:customer_id, :order_date] # For customer order history
    add_index :orders, :status # For order status filtering
    add_index :orders, :order_date # For sales reports by date
    add_index :orders, [:order_date, :status] # Composite for reporting queries

    # Check constraint for positive total
    execute <<-SQL
      ALTER TABLE orders ADD CONSTRAINT positive_total CHECK (total_amount >= 0);
    SQL
  end
end
