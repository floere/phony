require 'open3'
require 'rbconfig'

describe 'Phony::Config' do
  describe 'load' do
    # NOTE: Phony::Config.load loads all files of Phony again, which would reset the coverage of the
    # examples that ran before. So each example uses a new Ruby, where Phony is not loaded yet.
    def split_after(config)
      lib = File.expand_path('../../lib', __dir__)
      script = "require 'phony/config'; #{config}; print Phony.split('15551115511').join(' ')"
      Open3.capture2e(RbConfig.ruby, '-I', lib, '-e', script).first
    end

    it 'does not fail when loading all' do
      expect(split_after('Phony::Config.load')).to include '1 555 111 5511'
    end

    it 'raises when a CC is used that has not been loaded.' do
      expect(split_after("Phony::Config.load('41')")).to include 'Phony::SplittingError'
    end

    it 'raises when a CC is used that has not been loaded.' do
      expect(split_after("Phony::Config.load(only: ['41'])")).to include 'Phony::SplittingError'
    end

    it 'raises when a CC is used that has not been loaded.' do
      expect(split_after("Phony::Config.load(except: ['1'])")).to include 'Phony::SplittingError'
    end

    it 'does not raise when a CC is used that has been loaded.' do
      expect(split_after("Phony::Config.load(except: ['41'])")).to include '1 555 111 5511'
    end
  end
end
