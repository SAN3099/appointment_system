Rails.application.routes.draw do
  
  if Rails.env.development?
    mount GraphiQL::Rails::Engine, at: "/graphiql", graphql_path: "/graphql"
  end
  post "/graphql", to: "graphql#execute"
  devise_for :users
 
  resources :patients
  resources :doctors
  resources :doctors do
    resources :availabilities, only: [:index, :create]
  end

  resources :appointments

  resources :records, only: [:index, :create]
  
  get "/doctors/:doctor_id/slots", to: "slots#index"

  post "/appointments/:appointment_id/remind", to: "reminders#create"
end
