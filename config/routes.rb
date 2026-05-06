Rails.application.routes.draw do
  root "requests#index"
  resources :requests, only: :create

  namespace :admin do
    resources :requests, only: [:index, :destroy] do
      member do
        patch :toggle_paid
        patch :approve
      end
    end
  end
end
