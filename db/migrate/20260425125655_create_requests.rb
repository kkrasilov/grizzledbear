class CreateRequests < ActiveRecord::Migration[7.0]
  def change
    create_table :requests do |t|
      t.references :event, null: false, foreign_key: true

      t.string :name, null: false, default: ''
      t.string :last_name, null: false, default: ''
      t.string :email, null: false, default: ''
      t.string :phone, null: false, default: ''
      t.date :birthday
      t.string :gender, nil: false, default: 'male'
      t.string :category_code, null: false, default: ''
      t.boolean :accepted_rules, null: false, default: true
      t.boolean :paid, null: false, default: false
      t.timestamps
    end
  end
end
