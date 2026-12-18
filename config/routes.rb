Rails.application.routes.draw do
  get "reviews/create"
  get "reviews/update"
  get "reviews/destroy"

  devise_for :users

  namespace :admin do
  resources :products
  resources :orders, only: [ :index, :show, :update ]
end

  resources :products, only: [ :index, :show ] do
    resources :reviews, only: [ :create, :update, :destroy ]
  end

  resources :orders, only: [ :index, :show ]
  resources :wishlist_items, only: [ :index, :create, :destroy ]

  resource :cart, only: [ :show ], controller: "cart" do
    post "add/:product_id", action: :add, as: :add
    patch "update/:product_id", action: :update, as: :update
    delete "remove/:product_id", action: :remove, as: :remove
  end

  resource :checkout, only: [ :new, :create, :show ], controller: "checkout"

  # Stripe payment webhook
  post "webhooks/stripe", to: "webhooks/stripe#create"

  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker", to: "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest", to: "rails/pwa#manifest", as: :pwa_manifest
get "about", to: "store#about"
  root "store#index"
end
