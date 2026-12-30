# typed: strong

module Scalar
  module Models
    class DocsProject < Scalar::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Scalar::DocsProject, Scalar::Internal::AnyHash) }

      sig { returns(T.anything) }
      attr_accessor :access_groups

      sig { returns(String) }
      attr_accessor :active_theme_id

      sig { returns(T::Boolean) }
      attr_accessor :agent_enabled

      sig { returns(T::Boolean) }
      attr_accessor :analytics_enabled

      sig { returns(T::Boolean) }
      attr_accessor :is_private

      sig { returns(T.nilable(Integer)) }
      attr_accessor :last_published

      sig { returns(String) }
      attr_accessor :login_portal_uid

      sig { returns(String) }
      attr_accessor :name

      sig { returns(String) }
      attr_accessor :publish_status

      sig { returns(String) }
      attr_accessor :slug

      sig { returns(String) }
      attr_accessor :uid

      # When a build a dependency caused goes live: the project's own setting, else the
      # team's policy for production. `manual` holds it until `rollbackDocsPublish` sets
      # it live.
      sig { returns(T.nilable(Scalar::DocsProject::Promotion::TaggedSymbol)) }
      attr_reader :promotion

      sig { params(promotion: Scalar::DocsProject::Promotion::OrSymbol).void }
      attr_writer :promotion

      sig do
        params(
          access_groups: T.anything,
          active_theme_id: String,
          agent_enabled: T::Boolean,
          analytics_enabled: T::Boolean,
          is_private: T::Boolean,
          last_published: T.nilable(Integer),
          login_portal_uid: String,
          name: String,
          publish_status: String,
          slug: String,
          uid: String,
          promotion: Scalar::DocsProject::Promotion::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        access_groups:,
        active_theme_id:,
        agent_enabled:,
        analytics_enabled:,
        is_private:,
        last_published:,
        login_portal_uid:,
        name:,
        publish_status:,
        slug:,
        uid:,
        # When a build a dependency caused goes live: the project's own setting, else the
        # team's policy for production. `manual` holds it until `rollbackDocsPublish` sets
        # it live.
        promotion: nil
      )
      end

      sig do
        override.returns(
          {
            access_groups: T.anything,
            active_theme_id: String,
            agent_enabled: T::Boolean,
            analytics_enabled: T::Boolean,
            is_private: T::Boolean,
            last_published: T.nilable(Integer),
            login_portal_uid: String,
            name: String,
            publish_status: String,
            slug: String,
            uid: String,
            promotion: Scalar::DocsProject::Promotion::TaggedSymbol
          }
        )
      end
      def to_hash
      end

      # When a build a dependency caused goes live: the project's own setting, else the
      # team's policy for production. `manual` holds it until `rollbackDocsPublish` sets
      # it live.
      module Promotion
        extend Scalar::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Scalar::DocsProject::Promotion) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AUTOMATIC =
          T.let(:automatic, Scalar::DocsProject::Promotion::TaggedSymbol)
        MANUAL = T.let(:manual, Scalar::DocsProject::Promotion::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Scalar::DocsProject::Promotion::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
