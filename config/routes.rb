
Rails.application.routes.draw do
  devise_for :users

  resources :products, only: [:index, :show]

  resources :wishlist_items, only: [:index, :create, :destroy]

  resource :cart, only: [:show], controller: "cart" do
    post "add/:product_id", action: :add, as: :add
    patch "update/:product_id", action: :update, as: :update
    delete "remove/:product_id", action: :remove, as: :remove
  end

  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  root "store#index"
end
