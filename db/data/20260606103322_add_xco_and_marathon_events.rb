# frozen_string_literal: true

class AddXcoAndMarathonEvents < ActiveRecord::Migration[7.0]
  def up
    # categories_xco = [
    #   {
    #     title: "Мужчины",
    #     lap: "3 круга (3-5 км)",
    #     age: "16-29 лет",
    #     color: "red",
    #     kind: "men",
    #     price: 1000,
    #     price_max: 1500
    #   },
    #   {
    #     title: "Мастерс",
    #     lap: "3 круга (3-5 км)",
    #     age: "30-44 лет",
    #     color: "black",
    #     kind: "masters",
    #     price: 1000,
    #     price_max: 1500
    #   },
    #   {
    #     title: "Ветераны",
    #     lap: "3 круга (3-5 км)",
    #     age: "45+ лет",
    #     color: "orange",
    #     kind: "old_men",
    #     price: 1000,
    #     price_max: 1500
    #   },
    #   {
    #     title: "Леди",
    #     lap: "3 круга (3-5 км)",
    #     age: "16+ лет",
    #     color: "black",
    #     kind: "women",
    #     price: 1000,
    #     price_max: 1500
    #   }
    # ]
    #
    # event = Event.xco.create(
    #   date_start: '25.07.2026 17:00',
    #   title: 'Седой медведь XCO 2026',
    #   preview_title: 'Седой медведь XCO',
    #   preview_description: 'Динамичная XCO гонка',
    # )
    #
    # event.categories.create(categories_xco)
    #
    #
    # event = Event.marathon.create(
    #   date_start: '26.07.2026 12:00',
    #   title: 'Седой медведь XCM 2026',
    #   preview_title: 'Седой медведь',
    #   preview_description: 'Культовый веломарафон',
    # )
    #
    # categories_marathon = [
    #   {
    #     title: "Мужчины",
    #     lap: "",
    #     age: "16-29 лет",
    #     color: "red",
    #     kind: "men",
    #     price: 3000,
    #     price_max: 3500
    #   },
    #   {
    #     title: "Мастерс",
    #     lap: "",
    #     age: "30-44 лет",
    #     color: "black",
    #     kind: "masters",
    #     price: 3000,
    #     price_max: 3500
    #   },
    #   {
    #     title: "Ветераны",
    #     lap: "",
    #     age: "45+ лет",
    #     color: "orange",
    #     kind: "old_men",
    #     price: 3000,
    #     price_max: 3500
    #   },
    #   {
    #     title: "Леди",
    #     lap: "",
    #     age: "16+ лет",
    #     color: "black",
    #     kind: "women",
    #     price: 3000,
    #     price_max: 3500
    #   },
    #   {
    #     title: "E-Bike",
    #     lap: "",
    #     age: "16+ лет",
    #     color: "blue",
    #     kind: "e-bike",
    #     price: 3000,
    #     price_max: 3500
    #   },
    #   {
    #     title: "Юниоры, Мужчины",
    #     lap: "",
    #     age: "16+ лет",
    #     color: "red",
    #     kind: "junior_and_men",
    #     price: 2000,
    #     price_max: 2500
    #   },
    #   {
    #     title: "Юниорки, Женщины",
    #     lap: "",
    #     age: "16+ лет",
    #     color: "pink",
    #     kind: "junior_and_women",
    #     price: 2000,
    #     price_max: 2500
    #   }
    # ]
    #
    # event.categories.create(categories_marathon)
  end

  def down
    # Skip
  end
end
