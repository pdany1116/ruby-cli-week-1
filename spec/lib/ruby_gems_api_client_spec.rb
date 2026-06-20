require './lib/ruby_gems_api_client'
require 'faraday'

RSpec.describe 'RubyGemsApiClient' do
  describe '#gem' do
    subject { RubyGemsApiClient.new(http_client).gem('ice_cube') }
    let(:http_client) { double(Faraday) }

    it 'returns gem information about the provided gem name' do
      allow(http_client).to receive(:get) { MockResponse.new '{"name":"ice_cube","downloads":86366100,"version":"0.17.0","version_created_at":"2024-07-18T22:42:24.819Z","version_downloads":12093717,"platform":"ruby","authors":"John Crepezzi","info":"ice_cube is a recurring date library for Ruby.  It allows for quick, programatic expansion of recurring date rules.","licenses":["MIT"],"metadata":{"wiki_uri":"https://github.com/ice-cube-ruby/ice_cube/wiki","changelog_uri":"https://github.com/ice-cube-ruby/ice_cube/blob/master/CHANGELOG.md"},"yanked":false,"sha":"32deb45dda4b4acc53505c2f581f6d32b5afc04d29b9004769944a0df5a5fcbe","spec_sha":"35127b2a5433f00a9ef4694340a66fb5c42e37565aea40920834ad6208f92038","project_uri":"https://rubygems.org/gems/ice_cube","gem_uri":"https://rubygems.org/gems/ice_cube-0.17.0.gem","homepage_uri":"http://seejohnrun.github.com/ice_cube/","wiki_uri":"https://github.com/ice-cube-ruby/ice_cube/wiki","documentation_uri":null,"mailing_list_uri":null,"source_code_uri":null,"bug_tracker_uri":null,"changelog_uri":"https://github.com/ice-cube-ruby/ice_cube/blob/master/CHANGELOG.md","funding_uri":null,"dependencies":{"development":[{"name":"rake","requirements":">= 0"},{"name":"rspec","requirements":"> 3"},{"name":"standard","requirements":">= 0"}],"runtime":[]}}' }

      gem = subject

      expect(gem.name).to eq('ice_cube')
      expect(gem.info).to eq('ice_cube is a recurring date library for Ruby.  It allows for quick, programatic expansion of recurring date rules.')
    end
  end
end
