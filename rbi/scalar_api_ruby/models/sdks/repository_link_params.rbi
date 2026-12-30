# typed: strong

module Scalar
  module Models
    module Sdks
      class RepositoryLinkParams < Scalar::Internal::Type::BaseModel
        extend Scalar::Internal::Type::RequestParameters::Converter
        include Scalar::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Scalar::Sdks::RepositoryLinkParams, Scalar::Internal::AnyHash)
          end

        sig { returns(String) }
        attr_accessor :uid

        sig { returns(Scalar::Sdks::RepositoryLinkParams::Language::OrSymbol) }
        attr_accessor :language

        sig { returns(Integer) }
        attr_accessor :repository_id

        # Release promote branch, which cannot be a platform-managed one such as
        # scalar-next or scalar-generated; omit to keep the branch the config declares, or
        # `main` when it declares none or a platform-managed one.
        sig { returns(T.nilable(String)) }
        attr_reader :base_branch

        sig { params(base_branch: String).void }
        attr_writer :base_branch

        sig { returns(T.nilable(String)) }
        attr_reader :prerelease_type

        sig { params(prerelease_type: String).void }
        attr_writer :prerelease_type

        # Controls when a build becomes current and syncs to GitHub. The target follows
        # the team's production policy unless it sets its own; a value equal to the team's
        # is not stored. Omit to keep the current setting.
        sig do
          returns(
            T.nilable(Scalar::Sdks::RepositoryLinkParams::Promotion::OrSymbol)
          )
        end
        attr_reader :promotion

        sig do
          params(
            promotion: Scalar::Sdks::RepositoryLinkParams::Promotion::OrSymbol
          ).void
        end
        attr_writer :promotion

        sig do
          params(
            uid: String,
            language: Scalar::Sdks::RepositoryLinkParams::Language::OrSymbol,
            repository_id: Integer,
            base_branch: String,
            prerelease_type: String,
            promotion: Scalar::Sdks::RepositoryLinkParams::Promotion::OrSymbol,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          uid:,
          language:,
          repository_id:,
          # Release promote branch, which cannot be a platform-managed one such as
          # scalar-next or scalar-generated; omit to keep the branch the config declares, or
          # `main` when it declares none or a platform-managed one.
          base_branch: nil,
          prerelease_type: nil,
          # Controls when a build becomes current and syncs to GitHub. The target follows
          # the team's production policy unless it sets its own; a value equal to the team's
          # is not stored. Omit to keep the current setting.
          promotion: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              uid: String,
              language: Scalar::Sdks::RepositoryLinkParams::Language::OrSymbol,
              repository_id: Integer,
              base_branch: String,
              prerelease_type: String,
              promotion:
                Scalar::Sdks::RepositoryLinkParams::Promotion::OrSymbol,
              request_options: Scalar::RequestOptions
            }
          )
        end
        def to_hash
        end

        module Language
          extend Scalar::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Scalar::Sdks::RepositoryLinkParams::Language)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          TYPESCRIPT =
            T.let(
              :typescript,
              Scalar::Sdks::RepositoryLinkParams::Language::TaggedSymbol
            )
          PYTHON =
            T.let(
              :python,
              Scalar::Sdks::RepositoryLinkParams::Language::TaggedSymbol
            )
          CLI =
            T.let(
              :cli,
              Scalar::Sdks::RepositoryLinkParams::Language::TaggedSymbol
            )
          CSHARP =
            T.let(
              :csharp,
              Scalar::Sdks::RepositoryLinkParams::Language::TaggedSymbol
            )
          JAVA =
            T.let(
              :java,
              Scalar::Sdks::RepositoryLinkParams::Language::TaggedSymbol
            )
          RUBY =
            T.let(
              :ruby,
              Scalar::Sdks::RepositoryLinkParams::Language::TaggedSymbol
            )
          PHP =
            T.let(
              :php,
              Scalar::Sdks::RepositoryLinkParams::Language::TaggedSymbol
            )
          GO =
            T.let(
              :go,
              Scalar::Sdks::RepositoryLinkParams::Language::TaggedSymbol
            )
          RUST =
            T.let(
              :rust,
              Scalar::Sdks::RepositoryLinkParams::Language::TaggedSymbol
            )
          KOTLIN =
            T.let(
              :kotlin,
              Scalar::Sdks::RepositoryLinkParams::Language::TaggedSymbol
            )
          SWIFT =
            T.let(
              :swift,
              Scalar::Sdks::RepositoryLinkParams::Language::TaggedSymbol
            )
          CPP =
            T.let(
              :cpp,
              Scalar::Sdks::RepositoryLinkParams::Language::TaggedSymbol
            )
          DART =
            T.let(
              :dart,
              Scalar::Sdks::RepositoryLinkParams::Language::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Scalar::Sdks::RepositoryLinkParams::Language::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Controls when a build becomes current and syncs to GitHub. The target follows
        # the team's production policy unless it sets its own; a value equal to the team's
        # is not stored. Omit to keep the current setting.
        module Promotion
          extend Scalar::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Scalar::Sdks::RepositoryLinkParams::Promotion)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AUTOMATIC =
            T.let(
              :automatic,
              Scalar::Sdks::RepositoryLinkParams::Promotion::TaggedSymbol
            )
          MANUAL =
            T.let(
              :manual,
              Scalar::Sdks::RepositoryLinkParams::Promotion::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Scalar::Sdks::RepositoryLinkParams::Promotion::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
