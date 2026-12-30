# typed: strong

module Scalar
  module Resources
    # Authentication
    class Authentication
      # Exchange an API key for an access token.
      sig do
        params(
          personal_token: String,
          request_options: Scalar::RequestOptions::OrHash
        ).returns(Scalar::Models::AuthenticationExchangePersonalTokenResponse)
      end
      def exchange_personal_token(personal_token:, request_options: {})
      end

      # Get the authenticated user, including their available teams and theme, and the
      # team and role this token acts with.
      sig do
        params(request_options: Scalar::RequestOptions::OrHash).returns(
          Scalar::User
        )
      end
      def list_current_user(request_options: {})
      end

      # This resource's methods that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
      # Call `parse` on it for the value the ordinary method returns.
      sig { returns(Scalar::Resources::Authentication::WithRawResponse) }
      def with_raw_response
      end

      # @api private
      sig { params(client: Scalar::Client).returns(T.attached_class) }
      def self.new(client:)
      end

      # The methods of {Scalar::Resources::Authentication} that send a request, each
      # returning a {Scalar::Internal::RawResponse} that carries the HTTP status and
      # headers. Call `parse` on it for the value the ordinary method returns.
      class WithRawResponse
        # See {Scalar::Resources::Authentication#exchange_personal_token}.
        sig do
          params(
            personal_token: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(
            Scalar::Internal::RawResponse[Scalar::Models::AuthenticationExchangePersonalTokenResponse]
          )
        end
        def exchange_personal_token(personal_token:, request_options: {})
        end

        # See {Scalar::Resources::Authentication#list_current_user}.
        sig do
          params(request_options: Scalar::RequestOptions::OrHash).returns(
            Scalar::Internal::RawResponse[Scalar::User]
          )
        end
        def list_current_user(request_options: {})
        end

        # @api private
        sig { params(client: Scalar::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
