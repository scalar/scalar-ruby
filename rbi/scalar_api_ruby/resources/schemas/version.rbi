# typed: strong

module Scalar
  module Resources
    class Schemas
      # Schemas
      class Version
        # Create a schema version.
        sig do
          params(
            slug: String,
            namespace: String,
            document: String,
            version: String,
            force: T::Boolean,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(Scalar::Models::Schemas::VersionCreateResponse)
        end
        def create(
          # Path param
          slug,
          # Path param
          namespace:,
          # Body param
          document:,
          # Body param
          version:,
          # Body param
          force: nil,
          request_options: {}
        )
        end

        # Get a specific schema version document.
        sig do
          params(
            semver: String,
            namespace: String,
            slug: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(String)
        end
        def retrieve(semver, namespace:, slug:, request_options: {})
        end

        # Delete a schema version.
        sig do
          params(
            semver: String,
            namespace: String,
            slug: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(T.anything)
        end
        def delete(semver, namespace:, slug:, request_options: {})
        end

        # This resource's methods that send a request, each returning a
        # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
        # Call `parse` on it for the value the ordinary method returns.
        sig { returns(Scalar::Resources::Schemas::Version::WithRawResponse) }
        def with_raw_response
        end

        # @api private
        sig { params(client: Scalar::Client).returns(T.attached_class) }
        def self.new(client:)
        end

        # The methods of {Scalar::Resources::Schemas::Version} that send a request, each
        # returning a {Scalar::Internal::RawResponse} that carries the HTTP status and
        # headers. Call `parse` on it for the value the ordinary method returns.
        class WithRawResponse
          # See {Scalar::Resources::Schemas::Version#create}.
          sig do
            params(
              slug: String,
              namespace: String,
              document: String,
              version: String,
              force: T::Boolean,
              request_options: Scalar::RequestOptions::OrHash
            ).returns(
              Scalar::Internal::RawResponse[Scalar::Models::Schemas::VersionCreateResponse]
            )
          end
          def create(
            # Path param
            slug,
            # Path param
            namespace:,
            # Body param
            document:,
            # Body param
            version:,
            # Body param
            force: nil,
            request_options: {}
          )
          end

          # See {Scalar::Resources::Schemas::Version#retrieve}.
          sig do
            params(
              semver: String,
              namespace: String,
              slug: String,
              request_options: Scalar::RequestOptions::OrHash
            ).returns(Scalar::Internal::RawResponse[String])
          end
          def retrieve(semver, namespace:, slug:, request_options: {})
          end

          # See {Scalar::Resources::Schemas::Version#delete}.
          sig do
            params(
              semver: String,
              namespace: String,
              slug: String,
              request_options: Scalar::RequestOptions::OrHash
            ).returns(Scalar::Internal::RawResponse[T.anything])
          end
          def delete(semver, namespace:, slug:, request_options: {})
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
