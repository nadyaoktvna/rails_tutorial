Rails.application.routes.draw do
  get "comments/create"
  get "comments/destroy"
  get "likes/create"
  get "likes/destroy"
  get "password_resets/new"
  get "password_resets/edit"

  root "static_pages#home"
  get "/about", to: "static_pages#about"

  get '/signup', to: 'users#new'
  get    "/login",  to: "sessions#new"
  post   "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  resources :users do
    member do
      get :following
      get :followers
    end
  end

  resources :relationships, only: [:create, :destroy]
  resources :account_activations, only: [:edit]
  resources :password_resets,     only: [:new, :create, :edit, :update]
  resources :microposts do
    resources :comments, only: [:create, :edit, :update, :destroy, :show]
  end
  resources :likes, only: [:create, :destroy]
  
  get "up" => "rails/health#show", as: :rails_health_check

end
