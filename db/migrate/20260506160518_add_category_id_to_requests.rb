class AddCategoryIdToRequests < ActiveRecord::Migration[7.0]
  def change
    add_reference :requests, :category, foreign_key: true

    # Event.pedal_storm.update_all(preview_title: "КРУТИ ПЕДАЛИ", preview_description: "Любительская велогонка")
    # Event.create(
    #   date_start: '07.06.2026 11:00',
    #   title: "Мала-хит дети 2026 - I",
    #   kind: "malachite_kids",
    #   preview_title: "МАЛА-ХИТ ДЕТИ",
    #   preview_description: "Детская велогонка",
    #   protocol_title: 'Polozhenie_Mala-khit_deti_07_06_26.docx')
    #
    # Category.create(JSON.parse('cat.json'))
    #
    # Request.all.each { _1.update(category_id: Category.find_by(kind: _1.category_code).id) }
  end
end
