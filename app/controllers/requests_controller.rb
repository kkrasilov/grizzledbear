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

    begin
      saved = @request.save
    rescue ActiveRecord::RecordNotUnique
      # Подстраховка от гонки запросов (например, двойной клик) —
      # уникальный индекс в БД мог сработать раньше, чем валидация Rails.
      @request.errors.add(:email, "уже зарегистрирован(а) на эту гонку")
      saved = false
    end

    respond_to do |format|
      if saved
        format.turbo_stream do
          # Перезагружаем весь список категории, чтобы правильно отсортировать по командам
          category_requests = Request.where(category_id: @request.category_id).order(:created_at)
          category_count = category_requests.count
          total_count = Request.where(event_id: @request.event_id).count
          
          # Разделяем заявки: без команд и с командами
          requests_without_team = category_requests.where(team: [nil, ''])
          requests_with_team = category_requests.where.not(team: [nil, '']).group_by(&:team)
          
          riders_list_partial = @request.event.never_freeze? ? "never_freeze/partials/requests/riders_list" : "requests/shared/requests/riders_list"

          streams = [
            turbo_stream.update("category-#{@request.category_id}-riders",
              partial: riders_list_partial,
              locals: { 
                requests_without_team: requests_without_team,
                requests_with_team: requests_with_team
              }
            ),
            turbo_stream.update("category-#{@request.category_id}-count",
              html: category_count
            ),
            turbo_stream.update("total-requests-count",
              html: total_count
            )
          ]
          
          # Удаляем сообщение "Пока нет участников", если это первая заявка
          if total_count == 1
            streams << turbo_stream.remove("empty-requests-message")
          end
          
          render turbo_stream: streams
        end
        format.json { render json: { success: true, message: 'Заявка успешно отправлена!' }, status: :ok }
      else
        error_messages = @request.errors.full_messages.join(', ')
        format.json { render json: { success: false, message: error_messages }, status: :unprocessable_entity }
      end
    end
  end

  private

  def request_params
    params.require(:request).permit(:name, :last_name, :email, :phone, :birthday, :gender, :category_id,
                                  :accepted_rules, :city, :team, :mtb, :event_id)
  end
end
