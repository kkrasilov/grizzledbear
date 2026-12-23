class AddUniqueIndexToRequestsOnEventAndEmail < ActiveRecord::Migration[7.0]
  def up
    # Нормализуем email, чтобы индекс и валидация ловили "тот же" email
    # независимо от регистра букв.
    execute("UPDATE requests SET email = lower(email)")

    # Чистим уже существующие дубли (оставляем самую раннюю заявку).
    execute(<<~SQL)
      DELETE FROM requests a
      USING requests b
      WHERE a.id > b.id
        AND a.event_id = b.event_id
        AND a.email = b.email
    SQL

    add_index :requests, [:event_id, :email], unique: true, name: "index_requests_on_event_id_and_email"
  end

  def down
    remove_index :requests, name: "index_requests_on_event_id_and_email"
  end
end
