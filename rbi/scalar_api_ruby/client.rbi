# typed: strong

module Scalar
  class Client < Scalar::Internal::Transport::BaseClient
    DEFAULT_MAX_RETRIES = 2

    DEFAULT_TIMEOUT_IN_SECONDS = T.let(60.0, Float)

    DEFAULT_INITIAL_RETRY_DELAY = T.let(0.5, Float)

    DEFAULT_MAX_RETRY_DELAY = T.let(8.0, Float)

    sig { returns(T.nilable(String)) }
    def bearer_auth
    end

    sig { returns(T.nilable(String)) }
    def o_auth2
    end

    # Registry
    sig { returns(Scalar::Resources::Registry) }
    attr_reader :registry

    # Schemas
    sig { returns(Scalar::Resources::Schemas) }
    attr_reader :schemas

    # Login Portals
    sig { returns(Scalar::Resources::LoginPortals) }
    attr_reader :login_portals

    # Access Groups
    sig { returns(Scalar::Resources::AccessGroups) }
    attr_reader :access_groups

    # Rules
    sig { returns(Scalar::Resources::Rules) }
    attr_reader :rules

    # Themes
    sig { returns(Scalar::Resources::Themes) }
    attr_reader :themes

    # Teams
    sig { returns(Scalar::Resources::Teams) }
    attr_reader :teams

    # Scalar Docs
    sig { returns(Scalar::Resources::ScalarDocs) }
    attr_reader :scalar_docs

    # Namespaces
    sig { returns(Scalar::Resources::Namespaces) }
    attr_reader :namespaces

    # Authentication
    sig { returns(Scalar::Resources::Authentication) }
    attr_reader :authentication

    # SDKs
    sig { returns(Scalar::Resources::Sdks) }
    attr_reader :sdks

    sig { returns(Scalar::Resources::Mcp) }
    attr_reader :mcp

    # The methods of this client and its resources that send a request, each returning
    # a raw response that carries the HTTP status and headers.
    sig { returns(Scalar::Client::WithRawResponse) }
    def with_raw_response
    end

    # @api private
    sig { override.returns(T::Hash[String, String]) }
    private def auth_headers
    end

    # @api private
    sig { override.returns(T::Array[String]) }
    private def auth_header_keys
    end

    # Creates and returns a new client for interacting with the API.
    sig do
      params(
        bearer_auth: T.nilable(T.any(String, T.proc.returns(String))),
        o_auth2: T.nilable(T.any(String, T.proc.returns(String))),
        base_url: T.nilable(String),
        max_retries: Integer,
        timeout: Float,
        initial_retry_delay: Float,
        max_retry_delay: Float
      ).returns(T.attached_class)
    end
    def self.new(
      # Defaults to `ENV["BEARER_AUTH"]`
      bearer_auth: ENV["BEARER_AUTH"],
      # Defaults to `ENV["SCALAR_OAUTH_TOKEN"]`
      o_auth2: ENV["SCALAR_OAUTH_TOKEN"],
      # Override the default base URL for the API, e.g.,
      # `"https://api.example.com/v2/"`. Defaults to `ENV["SCALAR_BASE_URL"]`
      base_url: ENV["SCALAR_BASE_URL"],
      # Max number of retries to attempt after a failed retryable request.
      max_retries: Scalar::Client::DEFAULT_MAX_RETRIES,
      timeout: Scalar::Client::DEFAULT_TIMEOUT_IN_SECONDS,
      initial_retry_delay: Scalar::Client::DEFAULT_INITIAL_RETRY_DELAY,
      max_retry_delay: Scalar::Client::DEFAULT_MAX_RETRY_DELAY
    )
    end

    # The methods of {Scalar::Client} that send a request, each returning a
    # {Scalar::Internal::RawResponse} that carries the HTTP status and headers. Call
    # `parse` on it for the value the ordinary method returns.
    class WithRawResponse
      sig { returns(Scalar::Resources::Registry::WithRawResponse) }
      attr_reader :registry

      sig { returns(Scalar::Resources::Schemas::WithRawResponse) }
      attr_reader :schemas

      sig { returns(Scalar::Resources::LoginPortals::WithRawResponse) }
      attr_reader :login_portals

      sig { returns(Scalar::Resources::AccessGroups::WithRawResponse) }
      attr_reader :access_groups

      sig { returns(Scalar::Resources::Rules::WithRawResponse) }
      attr_reader :rules

      sig { returns(Scalar::Resources::Themes::WithRawResponse) }
      attr_reader :themes

      sig { returns(Scalar::Resources::Teams::WithRawResponse) }
      attr_reader :teams

      sig { returns(Scalar::Resources::ScalarDocs::WithRawResponse) }
      attr_reader :scalar_docs

      sig { returns(Scalar::Resources::Namespaces::WithRawResponse) }
      attr_reader :namespaces

      sig { returns(Scalar::Resources::Authentication::WithRawResponse) }
      attr_reader :authentication

      sig { returns(Scalar::Resources::Sdks::WithRawResponse) }
      attr_reader :sdks

      sig { returns(Scalar::Resources::Mcp::WithRawResponse) }
      attr_reader :mcp

      # @api private
      sig { params(client: Scalar::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
