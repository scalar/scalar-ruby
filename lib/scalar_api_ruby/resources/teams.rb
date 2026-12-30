# frozen_string_literal: true

module Scalar
  module Resources
    # Teams
    class Teams
      # Teams
      # @return [Scalar::Resources::Teams::Members]
      attr_reader :members

      # Teams
      # @return [Scalar::Resources::Teams::Invites]
      attr_reader :invites

      # List all available teams
      #
      # @overload list(request_options: {})
      #
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Array<Scalar::Models::Team>]
      #
      # @see Scalar::Models::TeamListParams
      def list(params = {})
        @client.request(
          method: :get,
          path: "v1/teams",
          model: Scalar::Internal::Type::ArrayOf[Scalar::Team],
          options: params[:request_options]
        )
      end

      # This resource's methods that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
      # Call `parse` on it for the value the ordinary method returns.
      #
      # @return [Scalar::Resources::Teams::WithRawResponse]
      def with_raw_response
        @with_raw_response ||=
          Scalar::Resources::Teams::WithRawResponse.new(client: @client.raw_response_client)
      end

      # @api private
      #
      # @param client [Scalar::Client]
      def initialize(client:)
        @client = client
        @members = Scalar::Resources::Teams::Members.new(client: client)
        @invites = Scalar::Resources::Teams::Invites.new(client: client)
      end

      # The methods of {Scalar::Resources::Teams} that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status and headers. Call
      # `parse` on it for the value the ordinary method returns.
      class WithRawResponse
        # @return [Scalar::Resources::Teams::Members::WithRawResponse]
        attr_reader :members

        # @return [Scalar::Resources::Teams::Invites::WithRawResponse]
        attr_reader :invites

        # @see Scalar::Resources::Teams#list
        #
        # @return [Scalar::Internal::RawResponse<Array<Scalar::Models::Team>>]
        def list(...) = @_target.list(...)

        # @api private
        #
        # @param client [Scalar::Client] a client whose requests return a raw response.
        def initialize(client:)
          @_target = Scalar::Resources::Teams.new(client: client)
          @members = Scalar::Resources::Teams::Members::WithRawResponse.new(client: client)
          @invites = Scalar::Resources::Teams::Invites::WithRawResponse.new(client: client)
        end
      end
    end
  end
end
