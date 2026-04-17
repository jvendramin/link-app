Rails.application.routes.draw do
  root to: "links#index"
  resources :links do
    member do
      post :favorite
      delete :unfavorite
  end
end
end
