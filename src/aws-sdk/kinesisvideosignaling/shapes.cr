require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::KinesisVideoSignaling
  struct ClientLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Your request was throttled because you have exceeded the limit of
  # allowed client calls. Try making the call later.
  class ClientLimitExceededException < ServiceError
    json_error ClientLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class GetIceServerConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the signaling channel to be used for the peer-to-peer
    # connection between configured peers.
    member channel_arn : ::String, "ChannelARN", required: true

    # Unique identifier for the viewer. Must be unique within the signaling
    # channel.
    member client_id : ::String, "ClientId"

    # Specifies the desired service. Currently, `TURN` is the only valid
    # value.
    member service : (AWS::KinesisVideoSignaling::Service | ::String), "Service", converter: AWS::KinesisVideoSignaling::Converters::Service

    # An optional user ID to be associated with the credentials.
    member username : ::String, "Username"

    define_shape_methods
  end

  class GetIceServerConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of ICE server information objects.
    member ice_server_list : ::Array(AWS::KinesisVideoSignaling::IceServer), "IceServerList"

    define_shape_methods
  end

  # A structure for the ICE server connection data.
  class IceServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of URIs, in the form specified in the
    # [I-D.petithuguenin-behave-turn-uris](https://tools.ietf.org/html/draft-petithuguenin-behave-turn-uris-03)
    # spec. These URIs provide the different addresses and/or protocols that
    # can be used to reach the TURN server.
    member uris : ::Array(::String), "Uris"

    # A username to login to the ICE server.
    member username : ::String, "Username"

    # A password to login to the ICE server.
    member password : ::String, "Password"

    # The period of time, in seconds, during which the username and password
    # are valid.
    member ttl : ::Int32, "Ttl"

    define_shape_methods
  end

  struct InvalidArgumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The value for this input parameter is invalid.
  class InvalidArgumentException < ServiceError
    json_error InvalidArgumentExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified client is invalid.
  class InvalidClientException < ServiceError
    json_error InvalidClientExceptionPayload, message: message, message_key: "message"
  end

  struct NotAuthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The caller is not authorized to perform this operation.
  class NotAuthorizedException < ServiceError
    json_error NotAuthorizedExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource is not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class SendAlexaOfferToMasterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the signaling channel by which Alexa and the master peer
    # communicate.
    member channel_arn : ::String, "ChannelARN", required: true

    # **Required.**
    # The unique identifier for the sender client.
    member sender_client_id : ::String, "SenderClientId", required: true

    # **Required.**
    # The base64-encoded SDP offer content.
    member message_payload : ::String, "MessagePayload", required: true

    define_shape_methods
  end

  class SendAlexaOfferToMasterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The base64-encoded SDP answer content.
    member answer : ::String, "Answer"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoSignaling::Service, Service,
    {Turn, "TURN", ""},
  )

  struct SessionExpiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # If the client session is expired. Once the client is connected, the
  # session is valid for 45 minutes. Client should reconnect to the channel
  # to continue sending/receiving messages.
  class SessionExpiredException < ServiceError
    json_error SessionExpiredExceptionPayload, message: message, message_key: "message"
  end
end
