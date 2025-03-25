Rails.application.routes.draw do

  root 'sessions#new'

  get '/login', to: 'sessions#new'
  post '/login', to: 'sessions#create'
  delete '/logout', to: 'sessions#destroy'

  get '/dashboard/admin', to: 'dashboards#admin', as: :admin_dashboard
  get '/dashboard/employee', to: 'dashboards#employee', as: :employee_dashboard

  resources :employees do
    resources :payslips, only: [:index, :show]  
    member do
      get :change_password   
      patch :update_password
    end
  end
  resources :users do
    member do
      get :change_password
      patch :update_password
    end
  end
  resources :payslips do
    member do
      get :download_pdf
    end
  end
  

  require 'sidekiq/web'
    mount Sidekiq::Web => '/sidekiq'
end
