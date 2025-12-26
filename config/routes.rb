Rails.application.routes.draw do
  namespace :api do
    resources :products, only: [:index, :show]
    resources :categories, only: [:index, :show]
    resources :customers, only: [:index, :show] do
      member do
        get :orders
      end
    end
    resources :orders, only: [:index, :show]
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
end
