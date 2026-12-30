# frozen_string_literal: true

module Scalar
  module Resources
    # Authentication
    class Authentication
      # Exchange an API key for an access token.
      #
      # @overload exchange_personal_token(personal_token:, request_options: {})
      #
      # @param personal_token [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::AuthenticationExchangePersonalTokenResponse]
      #
      # @see Scalar::Models::AuthenticationExchangePersonalTokenParams
      def exchange_personal_token(params)
        parsed, options = Scalar::AuthenticationExchangePersonalTokenParams.dump_request(params)
        @client.request(
          method: :post,
          path: "v1/auth/exchange",
          body: parsed,
          model: Scalar::Models::AuthenticationExchangePersonalTokenResponse,
          options: options
        )
      end

      # Get the authenticated user, including their available teams and theme, and the
      # team and role this token acts with.
      #
      # @overload list_current_user(request_options: {})
      #
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::User]
      #
      # @see Scalar::Models::AuthenticationListCurrentUserParams
      def list_current_user(params = {})
        @client.request(
          method: :get,
          path: "v1/auth/me",
          model: Scalar::User,
          options: params[:request_options]
        )
      end

      # This resource's methods that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
      # Call `parse` on it for the value the ordinary method returns.
      #
      # @return [Scalar::Resources::Authentication::WithRawResponse]
      def with_raw_response
        @with_raw_response ||=
          Scalar::Resources::Authentication::WithRawResponse.new(client: @client.raw_response_client)
      end

      # @api private
      #
      # @param client [Scalar::Client]
      def initialize(client:)
        @client = client
      end

      # The methods of {Scalar::Resources::Authentication} that send a request, each
      # returning a {Scalar::Internal::RawResponse} that carries the HTTP status and
      # headers. Call `parse` on it for the value the ordinary method returns.
      class WithRawResponse
        # @see Scalar::Resources::Authentication#exchange_personal_token
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::AuthenticationExchangePersonalTokenResponse>]
        def exchange_personal_token(...) = @_target.exchange_personal_token(...)

        # @see Scalar::Resources::Authentication#list_current_user
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::User>]
        def list_current_user(...) = @_target.list_current_user(...)

        # @api private
        #
        # @param client [Scalar::Client] a client whose requests return a raw response.
        def initialize(client:)
          @_target = Scalar::Resources::Authentication.new(client: client)
        end
      end
    end
  end
end
