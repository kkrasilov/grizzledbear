class RemoveUniqueIndexOnRequestsEventIdEmail < ActiveRecord::Migration[7.0]
  def change
    remove_index :requests, column: [:event_id, :email], name: "index_requests_on_event_id_and_email"
    add_index :requests, [:event_id, :email], name: "index_requests_on_event_id_and_email"
  end
end
