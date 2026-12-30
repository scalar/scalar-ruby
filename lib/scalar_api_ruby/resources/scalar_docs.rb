# frozen_string_literal: true

module Scalar
  module Resources
    # Scalar Docs
    class ScalarDocs
      # Create a guide project.
      #
      # @overload create_guide(allowed_domains:, allowed_users:, is_private:, name:, slug: nil, request_options: {})
      #
      # @param allowed_domains [Array<String>]
      # @param allowed_users [Array<String>]
      # @param is_private [Boolean]
      # @param name [String]
      # @param slug [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::ScalarDocCreateGuideResponse]
      #
      # @see Scalar::Models::ScalarDocCreateGuideParams
      def create_guide(params)
        parsed, options = Scalar::ScalarDocCreateGuideParams.dump_request(params)
        @client.request(
          method: :post,
          path: "v1/guides",
          body: parsed,
          model: Scalar::Models::ScalarDocCreateGuideResponse,
          options: options
        )
      end

      # Create a docs project. Omit `provider` to have Scalar host the repository.
      #
      # @overload create_project(name:, provider:, bitbucket_repository: nil, blank: nil, github_repository: nil, gitlab_repository: nil, is_private: nil, slug: nil, request_options: {})
      #
      # @param name [String]
      # @param provider [Symbol, Scalar::Models::ScalarDocCreateProjectParams::Provider]
      # @param bitbucket_repository [Scalar::Models::ScalarDocCreateProjectParams::BitbucketRepository]
      # @param blank [Boolean]
      # @param github_repository [Scalar::Models::ScalarDocCreateProjectParams::GithubRepository]
      # @param gitlab_repository [Scalar::Models::ScalarDocCreateProjectParams::GitlabRepository]
      # @param is_private [Boolean]
      # @param slug [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::DocsProject]
      #
      # @see Scalar::Models::ScalarDocCreateProjectParams
      def create_project(params)
        parsed, options = Scalar::ScalarDocCreateProjectParams.dump_request(params)
        @client.request(
          method: :post,
          path: "v1/docs",
          body: parsed,
          model: Scalar::DocsProject,
          options: options
        )
      end

      # Delete a docs project, its deploys, its publish records and its cached builds.
      #
      # @overload delete_project(slug, request_options: {})
      #
      # @param slug [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Scalar::Models::ScalarDocDeleteProjectParams
      def delete_project(slug, params = {})
        @client.request(
          method: :delete,
          path: ["v1/docs/%1$s", slug],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # List all guide projects.
      #
      # @overload list_guides(request_options: {})
      #
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Array<Scalar::Models::GithubProject>]
      #
      # @see Scalar::Models::ScalarDocListGuidesParams
      def list_guides(params = {})
        @client.request(
          method: :get,
          path: "v1/guides",
          model: Scalar::Internal::Type::ArrayOf[Scalar::GithubProject],
          options: params[:request_options]
        )
      end

      # Read `scalar.config.json` straight from the project repository, without cloning
      # it. `baseToken` is the compare-and-swap handle for a later write.
      #
      # @overload list_project_config(slug, ref: nil, request_options: {})
      #
      # @param slug [String]
      # @param ref [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::ScalarDocListProjectConfigResponse]
      #
      # @see Scalar::Models::ScalarDocListProjectConfigParams
      def list_project_config(slug, params = {})
        parsed, options = Scalar::ScalarDocListProjectConfigParams.dump_request(params)
        query = Scalar::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["v1/docs/%1$s/config", slug],
          query: query,
          model: Scalar::Models::ScalarDocListProjectConfigResponse,
          options: options
        )
      end

      # The domains the project serves on — the Scalar-hosted one and the custom one,
      # when set.
      #
      # @overload list_project_domain(slug, request_options: {})
      #
      # @param slug [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::ScalarDocListProjectDomainResponse]
      #
      # @see Scalar::Models::ScalarDocListProjectDomainParams
      def list_project_domain(slug, params = {})
        @client.request(
          method: :get,
          path: ["v1/docs/%1$s/domain", slug],
          model: Scalar::Models::ScalarDocListProjectDomainResponse,
          options: params[:request_options]
        )
      end

      # Whether the project custom domain points at Scalar yet. `expected` is the CNAME
      # record to create; `found` is what resolves today. A project with no custom
      # domain reports `verified` with no expected record, because Scalar serves its own
      # subdomain directly.
      #
      # @overload list_project_domain_status(slug, request_options: {})
      #
      # @param slug [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::ScalarDocListProjectDomainStatusResponse]
      #
      # @see Scalar::Models::ScalarDocListProjectDomainStatusParams
      def list_project_domain_status(slug, params = {})
        @client.request(
          method: :get,
          path: ["v1/docs/%1$s/domain/status", slug],
          model: Scalar::Models::ScalarDocListProjectDomainStatusResponse,
          options: params[:request_options]
        )
      end

      # List the docs projects on the team, a page of 50 at a time unless `limit` says
      # otherwise: send the `nextCursor` of a page as `cursor` to get the next one.
      #
      # @overload list_projects(cursor: nil, limit: nil, request_options: {})
      #
      # @param cursor [String] The `nextCursor` of the previous page, to continue after it.
      #
      # @param limit [Integer]
      #
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::ScalarDocListProjectsResponse]
      #
      # @see Scalar::Models::ScalarDocListProjectsParams
      def list_projects(params = {})
        parsed, options = Scalar::ScalarDocListProjectsParams.dump_request(params)
        query = Scalar::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "v1/docs",
          query: query,
          model: Scalar::Models::ScalarDocListProjectsResponse,
          options: options
        )
      end

      # Start a new publish process.
      #
      # @overload publish_guide(slug, request_options: {})
      #
      # @param slug [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::ScalarDocPublishGuideResponse]
      #
      # @see Scalar::Models::ScalarDocPublishGuideParams
      def publish_guide(slug, params = {})
        @client.request(
          method: :post,
          path: ["v1/guides/%1$s/publish", slug],
          model: Scalar::Models::ScalarDocPublishGuideResponse,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Scalar::Models::ScalarDocPublishProjectParams} for more details.
      #
      # Start a build and deploy of the tracked branch, of `commitSha`, or of the
      # archive uploaded as `uploadUid`. The returned `publishUid` identifies the
      # publish record.
      #
      # @overload publish_project(slug, commit_sha: nil, config_path: nil, preview: nil, upload_uid: nil, request_options: {})
      #
      # @param slug [String]
      #
      # @param commit_sha [Symbol, String]
      #
      # @param config_path [String] The config file to build from, relative to the root of the repository or of the
      #
      # @param preview [Boolean]
      #
      # @param upload_uid [String] Build the archive of an upload from `createDocsUpload` instead of the repository
      #
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::ScalarDocPublishProjectResponse]
      #
      # @see Scalar::Models::ScalarDocPublishProjectParams
      def publish_project(slug, params = {})
        parsed, options = Scalar::ScalarDocPublishProjectParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["v1/docs/%1$s/publish", slug],
          body: parsed,
          model: Scalar::Models::ScalarDocPublishProjectResponse,
          options: options
        )
      end

      # Get a single docs project by its slug.
      #
      # @overload retrieve_project(slug, request_options: {})
      #
      # @param slug [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::DocsProject]
      #
      # @see Scalar::Models::ScalarDocRetrieveProjectParams
      def retrieve_project(slug, params = {})
        @client.request(
          method: :get,
          path: ["v1/docs/%1$s", slug],
          model: Scalar::DocsProject,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Scalar::Models::ScalarDocUpdateProjectParams} for more details.
      #
      # Update project settings. Set `isPrivate` with `accessGroups` to put the site
      # behind a login.
      #
      # @overload update_project(slug, access_groups: nil, active_theme_id: nil, agent_enabled: nil, analytics_enabled: nil, is_private: nil, login_portal_uid: nil, name: nil, promotion: nil, request_options: {})
      #
      # @param slug [String]
      #
      # @param access_groups [Array<String>]
      #
      # @param active_theme_id [String]
      #
      # @param agent_enabled [Boolean]
      #
      # @param analytics_enabled [Boolean]
      #
      # @param is_private [Boolean]
      #
      # @param login_portal_uid [String, Symbol]
      #
      # @param name [String]
      #
      # @param promotion [Symbol, Scalar::Models::ScalarDocUpdateProjectParams::Promotion] When a build a dependency caused goes live: `automatic` on its own, `manual` whe
      #
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Scalar::Models::ScalarDocUpdateProjectParams
      def update_project(slug, params = {})
        parsed, options = Scalar::ScalarDocUpdateProjectParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["v1/docs/%1$s", slug],
          body: parsed,
          model: NilClass,
          options: options
        )
      end

      # Commit `scalar.config.json` straight to the project repository. Pass the
      # `baseToken` from the read this edit was based on; a conflict means the file
      # moved underneath it.
      #
      # @overload update_project_config(slug, content:, base_token: nil, message: nil, path: nil, ref: nil, request_options: {})
      #
      # @param slug [String]
      # @param content [String]
      # @param base_token [String]
      # @param message [String]
      # @param path [String]
      # @param ref [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::ScalarDocUpdateProjectConfigResponse]
      #
      # @see Scalar::Models::ScalarDocUpdateProjectConfigParams
      def update_project_config(slug, params)
        parsed, options = Scalar::ScalarDocUpdateProjectConfigParams.dump_request(params)
        @client.request(
          method: :put,
          path: ["v1/docs/%1$s/config", slug],
          body: parsed,
          model: Scalar::Models::ScalarDocUpdateProjectConfigResponse,
          options: options
        )
      end

      # This resource's methods that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
      # Call `parse` on it for the value the ordinary method returns.
      #
      # @return [Scalar::Resources::ScalarDocs::WithRawResponse]
      def with_raw_response
        @with_raw_response ||=
          Scalar::Resources::ScalarDocs::WithRawResponse.new(client: @client.raw_response_client)
      end

      # @api private
      #
      # @param client [Scalar::Client]
      def initialize(client:)
        @client = client
      end

      # The methods of {Scalar::Resources::ScalarDocs} that send a request, each
      # returning a {Scalar::Internal::RawResponse} that carries the HTTP status and
      # headers. Call `parse` on it for the value the ordinary method returns.
      class WithRawResponse
        # @see Scalar::Resources::ScalarDocs#create_guide
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::ScalarDocCreateGuideResponse>]
        def create_guide(...) = @_target.create_guide(...)

        # @see Scalar::Resources::ScalarDocs#create_project
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::DocsProject>]
        def create_project(...) = @_target.create_project(...)

        # @see Scalar::Resources::ScalarDocs#delete_project
        #
        # @return [Scalar::Internal::RawResponse<nil>]
        def delete_project(...) = @_target.delete_project(...)

        # @see Scalar::Resources::ScalarDocs#list_guides
        #
        # @return [Scalar::Internal::RawResponse<Array<Scalar::Models::GithubProject>>]
        def list_guides(...) = @_target.list_guides(...)

        # @see Scalar::Resources::ScalarDocs#list_project_config
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::ScalarDocListProjectConfigResponse>]
        def list_project_config(...) = @_target.list_project_config(...)

        # @see Scalar::Resources::ScalarDocs#list_project_domain
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::ScalarDocListProjectDomainResponse>]
        def list_project_domain(...) = @_target.list_project_domain(...)

        # @see Scalar::Resources::ScalarDocs#list_project_domain_status
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::ScalarDocListProjectDomainStatusResponse>]
        def list_project_domain_status(...) = @_target.list_project_domain_status(...)

        # @see Scalar::Resources::ScalarDocs#list_projects
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::ScalarDocListProjectsResponse>]
        def list_projects(...) = @_target.list_projects(...)

        # @see Scalar::Resources::ScalarDocs#publish_guide
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::ScalarDocPublishGuideResponse>]
        def publish_guide(...) = @_target.publish_guide(...)

        # @see Scalar::Resources::ScalarDocs#publish_project
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::ScalarDocPublishProjectResponse>]
        def publish_project(...) = @_target.publish_project(...)

        # @see Scalar::Resources::ScalarDocs#retrieve_project
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::DocsProject>]
        def retrieve_project(...) = @_target.retrieve_project(...)

        # @see Scalar::Resources::ScalarDocs#update_project
        #
        # @return [Scalar::Internal::RawResponse<nil>]
        def update_project(...) = @_target.update_project(...)

        # @see Scalar::Resources::ScalarDocs#update_project_config
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::ScalarDocUpdateProjectConfigResponse>]
        def update_project_config(...) = @_target.update_project_config(...)

        # @api private
        #
        # @param client [Scalar::Client] a client whose requests return a raw response.
        def initialize(client:)
          @_target = Scalar::Resources::ScalarDocs.new(client: client)
        end
      end
    end
  end
end
