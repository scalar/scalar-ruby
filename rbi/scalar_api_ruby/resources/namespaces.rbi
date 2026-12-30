# typed: strong

module Scalar
  module Resources
    # Namespaces
    class Namespaces
      # Get all namespaces for the current team
      sig do
        params(request_options: Scalar::RequestOptions::OrHash).returns(String)
      end
      def list(request_options: {})
      end

      # This resource's methods that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
      # Call `parse` on it for the value the ordinary method returns.
      sig { returns(Scalar::Resources::Namespaces::WithRawResponse) }
      def with_raw_response
      end

      # @api private
      sig { params(client: Scalar::Client).returns(T.attached_class) }
      def self.new(client:)
      end

      # The methods of {Scalar::Resources::Namespaces} that send a request, each
      # returning a {Scalar::Internal::RawResponse} that carries the HTTP status and
      # headers. Call `parse` on it for the value the ordinary method returns.
      class WithRawResponse
        # See {Scalar::Resources::Namespaces#list}.
        sig do
          params(request_options: Scalar::RequestOptions::OrHash).returns(
            Scalar::Internal::RawResponse[String]
          )
        end
        def list(request_options: {})
        end

        # @api private
        sig { params(client: Scalar::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
