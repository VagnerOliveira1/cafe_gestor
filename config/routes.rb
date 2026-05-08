Rails.application.routes.draw do
  get "dashboard/index"
  devise_for :users

  root "dashboard#index"

  resources :farms do
    resources :plots do
      resources :activities
      resources :harvests
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
