Rails.application.routes.draw do
  resources :level_ones, only: %i[index] do
    collection do
      get :example_1, path: "example_1/(:id)", as: :example_1
      post :example_2
    end
  end

  resources :level_twos, only: %i[index] do
    collection do
      post :example_1
      post :example_2
    end  end

  resources :level_threes, only: %i[index] do
    collection do
      post :example_1
      post :example_2
    end
  end
  resources :level_fours, only: %i[index create]
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  direct(:turbo_rails_gem)   { "https://github.com/hotwired/turbo-rails" }
  direct(:campfire)          { "https://github.com/basecamp/once-campfire" }
  direct(:hotwire)           { "https://hotwired.dev/" }
  direct(:turbo_handbook)    { "https://turbo.hotwired.dev/handbook/introduction" }
  direct(:stimulus_handbook) { "https://stimulus.hotwired.dev/handbook/origin" }


  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "pages#home"
end
