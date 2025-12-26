class CreateCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :categories do |t|
      t.string :name, null: false
      t.text :description
      t.integer :parent_id # Self-referential for hierarchical categories

      t.timestamps
    end

    add_index :categories, :parent_id
    add_index :categories, :name
    add_index :categories, [:parent_id, :name], unique: true # Unique name within same parent

    # Add foreign key constraint for parent_id referencing categories.id
    add_foreign_key :categories, :categories, column: :parent_id
  end
end
