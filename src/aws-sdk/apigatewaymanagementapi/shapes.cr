require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ApiGatewayManagementApi
  class DeleteConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connection_id : ::String, "ConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectionId"}

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The caller is not authorized to invoke this operation.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload
  end

  class GetConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connection_id : ::String, "ConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectionId"}

    define_shape_methods
  end

  class GetConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time in ISO 8601 format for when the connection was established.
    member connected_at : ::Time, "connectedAt", converter: AWS::JSON::DateTimeStringConverter

    member identity : AWS::ApiGatewayManagementApi::Identity, "identity"

    # The time in ISO 8601 format for when the connection was last active.
    member last_active_at : ::Time, "lastActiveAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct GoneExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The connection with the provided id no longer exists.
  class GoneException < ServiceError
    json_error GoneExceptionPayload
  end

  class Identity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source IP address of the TCP connection making the request to API
    # Gateway.
    member source_ip : ::String, "sourceIp", required: true

    # **Required.**
    # The User Agent of the API caller.
    member user_agent : ::String, "userAgent", required: true

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The client is sending more than the allowed number of requests per unit
  # of time or the WebSocket client side buffer is full.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload
  end

  struct PayloadTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The data has exceeded the maximum size allowed.
  class PayloadTooLargeException < ServiceError
    json_error PayloadTooLargeExceptionPayload, message: message, message_key: "message"
  end

  class PostToConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data to be sent to the client specified by its connection id.
    member data : ::Bytes, "Data", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    # **Required.**
    # The identifier of the connection that a specific client is using.
    member connection_id : ::String, "ConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectionId"}

    define_shape_methods
  end
end
