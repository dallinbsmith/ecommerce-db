class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.text :description
      t.decimal :price, precision: 10, scale: 2, null: false
      t.references :category, null: false, foreign_key: true
      t.string :sku, null: false
      t.integer :stock_quantity, default: 0, null: false

      t.timestamps
    end

    add_index :products, :sku, unique: true
    add_index :products, :name # For product search
    add_index :products, [:category_id, :price] # For category browsing with price filtering
    add_index :products, :stock_quantity # For inventory queries
    add_index :products, :created_at # For new products queries

    # PostgreSQL full-text search index for product search
    execute <<-SQL
      CREATE INDEX index_products_on_name_gin ON products USING gin(to_tsvector('english', name));
    SQL

    # Check constraint for positive price
    execute <<-SQL
      ALTER TABLE products ADD CONSTRAINT positive_price CHECK (price > 0);
    SQL
  end
end
