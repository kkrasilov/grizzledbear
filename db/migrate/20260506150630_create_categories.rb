class CreateCategories < ActiveRecord::Migration[7.0]
  def change
    create_table :categories do |t|
      t.references :event, null: false, foreign_key: true

      t.string :title, null: false, default: ''
      t.string :smile, null: false, default: ''
      t.string :lap, null: false, default: ''
      t.string :age, null: false, default: ''
      t.string :color, null: false, default: ''
      t.string :kind, null: false, default: ''
      t.integer :price, null: false, default: 0
      t.integer :price_max, null: false, default: 0
      t.timestamps
    end
  end
end
