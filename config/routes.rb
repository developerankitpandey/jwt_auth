Rails.application.routes.draw do

  post '/register', to: 'auth#register'
  post '/login', to: 'auth#login'

  resources :posts do 
    resources :comments, only: [:index, :create]
  end 
end

