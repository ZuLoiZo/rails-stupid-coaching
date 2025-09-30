Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  get "ask", to: "questions#ask"
  post "answer", to: "questions#answer"
  get "show_answer", to: "questions#show_answer"
  root "questions#ask"
end
