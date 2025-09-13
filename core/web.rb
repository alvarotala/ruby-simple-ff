## Web Routes ##
set :views, 'core/views'

get '/' do
  erb :home
end

# 404 Not Found route
not_found do
  status 404
  erb :'404'
end
