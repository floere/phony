# frozen_string_literal: true

module Phony
  module NationalSplitters
    class Variable < Fixed
      def initialize(fallback, ndcs, options = {})
        super(fallback, options)
        @ndcs = optimize ndcs
      end

      # Takes a national number and splits it into ndc and rest.
      #
      def split(national_number)
        # Try for all possible mapped.
        #
        ndcs = @lookup_ndcs ||= lookup_ndcs
        i = @mapped_ndc_min_length
        while i <= @mapped_ndc_max_length
          ndcs_of_size_i = ndcs[i]
          presumed_code = i.zero? ? '' : national_number.slice(0, i)
          unless ndcs_of_size_i && !ndcs_of_size_i.include?(presumed_code)
            return [@zero, presumed_code,
                    national_number.slice(i, national_number.size) || national_number.slice(national_number.size, 0)]
          end

          i += 1
        end

        # Not found.
        #
        super(national_number.dup)
      end

      # A valid length.
      #
      def length
        (@mapped_ndc_min_length..@mapped_ndc_max_length)
      end

      private

      # The ndcs of each length, in a Hash if there are two or more, as
      # Hash#include? finds a code faster than Array#include? then.
      # Built on the first split, so that loading Phony does not get slower.
      #
      def lookup_ndcs
        @ndcs.transform_values { |codes| codes.size > 1 ? codes.to_h { |code| [code, true] } : codes }
      end

      # Optimizes and restructures the given ndcs array.
      #
      def optimize(ndc_ary)
        ndcs = {}
        ndc_ary.each do |ndc|
          ndcs[ndc.length] ||= []
          ndcs[ndc.length] << ndc
        end
        keys = ndcs.keys
        @mapped_ndc_min_length = keys.min # || 1
        @mapped_ndc_max_length = keys.max
        ndcs
      end
    end
  end
end
