require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SSMGuiConnect
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An error occurred due to a conflict.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # The set of preferences used for recording RDP connections in the
  # requesting Amazon Web Services account and Amazon Web Services Region.
  # This includes details such as which S3 bucket recordings are stored in.
  class ConnectionRecordingPreferences
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Determines where recordings of RDP connections are stored.
    member recording_destinations : AWS::SSMGuiConnect::RecordingDestinations, "RecordingDestinations", required: true

    # **Required.**
    # The ARN of a KMS key that is used to encrypt data while it is being
    # processed by the service. This key must exist in the same Amazon Web
    # Services Region as the node you start an RDP connection to.
    member kms_key_arn : ::String, "KMSKeyArn", required: true

    define_shape_methods
  end

  class DeleteConnectionRecordingPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # User-provided idempotency token.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteConnectionRecordingPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Service-provided idempotency token.
    member client_token : ::String, "ClientToken"

    define_shape_methods
  end

  class GetConnectionRecordingPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Service-provided idempotency token.
    member client_token : ::String, "ClientToken"

    # The set of preferences used for recording RDP connections in the
    # requesting Amazon Web Services account and Amazon Web Services Region.
    # This includes details such as which S3 bucket recordings are stored
    # in.
    member connection_recording_preferences : AWS::SSMGuiConnect::ConnectionRecordingPreferences, "ConnectionRecordingPreferences"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error, exception
  # or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Determines where recordings of RDP connections are stored.
  class RecordingDestinations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 bucket where RDP connection recordings are stored.
    member s3_buckets : ::Array(AWS::SSMGuiConnect::S3Bucket), "S3Buckets", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The S3 bucket where RDP connection recordings are stored.
  class S3Bucket
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account number that owns the S3 bucket.
    member bucket_owner : ::String, "BucketOwner", required: true

    # **Required.**
    # The name of the S3 bucket where RDP connection recordings are stored.
    member bucket_name : ::String, "BucketName", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Your request exceeds a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UpdateConnectionRecordingPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The set of preferences used for recording RDP connections in the
    # requesting Amazon Web Services account and Amazon Web Services Region.
    # This includes details such as which S3 bucket recordings are stored
    # in.
    member connection_recording_preferences : AWS::SSMGuiConnect::ConnectionRecordingPreferences, "ConnectionRecordingPreferences", required: true

    # User-provided idempotency token.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateConnectionRecordingPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Service-provided idempotency token.
    member client_token : ::String, "ClientToken"

    # The set of preferences used for recording RDP connections in the
    # requesting Amazon Web Services account and Amazon Web Services Region.
    # This includes details such as which S3 bucket recordings are stored
    # in.
    member connection_recording_preferences : AWS::SSMGuiConnect::ConnectionRecordingPreferences, "ConnectionRecordingPreferences"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
