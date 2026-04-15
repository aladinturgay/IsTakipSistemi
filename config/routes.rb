Rails.application.routes.draw do
  get "dashboard/index"
  devise_for :users
  
  root "dashboard#index"

  resources :projects do
    resources :tasks, only: [:create, :destroy] do
      member do
        # Bu satır, her bir görev için özel bir 'toggle' (durum değiştirme) adresi oluşturur
        patch :toggle
      end
    end
  end
end