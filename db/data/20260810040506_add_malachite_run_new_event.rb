# frozen_string_literal: true

class AddMalachiteRunNewEvent < ActiveRecord::Migration[7.0]
  def up
    categories = [
      {
        title: "Дети 1",
        lap: "1 км",
        age: "7-8 лет",
        color: "orange",
        kind: "km1_kids",
        price: 500,
        price_max: 600
      },
      {
        title: "Дети 2",
        lap: "1 км",
        age: "9-10 лет",
        color: "blue",
        kind: "km1_kids_2",
        price: 500,
        price_max: 600
      },
      {
        title: "Юноши",
        lap: "1 км",
        age: "11-12 лет",
        color: "black",
        kind: "km1_boys",
        price: 500,
        price_max: 600
      },
      {
        title: "Девочки",
        lap: "1 км",
        age: "11-12 лет",
        color: "pink",
        kind: "km1_girls",
        price: 500,
        price_max: 600
      },
      {
        title: "Юниоры",
        lap: "1 км",
        age: "13-15 лет",
        color: "red",
        kind: "km1_juniors",
        price: 500,
        price_max: 600
      },
      {
        title: "Юниорки",
        lap: "1 км",
        age: "13-15 лет",
        color: "blue",
        kind: "km1_juniors_girl",
        price: 500,
        price_max: 600
      },
      {
        title: "Мужчины 5 км",
        lap: "5 км",
        age: "16+ лет",
        color: "black",
        kind: "km5_men",
        price: 1000,
        price_max: 1300
      },
      {
        title: "Женщины 5 км",
        lap: "5 км",
        age: "16+ лет",
        color: "pink",
        kind: "km5_women",
        price: 1000,
        price_max: 1300
      },
      {
        title: "Мужчины 10 км",
        lap: "10 км",
        age: "16-29 лет",
        color: "black",
        kind: "km10_men",
        price: 1000,
        price_max: 1300
      },
      {
        title: "Элита 10 км",
        lap: "10 км",
        age: "30-39 лет",
        color: "blue",
        kind: "km10_elite",
        price: 1000,
        price_max: 1300
      },
      {
        title: "Мастерс 10 км",
        lap: "10 км",
        age: "40-49 лет",
        color: "orange",
        kind: "km10_masters",
        price: 1000,
        price_max: 1300
      },
      {
        title: "Ветераны 10 км",
        lap: "10 км",
        age: "50+ лет",
        color: "blue",
        kind: "km10_veterans",
        price: 1000 ,
        price_max: 1300
      },
      {
        title: "Леди 10 км",
        lap: "10 км",
        age: "16-34 года",
        color: "red",
        kind: "km10_ladies",
        price: 1000 ,
        price_max: 1300
      },
      {
        title: "Женщины 10 км",
        lap: "10 км",
        age: "35+ лет",
        color: "pink",
        kind: "km10_women",
        price: 1000 ,
        price_max: 1300
      }
    ]

    event = Event.malachite_run.create(
      date_start: '06.09.2026 12:00',
      title: 'Мала-хит Трейл 2026',
      preview_title: 'МАЛА-ХИТ ТРЕЙЛ',
      preview_description: 'ТВОЙ МАРШРУТ, ТВОЯ ВЕРШИНА',
      )

    event.categories.create(categories)
  end

  def down
    # Skip
  end
end
