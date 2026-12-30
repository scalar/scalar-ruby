# frozen_string_literal: true

module Scalar
  module Models
    module Sdks
      # @see Scalar::Resources::Sdks::Repositories#link
      class RepositoryLinkParams < Scalar::Internal::Type::BaseModel
        extend Scalar::Internal::Type::RequestParameters::Converter
        include Scalar::Internal::Type::RequestParameters

        # @!attribute uid
        #
        #   @return [String]
        required :uid, String

        # @!attribute language
        #
        #   @return [Symbol, Scalar::Models::Sdks::RepositoryLinkParams::Language]
        required :language, enum: -> { Scalar::Sdks::RepositoryLinkParams::Language }

        # @!attribute repository_id
        #
        #   @return [Integer]
        required :repository_id, Integer, api_name: :repositoryId

        # @!attribute base_branch
        #   Release promote branch, which cannot be a platform-managed one such as
        #   scalar-next or scalar-generated; omit to keep the branch the config declares, or
        #   `main` when it declares none or a platform-managed one.
        #
        #   @return [String, nil]
        optional :base_branch, String, api_name: :baseBranch

        # @!attribute prerelease_type
        #
        #   @return [String, nil]
        optional :prerelease_type, String, api_name: :prereleaseType

        # @!attribute promotion
        #   Controls when a build becomes current and syncs to GitHub. The target follows
        #   the team's production policy unless it sets its own; a value equal to the team's
        #   is not stored. Omit to keep the current setting.
        #
        #   @return [Symbol, Scalar::Models::Sdks::RepositoryLinkParams::Promotion, nil]
        optional :promotion, enum: -> { Scalar::Sdks::RepositoryLinkParams::Promotion }

        # @!method initialize(uid:, language:, repository_id:, base_branch: nil, prerelease_type: nil, promotion: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Scalar::Models::Sdks::RepositoryLinkParams} for more details.
        #
        #   @param uid [String]
        #
        #   @param language [Symbol, Scalar::Models::Sdks::RepositoryLinkParams::Language]
        #
        #   @param repository_id [Integer]
        #
        #   @param base_branch [String] Release promote branch, which cannot be a platform-managed one such as scalar-ne
        #
        #   @param prerelease_type [String]
        #
        #   @param promotion [Symbol, Scalar::Models::Sdks::RepositoryLinkParams::Promotion] Controls when a build becomes current and syncs to GitHub. The target follows th
        #
        #   @param request_options [Scalar::RequestOptions, Hash{Symbol=>Object}]

        module Language
          extend Scalar::Internal::Type::Enum

          TYPESCRIPT = :typescript
          PYTHON = :python
          CLI = :cli
          CSHARP = :csharp
          JAVA = :java
          RUBY = :ruby
          PHP = :php
          GO = :go
          RUST = :rust
          KOTLIN = :kotlin
          SWIFT = :swift
          CPP = :cpp
          DART = :dart

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Controls when a build becomes current and syncs to GitHub. The target follows
        # the team's production policy unless it sets its own; a value equal to the team's
        # is not stored. Omit to keep the current setting.
        module Promotion
          extend Scalar::Internal::Type::Enum

          AUTOMATIC = :automatic
          MANUAL = :manual

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
