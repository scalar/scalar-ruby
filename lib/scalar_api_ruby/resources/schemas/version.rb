# frozen_string_literal: true

module Scalar
  module Resources
    class Schemas
      # Schemas
      class Version
        # Create a schema version.
        #
        # @overload create(slug, namespace:, document:, version:, force: nil, request_options: {})
        #
        # @param slug [String] Path param
        #
        # @param namespace [String] Path param
        #
        # @param document [String] Body param
        #
        # @param version [String] Body param
        #
        # @param force [Boolean] Body param
        #
        # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Scalar::Models::Schemas::VersionCreateResponse]
        #
        # @see Scalar::Models::Schemas::VersionCreateParams
        def create(slug, params)
          parsed, options = Scalar::Schemas::VersionCreateParams.dump_request(params)
          namespace =
            parsed.delete(:namespace) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :post,
            path: ["v1/schemas/%1$s/%2$s/version", namespace, slug],
            body: parsed,
            model: Scalar::Models::Schemas::VersionCreateResponse,
            options: options
          )
        end

        # Get a specific schema version document.
        #
        # @overload retrieve(semver, namespace:, slug:, request_options: {})
        #
        # @param semver [String]
        # @param namespace [String]
        # @param slug [String]
        # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [String]
        #
        # @see Scalar::Models::Schemas::VersionRetrieveParams
        def retrieve(semver, params)
          parsed, options = Scalar::Schemas::VersionRetrieveParams.dump_request(params)
          namespace =
            parsed.delete(:namespace) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          slug =
            parsed.delete(:slug) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :get,
            path: ["v1/schemas/%1$s/%2$s/version/%3$s", namespace, slug, semver],
            headers: {"accept" => "text/plain"},
            model: String,
            options: options
          )
        end

        # Delete a schema version.
        #
        # @overload delete(semver, namespace:, slug:, request_options: {})
        #
        # @param semver [String]
        # @param namespace [String]
        # @param slug [String]
        # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Object]
        #
        # @see Scalar::Models::Schemas::VersionDeleteParams
        def delete(semver, params)
          parsed, options = Scalar::Schemas::VersionDeleteParams.dump_request(params)
          namespace =
            parsed.delete(:namespace) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          slug =
            parsed.delete(:slug) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :delete,
            path: ["v1/schemas/%1$s/%2$s/version/%3$s", namespace, slug, semver],
            model: Scalar::Internal::Type::Unknown,
            options: options
          )
        end

        # This resource's methods that send a request, each returning a
        # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
        # Call `parse` on it for the value the ordinary method returns.
        #
        # @return [Scalar::Resources::Schemas::Version::WithRawResponse]
        def with_raw_response
          @with_raw_response ||=
            Scalar::Resources::Schemas::Version::WithRawResponse.new(client: @client.raw_response_client)
        end

        # @api private
        #
        # @param client [Scalar::Client]
        def initialize(client:)
          @client = client
        end

        # The methods of {Scalar::Resources::Schemas::Version} that send a request, each
        # returning a {Scalar::Internal::RawResponse} that carries the HTTP status and
        # headers. Call `parse` on it for the value the ordinary method returns.
        class WithRawResponse
          # @see Scalar::Resources::Schemas::Version#create
          #
          # @return [Scalar::Internal::RawResponse<Scalar::Models::Schemas::VersionCreateResponse>]
          def create(...) = @_target.create(...)

          # @see Scalar::Resources::Schemas::Version#retrieve
          #
          # @return [Scalar::Internal::RawResponse<String>]
          def retrieve(...) = @_target.retrieve(...)

          # @see Scalar::Resources::Schemas::Version#delete
          #
          # @return [Scalar::Internal::RawResponse<Object>]
          def delete(...) = @_target.delete(...)

          # @api private
          #
          # @param client [Scalar::Client] a client whose requests return a raw response.
          def initialize(client:)
            @_target = Scalar::Resources::Schemas::Version.new(client: client)
          end
        end
      end
    end
  end
end
