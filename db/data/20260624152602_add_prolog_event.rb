# frozen_string_literal: true

class AddPrologEvent < ActiveRecord::Migration[7.0]
  def up
    # event = Event.xco.take
    # event.update(
    #   kind: :prolog,
    #   title: 'Седой медведь Пролог 2026',
    #   preview_title: 'Седой медведь',
    #   preview_description: 'Пролог'
    # )
    #
    # event.categories.update_all(price: 500, price_max: 800)
  end

  def down
    # Skip
  end
end
