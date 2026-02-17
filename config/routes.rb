Rails.application.routes.draw do
  post   '/register', to: 'auth#register'
  post   '/login', to: 'auth#login'
  delete '/logout', to: 'auth#logout'

  get    '/tasks', to: 'tasks#index' 
  get    '/tasks/:id', to: 'tasks#show'  
  post   '/tasks', to: 'tasks#create'  
  put    '/tasks/:id', to: 'tasks#update'
  delete '/tasks/:id', to: 'tasks#destroy'

end
