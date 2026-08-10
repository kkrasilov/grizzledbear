# frozen_string_literal: true

class AddMalachitNewEvent < ActiveRecord::Migration[7.0]
  def up
    # categories = [
    #   {
    #     title: "Дети",
    #     lap: "1 круг",
    #     age: "12-15 лет",
    #     color: "blue",
    #     kind: "kids",
    #     price: 500,
    #     price_max: 700
    #   },
    #   {
    #     title: "Мужчины",
    #     lap: "4 круга",
    #     age: "16-29 лет",
    #     color: "red",
    #     kind: "men",
    #     price: 1000,
    #     price_max: 1500
    #   },
    #   {
    #     title: "Элита",
    #     lap: "4 круга",
    #     age: "30-39 лет",
    #     color: "orange",
    #     kind: "elite",
    #     price: 1000,
    #     price_max: 1500
    #   },
    #   {
    #     title: "Мастерс",
    #     lap: "4 круга",
    #     age: "40-49 лет",
    #     color: "black",
    #     kind: "masters",
    #     price: 1000,
    #     price_max: 1500
    #   },
    #   {
    #     title: "Ветераны",
    #     lap: "3 круга",
    #     age: "50+ лет",
    #     color: "red",
    #     kind: "old_men",
    #     price: 1000,
    #     price_max: 1500
    #   },
    #   {
    #     title: "Леди",
    #     lap: "3 круга",
    #     age: "16+",
    #     color: "orange",
    #     kind: "ladies",
    #     price: 1000,
    #     price_max: 1500
    #   },
    #   {
    #     title: "Женщины",
    #     lap: "3 круга",
    #     age: "35+ лет",
    #     color: "black",
    #     kind: "women",
    #     price: 1000,
    #     price_max: 1500
    #   },
    #   {
    #     title: "Фитнес",
    #     lap: "1 круг",
    #     age: "16+ лет",
    #     color: "blue",
    #     kind: "fitness",
    #     price: 500,
    #     price_max: 700
    #   }
    # ]
    #
    # event = Event.malachite.create(
    #   date_start: '05.09.2026 12:00',
    #   title: 'Мала-хит 2026',
    #   preview_title: 'МАЛА-ХИТ',
    #   preview_description: 'Легендарное XCO',
    #   )
    #
    # event.categories.create(categories)
  end

  def down
    # Skip
  end
end
