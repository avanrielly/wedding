Rails.application.routes.draw do
  # Render's health check: 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check

  get :story, to: "home#story"
  get :altitude, to: "home#altitude"
  get :wedding, to: "home#wedding"
  get :registry, to: "home#registry"
  get :weekend, to: "home#weekend"

  resources :invites, only: %i[index edit update] do
    collection do
      get :import
      post :batch
      get :results
    end
  end

  root "home#index"
end
