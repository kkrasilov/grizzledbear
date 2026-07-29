class MarathonController < ApplicationController
  def index
    @event = Event.marathon_current
    @requests = @event.requests
    @categories = @event.categories
  end
end
