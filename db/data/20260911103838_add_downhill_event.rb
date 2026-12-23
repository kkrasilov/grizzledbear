# frozen_string_literal: true

class AddDownhillEvent < ActiveRecord::Migration[7.0]
  def up
    categories = [
      {
        title: "Юноши",
        lap: "",
        age: "10-13 лет",
        color: "black",
        kind: "kids",
        price: 400,
        price_max: 500
      },
      {
        title: "Юниоры",
        lap: "",
        age: "14-17 лет",
        color: "black",
        kind: "juniors",
        price: 400,
        price_max: 500
      },
      {
        title: "Элита",
        lap: "",
        age: "18-39 лет",
        color: "black",
        kind: "elite",
        price: 800,
        price_max: 1000
      },
      {
        title: "Мастерс",
        lap: "",
        age: "40+ лет",
        color: "black",
        kind: "masters",
        price: 800,
        price_max: 1000
      },
      {
        title: "Девушки",
        lap: "",
        age: "18+ лет",
        color: "black",
        kind: "girls",
        price: 800,
        price_max: 1000
      }
    ]

    event = Event.downhill.create(
      date_start: '20.09.2026 12:00',
      title: 'Downhill «Мала-хит»',
      preview_title: 'DOWNHILL «МАЛА-ХИТ»',
      preview_description: 'Чистый экстрим',
      )

    event.categories.create(categories)
  end

  def down
    # Skip
  end
end
