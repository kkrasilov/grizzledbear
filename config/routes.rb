Rails.application.routes.draw do
  root "requests#index"
  resources :riders, only: :create

  namespace :admin do
    resources :riders, only: [:index, :destroy]
  end
end
