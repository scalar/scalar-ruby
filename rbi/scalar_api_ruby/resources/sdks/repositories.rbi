# typed: strong

module Scalar
  module Resources
    class Sdks
      # SDKs
      class Repositories
        # Link an existing language target to a GitHub repository accessible through the
        # Scalar GitHub App. Requires team edit permission and a paid SDK automation plan.
        # Native delivery writes at the repository root; use a separate repository for
        # each target. Directory fields are unsupported. Linking can immediately sync the
        # current build under an automatic policy; pass promotion: manual to hold it back.
        # If GitHub access is missing, connect GitHub and grant the App access in Scalar
        # Dashboard before retrying.
        sig do
          params(
            uid: String,
            language: Scalar::Sdks::RepositoryLinkParams::Language::OrSymbol,
            repository_id: Integer,
            base_branch: String,
            prerelease_type: String,
            promotion: Scalar::Sdks::RepositoryLinkParams::Promotion::OrSymbol,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(Scalar::Models::Sdks::RepositoryLinkResponse)
        end
        def link(
          uid,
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

        # Unlink one language target from its repository.
        sig do
          params(
            language: Scalar::Sdks::RepositoryUnlinkParams::Language::OrSymbol,
            uid: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(NilClass)
        end
        def unlink(language, uid:, request_options: {})
        end

        # Toggle publish-on-merge and the release settings for a linked target.
        sig do
          params(
            language:
              Scalar::Sdks::RepositoryUpdatePublishingParams::Language::OrSymbol,
            uid: String,
            publish_on_merge: T::Boolean,
            access:
              Scalar::Sdks::RepositoryUpdatePublishingParams::Access::OrSymbol,
            artifact_id: String,
            auth_method:
              Scalar::Sdks::RepositoryUpdatePublishingParams::AuthMethod::OrSymbol,
            cask: T::Boolean,
            registry: String,
            replace_formula: T::Boolean,
            tag: String,
            tap_repo: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(NilClass)
        end
        def update_publishing(
          # Path param
          language,
          # Path param
          uid:,
          # Body param
          publish_on_merge:,
          # Body param
          access: nil,
          # Body param
          artifact_id: nil,
          # Body param
          auth_method: nil,
          # Body param
          cask: nil,
          # Body param
          registry: nil,
          # Body param
          replace_formula: nil,
          # Body param
          tag: nil,
          # Body param
          tap_repo: nil,
          request_options: {}
        )
        end

        # This resource's methods that send a request, each returning a
        # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
        # Call `parse` on it for the value the ordinary method returns.
        sig { returns(Scalar::Resources::Sdks::Repositories::WithRawResponse) }
        def with_raw_response
        end

        # @api private
        sig { params(client: Scalar::Client).returns(T.attached_class) }
        def self.new(client:)
        end

        # The methods of {Scalar::Resources::Sdks::Repositories} that send a request, each
        # returning a {Scalar::Internal::RawResponse} that carries the HTTP status and
        # headers. Call `parse` on it for the value the ordinary method returns.
        class WithRawResponse
          # See {Scalar::Resources::Sdks::Repositories#link}.
          sig do
            params(
              uid: String,
              language: Scalar::Sdks::RepositoryLinkParams::Language::OrSymbol,
              repository_id: Integer,
              base_branch: String,
              prerelease_type: String,
              promotion:
                Scalar::Sdks::RepositoryLinkParams::Promotion::OrSymbol,
              request_options: Scalar::RequestOptions::OrHash
            ).returns(
              Scalar::Internal::RawResponse[Scalar::Models::Sdks::RepositoryLinkResponse]
            )
          end
          def link(
            uid,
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

          # See {Scalar::Resources::Sdks::Repositories#unlink}.
          sig do
            params(
              language:
                Scalar::Sdks::RepositoryUnlinkParams::Language::OrSymbol,
              uid: String,
              request_options: Scalar::RequestOptions::OrHash
            ).returns(Scalar::Internal::RawResponse[NilClass])
          end
          def unlink(language, uid:, request_options: {})
          end

          # See {Scalar::Resources::Sdks::Repositories#update_publishing}.
          sig do
            params(
              language:
                Scalar::Sdks::RepositoryUpdatePublishingParams::Language::OrSymbol,
              uid: String,
              publish_on_merge: T::Boolean,
              access:
                Scalar::Sdks::RepositoryUpdatePublishingParams::Access::OrSymbol,
              artifact_id: String,
              auth_method:
                Scalar::Sdks::RepositoryUpdatePublishingParams::AuthMethod::OrSymbol,
              cask: T::Boolean,
              registry: String,
              replace_formula: T::Boolean,
              tag: String,
              tap_repo: String,
              request_options: Scalar::RequestOptions::OrHash
            ).returns(Scalar::Internal::RawResponse[NilClass])
          end
          def update_publishing(
            # Path param
            language,
            # Path param
            uid:,
            # Body param
            publish_on_merge:,
            # Body param
            access: nil,
            # Body param
            artifact_id: nil,
            # Body param
            auth_method: nil,
            # Body param
            cask: nil,
            # Body param
            registry: nil,
            # Body param
            replace_formula: nil,
            # Body param
            tag: nil,
            # Body param
            tap_repo: nil,
            request_options: {}
          )
          end

          # @api private
          sig { params(client: Scalar::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end
      end
    end
  end
end
