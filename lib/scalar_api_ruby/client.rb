# frozen_string_literal: true

module Scalar
  # The API client: it holds the base URL, timeout and retry settings, and every resource and
  # operation is reached through it.
  class Client < Scalar::Internal::Transport::BaseClient
    # Default max number of retries to attempt after a failed retryable request.
    DEFAULT_MAX_RETRIES = 2

    # Default per-request timeout.
    DEFAULT_TIMEOUT_IN_SECONDS = 60.0

    # Default initial retry delay in seconds.
    # Overall delay is calculated using exponential backoff + jitter.
    DEFAULT_INITIAL_RETRY_DELAY = 0.5

    # Default max retry delay in seconds.
    DEFAULT_MAX_RETRY_DELAY = 8.0

    # @return [String, nil]
    def bearer_auth = resolved_credential(:bearer_auth)

    # @return [String, nil]
    def o_auth2 = resolved_credential(:o_auth2)

    # Registry
    # @return [Scalar::Resources::Registry]
    attr_reader :registry

    # Schemas
    # @return [Scalar::Resources::Schemas]
    attr_reader :schemas

    # Login Portals
    # @return [Scalar::Resources::LoginPortals]
    attr_reader :login_portals

    # Access Groups
    # @return [Scalar::Resources::AccessGroups]
    attr_reader :access_groups

    # Rules
    # @return [Scalar::Resources::Rules]
    attr_reader :rules

    # Themes
    # @return [Scalar::Resources::Themes]
    attr_reader :themes

    # Teams
    # @return [Scalar::Resources::Teams]
    attr_reader :teams

    # Scalar Docs
    # @return [Scalar::Resources::ScalarDocs]
    attr_reader :scalar_docs

    # Namespaces
    # @return [Scalar::Resources::Namespaces]
    attr_reader :namespaces

    # Authentication
    # @return [Scalar::Resources::Authentication]
    attr_reader :authentication

    # SDKs
    # @return [Scalar::Resources::Sdks]
    attr_reader :sdks

    # @return [Scalar::Resources::Mcp]
    attr_reader :mcp

    # The methods of this client and its resources that send a request, each returning
    # a {Scalar::Internal::RawResponse} that carries the HTTP status and headers. Call
    # `parse` on it for the value the ordinary method returns.
    #
    # @return [Scalar::Client::WithRawResponse]
    def with_raw_response
      @with_raw_response ||= Scalar::Client::WithRawResponse.new(client: raw_response_client)
    end

    # Creates and returns a new client for interacting with the API.
    #
    # @param bearer_auth [String, Proc, nil] Defaults to `ENV["BEARER_AUTH"]`. A `Proc` (or anything responding to `call`) is
    # called for the value on each request.
    #
    # @param o_auth2 [String, Proc, nil] Defaults to `ENV["SCALAR_OAUTH_TOKEN"]`. A `Proc` (or anything responding to
    # `call`) is called for the value on each request.
    #
    # @param base_url [String, nil] Override the default base URL for the API, e.g.,
    # `"https://api.example.com/v2/"`. Defaults to `ENV["SCALAR_BASE_URL"]`
    #
    # @param max_retries [Integer] Max number of retries to attempt after a failed retryable request.
    #
    # @param timeout [Float]
    #
    # @param initial_retry_delay [Float]
    #
    # @param max_retry_delay [Float]
    def initialize(
      bearer_auth: ENV["BEARER_AUTH"],
      o_auth2: ENV["SCALAR_OAUTH_TOKEN"],
      base_url: ENV["SCALAR_BASE_URL"],
      max_retries: self.class::DEFAULT_MAX_RETRIES,
      timeout: self.class::DEFAULT_TIMEOUT_IN_SECONDS,
      initial_retry_delay: self.class::DEFAULT_INITIAL_RETRY_DELAY,
      max_retry_delay: self.class::DEFAULT_MAX_RETRY_DELAY
    )
      base_url ||= "https://access.scalar.com"

      headers = {}
      custom_headers_env = ENV["SCALAR_CUSTOM_HEADERS"]
      unless custom_headers_env.nil?
        parsed = {}
        custom_headers_env.split("\n").each do |line|
          colon = line.index(":")
          parsed[line[0...colon].strip] = line[(colon + 1)..].strip unless colon.nil?
        end
        headers = parsed.merge(headers)
      end

      @bearer_auth = bearer_auth.respond_to?(:call) ? bearer_auth : bearer_auth&.to_s
      @o_auth2 = o_auth2.respond_to?(:call) ? o_auth2 : o_auth2&.to_s

      super(
        base_url: base_url,
        timeout: timeout,
        max_retries: max_retries,
        initial_retry_delay: initial_retry_delay,
        max_retry_delay: max_retry_delay,
        headers: headers
      )

      @registry = Scalar::Resources::Registry.new(client: self)
      @schemas = Scalar::Resources::Schemas.new(client: self)
      @login_portals = Scalar::Resources::LoginPortals.new(client: self)
      @access_groups = Scalar::Resources::AccessGroups.new(client: self)
      @rules = Scalar::Resources::Rules.new(client: self)
      @themes = Scalar::Resources::Themes.new(client: self)
      @teams = Scalar::Resources::Teams.new(client: self)
      @scalar_docs = Scalar::Resources::ScalarDocs.new(client: self)
      @namespaces = Scalar::Resources::Namespaces.new(client: self)
      @authentication = Scalar::Resources::Authentication.new(client: self)
      @sdks = Scalar::Resources::Sdks.new(client: self)
      @mcp = Scalar::Resources::Mcp.new(client: self)
    end

    # The methods of {Scalar::Client} that send a request, each returning a
    # {Scalar::Internal::RawResponse} that carries the HTTP status and headers. Call
    # `parse` on it for the value the ordinary method returns.
    class WithRawResponse
      # @return [Scalar::Resources::Registry::WithRawResponse]
      attr_reader :registry

      # @return [Scalar::Resources::Schemas::WithRawResponse]
      attr_reader :schemas

      # @return [Scalar::Resources::LoginPortals::WithRawResponse]
      attr_reader :login_portals

      # @return [Scalar::Resources::AccessGroups::WithRawResponse]
      attr_reader :access_groups

      # @return [Scalar::Resources::Rules::WithRawResponse]
      attr_reader :rules

      # @return [Scalar::Resources::Themes::WithRawResponse]
      attr_reader :themes

      # @return [Scalar::Resources::Teams::WithRawResponse]
      attr_reader :teams

      # @return [Scalar::Resources::ScalarDocs::WithRawResponse]
      attr_reader :scalar_docs

      # @return [Scalar::Resources::Namespaces::WithRawResponse]
      attr_reader :namespaces

      # @return [Scalar::Resources::Authentication::WithRawResponse]
      attr_reader :authentication

      # @return [Scalar::Resources::Sdks::WithRawResponse]
      attr_reader :sdks

      # @return [Scalar::Resources::Mcp::WithRawResponse]
      attr_reader :mcp

      # @api private
      #
      # @param client [Scalar::Client] a client whose requests return a raw response.
      def initialize(client:)
        @_target = client
        @registry = Scalar::Resources::Registry::WithRawResponse.new(client: client)
        @schemas = Scalar::Resources::Schemas::WithRawResponse.new(client: client)
        @login_portals = Scalar::Resources::LoginPortals::WithRawResponse.new(client: client)
        @access_groups = Scalar::Resources::AccessGroups::WithRawResponse.new(client: client)
        @rules = Scalar::Resources::Rules::WithRawResponse.new(client: client)
        @themes = Scalar::Resources::Themes::WithRawResponse.new(client: client)
        @teams = Scalar::Resources::Teams::WithRawResponse.new(client: client)
        @scalar_docs = Scalar::Resources::ScalarDocs::WithRawResponse.new(client: client)
        @namespaces = Scalar::Resources::Namespaces::WithRawResponse.new(client: client)
        @authentication = Scalar::Resources::Authentication::WithRawResponse.new(client: client)
        @sdks = Scalar::Resources::Sdks::WithRawResponse.new(client: client)
        @mcp = Scalar::Resources::Mcp::WithRawResponse.new(client: client)
      end
    end

    private

    # @api private
    #
    # @return [Hash{String=>String}]
    def auth_headers
      { **auth_bearer_auth, **auth_o_auth2 }
    end

    # @api private
    #
    # @return [Hash{String=>String}]
    def auth_bearer_auth
      token = resolved_credential(:bearer_auth)
      return {} if token.to_s.empty?

      { "authorization" => "Bearer #{token}" }
    end

    # @api private
    #
    # @return [Hash{String=>String}]
    def auth_o_auth2
      token = resolved_credential(:o_auth2)
      return {} if token.to_s.empty?

      { "authorization" => "Bearer #{token}" }
    end

    # @api private
    #
    # @return [Array<String>]
    def auth_header_keys = ["authorization"]
  end
end
