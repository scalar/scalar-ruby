# typed: strong

module Scalar
  module Models
    class User < Scalar::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Scalar::User, Scalar::Internal::AnyHash) }

      # The team a new sign-in by the user starts in. It can differ from `teamUid`, the
      # team this token acts in.
      sig { returns(T.nilable(String)) }
      attr_accessor :active_team_id

      sig { returns(Integer) }
      attr_accessor :created_at

      sig { returns(String) }
      attr_accessor :email

      sig { returns(T::Boolean) }
      attr_accessor :has_github

      sig { returns(T::Array[Scalar::TeamSummary]) }
      attr_accessor :teams

      # The team this token acts in.
      sig { returns(String) }
      attr_accessor :team_uid

      sig { returns(String) }
      attr_accessor :uid

      sig { returns(Integer) }
      attr_accessor :updated_at

      # The role this token acts with in `teamUid`: the role of the member, lowered to
      # what the scopes of the token allow.
      sig { returns(T.nilable(Scalar::Teams::Role::TaggedSymbol)) }
      attr_reader :role

      sig { params(role: Scalar::Teams::Role::OrSymbol).void }
      attr_writer :role

      sig { returns(T.nilable(String)) }
      attr_reader :theme

      sig { params(theme: String).void }
      attr_writer :theme

      sig do
        params(
          active_team_id: T.nilable(String),
          created_at: Integer,
          email: String,
          has_github: T::Boolean,
          teams: T::Array[Scalar::TeamSummary::OrHash],
          team_uid: String,
          uid: String,
          updated_at: Integer,
          role: Scalar::Teams::Role::OrSymbol,
          theme: String
        ).returns(T.attached_class)
      end
      def self.new(
        # The team a new sign-in by the user starts in. It can differ from `teamUid`, the
        # team this token acts in.
        active_team_id:,
        created_at:,
        email:,
        has_github:,
        teams:,
        # The team this token acts in.
        team_uid:,
        uid:,
        updated_at:,
        # The role this token acts with in `teamUid`: the role of the member, lowered to
        # what the scopes of the token allow.
        role: nil,
        theme: nil
      )
      end

      sig do
        override.returns(
          {
            active_team_id: T.nilable(String),
            created_at: Integer,
            email: String,
            has_github: T::Boolean,
            teams: T::Array[Scalar::TeamSummary],
            team_uid: String,
            uid: String,
            updated_at: Integer,
            role: Scalar::Teams::Role::TaggedSymbol,
            theme: String
          }
        )
      end
      def to_hash
      end
    end
  end
end
