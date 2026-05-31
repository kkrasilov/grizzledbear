class AddFieldsToEvents < ActiveRecord::Migration[7.0]
  def change
    add_column :events, :preview_title, :string, null: false, default: ''
    add_column :events, :preview_description, :string, null: false, default: ''
    add_column :events, :protocol_title, :string, null: false, default: ''
  end
end
