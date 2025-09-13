require 'rake'

def start_server
  ENV['SINATRA_ENV'] = ENV['RACK_ENV']
  require_relative 'app'
  Sinatra::Application.run!
end

# Basic tasks
task :default => :help

desc "Show help"
task :help do
  puts "Available tasks:"
  puts "  rake help              - Show this help"
  puts "  rake dev               - Start the Sinatra server in development mode"
  puts "  rake production        - Start the Sinatra server in production mode"
  puts "  rake console           - Start the console"
end

desc "Start the Sinatra server in production mode"
task :production do
  puts "Starting Sinatra server in production mode..."
  puts "Environment: PRODUCTION"
  puts "Logging: DISABLED"
  
  # Set environment variables for production
  ENV['RACK_ENV'] = 'production'

  start_server
end

desc "Start the Sinatra server in development mode"
task :dev do
  puts "Starting Sinatra server in development mode..."
  
  # Set environment variables for development
  ENV['RACK_ENV'] = 'development'
  
  start_server
end

desc "Start the console"
task :console do
  puts "Starting console..."
  system "ruby scripts/console.rb"
end

