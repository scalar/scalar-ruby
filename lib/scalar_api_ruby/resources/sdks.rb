# frozen_string_literal: true

module Scalar
  module Resources
    # SDKs
    class Sdks
      # SDKs
      # @return [Scalar::Resources::Sdks::Versions]
      attr_reader :versions

      # SDKs
      # @return [Scalar::Resources::Sdks::Repositories]
      attr_reader :repositories

      # Create an SDK from an existing API document on the team. Its current version
      # must have content. Send languages or a config declaring targets; omit languages
      # to derive them from config. SDK and target counts must fit the team plan. Config
      # is a JSON string.
      #
      # @overload create(api_uid:, class_name: nil, config: nil, languages: nil, slug: nil, title: nil, request_options: {})
      #
      # @param api_uid [String]
      #
      # @param class_name [String]
      #
      # @param config [String]
      #
      # @param languages [Array<Symbol, Scalar::Models::SdkCreateParams::Language>] Languages to create. Defaults to the targets declared by config.
      #
      # @param slug [String]
      #
      # @param title [String]
      #
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::UID]
      #
      # @see Scalar::Models::SdkCreateParams
      def create(params)
        parsed, options = Scalar::SdkCreateParams.dump_request(params)
        @client.request(method: :post, path: "v1/sdks", body: parsed, model: Scalar::UID, options: options)
      end

      # Get a single SDK by its uid. `targets` are the languages its config declares,
      # which the next build builds. `current` (the version label per language a request
      # without a version serves) and each version label’s `languages`, highest label
      # first, are what is served, and can include a language a later config dropped: a
      # version keeps the languages its builds produced. Also returns the
      # `currentVersion` and `latestVersion` tags.
      #
      # @overload retrieve(uid, request_options: {})
      #
      # @param uid [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::Sdk]
      #
      # @see Scalar::Models::SdkRetrieveParams
      def retrieve(uid, params = {})
        @client.request(
          method: :get,
          path: ["v1/sdks/%1$s", uid],
          model: Scalar::Sdk,
          options: params[:request_options]
        )
      end

      # Update SDK metadata, its linked API, or its JSON-string config. Targets using
      # native GitHub delivery need separate repositories; delivery writes each package
      # at the repository root. Sharing a repository across language targets in this SDK
      # and using reserved promote branches are rejected before config saves. A `config`
      # replaces the whole saved one, so send it complete: a language sent without its
      # `destinations`, `promotion` and `publish` is unlinked from its repository, takes
      # the team's policy for production and is no longer published.
      #
      # @overload update(uid, api_uid: nil, api_version: nil, config: nil, is_private: nil, slug: nil, title: nil, request_options: {})
      #
      # @param uid [String]
      #
      # @param api_uid [String, nil]
      #
      # @param api_version [Object] Removed. A request that carries it is refused with a 400.
      #
      # @param config [String]
      #
      # @param is_private [Boolean]
      #
      # @param slug [String]
      #
      # @param title [String]
      #
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Scalar::Models::SdkUpdateParams
      def update(uid, params = {})
        parsed, options = Scalar::SdkUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["v1/sdks/%1$s", uid],
          body: parsed,
          model: NilClass,
          options: options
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
      #
      # @overload list(cursor: nil, limit: nil, namespace: nil, slug: nil, request_options: {})
      #
      # @param cursor [String] The `nextCursor` of the previous page, to continue after it.
      #
      # @param limit [Integer]
      #
      # @param namespace [String]
      #
      # @param slug [String]
      #
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::SdkListResponse]
      #
      # @see Scalar::Models::SdkListParams
      def list(params = {})
        parsed, options = Scalar::SdkListParams.dump_request(params)
        query = Scalar::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "v1/sdks",
          query: query,
          model: Scalar::Models::SdkListResponse,
          options: options
        )
      end

      # Delete an SDK and every version it holds.
      #
      # @overload delete(uid, request_options: {})
      #
      # @param uid [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Scalar::Models::SdkDeleteParams
      def delete(uid, params = {})
        @client.request(
          method: :delete,
          path: ["v1/sdks/%1$s", uid],
          model: NilClass,
          options: params[:request_options]
        )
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
      #
      # @overload build(uid, config: nil, custom_code_ref: nil, languages: nil, version: nil, request_options: {})
      #
      # @param uid [String]
      # @param config [String]
      # @param custom_code_ref [String]
      # @param languages [Array<Symbol, Scalar::Models::SdkBuildParams::Language>]
      # @param version [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::SdkBuildResponse]
      #
      # @see Scalar::Models::SdkBuildParams
      def build(uid, params = {})
        parsed, options = Scalar::SdkBuildParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["v1/sdks/%1$s/build", uid],
          body: parsed,
          model: Scalar::Models::SdkBuildResponse,
          options: options
        )
      end

      # This resource's methods that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
      # Call `parse` on it for the value the ordinary method returns.
      #
      # @return [Scalar::Resources::Sdks::WithRawResponse]
      def with_raw_response
        @with_raw_response ||=
          Scalar::Resources::Sdks::WithRawResponse.new(client: @client.raw_response_client)
      end

      # @api private
      #
      # @param client [Scalar::Client]
      def initialize(client:)
        @client = client
        @versions = Scalar::Resources::Sdks::Versions.new(client: client)
        @repositories = Scalar::Resources::Sdks::Repositories.new(client: client)
      end

      # The methods of {Scalar::Resources::Sdks} that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status and headers. Call
      # `parse` on it for the value the ordinary method returns.
      class WithRawResponse
        # @return [Scalar::Resources::Sdks::Versions::WithRawResponse]
        attr_reader :versions

        # @return [Scalar::Resources::Sdks::Repositories::WithRawResponse]
        attr_reader :repositories

        # @see Scalar::Resources::Sdks#create
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::UID>]
        def create(...) = @_target.create(...)

        # @see Scalar::Resources::Sdks#retrieve
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::Sdk>]
        def retrieve(...) = @_target.retrieve(...)

        # @see Scalar::Resources::Sdks#update
        #
        # @return [Scalar::Internal::RawResponse<nil>]
        def update(...) = @_target.update(...)

        # @see Scalar::Resources::Sdks#list
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::SdkListResponse>]
        def list(...) = @_target.list(...)

        # @see Scalar::Resources::Sdks#delete
        #
        # @return [Scalar::Internal::RawResponse<nil>]
        def delete(...) = @_target.delete(...)

        # @see Scalar::Resources::Sdks#build
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::SdkBuildResponse>]
        def build(...) = @_target.build(...)

        # @api private
        #
        # @param client [Scalar::Client] a client whose requests return a raw response.
        def initialize(client:)
          @_target = Scalar::Resources::Sdks.new(client: client)
          @versions = Scalar::Resources::Sdks::Versions::WithRawResponse.new(client: client)
          @repositories = Scalar::Resources::Sdks::Repositories::WithRawResponse.new(client: client)
        end
      end
    end
  end
end
