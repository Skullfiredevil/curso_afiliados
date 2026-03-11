Rails.application.routes.draw do
  root "home#index"
  devise_for :users, controllers: {
    registrations: 'users/registrations'
  }
  
  get 'profile', to: 'users#show'
  
  namespace :instructor do
    get 'dashboard', to: 'dashboard#index'
    resources :courses, path: 'cursos' do
      resources :course_modules, path: 'modulos' do
        resources :lessons, path: 'aulas'
      end
    end
    resources :withdrawals, only: [:index, :show] do
      member do
        match :approve, via: [:patch, :post, :get]
        match :reject, via: [:patch, :post, :get]
        match :process, action: :process_withdrawal, via: [:patch, :post, :get]
      end
    end
  end
  
  namespace :aluno, path: 'aluno' do
    resources :courses, path: 'meus-cursos', only: [:index, :show] do
      resources :lessons, path: 'aulas', only: [:show] do
        member do
          post :complete
        end
        resources :reviews, only: [:create]
        resources :lesson_comments, only: [:create]
      end
    end
  end
  
  namespace :affiliate, path: 'afiliado' do
    get 'dashboard', to: 'dashboard#index'
    resources :links, only: [:index, :create] do
      member do
        post :track
      end
    end
    resources :sales, only: [:create]
    resources :withdrawals, only: [:index, :new, :create] do
      member do
        patch :approve
        patch :reject
      end
    end
  end
  
  resources :courses, path: 'cursos', only: [:index, :show] do
    resources :lessons, path: 'aulas', only: [:show]
    resources :enrollments, only: [:create]
    resources :purchases, only: [:new, :create]
    post :refund, to: 'purchases#refund'
  end
  
  namespace :admin do
    get 'dashboard', to: 'dashboard#index'
    resources :users, only: [:index, :show, :edit, :update, :destroy]
    resources :courses, only: [:index, :show, :edit, :update, :destroy]
    resources :coupons, only: [:index, :show, :new, :create, :edit, :update, :destroy]
    resources :withdrawals, only: [:index, :show] do
      member do
        match :approve, via: [:patch, :post, :get]
        match :reject, via: [:patch, :post, :get]
      end
    end
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
