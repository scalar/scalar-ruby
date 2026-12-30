# frozen_string_literal: true

module Scalar
  module Models
    # @see Scalar::Resources::ScalarDocs#publish_project
    class ScalarDocPublishProjectParams < Scalar::Internal::Type::BaseModel
      extend Scalar::Internal::Type::RequestParameters::Converter
      include Scalar::Internal::Type::RequestParameters

      # @!attribute slug
      #
      #   @return [String]
      required :slug, String

      # @!attribute commit_sha
      #
      #   @return [Symbol, String, nil]
      optional :commit_sha,
               union: -> { Scalar::ScalarDocPublishProjectParams::CommitSha },
               api_name: :commitSha

      # @!attribute config_path
      #   The config file to build from, relative to the root of the repository or of the
      #   archive. For a repository it defaults to the path saved in the project's
      #   settings, otherwise to `scalar.config.json`.
      #
      #   @return [String, nil]
      optional :config_path, String, api_name: :configPath

      # @!attribute preview
      #
      #   @return [Boolean, nil]
      optional :preview, Scalar::Internal::Type::Boolean

      # @!attribute upload_uid
      #   Build the archive of an upload from `createDocsUpload` instead of the
      #   repository. An upload is published once, and sending the same request again
      #   returns the same publish, unless it failed or was cancelled. To publish again,
      #   open a new upload. When Scalar hosts the repository, a production publish also
      #   replaces the content of the tracked branch with the archive, and a preview
      #   leaves the branch alone. Not together with `commitSha`.
      #
      #   @return [String, nil]
      optional :upload_uid, String, api_name: :uploadUid

      # @!method initialize(slug:, commit_sha: nil, config_path: nil, preview: nil, upload_uid: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Scalar::Models::ScalarDocPublishProjectParams} for more details.
      #
      #   @param slug [String]
      #
      #   @param commit_sha [Symbol, String]
      #
      #   @param config_path [String] The config file to build from, relative to the root of the repository or of the
      #
      #   @param preview [Boolean]
      #
      #   @param upload_uid [String] Build the archive of an upload from `createDocsUpload` instead of the repository
      #
      #   @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}]

      module CommitSha
        extend Scalar::Internal::Type::Union

        variant const: :""

        variant String

        # @!method self.variants
        #   @return [Array(Symbol, String)]
      end
    end
  end
end
