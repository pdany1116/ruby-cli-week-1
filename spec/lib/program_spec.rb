# frozen_string_literal: true

require './lib/program'

RSpec.describe 'Program' do
  describe '#execute' do
    subject(:execute) { Program.new(client).execute(args) }

    let(:args) { %w[show ice_cube] }
    let(:client) { instance_double(RubyGemsApiClient) }

    before do
      allow(client).to receive(:gem) {
        GemData.new('ice_cube',
                    <<-TEXT
                        ice_cube is a recurring date library for Ruby.#{'  '}
                        It allows for quick, programatic expansion of recurring date rules.
                    TEXT
                   )
      }
    end

    it 'returns 0 exit code' do
      expect(execute.exit_code).to eq(0)
    end

    it 'returns gem name when command show' do
      expect(execute.gem_name).to eq('ice_cube')
    end

    it 'returns gem info when command show' do
      expect(execute.gem_info).to eq(<<-TEXT
                        ice_cube is a recurring date library for Ruby.#{'  '}
                        It allows for quick, programatic expansion of recurring date rules.
      TEXT
                                    )
    end
  end
end
