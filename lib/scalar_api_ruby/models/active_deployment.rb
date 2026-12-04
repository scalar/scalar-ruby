# frozen_string_literal: true

module Scalar
  module Models
    class ActiveDeployment < Scalar::Internal::Type::BaseModel
      # @!attribute domain
      #
      #   @return [String]
      required :domain, String

      # @!attribute published_at
      #
      #   @return [Integer]
      required :published_at, Integer, api_name: :publishedAt

      # @!attribute uid
      #
      #   @return [String]
      required :uid, String

      # @!attribute search_for_agents_enabled
      #
      #   @return [Boolean, nil]
      optional :search_for_agents_enabled, Scalar::Internal::Type::Boolean, api_name: :searchForAgentsEnabled

      # @!method initialize(domain:, published_at:, uid:, search_for_agents_enabled: nil)
      #   @param domain [String]
      #   @param published_at [Integer]
      #   @param uid [String]
      #   @param search_for_agents_enabled [Boolean]
    end
  end
end
