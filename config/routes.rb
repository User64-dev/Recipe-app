Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # Make the recipes index page the root of the application
  root "recipes#index" # Add or modify this line

  # Add the RESTful routes for recipes if not already present
  resources :recipes

  # Defines the root path route ("/")
  # root "posts#index" # You can comment out or remove the default root if it exists
end