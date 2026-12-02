# frozen_string_literal: true

module Scalar
  module Resources
    class AccessGroups
      # Access Groups
      class Domains
        # Allow an exact email domain in a group. Requires docs edit permission. A group
        # supports up to 1000 domains.
        #
        # @overload create(slug, domain:, request_options: {})
        #
        # @param slug [String]
        # @param domain [String]
        # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Object]
        #
        # @see Scalar::Models::AccessGroups::DomainCreateParams
        def create(slug, params)
          parsed, options = Scalar::AccessGroups::DomainCreateParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["v1/access-groups/%1$s/domains", slug],
            body: parsed,
            model: Scalar::Internal::Type::Unknown,
            options: options
          )
        end

        # Remove an exact email domain from a group. Requires docs edit permission. Other
        # allowed domains and emails are preserved.
        #
        # @overload delete(slug, domain:, request_options: {})
        #
        # @param slug [String]
        # @param domain [String]
        # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Object]
        #
        # @see Scalar::Models::AccessGroups::DomainDeleteParams
        def delete(slug, params)
          parsed, options = Scalar::AccessGroups::DomainDeleteParams.dump_request(params)
          @client.request(
            method: :delete,
            path: ["v1/access-groups/%1$s/domains", slug],
            body: parsed,
            model: Scalar::Internal::Type::Unknown,
            options: options
          )
        end

        # This resource's methods that send a request, each returning a
        # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
        # Call `parse` on it for the value the ordinary method returns.
        #
        # @return [Scalar::Resources::AccessGroups::Domains::WithRawResponse]
        def with_raw_response
          @with_raw_response ||=
            Scalar::Resources::AccessGroups::Domains::WithRawResponse.new(client: @client.raw_response_client)
        end

        # @api private
        #
        # @param client [Scalar::Client]
        def initialize(client:)
          @client = client
        end

        # The methods of {Scalar::Resources::AccessGroups::Domains} that send a request,
        # each returning a {Scalar::Internal::RawResponse} that carries the HTTP status
        # and headers. Call `parse` on it for the value the ordinary method returns.
        class WithRawResponse
          # @see Scalar::Resources::AccessGroups::Domains#create
          #
          # @return [Scalar::Internal::RawResponse<Object>]
          def create(...) = @_target.create(...)

          # @see Scalar::Resources::AccessGroups::Domains#delete
          #
          # @return [Scalar::Internal::RawResponse<Object>]
          def delete(...) = @_target.delete(...)

          # @api private
          #
          # @param client [Scalar::Client] a client whose requests return a raw response.
          def initialize(client:)
            @_target = Scalar::Resources::AccessGroups::Domains.new(client: client)
          end
        end
      end
    end
  end
end
