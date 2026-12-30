# frozen_string_literal: true

module Scalar
  module Models
    # @see Scalar::Resources::Authentication#list_current_user
    class User < Scalar::Internal::Type::BaseModel
      # @!attribute active_team_id
      #   The team a new sign-in by the user starts in. It can differ from `teamUid`, the
      #   team this token acts in.
      #
      #   @return [String, nil]
      required :active_team_id, String, api_name: :activeTeamId, nil?: true

      # @!attribute created_at
      #
      #   @return [Integer]
      required :created_at, Integer, api_name: :createdAt

      # @!attribute email
      #
      #   @return [String]
      required :email, String

      # @!attribute has_github
      #
      #   @return [Boolean]
      required :has_github, Scalar::Internal::Type::Boolean, api_name: :hasGithub

      # @!attribute teams
      #
      #   @return [Array<Scalar::Models::TeamSummary>]
      required :teams, -> { Scalar::Internal::Type::ArrayOf[Scalar::TeamSummary] }

      # @!attribute team_uid
      #   The team this token acts in.
      #
      #   @return [String]
      required :team_uid, String, api_name: :teamUid

      # @!attribute uid
      #
      #   @return [String]
      required :uid, String

      # @!attribute updated_at
      #
      #   @return [Integer]
      required :updated_at, Integer, api_name: :updatedAt

      # @!attribute role
      #   The role this token acts with in `teamUid`: the role of the member, lowered to
      #   what the scopes of the token allow.
      #
      #   @return [Symbol, Scalar::Models::Teams::Role, nil]
      optional :role, enum: -> { Scalar::Teams::Role }

      # @!attribute theme
      #
      #   @return [String, nil]
      optional :theme, String

      # @!method initialize(active_team_id:, created_at:, email:, has_github:, teams:, team_uid:, uid:, updated_at:, role: nil, theme: nil)
      #   Some parameter documentations has been truncated, see {Scalar::Models::User} for
      #   more details.
      #
      #   @param active_team_id [String, nil] The team a new sign-in by the user starts in. It can differ from `teamUid`, the
      #
      #   @param created_at [Integer]
      #
      #   @param email [String]
      #
      #   @param has_github [Boolean]
      #
      #   @param teams [Array<Scalar::Models::TeamSummary>]
      #
      #   @param team_uid [String] The team this token acts in.
      #
      #   @param uid [String]
      #
      #   @param updated_at [Integer]
      #
      #   @param role [Symbol, Scalar::Models::Teams::Role] The role this token acts with in `teamUid`: the role of the member, lowered to w
      #
      #   @param theme [String]
    end
  end
end
