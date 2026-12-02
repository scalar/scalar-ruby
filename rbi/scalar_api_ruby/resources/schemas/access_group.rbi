# typed: strong

module Scalar
  module Resources
    class Schemas
      # Schemas
      class AccessGroup
        # Add an access group to a schema.
        sig do
          params(
            slug: String,
            access_group_slug: String,
            namespace: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(T.anything)
        end
        def create(
          # Path param
          slug,
          # Body param
          access_group_slug:,
          # Path param
          namespace:,
          request_options: {}
        )
        end

        # Remove an access group from a schema.
        sig do
          params(
            slug: String,
            access_group_slug: String,
            namespace: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(T.anything)
        end
        def delete(
          # Path param
          slug,
          # Body param
          access_group_slug:,
          # Path param
          namespace:,
          request_options: {}
        )
        end

        # This resource's methods that send a request, each returning a
        # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
        # Call `parse` on it for the value the ordinary method returns.
        sig do
          returns(Scalar::Resources::Schemas::AccessGroup::WithRawResponse)
        end
        def with_raw_response
        end

        # @api private
        sig { params(client: Scalar::Client).returns(T.attached_class) }
        def self.new(client:)
        end

        # The methods of {Scalar::Resources::Schemas::AccessGroup} that send a request,
        # each returning a {Scalar::Internal::RawResponse} that carries the HTTP status
        # and headers. Call `parse` on it for the value the ordinary method returns.
        class WithRawResponse
          # See {Scalar::Resources::Schemas::AccessGroup#create}.
          sig do
            params(
              slug: String,
              access_group_slug: String,
              namespace: String,
              request_options: Scalar::RequestOptions::OrHash
            ).returns(Scalar::Internal::RawResponse[T.anything])
          end
          def create(
            # Path param
            slug,
            # Body param
            access_group_slug:,
            # Path param
            namespace:,
            request_options: {}
          )
          end

          # See {Scalar::Resources::Schemas::AccessGroup#delete}.
          sig do
            params(
              slug: String,
              access_group_slug: String,
              namespace: String,
              request_options: Scalar::RequestOptions::OrHash
            ).returns(Scalar::Internal::RawResponse[T.anything])
          end
          def delete(
            # Path param
            slug,
            # Body param
            access_group_slug:,
            # Path param
            namespace:,
            request_options: {}
          )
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
