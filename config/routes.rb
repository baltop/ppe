Rails.application.routes.draw do
  root "posts#index"

  resources :posts do
    collection do
      get :passcode
      post :verify_passcode
    end
    member do
      delete :delete_image
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
