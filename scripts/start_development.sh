#!/bin/bash

# Define variables
RAILS_ENV="development"


PORT=5001

# Use variables in command
passenger stop -p "$PORT"
clear
RACK_ENV=production RAILS_ENV="$RAILS_ENV" \
  SECRET_KEY_BASE="$SECRET_KEY_BASE" \
  passenger start -a 0.0.0.0 -p "$PORT" -e "$RAILS_ENV" --max-pool-size 5

