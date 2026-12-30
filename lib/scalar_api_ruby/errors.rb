# frozen_string_literal: true

module Scalar
  module Errors
    # The superclass of the error classes this file declares.
    class Error < StandardError
      # @!attribute cause
      #
      #   @return [StandardError, nil]
    end

    # Raised when a model attribute's value cannot be converted to the type the SDK declares for it.
    class ConversionError < Scalar::Errors::Error
      # @return [StandardError, nil]
      def cause = @cause.nil? ? super : @cause

      # @api private
      #
      # @param on [Class<StandardError>]
      # @param method [Symbol]
      # @param target [Object]
      # @param value [Object]
      # @param cause [StandardError, nil]
      def initialize(on:, method:, target:, value:, cause: nil)
        cls = on.name.split("::").last

        message = [
          "Failed to parse #{cls}.#{method} from #{value.class} to #{target.inspect}.",
          "To get the unparsed API response, use #{cls}[#{method.inspect}].",
          cause && "Cause: #{cause.message}"
        ].filter(&:itself).join(" ")

        @cause = cause
        super(message)
      end
    end

    # An error about one request, carrying its URL. A status error also carries the response's status,
    # headers and body.
    class APIError < Scalar::Errors::Error
      # @return [URI::Generic]
      attr_accessor :url

      # @return [Integer, nil]
      attr_accessor :status

      # @return [Hash{String=>String}, nil]
      attr_accessor :headers

      # @return [Object, nil]
      attr_accessor :body

      # Request identifier exposed by common API response headers, matched case-insensitively.
      # @return [String, nil]
      def request_id
        response_header("x-request-id") || response_header("request-id") ||
          response_header("x-correlation-id")
      end

      # Parsed RFC 7807 body for application/problem+json responses, preserving extension fields.
      # Non-object bodies and other media types are not treated as Problem Details.
      # @return [Hash{String, Symbol=>Object}, nil]
      def problem_details
        media_type = response_header("content-type").to_s.split(";", 2).first.to_s.strip.downcase
        @body if media_type == "application/problem+json" && @body.is_a?(Hash)
      end

      # @api private
      #
      # @param url [URI::Generic]
      # @param status [Integer, nil]
      # @param headers [Hash{String=>String}, nil]
      # @param body [Object, nil]
      # @param request [nil]
      # @param response [nil]
      # @param message [String, nil]
      def initialize(url:, status: nil, headers: nil, body: nil, request: nil, response: nil, message: nil)
        @url = url
        @status = status
        @headers = headers
        @body = body
        @request = request
        @response = response
        super(message)
      end

      private

      # Header maps supplied directly by callers need not use the transport's lowercase spelling.
      # @param name [String]
      # @return [String, nil]
      def response_header(name)
        @headers&.find { |key, _| key.to_s.downcase == name }&.last
      end
    end

    # An error for a request that ended without a response the SDK could return, such as a failed
    # connection or a redirect it could not follow.
    class APIConnectionError < Scalar::Errors::APIError
      # @!attribute status
      #
      #   @return [nil]

      # @!attribute body
      #
      #   @return [nil]

      # @api private
      #
      # @param url [URI::Generic]
      # @param status [nil]
      # @param headers [Hash{String=>String}, nil]
      # @param body [nil]
      # @param request [nil]
      # @param response [nil]
      # @param message [String, nil]
      def initialize(
        url:,
        status: nil,
        headers: nil,
        body: nil,
        request: nil,
        response: nil,
        message: "Connection error."
      )
        super
      end
    end

    # Raised when a request does not finish within its timeout.
    class APITimeoutError < Scalar::Errors::APIConnectionError
      # @api private
      #
      # @param url [URI::Generic]
      # @param status [nil]
      # @param headers [Hash{String=>String}, nil]
      # @param body [nil]
      # @param request [nil]
      # @param response [nil]
      # @param message [String, nil]
      def initialize(
        url:,
        status: nil,
        headers: nil,
        body: nil,
        request: nil,
        response: nil,
        message: "Request timed out."
      )
        super
      end
    end

    # An error for a response with an error status. Common statuses have their own subclasses below.
    class APIStatusError < Scalar::Errors::APIError
      # @api private
      #
      # @param url [URI::Generic]
      # @param status [Integer]
      # @param headers [Hash{String=>String}, nil]
      # @param body [Object, nil]
      # @param request [nil]
      # @param response [nil]
      # @param message [String, nil]
      #
      # @return [self]
      def self.for(url:, status:, headers:, body:, request:, response:, message: nil)
        kwargs = {
          url: url,
          status: status,
          headers: headers,
          body: body,
          request: request,
          response: response,
          message: message
        }

        case status
        in 400
          Scalar::Errors::BadRequestError.new(**kwargs)
        in 401
          Scalar::Errors::AuthenticationError.new(**kwargs)
        in 403
          Scalar::Errors::PermissionDeniedError.new(**kwargs)
        in 404
          Scalar::Errors::NotFoundError.new(**kwargs)
        in 409
          Scalar::Errors::ConflictError.new(**kwargs)
        in 422
          Scalar::Errors::UnprocessableEntityError.new(**kwargs)
        in 429
          Scalar::Errors::RateLimitError.new(**kwargs)
        in 500.. then
          Scalar::Errors::InternalServerError.new(**kwargs)
        else
          Scalar::Errors::APIStatusError.new(**kwargs)
        end
      end

      # @!parse
      #   # @return [Integer]
      #   attr_accessor :status

      # @api private
      #
      # @param url [URI::Generic]
      # @param status [Integer]
      # @param headers [Hash{String=>String}, nil]
      # @param body [Object, nil]
      # @param request [nil]
      # @param response [nil]
      # @param message [String, nil]
      def initialize(url:, status:, headers:, body:, request:, response:, message: nil)
        # The message is printed, so every URL in it, the request's and any the body echoes, shows
        # without its credentials; `#url` and `#body` keep them. Each part is masked before `inspect`
        # writes it, never the inspected text: `inspect` doubles every backslash, which would hide a
        # JSON-escaped `https:\/\/user:pass@`, and spells a newline `\n`, which would let a run read
        # past the line that ended it.
        #
        # A string body as long as `MAX_ERROR_BODY_BYTES` is taken as cut: the SDK keeps only that
        # much of an error body, and one the cut left unparseable stays the raw text, printed whole.
        # Its last URL may stop before the `@` that ends its userinfo, so that run is masked whole; a
        # body exactly that long and not cut only has a trailing run masked that needed none.
        unless message
          util = Scalar::Internal::Util
          shown =
            if body.is_a?(String) && body.bytesize >= util::MAX_ERROR_BODY_BYTES
              util.printable_text(body, cut: true)
            else
              util.printable_value(body)
            end
          message = { url: util.printable_url(url), status: status, body: shown }.to_s
        end
        super(
          url: url,
          status: status,
          headers: headers,
          body: body,
          request: request,
          response: response,
          message: message&.to_s
        )
      end
    end

    class BadRequestError < Scalar::Errors::APIStatusError
      HTTP_STATUS = 400
    end

    class AuthenticationError < Scalar::Errors::APIStatusError
      HTTP_STATUS = 401
    end

    class PermissionDeniedError < Scalar::Errors::APIStatusError
      HTTP_STATUS = 403
    end

    class NotFoundError < Scalar::Errors::APIStatusError
      HTTP_STATUS = 404
    end

    class ConflictError < Scalar::Errors::APIStatusError
      HTTP_STATUS = 409
    end

    class UnprocessableEntityError < Scalar::Errors::APIStatusError
      HTTP_STATUS = 422
    end

    class RateLimitError < Scalar::Errors::APIStatusError
      HTTP_STATUS = 429
    end

    class InternalServerError < Scalar::Errors::APIStatusError
      HTTP_STATUS = (500..)
    end
  end
end
