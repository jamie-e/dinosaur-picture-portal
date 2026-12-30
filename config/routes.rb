Rails.application.routes.draw do
  devise_for :users
  get "up" => "rails/health#show", as: :rails_health_check

  root "public/home#show"

  namespace :admin do
    resource :dashboard, only: %i[show]
    resources :pictures, only: %i[index new create edit update] do
      member do
        patch :toggle_active
        patch :toggle_public
      end
    end
    resources :species, only: %i[index new create edit update] do
      member do
        patch :toggle_active
      end
    end
    resources :users, only: %i[index new create edit update] do
      member do
        patch :toggle_active
      end
    end
  end

  namespace :public, path: "" do
    resource :home, only: %i[show]
    resource :gallery, only: %i[show], controller: "gallery"
  end
end
