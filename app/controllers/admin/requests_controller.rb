module Admin
  class RequestsController < BaseController
    def index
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
      redirect_to admin_requests_path, notice: "Статус оплаты изменен на #{@request.paid ? 'Оплачено' : 'Не оплачено'}"
    end

    def approve
      @request = Request.find(params[:id])
      @request.update(approved: true)
      redirect_to admin_requests_path, notice: 'Заявка подтверждена'
    end

    def destroy
      @request = Request.find(params[:id])
      @request.destroy
      redirect_to admin_requests_path, notice: 'Заявка успешно удалена'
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
  end
end
