# frozen_string_literal: true

module Scalar
  module Resources
    # Login Portals
    class LoginPortals
      # Create a login portal for the current team.
      #
      # @overload create(email:, page:, slug:, title:, request_options: {})
      #
      # @param email [Scalar::Models::LoginPortalEmail]
      # @param page [Scalar::Models::LoginPortalPage]
      # @param slug [String]
      # @param title [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::UID]
      #
      # @see Scalar::Models::LoginPortalCreateParams
      def create(params)
        parsed, options = Scalar::LoginPortalCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "v1/login-portals",
          body: parsed,
          model: Scalar::UID,
          options: options
        )
      end

      # Get a login portal by slug.
      #
      # @overload retrieve(slug, request_options: {})
      #
      # @param slug [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Scalar::Models::LoginPortalRetrieveResponse]
      #
      # @see Scalar::Models::LoginPortalRetrieveParams
      def retrieve(slug, params = {})
        @client.request(
          method: :get,
          path: ["v1/login-portals/%1$s", slug],
          model: Scalar::Models::LoginPortalRetrieveResponse,
          options: params[:request_options]
        )
      end

      # Update metadata for a login portal.
      #
      # @overload update(slug, title: nil, request_options: {})
      #
      # @param slug [String]
      # @param title [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Object]
      #
      # @see Scalar::Models::LoginPortalUpdateParams
      def update(slug, params = {})
        parsed, options = Scalar::LoginPortalUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["v1/login-portals/%1$s", slug],
          body: parsed,
          model: Scalar::Internal::Type::Unknown,
          options: options
        )
      end

      # List all login portals for the current team.
      #
      # @overload list(request_options: {})
      #
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Array<Scalar::Models::LoginPortal>]
      #
      # @see Scalar::Models::LoginPortalListParams
      def list(params = {})
        @client.request(
          method: :get,
          path: "v1/login-portals",
          model: Scalar::Internal::Type::ArrayOf[Scalar::LoginPortal],
          options: params[:request_options]
        )
      end

      # Delete a login portal.
      #
      # @overload delete(slug, request_options: {})
      #
      # @param slug [String]
      # @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Object]
      #
      # @see Scalar::Models::LoginPortalDeleteParams
      def delete(slug, params = {})
        @client.request(
          method: :delete,
          path: ["v1/login-portals/%1$s", slug],
          model: Scalar::Internal::Type::Unknown,
          options: params[:request_options]
        )
      end

      # This resource's methods that send a request, each returning a
      # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
      # Call `parse` on it for the value the ordinary method returns.
      #
      # @return [Scalar::Resources::LoginPortals::WithRawResponse]
      def with_raw_response
        @with_raw_response ||=
          Scalar::Resources::LoginPortals::WithRawResponse.new(client: @client.raw_response_client)
      end

      # @api private
      #
      # @param client [Scalar::Client]
      def initialize(client:)
        @client = client
      end

      # The methods of {Scalar::Resources::LoginPortals} that send a request, each
      # returning a {Scalar::Internal::RawResponse} that carries the HTTP status and
      # headers. Call `parse` on it for the value the ordinary method returns.
      class WithRawResponse
        # @see Scalar::Resources::LoginPortals#create
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::UID>]
        def create(...) = @_target.create(...)

        # @see Scalar::Resources::LoginPortals#retrieve
        #
        # @return [Scalar::Internal::RawResponse<Scalar::Models::LoginPortalRetrieveResponse>]
        def retrieve(...) = @_target.retrieve(...)

        # @see Scalar::Resources::LoginPortals#update
        #
        # @return [Scalar::Internal::RawResponse<Object>]
        def update(...) = @_target.update(...)

        # @see Scalar::Resources::LoginPortals#list
        #
        # @return [Scalar::Internal::RawResponse<Array<Scalar::Models::LoginPortal>>]
        def list(...) = @_target.list(...)

        # @see Scalar::Resources::LoginPortals#delete
        #
        # @return [Scalar::Internal::RawResponse<Object>]
        def delete(...) = @_target.delete(...)

        # @api private
        #
        # @param client [Scalar::Client] a client whose requests return a raw response.
        def initialize(client:)
          @_target = Scalar::Resources::LoginPortals.new(client: client)
        end
      end
    end
  end
end
