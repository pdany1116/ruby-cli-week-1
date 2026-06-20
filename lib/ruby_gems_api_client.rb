# frozen_string_literal: true

require './lib/gem_data'

class RubyGemsApiClient
  def initialize(http_client)
    @http_client = http_client
  end

  def gem(gem_name)
    response = @http_client.get("https://rubygems.org/api/v1/gems/#{gem_name}.json")
    json_response = JSON.parse(response.body)

    GemData.new(json_response['name'], json_response['info'])
  end
end
