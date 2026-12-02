# frozen_string_literal: true

module Scalar
  module Resources
    # Schemas
    class Schemas
      # Schemas
      # @return [Scalar::Resources::Schemas::Version]
      attr_reader :version

      # Schemas
      # @return [Scalar::Resources::Schemas::AccessGroup]
      attr_reader :access_group

      # Create a schema in a namespace.
      #
      # @overload create(namespace, document:, slug:, title:, version:, description: nil, is_private: nil, request_options: {})
      #
      # @param namespace [String]
      # @param document [String]
      # @param slug [String]
      # @param title [String]
      # @param version [String]
      # @param description [String]
      # @param is_private [Boolean]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::UID]
      #
      # @see Scalar::Models::SchemaCreateParams
      def create(namespace, params)
        parsed, options = Scalar::SchemaCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["v1/schemas/%1$s", namespace],
          body: parsed,
          model: Scalar::UID,
          options: options
        )
      end

      # Update schema metadata.
      #
      # @overload update(slug, namespace:, description: nil, is_private: nil, title: nil, request_options: {})
      #
      # @param slug [String] Path param
      #
      # @param namespace [String] Path param
      #
      # @param description [String] Body param
      #
      # @param is_private [Boolean] Body param
      #
      # @param title [String] Body param
      #
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Object]
      #
      # @see Scalar::Models::SchemaUpdateParams
      def update(slug, params)
        parsed, options = Scalar::SchemaUpdateParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            raise ArgumentError.new("missing required path argument #{_1}")
          end
        @client.request(
          method: :patch,
          path: ["v1/schemas/%1$s/%2$s", namespace, slug],
          body: parsed,
          model: Scalar::Internal::Type::Unknown,
          options: options
        )
      end

      # List schemas in a namespace.
      #
      # @overload list(namespace, request_options: {})
      #
      # @param namespace [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Array<Scalar::Models::Schema>]
      #
      # @see Scalar::Models::SchemaListParams
      def list(namespace, params = {})
        @client.request(
          method: :get,
          path: ["v1/schemas/%1$s", namespace],
          model: Scalar::Internal::Type::ArrayOf[Scalar::Schema],
          options: params[:request_options]
        )
      end

      # Delete a schema and all related versions.
      #
      # @overload delete(slug, namespace:, request_options: {})
      #
      # @param slug [String]
      # @param namespace [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Object]
      #
      # @see Scalar::Models::SchemaDeleteParams
      def delete(slug, params)
        parsed, options = Scalar::SchemaDeleteParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            raise ArgumentError.new("missing required path argument #{_1}")
          end
        @client.request(
          method: :delete,
          path: ["v1/schemas/%1$s/%2$s", namespace, slug],
          model: Scalar::Internal::Type::Unknown,
          options: options
        )
      end

      # This resource's methods that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
      # Call `parse` on it for the value the ordinary method returns.
      #
      # @return [Scalar::Resources::Schemas::WithRawResponse]
      def with_raw_response
        @with_raw_response ||=
          Scalar::Resources::Schemas::WithRawResponse.new(client: @client.raw_response_client)
      end

      # @api private
      #
      # @param client [Scalar::Client]
      def initialize(client:)
        @client = client
        @version = Scalar::Resources::Schemas::Version.new(client: client)
        @access_group = Scalar::Resources::Schemas::AccessGroup.new(client: client)
      end

      # The methods of {Scalar::Resources::Schemas} that send a request, each returning
      # a {Scalar::Internal::RawResponse} that carries the HTTP status and headers. Call
      # `parse` on it for the value the ordinary method returns.
      class WithRawResponse
        # @return [Scalar::Resources::Schemas::Version::WithRawResponse]
        attr_reader :version

        # @return [Scalar::Resources::Schemas::AccessGroup::WithRawResponse]
        attr_reader :access_group

        # @see Scalar::Resources::Schemas#create
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::UID>]
        def create(...) = @_target.create(...)

        # @see Scalar::Resources::Schemas#update
        #
        # @return [Scalar::Internal::RawResponse<Object>]
        def update(...) = @_target.update(...)

        # @see Scalar::Resources::Schemas#list
        #
        # @return [Scalar::Internal::RawResponse<Array<Scalar::Models::Schema>>]
        def list(...) = @_target.list(...)

        # @see Scalar::Resources::Schemas#delete
        #
        # @return [Scalar::Internal::RawResponse<Object>]
        def delete(...) = @_target.delete(...)

        # @api private
        #
        # @param client [Scalar::Client] a client whose requests return a raw response.
        def initialize(client:)
          @_target = Scalar::Resources::Schemas.new(client: client)
          @version = Scalar::Resources::Schemas::Version::WithRawResponse.new(client: client)
          @access_group = Scalar::Resources::Schemas::AccessGroup::WithRawResponse.new(client: client)
        end
      end
    end
  end
end
