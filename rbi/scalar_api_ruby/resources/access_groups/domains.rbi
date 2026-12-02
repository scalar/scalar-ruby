# typed: strong

module Scalar
  module Resources
    class AccessGroups
      # Access Groups
      class Domains
        # Allow an exact email domain in a group. Requires docs edit permission. A group
        # supports up to 1000 domains.
        sig do
          params(
            slug: String,
            domain: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(T.anything)
        end
        def create(slug, domain:, request_options: {})
        end

        # Remove an exact email domain from a group. Requires docs edit permission. Other
        # allowed domains and emails are preserved.
        sig do
          params(
            slug: String,
            domain: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(T.anything)
        end
        def delete(slug, domain:, request_options: {})
        end

        # This resource's methods that send a request, each returning a
        # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
        # Call `parse` on it for the value the ordinary method returns.
        sig do
          returns(Scalar::Resources::AccessGroups::Domains::WithRawResponse)
        end
        def with_raw_response
        end

        # @api private
        sig { params(client: Scalar::Client).returns(T.attached_class) }
        def self.new(client:)
        end

        # The methods of {Scalar::Resources::AccessGroups::Domains} that send a request,
        # each returning a {Scalar::Internal::RawResponse} that carries the HTTP status
        # and headers. Call `parse` on it for the value the ordinary method returns.
        class WithRawResponse
          # See {Scalar::Resources::AccessGroups::Domains#create}.
          sig do
            params(
              slug: String,
              domain: String,
              request_options: Scalar::RequestOptions::OrHash
            ).returns(Scalar::Internal::RawResponse[T.anything])
          end
          def create(slug, domain:, request_options: {})
          end

          # See {Scalar::Resources::AccessGroups::Domains#delete}.
          sig do
            params(
              slug: String,
              domain: String,
              request_options: Scalar::RequestOptions::OrHash
            ).returns(Scalar::Internal::RawResponse[T.anything])
          end
          def delete(slug, domain:, request_options: {})
          end

          # @api private
          sig { params(client: Scalar::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end
      end
    end
  end
end
