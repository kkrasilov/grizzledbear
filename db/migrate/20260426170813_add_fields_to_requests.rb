class AddFieldsToRequests < ActiveRecord::Migration[7.0]
  def change
    add_column :requests, :approved, :boolean, null: false, default: false
    add_column :requests, :team, :string
    add_column :requests, :city, :string
  end
end
