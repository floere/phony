require 'spec_helper'

describe Phony::DSL do
  let(:dsl) { described_class.new }

  it 'has a todo' do
    result = nil

    Phony.define do
      result = todo.split('123456789012345')
    end

    expect(result).to eq [nil, false, '123456789012345']
  end

  describe 'invalid_ndcs' do
    it 'returns the options country takes' do
      expect(dsl.invalid_ndcs('911')).to eq(invalid_ndcs: /911/)
      expect(dsl.invalid_ndcs(/[0-1]\d{2}/, '911')).to eq(invalid_ndcs: Regexp.union(/[0-1]\d{2}/, '911'))
    end

    it 'marks those NDCs implausible' do
      country = dsl.fixed(3, zero: false) >> dsl.split(3, 4)
      country.with '1', dsl.invalid_ndcs('911')
      expect(country.plausible?('9115551234')).to be(false)
      expect(country.plausible?('4155551234')).to be(true)
    end
  end

  describe 'match' do
    it 'checks for ( in regex' do
      expect {
 dsl.match(/123/) }.to raise_error('Regexp /123/ needs a group in it that defines which digits belong to the NDC.')
    end

    it 'returns a Phony::NationalSplitters::Regex' do
      expect(dsl.match(/(123)/).class.name).to eq Phony::NationalSplitters::Regex.name
    end
  end
end
