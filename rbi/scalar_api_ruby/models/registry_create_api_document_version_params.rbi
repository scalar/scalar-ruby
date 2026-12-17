# typed: strong

module Scalar
  module Models
    class RegistryCreateAPIDocumentVersionParams < Scalar::Internal::Type::BaseModel
      extend Scalar::Internal::Type::RequestParameters::Converter
      include Scalar::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Scalar::RegistryCreateAPIDocumentVersionParams,
            Scalar::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :namespace

      sig { returns(String) }
      attr_accessor :slug

      sig { returns(String) }
      attr_accessor :document

      sig { returns(String) }
      attr_accessor :version

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :force

      sig { params(force: T::Boolean).void }
      attr_writer :force

      # Make this the current version of the document or, for a tagged version such as
      # `1.0.0-beta`, of that tag only. Defaults to true; send false to add the version
      # without making it current. Either way, linked SDKs build a new untagged version,
      # and those builds can become current and sync to their repositories.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :is_current

      sig { params(is_current: T::Boolean).void }
      attr_writer :is_current

      sig do
        params(
          namespace: String,
          slug: String,
          document: String,
          version: String,
          force: T::Boolean,
          is_current: T::Boolean,
          request_options: Scalar::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        namespace:,
        slug:,
        document:,
        version:,
        force: nil,
        # Make this the current version of the document or, for a tagged version such as
        # `1.0.0-beta`, of that tag only. Defaults to true; send false to add the version
        # without making it current. Either way, linked SDKs build a new untagged version,
        # and those builds can become current and sync to their repositories.
        is_current: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            namespace: String,
            slug: String,
            document: String,
            version: String,
            force: T::Boolean,
            is_current: T::Boolean,
            request_options: Scalar::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
