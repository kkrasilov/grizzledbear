# frozen_string_literal: true

class AddPedalStorm3Event < ActiveRecord::Migration[7.0]
  def up
    categories = [
      {
        title: "Мальчики и Девочки",
        lap: "1 круг",
        age: "9-12 лет",
        color: "red",
        kind: "kids",
        price: 400,
        price_max: 500
      },
      {
        title: "Юноши и Девушки",
        lap: "2 круга",
        age: "13-15 лет",
        color: "black",
        kind: "youth",
        price: 400,
        price_max: 500
      },
      {
        title: "Спорт дети",
        lap: "2 круга",
        age: "11-15 лет",
        color: "black",
        kind: "kids_sport",
        price: 400,
        price_max: 500
      },
      {
        title: "Мужчины",
        lap: "3 круга",
        age: "16-29 лет",
        color: "orange",
        kind: "men",
        price: 700,
        price_max: 800
      },
      {
        title: "Мастерс",
        lap: "3 круга",
        age: "30-44 лет",
        color: "orange",
        kind: "masters",
        price: 700,
        price_max: 800
      },
      {
        title: "Ветераны",
        lap: "3 круга",
        age: "45+ лет",
        color: "black",
        kind: "old_men",
        price: 700,
        price_max: 800
      },
      {
        title: "Девушки",
        lap: "2 круга",
        age: "16-35 лет",
        color: "orange",
        kind: "women",
        price: 700,
        price_max: 800
      },
      {
        title: "Леди",
        lap: "2 круга",
        age: "36+ лет",
        color: "black",
        kind: "ladies",
        price: 700,
        price_max: 800
      },
      {
        title: "Спорт",
        lap: "4 круга",
        age: "16+ лет",
        color: "black",
        kind: "sport",
        price: 700,
        price_max: 800
      }
    ]

    event = Event.pedal_storm.create(
      date_start: '27.09.2026 12:00',
      title: 'Крути педали 2026 - III',
      preview_title: 'КРУТИ ПЕДАЛИ',
      preview_description: 'Любительская велогонка',
    )

    event.categories.create(categories)
  end

  def down
    # Skip
  end
end
