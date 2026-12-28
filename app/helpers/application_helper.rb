module ApplicationHelper
  RU_MONTHS = %w[
    января февраля марта апреля мая июня
    июля августа сентября октября ноября декабря
  ].freeze

  def event_preview_path(kind)
    vite_asset_path("images/previews/#{kind}/current.png")
  end

  def ru_date(date)
    "#{date.day} #{RU_MONTHS[date.month - 1]}"
  end

  def ru_date_upcase(date)
    ru_date(date).upcase
  end
end
