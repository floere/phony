require 'spec_helper'

main = self

describe Phony::LocalSplitters::Regex do
  before do
    load 'spec_helper_extensions.rb'
    main.send :include, SpecHelperExtensions
  end

  describe 'instance_for' do
    it 'does not cache' do
      expect(described_class.instance_for({})).not_to equal(described_class.instance_for({}))
    end
  end

  describe 'split' do
    # Norway.
    let(:splitter) { described_class.instance_for(/^[489].*$/ => [3, 2, 3], :fallback => [2, 2, 2, 2]) }

    it 'splits a number correctly' do
      expect(splitter.split('21234567')).to eq %w[21 23 45 67]
    end

    it 'splits a number correctly' do
      expect(splitter.split('31234567')).to eq %w[31 23 45 67]
    end

    it 'splits a number correctly' do
      expect(splitter.split('41234567')).to eq %w[412 34 567]
    end

    it 'splits a number correctly' do
      expect(splitter.split('51234567')).to eq %w[51 23 45 67]
    end

    it 'splits a number correctly' do
      expect(splitter.split('61234567')).to eq %w[61 23 45 67]
    end

    it 'splits a number correctly' do
      expect(splitter.split('71234567')).to eq %w[71 23 45 67]
    end

    it 'splits a number correctly' do
      expect(splitter.split('81234567')).to eq %w[812 34 567]
    end

    it 'splits a number correctly' do
      expect(splitter.split('91234567')).to eq %w[912 34 567]
    end

    it 'puts the digits that do not fit into the format into an additional group' do
      expect(splitter.split('412345678')).to eq %w[412 34 567 8]
      expect(splitter.split('4123456789')).to eq %w[412 34 567 89]
    end

    it 'puts the digits that do not fit into the fallback into an additional group' do
      expect(splitter.split('212345678')).to eq %w[21 23 45 67 8]
    end

    it 'splits it fast' do
      expect(performance_of { splitter.split('21234567') }).to be < 0.00005
    end

    it 'splits it fast' do
      expect(performance_of { splitter.split('91234567') }).to be < 0.00004
    end
  end

  describe 'plausible?' do
    let(:number) { %w[123 456] }
    let(:result) { local_splitter.plausible?(number) }

    context 'with local splitter without mappings' do
      let(:local_splitter) { described_class.instance_for({}) }

      it 'returns false' do
        expect(result).to be_falsey
      end
    end

    context 'when mapping does not exist for a number' do
      let(:local_splitter) { described_class.instance_for(/\A5/ => [1, 2, 3]) }

      it 'returns false' do
        expect(result).to be_falsey
      end
    end

    context 'when mapping exists, but the length is greater' do
      let(:local_splitter) { described_class.instance_for(/\A123/ => [2, 2]) }

      it 'returns false' do
        expect(result).to be_falsey
      end
    end

    context 'when mapping exists, but the length is less' do
      let(:local_splitter) { described_class.instance_for(/\A123/ => [2, 2, 3]) }

      it 'returns false' do
        expect(result).to be_falsey
      end
    end

    context 'when mapping exists and the length is equal' do
      let(:local_splitter) { described_class.instance_for(/\A123/ => [2, 2, 2]) }

      it 'returns true' do
        expect(result).to be_truthy
      end
    end
  end
end
