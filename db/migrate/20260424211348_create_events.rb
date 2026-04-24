class CreateEvents < ActiveRecord::Migration[7.0]
  def change
    create_table :events do |t|
      t.datetime :date_start, null: false
      t.string :title
      t.string :kind, null: false, default: :pedal_storm

      t.timestamps
    end
  end
end
