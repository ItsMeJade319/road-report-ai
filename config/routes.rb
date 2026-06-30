Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :reports, only: [ :index, :new, :create ]

  get    "chat",  to: "chat#show",  as: :chat
  post   "chat",  to: "chat#ask"
  delete "chat",  to: "chat#clear"

  root "chat#show"
end
