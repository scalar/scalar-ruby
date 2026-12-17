# frozen_string_literal: true

module Scalar
  module Models
    # @see Scalar::Resources::Sdks#build
    class SdkBuildResponse < Scalar::Internal::Type::BaseModel
      # @!attribute build_uid
      #
      #   @return [String]
      required :build_uid, String, api_name: :buildUid

      # @!attribute version
      #
      #   @return [String]
      required :version, String

      # @!method initialize(build_uid:, version:)
      #   @param build_uid [String]
      #   @param version [String]
    end
  end
end
