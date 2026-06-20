require './lib/program'

RSpec.describe 'Program' do
  describe '#execute' do
    subject { Program.new(client).execute(args) }

    let(:args) { ['show', 'ice_cube'] }
    let(:client) { double(RubyGemsApiClient) }

    before do
      allow(client).to receive(:gem) { GemData.new('ice_cube', 'ice_cube is a recurring date library for Ruby.  It allows for quick, programatic expansion of recurring date rules.') }
    end

    it 'returns 0 exit code' do
      result = subject

      expect(result.exit_code).to eq(0)
    end

    it 'returns gem name when command show' do
      result = subject

      expect(result.gem_name).to eq('ice_cube')
    end

    it 'returns gem info when command show' do
      result = subject

      expect(result.gem_info).to eq('ice_cube is a recurring date library for Ruby.  It allows for quick, programatic expansion of recurring date rules.')
    end
  end
end
