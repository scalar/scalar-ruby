# frozen_string_literal: true

module Scalar
  module Models
    # @see Scalar::Resources::Sdks#list
    class SdkListResponse < Scalar::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Array<Scalar::Models::Sdk>]
      required :data, -> { Scalar::Internal::Type::ArrayOf[Scalar::Sdk] }

      # @!attribute has_more
      #
      #   @return [Boolean]
      required :has_more, Scalar::Internal::Type::Boolean, api_name: :hasMore

      # @!attribute next_cursor
      #   Send as `cursor` to get the next page. Null when this is the last page.
      #
      #   @return [String, nil]
      required :next_cursor, String, api_name: :nextCursor, nil?: true

      # @!method initialize(data:, has_more:, next_cursor:)
      #   @param data [Array<Scalar::Models::Sdk>]
      #
      #   @param has_more [Boolean]
      #
      #   @param next_cursor [String, nil] Send as `cursor` to get the next page. Null when this is the last page.
    end
  end
end
