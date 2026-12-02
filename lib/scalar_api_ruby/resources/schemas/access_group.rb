# frozen_string_literal: true

module Scalar
  module Resources
    class Schemas
      # Schemas
      class AccessGroup
        # Add an access group to a schema.
        #
        # @overload create(slug, access_group_slug:, namespace:, request_options: {})
        #
        # @param slug [String] Path param
        #
        # @param access_group_slug [String] Body param
        #
        # @param namespace [String] Path param
        #
        # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Object]
        #
        # @see Scalar::Models::Schemas::AccessGroupCreateParams
        def create(slug, params)
          parsed, options = Scalar::Schemas::AccessGroupCreateParams.dump_request(params)
          namespace =
            parsed.delete(:namespace) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :post,
            path: ["v1/schemas/%1$s/%2$s/access-group", namespace, slug],
            body: parsed,
            model: Scalar::Internal::Type::Unknown,
            options: options
          )
        end

        # Remove an access group from a schema.
        #
        # @overload delete(slug, access_group_slug:, namespace:, request_options: {})
        #
        # @param slug [String] Path param
        #
        # @param access_group_slug [String] Body param
        #
        # @param namespace [String] Path param
        #
        # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Object]
        #
        # @see Scalar::Models::Schemas::AccessGroupDeleteParams
        def delete(slug, params)
          parsed, options = Scalar::Schemas::AccessGroupDeleteParams.dump_request(params)
          namespace =
            parsed.delete(:namespace) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :delete,
            path: ["v1/schemas/%1$s/%2$s/access-group", namespace, slug],
            body: parsed,
            model: Scalar::Internal::Type::Unknown,
            options: options
          )
        end

        # This resource's methods that send a request, each returning a
        # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
        # Call `parse` on it for the value the ordinary method returns.
        #
        # @return [Scalar::Resources::Schemas::AccessGroup::WithRawResponse]
        def with_raw_response
          @with_raw_response ||=
            Scalar::Resources::Schemas::AccessGroup::WithRawResponse.new(client: @client.raw_response_client)
        end

        # @api private
        #
        # @param client [Scalar::Client]
        def initialize(client:)
          @client = client
        end

        # The methods of {Scalar::Resources::Schemas::AccessGroup} that send a request,
        # each returning a {Scalar::Internal::RawResponse} that carries the HTTP status
        # and headers. Call `parse` on it for the value the ordinary method returns.
        class WithRawResponse
          # @see Scalar::Resources::Schemas::AccessGroup#create
          #
          # @return [Scalar::Internal::RawResponse<Object>]
          def create(...) = @_target.create(...)

          # @see Scalar::Resources::Schemas::AccessGroup#delete
          #
          # @return [Scalar::Internal::RawResponse<Object>]
          def delete(...) = @_target.delete(...)

          # @api private
          #
          # @param client [Scalar::Client] a client whose requests return a raw response.
          def initialize(client:)
            @_target = Scalar::Resources::Schemas::AccessGroup.new(client: client)
          end
        end
      end
    end
  end
end
