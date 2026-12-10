Rails.application.routes.draw do
  devise_for :users
  get "up" => "rails/health#show", as: :rails_health_check

  root "public/home#show"

  namespace :admin do
    resources :pictures, only: %i[index new create edit update]
    resources :species, only: %i[index new create edit update]
    resources :users, only: %i[index new create edit update]
  end

  namespace :public, path: "" do
    resource :home, only: %i[show]
    resource :gallery, only: %i[show], controller: "gallery"
  end
end
