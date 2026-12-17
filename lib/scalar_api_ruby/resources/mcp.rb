# frozen_string_literal: true

module Scalar
  module Resources
    class Mcp
      # MCP
      # @return [Scalar::Resources::Mcp::Servers]
      attr_reader :servers

      # This resource's methods that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
      # Call `parse` on it for the value the ordinary method returns.
      #
      # @return [Scalar::Resources::Mcp::WithRawResponse]
      def with_raw_response
        @with_raw_response ||=
          Scalar::Resources::Mcp::WithRawResponse.new(client: @client.raw_response_client)
      end

      # @api private
      #
      # @param client [Scalar::Client]
      def initialize(client:)
        @client = client
        @servers = Scalar::Resources::Mcp::Servers.new(client: client)
      end

      # The methods of {Scalar::Resources::Mcp} that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status and headers. Call
      # `parse` on it for the value the ordinary method returns.
      class WithRawResponse
        # @return [Scalar::Resources::Mcp::Servers::WithRawResponse]
        attr_reader :servers

        # @api private
        #
        # @param client [Scalar::Client] a client whose requests return a raw response.
        def initialize(client:)
          @_target = Scalar::Resources::Mcp.new(client: client)
          @servers = Scalar::Resources::Mcp::Servers::WithRawResponse.new(client: client)
        end
      end
    end
  end
end
