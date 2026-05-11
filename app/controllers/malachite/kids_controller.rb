module Malachite
  class KidsController < ApplicationController
    skip_before_action :verify_authenticity_token, only: [:create]

    def index
      @event = Event.malachite_kids_current
      @requests = @event.requests
      @categories = @event.categories
    end
  end
end
