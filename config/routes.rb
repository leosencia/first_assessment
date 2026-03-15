Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "static_pages#home"
  get  "help",    to: "static_pages#help"
  get  "about",   to: "static_pages#about"
  get  "contact", to: "static_pages#contact"
  get  "signup",  to: "users#new"
  get  "login",   to: "sessions#new"
  post "login",   to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  resources :users
  resources :doctors, only: [:index]
  resources :appointments, only: [:index, :new, :create, :show, :destroy]

  namespace :admin do
    get "/", to: "dashboard#index"
    resources :doctors do
      resources :schedules, only: [:new, :create, :edit, :update, :destroy]
    end
    resources :appointments, only: [:index, :show, :edit, :update, :destroy]
  end
end
