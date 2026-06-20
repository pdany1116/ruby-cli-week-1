#!/opt/homebrew/opt/ruby/bin/ruby
# frozen_string_literal: true

require './lib/program'

result = Program.new.execute(ARGV)

puts result.gem_name
puts result.gem_info

exit result.exit_code
