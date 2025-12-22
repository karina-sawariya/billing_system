Rails.application.routes.draw do
  root "bills#new"
  resources :bills
  resources :customers do
    resources :bills, only: [:index]
  end

  resources :denominations, only: [:index]
end
