#!/usr/bin/env ruby
require_relative '../core/setup'

# Start an IRB session
require 'irb'
ARGV.clear # avoid IRB treating script arguments as files to load
IRB.start