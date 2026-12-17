# typed: strong

module Scalar
  module Models
    class ActiveDeployment < Scalar::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Scalar::ActiveDeployment, Scalar::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :domain

      sig { returns(Integer) }
      attr_accessor :published_at

      sig { returns(String) }
      attr_accessor :uid

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :search_for_agents_enabled

      sig { params(search_for_agents_enabled: T::Boolean).void }
      attr_writer :search_for_agents_enabled

      sig do
        params(
          domain: String,
          published_at: Integer,
          uid: String,
          search_for_agents_enabled: T::Boolean
        ).returns(T.attached_class)
      end
      def self.new(domain:, published_at:, uid:, search_for_agents_enabled: nil)
      end

      sig do
        override.returns(
          {
            domain: String,
            published_at: Integer,
            uid: String,
            search_for_agents_enabled: T::Boolean
          }
        )
      end
      def to_hash
      end
    end
  end
end
