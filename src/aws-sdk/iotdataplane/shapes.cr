require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IoTDataPlane
  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified version does not match the version of the document.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class DeleteConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the MQTT client to disconnect. The client ID
    # can't start with a dollar sign ($).
    #
    # MQTT client IDs must be URL encoded (percent-encoded) when they
    # contain characters that are not valid in HTTP requests, such as
    # spaces, forward slashes (/), and UTF-8 characters.
    member client_id : ::String, "clientId", ignore_serialize: true, required: true, http: {location: :label, wire: "clientId"}

    # Specifies whether to remove the client's persistent session state when
    # disconnecting. Set to `TRUE` to delete all session information,
    # including subscriptions and queued messages. Set to `FALSE` to
    # preserve the session state for [persistent
    # sessions](https://docs.aws.amazon.com/iot/latest/developerguide/mqtt.html#mqtt-persistent-sessions).
    # For clean sessions this parameter will be ignored. By default, this is
    # set to `FALSE` (preserves the session state).
    member clean_session : ::Bool, "cleanSession", ignore_serialize: true, http: {location: :query, wire: "cleanSession"}

    # Controls if Amazon Web Services IoT Core publishes the client's Last
    # Will and Testament (LWT) message upon disconnection. Set to `TRUE` to
    # prevent publishing the LWT message. Set to `FALSE` to ensure that LWT
    # is published. By default, this is set to `FALSE` (LWT message is
    # published).
    member prevent_will_message : ::Bool, "preventWillMessage", ignore_serialize: true, http: {location: :query, wire: "preventWillMessage"}

    define_shape_methods
  end

  # The input for the DeleteThingShadow operation.
  class DeleteThingShadowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # The name of the shadow.
    member shadow_name : ::String, "shadowName", ignore_serialize: true, http: {location: :query, wire: "name"}

    define_shape_methods
  end

  # The output from the DeleteThingShadow operation.
  class DeleteThingShadowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The state information, in JSON format.
    member payload : ::Bytes, "payload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob, payload_required: true}

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The caller isn't authorized to make the request.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  struct GatewayTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The delivery confirmation was not received from the client within the
  # specified timeout period.
  class GatewayTimeoutException < ServiceError
    json_error GatewayTimeoutExceptionPayload, message: message, message_key: "message"
  end

  class GetConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the MQTT client to retrieve connection
    # information. The client ID can't start with a dollar sign ($).
    #
    # MQTT client IDs must be URL encoded (percent-encoded) when they
    # contain characters that are not valid in HTTP requests, such as
    # spaces, forward slashes (/), and UTF-8 characters.
    member client_id : ::String, "clientId", ignore_serialize: true, required: true, http: {location: :label, wire: "clientId"}

    # Specifies if socket information (sourcePort, targetPort, sourceIp,
    # targetIp) should be included in the GetConnection response. Set to
    # `TRUE` to include socket information. Set to `FALSE` to omit socket
    # information. By default, this is set to `FALSE`. See the [developer
    # guide](https://docs.aws.amazon.com/iot/latest/developerguide/mqtt.html#mqtt-client-disconnect)
    # for how to authorize this parameter.
    member include_socket_information : ::Bool, "includeSocketInformation", ignore_serialize: true, http: {location: :query, wire: "includeSocketInformation"}

    define_shape_methods
  end

  class GetConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The connection state of the client. Returns `true` if the client is
    # currently connected, or `false` if the client is not connected.
    member connected : ::Bool, "connected", default: false

    # The name of the thing associated with the principal of the MQTT
    # client, if applicable.
    member thing_name : ::String, "thingName"

    # Indicates whether the client is using a clean session. Returns `true`
    # for clean sessions or `false` for persistent sessions.
    member clean_session : ::Bool, "cleanSession", default: false

    # The IP address of the client that initiated the connection.
    member source_ip : ::String, "sourceIp"

    # The client's source port.
    member source_port : ::Int32, "sourcePort", default: 0

    # The IP address of the Amazon Web Services IoT Core endpoint that the
    # client connected to. For clients connected to VPC endpoints, this is
    # the private IP address of the network interface the client is
    # connected to.
    member target_ip : ::String, "targetIp"

    # The port number of the Amazon Web Services IoT Core endpoint that the
    # client connected to.
    member target_port : ::Int32, "targetPort", default: 0

    # The keep-alive interval in seconds that the client specified when
    # establishing the connection.
    member keep_alive_duration : ::Int32, "keepAliveDuration", default: 0

    # Unix timestamp (in milliseconds) indicating when the client connected.
    # Present only when connected is true.
    member connected_since : ::Int64, "connectedSince", default: 0_i64

    # Unix timestamp (in milliseconds) indicating when the client
    # disconnected. Present only when connected is false. This information
    # is available for 30 minutes after the client disconnects.
    member disconnected_since : ::Int64, "disconnectedSince", default: 0_i64

    # The reason for the last disconnection, if the client is currently
    # disconnected. See the [developer
    # guide](https://docs.aws.amazon.com/iot/latest/developerguide/life-cycle-events.html#connect-disconnect)
    # for valid disconnect reasons.
    member disconnect_reason : ::String, "disconnectReason"

    # The session expiry interval in seconds for the MQTT client connection.
    # This is configured by the user. This value indicates how long the
    # session will remain active after the client disconnects.
    member session_expiry : ::Int64, "sessionExpiry", default: 0_i64

    # The unique identifier of the MQTT client. This is the same client ID
    # that was used when the client established the connection.
    member client_id : ::String, "clientId"

    # The ID of the VPC endpoint. Present for clients connected to IoT Core
    # via a [VPC
    # endpoint](https://docs.aws.amazon.com/iot/latest/developerguide/IoTCore-VPC.html).
    member vpc_endpoint_id : ::String, "vpcEndpointId"

    define_shape_methods
  end

  # The input for the GetRetainedMessage operation.
  class GetRetainedMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The topic name of the retained message to retrieve.
    member topic : ::String, "topic", ignore_serialize: true, required: true, http: {location: :label, wire: "topic"}

    define_shape_methods
  end

  # The output from the GetRetainedMessage operation.
  class GetRetainedMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The topic name to which the retained message was published.
    member topic : ::String, "topic"

    # The Base64-encoded message payload of the retained message body.
    member payload : ::Bytes, "payload", converter: AWS::JSON::Base64Converter

    # The quality of service (QoS) level used to publish the retained
    # message.
    member qos : ::Int32, "qos", default: 0

    # The Epoch date and time, in milliseconds, when the retained message
    # was stored by IoT.
    member last_modified_time : ::Int64, "lastModifiedTime", default: 0_i64

    # A base64-encoded JSON string that includes an array of JSON objects,
    # or null if the retained message doesn't include any user properties.
    #
    # The following example `userProperties` parameter is a JSON string that
    # represents two user properties. Note that it will be base64-encoded:
    #
    # `[{"deviceName": "alpha"}, {"deviceCnt": "45"}]`
    member user_properties : ::Bytes, "userProperties", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  # The input for the GetThingShadow operation.
  class GetThingShadowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # The name of the shadow.
    member shadow_name : ::String, "shadowName", ignore_serialize: true, http: {location: :query, wire: "name"}

    define_shape_methods
  end

  # The output from the GetThingShadow operation.
  class GetThingShadowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The state information, in JSON format.
    member payload : ::Bytes, "payload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  struct InternalFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error has occurred.
  class InternalFailureException < ServiceError
    json_error InternalFailureExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request is not valid.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "message"
  end

  class ListNamedShadowsForThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The result page size.
    member page_size : ::Int32, "pageSize", ignore_serialize: true, http: {location: :query, wire: "pageSize"}

    define_shape_methods
  end

  class ListNamedShadowsForThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of shadows for the specified thing.
    member results : ::Array(::String), "results"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    # The Epoch date and time the response was generated by IoT.
    member timestamp : ::Int64, "timestamp", default: 0_i64

    define_shape_methods
  end

  class ListRetainedMessagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListRetainedMessagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary list the account's retained messages. The information
    # returned doesn't include the message payloads of the retained
    # messages.
    member retained_topics : ::Array(AWS::IoTDataPlane::RetainedMessageSummary), "retainedTopics"

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSubscriptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the MQTT client to list subscriptions for.
    # The client ID can't start with a dollar sign ($).
    #
    # MQTT client IDs must be URL encoded (percent-encoded) when they
    # contain characters that are not valid in HTTP requests, such as
    # spaces, forward slashes (/), and UTF-8 characters.
    member client_id : ::String, "clientId", ignore_serialize: true, required: true, http: {location: :label, wire: "clientId"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of subscriptions to return in a single request. By
    # default, this is set to 20.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSubscriptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of topic filters and their associated Quality of Service (QoS)
    # levels that the client is subscribed to.
    member subscriptions : ::Array(AWS::IoTDataPlane::SubscriptionSummary), "subscriptions"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct MethodNotAllowedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified combination of HTTP verb and URI is not supported.
  class MethodNotAllowedException < ServiceError
    json_error MethodNotAllowedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTDataPlane::PayloadFormatIndicator, PayloadFormatIndicator,
    {UnspecifiedBytes, "UNSPECIFIED_BYTES", ""},
    {Utf8Data, "UTF8_DATA", ""},
  )

  # The input for the Publish operation.
  class PublishRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the MQTT topic.
    member topic : ::String, "topic", ignore_serialize: true, required: true, http: {location: :label, wire: "topic"}

    # The Quality of Service (QoS) level. The default QoS level is 0.
    member qos : ::Int32, "qos", ignore_serialize: true, http: {location: :query, wire: "qos"}

    # A Boolean value that determines whether to set the RETAIN flag when
    # the message is published.
    #
    # Setting the RETAIN flag causes the message to be retained and sent to
    # new subscribers to the topic.
    #
    # Valid values: `true` | `false`
    #
    # Default value: `false`
    member retain : ::Bool, "retain", ignore_serialize: true, http: {location: :query, wire: "retain"}

    # The message body. MQTT accepts text, binary, and empty (null) message
    # payloads.
    #
    # Publishing an empty (null) payload with **retain** = `true` deletes
    # the retained message identified by **topic** from Amazon Web Services
    # IoT Core.
    member payload : ::Bytes, "payload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # A JSON string that contains an array of JSON objects. If you don’t
    # use Amazon Web Services SDK or CLI, you must encode the JSON string to
    # base64 format before adding it to the HTTP header. `userProperties` is
    # an HTTP header value in the API.
    #
    # The following example `userProperties` parameter is a JSON string
    # which represents two User Properties. Note that it needs to be
    # base64-encoded:
    #
    # `[{"deviceName": "alpha"}, {"deviceCnt": "45"}]`
    member user_properties : ::String, "userProperties", ignore_serialize: true, http: {location: :header, wire: "x-amz-mqtt5-user-properties", base64: true}

    # An `Enum` string value that indicates whether the payload is formatted
    # as UTF-8. `payloadFormatIndicator` is an HTTP header value in the API.
    member payload_format_indicator : (AWS::IoTDataPlane::PayloadFormatIndicator | ::String), "payloadFormatIndicator", converter: AWS::IoTDataPlane::Converters::PayloadFormatIndicator, ignore_serialize: true, http: {location: :header, wire: "x-amz-mqtt5-payload-format-indicator"}

    # A UTF-8 encoded string that describes the content of the publishing
    # message.
    member content_type : ::String, "contentType", ignore_serialize: true, http: {location: :query, wire: "contentType"}

    # A UTF-8 encoded string that's used as the topic name for a response
    # message. The response topic is used to describe the topic which the
    # receiver should publish to as part of the request-response flow. The
    # topic must not contain wildcard characters.
    member response_topic : ::String, "responseTopic", ignore_serialize: true, http: {location: :query, wire: "responseTopic"}

    # The base64-encoded binary data used by the sender of the request
    # message to identify which request the response message is for when
    # it's received. `correlationData` is an HTTP header value in the API.
    member correlation_data : ::String, "correlationData", ignore_serialize: true, http: {location: :header, wire: "x-amz-mqtt5-correlation-data"}

    # A user-defined integer value that represents the message expiry
    # interval in seconds. If absent, the message doesn't expire. For more
    # information about the limits of `messageExpiry`, see [Amazon Web
    # Services IoT Core message broker and protocol limits and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/iot-core.html#message-broker-limits)
    # from the Amazon Web Services Reference Guide.
    member message_expiry : ::Int64, "messageExpiry", ignore_serialize: true, http: {location: :query, wire: "messageExpiry"}

    define_shape_methods
  end

  struct RequestEntityTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The payload exceeds the maximum size allowed.
  class RequestEntityTooLargeException < ServiceError
    json_error RequestEntityTooLargeExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Information about a single retained message.
  class RetainedMessageSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The topic name to which the retained message was published.
    member topic : ::String, "topic"

    # The size of the retained message's payload in bytes.
    member payload_size : ::Int64, "payloadSize", default: 0_i64

    # The quality of service (QoS) level used to publish the retained
    # message.
    member qos : ::Int32, "qos", default: 0

    # The Epoch date and time, in milliseconds, when the retained message
    # was stored by IoT.
    member last_modified_time : ::Int64, "lastModifiedTime", default: 0_i64

    define_shape_methods
  end

  class SendDirectMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the MQTT client to send the message to.
    #
    # Client IDs must not exceed 128 characters and can't start with a
    # dollar sign ($). MQTT client IDs must be URL encoded (percent-encoded)
    # when they contain characters that are not valid in HTTP requests, such
    # as spaces, forward slashes (/), and UTF-8 characters. For more
    # information, see [Amazon Web Services IoT Core message broker and
    # protocol limits and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/iot-core.html#message-broker-limits).
    member client_id : ::String, "clientId", ignore_serialize: true, required: true, http: {location: :label, wire: "clientId"}

    # **Required.**
    # The topic of the outbound MQTT Publish message to the receiving
    # client. For more information, see [Amazon Web Services IoT Core
    # message broker and protocol limits and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/iot-core.html#message-broker-limits).
    member topic : ::String, "topic", ignore_serialize: true, required: true, http: {location: :query, wire: "topic"}

    # The MQTT5 content type property forwarded to the receiving client (for
    # example, `application/json`).
    member content_type : ::String, "contentType", ignore_serialize: true, http: {location: :query, wire: "contentType"}

    # A UTF-8 encoded string that's used as the topic name for a response
    # message. The response topic describes the topic which the receiver
    # should publish to as part of the request-response flow. The topic must
    # not contain wildcard characters. For more information, see [Amazon Web
    # Services IoT Core message broker and protocol limits and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/iot-core.html#message-broker-limits).
    member response_topic : ::String, "responseTopic", ignore_serialize: true, http: {location: :query, wire: "responseTopic"}

    # A Boolean value that specifies whether to wait for delivery
    # confirmation from the receiving client.
    #
    # When set to `true`, the API delivers the message at QoS 1 and waits
    # for the client to send a delivery confirmation (PUBACK) before
    # returning a successful response. If delivery confirmation is not
    # received within the specified `timeout` period, the API returns HTTP
    # 504.
    #
    # When set to `false`, the API delivers the message at QoS 0 and returns
    # after Amazon Web Services IoT Core attempts to deliver the message.
    #
    # Valid values: `true` | `false`
    #
    # Default value: `false`
    member confirmation : ::Bool, "confirmation", ignore_serialize: true, http: {location: :query, wire: "confirmation"}

    # An integer that represents the maximum time, in seconds, to wait for a
    # delivery confirmation (PUBACK) from the receiving client after the
    # message has been delivered. This parameter is only used when
    # `confirmation` is set to `true`. If `confirmation` is `false`, this
    # parameter is ignored.
    #
    # The total API response time may be higher than this value due to
    # internal processing. Set your HTTP client timeout to a value greater
    # than this parameter.
    #
    # Valid range: 1 to 15 seconds.
    #
    # Default value: `5` seconds.
    member timeout : ::Int32, "timeout", ignore_serialize: true, http: {location: :query, wire: "timeout"}

    # The message body. MQTT accepts text, binary, and empty (null) message
    # payloads.
    member payload : ::Bytes, "payload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # A JSON string that contains an array of JSON objects. If you don't use
    # Amazon Web Services SDK or CLI, you must encode the JSON string to
    # base64 format before adding it to the HTTP header. `userProperties` is
    # an HTTP header value in the API.
    #
    # For MQTT 3.1.1 clients, user properties are silently dropped.
    #
    # The following example `userProperties` parameter is a JSON string
    # which represents two User Properties. Note that it needs to be
    # base64-encoded:
    #
    # `[{"deviceName": "alpha"}, {"deviceCnt": "45"}]`
    member user_properties : ::String, "userProperties", ignore_serialize: true, http: {location: :header, wire: "x-amz-mqtt5-user-properties", base64: true}

    # An `Enum` string value that indicates whether the payload is formatted
    # as UTF-8. `payloadFormatIndicator` is an HTTP header value in the API.
    member payload_format_indicator : (AWS::IoTDataPlane::PayloadFormatIndicator | ::String), "payloadFormatIndicator", converter: AWS::IoTDataPlane::Converters::PayloadFormatIndicator, ignore_serialize: true, http: {location: :header, wire: "x-amz-mqtt5-payload-format-indicator"}

    # The base64-encoded binary data used by the sender of the request
    # message to identify which request the response message is for when
    # it's received. `correlationData` is an HTTP header value in the API.
    member correlation_data : ::String, "correlationData", ignore_serialize: true, http: {location: :header, wire: "x-amz-mqtt5-correlation-data"}

    define_shape_methods
  end

  # The output from the SendDirectMessage operation.
  class SendDirectMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status message indicating the result of the operation.
    member message : ::String, "message"

    # A unique identifier for the request. Include this value when
    # contacting Amazon Web Services Support for troubleshooting.
    member trace_id : ::String, "traceId"

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The service is temporarily unavailable.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about a subscription for an MQTT client, including
  # the topic filter and Quality of Service (QoS) level.
  class SubscriptionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The topic filter pattern that the client is subscribed to. May include
    # MQTT wildcards such as + (single-level) and # (multi-level).
    member topic_filter : ::String, "topicFilter", required: true

    # **Required.**
    # The Quality of Service (QoS) level for the subscription. Valid values
    # are 0 (at most once) and 1 (at least once).
    member qos : ::Int32, "qos", default: 0, required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The rate exceeds the limit.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You are not authorized to perform this operation.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  struct UnsupportedDocumentEncodingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The document encoding is not supported.
  class UnsupportedDocumentEncodingException < ServiceError
    json_error UnsupportedDocumentEncodingExceptionPayload, message: message, message_key: "message"
  end

  # The input for the UpdateThingShadow operation.
  class UpdateThingShadowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # The name of the shadow.
    member shadow_name : ::String, "shadowName", ignore_serialize: true, http: {location: :query, wire: "name"}

    # **Required.**
    # The state information, in JSON format.
    member payload : ::Bytes, "payload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  # The output from the UpdateThingShadow operation.
  class UpdateThingShadowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The state information, in JSON format.
    member payload : ::Bytes, "payload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end
end
