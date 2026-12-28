Rails.application.routes.draw do
  root "home#index"

  get "pedal-storm", to: "requests#index", as: :pedal_storm

  resources :requests, only: :create
  resources :prolog, controller: :prolog, only: :index
  resources :malachite, controller: :malachite, only: :index
  resources :malachite_run, controller: :malachite_run, only: :index
  resources :downhill, controller: :downhill, only: :index
  resources :never_freeze, controller: :never_freeze, only: :index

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

  resources :marathon, controller: :marathon, only: :index

  get "live", to: "live#index"

  # Error pages
  match "/404", to: "errors#not_found", via: :all
  match "/422", to: "errors#unprocessable_entity", via: :all
  match "/500", to: "errors#internal_server_error", via: :all
end
