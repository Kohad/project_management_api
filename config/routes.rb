Rails.application.routes.draw do
  devise_for :users, defaults: { format: :json }, controllers: {
    sessions: 'users/sessions'
  }

  devise_scope :user do
    post '/login', to: 'users/sessions#create'
    delete '/logout', to: 'users/sessions#destroy'
  end

  resources :projects, only: [:index]
  resources :tasks, only: [:index, :create]
end
