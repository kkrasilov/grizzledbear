module ApplicationHelper
  def event_preview_path(kind)
    vite_asset_path("images/previews/#{kind}/current.png")
  end
end
