# frozen_string_literal: true

class AddXcoAndMarathonEvents < ActiveRecord::Migration[7.0]
  def up
    categories_xco = [
      {
        title: "Мужчины",
        lap: "3 круга (3-5 км)",
        age: "16-29 лет",
        color: "blue",
        kind: "men",
        price: 1000,
        price_max: 1500
      },
      {
        title: "Мастерс",
        lap: "3 круга (3-5 км)",
        age: "30-44 лет",
        color: "blue",
        kind: "masters",
        price: 1000,
        price_max: 1500
      },
      {
        title: "Ветераны",
        lap: "3 круга (3-5 км)",
        age: "45+ лет",
        color: "blue",
        kind: "old_men",
        price: 1000,
        price_max: 1500
      },
      {
        title: "Леди",
        lap: "3 круга (3-5 км)",
        age: "16+ лет",
        color: "blue",
        kind: "women",
        price: 1000,
        price_max: 1500
      }
    ]

    event = Event.xco.create(
      date_start: '25.07.2026 17:00',
      title: 'Седой медведь XCO 2026',
      preview_title: 'Седой медведь XCO',
      preview_description: 'Динамичная XCO гонка',
    )

    event.categories.create(categories_xco)
  end

  def down
    # Skip
  end
end
