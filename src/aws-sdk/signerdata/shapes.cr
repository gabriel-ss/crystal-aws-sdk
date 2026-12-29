require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SignerData
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # You do not have sufficient permissions to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Request structure for checking revocation status.
  class GetRevocationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The timestamp when the artifact was signed, in ISO 8601 format.
    member signature_timestamp : ::Time, "signatureTimestamp", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "signatureTimestamp"}

    # **Required.**
    # The platform identifier for the signing platform used.
    member platform_id : ::String, "platformId", ignore_serialize: true, required: true, http: {location: :query, wire: "platformId"}

    # **Required.**
    # The ARN of the signing profile version used to sign the artifact.
    member profile_version_arn : ::String, "profileVersionArn", ignore_serialize: true, required: true, http: {location: :query, wire: "profileVersionArn"}

    # **Required.**
    # The ARN of the signing job that produced the signature.
    member job_arn : ::String, "jobArn", ignore_serialize: true, required: true, http: {location: :query, wire: "jobArn"}

    # **Required.**
    # List of certificate hashes to check for revocation.
    member certificate_hashes : ::Array(::String), "certificateHashes", ignore_serialize: true, required: true, http: {location: :query, wire: "certificateHashes", list: true}

    define_shape_methods
  end

  # Response containing the list of revoked entities.
  class GetRevocationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of entity identifiers that have been revoked. Empty if no
    # revocations found.
    member revoked_entities : ::Array(::String), "revokedEntities"

    define_shape_methods
  end

  struct InternalServiceErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # An internal service error occurred.
  class InternalServiceErrorException < ServiceError
    json_error InternalServiceErrorExceptionPayload, message: message, message_key: "message"
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # The request contains invalid parameters or is malformed.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
