require 'faraday'
require './lib/program_result'

class Program
  def execute(args)
    gem_name = args[1]

    response = Faraday.get("https://rubygems.org/api/v1/gems/#{gem_name}.json")
    json_response = JSON.parse(response.body)

    exit_code = 0
    ProgramResult.new(json_response["name"], json_response["info"], exit_code)
  end
end