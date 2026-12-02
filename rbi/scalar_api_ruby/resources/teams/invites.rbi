# typed: strong

module Scalar
  module Resources
    class Teams
      # Teams
      class Invites
        # Withdraw an invite that has not been accepted.
        sig do
          params(
            uid: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(T.anything)
        end
        def cancel(uid, request_options: {})
        end

        # Invite someone to the current team by email.
        sig do
          params(
            email: String,
            role: Scalar::Teams::Role::OrSymbol,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(T.anything)
        end
        def member(email:, role:, request_options: {})
        end

        # Send the invite email again.
        sig do
          params(
            uid: String,
            request_options: Scalar::RequestOptions::OrHash
          ).returns(T.anything)
        end
        def resend(uid, request_options: {})
        end

        # This resource's methods that send a request, each returning a
        # {Scalar::Internal::RawResponse} that carries the HTTP status, headers and URL.
        # Call `parse` on it for the value the ordinary method returns.
        sig { returns(Scalar::Resources::Teams::Invites::WithRawResponse) }
        def with_raw_response
        end

        # @api private
        sig { params(client: Scalar::Client).returns(T.attached_class) }
        def self.new(client:)
        end

        # The methods of {Scalar::Resources::Teams::Invites} that send a request, each
        # returning a {Scalar::Internal::RawResponse} that carries the HTTP status and
        # headers. Call `parse` on it for the value the ordinary method returns.
        class WithRawResponse
          # See {Scalar::Resources::Teams::Invites#cancel}.
          sig do
            params(
              uid: String,
              request_options: Scalar::RequestOptions::OrHash
            ).returns(Scalar::Internal::RawResponse[T.anything])
          end
          def cancel(uid, request_options: {})
          end

          # See {Scalar::Resources::Teams::Invites#member}.
          sig do
            params(
              email: String,
              role: Scalar::Teams::Role::OrSymbol,
              request_options: Scalar::RequestOptions::OrHash
            ).returns(Scalar::Internal::RawResponse[T.anything])
          end
          def member(email:, role:, request_options: {})
          end

          # See {Scalar::Resources::Teams::Invites#resend}.
          sig do
            params(
              uid: String,
              request_options: Scalar::RequestOptions::OrHash
            ).returns(Scalar::Internal::RawResponse[T.anything])
          end
          def resend(uid, request_options: {})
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
