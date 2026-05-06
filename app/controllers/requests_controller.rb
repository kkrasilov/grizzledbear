class RequestsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create]

  def index
    @event = Event.pedal_storm_current
    @requests = @event.requests
    @categories = @event.categories
  end

  def create
    if request_params[:mtb].present?
      head :ok
      return
    end

    @request = Request.new(request_params.except(:mtb))

    if @request.save
      render json: { success: true, message: 'Заявка успешно отправлена!' }, status: :ok
    else
      error_messages = @request.errors.full_messages.join(', ')
      render json: { success: false, message: error_messages }, status: :unprocessable_entity
    end
  end

  private

  def request_params
    params.require(:request).permit(:name, :last_name, :email, :phone, :birthday, :gender, :category_id,
                                  :accepted_rules, :city, :team, :mtb, :event_id)
  end
end
