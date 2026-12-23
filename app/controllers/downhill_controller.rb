class DownhillController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create]

  def index
    @event = Event.downhill_current
    @requests = @event.requests
    @categories = @event.categories
  end
end
