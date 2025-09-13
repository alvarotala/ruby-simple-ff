#!/bin/bash

# Update the code
git pull

# Install dependencies
bundle install

# Define variables
RAILS_ENV="production"

PORT=5000

# Use variables in command
passenger stop -p "$PORT"
clear
RACK_ENV=production RAILS_ENV="$RAILS_ENV" \\
  passenger start -a 0.0.0.0 -p "$PORT" -e "$RAILS_ENV" --max-pool-size 25 -d

