class MalachiteRunController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create]

  def index
    @event = Event.malachite_run_current
    @requests = @event.requests
    @categories = @event.categories
  end
end
