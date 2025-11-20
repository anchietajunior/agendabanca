Rails.application.routes.draw do
  resources :availabilities do
    collection do
      get :calendar
      post :create_from_calendar
    end
  end
  resources :defenses do
    member do
      get :add_committee_member
      post :add_committee_member, action: :create_committee_member_association
      delete :remove_committee_member
    end
  end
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
  resources :users
  resource :session
  resources :passwords, param: :token
  get "up" => "rails/health#show", as: :rails_health_check
  root "pages#dashboard"
end
