# typed: strong

module Scalar
  module Resources
    # Teams
    class Teams
      # Teams
      sig { returns(Scalar::Resources::Teams::Members) }
      attr_reader :members

      # Teams
      sig { returns(Scalar::Resources::Teams::Invites) }
      attr_reader :invites

      # List all available teams
      sig do
        params(request_options: Scalar::RequestOptions::OrHash).returns(
          T::Array[Scalar::Team]
        )
      end
      def list(request_options: {})
      end

      # This resource's methods that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
      # Call `parse` on it for the value the ordinary method returns.
      sig { returns(Scalar::Resources::Teams::WithRawResponse) }
      def with_raw_response
      end

      # @api private
      sig { params(client: Scalar::Client).returns(T.attached_class) }
      def self.new(client:)
      end

      # The methods of {Scalar::Resources::Teams} that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status and headers. Call
      # `parse` on it for the value the ordinary method returns.
      class WithRawResponse
        sig { returns(Scalar::Resources::Teams::Members::WithRawResponse) }
        attr_reader :members

        sig { returns(Scalar::Resources::Teams::Invites::WithRawResponse) }
        attr_reader :invites

        # See {Scalar::Resources::Teams#list}.
        sig do
          params(request_options: Scalar::RequestOptions::OrHash).returns(
            Scalar::Internal::RawResponse[T::Array[Scalar::Team]]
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
