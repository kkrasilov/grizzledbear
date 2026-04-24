class RidersController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create]

  def create
    @rider = Rider.new(rider_params)

    if @rider.save
      render json: { success: true, message: 'Заявка успешно отправлена!' }, status: :ok
    else
      error_messages = @rider.errors.full_messages.join(', ')
      render json: { success: false, message: error_messages }, status: :unprocessable_entity
    end
  end

  private

  def rider_params
    params.require(:rider).permit(:name, :last_name, :email, :phone, :birthday, :gender, :category_title,
                                  :event_id, :accepted_rules)
  end
end
