Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  get "/favicon.ico", to: proc { [204, {}, []] }
  root to: "events#index"
  resources :events
  get "/login", to: "auth#login"
  post "/login", to: "auth#create_login"

  get "/signup", to: "auth#signup"
  post "/signup", to: "auth#create_signup"
  delete "/logout", to: "auth#logout"
  post '/payments/verify', to: 'payments#verify'

  resources :events do
    resources :bookings
  end

  namespace :api do
    namespace :v1 do
      post "/signup", to: "auth#signup"
      post "/login", to: "auth#login"
      get "/auto_login", to: "auth#auto_login"

      resources :events, only: [:index, :show, :create]
      resources :bookings, only: [:index, :show, :create] do
      end
    end
  end
end