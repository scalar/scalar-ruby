# typed: strong

module Scalar
  module Models
    class SdkListResponse < Scalar::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Scalar::Models::SdkListResponse, Scalar::Internal::AnyHash)
        end

      sig { returns(T::Array[Scalar::Sdk]) }
      attr_accessor :data

      sig { returns(T::Boolean) }
      attr_accessor :has_more

      # Send as `cursor` to get the next page. Null when this is the last page.
      sig { returns(T.nilable(String)) }
      attr_accessor :next_cursor

      sig do
        params(
          data: T::Array[Scalar::Sdk::OrHash],
          has_more: T::Boolean,
          next_cursor: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        data:,
        has_more:,
        # Send as `cursor` to get the next page. Null when this is the last page.
        next_cursor:
      )
      end

      sig do
        override.returns(
          {
            data: T::Array[Scalar::Sdk],
            has_more: T::Boolean,
            next_cursor: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end
