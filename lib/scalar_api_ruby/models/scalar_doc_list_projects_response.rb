# frozen_string_literal: true

module Scalar
  module Models
    # @see Scalar::Resources::ScalarDocs#list_projects
    class ScalarDocListProjectsResponse < Scalar::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Array<Scalar::Models::DocsProject>]
      required :data, -> { Scalar::Internal::Type::ArrayOf[Scalar::DocsProject] }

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
      #   @param data [Array<Scalar::Models::DocsProject>]
      #
      #   @param has_more [Boolean]
      #
      #   @param next_cursor [String, nil] Send as `cursor` to get the next page. Null when this is the last page.
    end
  end
end
