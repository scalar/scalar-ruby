# frozen_string_literal: true

module Scalar
  module Internal
    module Type
      # @api private
      #
      module Union
        include Scalar::Internal::Type::Converter
        include Scalar::Internal::Util::SorbetRuntimeSupport

        # All of the specified variants for this union.
        #
        # @return [Array<Object>]
        def variants = derefed_variants.map { _2 }

        # rubocop:disable Style/CaseEquality

        # @api public
        #
        # @param other [Object]
        #
        # @return [Boolean]
        def ===(other)
          known_variants.any? { |_, variant_fn| variant_fn.call === other }
        end

        # @api public
        #
        # @param other [Object]
        #
        # @return [Boolean]
        def ==(other)
          Scalar::Internal::Type::Union === other &&
            other.derefed_variants == derefed_variants
        end

        # @api public
        #
        # @return [Integer]
        def hash = variants.hash

        # @api private
        #
        # Tries to efficiently coerce the given value to one of the known variants.
        #
        # If the value cannot match any of the known variants, the coercion is considered
        # non-viable and returns the original value.
        #
        # @param value [Object]
        #
        # @param state [Hash{Symbol=>Object}] .
        #
        #   @option state [Boolean] :translate_names
        #
        #   @option state [Boolean] :strictness
        #
        #   @option state [Hash{Symbol=>Object}] :exactness
        #
        #   @option state [Class<StandardError>] :error
        #
        #   @option state [Integer] :branched
        #
        # @return [Object]
        def coerce(value, state:)
          # Even discriminator-selected variants return through ensure below.
          strictness = state.fetch(:strictness)
          if (target = resolve_variant(value))
            return Scalar::Internal::Type::Converter.coerce(target, value, state: state)
          end

          exactness = state.fetch(:exactness)
          # An error already recorded when the union starts (an earlier element of the same array or
          # map) is not this union's to clear: it is kept whichever arm is returned.
          prior = state[:error]

          alternatives = []
          # `known_variants` is an array of `[key, variant_fn, meta]` triples, not a hash.
          # rubocop:disable-next Style/HashEachMethods
          known_variants.each do |_, variant_fn|
            target = variant_fn.call
            exact = state[:exactness] = { yes: 0, no: 0, maybe: 0 }
            state[:branched] += 1
            # Each arm starts without an error and the chosen arm's own is restored below: one a
            # rejected arm left would otherwise ride along with the arm that is returned, and make its
            # model attribute raise on read although it decoded.
            state[:error] = nil

            coerced =
              Scalar::Internal::Type::Converter.coerce(target, value, state: state)
            yes, no, maybe = exact.values
            if (no + maybe).zero? || (!strictness && yes.positive?)
              exact.each { exactness[_1] += _2 }
              state[:exactness] = exactness
              state[:error] ||= prior
              return coerced
            elsif maybe.positive?
              alternatives << [[-yes, -maybe, no], exact, coerced, state[:error]]
            end
          end

          case alternatives.sort_by!(&:first)
          in []
            exactness[:no] += 1
            state[:error] = ArgumentError.new("no matching variant for #{value.inspect}")
            value
          in [[_, exact, coerced, error], *]
            exact.each { exactness[_1] += _2 }
            state[:error] = error || prior
            coerced
          end.tap { state[:exactness] = exactness }
        ensure
          state[:strictness] = strictness
        end

        # @api private
        #
        # @param value [Object]
        #
        # @param state [Hash{Symbol=>Object}] .
        #
        #   @option state [Boolean] :can_retry
        #
        # @return [Object]
        def dump(value, state:)
          # `Converter` is this module's lexical sibling, the same constant as the full path. Written
          # short so the lines below keep their width whatever the gem's module name, which the
          # format pass would otherwise wrap.
          if (target = resolve_variant(value))
            return Converter.dump(target, value, state: state)
          end

          known_variants.each do
            target = _2.call
            return Converter.dump(target, value, state: state) if target === value
          end

          super
        end

        # @api private
        #
        # @return [Object]
        def to_sorbet_type
          types =
            variants
            .map { Scalar::Internal::Util::SorbetRuntimeSupport.to_sorbet_type(_1) }
            .uniq
          case types
          in []
            T.noreturn
          in [type]
            type
          else
            T.any(*types)
          end
        end

        # rubocop:enable Style/CaseEquality

        # @api private
        #
        # @param depth [Integer]
        #
        # @return [String]
        def inspect(depth: 0)
          return is_a?(Module) ? super() : self.class.name if depth.positive?

          members =
            variants.map do
              Scalar::Internal::Type::Converter.inspect(_1, depth: depth.succ)
            end
          prefix = is_a?(Module) ? name : self.class.name

          "#{prefix}[#{members.join(" | ")}]"
        end

        protected

        # @api private
        #
        # @return [Array<Array(Symbol, Object, Hash{Symbol=>Object})>]
        def derefed_variants
          known_variants.map { |key, variant_fn, meta| [key, variant_fn.call, meta] }
        end

        private

        # @api private
        #
        # All of the specified variant info for this union.
        #
        # @return [Array<Array(Symbol, Proc, Hash{Symbol=>Object})>]
        def known_variants = (@known_variants ||= [])

        # @api private
        #
        # @param property [Symbol]
        def discriminator(property)
          case property
          in Symbol
            @discriminator = property
          end
        end

        # @api private
        #
        # @param key [Symbol, Hash{Symbol=>Object}, Proc, Scalar::Internal::Type::Converter, Class]
        #
        # @param spec [Hash{Symbol=>Object}, Proc, Scalar::Internal::Type::Converter, Class] .
        #
        #   @option spec [NilClass, TrueClass, FalseClass, Integer, Float, Symbol] :const
        #
        #   @option spec [Proc] :enum
        #
        #   @option spec [Proc] :union
        #
        #   @option spec [Boolean] :"nil?"
        def variant(key, spec = nil)
          meta = Scalar::Internal::Type::Converter.meta_info(nil, spec)
          variant_info =
            case key
            in Symbol
              [key, Scalar::Internal::Type::Converter.type_info(spec), meta]
            in Proc | Scalar::Internal::Type::Converter | Class | Hash
              [nil, Scalar::Internal::Type::Converter.type_info(key), meta]
            end

          known_variants << variant_info
        end

        # @api private
        #
        # @param value [Object]
        #
        # @return [Scalar::Internal::Type::Converter, Class, nil]
        def resolve_variant(value)
          case [@discriminator, value]
          in [_, Scalar::Internal::Type::BaseModel]
            value.class
          in [Symbol, Hash]
            key =
              value.fetch(@discriminator) do
                value.fetch(@discriminator.to_s) { discriminator_by_attribute(value) }
              end

            return nil if key == Scalar::Internal::OMIT

            key = key.to_sym if key.is_a?(String)
            _, found = known_variants.find { |k,| k == key }
            found&.call
          else
            nil
          end
        end

        # @api private
        #
        # The tag of a hash keyed by Ruby attribute names rather than wire names. The discriminator
        # is declared by its wire name, which is how a decoded response spells it, but a request
        # hash spells an escaped one the way its model declares the attribute (`do_:` for `do`).
        #
        # @param value [Hash]
        #
        # @return [Object]
        def discriminator_by_attribute(value)
          # `known_variants` is an array of `[key, variant_fn, meta]` triples, not a hash.
          # rubocop:disable-next Style/HashEachMethods
          known_variants.each do |_, variant_fn|
            variant = variant_fn.call
            next unless variant.is_a?(Class)
            next unless variant <= Scalar::Internal::Type::BaseModel

            name, = variant.known_fields.find { |_, field| field[:api_name] == @discriminator }
            next if name.nil? || name == @discriminator

            found = value.fetch(name) { value.fetch(name.to_s, Scalar::Internal::OMIT) }
            return found unless found == Scalar::Internal::OMIT
          end
          Scalar::Internal::OMIT
        end
      end
    end
  end
end
