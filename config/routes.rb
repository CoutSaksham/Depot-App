Rails.application.routes.draw do

  constraints NonFirefoxConstraint.new do
    resources :addresses
    resources :categories do
      member do
        get :books, to: "categories#books", constraints: { id: /\d+/ }
      end
    end

    get "/categories/:id/books", to: redirect("/")
    # get "admin" => "admin#index"
    namespace :admin do
      get "reports", to: "index"
      get "categories", to: "categories"
    end
    controller :sessions do
      get "login" => :new
      post "login" => :create
      delete "logout" => :destroy
    end
    get "sessions/new"
    get "sessions/create"
    get "sessions/destroy"
    
    resources :users, only: [] do
      get :orders, on: :collection
      get :line_items, on: :collection
    end
    resources :users

    get "/my-orders", to: "users#orders"
    get "/my-items", to: "users#line_items"

    resources :support_requests, only: %i[ index update ]

    scope "(:locale)" do
      resources :orders
      resources :line_items do
        member do
          patch :update_quantity
        end
      end

      resources :carts do
        member do
          patch :empty
        end
      end

      resources :products, path: "books"
    end
  end

  root "store#index", as: "store_index"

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
