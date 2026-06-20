# frozen_string_literal: true

require './lib/ruby_gems_api_client'
require 'faraday'

RSpec.describe 'RubyGemsApiClient' do
  describe '#gem' do
    subject(:gem) { RubyGemsApiClient.new(http_client).gem('ice_cube') }

    let(:http_client) { class_double(Faraday) }
    let(:mock_response) { MockResponse.new(File.read('spec/fixtures/ice_cube_gem.json')) }

    before do
      allow(http_client).to receive(:get) { mock_response }
    end

    it 'returns gem name about the provided gem name' do
      expect(gem.name).to eq('ice_cube')
    end

    it 'returns gem info about the provided gem name' do
      expect(gem.info).to eq(<<~TEXT.gsub("\n", '')
        ice_cube is a recurring date library for Ruby.#{'  '}
        It allows for quick, programatic expansion of recurring date rules.
      TEXT
                            )
    end
  end
end
