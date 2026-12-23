class LiveController < ApplicationController
  # Тестовая страница онлайн-результатов (см. readme.txt — публичное API трансляции).
  def index
    @event = Event.order(:date_start).last

    @live_server = (params[:server].presence || ENV["LIVE_API_SERVER"]).to_s.sub(%r{/+\z}, "")
    @live_key = params[:key].presence || ENV["LIVE_API_KEY"]
    @live_refresh = (params[:refresh].presence || ENV["LIVE_API_REFRESH"] || 5000).to_i
  end
end
