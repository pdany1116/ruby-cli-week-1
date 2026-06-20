# frozen_string_literal: true

require 'faraday'
require './lib/program_result'

class Program
  def initialize(client)
    @client = client
  end

  def execute(args)
    gem_name = args[1]

    gem_data = @client.gem(gem_name)

    exit_code = 0
    ProgramResult.new(gem_data.name, gem_data.info, exit_code)
  end
end
