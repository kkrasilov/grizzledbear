Rails.application.routes.draw do
  root "requests#index"
  resources :requests, only: :create

  namespace :malachite do
    resources :kids, only: :index
  end

  namespace :admin do
    resources :requests, only: [:index, :edit, :update, :destroy] do
      member do
        patch :toggle_paid
        patch :approve
      end
    end
  end
end
