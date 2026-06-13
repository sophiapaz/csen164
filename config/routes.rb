Rails.application.routes.draw do
  resources :orders
  get "task/add"
  get "task/delete"
  resources :cartitems
  resources :carts
  get "shopper/index"
  resources :products

  get "/", to: "shopper#index", as: "shopper" #shopper url
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  #for the user sessions
  #display login form
  get "login", to: "sessions#new"
  #processes the login form when submitted
  post "login", to: "sessions#create"
  #action that logs users out
  get "logout", to: "sessions#destroy"

  #for signing up
  get "signup", to: "users#new"
  post "signup", to: "users#create"

  #wishlist
  get "/wishlist", to: "favorites#index"
  post "/favorites", to: "favorites#create"
  delete "/favorites/:id", to: "favorites#destroy", as: :favorite

  #delete cartitems from the cart
  get "/cartitems/:id/delete", to: "cartitems#destroy", as: :delete_cartitem
end
