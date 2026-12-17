# typed: strong

module Scalar
  module Models
    class ScalarDocPublishProjectParams < Scalar::Internal::Type::BaseModel
      extend Scalar::Internal::Type::RequestParameters::Converter
      include Scalar::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Scalar::ScalarDocPublishProjectParams,
            Scalar::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :slug

      sig { returns(T.nilable(T.any(Symbol, String))) }
      attr_reader :commit_sha

      sig do
        params(
          commit_sha: Scalar::ScalarDocPublishProjectParams::CommitSha::Variants
        ).void
      end
      attr_writer :commit_sha

      # The config file to build from, relative to the root of the repository or of the
      # archive. For a repository it defaults to the path saved in the project's
      # settings, otherwise to `scalar.config.json`.
      sig { returns(T.nilable(String)) }
      attr_reader :config_path

      sig { params(config_path: String).void }
      attr_writer :config_path

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :preview

      sig { params(preview: T::Boolean).void }
      attr_writer :preview

      # Build the archive of an upload from `createDocsUpload` instead of the
      # repository. An upload is published once, and sending the same request again
      # returns the same publish, unless it failed or was cancelled. To publish again,
      # open a new upload. When Scalar hosts the repository, a production publish also
      # replaces the content of the tracked branch with the archive, and a preview
      # leaves the branch alone. Not together with `commitSha`.
      sig { returns(T.nilable(String)) }
      attr_reader :upload_uid

      sig { params(upload_uid: String).void }
      attr_writer :upload_uid

      sig do
        params(
          slug: String,
          commit_sha:
            Scalar::ScalarDocPublishProjectParams::CommitSha::Variants,
          config_path: String,
          preview: T::Boolean,
          upload_uid: String,
          request_options: Scalar::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        slug:,
        commit_sha: nil,
        # The config file to build from, relative to the root of the repository or of the
        # archive. For a repository it defaults to the path saved in the project's
        # settings, otherwise to `scalar.config.json`.
        config_path: nil,
        preview: nil,
        # Build the archive of an upload from `createDocsUpload` instead of the
        # repository. An upload is published once, and sending the same request again
        # returns the same publish, unless it failed or was cancelled. To publish again,
        # open a new upload. When Scalar hosts the repository, a production publish also
        # replaces the content of the tracked branch with the archive, and a preview
        # leaves the branch alone. Not together with `commitSha`.
        upload_uid: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            slug: String,
            commit_sha: T.any(Symbol, String),
            config_path: String,
            preview: T::Boolean,
            upload_uid: String,
            request_options: Scalar::RequestOptions
          }
        )
      end
      def to_hash
      end

      module CommitSha
        extend Scalar::Internal::Type::Union

        Variants = T.type_alias { T.any(Symbol, String) }

        sig do
          override.returns(
            T::Array[Scalar::ScalarDocPublishProjectParams::CommitSha::Variants]
          )
        end
        def self.variants
        end
      end
    end
  end
end
