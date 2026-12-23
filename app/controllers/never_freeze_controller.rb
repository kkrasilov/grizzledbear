class NeverFreezeController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create]

  def index
    @event = Event.never_freeze_current
    @requests = @event.requests
    @categories = @event.categories
  end
end
