# frozen_string_literal: true

module Scalar
  module Models
    # @see Scalar::Resources::Sdks#list
    class SdkListParams < Scalar::Internal::Type::BaseModel
      extend Scalar::Internal::Type::RequestParameters::Converter
      include Scalar::Internal::Type::RequestParameters

      # @!attribute cursor
      #   The `nextCursor` of the previous page, to continue after it.
      #
      #   @return [String, nil]
      optional :cursor, String

      # @!attribute limit
      #
      #   @return [Integer, nil]
      optional :limit, Integer

      # @!attribute namespace
      #
      #   @return [String, nil]
      optional :namespace, String

      # @!attribute slug
      #
      #   @return [String, nil]
      optional :slug, String

      # @!method initialize(cursor: nil, limit: nil, namespace: nil, slug: nil, request_options: {})
      #   @param cursor [String] The `nextCursor` of the previous page, to continue after it.
      #
      #   @param limit [Integer]
      #
      #   @param namespace [String]
      #
      #   @param slug [String]
      #
      #   @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
