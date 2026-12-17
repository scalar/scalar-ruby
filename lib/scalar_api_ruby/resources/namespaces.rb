# frozen_string_literal: true

module Scalar
  module Resources
    # Namespaces
    class Namespaces
      # Get all namespaces for the current team
      #
      # @overload list(request_options: {})
      #
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [String]
      #
      # @see Scalar::Models::NamespaceListParams
      def list(params = {})
        @client.request(method: :get, path: "v1/namespaces", model: String, options: params[:request_options])
      end

      # This resource's methods that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
      # Call `parse` on it for the value the ordinary method returns.
      #
      # @return [Scalar::Resources::Namespaces::WithRawResponse]
      def with_raw_response
        @with_raw_response ||=
          Scalar::Resources::Namespaces::WithRawResponse.new(client: @client.raw_response_client)
      end

      # @api private
      #
      # @param client [Scalar::Client]
      def initialize(client:)
        @client = client
      end

      # The methods of {Scalar::Resources::Namespaces} that send a request, each
      # returning a {Scalar::Internal::RawResponse} that carries the HTTP status and
      # headers. Call `parse` on it for the value the ordinary method returns.
      class WithRawResponse
        # @see Scalar::Resources::Namespaces#list
        #
        # @return [Scalar::Internal::RawResponse<String>]
        def list(...) = @_target.list(...)

        # @api private
        #
        # @param client [Scalar::Client] a client whose requests return a raw response.
        def initialize(client:)
          @_target = Scalar::Resources::Namespaces.new(client: client)
        end
      end
    end
  end
end
