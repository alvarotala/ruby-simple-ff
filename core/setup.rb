#!/usr/bin/env ruby

# Load Bundler environment based on the Gemfile so all project gems are available
require 'bundler/setup'

require 'fileutils'
require 'colorize'
require "sinatra/json"
require "securerandom"

# Ensure project root is added to the load path
$LOAD_PATH.unshift(File.expand_path('..', __dir__))

# require 'active_support/core_ext/string'
require 'active_support/all'


# Load environment variables from .env if present
env_path = File.expand_path('../.env', __dir__)
if File.exist?(env_path)
  require 'dotenv'
  Dotenv.load(env_path)
end



module Helpers
  
end

# Require all helper modules in the helpers/ directory and include them in the IRB context
Dir[File.join(File.expand_path(__dir__), 'helpers', '*.rb')].each do |helper_file|
  require helper_file
  # Try to include the corresponding module if it exists
  mod_name = File.basename(helper_file, '.rb').capitalize
  begin
    include Object.const_get("Helpers::#{mod_name}")
  rescue NameError
    # If the module is not defined as expected, skip including
  end
end


DEFAULT_LOG_PATH = File.expand_path('../.dev.log', __dir__)

# custom constants


# -----

