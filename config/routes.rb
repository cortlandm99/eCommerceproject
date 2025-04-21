Rails.application.routes.draw do
  get "checkout/cancel"
  get "checkout/success"
  get "checkout/index"
  get "checkout/show"
  get "products/index"
  get "products/show"
  get "categories/index"
  get "categories/show"
  root "products#index"
  get "about", to: "static_pages#about"
  get "contact", to: "static_pages#contact"

  resources :cart, only: [ :create, :destroy, :update ]

  scope "/checkout" do
    post "create", to: "checkout#create", as: "checkout_create"
    # get "success", to: "checkout#success", as: "checkout_success"
    # get "cancel", to: "checkout#cancel", as: "checkout_cancel"
  end

  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  resources :categories, only: :show
  resources :products, only: :show do
    collection do
      get "search_results"
    end
  end

  devise_for :customers
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
