require_relative 'core/setup'

require 'sinatra'
require 'sinatra/namespace'
require 'httparty'
require 'json'

# Server configuration - listen on all interfaces
set :bind, '0.0.0.0'
set :port, 4567
set :static_cache_control, [:public, max_age: 86400] # 1 day

# Development configuration
configure :development do
  set :logging, true
  set :dump_errors, true
  set :show_exceptions, true
  
  # Enable auto-reload for development
  require 'sinatra/reloader'
  register Sinatra::Reloader
  
  puts "Running in DEVELOPMENT mode"
end

# Production configuration
configure :production do
  # Disable logging in production
  set :logging, false
  set :dump_errors, false
  set :show_exceptions, false
  
  # Enable production optimizations
  set :static, true
  
  puts "Running in PRODUCTION mode"
end

# Session configuration
enable :sessions
set :session_secret, ENV['SESSION_SECRET'] || SecureRandom.hex(64)
set :session_cookie_name, 'session'

require 'core/api'
require 'core/web'
require 'core/oauth'

# Start the server if this file is run directly
if __FILE__ == $0
  Sinatra::Application.run!
end
