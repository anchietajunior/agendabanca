Rails.application.routes.draw do
  resources :availabilities
  resources :defenses
  resources :theses do
    member do
      get :add_student
      post :add_student, action: :create_student_association
      delete :remove_student
    end
  end
  get "pages/dashboard"
  get "pages/agenda"
  resources :students
  resource :session
  resources :passwords, param: :token
  get "up" => "rails/health#show", as: :rails_health_check
  root "pages#dashboard"
end
