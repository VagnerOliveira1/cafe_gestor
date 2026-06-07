Rails.application.routes.draw do
  get "dashboard/index"
  devise_for :users

  root "dashboard#index"

  resources :collaborators, except: [:show]

  resources :farms do
    resources :plots do
      resources :activities
      resources :harvests do
        resources :harvest_daily_records, only: %i[index new create edit update destroy],
                                    path: "registros-diarios"
      end
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
