require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IoTSecureTunneling
  ::AWS::Core.define_aws_enum(::AWS::IoTSecureTunneling::ClientMode, ClientMode,
    {Source, "SOURCE", ""},
    {Destination, "DESTINATION", ""},
    {All, "ALL", ""},
  )

  class CloseTunnelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the tunnel to close.
    member tunnel_id : ::String, "tunnelId", required: true

    # When set to true, IoT Secure Tunneling deletes the tunnel data
    # 			immediately.
    member delete : ::Bool, "delete"

    define_shape_methods
  end

  class CloseTunnelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The state of a connection.
  class ConnectionState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The connection status of the tunnel. Valid values are `CONNECTED` and
    # 				`DISCONNECTED`.
    member status : (AWS::IoTSecureTunneling::ConnectionStatus | ::String), "status", converter: AWS::IoTSecureTunneling::Converters::ConnectionStatus

    # The last time the connection status was updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSecureTunneling::ConnectionStatus, ConnectionStatus,
    {Connected, "CONNECTED", ""},
    {Disconnected, "DISCONNECTED", ""},
  )

  class DescribeTunnelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tunnel to describe.
    member tunnel_id : ::String, "tunnelId", required: true

    define_shape_methods
  end

  class DescribeTunnelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tunnel being described.
    member tunnel : AWS::IoTSecureTunneling::Tunnel, "tunnel"

    define_shape_methods
  end

  # The destination configuration.
  class DestinationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of service names that identify the target application. The IoT
    # client 			running on the destination device reads this value and uses
    # it to look up a port or an 			IP address and a port. The IoT client
    # instantiates the local proxy, which uses this 			information to
    # connect to the destination application.
    member services : ::Array(::String), "services", required: true

    # The name of the IoT thing to which you want to connect.
    member thing_name : ::String, "thingName"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when a tunnel limit is exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource ARN.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the specified resource.
    member tags : ::Array(AWS::IoTSecureTunneling::Tag), "tags"

    define_shape_methods
  end

  class ListTunnelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the IoT thing associated with the destination device.
    member thing_name : ::String, "thingName"

    # The maximum number of results to return at once.
    member max_results : ::Int32, "maxResults"

    # To retrieve the next set of results, the nextToken value from a
    # previous response; 			otherwise null to receive the first set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTunnelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A short description of the tunnels in an Amazon Web Services account.
    member tunnel_summaries : ::Array(AWS::IoTSecureTunneling::TunnelSummary), "tunnelSummaries"

    # The token to use to get the next set of results, or null if there are
    # no additional 			results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class OpenTunnelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A short text description of the tunnel.
    member description : ::String, "description"

    # A collection of tag metadata.
    member tags : ::Array(AWS::IoTSecureTunneling::Tag), "tags"

    # The destination configuration for the OpenTunnel request.
    member destination_config : AWS::IoTSecureTunneling::DestinationConfig, "destinationConfig"

    # Timeout configuration for a tunnel.
    member timeout_config : AWS::IoTSecureTunneling::TimeoutConfig, "timeoutConfig"

    define_shape_methods
  end

  class OpenTunnelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique alpha-numeric tunnel ID.
    member tunnel_id : ::String, "tunnelId"

    # The Amazon Resource Name for the tunnel.
    member tunnel_arn : ::String, "tunnelArn"

    # The access token the source local proxy uses to connect to IoT Secure
    # 			Tunneling.
    member source_access_token : ::String, "sourceAccessToken"

    # The access token the destination local proxy uses to connect to IoT
    # Secure 			Tunneling.
    member destination_access_token : ::String, "destinationAccessToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tunnel_id="
      @tunnel_id.inspect(io)
      io << ", tunnel_arn="
      @tunnel_arn.inspect(io)
      io << ", source_access_token="
      io << "[REDACTED]"
      io << ", destination_access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when an operation is attempted on a resource that does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class RotateTunnelAccessTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tunnel for which you want to rotate the access tokens.
    member tunnel_id : ::String, "tunnelId", required: true

    # **Required.**
    # The mode of the client that will use the client token, which can be
    # either the source 			or destination, or both source and destination.
    member client_mode : (AWS::IoTSecureTunneling::ClientMode | ::String), "clientMode", converter: AWS::IoTSecureTunneling::Converters::ClientMode, required: true

    member destination_config : AWS::IoTSecureTunneling::DestinationConfig, "destinationConfig"

    define_shape_methods
  end

  class RotateTunnelAccessTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name for the tunnel.
    member tunnel_arn : ::String, "tunnelArn"

    # The client access token that the source local proxy uses to connect to
    # IoT Secure 			Tunneling.
    member source_access_token : ::String, "sourceAccessToken"

    # The client access token that the destination local proxy uses to
    # connect to IoT 			Secure Tunneling.
    member destination_access_token : ::String, "destinationAccessToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tunnel_arn="
      @tunnel_arn.inspect(io)
      io << ", source_access_token="
      io << "[REDACTED]"
      io << ", destination_access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An arbitary key/value pair used to add searchable metadata to secure
  # tunnel 			resources.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the tag.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags for the resource.
    member tags : ::Array(AWS::IoTSecureTunneling::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Tunnel timeout configuration.
  class TimeoutConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum amount of time (in minutes) a tunnel can remain open. If
    # not specified, 			maxLifetimeTimeoutMinutes defaults to 720 minutes.
    # Valid values are from 1 minute to 12 			hours (720 minutes)
    member max_lifetime_timeout_minutes : ::Int32, "maxLifetimeTimeoutMinutes"

    define_shape_methods
  end

  # A connection between a source computer and a destination device.
  class Tunnel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique alpha-numeric ID that identifies a tunnel.
    member tunnel_id : ::String, "tunnelId"

    # The Amazon Resource Name (ARN) of a tunnel.
    member tunnel_arn : ::String, "tunnelArn"

    # The status of a tunnel. Valid values are: Open and Closed.
    member status : (AWS::IoTSecureTunneling::TunnelStatus | ::String), "status", converter: AWS::IoTSecureTunneling::Converters::TunnelStatus

    # The connection state of the source application.
    member source_connection_state : AWS::IoTSecureTunneling::ConnectionState, "sourceConnectionState"

    # The connection state of the destination application.
    member destination_connection_state : AWS::IoTSecureTunneling::ConnectionState, "destinationConnectionState"

    # A description of the tunnel.
    member description : ::String, "description"

    # The destination configuration that specifies the thing name of the
    # destination 			device and a service name that the local proxy uses to
    # connect to the destination 			application.
    member destination_config : AWS::IoTSecureTunneling::DestinationConfig, "destinationConfig"

    # Timeout configuration for the tunnel.
    member timeout_config : AWS::IoTSecureTunneling::TimeoutConfig, "timeoutConfig"

    # A list of tag metadata associated with the secure tunnel.
    member tags : ::Array(AWS::IoTSecureTunneling::Tag), "tags"

    # The time when the tunnel was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The last time the tunnel was updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSecureTunneling::TunnelStatus, TunnelStatus,
    {Open, "OPEN", ""},
    {Closed, "CLOSED", ""},
  )

  # Information about the tunnel.
  class TunnelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique alpha-numeric identifier for the tunnel.
    member tunnel_id : ::String, "tunnelId"

    # The Amazon Resource Name of the tunnel.
    member tunnel_arn : ::String, "tunnelArn"

    # The status of a tunnel. Valid values are: Open and Closed.
    member status : (AWS::IoTSecureTunneling::TunnelStatus | ::String), "status", converter: AWS::IoTSecureTunneling::Converters::TunnelStatus

    # A description of the tunnel.
    member description : ::String, "description"

    # The time the tunnel was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time the tunnel was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource ARN.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The keys of the tags to remove.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end
end
