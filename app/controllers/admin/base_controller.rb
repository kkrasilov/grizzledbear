module Admin
  class BaseController < ApplicationController
    before_action :set_admin

    http_basic_authenticate_with name: ENV.fetch('ADMIN_USERNAME', 'admin'),
                                 password: ENV.fetch('ADMIN_PASSWORD', 'password')

    private

    def set_admin
      @admin = true
    end
  end
end
