class RequestsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create]

  def index
    @event = Event.pedal_storm_current
    @requests = @event.requests
    @riders = [
      {
        title: 'Юноши и Девочки',
        age: '9-12 лет',
        lap: '1 круг (3-5 км)',
        price: '400',
        price_max: '500',
        color: 'blue',
        image: 'blue.png',
        type: 'junior_9_12'
      },
      {
        title: 'Юниоры и Юниорки',
        age: '13–15 лет',
        lap: '2 круга (6-10 км)',
        price: '400',
        price_max: '500',
        color: 'black',
        image: 'black.png',
        type: 'junior_13_15'
      },
      {
        title: 'Девушки',
        age: '16–35 лет',
        lap: '2 круга (6-10 км)',
        price: '700',
        price_max: '800',
        color: 'pink',
        image: 'pink.jpg',
        type: 'women_16_35'
      },
      {
        title: 'Леди',
        age: '36+ лет',
        lap: '2 круга (6-10 км)',
        price: '700',
        price_max: '800',
        color: 'red',
        image: 'red.png',
        type: 'lady_36'
      },
      {
        title: 'Мужчины',
        age: '16–39 лет',
        lap: '3 круга (9-15 км)',
        price: '700',
        price_max: '800',
        color: 'orange',
        image: 'orange_1.png',
        type: 'men_16_39'
      },
      {
        title: 'Ветераны',
        age: '40+ лет',
        lap: '3 круга (9-15 км)',
        price: '700',
        price_max: '800',
        color: 'blue',
        image: 'blue_old.png',
        type: 'veterans_40'
      },
      {
        title: 'Спорт',
        age: '16+ лет',
        lap: '3 круга (9-15 км)',
        price: '700',
        price_max: '800',
        color: 'red',
        image: 'red_2.png',
        type: 'sport_16'
      }
    ]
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
    params.require(:request).permit(:name, :last_name, :email, :phone, :birthday, :gender, :category_code,
                                  :accepted_rules, :city, :team, :mtb, :event_id)
  end
end
