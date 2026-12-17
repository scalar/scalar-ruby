# typed: strong

module Scalar
  module Models
    class SdkBuildResponse < Scalar::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Scalar::Models::SdkBuildResponse, Scalar::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :build_uid

      sig { returns(String) }
      attr_accessor :version

      sig do
        params(build_uid: String, version: String).returns(T.attached_class)
      end
      def self.new(build_uid:, version:)
      end

      sig { override.returns({ build_uid: String, version: String }) }
      def to_hash
      end
    end
  end
end
