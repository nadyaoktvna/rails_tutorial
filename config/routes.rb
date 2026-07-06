Rails.application.routes.draw do
  root "static_pages#home"
  get  "/about", to: "static_pages#about"

  get    "/signup", to: "users#new"
  get    "/login",  to: "sessions#new"
  post   "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  resources :users do
    member do
      get :following
      get :followers
    end
  end

  resources :relationships,       only: [:create, :destroy]
  resources :account_activations, only: [:edit]
  resources :password_resets,     only: [:new, :create, :edit, :update]
  resources :microposts do
    resources :comments
  end
  resources :likes, only: [:create, :destroy]
  
  get "up" => "rails/health#show", as: :rails_health_check

end
