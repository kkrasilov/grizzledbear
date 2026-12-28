class HomeController < ApplicationController
  # Порядок гонок, которые показываем в блоке "Список гонок" на главной,
  # и какой scope/роут для каждой из них использовать.
  RACES = [
    { kind: "pedal_storm", title: "Крути педали", path: :pedal_storm_path, icon: "fa-bicycle" },
    { kind: "prolog", title: "Пролог «Седой медведь»", path: :prolog_index_path, icon: "fa-flag-checkered" },
    { kind: "marathon", title: "Седой медведь", path: :marathon_index_path, icon: "fa-route" },
    { kind: "malachite_kids", title: "Мала-хит Дети", path: :malachite_kids_path, icon: "fa-child" },
    { kind: "malachite", title: "Мала-хит", path: :malachite_index_path, icon: "fa-mountain" },
    { kind: "malachite_run", title: "Мала-хит Трейл", path: :malachite_run_index_path, icon: "fa-person-running" },
    { kind: "downhill", title: "Downhill «Мала-хит»", path: :downhill_index_path, icon: "fa-arrow-down-long" },
    { kind: "never_freeze", title: "Незамерзайка", path: :never_freeze_index_path, icon: "fa-snowflake" }
  ].freeze

  # Календарь следующего сезона: реальных дат пока нет, поэтому даты взяты
  # ориентировочно (по образцу текущего сезона) — отредактировать позже, когда
  # появится расписание.
  NEXT_SEASON_CALENDAR = [
    { title: "Крути педали — Этап I", kind: "pedal_storm", date: Date.new(2027, 5, 15) },
    { title: "Мала-хит Дети", kind: "malachite_kids", date: Date.new(2027, 6, 5) },
    { title: "Пролог «Седой медведь»", kind: "prolog", date: Date.new(2027, 7, 17) },
    { title: "Седой медведь (марафон)", kind: "marathon", date: Date.new(2027, 7, 18) },
    { title: "Крути педали — Этап II", kind: "pedal_storm", date: Date.new(2027, 8, 7) },
    { title: "Мала-хит", kind: "malachite", date: Date.new(2027, 8, 28) },
    { title: "Мала-хит Трейл", kind: "malachite_run", date: Date.new(2027, 8, 29) },
    { title: "Downhill «Мала-хит»", kind: "downhill", date: Date.new(2027, 9, 11) },
    { title: "Крути педали — Этап III", kind: "pedal_storm", date: Date.new(2027, 9, 25) },
    { title: "Незамерзайка", kind: "never_freeze", date: Date.new(2027, 12, 17) }
  ].freeze

  def index
    @home = true

    @races = RACES.filter_map do |race|
      event = Event.public_send("#{race[:kind]}_current")
      event ? race.merge(event: event) : nil
    end

    @next_event = Event.where("date_start >= ?", Time.zone.now).order(:date_start).first ||
                  Event.order(:date_start).last
    @event = @next_event

    @next_season_calendar = NEXT_SEASON_CALENDAR.sort_by { |race| race[:date] }
  end
end
