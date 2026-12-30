# typed: strong

module Scalar
  module Resources
    # SDKs
    class Sdks
      # SDKs
      sig { returns(Scalar::Resources::Sdks::Versions) }
      attr_reader :versions

      # SDKs
      sig { returns(Scalar::Resources::Sdks::Repositories) }
      attr_reader :repositories

      # Create an SDK from an existing API document on the team. Its current version
      # must have content. Send languages or a config declaring targets; omit languages
      # to derive them from config. SDK and target counts must fit the team plan. Config
      # is a JSON string.
      sig do
        params(
          api_uid: String,
          class_name: String,
          config: String,
          languages: T::Array[Scalar::SdkCreateParams::Language::OrSymbol],
          slug: String,
          title: String,
          request_options: Scalar::RequestOptions::OrHash
        ).returns(Scalar::UID)
      end
      def create(
        api_uid:,
        class_name: nil,
        config: nil,
        # Languages to create. Defaults to the targets declared by config.
        languages: nil,
        slug: nil,
        title: nil,
        request_options: {}
      )
      end

      # Get a single SDK by its uid. `targets` are the languages its config declares,
      # which the next build builds. `current` (the version label per language a request
      # without a version serves) and each version label’s `languages`, highest label
      # first, are what is served, and can include a language a later config dropped: a
      # version keeps the languages its builds produced. Also returns the
      # `currentVersion` and `latestVersion` tags.
      sig do
        params(
          uid: String,
          request_options: Scalar::RequestOptions::OrHash
        ).returns(Scalar::Sdk)
      end
      def retrieve(uid, request_options: {})
      end

      # Update SDK metadata, its linked API, or its JSON-string config. Targets using
      # native GitHub delivery need separate repositories; delivery writes each package
      # at the repository root. Sharing a repository across language targets in this SDK
      # and using reserved promote branches are rejected before config saves. A `config`
      # replaces the whole saved one, so send it complete: a language sent without its
      # `destinations`, `promotion` and `publish` is unlinked from its repository, takes
      # the team's policy for production and is no longer published.
      sig do
        params(
          uid: String,
          api_uid: T.nilable(String),
          api_version: T.anything,
          config: String,
          is_private: T::Boolean,
          slug: String,
          title: String,
          request_options: Scalar::RequestOptions::OrHash
        ).returns(NilClass)
      end
      def update(
        uid,
        api_uid: nil,
        # Removed. A request that carries it is refused with a 400.
        api_version: nil,
        config: nil,
        is_private: nil,
        slug: nil,
        title: nil,
        request_options: {}
      )
      end

      # List the SDKs on the team, a page of 50 at a time unless `limit` says otherwise:
      # send the `nextCursor` of a page as `cursor` to get the next one. `namespace` and
      # `slug` narrow the list to the SDKs that have them. `targets` are the languages
      # its config declares, which the next build builds. `current` (the version label
      # per language a request without a version serves) and each version label’s
      # `languages`, highest label first, are what is served, and can include a language
      # a later config dropped: a version keeps the languages its builds produced. Also
      # returns the `currentVersion` and `latestVersion` tags.
      sig do
        params(
          cursor: String,
          limit: Integer,
          namespace: String,
          slug: String,
          request_options: Scalar::RequestOptions::OrHash
        ).returns(Scalar::Models::SdkListResponse)
      end
      def list(
        # The `nextCursor` of the previous page, to continue after it.
        cursor: nil,
        limit: nil,
        namespace: nil,
        slug: nil,
        request_options: {}
      )
      end

      # Delete an SDK and every version it holds.
      sig do
        params(
          uid: String,
          request_options: Scalar::RequestOptions::OrHash
        ).returns(NilClass)
      end
      def delete(uid, request_options: {})
      end

      # Start a build with the SDK's saved config, or with the `config` sent. Every
      # input is optional: `version` is the version of the linked API description to
      # build (default: its latest version), `customCodeRef` the branch, tag or commit
      # each language merges as custom code (default: each language's `scalar-next`
      # branch), `languages` the languages to build (default: every language the config
      # declares), and `config` a JSON-string config to build once in place of the saved
      # one, without saving it. Git destinations in a sent `config` are ignored: each
      # language keeps the one in the saved config, if any. A language the SDK does not
      # have yet is not built from a sent `config`: add it to the saved config with
      # `updateSdk` first. A successful build of a sent `config` ships like any other:
      # for each language the saved config declares it becomes the version's active
      # build, and unless that language's policy is `manual` (its saved `promotion`,
      # else the team's policy for production) it can also become the current build and
      # sync to the linked repository. An SDK whose config comes from a linked git
      # repository refuses `config` with a 403. The response names the version built and
      # `buildUid`, the build's uid in the SDK's history. A 503 means the custom code
      # could not be read from GitHub and nothing was built; try again.
      sig do
        params(
          uid: String,
          config: String,
          custom_code_ref: String,
          languages: T::Array[Scalar::SdkBuildParams::Language::OrSymbol],
          version: String,
          request_options: Scalar::RequestOptions::OrHash
        ).returns(Scalar::Models::SdkBuildResponse)
      end
      def build(
        uid,
        config: nil,
        custom_code_ref: nil,
        languages: nil,
        version: nil,
        request_options: {}
      )
      end

      # This resource's methods that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
      # Call `parse` on it for the value the ordinary method returns.
      sig { returns(Scalar::Resources::Sdks::WithRawResponse) }
      def with_raw_response
      end

      # @api private
      sig { params(client: Scalar::Client).returns(T.attached_class) }
      def self.new(client:)
      end

      # The methods of {Scalar::Resources::Sdks} that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status and headers. Call
      # `parse` on it for the value the ordinary method returns.
      class WithRawResponse
        sig { returns(Scalar::Resources::Sdks::Versions::WithRawResponse) }
        attr_reader :versions

        sig { returns(Scalar::Resources::Sdks::Repositories::WithRawResponse) }
        attr_reader :repositories

        # See {Scalar::Resources::Sdks#create}.
        sig do
          params(
            api_uid: String,
            class_name: String,
            config: String,
            languages: T::Array[Scalar::SdkCreateParams::Language::OrSymbol],
            slug: String,
            title: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(Scalar::Internal::RawResponse[Scalar::UID])
        end
        def create(
          api_uid:,
          class_name: nil,
          config: nil,
          # Languages to create. Defaults to the targets declared by config.
          languages: nil,
          slug: nil,
          title: nil,
          request_options: {}
        )
        end

        # See {Scalar::Resources::Sdks#retrieve}.
        sig do
          params(
            uid: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(Scalar::Internal::RawResponse[Scalar::Sdk])
        end
        def retrieve(uid, request_options: {})
        end

        # See {Scalar::Resources::Sdks#update}.
        sig do
          params(
            uid: String,
            api_uid: T.nilable(String),
            api_version: T.anything,
            config: String,
            is_private: T::Boolean,
            slug: String,
            title: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(Scalar::Internal::RawResponse[NilClass])
        end
        def update(
          uid,
          api_uid: nil,
          # Removed. A request that carries it is refused with a 400.
          api_version: nil,
          config: nil,
          is_private: nil,
          slug: nil,
          title: nil,
          request_options: {}
        )
        end

        # See {Scalar::Resources::Sdks#list}.
        sig do
          params(
            cursor: String,
            limit: Integer,
            namespace: String,
            slug: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(
            Scalar::Internal::RawResponse[Scalar::Models::SdkListResponse]
          )
        end
        def list(
          # The `nextCursor` of the previous page, to continue after it.
          cursor: nil,
          limit: nil,
          namespace: nil,
          slug: nil,
          request_options: {}
        )
        end

        # See {Scalar::Resources::Sdks#delete}.
        sig do
          params(
            uid: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(Scalar::Internal::RawResponse[NilClass])
        end
        def delete(uid, request_options: {})
        end

        # See {Scalar::Resources::Sdks#build}.
        sig do
          params(
            uid: String,
            config: String,
            custom_code_ref: String,
            languages: T::Array[Scalar::SdkBuildParams::Language::OrSymbol],
            version: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(
            Scalar::Internal::RawResponse[Scalar::Models::SdkBuildResponse]
          )
        end
        def build(
          uid,
          config: nil,
          custom_code_ref: nil,
          languages: nil,
          version: nil,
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
