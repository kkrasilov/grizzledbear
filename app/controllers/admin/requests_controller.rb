module Admin
  class RequestsController < BaseController
    def index
      session[:admin_filters] = params[:q].to_unsafe_h if params[:q].present?
      @q = Request.includes(:event).ransack(ransack_params)
      @category_options = prepare_category_options

      respond_to do |format|
        format.html do
          @requests = @q.result.order(created_at: :desc).page(params[:page]).per(15)
        end
        format.xlsx do
          @requests = @q.result.order(created_at: :desc)
          response.headers['Content-Disposition'] = "attachment; filename=requests_#{Time.current.strftime('%Y%m%d_%H%M%S')}.xlsx"
        end
      end
    end

    def toggle_paid
      @request = Request.find(params[:id])
      @request.update(paid: !@request.paid)
      @notice = "Статус оплаты изменен на #{@request.paid ? 'Оплачено' : 'Не оплачено'}"
      
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to admin_requests_path(q: session[:admin_filters]), notice: @notice }
      end
    end

    def approve
      @request = Request.find(params[:id])
      @request.update(approved: true)
      @notice = 'Заявка подтверждена'
      
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to admin_requests_path(q: session[:admin_filters]), notice: @notice }
      end
    end

    def edit
      @request = Request.find(params[:id])
      @categories = @request.event.categories
      session[:admin_filters] = params[:q].to_unsafe_h if params[:q].present?
    end

    def update
      @request = Request.find(params[:id])
      if @request.update(request_params)
        redirect_to admin_requests_path(q: session[:admin_filters]), notice: 'Заявка успешно обновлена'
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @request = Request.find(params[:id])
      @request.destroy
      @notice = 'Заявка успешно удалена'
      
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to admin_requests_path(q: session[:admin_filters]), notice: @notice }
      end
    end

    private

    def ransack_params
      params[:q]&.to_unsafe_h || {}
    end

    def filter_params
      params.to_unsafe_h
    end
    helper_method :filter_params

    def prepare_category_options
      Category.all.map { |cat| ["#{cat.title} (#{cat.age})", cat.id] }
    end

    def request_params
      params.require(:request).permit(
        :name, :last_name, :email, :phone, :birthday, :gender,
        :city, :team, :category_id, :event_id, :paid, :approved
      )
    end
  end
end
