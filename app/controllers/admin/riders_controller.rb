module Admin
  class RidersController < ApplicationController
    include RidersHelper
    
    http_basic_authenticate_with name: ENV.fetch('ADMIN_USERNAME', 'admin'),
                                  password: ENV.fetch('ADMIN_PASSWORD', 'password')

    def index
      @q = Rider.includes(:event).ransack(ransack_params)
      @riders = @q.result.order(created_at: :desc)
      @category_options = prepare_category_options

      respond_to do |format|
        format.html
        format.xlsx {
          response.headers['Content-Disposition'] = "attachment; filename=riders_#{Time.current.strftime('%Y%m%d_%H%M%S')}.xlsx"
        }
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
      categories = Rider.distinct.pluck(:category_title).compact.sort
      categories.map { |key| [localized_category(key), key] }
    end

    def destroy
      @rider = Rider.find(params[:id])
      @rider.destroy
      redirect_to admin_riders_path, notice: 'Участник успешно удален'
    end
  end
end
