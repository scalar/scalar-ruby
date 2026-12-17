# frozen_string_literal: true

module Scalar
  module Models
    # @see Scalar::Resources::Registry#create_api_document_version
    class RegistryCreateAPIDocumentVersionParams < Scalar::Internal::Type::BaseModel
      extend Scalar::Internal::Type::RequestParameters::Converter
      include Scalar::Internal::Type::RequestParameters

      # @!attribute namespace
      #
      #   @return [String]
      required :namespace, String

      # @!attribute slug
      #
      #   @return [String]
      required :slug, String

      # @!attribute document
      #
      #   @return [String]
      required :document, String

      # @!attribute version
      #
      #   @return [String]
      required :version, String

      # @!attribute force
      #
      #   @return [Boolean, nil]
      optional :force, Scalar::Internal::Type::Boolean

      # @!attribute is_current
      #   Make this the current version of the document or, for a tagged version such as
      #   `1.0.0-beta`, of that tag only. Defaults to true; send false to add the version
      #   without making it current. Either way, linked SDKs build a new untagged version,
      #   and those builds can become current and sync to their repositories.
      #
      #   @return [Boolean, nil]
      optional :is_current, Scalar::Internal::Type::Boolean, api_name: :isCurrent

      # @!method initialize(namespace:, slug:, document:, version:, force: nil, is_current: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Scalar::Models::RegistryCreateAPIDocumentVersionParams} for more details.
      #
      #   @param namespace [String]
      #
      #   @param slug [String]
      #
      #   @param document [String]
      #
      #   @param version [String]
      #
      #   @param force [Boolean]
      #
      #   @param is_current [Boolean] Make this the current version of the document or, for a tagged version such as `
      #
      #   @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
