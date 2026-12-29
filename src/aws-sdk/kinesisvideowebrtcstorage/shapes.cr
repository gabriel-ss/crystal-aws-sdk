require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::KinesisVideoWebRTCStorage
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have required permissions to perform this operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct ClientLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Kinesis Video Streams has throttled the request because you have
  # exceeded the limit of allowed client calls. Try making the call later.
  class ClientLimitExceededException < ServiceError
    json_error ClientLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidArgumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The value for this input parameter is invalid.
  class InvalidArgumentException < ServiceError
    json_error InvalidArgumentExceptionPayload, message: message, message_key: "message"
  end

  class JoinStorageSessionAsViewerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the signaling channel.
    member channel_arn : ::String, "channelArn", required: true

    # **Required.**
    # The unique identifier for the sender client.
    member client_id : ::String, "clientId", required: true

    define_shape_methods
  end

  class JoinStorageSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the signaling channel.
    member channel_arn : ::String, "channelArn", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource is not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end
end
