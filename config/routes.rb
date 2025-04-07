Rails.application.routes.draw do
  root "articles#index"

  resources :articles do
    resources :comments
    get 'all_comments', on: :member
  end
end
