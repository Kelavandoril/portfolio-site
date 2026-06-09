Rails.application.routes.draw do
  namespace :admin do
      resources :projects
      resources :sessions
      resources :users

      root to: "projects#index"
    end
  resource :session
  resources :passwords, param: :token

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  root to: "welcome#index"
  resources :projects
  get "/about" => "about#info", as: :about_info
  get 'contact/new', to: 'contact#new', as: 'new_contact'
  post 'contact', to: 'contact#create', as: 'contacts'

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
