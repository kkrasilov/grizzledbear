class AddCategoryIdToRequests < ActiveRecord::Migration[7.0]
  def change
    add_reference :requests, :category, foreign_key: true
  end
end
