# frozen_string_literal: true

module Scalar
  module Resources
    class Mcp
      # MCP
      class Servers
        # Create an MCP server linking the API documents of the named versions and the
        # named docs projects. The server builds from each linked document’s versions, not
        # only the version named.
        #
        # @overload create(name:, project_uids: nil, slug: nil, version_uids: nil, request_options: {})
        #
        # @param name [String]
        # @param project_uids [Array<String>]
        # @param slug [String]
        # @param version_uids [Array<String>]
        # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Scalar::Models::Mcp::ServerCreateResponse]
        #
        # @see Scalar::Models::Mcp::ServerCreateParams
        def create(params)
          parsed, options = Scalar::Mcp::ServerCreateParams.dump_request(params)
          @client.request(
            method: :post,
            path: "v1/mcp/servers",
            body: parsed,
            model: Scalar::Models::Mcp::ServerCreateResponse,
            options: options
          )
        end

        # List every MCP server on the team, each with its environments and the version
        # tag a request that names no version gets there.
        #
        # @overload list(request_options: {})
        #
        # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Array<Scalar::Models::Mcp::ServerListResponseItem>]
        #
        # @see Scalar::Models::Mcp::ServerListParams
        def list(params = {})
          @client.request(
            method: :get,
            path: "v1/mcp/servers",
            model: Scalar::Internal::Type::ArrayOf[Scalar::Models::Mcp::ServerListResponseItem],
            options: params[:request_options]
          )
        end

        # This resource's methods that send a request, each returning a
        # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
        # Call `parse` on it for the value the ordinary method returns.
        #
        # @return [Scalar::Resources::Mcp::Servers::WithRawResponse]
        def with_raw_response
          @with_raw_response ||=
            Scalar::Resources::Mcp::Servers::WithRawResponse.new(client: @client.raw_response_client)
        end

        # @api private
        #
        # @param client [Scalar::Client]
        def initialize(client:)
          @client = client
        end

        # The methods of {Scalar::Resources::Mcp::Servers} that send a request, each
        # returning a {Scalar::Internal::RawResponse} that carries the HTTP status and
        # headers. Call `parse` on it for the value the ordinary method returns.
        class WithRawResponse
          # @see Scalar::Resources::Mcp::Servers#create
          #
          # @return [Scalar::Internal::RawResponse<Scalar::Models::Mcp::ServerCreateResponse>]
          def create(...) = @_target.create(...)

          # @see Scalar::Resources::Mcp::Servers#list
          #
          # @return [Scalar::Internal::RawResponse<Array<Scalar::Models::Mcp::ServerListResponseItem>>]
          def list(...) = @_target.list(...)

          # @api private
          #
          # @param client [Scalar::Client] a client whose requests return a raw response.
          def initialize(client:)
            @_target = Scalar::Resources::Mcp::Servers.new(client: client)
          end
        end
      end
    end
  end
end
