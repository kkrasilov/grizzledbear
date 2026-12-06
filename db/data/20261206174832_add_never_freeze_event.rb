# frozen_string_literal: true

class AddNeverFreezeEvent < ActiveRecord::Migration[7.0]
  def up
    categories = [
      {
        title: "Мальчики",
        lap: "2 круга",
        age: "10-13 лет",
        color: "black",
        kind: "juniors_boys"
      },
      {
        title: "Девочки",
        lap: "2 круга",
        age: "14-17 лет",
        color: "black",
        kind: "juniors_girls"
      },
      {
        title: "Мужчины 15-39",
        lap: "3 круга",
        age: "15-39 лет",
        color: "black",
        kind: "men"
      },
      {
        title: "Мужчины 40+",
        lap: "3 круга",
        age: "40+ лет",
        color: "black",
        kind: "old_men"
      },
      {
        title: "Девушки",
        lap: "2 круга",
        age: "15+ лет",
        color: "black",
        kind: "girls"
      }
    ]

    event = Event.never_freeze.create(
      date_start: '26.12.2026 12:00',
      title: 'Незамерзайка',
      preview_title: 'Незамерзайка',
      preview_description: 'Самая добрая гонка'
      )

    event.categories.create(categories)
  end

  def down
    # Skip
  end
end
