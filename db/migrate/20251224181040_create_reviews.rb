class CreateReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :reviews do |t|
      t.references :product, null: false, foreign_key: true
      t.references :customer, null: false, foreign_key: true
      t.integer :rating, null: false
      t.text :comment

      t.timestamps
    end

    add_index :reviews, [:product_id, :customer_id], unique: true # One review per customer per product
    add_index :reviews, :rating # For filtering by rating
    add_index :reviews, :created_at # For recent reviews

    # Check constraint for rating range (1-5)
    execute <<-SQL
      ALTER TABLE reviews ADD CONSTRAINT valid_rating CHECK (rating BETWEEN 1 AND 5);
    SQL
  end
end
