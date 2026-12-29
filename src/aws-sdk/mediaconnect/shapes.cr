require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MediaConnect
  # Add a flow source to an existing bridge.
  class AddBridgeFlowSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Number (ARN) of the flow to use as a source of
    # this bridge.
    member flow_arn : ::String, "flowArn", required: true

    # The name of the VPC interface attachment to use for this source.
    member flow_vpc_interface_attachment : AWS::MediaConnect::VpcInterfaceAttachment, "flowVpcInterfaceAttachment"

    # **Required.**
    # The name of the flow source. This name is used to reference the source
    # and must be unique among sources in this bridge.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Add a network output to an existing bridge.
  class AddBridgeNetworkOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The network output IP Address.
    member ip_address : ::String, "ipAddress", required: true

    # **Required.**
    # The network output name. This name is used to reference the output and
    # must be unique among outputs in this bridge.
    member name : ::String, "name", required: true

    # **Required.**
    # The network output's gateway network name.
    member network_name : ::String, "networkName", required: true

    # **Required.**
    # The network output port.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The network output protocol.
    #
    # **Note:**
    #
    # Elemental MediaConnect no longer supports the Fujitsu QoS protocol.
    # This reference is maintained for legacy purposes only.
    member protocol : (AWS::MediaConnect::Protocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::Protocol, required: true

    # **Required.**
    # The network output TTL.
    member ttl : ::Int32, "ttl", required: true

    define_shape_methods
  end

  # Add a network source to an existing bridge.
  class AddBridgeNetworkSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The network source multicast IP.
    member multicast_ip : ::String, "multicastIp", required: true

    # The settings related to the multicast source.
    member multicast_source_settings : AWS::MediaConnect::MulticastSourceSettings, "multicastSourceSettings"

    # **Required.**
    # The name of the network source. This name is used to reference the
    # source and must be unique among sources in this bridge.
    member name : ::String, "name", required: true

    # **Required.**
    # The network source's gateway network name.
    member network_name : ::String, "networkName", required: true

    # **Required.**
    # The network source port.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The network source protocol.
    #
    # **Note:**
    #
    # Elemental MediaConnect no longer supports the Fujitsu QoS protocol.
    # This reference is maintained for legacy purposes only.
    member protocol : (AWS::MediaConnect::Protocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::Protocol, required: true

    define_shape_methods
  end

  # Add outputs to the specified bridge.
  class AddBridgeOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The network output of the bridge. A network output is delivered to
    # your premises.
    member network_output : AWS::MediaConnect::AddBridgeNetworkOutputRequest, "networkOutput"

    define_shape_methods
  end

  class AddBridgeOutputsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bridge that you want to update.
    member bridge_arn : ::String, "BridgeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "BridgeArn"}

    # **Required.**
    # The outputs that you want to add to this bridge.
    member outputs : ::Array(AWS::MediaConnect::AddBridgeOutputRequest), "outputs", required: true

    define_shape_methods
  end

  class AddBridgeOutputsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the bridge that you added outputs to.
    member bridge_arn : ::String, "bridgeArn"

    # The outputs that you added to this bridge.
    member outputs : ::Array(AWS::MediaConnect::BridgeOutput), "outputs"

    define_shape_methods
  end

  # Add an output to a bridge.
  class AddBridgeSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The source of the flow.
    member flow_source : AWS::MediaConnect::AddBridgeFlowSourceRequest, "flowSource"

    # The source of the network.
    member network_source : AWS::MediaConnect::AddBridgeNetworkSourceRequest, "networkSource"

    define_shape_methods
  end

  class AddBridgeSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bridge that you want to update.
    member bridge_arn : ::String, "BridgeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "BridgeArn"}

    # **Required.**
    # The sources that you want to add to this bridge.
    member sources : ::Array(AWS::MediaConnect::AddBridgeSourceRequest), "sources", required: true

    define_shape_methods
  end

  class AddBridgeSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the bridge that you added sources to.
    member bridge_arn : ::String, "bridgeArn"

    # The sources that you added to this bridge.
    member sources : ::Array(AWS::MediaConnect::BridgeSource), "sources"

    define_shape_methods
  end

  # Create a bridge with the egress bridge type. An egress bridge is a
  # cloud-to-ground bridge. The content comes from an existing MediaConnect
  # flow and is delivered to your premises.
  class AddEgressGatewayBridgeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum expected bitrate (in bps) of the egress bridge.
    member max_bitrate : ::Int32, "maxBitrate", required: true

    define_shape_methods
  end

  class AddFlowMediaStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    # **Required.**
    # The media streams that you want to add to the flow.
    member media_streams : ::Array(AWS::MediaConnect::AddMediaStreamRequest), "mediaStreams", required: true

    define_shape_methods
  end

  class AddFlowMediaStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that you added media streams to.
    member flow_arn : ::String, "flowArn"

    # The media streams that you added to the flow.
    member media_streams : ::Array(AWS::MediaConnect::MediaStream), "mediaStreams"

    define_shape_methods
  end

  struct AddFlowOutputs420ExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Exception raised by Elemental MediaConnect when adding the flow output.
  # See the error message for the operation for more information on the
  # cause of this exception.
  class AddFlowOutputs420Exception < ServiceError
    json_error AddFlowOutputs420ExceptionPayload, message: message, message_key: "message"
  end

  class AddFlowOutputsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that you want to add
    # outputs to.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    # **Required.**
    # A list of outputs that you want to add to the flow.
    member outputs : ::Array(AWS::MediaConnect::AddOutputRequest), "outputs", required: true

    define_shape_methods
  end

  class AddFlowOutputsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that these outputs were added to.
    member flow_arn : ::String, "flowArn"

    # The details of the newly added outputs.
    member outputs : ::Array(AWS::MediaConnect::Output), "outputs"

    define_shape_methods
  end

  class AddFlowSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that you want to update.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    # **Required.**
    # A list of sources that you want to add to the flow.
    member sources : ::Array(AWS::MediaConnect::SetSourceRequest), "sources", required: true

    define_shape_methods
  end

  class AddFlowSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that these sources were added to.
    member flow_arn : ::String, "flowArn"

    # The details of the newly added sources.
    member sources : ::Array(AWS::MediaConnect::Source), "sources"

    define_shape_methods
  end

  class AddFlowVpcInterfacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that you want to update.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    # **Required.**
    # A list of VPC interfaces that you want to add to the flow.
    member vpc_interfaces : ::Array(AWS::MediaConnect::VpcInterfaceRequest), "vpcInterfaces", required: true

    define_shape_methods
  end

  class AddFlowVpcInterfacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that these VPC interfaces were added to.
    member flow_arn : ::String, "flowArn"

    # The details of the newly added VPC interfaces.
    member vpc_interfaces : ::Array(AWS::MediaConnect::VpcInterface), "vpcInterfaces"

    define_shape_methods
  end

  # Create a bridge with the ingress bridge type. An ingress bridge is a
  # ground-to-cloud bridge. The content originates at your premises and is
  # delivered to the cloud.
  class AddIngressGatewayBridgeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum expected bitrate (in bps) of the ingress bridge.
    member max_bitrate : ::Int32, "maxBitrate", required: true

    # **Required.**
    # The maximum number of expected outputs on the ingress bridge.
    member max_outputs : ::Int32, "maxOutputs", required: true

    define_shape_methods
  end

  # Create a maintenance setting for a flow.
  class AddMaintenance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A day of a week when the maintenance will happen.
    member maintenance_day : (AWS::MediaConnect::MaintenanceDay | ::String), "maintenanceDay", converter: AWS::MediaConnect::Converters::MaintenanceDay, required: true

    # **Required.**
    # UTC time when the maintenance will happen.
    #
    # Use 24-hour HH:MM format.
    #
    # Minutes must be 00.
    #
    # Example: 13:00.
    #
    # The default value is 02:00.
    member maintenance_start_hour : ::String, "maintenanceStartHour", required: true

    define_shape_methods
  end

  # The media stream that you want to add to the flow.
  class AddMediaStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The attributes that you want to assign to the new media stream.
    member attributes : AWS::MediaConnect::MediaStreamAttributesRequest, "attributes"

    # The sample rate (in Hz) for the stream. If the media stream type is
    # video or ancillary data, set this value to 90000. If the media stream
    # type is audio, set this value to either 48000 or 96000.
    member clock_rate : ::Int32, "clockRate"

    # A description that can help you quickly identify what your media
    # stream is used for.
    member description : ::String, "description"

    # **Required.**
    # A unique identifier for the media stream.
    member media_stream_id : ::Int32, "mediaStreamId", required: true

    # **Required.**
    # A name that helps you distinguish one media stream from another.
    member media_stream_name : ::String, "mediaStreamName", required: true

    # **Required.**
    # The type of media stream.
    member media_stream_type : (AWS::MediaConnect::MediaStreamType | ::String), "mediaStreamType", converter: AWS::MediaConnect::Converters::MediaStreamType, required: true

    # The resolution of the video.
    member video_format : ::String, "videoFormat"

    # The key-value pairs that can be used to tag and organize the media
    # stream.
    member media_stream_tags : ::Hash(::String, ::String), "mediaStreamTags"

    define_shape_methods
  end

  # A request to add an output to a flow.
  class AddOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The range of IP addresses that should be allowed to initiate output
    # requests to this flow. These IP addresses should be in the form of a
    # Classless Inter-Domain Routing (CIDR) block; for example, 10.0.0.0/16.
    member cidr_allow_list : ::Array(::String), "cidrAllowList"

    # A description of the output. This description appears only on the
    # Audit Manager console and will not be seen by the end user.
    member description : ::String, "description"

    # The IP address from which video will be sent to output destinations.
    member destination : ::String, "destination"

    # The type of key used for the encryption. If no keyType is provided,
    # the service will use the default setting (static-key). Allowable
    # encryption types: static-key.
    member encryption : AWS::MediaConnect::Encryption, "encryption"

    # The maximum latency in milliseconds. This parameter applies only to
    # RIST-based and Zixi-based streams.
    member max_latency : ::Int32, "maxLatency"

    # The media streams that are associated with the output, and the
    # parameters for those associations.
    member media_stream_output_configurations : ::Array(AWS::MediaConnect::MediaStreamOutputConfigurationRequest), "mediaStreamOutputConfigurations"

    # The minimum latency in milliseconds for SRT-based streams. In streams
    # that use the SRT protocol, this value that you set on your
    # MediaConnect source or output represents the minimal potential latency
    # of that connection. The latency of the stream is set to the highest
    # number between the sender’s minimum latency and the receiver’s
    # minimum latency.
    member min_latency : ::Int32, "minLatency"

    # The name of the output. This value must be unique within the current
    # flow.
    member name : ::String, "name"

    # The port to use when content is distributed to this output.
    member port : ::Int32, "port"

    # The protocol to use for the output.
    #
    # **Note:**
    #
    # Elemental MediaConnect no longer supports the Fujitsu QoS protocol.
    # This reference is maintained for legacy purposes only.
    member protocol : (AWS::MediaConnect::Protocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::Protocol

    # The remote ID for the Zixi-pull output stream.
    member remote_id : ::String, "remoteId"

    # The port that the flow uses to send outbound requests to initiate
    # connection with the sender.
    member sender_control_port : ::Int32, "senderControlPort"

    # The smoothing latency in milliseconds for RIST, RTP, and RTP-FEC
    # streams.
    member smoothing_latency : ::Int32, "smoothingLatency"

    # The stream ID that you want to use for this transport. This parameter
    # applies only to Zixi and SRT caller-based streams.
    member stream_id : ::String, "streamId"

    # The name of the VPC interface attachment to use for this output.
    member vpc_interface_attachment : AWS::MediaConnect::VpcInterfaceAttachment, "vpcInterfaceAttachment"

    # An indication of whether the new output should be enabled or disabled
    # as soon as it is created. If you don't specify the outputStatus field
    # in your request, MediaConnect sets it to ENABLED.
    member output_status : (AWS::MediaConnect::OutputStatus | ::String), "outputStatus", converter: AWS::MediaConnect::Converters::OutputStatus

    # A quality setting for the NDI Speed HQ encoder.
    member ndi_speed_hq_quality : ::Int32, "ndiSpeedHqQuality"

    # A suffix for the name of the NDI® sender that the flow creates. If a
    # custom name isn't specified, MediaConnect uses the output name.
    member ndi_program_name : ::String, "ndiProgramName"

    # The key-value pairs that can be used to tag and organize the output.
    member output_tags : ::Hash(::String, ::String), "outputTags"

    # Indicates whether to enable or disable router integration when
    # creating a new flow output.
    member router_integration_state : (AWS::MediaConnect::State | ::String), "routerIntegrationState", converter: AWS::MediaConnect::Converters::State

    member router_integration_transit_encryption : AWS::MediaConnect::FlowTransitEncryption, "routerIntegrationTransitEncryption"

    # Controls how MediaConnect generates timecodes for NDI output frames.
    # If you don't specify this field, MediaConnect uses
    # `EMBEDDED_TIMECODE`.
    #
    # - `EMBEDDED_TIMECODE` (default) - Preserves timecodes from the input
    #   transport stream. The timecodes must be embedded in the video stream
    #   as SEI timing messages. If no embedded timecode is detected,
    #   MediaConnect uses the UTC system time instead.
    # - `UTC_SYSTEM_TIME` - Generates timecodes based on the system clock
    #   time when each frame is sent.
    member ndi_output_timecode_source : (AWS::MediaConnect::NdiOutputTimecodeSource | ::String), "ndiOutputTimecodeSource", converter: AWS::MediaConnect::Converters::NdiOutputTimecodeSource

    # The audio reference level of the NDI receiver, in decibels relative to
    # full scale (dBFS). Common values are `-20` (NDI and SMPTE) and `-18`
    # (EBU). If you don't specify this field, MediaConnect uses `-20`.
    member ndi_audio_reference_level : ::Int32, "ndiAudioReferenceLevel"

    # The settings for an output that pushes a stream to a destination using
    # the RTMP (Real-Time Messaging Protocol) protocol, or RTMPS (RTMP over
    # TLS) when TLS encryption is specified.
    member rtmp_push_settings : AWS::MediaConnect::RtmpPushOutputSettings, "rtmpPushSettings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::Algorithm, Algorithm,
    {Aes128, "aes128", ""},
    {Aes192, "aes192", ""},
    {Aes256, "aes256", ""},
  )

  # Specifies the configuration for audio stream metrics monitoring.
  class AudioMonitoringSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Detects periods of silence.
    member silent_audio : AWS::MediaConnect::SilentAudio, "silentAudio"

    define_shape_methods
  end

  # The configuration settings for automatic Packet ID (PID) assignment.
  # These settings apply to any PID mapping rule that uses the `auto`
  # action, including the default action.
  class AutoPidMapConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The first PID in the range for automatic PID assignment.
    member start_pid : ::Int32, "startPid", required: true

    # **Required.**
    # The number of PIDs in the range for automatic PID assignment.
    member pids_per_program : ::Int32, "pidsPerProgram", required: true

    define_shape_methods
  end

  # Configuration settings for automatic encryption key management, where
  # MediaConnect handles key creation and rotation.
  class AutomaticEncryptionKeyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The configuration for automatic endpoint encryption. In this mode,
  # MediaConnect determines the encryption key when the endpoint connects.
  # This type does not require any additional settings.
  class AutomaticEndpointEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The automatic RTMP naming configuration, where MediaConnect generates
  # the application and stream names. This type does not require any
  # additional settings.
  class AutomaticRtmpPushNamingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown if the request contains a semantic error. The
  # precise meaning depends on the API, and is documented in the error
  # message.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # An error for a destination endpoint that MediaConnect couldn't retrieve
  # in a `BatchGetDestinationEndpoint` request.
  class BatchGetDestinationEndpointError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination endpoint that
    # MediaConnect couldn't retrieve.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The error code.
    member code : ::String, "code", required: true

    # **Required.**
    # A description of the error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchGetDestinationEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Names (ARNs) of one or more destination endpoints
    # to retrieve. You can specify from 1 to 20 ARNs.
    member arns : ::Array(::String), "Arns", ignore_serialize: true, required: true, http: {location: :query, wire: "arns", list: true}

    define_shape_methods
  end

  class BatchGetDestinationEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The destination endpoints that MediaConnect successfully retrieved.
    member destination_endpoints : ::Array(AWS::MediaConnect::DestinationEndpoint), "destinationEndpoints", required: true

    # **Required.**
    # The errors for any destination endpoints that MediaConnect couldn't
    # retrieve.
    member errors : ::Array(AWS::MediaConnect::BatchGetDestinationEndpointError), "errors", required: true

    define_shape_methods
  end

  # An error that occurred when retrieving multiple router inputs in the
  # BatchGetRouterInput operation, including the ARN, error code, and error
  # message.
  class BatchGetRouterInputError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the router input for which the error
    # occurred.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The error code associated with the error.
    member code : ::String, "code", required: true

    # **Required.**
    # A message describing the error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchGetRouterInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Names (ARNs) of the router inputs you want to
    # retrieve information about.
    member arns : ::Array(::String), "Arns", ignore_serialize: true, required: true, http: {location: :query, wire: "arns", list: true}

    define_shape_methods
  end

  class BatchGetRouterInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of router inputs that were successfully retrieved.
    member router_inputs : ::Array(AWS::MediaConnect::RouterInput), "routerInputs", required: true

    # **Required.**
    # An array of errors that occurred when retrieving the requested router
    # inputs.
    member errors : ::Array(AWS::MediaConnect::BatchGetRouterInputError), "errors", required: true

    define_shape_methods
  end

  # An error that occurred when retrieving multiple router network
  # interfaces in the BatchGetRouterNetworkInterface operation, including
  # the ARN, error code, and error message.
  class BatchGetRouterNetworkInterfaceError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the router network interface for
    # which the error occurred.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The error code associated with the error.
    member code : ::String, "code", required: true

    # **Required.**
    # A message describing the error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchGetRouterNetworkInterfaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Names (ARNs) of the router network interfaces you
    # want to retrieve information about.
    member arns : ::Array(::String), "Arns", ignore_serialize: true, required: true, http: {location: :query, wire: "arns", list: true}

    define_shape_methods
  end

  class BatchGetRouterNetworkInterfaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of router network interfaces that were successfully
    # retrieved.
    member router_network_interfaces : ::Array(AWS::MediaConnect::RouterNetworkInterface), "routerNetworkInterfaces", required: true

    # **Required.**
    # An array of errors that occurred when retrieving the requested router
    # network interfaces.
    member errors : ::Array(AWS::MediaConnect::BatchGetRouterNetworkInterfaceError), "errors", required: true

    define_shape_methods
  end

  # An error that occurred when retrieving multiple router outputs in the
  # BatchGetRouterOutput operation, including the ARN, error code, and error
  # message.
  class BatchGetRouterOutputError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the router output for which the
    # error occurred.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The error code associated with the error.
    member code : ::String, "code", required: true

    # **Required.**
    # A message describing the error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchGetRouterOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Names (ARNs) of the router outputs you want to
    # retrieve information about.
    member arns : ::Array(::String), "Arns", ignore_serialize: true, required: true, http: {location: :query, wire: "arns", list: true}

    define_shape_methods
  end

  class BatchGetRouterOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of router outputs that were successfully retrieved.
    member router_outputs : ::Array(AWS::MediaConnect::RouterOutput), "routerOutputs", required: true

    # **Required.**
    # An array of errors that occurred when retrieving the requested router
    # outputs.
    member errors : ::Array(AWS::MediaConnect::BatchGetRouterOutputError), "errors", required: true

    define_shape_methods
  end

  # An error for a source endpoint that MediaConnect couldn't retrieve in a
  # `BatchGetSourceEndpoint` request.
  class BatchGetSourceEndpointError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the source endpoint that
    # MediaConnect couldn't retrieve.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The error code.
    member code : ::String, "code", required: true

    # **Required.**
    # A description of the error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchGetSourceEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Names (ARNs) of one or more source endpoints to
    # retrieve. You can specify from 1 to 20 ARNs.
    member arns : ::Array(::String), "Arns", ignore_serialize: true, required: true, http: {location: :query, wire: "arns", list: true}

    define_shape_methods
  end

  class BatchGetSourceEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source endpoints that MediaConnect successfully retrieved.
    member source_endpoints : ::Array(AWS::MediaConnect::SourceEndpoint), "sourceEndpoints", required: true

    # **Required.**
    # The errors for any source endpoints that MediaConnect couldn't
    # retrieve.
    member errors : ::Array(AWS::MediaConnect::BatchGetSourceEndpointError), "errors", required: true

    define_shape_methods
  end

  # Configures settings for the `BlackFrames` metric.
  class BlackFrames
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether the `BlackFrames` metric is enabled or disabled.
    member state : (AWS::MediaConnect::State | ::String), "state", converter: AWS::MediaConnect::Converters::State

    # Specifies the number of consecutive seconds of black frames that
    # triggers an event or alert.
    member threshold_seconds : ::Int32, "thresholdSeconds"

    define_shape_methods
  end

  # Detects black frames in the router input's source content and reports
  # them through a CloudWatch metric, an EventBridge event, and a router
  # input message.
  class BlackFramesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether black frames detection is enabled or disabled.
    member state : (AWS::MediaConnect::ContentQualityAnalysisState | ::String), "state", converter: AWS::MediaConnect::Converters::ContentQualityAnalysisState, required: true

    # **Required.**
    # The number of consecutive seconds of black frames that MediaConnect
    # must detect before it reports an issue.
    member threshold_seconds : ::Int32, "thresholdSeconds", required: true

    define_shape_methods
  end

  # A Bridge is the connection between your data center's Instances and the
  # Amazon Web Services cloud. A bridge can be used to send video from the
  # Amazon Web Services cloud to your data center or from your data center
  # to the Amazon Web Services cloud.
  class Bridge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Number (ARN) of the bridge.
    member bridge_arn : ::String, "bridgeArn", required: true

    # Messages with details about the bridge.
    member bridge_messages : ::Array(AWS::MediaConnect::MessageDetail), "bridgeMessages"

    # **Required.**
    # The state of the bridge.
    member bridge_state : (AWS::MediaConnect::BridgeState | ::String), "bridgeState", converter: AWS::MediaConnect::Converters::BridgeState, required: true

    # An egress bridge is a cloud-to-ground bridge. The content comes from
    # an existing MediaConnect flow and is delivered to your premises.
    member egress_gateway_bridge : AWS::MediaConnect::EgressGatewayBridge, "egressGatewayBridge"

    # An ingress bridge is a ground-to-cloud bridge. The content originates
    # at your premises and is delivered to the cloud.
    member ingress_gateway_bridge : AWS::MediaConnect::IngressGatewayBridge, "ingressGatewayBridge"

    # **Required.**
    # The name of the bridge.
    member name : ::String, "name", required: true

    # The outputs on this bridge.
    member outputs : ::Array(AWS::MediaConnect::BridgeOutput), "outputs"

    # **Required.**
    # The placement Amazon Resource Number (ARN) of the bridge.
    member placement_arn : ::String, "placementArn", required: true

    # The settings for source failover.
    member source_failover_config : AWS::MediaConnect::FailoverConfig, "sourceFailoverConfig"

    # The sources on this bridge.
    member sources : ::Array(AWS::MediaConnect::BridgeSource), "sources"

    define_shape_methods
  end

  # The output of the bridge. A flow output is delivered to the Amazon Web
  # Services cloud.
  class BridgeFlowOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Number (ARN) of the cloud flow.
    member flow_arn : ::String, "flowArn", required: true

    # **Required.**
    # The Amazon Resource Number (ARN) of the flow source.
    member flow_source_arn : ::String, "flowSourceArn", required: true

    # **Required.**
    # The name of the bridge's output.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # The source of the bridge. A flow source originates in MediaConnect as an
  # existing cloud flow.
  class BridgeFlowSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the cloud flow used as a source of this bridge.
    member flow_arn : ::String, "flowArn", required: true

    # The name of the VPC interface attachment to use for this source.
    member flow_vpc_interface_attachment : AWS::MediaConnect::VpcInterfaceAttachment, "flowVpcInterfaceAttachment"

    # **Required.**
    # The name of the flow source.
    member name : ::String, "name", required: true

    # The Amazon Resource Number (ARN) of the output.
    member output_arn : ::String, "outputArn"

    define_shape_methods
  end

  # The output of the bridge. A network output is delivered to your
  # premises.
  class BridgeNetworkOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The network output IP address.
    member ip_address : ::String, "ipAddress", required: true

    # **Required.**
    # The network output name.
    member name : ::String, "name", required: true

    # **Required.**
    # The network output's gateway network name.
    member network_name : ::String, "networkName", required: true

    # **Required.**
    # The network output's port.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The network output protocol.
    #
    # **Note:**
    #
    # Elemental MediaConnect no longer supports the Fujitsu QoS protocol.
    # This reference is maintained for legacy purposes only.
    member protocol : (AWS::MediaConnect::Protocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::Protocol, required: true

    # **Required.**
    # The network output TTL.
    member ttl : ::Int32, "ttl", required: true

    define_shape_methods
  end

  # The source of the bridge. A network source originates at your premises.
  class BridgeNetworkSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The network source multicast IP.
    member multicast_ip : ::String, "multicastIp", required: true

    # The settings related to the multicast source.
    member multicast_source_settings : AWS::MediaConnect::MulticastSourceSettings, "multicastSourceSettings"

    # **Required.**
    # The name of the network source.
    member name : ::String, "name", required: true

    # **Required.**
    # The network source's gateway network name.
    member network_name : ::String, "networkName", required: true

    # **Required.**
    # The network source port.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The network source protocol.
    #
    # **Note:**
    #
    # Elemental MediaConnect no longer supports the Fujitsu QoS protocol.
    # This reference is maintained for legacy purposes only.
    member protocol : (AWS::MediaConnect::Protocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::Protocol, required: true

    define_shape_methods
  end

  # The output of the bridge.
  class BridgeOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The output of the associated flow.
    member flow_output : AWS::MediaConnect::BridgeFlowOutput, "flowOutput"

    # The network output for the bridge.
    member network_output : AWS::MediaConnect::BridgeNetworkOutput, "networkOutput"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::BridgePlacement, BridgePlacement,
    {Available, "AVAILABLE", ""},
    {Locked, "LOCKED", ""},
  )

  # The bridge's source.
  class BridgeSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source of the associated flow.
    member flow_source : AWS::MediaConnect::BridgeFlowSource, "flowSource"

    # The network source for the bridge.
    member network_source : AWS::MediaConnect::BridgeNetworkSource, "networkSource"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::BridgeState, BridgeState,
    {Creating, "CREATING", ""},
    {Standby, "STANDBY", ""},
    {Starting, "STARTING", ""},
    {Deploying, "DEPLOYING", ""},
    {Active, "ACTIVE", ""},
    {Stopping, "STOPPING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {StartFailed, "START_FAILED", ""},
    {StartPending, "START_PENDING", ""},
    {StopFailed, "STOP_FAILED", ""},
    {Updating, "UPDATING", ""},
  )

  # The color signaling of the video stream.
  class ColorInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The color primaries that the video stream uses (for example, `BT709`
    # or `BT2020`).
    member colorimetry : (AWS::MediaConnect::VideoColorimetry | ::String), "colorimetry", converter: AWS::MediaConnect::Converters::VideoColorimetry

    # The transfer characteristics that the video stream uses (for example,
    # `BT601`, `BT709`, `BT2100_PQ`, or `BT2100_HLG`).
    member transfer_characteristics : (AWS::MediaConnect::VideoTransferCharacteristics | ::String), "transferCharacteristics", converter: AWS::MediaConnect::Converters::VideoTransferCharacteristics

    # The YCbCr matrix coefficients that the video stream uses (for example,
    # `BT709` or `BT2020_NCL`).
    member matrix_coefficients : (AWS::MediaConnect::VideoMatrixCoefficients | ::String), "matrixCoefficients", converter: AWS::MediaConnect::Converters::VideoMatrixCoefficients

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::Colorimetry, Colorimetry,
    {Bt601, "BT601", ""},
    {Bt709, "BT709", ""},
    {Bt2020, "BT2020", ""},
    {Bt2100, "BT2100", ""},
    {St20651, "ST2065-1", ""},
    {St20653, "ST2065-3", ""},
    {Xyz, "XYZ", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested operation would cause a conflict with the current state of
  # a service resource associated with the request. Resolve the conflict
  # before retrying this request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class ConnectEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination endpoint to connect.
    member destination_endpoint_arn : ::String, "DestinationEndpointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DestinationEndpointArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the source endpoint to connect.
    member source_endpoint_arn : ::String, "sourceEndpointArn", required: true

    define_shape_methods
  end

  class ConnectEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the connected destination endpoint.
    member destination_endpoint_arn : ::String, "destinationEndpointArn", required: true

    # **Required.**
    # The name of the connected destination endpoint.
    member destination_endpoint_name : ::String, "destinationEndpointName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the connected source endpoint.
    member source_endpoint_arn : ::String, "sourceEndpointArn", required: true

    # **Required.**
    # The name of the connected source endpoint.
    member source_endpoint_name : ::String, "sourceEndpointName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::ConnectionStatus, ConnectionStatus,
    {Connected, "CONNECTED", ""},
    {Disconnected, "DISCONNECTED", ""},
  )

  # The cross-account sharing details for an endpoint that another account
  # shares with this account.
  class ConsumedResourceShareDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Amazon Web Services account that owns the shared
    # endpoint.
    member owner_account_id : ::String, "ownerAccountId", required: true

    define_shape_methods
  end

  # Configures the content quality analysis features for the router input.
  class ContentQualityAnalysisFeatureConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Settings for black frames detection.
    member black_frames : AWS::MediaConnect::BlackFramesConfiguration, "blackFrames"

    # Settings for frozen frames detection.
    member frozen_frames : AWS::MediaConnect::FrozenFramesConfiguration, "frozenFrames"

    # Settings for silent audio detection.
    member silent_audio : AWS::MediaConnect::SilentAudioConfiguration, "silentAudio"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::ContentQualityAnalysisState, ContentQualityAnalysisState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  struct CreateBridge420ExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Exception raised by Elemental MediaConnect when creating the bridge. See
  # the error message for the operation for more information on the cause of
  # this exception.
  class CreateBridge420Exception < ServiceError
    json_error CreateBridge420ExceptionPayload, message: message, message_key: "message"
  end

  class CreateBridgeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An egress bridge is a cloud-to-ground bridge. The content comes from
    # an existing MediaConnect flow and is delivered to your premises.
    member egress_gateway_bridge : AWS::MediaConnect::AddEgressGatewayBridgeRequest, "egressGatewayBridge"

    # An ingress bridge is a ground-to-cloud bridge. The content originates
    # at your premises and is delivered to the cloud.
    member ingress_gateway_bridge : AWS::MediaConnect::AddIngressGatewayBridgeRequest, "ingressGatewayBridge"

    # **Required.**
    # The name of the bridge. This name can not be modified after the bridge
    # is created.
    member name : ::String, "name", required: true

    # The outputs that you want to add to this bridge.
    member outputs : ::Array(AWS::MediaConnect::AddBridgeOutputRequest), "outputs"

    # **Required.**
    # The bridge placement Amazon Resource Number (ARN).
    member placement_arn : ::String, "placementArn", required: true

    # The settings for source failover.
    member source_failover_config : AWS::MediaConnect::FailoverConfig, "sourceFailoverConfig"

    # **Required.**
    # The sources that you want to add to this bridge.
    member sources : ::Array(AWS::MediaConnect::AddBridgeSourceRequest), "sources", required: true

    define_shape_methods
  end

  class CreateBridgeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the bridge that was created.
    member bridge : AWS::MediaConnect::Bridge, "bridge"

    define_shape_methods
  end

  struct CreateFlow420ExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Exception raised by Elemental MediaConnect when creating the flow. See
  # the error message for the operation for more information on the cause of
  # this exception.
  class CreateFlow420Exception < ServiceError
    json_error CreateFlow420ExceptionPayload, message: message, message_key: "message"
  end

  class CreateFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Availability Zone that you want to create the flow in. These
    # options are limited to the Availability Zones within the current
    # Amazon Web Services Region.
    member availability_zone : ::String, "availabilityZone"

    # The entitlements that you want to grant on a flow.
    member entitlements : ::Array(AWS::MediaConnect::GrantEntitlementRequest), "entitlements"

    # The media streams that you want to add to the flow. You can associate
    # these media streams with sources and outputs on the flow.
    member media_streams : ::Array(AWS::MediaConnect::AddMediaStreamRequest), "mediaStreams"

    # **Required.**
    # The name of the flow.
    member name : ::String, "name", required: true

    # The outputs that you want to add to this flow.
    member outputs : ::Array(AWS::MediaConnect::AddOutputRequest), "outputs"

    # The settings for the source that you want to use for the new flow.
    member source : AWS::MediaConnect::SetSourceRequest, "source"

    # The settings for source failover.
    member source_failover_config : AWS::MediaConnect::FailoverConfig, "sourceFailoverConfig"

    # The sources that are assigned to the flow.
    member sources : ::Array(AWS::MediaConnect::SetSourceRequest), "sources"

    # The VPC interfaces you want on the flow.
    member vpc_interfaces : ::Array(AWS::MediaConnect::VpcInterfaceRequest), "vpcInterfaces"

    # The maintenance settings you want to use for the flow.
    member maintenance : AWS::MediaConnect::AddMaintenance, "maintenance"

    # The settings for source monitoring.
    member source_monitoring_config : AWS::MediaConnect::MonitoringConfig, "sourceMonitoringConfig"

    # Determines the processing capacity and feature set of the flow. Set
    # this optional parameter to `LARGE` if you want to enable NDI sources
    # or outputs on the flow.
    member flow_size : (AWS::MediaConnect::FlowSize | ::String), "flowSize", converter: AWS::MediaConnect::Converters::FlowSize

    # Specifies the configuration settings for a flow's NDI source or
    # output. Required when the flow includes an NDI source or output.
    member ndi_config : AWS::MediaConnect::NdiConfig, "ndiConfig"

    member encoding_config : AWS::MediaConnect::EncodingConfig, "encodingConfig"

    # The key-value pairs that can be used to tag and organize the flow.
    member flow_tags : ::Hash(::String, ::String), "flowTags"

    define_shape_methods
  end

  class CreateFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The flow that you created.
    member flow : AWS::MediaConnect::Flow, "flow"

    define_shape_methods
  end

  struct CreateGateway420ExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Exception raised by Elemental MediaConnect when creating the gateway.
  # See the error message for the operation for more information on the
  # cause of this exception.
  class CreateGateway420Exception < ServiceError
    json_error CreateGateway420ExceptionPayload, message: message, message_key: "message"
  end

  class CreateGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The range of IP addresses that are allowed to contribute content or
    # initiate output requests for flows communicating with this gateway.
    # These IP addresses should be in the form of a Classless Inter-Domain
    # Routing (CIDR) block; for example, 10.0.0.0/16.
    member egress_cidr_blocks : ::Array(::String), "egressCidrBlocks", required: true

    # **Required.**
    # The name of the gateway. This name can not be modified after the
    # gateway is created.
    member name : ::String, "name", required: true

    # **Required.**
    # The list of networks that you want to add to the gateway.
    member networks : ::Array(AWS::MediaConnect::GatewayNetwork), "networks", required: true

    define_shape_methods
  end

  class CreateGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The gateway that you created.
    member gateway : AWS::MediaConnect::Gateway, "gateway"

    define_shape_methods
  end

  class CreateRouterInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the router input.
    member name : ::String, "name", required: true

    # **Required.**
    # The configuration settings for the router input, which can include the
    # protocol, network interface, and other details.
    member configuration : AWS::MediaConnect::RouterInputConfiguration::Type, "configuration", converter: AWS::MediaConnect::RouterInputConfiguration, required: true

    # **Required.**
    # The maximum bitrate for the router input.
    member maximum_bitrate : ::Int64, "maximumBitrate", required: true

    # **Required.**
    # Specifies whether the router input can be assigned to outputs in
    # different Regions. REGIONAL (default) - connects only to outputs in
    # same Region. GLOBAL - connects to outputs in any Region.
    member routing_scope : (AWS::MediaConnect::RoutingScope | ::String), "routingScope", converter: AWS::MediaConnect::Converters::RoutingScope, required: true

    # **Required.**
    # The tier level for the router input. The tier sets the maximum
    # bitrate, in Mbps, for the router input. Valid values include the
    # following:
    #
    # - `INPUT_20` – 20 Mbps
    # - `INPUT_50` – 50 Mbps
    # - `INPUT_100` – 100 Mbps
    # - `INPUT_250` – 250 Mbps
    # - `INPUT_500` – 500 Mbps
    #
    # The 250 Mbps and 500 Mbps tiers are high-bitrate tiers that support
    # TR-07 (JPEG XS) workflows.
    member tier : (AWS::MediaConnect::RouterInputTier | ::String), "tier", converter: AWS::MediaConnect::Converters::RouterInputTier, required: true

    # The Amazon Web Services Region for the router input. Defaults to the
    # current region if not specified.
    member region_name : ::String, "regionName"

    # The Availability Zone where you want to create the router input. This
    # must be a valid Availability Zone for the region specified by
    # `regionName`, or the current region if no `regionName` is provided.
    member availability_zone : ::String, "availabilityZone"

    # The transit encryption settings for the router input.
    member transit_encryption : AWS::MediaConnect::RouterInputTransitEncryption, "transitEncryption"

    # The maintenance configuration settings for the router input, including
    # preferred maintenance windows and schedules.
    member maintenance_configuration : AWS::MediaConnect::MaintenanceConfiguration::Type, "maintenanceConfiguration", converter: AWS::MediaConnect::MaintenanceConfiguration

    # Key-value pairs that can be used to tag and organize this router
    # input.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique identifier for the request to ensure idempotency.
    member client_token : ::String, "clientToken"

    # The content quality analysis configuration for the router input.
    member content_quality_analysis_configuration : AWS::MediaConnect::RouterContentQualityAnalysisConfiguration::Type, "contentQualityAnalysisConfiguration", converter: AWS::MediaConnect::RouterContentQualityAnalysisConfiguration

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRouterInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The newly-created router input.
    member router_input : AWS::MediaConnect::RouterInput, "routerInput", required: true

    define_shape_methods
  end

  class CreateRouterNetworkInterfaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the router network interface.
    member name : ::String, "name", required: true

    # **Required.**
    # The configuration settings for the router network interface.
    member configuration : AWS::MediaConnect::RouterNetworkInterfaceConfiguration::Type, "configuration", converter: AWS::MediaConnect::RouterNetworkInterfaceConfiguration, required: true

    # The Amazon Web Services Region for the router network interface.
    # Defaults to the current region if not specified.
    member region_name : ::String, "regionName"

    # Key-value pairs that can be used to tag and organize this router
    # network interface.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique identifier for the request to ensure idempotency.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRouterNetworkInterfaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The newly-created router network interface.
    member router_network_interface : AWS::MediaConnect::RouterNetworkInterface, "routerNetworkInterface", required: true

    define_shape_methods
  end

  class CreateRouterOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the router output.
    member name : ::String, "name", required: true

    # **Required.**
    # The configuration settings for the router output.
    member configuration : AWS::MediaConnect::RouterOutputConfiguration::Type, "configuration", converter: AWS::MediaConnect::RouterOutputConfiguration, required: true

    # **Required.**
    # The maximum bitrate for the router output.
    member maximum_bitrate : ::Int64, "maximumBitrate", required: true

    # **Required.**
    # Specifies whether the router output can take inputs that are in
    # different Regions. REGIONAL (default) - can only take inputs from same
    # Region. GLOBAL - can take inputs from any Region.
    member routing_scope : (AWS::MediaConnect::RoutingScope | ::String), "routingScope", converter: AWS::MediaConnect::Converters::RoutingScope, required: true

    # **Required.**
    # The tier level for the router output. The tier sets the maximum
    # bitrate, in Mbps, for the router output. Valid values include the
    # following:
    #
    # - `OUTPUT_20` – 20 Mbps
    # - `OUTPUT_50` – 50 Mbps
    # - `OUTPUT_100` – 100 Mbps
    # - `OUTPUT_250` – 250 Mbps
    # - `OUTPUT_500` – 500 Mbps
    #
    # The 250 Mbps and 500 Mbps tiers are high-bitrate tiers that support
    # TR-07 (JPEG XS) workflows.
    member tier : (AWS::MediaConnect::RouterOutputTier | ::String), "tier", converter: AWS::MediaConnect::Converters::RouterOutputTier, required: true

    # The Amazon Web Services Region for the router output. Defaults to the
    # current region if not specified.
    member region_name : ::String, "regionName"

    # The Availability Zone where you want to create the router output. This
    # must be a valid Availability Zone for the region specified by
    # `regionName`, or the current region if no `regionName` is provided.
    member availability_zone : ::String, "availabilityZone"

    # The maintenance configuration settings for the router output,
    # including preferred maintenance windows and schedules.
    member maintenance_configuration : AWS::MediaConnect::MaintenanceConfiguration::Type, "maintenanceConfiguration", converter: AWS::MediaConnect::MaintenanceConfiguration

    # Key-value pairs that can be used to tag this router output.
    member tags : ::Hash(::String, ::String), "tags"

    # The fabric configuration settings for the router output.
    member fabric_configuration : AWS::MediaConnect::FabricConfiguration, "fabricConfiguration"

    # A unique identifier for the request to ensure idempotency.
    member client_token : ::String, "clientToken"

    # The processor settings for the router output.
    member processors : AWS::MediaConnect::RouterOutputProcessors, "processors"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRouterOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The newly-created router output.
    member router_output : AWS::MediaConnect::RouterOutput, "routerOutput", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::Day, Day,
    {Monday, "MONDAY", ""},
    {Tuesday, "TUESDAY", ""},
    {Wednesday, "WEDNESDAY", ""},
    {Thursday, "THURSDAY", ""},
    {Friday, "FRIDAY", ""},
    {Saturday, "SATURDAY", ""},
    {Sunday, "SUNDAY", ""},
  )

  # Configuration settings for default maintenance scheduling.
  class DefaultMaintenanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DeleteBridgeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bridge that you want to delete.
    member bridge_arn : ::String, "BridgeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "BridgeArn"}

    define_shape_methods
  end

  class DeleteBridgeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the deleted bridge.
    member bridge_arn : ::String, "bridgeArn"

    define_shape_methods
  end

  class DeleteFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that you want to delete.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    define_shape_methods
  end

  class DeleteFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that was deleted.
    member flow_arn : ::String, "flowArn"

    # The status of the flow when the `DeleteFlow` process begins.
    member status : (AWS::MediaConnect::Status | ::String), "status", converter: AWS::MediaConnect::Converters::Status

    define_shape_methods
  end

  class DeleteGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway that you want to delete.
    member gateway_arn : ::String, "GatewayArn", ignore_serialize: true, required: true, http: {location: :label, wire: "GatewayArn"}

    define_shape_methods
  end

  class DeleteGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the gateway that was deleted.
    member gateway_arn : ::String, "gatewayArn"

    define_shape_methods
  end

  class DeleteRouterInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router input that you want to
    # delete.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class DeleteRouterInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the deleted router input.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the deleted router input.
    member name : ::String, "name", required: true

    # **Required.**
    # The current state of the deleted router input, indicating where it is
    # in the deletion process.
    member state : (AWS::MediaConnect::RouterInputState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterInputState, required: true

    define_shape_methods
  end

  class DeleteRouterNetworkInterfaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router network interface that
    # you want to delete.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class DeleteRouterNetworkInterfaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the deleted router network interface.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the deleted router network interface.
    member name : ::String, "name", required: true

    # **Required.**
    # The current state of the deleted router network interface, indicating
    # where it is in the deletion process.
    member state : (AWS::MediaConnect::RouterNetworkInterfaceState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterNetworkInterfaceState, required: true

    define_shape_methods
  end

  class DeleteRouterOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router output that you want to
    # delete.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class DeleteRouterOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the deleted router output.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the deleted router output.
    member name : ::String, "name", required: true

    # **Required.**
    # The current state of the deleted router output, indicating where it is
    # in the deletion process.
    member state : (AWS::MediaConnect::RouterOutputState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterOutputState, required: true

    define_shape_methods
  end

  class DeregisterDestinationEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination endpoint to
    # deregister.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class DeregisterDestinationEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination endpoint that was
    # deregistered.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the destination endpoint that was deregistered.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeregisterGatewayInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Force the deregistration of an instance. Force will deregister an
    # instance, even if there are bridges running on it.
    member force : ::Bool, "Force", ignore_serialize: true, http: {location: :query, wire: "force"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway that contains the
    # instance that you want to deregister.
    member gateway_instance_arn : ::String, "GatewayInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "GatewayInstanceArn"}

    define_shape_methods
  end

  class DeregisterGatewayInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the instance.
    member gateway_instance_arn : ::String, "gatewayInstanceArn"

    # The status of the instance.
    member instance_state : (AWS::MediaConnect::InstanceState | ::String), "instanceState", converter: AWS::MediaConnect::Converters::InstanceState

    define_shape_methods
  end

  class DeregisterSourceEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the source endpoint to deregister.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class DeregisterSourceEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the source endpoint that was
    # deregistered.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the source endpoint that was deregistered.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DescribeBridgeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bridge that you want to
    # describe.
    member bridge_arn : ::String, "BridgeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "BridgeArn"}

    define_shape_methods
  end

  class DescribeBridgeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bridge that you requested a description of.
    member bridge : AWS::MediaConnect::Bridge, "bridge"

    define_shape_methods
  end

  class DescribeFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the flow that you want to describe.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    define_shape_methods
  end

  class DescribeFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The flow that you requested a description of.
    member flow : AWS::MediaConnect::Flow, "flow"

    # Any errors that apply currently to the flow. If there are no errors,
    # MediaConnect will not include this field in the response.
    member messages : AWS::MediaConnect::Messages, "messages"

    define_shape_methods
  end

  class DescribeFlowSourceMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    define_shape_methods
  end

  class DescribeFlowSourceMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that DescribeFlowSourceMetadata was performed on.
    member flow_arn : ::String, "flowArn"

    # Provides a status code and message regarding issues found with the
    # flow source metadata.
    member messages : ::Array(AWS::MediaConnect::MessageDetail), "messages"

    # The timestamp of the most recent change in metadata for this flow’s
    # source.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter

    # Information about the flow's transport media.
    member transport_media_info : AWS::MediaConnect::TransportMediaInfo, "transportMediaInfo"

    # The NDI® specific information about the flow's source. This includes
    # the current active NDI sender, a list of all discovered NDI senders,
    # the associated media streams for the active NDI sender, and any
    # relevant status messages.
    member ndi_info : AWS::MediaConnect::NdiSourceMetadataInfo, "ndiInfo"

    # The RTMP (Real-Time Messaging Protocol) specific information about the
    # flow's source. This includes the application name, the stream name,
    # and the associated audio and video streams.
    member rtmp_info : AWS::MediaConnect::RtmpSourceMetadataInfo, "rtmpInfo"

    define_shape_methods
  end

  class DescribeFlowSourceThumbnailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    define_shape_methods
  end

  class DescribeFlowSourceThumbnailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the thumbnail, including thumbnail base64 string,
    # timecode and the time when thumbnail was generated.
    member thumbnail_details : AWS::MediaConnect::ThumbnailDetails, "thumbnailDetails"

    define_shape_methods
  end

  class DescribeGatewayInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway instance that you want
    # to describe.
    member gateway_instance_arn : ::String, "GatewayInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "GatewayInstanceArn"}

    define_shape_methods
  end

  class DescribeGatewayInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The gateway instance that you requested a description of.
    member gateway_instance : AWS::MediaConnect::GatewayInstance, "gatewayInstance"

    define_shape_methods
  end

  class DescribeGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the gateway that you want to describe.
    member gateway_arn : ::String, "GatewayArn", ignore_serialize: true, required: true, http: {location: :label, wire: "GatewayArn"}

    define_shape_methods
  end

  class DescribeGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The gateway that you wanted to describe.
    member gateway : AWS::MediaConnect::Gateway, "gateway"

    define_shape_methods
  end

  class DescribeOfferingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the offering.
    member offering_arn : ::String, "OfferingArn", ignore_serialize: true, required: true, http: {location: :label, wire: "OfferingArn"}

    define_shape_methods
  end

  class DescribeOfferingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The offering that you requested a description of.
    member offering : AWS::MediaConnect::Offering, "offering"

    define_shape_methods
  end

  class DescribeReservationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the offering.
    member reservation_arn : ::String, "ReservationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ReservationArn"}

    define_shape_methods
  end

  class DescribeReservationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pricing agreement for a discounted rate for a specific outbound
    # bandwidth that your MediaConnect account will use each month over a
    # specific time period. The discounted rate in the reservation applies
    # to outbound bandwidth for all flows from your account until your
    # account reaches the amount of bandwidth in your reservation. If you
    # use more outbound bandwidth than the agreed upon amount in a single
    # month, the overage is charged at the on-demand rate.
    member reservation : AWS::MediaConnect::Reservation, "reservation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::DesiredState, DesiredState,
    {Active, "ACTIVE", ""},
    {Standby, "STANDBY", ""},
    {Deleted, "DELETED", ""},
  )

  # The transport parameters that you want to associate with an outbound
  # media stream.
  class DestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IP address where you want MediaConnect to send contents of the
    # media stream.
    member destination_ip : ::String, "destinationIp", required: true

    # **Required.**
    # The port that you want MediaConnect to use when it distributes the
    # media stream to the output.
    member destination_port : ::Int32, "destinationPort", required: true

    # **Required.**
    # The VPC interface that you want to use for the media stream associated
    # with the output.
    member interface : AWS::MediaConnect::Interface, "interface", required: true

    # **Required.**
    # The IP address that the receiver requires in order to establish a
    # connection with the flow. This value is represented by the elastic
    # network interface IP address of the VPC. This field applies only to
    # outputs that use the CDI or ST 2110 JPEG XS or protocol.
    member outbound_ip : ::String, "outboundIp", required: true

    define_shape_methods
  end

  # The definition of a media stream that you want to associate with the
  # output.
  class DestinationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IP address where you want MediaConnect to send contents of the
    # media stream.
    member destination_ip : ::String, "destinationIp", required: true

    # **Required.**
    # The port that you want MediaConnect to use when it distributes the
    # media stream to the output.
    member destination_port : ::Int32, "destinationPort", required: true

    # **Required.**
    # The VPC interface that you want to use for the media stream associated
    # with the output.
    member interface : AWS::MediaConnect::InterfaceRequest, "interface", required: true

    define_shape_methods
  end

  # The details of a destination endpoint in MediaConnect, including its
  # configuration, state, and connection details.
  class DestinationEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the destination endpoint.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination endpoint.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the destination endpoint.
    member id : ::String, "id", required: true

    # **Required.**
    # The description of the destination endpoint.
    member description : ::String, "description", required: true

    # **Required.**
    # The name of the Amazon Web Services Region in which the destination
    # endpoint is located.
    member region_name : ::String, "regionName", required: true

    # **Required.**
    # The date and time when the destination endpoint was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the destination endpoint was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The entity that manages the lifecycle of the destination endpoint.
    member lifecycle_management : (AWS::MediaConnect::EndpointLifecycle | ::String), "lifecycleManagement", converter: AWS::MediaConnect::Converters::EndpointLifecycle, required: true

    # **Required.**
    # The status messages for the destination endpoint.
    member messages : ::Array(AWS::MediaConnect::DestinationEndpointMessage), "messages", required: true

    # **Required.**
    # The type of the destination endpoint. Valid values include the
    # following:
    #
    # - `STANDARD` – A destination endpoint that represents an external
    #   destination over a standard protocol, such as RTP, RIST, or SRT.
    # - `ROUTER_INPUT` – A destination endpoint that represents a router
    #   input.
    member destination_type : (AWS::MediaConnect::DestinationEndpointType | ::String), "destinationType", converter: AWS::MediaConnect::Converters::DestinationEndpointType, required: true

    # **Required.**
    # The configuration settings for the destination endpoint.
    member configuration : AWS::MediaConnect::DestinationEndpointConfiguration::Type, "configuration", converter: AWS::MediaConnect::DestinationEndpointConfiguration, required: true

    # **Required.**
    # Indicates whether this account owns the destination endpoint or
    # consumes it from another account through RAM.
    member resource_share_ownership : (AWS::MediaConnect::ResourceShareOwnership | ::String), "resourceShareOwnership", converter: AWS::MediaConnect::Converters::ResourceShareOwnership, required: true

    # **Required.**
    member resource_share_details : AWS::MediaConnect::ResourceShareDetails::Type, "resourceShareDetails", converter: AWS::MediaConnect::ResourceShareDetails, required: true

    # **Required.**
    # The registration state of the destination endpoint. Valid values
    # include the following:
    #
    # - `REGISTERED` – The destination endpoint is registered and ready to
    #   use.
    # - `REGISTERING` – MediaConnect is registering the destination
    #   endpoint.
    # - `DEREGISTERING` – MediaConnect is deregistering the destination
    #   endpoint.
    # - `REGISTRATION_FAILED` – MediaConnect couldn't register the
    #   destination endpoint.
    member registration_state : (AWS::MediaConnect::DestinationEndpointRegistrationState | ::String), "registrationState", converter: AWS::MediaConnect::Converters::DestinationEndpointRegistrationState, required: true

    # **Required.**
    # The connection state of the destination endpoint. Valid values include
    # the following:
    #
    # - `CONNECTED` – The destination endpoint is connected to a source
    #   endpoint.
    # - `DISCONNECTED` – The destination endpoint isn't connected to a
    #   source endpoint.
    # - `CONNECTING` – The destination endpoint is connecting to a source
    #   endpoint.
    # - `DISCONNECTING` – The destination endpoint is disconnecting from a
    #   source endpoint.
    member connection_state : (AWS::MediaConnect::DestinationEndpointConnectionState | ::String), "connectionState", converter: AWS::MediaConnect::Converters::DestinationEndpointConnectionState, required: true

    # **Required.**
    # The details of the resource that is associated with the destination
    # endpoint.
    member associated_resource_details : AWS::MediaConnect::DestinationEndpointAssociatedResourceDetails::Type, "associatedResourceDetails", converter: AWS::MediaConnect::DestinationEndpointAssociatedResourceDetails, required: true

    # **Required.**
    # The tags associated with the destination endpoint. Each tag is a
    # key-value pair.
    member tags : ::Hash(::String, ::String), "tags", required: true

    # The Availability Zone in which the destination endpoint is located.
    member availability_zone : ::String, "availabilityZone"

    # The ID of the Availability Zone in which the destination endpoint is
    # located.
    member availability_zone_id : ::String, "availabilityZoneId"

    # The connection details for the destination endpoint.
    member connection_details : AWS::MediaConnect::DestinationEndpointConnectionDetails::Type, "connectionDetails", converter: AWS::MediaConnect::DestinationEndpointConnectionDetails

    # The Amazon Resource Name (ARN) of the source endpoint that is
    # connected to the destination endpoint.
    member connected_source : ::String, "connectedSource"

    # The type of decryption used for the destination endpoint connection.
    member decryption_type : (AWS::MediaConnect::EndpointEncryptionType | ::String), "decryptionType", converter: AWS::MediaConnect::Converters::EndpointEncryptionType

    member decryption_configuration : AWS::MediaConnect::EndpointEncryptionConfiguration::Type, "decryptionConfiguration", converter: AWS::MediaConnect::EndpointEncryptionConfiguration

    define_shape_methods
  end

  # The details of the resource that is associated with a destination
  # endpoint. This is a union type, so exactly one of its members is set,
  # depending on the type of the destination endpoint.
  module DestinationEndpointAssociatedResourceDetails
    module Readers
      define_variant_readers(
        {as_standard, Variants::Standard, AWS::MediaConnect::StandardDestinationEndpointAssociatedResourceDetails},
        {as_router_input, Variants::RouterInput, AWS::MediaConnect::RouterInputDestinationEndpointAssociatedResourceDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The associated resource details for a standard destination endpoint.
      class Standard
        getter value : AWS::MediaConnect::StandardDestinationEndpointAssociatedResourceDetails

        def initialize(@value : AWS::MediaConnect::StandardDestinationEndpointAssociatedResourceDetails)
        end

        include Readers
        override_variant_reader(as_standard, AWS::MediaConnect::StandardDestinationEndpointAssociatedResourceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::StandardDestinationEndpointAssociatedResourceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The associated resource details for a destination endpoint that
      # represents a router input.
      class RouterInput
        getter value : AWS::MediaConnect::RouterInputDestinationEndpointAssociatedResourceDetails

        def initialize(@value : AWS::MediaConnect::RouterInputDestinationEndpointAssociatedResourceDetails)
        end

        include Readers
        override_variant_reader(as_router_input, AWS::MediaConnect::RouterInputDestinationEndpointAssociatedResourceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RouterInputDestinationEndpointAssociatedResourceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Standard | Variants::RouterInput | Unknown

    define_variant_factories(
      {standard, Standard, AWS::MediaConnect::StandardDestinationEndpointAssociatedResourceDetails},
      {router_input, RouterInput, AWS::MediaConnect::RouterInputDestinationEndpointAssociatedResourceDetails},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "standard"    then Variants::Standard.new(pull)
                 when "routerInput" then Variants::RouterInput.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DestinationEndpointAssociatedResourceDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DestinationEndpointAssociatedResourceDetails",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Standard    then "standard"
              in Variants::RouterInput then "routerInput"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::DestinationEndpointAssociatedResourceDetails::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::DestinationEndpointAssociatedResourceDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::DestinationEndpointAssociatedResourceDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::DestinationEndpointAssociatedResourceDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::DestinationEndpointAssociatedResourceDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # The configuration settings for a destination endpoint. This is a union
  # type, so exactly one of its members is set, depending on the type of the
  # destination endpoint.
  module DestinationEndpointConfiguration
    module Readers
      define_variant_readers(
        {as_standard, Variants::Standard, AWS::MediaConnect::StandardDestinationEndpointConfiguration},
        {as_router_input, Variants::RouterInput, AWS::MediaConnect::RouterInputDestinationEndpointConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration settings for a standard destination endpoint, which
      # represents an external destination.
      class Standard
        getter value : AWS::MediaConnect::StandardDestinationEndpointConfiguration

        def initialize(@value : AWS::MediaConnect::StandardDestinationEndpointConfiguration)
        end

        include Readers
        override_variant_reader(as_standard, AWS::MediaConnect::StandardDestinationEndpointConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::StandardDestinationEndpointConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration settings for a destination endpoint that represents
      # a router input.
      class RouterInput
        getter value : AWS::MediaConnect::RouterInputDestinationEndpointConfiguration

        def initialize(@value : AWS::MediaConnect::RouterInputDestinationEndpointConfiguration)
        end

        include Readers
        override_variant_reader(as_router_input, AWS::MediaConnect::RouterInputDestinationEndpointConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RouterInputDestinationEndpointConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Standard | Variants::RouterInput | Unknown

    define_variant_factories(
      {standard, Standard, AWS::MediaConnect::StandardDestinationEndpointConfiguration},
      {router_input, RouterInput, AWS::MediaConnect::RouterInputDestinationEndpointConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "standard"    then Variants::Standard.new(pull)
                 when "routerInput" then Variants::RouterInput.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DestinationEndpointConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DestinationEndpointConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Standard    then "standard"
              in Variants::RouterInput then "routerInput"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::DestinationEndpointConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::DestinationEndpointConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::DestinationEndpointConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::DestinationEndpointConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::DestinationEndpointConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The connection details for a destination endpoint. After the destination
  # endpoint connects to a source endpoint, MediaConnect populates these
  # details to describe the connected source. This is a union type, so exactly
  # one of its members is set, depending on the destination endpoint type.
  module DestinationEndpointConnectionDetails
    module Readers
      define_variant_readers(
        {as_standard, Variants::Standard, AWS::MediaConnect::StandardDestinationEndpointConnectionDetails},
        {as_router_input, Variants::RouterInput, AWS::MediaConnect::RouterInputDestinationEndpointConnectionDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The connection details for a standard destination endpoint.
      class Standard
        getter value : AWS::MediaConnect::StandardDestinationEndpointConnectionDetails

        def initialize(@value : AWS::MediaConnect::StandardDestinationEndpointConnectionDetails)
        end

        include Readers
        override_variant_reader(as_standard, AWS::MediaConnect::StandardDestinationEndpointConnectionDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::StandardDestinationEndpointConnectionDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The connection details for a destination endpoint that represents a
      # router input.
      class RouterInput
        getter value : AWS::MediaConnect::RouterInputDestinationEndpointConnectionDetails

        def initialize(@value : AWS::MediaConnect::RouterInputDestinationEndpointConnectionDetails)
        end

        include Readers
        override_variant_reader(as_router_input, AWS::MediaConnect::RouterInputDestinationEndpointConnectionDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RouterInputDestinationEndpointConnectionDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Standard | Variants::RouterInput | Unknown

    define_variant_factories(
      {standard, Standard, AWS::MediaConnect::StandardDestinationEndpointConnectionDetails},
      {router_input, RouterInput, AWS::MediaConnect::RouterInputDestinationEndpointConnectionDetails},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "standard"    then Variants::Standard.new(pull)
                 when "routerInput" then Variants::RouterInput.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DestinationEndpointConnectionDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DestinationEndpointConnectionDetails",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Standard    then "standard"
              in Variants::RouterInput then "routerInput"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::DestinationEndpointConnectionDetails::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::DestinationEndpointConnectionDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::DestinationEndpointConnectionDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::DestinationEndpointConnectionDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::DestinationEndpointConnectionDetails.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::DestinationEndpointConnectionState, DestinationEndpointConnectionState,
    {Connected, "CONNECTED", ""},
    {Disconnected, "DISCONNECTED", ""},
    {Connecting, "CONNECTING", ""},
    {Disconnecting, "DISCONNECTING", ""},
  )

  # A filter to apply when listing destination endpoints. This is a union
  # type, so exactly one of its members is set.
  module DestinationEndpointFilter
    module Readers
      define_variant_readers(
        {as_region_names, Variants::RegionNames, ::Array(::String)},
        {as_destination_types, Variants::DestinationTypes, ::Array((AWS::MediaConnect::DestinationEndpointType | ::String))},
        {as_name_contains, Variants::NameContains, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filters the results to destination endpoints in the specified Amazon
      # Web Services Regions.
      class RegionNames
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_region_names, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filters the results to destination endpoints of the specified types.
      class DestinationTypes
        getter value : ::Array((AWS::MediaConnect::DestinationEndpointType | ::String))

        def initialize(@value : ::Array((AWS::MediaConnect::DestinationEndpointType | ::String)))
        end

        include Readers
        override_variant_reader(as_destination_types, ::Array((AWS::MediaConnect::DestinationEndpointType | ::String)))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of (AWS::MediaConnect::DestinationEndpointType | ::String)
          pull.read_array { arr << AWS::MediaConnect::Converters::DestinationEndpointType.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          ::JSON::ArrayConverter(AWS::MediaConnect::Converters::DestinationEndpointType).to_json(value, json)
        end
      end

      # Filters the results to destination endpoints whose names contain the
      # specified strings.
      class NameContains
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_name_contains, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RegionNames | Variants::DestinationTypes | Variants::NameContains | Unknown

    define_variant_factories(
      {region_names, RegionNames, ::Array(::String)},
      {destination_types, DestinationTypes, ::Array((AWS::MediaConnect::DestinationEndpointType | ::String))},
      {name_contains, NameContains, ::Array(::String)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "regionNames"      then Variants::RegionNames.new(pull)
                 when "destinationTypes" then Variants::DestinationTypes.new(pull)
                 when "nameContains"     then Variants::NameContains.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DestinationEndpointFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DestinationEndpointFilter",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::RegionNames      then "regionNames"
              in Variants::DestinationTypes then "destinationTypes"
              in Variants::NameContains     then "nameContains"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::DestinationEndpointFilter::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::DestinationEndpointFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::DestinationEndpointFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::DestinationEndpointFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::DestinationEndpointFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # A status message for a destination endpoint.
  class DestinationEndpointMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message code.
    member code : ::String, "code", required: true

    # **Required.**
    # The message text.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::DestinationEndpointNetworkingType, DestinationEndpointNetworkingType,
    {Public, "PUBLIC", ""},
    {Vpc, "VPC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::DestinationEndpointProtocol, DestinationEndpointProtocol,
    {Rtp, "RTP", ""},
    {Rist, "RIST", ""},
    {SrtCaller, "SRT_CALLER", ""},
    {SrtListener, "SRT_LISTENER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::DestinationEndpointRegistrationState, DestinationEndpointRegistrationState,
    {Registered, "REGISTERED", ""},
    {Registering, "REGISTERING", ""},
    {Deregistering, "DEREGISTERING", ""},
    {RegistrationFailed, "REGISTRATION_FAILED", ""},
  )

  # Configuration settings for a router input that is represented by a
  # destination endpoint.
  class DestinationEndpointRouterInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The entity that manages the lifecycle of the associated destination
    # endpoint. Valid values include the following:
    #
    # - `MANAGED` – MediaConnect manages the lifecycle of the associated
    #   destination endpoint.
    # - `UNMANAGED` – You manage the lifecycle of the associated
    #   destination endpoint.
    member endpoint_lifecycle_management : (AWS::MediaConnect::EndpointLifecycle | ::String), "endpointLifecycleManagement", converter: AWS::MediaConnect::Converters::EndpointLifecycle, required: true

    # **Required.**
    member source_transit_decryption : AWS::MediaConnect::EndpointEncryptionConfiguration::Type, "sourceTransitDecryption", converter: AWS::MediaConnect::EndpointEncryptionConfiguration, required: true

    # The type of transit decryption applied to the source content that this
    # router input receives. Valid values include the following:
    #
    # - `SECRETS_MANAGER` – The decryption key or passphrase is stored in
    #   Secrets Manager.
    # - `AUTOMATIC` – MediaConnect determines the decryption key when the
    #   endpoint connects.
    member source_transit_decryption_type : (AWS::MediaConnect::EndpointEncryptionType | ::String), "sourceTransitDecryptionType", converter: AWS::MediaConnect::Converters::EndpointEncryptionType

    define_shape_methods
  end

  # Configuration details for a router input stream that is represented by a
  # destination endpoint.
  class DestinationEndpointRouterInputStreamDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DestinationEndpointServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request would cause you to exceed a service quota for destination
  # endpoints. Delete unused destination endpoints or request a quota
  # increase, then try your request again.
  class DestinationEndpointServiceQuotaExceededException < ServiceError
    json_error DestinationEndpointServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::DestinationEndpointType, DestinationEndpointType,
    {Standard, "STANDARD", ""},
    {RouterInput, "ROUTER_INPUT", ""},
  )

  class DisconnectEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination endpoint to
    # disconnect.
    member destination_endpoint_arn : ::String, "DestinationEndpointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DestinationEndpointArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the source endpoint to disconnect.
    member source_endpoint_arn : ::String, "sourceEndpointArn", required: true

    define_shape_methods
  end

  class DisconnectEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the disconnected destination
    # endpoint.
    member destination_endpoint_arn : ::String, "destinationEndpointArn", required: true

    # **Required.**
    # The name of the disconnected destination endpoint.
    member destination_endpoint_name : ::String, "destinationEndpointName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the disconnected source endpoint.
    member source_endpoint_arn : ::String, "sourceEndpointArn", required: true

    # **Required.**
    # The name of the disconnected source endpoint.
    member source_endpoint_name : ::String, "sourceEndpointName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::DurationUnits, DurationUnits,
    {Months, "MONTHS", ""},
  )

  # Create a bridge with the egress bridge type. An egress bridge is a
  # cloud-to-ground bridge. The content comes from an existing MediaConnect
  # flow and is delivered to your premises.
  class EgressGatewayBridge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the instance running this bridge.
    member instance_id : ::String, "instanceId"

    # **Required.**
    # The maximum expected bitrate (in bps) of the egress bridge.
    member max_bitrate : ::Int32, "maxBitrate", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::EncoderProfile, EncoderProfile,
    {Main, "main", ""},
    {High, "high", ""},
  )

  # The encoding configuration to apply to the NDI® source when transcoding
  # it to a transport stream for downstream distribution. You can choose
  # between several predefined encoding profiles based on common use cases.
  class EncodingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The encoding profile to use when transcoding the NDI source content to
    # a transport stream. You can change this value while the flow is
    # running.
    member encoding_profile : (AWS::MediaConnect::EncodingProfile | ::String), "encodingProfile", converter: AWS::MediaConnect::Converters::EncodingProfile

    # The maximum video bitrate to use when transcoding the NDI source to a
    # transport stream. This parameter enables you to override the default
    # video bitrate within the encoding profile's supported range.
    #
    # The supported range is 10,000,000 - 50,000,000 bits per second (bps).
    # If you don't specify a value, MediaConnect uses the default value of
    # 20,000,000 bps.
    member video_max_bitrate : ::Int32, "videoMaxBitrate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::EncodingName, EncodingName,
    {Jxsv, "jxsv", ""},
    {Raw, "raw", ""},
    {Smpte291, "smpte291", ""},
    {Pcm, "pcm", ""},
  )

  # A collection of parameters that determine how MediaConnect will convert
  # the content. These fields only apply to outputs on flows that have a CDI
  # source.
  class EncodingParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A value that is used to calculate compression for an output. The
    # bitrate of the output is calculated as follows: Output bitrate = (1 /
    # compressionFactor) * (source bitrate) This property only applies to
    # outputs that use the ST 2110 JPEG XS protocol, with a flow source that
    # uses the CDI protocol. Valid values are floating point numbers in the
    # range of 3.0 to 10.0, inclusive.
    member compression_factor : ::Float64, "compressionFactor", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # A setting on the encoder that drives compression settings. This
    # property only applies to video media streams associated with outputs
    # that use the ST 2110 JPEG XS protocol, with a flow source that uses
    # the CDI protocol.
    member encoder_profile : (AWS::MediaConnect::EncoderProfile | ::String), "encoderProfile", converter: AWS::MediaConnect::Converters::EncoderProfile, required: true

    define_shape_methods
  end

  # A collection of parameters that determine how MediaConnect will convert
  # the content. These fields only apply to outputs on flows that have a CDI
  # source.
  class EncodingParametersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A value that is used to calculate compression for an output. The
    # bitrate of the output is calculated as follows: Output bitrate = (1 /
    # compressionFactor) * (source bitrate) This property only applies to
    # outputs that use the ST 2110 JPEG XS protocol, with a flow source that
    # uses the CDI protocol. Valid values are floating point numbers in the
    # range of 3.0 to 10.0, inclusive.
    member compression_factor : ::Float64, "compressionFactor", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # A setting on the encoder that drives compression settings. This
    # property only applies to video media streams associated with outputs
    # that use the ST 2110 JPEG XS protocol, if at least one source on the
    # flow uses the CDI protocol.
    member encoder_profile : (AWS::MediaConnect::EncoderProfile | ::String), "encoderProfile", converter: AWS::MediaConnect::Converters::EncoderProfile, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::EncodingProfile, EncodingProfile,
    {DistributionH264Default, "DISTRIBUTION_H264_DEFAULT", ""},
    {ContributionH264Default, "CONTRIBUTION_H264_DEFAULT", ""},
  )

  # Encryption information.
  class Encryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of algorithm that is used for the encryption (such as aes128,
    # aes192, or aes256).
    member algorithm : (AWS::MediaConnect::Algorithm | ::String), "algorithm", converter: AWS::MediaConnect::Converters::Algorithm

    # A 128-bit, 16-byte hex value represented by a 32-character string, to
    # be used with the key for encrypting content. This parameter is not
    # valid for static key encryption.
    member constant_initialization_vector : ::String, "constantInitializationVector"

    # The value of one of the devices that you configured with your digital
    # rights management (DRM) platform key provider. This parameter is
    # required for SPEKE encryption and is not valid for static key
    # encryption.
    member device_id : ::String, "deviceId"

    # The type of key that is used for the encryption. If no keyType is
    # provided, the service will use the default setting (static-key).
    member key_type : (AWS::MediaConnect::KeyType | ::String), "keyType", converter: AWS::MediaConnect::Converters::KeyType

    # The Amazon Web Services Region that the API Gateway proxy endpoint was
    # created in. This parameter is required for SPEKE encryption and is not
    # valid for static key encryption.
    member region : ::String, "region"

    # An identifier for the content. The service sends this value to the key
    # server to identify the current endpoint. The resource ID is also known
    # as the content ID. This parameter is required for SPEKE encryption and
    # is not valid for static key encryption.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The ARN of the role that you created during setup (when you set up
    # MediaConnect as a trusted entity).
    member role_arn : ::String, "roleArn", required: true

    # The ARN of the secret that you created in Secrets Manager to store the
    # encryption key. This parameter is required for static key encryption
    # and is not valid for SPEKE encryption.
    member secret_arn : ::String, "secretArn"

    # The URL from the API Gateway proxy that you set up to talk to your key
    # server. This parameter is required for SPEKE encryption and is not
    # valid for static key encryption.
    member url : ::String, "url"

    define_shape_methods
  end

  # The encryption settings for an endpoint connection. This is a union type,
  # so exactly one of its members is set: `secretsManager` when you store the
  # encryption key or passphrase in Secrets Manager, or `automatic` when you
  # let MediaConnect determine the encryption key when the endpoint connects.
  module EndpointEncryptionConfiguration
    module Readers
      define_variant_readers(
        {as_secrets_manager, Variants::SecretsManager, AWS::MediaConnect::SecretsManagerEndpointEncryptionConfiguration},
        {as_automatic, Variants::Automatic, AWS::MediaConnect::AutomaticEndpointEncryptionConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The encryption configuration for a connection that uses a key or
      # passphrase that you store in Secrets Manager.
      class SecretsManager
        getter value : AWS::MediaConnect::SecretsManagerEndpointEncryptionConfiguration

        def initialize(@value : AWS::MediaConnect::SecretsManagerEndpointEncryptionConfiguration)
        end

        include Readers
        override_variant_reader(as_secrets_manager, AWS::MediaConnect::SecretsManagerEndpointEncryptionConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SecretsManagerEndpointEncryptionConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for automatic encryption, where MediaConnect
      # determines the encryption key when the endpoint connects.
      class Automatic
        getter value : AWS::MediaConnect::AutomaticEndpointEncryptionConfiguration

        def initialize(@value : AWS::MediaConnect::AutomaticEndpointEncryptionConfiguration)
        end

        include Readers
        override_variant_reader(as_automatic, AWS::MediaConnect::AutomaticEndpointEncryptionConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::AutomaticEndpointEncryptionConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SecretsManager | Variants::Automatic | Unknown

    define_variant_factories(
      {secrets_manager, SecretsManager, AWS::MediaConnect::SecretsManagerEndpointEncryptionConfiguration},
      {automatic, Automatic, AWS::MediaConnect::AutomaticEndpointEncryptionConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "secretsManager" then Variants::SecretsManager.new(pull)
                 when "automatic"      then Variants::Automatic.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EndpointEncryptionConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EndpointEncryptionConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::SecretsManager then "secretsManager"
              in Variants::Automatic      then "automatic"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::EndpointEncryptionConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::EndpointEncryptionConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::EndpointEncryptionConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::EndpointEncryptionConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::EndpointEncryptionConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The configuration for the Secrets Manager secret that holds the key or
  # passphrase used to encrypt an endpoint connection.
  class EndpointEncryptionSecretConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Secrets Manager secret that holds the key or
    # passphrase. The secret must be encrypted with a customer managed
    # Amazon Web Services KMS key that is enabled and symmetric; it cannot
    # use the Amazon Web Services managed key `aws/secretsmanager`. The
    # secret must be in the same Amazon Web Services account and Region as
    # the endpoint.
    member secret_arn : ::String, "secretArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::EndpointEncryptionSecretType, EndpointEncryptionSecretType,
    {Aes128Key, "AES_128_KEY", ""},
    {Aes192Key, "AES_192_KEY", ""},
    {Aes256Key, "AES_256_KEY", ""},
    {SrtPassphrase, "SRT_PASSPHRASE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::EndpointEncryptionType, EndpointEncryptionType,
    {SecretsManager, "SECRETS_MANAGER", ""},
    {Automatic, "AUTOMATIC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::EndpointLifecycle, EndpointLifecycle,
    {Managed, "MANAGED", ""},
    {Unmanaged, "UNMANAGED", ""},
  )

  # The settings for a flow entitlement.
  class Entitlement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Percentage from 0-100 of the data transfer cost to be billed to the
    # subscriber.
    member data_transfer_subscriber_fee_percent : ::Int32, "dataTransferSubscriberFeePercent"

    # A description of the entitlement.
    member description : ::String, "description"

    # The type of encryption that will be used on the output that is
    # associated with this entitlement.
    member encryption : AWS::MediaConnect::Encryption, "encryption"

    # **Required.**
    # The ARN of the entitlement.
    member entitlement_arn : ::String, "entitlementArn", required: true

    # An indication of whether the entitlement is enabled.
    member entitlement_status : (AWS::MediaConnect::EntitlementStatus | ::String), "entitlementStatus", converter: AWS::MediaConnect::Converters::EntitlementStatus

    # **Required.**
    # The name of the entitlement.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services account IDs that you want to share your
    # content with. The receiving accounts (subscribers) will be allowed to
    # create their own flow using your content as the source.
    member subscribers : ::Array(::String), "subscribers", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::EntitlementStatus, EntitlementStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The fabric configuration settings for the router output.
  class FabricConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The recovery latency mode for the router fabric connection. Valid
    # values include the following:
    #
    # - `BALANCED` (default) – Optimizes for stream quality.
    # - `LOW_LATENCY` – Reduces latency at the potential cost of stream
    #   quality under adverse network conditions.
    member recovery_latency_mode : (AWS::MediaConnect::FabricLatencyMode | ::String), "recoveryLatencyMode", converter: AWS::MediaConnect::Converters::FabricLatencyMode, required: true

    # The switching mode that the router output uses when it switches to a
    # new router input. Valid values include the following:
    #
    # - `IMMEDIATE` (default) – Switches to the new router input
    #   immediately.
    # - `KEY_FRAME` – Waits for a key frame on the new router input before
    #   it switches.
    #
    # If you specify it, it must match the switching configuration.
    member switching_mode : (AWS::MediaConnect::FabricSwitchingMode | ::String), "switchingMode", converter: AWS::MediaConnect::Converters::FabricSwitchingMode

    # The configuration settings for the switching mode.
    member switching_configuration : AWS::MediaConnect::FabricSwitchingConfiguration::Type, "switchingConfiguration", converter: AWS::MediaConnect::FabricSwitchingConfiguration

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::FabricLatencyMode, FabricLatencyMode,
    {Balanced, "BALANCED", ""},
    {LowLatency, "LOW_LATENCY", ""},
  )

  # The configuration settings for switching between router inputs.
  module FabricSwitchingConfiguration
    module Readers
      define_variant_readers(
        {as_immediate, Variants::Immediate, AWS::MediaConnect::ImmediateFabricSwitchingConfiguration},
        {as_key_frame, Variants::KeyFrame, AWS::MediaConnect::KeyFrameFabricSwitchingConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The switching configuration where the router output switches to the
      # new router input immediately.
      class Immediate
        getter value : AWS::MediaConnect::ImmediateFabricSwitchingConfiguration

        def initialize(@value : AWS::MediaConnect::ImmediateFabricSwitchingConfiguration)
        end

        include Readers
        override_variant_reader(as_immediate, AWS::MediaConnect::ImmediateFabricSwitchingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::ImmediateFabricSwitchingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The switching configuration where the router output waits for a key
      # frame on the new router input before it switches.
      class KeyFrame
        getter value : AWS::MediaConnect::KeyFrameFabricSwitchingConfiguration

        def initialize(@value : AWS::MediaConnect::KeyFrameFabricSwitchingConfiguration)
        end

        include Readers
        override_variant_reader(as_key_frame, AWS::MediaConnect::KeyFrameFabricSwitchingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::KeyFrameFabricSwitchingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Immediate | Variants::KeyFrame | Unknown

    define_variant_factories(
      {immediate, Immediate, AWS::MediaConnect::ImmediateFabricSwitchingConfiguration},
      {key_frame, KeyFrame, AWS::MediaConnect::KeyFrameFabricSwitchingConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "immediate" then Variants::Immediate.new(pull)
                 when "keyFrame"  then Variants::KeyFrame.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FabricSwitchingConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FabricSwitchingConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Immediate then "immediate"
              in Variants::KeyFrame  then "keyFrame"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::FabricSwitchingConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::FabricSwitchingConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::FabricSwitchingConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::FabricSwitchingConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::FabricSwitchingConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::FabricSwitchingMode, FabricSwitchingMode,
    {Immediate, "IMMEDIATE", ""},
    {KeyFrame, "KEY_FRAME", ""},
  )

  # The settings for source failover.
  class FailoverConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of failover you choose for this flow. MERGE combines the
    # source streams into a single stream, allowing graceful recovery from
    # any single-source loss. FAILOVER allows switching between different
    # streams.
    member failover_mode : (AWS::MediaConnect::FailoverMode | ::String), "failoverMode", converter: AWS::MediaConnect::Converters::FailoverMode

    # Search window time to look for dash-7 packets.
    member recovery_window : ::Int32, "recoveryWindow"

    # The priority you want to assign to a source. You can have a primary
    # stream and a backup stream or two equally prioritized streams.
    member source_priority : AWS::MediaConnect::SourcePriority, "sourcePriority"

    # The state of source failover on the flow. If the state is inactive,
    # the flow can have only one source. If the state is active, the flow
    # can have one or two sources.
    member state : (AWS::MediaConnect::State | ::String), "state", converter: AWS::MediaConnect::Converters::State

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::FailoverInputSourcePriorityMode, FailoverInputSourcePriorityMode,
    {NoPriority, "NO_PRIORITY", ""},
    {PrimarySecondary, "PRIMARY_SECONDARY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::FailoverMode, FailoverMode,
    {Merge, "MERGE", ""},
    {Failover, "FAILOVER", ""},
  )

  # Configuration settings for a failover router input that allows switching
  # between two input sources.
  class FailoverRouterInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the network interface to use for this failover router
    # input.
    member network_interface_arn : ::String, "networkInterfaceArn", required: true

    # **Required.**
    # A list of exactly two protocol configurations for the failover input
    # sources. Both must use the same protocol type.
    member protocol_configurations : ::Array(AWS::MediaConnect::FailoverRouterInputProtocolConfiguration::Type), "protocolConfigurations", converter: AWS::MediaConnect::FailoverRouterInputProtocolConfiguration::JSONArrayConverter, required: true

    # **Required.**
    # The mode for determining source priority in failover configurations.
    member source_priority_mode : (AWS::MediaConnect::FailoverInputSourcePriorityMode | ::String), "sourcePriorityMode", converter: AWS::MediaConnect::Converters::FailoverInputSourcePriorityMode, required: true

    # The index (0 or 1) that specifies which source in the protocol
    # configurations list is currently active. Used to control which of the
    # two failover sources is currently selected. This field is ignored when
    # sourcePriorityMode is set to NO_PRIORITY
    member primary_source_index : ::Int32, "primarySourceIndex"

    define_shape_methods
  end

  # Configuration details for an indexed stream in a failover router input
  # setup.
  class FailoverRouterInputIndexedStreamDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The index number (0 or 1) assigned to this source in the failover
    # configuration.
    member source_index : ::Int32, "sourceIndex", required: true

    # The IP address of the source for this indexed stream.
    member source_ip_address : ::String, "sourceIpAddress"

    # The RTMP stream details for this indexed stream, including the
    # application and stream names.
    member rtmp_push : AWS::MediaConnect::RtmpPushStreamDetails, "rtmpPush"

    define_shape_methods
  end

  # Protocol configuration settings for failover router inputs.
  module FailoverRouterInputProtocolConfiguration
    module Readers
      define_variant_readers(
        {as_rist, Variants::Rist, AWS::MediaConnect::RistRouterInputConfiguration},
        {as_srt_listener, Variants::SrtListener, AWS::MediaConnect::SrtListenerRouterInputConfiguration},
        {as_rtmp_push, Variants::RtmpPush, AWS::MediaConnect::RtmpPushRouterInputConfiguration},
        {as_srt_caller, Variants::SrtCaller, AWS::MediaConnect::SrtCallerRouterInputConfiguration},
        {as_rtp, Variants::Rtp, AWS::MediaConnect::RtpRouterInputConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Rist
        getter value : AWS::MediaConnect::RistRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::RistRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_rist, AWS::MediaConnect::RistRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RistRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class SrtListener
        getter value : AWS::MediaConnect::SrtListenerRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::SrtListenerRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_srt_listener, AWS::MediaConnect::SrtListenerRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SrtListenerRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration settings for a failover router input that uses the
      # RTMP protocol.
      class RtmpPush
        getter value : AWS::MediaConnect::RtmpPushRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::RtmpPushRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_rtmp_push, AWS::MediaConnect::RtmpPushRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RtmpPushRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class SrtCaller
        getter value : AWS::MediaConnect::SrtCallerRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::SrtCallerRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_srt_caller, AWS::MediaConnect::SrtCallerRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SrtCallerRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Rtp
        getter value : AWS::MediaConnect::RtpRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::RtpRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_rtp, AWS::MediaConnect::RtpRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RtpRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Rist | Variants::SrtListener | Variants::RtmpPush | Variants::SrtCaller | Variants::Rtp | Unknown

    define_variant_factories(
      {rist, Rist, AWS::MediaConnect::RistRouterInputConfiguration},
      {srt_listener, SrtListener, AWS::MediaConnect::SrtListenerRouterInputConfiguration},
      {rtmp_push, RtmpPush, AWS::MediaConnect::RtmpPushRouterInputConfiguration},
      {srt_caller, SrtCaller, AWS::MediaConnect::SrtCallerRouterInputConfiguration},
      {rtp, Rtp, AWS::MediaConnect::RtpRouterInputConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "rist"        then Variants::Rist.new(pull)
                 when "srtListener" then Variants::SrtListener.new(pull)
                 when "rtmpPush"    then Variants::RtmpPush.new(pull)
                 when "srtCaller"   then Variants::SrtCaller.new(pull)
                 when "rtp"         then Variants::Rtp.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FailoverRouterInputProtocolConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FailoverRouterInputProtocolConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Rist        then "rist"
              in Variants::SrtListener then "srtListener"
              in Variants::RtmpPush    then "rtmpPush"
              in Variants::SrtCaller   then "srtCaller"
              in Variants::Rtp         then "rtp"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::FailoverRouterInputProtocolConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::FailoverRouterInputProtocolConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::FailoverRouterInputProtocolConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::FailoverRouterInputProtocolConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::FailoverRouterInputProtocolConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration details for a failover router input that can automatically
  # switch between two sources.
  class FailoverRouterInputStreamDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configuration details for the primary source (index 0) in the failover
    # setup.
    member source_index_zero_stream_details : AWS::MediaConnect::FailoverRouterInputIndexedStreamDetails, "sourceIndexZeroStreamDetails", required: true

    # **Required.**
    # Configuration details for the secondary source (index 1) in the
    # failover setup.
    member source_index_one_stream_details : AWS::MediaConnect::FailoverRouterInputIndexedStreamDetails, "sourceIndexOneStreamDetails", required: true

    define_shape_methods
  end

  # The settings for a flow, including its source, outputs, and
  # entitlements.
  class Flow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Availability Zone that you want to create the flow in. These
    # options are limited to the Availability Zones within the current
    # Amazon Web Services Region.
    member availability_zone : ::String, "availabilityZone", required: true

    # A description of the flow. This value is not used or seen outside of
    # the current MediaConnect account.
    member description : ::String, "description"

    # The IP address from which video will be sent to output destinations.
    member egress_ip : ::String, "egressIp"

    # **Required.**
    # The entitlements in this flow.
    member entitlements : ::Array(AWS::MediaConnect::Entitlement), "entitlements", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow.
    member flow_arn : ::String, "flowArn", required: true

    # The media streams that are associated with the flow. After you
    # associate a media stream with a source, you can also associate it with
    # outputs on the flow.
    member media_streams : ::Array(AWS::MediaConnect::MediaStream), "mediaStreams"

    # **Required.**
    # The name of the flow.
    member name : ::String, "name", required: true

    # **Required.**
    # The outputs in this flow.
    member outputs : ::Array(AWS::MediaConnect::Output), "outputs", required: true

    # **Required.**
    # The source for the flow.
    member source : AWS::MediaConnect::Source, "source", required: true

    # The settings for the source failover.
    member source_failover_config : AWS::MediaConnect::FailoverConfig, "sourceFailoverConfig"

    # The settings for the sources that are assigned to the flow.
    member sources : ::Array(AWS::MediaConnect::Source), "sources"

    # **Required.**
    # The current status of the flow.
    member status : (AWS::MediaConnect::Status | ::String), "status", converter: AWS::MediaConnect::Converters::Status, required: true

    # The VPC Interfaces for this flow.
    member vpc_interfaces : ::Array(AWS::MediaConnect::VpcInterface), "vpcInterfaces"

    # The maintenance settings for the flow.
    member maintenance : AWS::MediaConnect::Maintenance, "maintenance"

    # The settings for source monitoring.
    member source_monitoring_config : AWS::MediaConnect::MonitoringConfig, "sourceMonitoringConfig"

    # Determines the processing capacity and feature set of the flow.
    member flow_size : (AWS::MediaConnect::FlowSize | ::String), "flowSize", converter: AWS::MediaConnect::Converters::FlowSize

    # Specifies the configuration settings for a flow's NDI source or
    # output. Required when the flow includes an NDI source or output.
    member ndi_config : AWS::MediaConnect::NdiConfig, "ndiConfig"

    # The encoding configuration to apply to the NDI® source when
    # transcoding it to a transport stream for downstream distribution.
    member encoding_config : AWS::MediaConnect::EncodingConfig, "encodingConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::FlowSize, FlowSize,
    {Medium, "MEDIUM", ""},
    {Large, "LARGE", ""},
    {Large4X, "LARGE_4X", ""},
  )

  # The configuration that defines how content is encrypted during transit
  # between the MediaConnect router and a MediaConnect flow.
  class FlowTransitEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration details for the encryption key.
    member encryption_key_configuration : AWS::MediaConnect::FlowTransitEncryptionKeyConfiguration::Type, "encryptionKeyConfiguration", converter: AWS::MediaConnect::FlowTransitEncryptionKeyConfiguration, required: true

    # The type of encryption key to use for flow transit encryption.
    member encryption_key_type : (AWS::MediaConnect::FlowTransitEncryptionKeyType | ::String), "encryptionKeyType", converter: AWS::MediaConnect::Converters::FlowTransitEncryptionKeyType

    define_shape_methods
  end

  # Configuration settings for flow transit encryption keys.
  module FlowTransitEncryptionKeyConfiguration
    module Readers
      define_variant_readers(
        {as_secrets_manager, Variants::SecretsManager, AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration},
        {as_automatic, Variants::Automatic, AWS::MediaConnect::AutomaticEncryptionKeyConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class SecretsManager
        getter value : AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration

        def initialize(@value : AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration)
        end

        include Readers
        override_variant_reader(as_secrets_manager, AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Automatic
        getter value : AWS::MediaConnect::AutomaticEncryptionKeyConfiguration

        def initialize(@value : AWS::MediaConnect::AutomaticEncryptionKeyConfiguration)
        end

        include Readers
        override_variant_reader(as_automatic, AWS::MediaConnect::AutomaticEncryptionKeyConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::AutomaticEncryptionKeyConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SecretsManager | Variants::Automatic | Unknown

    define_variant_factories(
      {secrets_manager, SecretsManager, AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration},
      {automatic, Automatic, AWS::MediaConnect::AutomaticEncryptionKeyConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "secretsManager" then Variants::SecretsManager.new(pull)
                 when "automatic"      then Variants::Automatic.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlowTransitEncryptionKeyConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlowTransitEncryptionKeyConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::SecretsManager then "secretsManager"
              in Variants::Automatic      then "automatic"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::FlowTransitEncryptionKeyConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::FlowTransitEncryptionKeyConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::FlowTransitEncryptionKeyConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::FlowTransitEncryptionKeyConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::FlowTransitEncryptionKeyConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::FlowTransitEncryptionKeyType, FlowTransitEncryptionKeyType,
    {SecretsManager, "SECRETS_MANAGER", ""},
    {Automatic, "AUTOMATIC", ""},
  )

  # A set of parameters that define the media stream.
  class Fmtp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The format of the audio channel.
    member channel_order : ::String, "channelOrder"

    # The format used for the representation of color.
    member colorimetry : (AWS::MediaConnect::Colorimetry | ::String), "colorimetry", converter: AWS::MediaConnect::Converters::Colorimetry

    # The frame rate for the video stream, in frames/second. For example:
    # 60000/1001.
    member exact_framerate : ::String, "exactFramerate"

    # The pixel aspect ratio (PAR) of the video.
    member par : ::String, "par"

    # The encoding range of the video.
    member range : (AWS::MediaConnect::Range | ::String), "range", converter: AWS::MediaConnect::Converters::Range

    # The type of compression that was used to smooth the video’s
    # appearance.
    member scan_mode : (AWS::MediaConnect::ScanMode | ::String), "scanMode", converter: AWS::MediaConnect::Converters::ScanMode

    # The transfer characteristic system (TCS) that is used in the video.
    member tcs : (AWS::MediaConnect::Tcs | ::String), "tcs", converter: AWS::MediaConnect::Converters::Tcs

    define_shape_methods
  end

  # The settings that you want to use to define the media stream.
  class FmtpRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The format of the audio channel.
    member channel_order : ::String, "channelOrder"

    # The format that is used for the representation of color.
    member colorimetry : (AWS::MediaConnect::Colorimetry | ::String), "colorimetry", converter: AWS::MediaConnect::Converters::Colorimetry

    # The frame rate for the video stream, in frames/second. For example:
    # 60000/1001. If you specify a whole number, MediaConnect uses a ratio
    # of N/1. For example, if you specify 60, MediaConnect uses 60/1 as the
    # `exactFramerate`.
    member exact_framerate : ::String, "exactFramerate"

    # The pixel aspect ratio (PAR) of the video.
    member par : ::String, "par"

    # The encoding range of the video.
    member range : (AWS::MediaConnect::Range | ::String), "range", converter: AWS::MediaConnect::Converters::Range

    # The type of compression that was used to smooth the video’s
    # appearance.
    member scan_mode : (AWS::MediaConnect::ScanMode | ::String), "scanMode", converter: AWS::MediaConnect::Converters::ScanMode

    # The transfer characteristic system (TCS) that is used in the video.
    member tcs : (AWS::MediaConnect::Tcs | ::String), "tcs", converter: AWS::MediaConnect::Converters::Tcs

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::ForwardErrorCorrectionState, ForwardErrorCorrectionState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The frame resolution used by the video stream.
  class FrameResolution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of pixels in the height of the video frame.
    member frame_height : ::Int32, "frameHeight", required: true

    # **Required.**
    # The number of pixels in the width of the video frame.
    member frame_width : ::Int32, "frameWidth", required: true

    define_shape_methods
  end

  # Configures settings for the `FrozenFrames` metric.
  class FrozenFrames
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether the `FrozenFrames` metric is enabled or disabled.
    member state : (AWS::MediaConnect::State | ::String), "state", converter: AWS::MediaConnect::Converters::State

    # Specifies the number of consecutive seconds of a static image that
    # triggers an event or alert.
    member threshold_seconds : ::Int32, "thresholdSeconds"

    define_shape_methods
  end

  # Detects frozen video frames in the router input's source content and
  # reports them through a CloudWatch metric, an EventBridge event, and a
  # router input message.
  class FrozenFramesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether frozen frames detection is enabled or disabled.
    member state : (AWS::MediaConnect::ContentQualityAnalysisState | ::String), "state", converter: AWS::MediaConnect::Converters::ContentQualityAnalysisState, required: true

    # **Required.**
    # The number of consecutive seconds of a frozen frame that MediaConnect
    # must detect before it reports an issue.
    member threshold_seconds : ::Int32, "thresholdSeconds", required: true

    define_shape_methods
  end

  # The settings for a gateway, including its networks.
  class Gateway
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The range of IP addresses that contribute content or initiate output
    # requests for flows communicating with this gateway. These IP addresses
    # should be in the form of a Classless Inter-Domain Routing (CIDR)
    # block; for example, 10.0.0.0/16.
    member egress_cidr_blocks : ::Array(::String), "egressCidrBlocks", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway.
    member gateway_arn : ::String, "gatewayArn", required: true

    # Messages with information about the gateway.
    member gateway_messages : ::Array(AWS::MediaConnect::MessageDetail), "gatewayMessages"

    # The current status of the gateway.
    member gateway_state : (AWS::MediaConnect::GatewayState | ::String), "gatewayState", converter: AWS::MediaConnect::Converters::GatewayState

    # **Required.**
    # The name of the gateway. This name can not be modified after the
    # gateway is created.
    member name : ::String, "name", required: true

    # **Required.**
    # The list of networks in the gateway.
    member networks : ::Array(AWS::MediaConnect::GatewayNetwork), "networks", required: true

    define_shape_methods
  end

  # The source configuration for cloud flows receiving a stream from a
  # bridge.
  class GatewayBridgeSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the bridge feeding this flow.
    member bridge_arn : ::String, "bridgeArn", required: true

    # The name of the VPC interface attachment to use for this bridge
    # source.
    member vpc_interface_attachment : AWS::MediaConnect::VpcInterfaceAttachment, "vpcInterfaceAttachment"

    define_shape_methods
  end

  # The settings for an instance in a gateway.
  class GatewayInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The availability of the instance to host new bridges. The
    # bridgePlacement property can be LOCKED or AVAILABLE. If it is LOCKED,
    # no new bridges can be deployed to this instance. If it is AVAILABLE,
    # new bridges can be deployed to this instance.
    member bridge_placement : (AWS::MediaConnect::BridgePlacement | ::String), "bridgePlacement", converter: AWS::MediaConnect::Converters::BridgePlacement, required: true

    # **Required.**
    # The connection state of the instance.
    member connection_status : (AWS::MediaConnect::ConnectionStatus | ::String), "connectionStatus", converter: AWS::MediaConnect::Converters::ConnectionStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the instance.
    member gateway_arn : ::String, "gatewayArn", required: true

    # **Required.**
    # The ARN of the gateway.
    member gateway_instance_arn : ::String, "gatewayInstanceArn", required: true

    # **Required.**
    # The instance ID generated by the SSM install. This will begin with
    # "mi-".
    member instance_id : ::String, "instanceId", required: true

    # Messages with information about the gateway.
    member instance_messages : ::Array(AWS::MediaConnect::MessageDetail), "instanceMessages"

    # **Required.**
    # The status of the instance.
    member instance_state : (AWS::MediaConnect::InstanceState | ::String), "instanceState", converter: AWS::MediaConnect::Converters::InstanceState, required: true

    # **Required.**
    # The running bridge count.
    member running_bridge_count : ::Int32, "runningBridgeCount", required: true

    define_shape_methods
  end

  # The network settings for a gateway.
  class GatewayNetwork
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique IP address range to use for this network. These IP addresses
    # should be in the form of a Classless Inter-Domain Routing (CIDR)
    # block; for example, 10.0.0.0/16.
    member cidr_block : ::String, "cidrBlock", required: true

    # **Required.**
    # The name of the network. This name is used to reference the network
    # and must be unique among networks in this gateway.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::GatewayState, GatewayState,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Error, "ERROR", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  class GetDestinationEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination endpoint to
    # retrieve.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetDestinationEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the destination endpoint.
    member destination_endpoint : AWS::MediaConnect::DestinationEndpoint, "destinationEndpoint", required: true

    define_shape_methods
  end

  class GetRouterInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router input to retrieve
    # information about.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetRouterInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the requested router input, including its
    # configuration, state, and other attributes.
    member router_input : AWS::MediaConnect::RouterInput, "routerInput", required: true

    define_shape_methods
  end

  class GetRouterInputSourceMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router input to retrieve
    # metadata for.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetRouterInputSourceMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the router input.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the router input.
    member name : ::String, "name", required: true

    # **Required.**
    # Detailed metadata information about the router input source, including
    # connection state, timestamps, and stream configuration.
    member source_metadata_details : AWS::MediaConnect::RouterInputSourceMetadataDetails, "sourceMetadataDetails", required: true

    define_shape_methods
  end

  class GetRouterInputThumbnailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router input that you want to
    # see a thumbnail of.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetRouterInputThumbnailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the router input.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the router input.
    member name : ::String, "name", required: true

    # **Required.**
    # The details of the thumbnail associated with the router input,
    # including the thumbnail image, timecode, timestamp, and any associated
    # error messages.
    member thumbnail_details : AWS::MediaConnect::RouterInputThumbnailDetails, "thumbnailDetails", required: true

    define_shape_methods
  end

  class GetRouterNetworkInterfaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router network interface that
    # you want to retrieve information about.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetRouterNetworkInterfaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the requested router network interface, including its
    # configuration and other attributes.
    member router_network_interface : AWS::MediaConnect::RouterNetworkInterface, "routerNetworkInterface", required: true

    define_shape_methods
  end

  class GetRouterOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router output that you want to
    # retrieve information about.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetRouterOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the requested router output, including its
    # configuration, state, and other attributes.
    member router_output : AWS::MediaConnect::RouterOutput, "routerOutput", required: true

    define_shape_methods
  end

  class GetSourceEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the source endpoint to retrieve.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetSourceEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the source endpoint.
    member source_endpoint : AWS::MediaConnect::SourceEndpoint, "sourceEndpoint", required: true

    define_shape_methods
  end

  # The entitlements that you want to grant on a flow.
  class GrantEntitlementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Percentage from 0-100 of the data transfer cost to be billed to the
    # subscriber.
    member data_transfer_subscriber_fee_percent : ::Int32, "dataTransferSubscriberFeePercent"

    # A description of the entitlement. This description appears only on the
    # MediaConnect console and will not be seen by the subscriber or end
    # user.
    member description : ::String, "description"

    # The type of encryption that will be used on the output that is
    # associated with this entitlement. Allowable encryption types:
    # static-key, speke.
    member encryption : AWS::MediaConnect::Encryption, "encryption"

    # An indication of whether the new entitlement should be enabled or
    # disabled as soon as it is created. If you don’t specify the
    # entitlementStatus field in your request, MediaConnect sets it to
    # ENABLED.
    member entitlement_status : (AWS::MediaConnect::EntitlementStatus | ::String), "entitlementStatus", converter: AWS::MediaConnect::Converters::EntitlementStatus

    # The name of the entitlement. This value must be unique within the
    # current flow.
    member name : ::String, "name"

    # **Required.**
    # The Amazon Web Services account IDs that you want to share your
    # content with. The receiving accounts (subscribers) will be allowed to
    # create their own flows using your content as the source.
    member subscribers : ::Array(::String), "subscribers", required: true

    # The key-value pairs that can be used to tag and organize the
    # entitlement.
    member entitlement_tags : ::Hash(::String, ::String), "entitlementTags"

    define_shape_methods
  end

  struct GrantFlowEntitlements420ExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Exception raised by Elemental MediaConnect when granting the
  # entitlement. See the error message for the operation for more
  # information on the cause of this exception.
  class GrantFlowEntitlements420Exception < ServiceError
    json_error GrantFlowEntitlements420ExceptionPayload, message: message, message_key: "message"
  end

  class GrantFlowEntitlementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of entitlements that you want to grant.
    member entitlements : ::Array(AWS::MediaConnect::GrantEntitlementRequest), "entitlements", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that you want to grant
    # entitlements on.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    define_shape_methods
  end

  class GrantFlowEntitlementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The entitlements that were just granted.
    member entitlements : ::Array(AWS::MediaConnect::Entitlement), "entitlements"

    # The ARN of the flow that these entitlements were granted to.
    member flow_arn : ::String, "flowArn"

    define_shape_methods
  end

  # The switching configuration where the router output switches to the new
  # router input immediately. This type does not require any additional
  # settings.
  class ImmediateFabricSwitchingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Create a bridge with the ingress bridge type. An ingress bridge is a
  # ground-to-cloud bridge. The content originates at your premises and is
  # delivered to the cloud.
  class IngressGatewayBridge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the instance running this bridge.
    member instance_id : ::String, "instanceId"

    # **Required.**
    # The maximum expected bitrate (in bps) of the ingress bridge.
    member max_bitrate : ::Int32, "maxBitrate", required: true

    # **Required.**
    # The maximum number of outputs on the ingress bridge.
    member max_outputs : ::Int32, "maxOutputs", required: true

    define_shape_methods
  end

  # The transport parameters that are associated with an incoming media
  # stream.
  class InputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IP address that the flow listens on for incoming content for a
    # media stream.
    member input_ip : ::String, "inputIp", required: true

    # **Required.**
    # The port that the flow listens on for an incoming media stream.
    member input_port : ::Int32, "inputPort", required: true

    # **Required.**
    # The VPC interface where the media stream comes in from.
    member interface : AWS::MediaConnect::Interface, "interface", required: true

    define_shape_methods
  end

  # The transport parameters that you want to associate with an incoming
  # media stream.
  class InputConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port that you want the flow to listen on for an incoming media
    # stream.
    member input_port : ::Int32, "inputPort", required: true

    # **Required.**
    # The VPC interface that you want to use for the incoming media stream.
    member interface : AWS::MediaConnect::InterfaceRequest, "interface", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::InstanceState, InstanceState,
    {Registering, "REGISTERING", ""},
    {Active, "ACTIVE", ""},
    {Deregistering, "DEREGISTERING", ""},
    {Deregistered, "DEREGISTERED", ""},
    {RegistrationError, "REGISTRATION_ERROR", ""},
    {DeregistrationError, "DEREGISTRATION_ERROR", ""},
  )

  # The VPC interface that is used for the media stream associated with the
  # source or output.
  class Interface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the VPC interface.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # The VPC interface that you want to designate where the media stream is
  # coming from or going to.
  class InterfaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the VPC interface.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The server encountered an internal error and is unable to complete the
  # request.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "message"
  end

  # The switching configuration where the router output waits for a key
  # frame on the new router input before it switches.
  class KeyFrameFabricSwitchingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum time, in milliseconds, that the router output waits for a
    # key frame on the new input before it switches. Set this value to at
    # least the GOP (Group of Pictures) duration of your content, which your
    # upstream encoder determines. If the wait time is shorter than the GOP
    # duration, MediaConnect makes a best effort to switch without a key
    # frame. The default is 3000.
    member key_frame_wait_milliseconds : ::Int64, "keyFrameWaitMilliseconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::KeyType, KeyType,
    {Speke, "speke", ""},
    {StaticKey, "static-key", ""},
    {SrtPassword, "srt-password", ""},
  )

  class ListBridgesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter the list results to display only the bridges associated with
    # the selected ARN.
    member filter_arn : ::String, "FilterArn", ignore_serialize: true, http: {location: :query, wire: "filterArn"}

    # The maximum number of results to return per API request.
    #
    # For example, you submit a `ListBridges` request with `MaxResults` set
    # at 5. Although 20 items match your request, the service returns no
    # more than the first 5 items. (The service also returns a `NextToken`
    # value that you can use to fetch the next batch of results.)
    #
    # The service might return fewer results than the `MaxResults` value. If
    # `MaxResults` is not included in the request, the service defaults to
    # pagination with a maximum of 10 results per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a `ListBridges` request with `MaxResults` set
    # at 5. The service returns the first batch of results (up to 5) and a
    # `NextToken` value. To see the next batch of results, you can submit
    # the `ListBridges` request a second time and specify the `NextToken`
    # value.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListBridgesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of bridge summaries.
    member bridges : ::Array(AWS::MediaConnect::ListedBridge), "bridges"

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a `ListBridges` request with `MaxResults` set
    # at 5. The service returns the first batch of results (up to 5) and a
    # `NextToken` value. To see the next batch of results, you can submit
    # the `ListBridges` request a second time and specify the `NextToken`
    # value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDestinationEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single request. The valid
    # range is 1 to 100. If you don't specify a value, the service returns
    # up to 100 results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the next page of results to return. Use the
    # token that a previous request returned.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The filters to apply to the list of destination endpoints.
    member filters : ::Array(AWS::MediaConnect::DestinationEndpointFilter::Type), "filters", converter: AWS::MediaConnect::DestinationEndpointFilter::JSONArrayConverter

    define_shape_methods
  end

  class ListDestinationEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The destination endpoints that match the request.
    member destination_endpoints : ::Array(AWS::MediaConnect::ListedDestinationEndpoint), "destinationEndpoints", required: true

    # The token to use in the next request to retrieve the next page of
    # results. This value is null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEntitlementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return per API request.
    #
    # For example, you submit a `ListEntitlements` request with set at 5.
    # Although 20 items match your request, the service returns no more than
    # the first 5 items. (The service also returns a NextToken value that
    # you can use to fetch the next batch of results.)
    #
    # The service might return fewer results than the `MaxResults` value. If
    # `MaxResults` is not included in the request, the service defaults to
    # pagination with a maximum of 20 results per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a `ListEntitlements` request with `MaxResults`
    # set at 5. The service returns the first batch of results (up to 5) and
    # a `NextToken` value. To see the next batch of results, you can submit
    # the `ListEntitlements` request a second time and specify the
    # `NextToken` value.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListEntitlementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of entitlements that have been granted to you from other Amazon
    # Web Services accounts.
    member entitlements : ::Array(AWS::MediaConnect::ListedEntitlement), "entitlements"

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a ListEntitlements request with `MaxResults`
    # set at 5. The service returns the first batch of results (up to 5) and
    # a NextToken value. To see the next batch of results, you can submit
    # the `ListEntitlements` request a second time and specify the
    # `NextToken` value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFlowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return per API request.
    #
    # For example, you submit a `ListFlows` request with MaxResults set at
    # 5. Although 20 items match your request, the service returns no more
    # than the first 5 items. (The service also returns a `NextToken` value
    # that you can use to fetch the next batch of results.)
    #
    # The service might return fewer results than the `MaxResults` value. If
    # `MaxResults` is not included in the request, the service defaults to
    # pagination with a maximum of 10 results per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a `ListFlows` request with MaxResults set at
    # 5. The service returns the first batch of results (up to 5) and a
    # `NextToken` value. To see the next batch of results, you can submit
    # the `ListFlows` request a second time and specify the `NextToken`
    # value.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListFlowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of flow summaries.
    member flows : ::Array(AWS::MediaConnect::ListedFlow), "flows"

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a `ListFlows` request with MaxResults set at
    # 5. The service returns the first batch of results (up to 5) and a
    # `NextToken` value. To see the next batch of results, you can submit
    # the `ListFlows` request a second time and specify the `NextToken`
    # value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGatewayInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter the list results to display only the instances associated with
    # the selected Gateway ARN.
    member filter_arn : ::String, "FilterArn", ignore_serialize: true, http: {location: :query, wire: "filterArn"}

    # The maximum number of results to return per API request.
    #
    # For example, you submit a ListInstances request with `MaxResults` set
    # at 5. Although 20 items match your request, the service returns no
    # more than the first 5 items. (The service also returns a `NextToken`
    # value that you can use to fetch the next batch of results.)
    #
    # The service might return fewer results than the `MaxResults` value. If
    # `MaxResults` is not included in the request, the service defaults to
    # pagination with a maximum of 10 results per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a `ListInstances` request with `MaxResults`
    # set at 5. The service returns the first batch of results (up to 5) and
    # a `NextToken` value. To see the next batch of results, you can submit
    # the `ListInstances` request a second time and specify the `NextToken`
    # value.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListGatewayInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of instance summaries.
    member instances : ::Array(AWS::MediaConnect::ListedGatewayInstance), "instances"

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a `ListInstances` request with MaxResults set
    # at 5. The service returns the first batch of results (up to 5) and a
    # `NextToken` value. To see the next batch of results, you can submit
    # the `ListInstances` request a second time and specify the `NextToken`
    # value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGatewaysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return per API request.
    #
    # For example, you submit a `ListGateways` request with `MaxResults` set
    # at 5. Although 20 items match your request, the service returns no
    # more than the first 5 items. (The service also returns a `NextToken`
    # value that you can use to fetch the next batch of results.)
    #
    # The service might return fewer results than the `MaxResults` value. If
    # `MaxResults` is not included in the request, the service defaults to
    # pagination with a maximum of 10 results per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a `ListGateways` request with `MaxResults` set
    # at 5. The service returns the first batch of results (up to 5) and a
    # `NextToken` value. To see the next batch of results, you can submit
    # the `ListGateways` request a second time and specify the `NextToken`
    # value.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListGatewaysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of gateway summaries.
    member gateways : ::Array(AWS::MediaConnect::ListedGateway), "gateways"

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a `ListGateways` request with `MaxResults` set
    # at 5. The service returns the first batch of results (up to 5) and a
    # `NextToken` value. To see the next batch of results, you can submit
    # the `ListGateways` request a second time and specify the `NextToken`
    # value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOfferingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return per API request.
    #
    # For example, you submit a `ListOfferings` request with `MaxResults`
    # set at 5. Although 20 items match your request, the service returns no
    # more than the first 5 items. (The service also returns a `NextToken`
    # value that you can use to fetch the next batch of results.)
    #
    # The service might return fewer results than the `MaxResults` value. If
    # `MaxResults` is not included in the request, the service defaults to
    # pagination with a maximum of 10 results per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a `ListOfferings` request with `MaxResults`
    # set at 5. The service returns the first batch of results (up to 5) and
    # a `NextToken` value. To see the next batch of results, you can submit
    # the `ListOfferings` request a second time and specify the `NextToken`
    # value.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListOfferingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a `ListOfferings` request with `MaxResults`
    # set at 5. The service returns the first batch of results (up to 5) and
    # a `NextToken` value. To see the next batch of results, you can submit
    # the `ListOfferings` request a second time and specify the `NextToken`
    # value.
    member next_token : ::String, "nextToken"

    # A list of offerings that are available to this account in the current
    # Amazon Web Services Region.
    member offerings : ::Array(AWS::MediaConnect::Offering), "offerings"

    define_shape_methods
  end

  class ListReservationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return per API request.
    #
    # For example, you submit a `ListReservations` request with `MaxResults`
    # set at 5. Although 20 items match your request, the service returns no
    # more than the first 5 items. (The service also returns a NextToken
    # value that you can use to fetch the next batch of results.)
    #
    # The service might return fewer results than the `MaxResults` value. If
    # `MaxResults` is not included in the request, the service defaults to
    # pagination with a maximum of 10 results per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a `ListReservations` request with `MaxResults`
    # set at 5. The service returns the first batch of results (up to 5) and
    # a `NextToken` value. To see the next batch of results, you can submit
    # the `ListOfferings` request a second time and specify the `NextToken`
    # value.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListReservationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a `ListReservations` request with `MaxResults`
    # set at 5. The service returns the first batch of results (up to 5) and
    # a `NextToken` value. To see the next batch of results, you can submit
    # the `ListReservations` request a second time and specify the
    # `NextToken` value.
    member next_token : ::String, "nextToken"

    # A list of all reservations that have been purchased by this account in
    # the current Amazon Web Services Region.
    member reservations : ::Array(AWS::MediaConnect::Reservation), "reservations"

    define_shape_methods
  end

  class ListRouterInputsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of router inputs to return in the response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The filters to apply when retrieving the list of router inputs.
    member filters : ::Array(AWS::MediaConnect::RouterInputFilter::Type), "filters", converter: AWS::MediaConnect::RouterInputFilter::JSONArrayConverter

    define_shape_methods
  end

  class ListRouterInputsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary information for the retrieved router inputs.
    member router_inputs : ::Array(AWS::MediaConnect::ListedRouterInput), "routerInputs", required: true

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRouterNetworkInterfacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of router network interfaces to return in the
    # response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The filters to apply when retrieving the list of router network
    # interfaces.
    member filters : ::Array(AWS::MediaConnect::RouterNetworkInterfaceFilter::Type), "filters", converter: AWS::MediaConnect::RouterNetworkInterfaceFilter::JSONArrayConverter

    define_shape_methods
  end

  class ListRouterNetworkInterfacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary information for the retrieved router network interfaces.
    member router_network_interfaces : ::Array(AWS::MediaConnect::ListedRouterNetworkInterface), "routerNetworkInterfaces", required: true

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRouterOutputsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of router outputs to return in the response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The filters to apply when retrieving the list of router outputs.
    member filters : ::Array(AWS::MediaConnect::RouterOutputFilter::Type), "filters", converter: AWS::MediaConnect::RouterOutputFilter::JSONArrayConverter

    define_shape_methods
  end

  class ListRouterOutputsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary information for the retrieved router outputs.
    member router_outputs : ::Array(AWS::MediaConnect::ListedRouterOutput), "routerOutputs", required: true

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSourceEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single request. The valid
    # range is 1 to 100. If you don't specify a value, the service returns
    # up to 100 results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the next page of results to return. Use the
    # token that a previous request returned.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The filters to apply to the list of source endpoints.
    member filters : ::Array(AWS::MediaConnect::SourceEndpointFilter::Type), "filters", converter: AWS::MediaConnect::SourceEndpointFilter::JSONArrayConverter

    define_shape_methods
  end

  class ListSourceEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source endpoints that match the request.
    member source_endpoints : ::Array(AWS::MediaConnect::ListedSourceEndpoint), "sourceEndpoints", required: true

    # The token to use in the next request to retrieve the next page of
    # results. This value is null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForGlobalResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the global resource whose tags you
    # want to list.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForGlobalResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of tag keys and values associated with the global resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the MediaConnect
    # resource for which to list the tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map from tag keys to values. Tag keys can have a maximum character
    # length of 128 characters, and tag values can have a maximum length of
    # 256 characters.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Displays details of the selected bridge.
  class ListedBridge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the bridge.
    member bridge_arn : ::String, "bridgeArn", required: true

    # **Required.**
    # The state of the bridge.
    member bridge_state : (AWS::MediaConnect::BridgeState | ::String), "bridgeState", converter: AWS::MediaConnect::Converters::BridgeState, required: true

    # **Required.**
    # The type of the bridge.
    member bridge_type : ::String, "bridgeType", required: true

    # **Required.**
    # The name of the bridge.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the gateway associated with the bridge.
    member placement_arn : ::String, "placementArn", required: true

    define_shape_methods
  end

  # A summary of a destination endpoint that the `ListDestinationEndpoints`
  # operation returns.
  class ListedDestinationEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the destination endpoint.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination endpoint.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the destination endpoint.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the destination endpoint. Valid values include the
    # following:
    #
    # - `STANDARD` – A destination endpoint that represents an external
    #   destination over a standard protocol, such as RTP, RIST, or SRT.
    # - `ROUTER_INPUT` – A destination endpoint that represents a router
    #   input.
    member destination_type : (AWS::MediaConnect::DestinationEndpointType | ::String), "destinationType", converter: AWS::MediaConnect::Converters::DestinationEndpointType, required: true

    # **Required.**
    # The name of the Amazon Web Services Region in which the destination
    # endpoint is located.
    member region_name : ::String, "regionName", required: true

    # **Required.**
    # The date and time when the destination endpoint was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the destination endpoint was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The entity that manages the lifecycle of the destination endpoint.
    member lifecycle_management : (AWS::MediaConnect::EndpointLifecycle | ::String), "lifecycleManagement", converter: AWS::MediaConnect::Converters::EndpointLifecycle, required: true

    # **Required.**
    # The number of status messages for the destination endpoint.
    member message_count : ::Int32, "messageCount", required: true

    # **Required.**
    # Indicates whether this account owns the destination endpoint or
    # consumes it from another account through RAM.
    member resource_share_ownership : (AWS::MediaConnect::ResourceShareOwnership | ::String), "resourceShareOwnership", converter: AWS::MediaConnect::Converters::ResourceShareOwnership, required: true

    # **Required.**
    # The sharing state of the destination endpoint.
    member resource_share_state : (AWS::MediaConnect::ResourceShareState | ::String), "resourceShareState", converter: AWS::MediaConnect::Converters::ResourceShareState, required: true

    # **Required.**
    # The registration state of the destination endpoint. Valid values
    # include the following:
    #
    # - `REGISTERED` – The destination endpoint is registered and ready to
    #   use.
    # - `REGISTERING` – MediaConnect is registering the destination
    #   endpoint.
    # - `DEREGISTERING` – MediaConnect is deregistering the destination
    #   endpoint.
    # - `REGISTRATION_FAILED` – MediaConnect couldn't register the
    #   destination endpoint.
    member registration_state : (AWS::MediaConnect::DestinationEndpointRegistrationState | ::String), "registrationState", converter: AWS::MediaConnect::Converters::DestinationEndpointRegistrationState, required: true

    # **Required.**
    # The connection state of the destination endpoint. Valid values include
    # the following:
    #
    # - `CONNECTED` – The destination endpoint is connected to a source
    #   endpoint.
    # - `DISCONNECTED` – The destination endpoint isn't connected to a
    #   source endpoint.
    # - `CONNECTING` – The destination endpoint is connecting to a source
    #   endpoint.
    # - `DISCONNECTING` – The destination endpoint is disconnecting from a
    #   source endpoint.
    member connection_state : (AWS::MediaConnect::DestinationEndpointConnectionState | ::String), "connectionState", converter: AWS::MediaConnect::Converters::DestinationEndpointConnectionState, required: true

    # The Availability Zone in which the destination endpoint is located.
    member availability_zone : ::String, "availabilityZone"

    # The ID of the Availability Zone in which the destination endpoint is
    # located.
    member availability_zone_id : ::String, "availabilityZoneId"

    # The type of decryption used for the destination endpoint connection.
    member decryption_type : (AWS::MediaConnect::EndpointEncryptionType | ::String), "decryptionType", converter: AWS::MediaConnect::Converters::EndpointEncryptionType

    # The Amazon Resource Name (ARN) of the source endpoint that is
    # connected to the destination endpoint.
    member connected_source : ::String, "connectedSource"

    # The Amazon Resource Name (ARN) of the resource that is associated with
    # the destination endpoint.
    member associated_resource_arn : ::String, "associatedResourceArn"

    define_shape_methods
  end

  # An entitlement that has been granted to you from other Amazon Web
  # Services accounts.
  class ListedEntitlement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Percentage from 0-100 of the data transfer cost to be billed to the
    # subscriber.
    member data_transfer_subscriber_fee_percent : ::Int32, "dataTransferSubscriberFeePercent"

    # **Required.**
    # The ARN of the entitlement.
    member entitlement_arn : ::String, "entitlementArn", required: true

    # **Required.**
    # The name of the entitlement.
    member entitlement_name : ::String, "entitlementName", required: true

    define_shape_methods
  end

  # A summary of a flow, including its ARN, Availability Zone, and source
  # type.
  class ListedFlow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Availability Zone that the flow was created in.
    member availability_zone : ::String, "availabilityZone", required: true

    # **Required.**
    # A description of the flow.
    member description : ::String, "description", required: true

    # **Required.**
    # The ARN of the flow.
    member flow_arn : ::String, "flowArn", required: true

    # **Required.**
    # The name of the flow.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of source. This value is either owned (originated somewhere
    # other than an MediaConnect flow owned by another Amazon Web Services
    # account) or entitled (originated at a MediaConnect flow owned by
    # another Amazon Web Services account).
    member source_type : (AWS::MediaConnect::SourceType | ::String), "sourceType", converter: AWS::MediaConnect::Converters::SourceType, required: true

    # **Required.**
    # The current status of the flow.
    member status : (AWS::MediaConnect::Status | ::String), "status", converter: AWS::MediaConnect::Converters::Status, required: true

    # The maintenance settings for the flow.
    member maintenance : AWS::MediaConnect::Maintenance, "maintenance"

    define_shape_methods
  end

  # A summary of a gateway, including its name, ARN, and status.
  class ListedGateway
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway.
    member gateway_arn : ::String, "gatewayArn", required: true

    # **Required.**
    # The status of the gateway.
    member gateway_state : (AWS::MediaConnect::GatewayState | ::String), "gatewayState", converter: AWS::MediaConnect::Converters::GatewayState, required: true

    # **Required.**
    # The name of the gateway.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # A summary of an instance.
  class ListedGatewayInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway.
    member gateway_arn : ::String, "gatewayArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the instance.
    member gateway_instance_arn : ::String, "gatewayInstanceArn", required: true

    # **Required.**
    # The managed instance ID generated by the SSM install. This will begin
    # with "mi-".
    member instance_id : ::String, "instanceId", required: true

    # The status of the instance.
    member instance_state : (AWS::MediaConnect::InstanceState | ::String), "instanceState", converter: AWS::MediaConnect::Converters::InstanceState

    define_shape_methods
  end

  # A summary of a router input, including its name, type, ARN, ID, state,
  # and other key details. This structure is used in the response of the
  # ListRouterInputs operation.
  class ListedRouterInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the router input.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the router input.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the router input.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the router input.
    member input_type : (AWS::MediaConnect::RouterInputType | ::String), "inputType", converter: AWS::MediaConnect::Converters::RouterInputType, required: true

    # **Required.**
    # The overall state of the router input.
    member state : (AWS::MediaConnect::RouterInputState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterInputState, required: true

    # **Required.**
    # The number of router outputs that are associated with this router
    # input.
    member routed_outputs : ::Int32, "routedOutputs", required: true

    # **Required.**
    # The Amazon Web Services Region where the router input is located.
    member region_name : ::String, "regionName", required: true

    # **Required.**
    # The Availability Zone of the router input.
    member availability_zone : ::String, "availabilityZone", required: true

    # **Required.**
    # The maximum bitrate of the router input.
    member maximum_bitrate : ::Int64, "maximumBitrate", required: true

    # **Required.**
    # Indicates whether the router input is configured for Regional or
    # global routing.
    member routing_scope : (AWS::MediaConnect::RoutingScope | ::String), "routingScope", converter: AWS::MediaConnect::Converters::RoutingScope, required: true

    # **Required.**
    # The timestamp when the router input was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the router input was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The number of messages associated with the router input.
    member message_count : ::Int32, "messageCount", required: true

    # The ARN of the network interface associated with the router input.
    member network_interface_arn : ::String, "networkInterfaceArn"

    # The type of maintenance schedule currently associated with the listed
    # router input.
    member maintenance_schedule_type : (AWS::MediaConnect::MaintenanceScheduleType | ::String), "maintenanceScheduleType", converter: AWS::MediaConnect::Converters::MaintenanceScheduleType

    # The details of the maintenance schedule for the listed router input.
    member maintenance_schedule : AWS::MediaConnect::MaintenanceSchedule::Type, "maintenanceSchedule", converter: AWS::MediaConnect::MaintenanceSchedule

    define_shape_methods
  end

  # A summary of a router network interface, including its name, type, ARN,
  # ID, associated input/output counts, state, and other key details. This
  # structure is used in the response of the ListRouterNetworkInterfaces
  # operation.
  class ListedRouterNetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the router network interface.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the router network interface.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the router network interface.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the router network interface.
    member network_interface_type : (AWS::MediaConnect::RouterNetworkInterfaceType | ::String), "networkInterfaceType", converter: AWS::MediaConnect::Converters::RouterNetworkInterfaceType, required: true

    # **Required.**
    # The number of router outputs associated with the network interface.
    member associated_output_count : ::Int32, "associatedOutputCount", required: true

    # **Required.**
    # The number of router inputs associated with the network interface.
    member associated_input_count : ::Int32, "associatedInputCount", required: true

    # **Required.**
    # The current state of the router network interface.
    member state : (AWS::MediaConnect::RouterNetworkInterfaceState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterNetworkInterfaceState, required: true

    # **Required.**
    # The Amazon Web Services Region where the router network interface is
    # located.
    member region_name : ::String, "regionName", required: true

    # **Required.**
    # The timestamp when the network interface was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the router network interface was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # A summary of a router output, including its name, type, ARN, ID, state,
  # routed state, and other key details. This structure is used in the
  # response of the ListRouterOutputs operation.
  class ListedRouterOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the router output.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the router output.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the router output.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the router output.
    member output_type : (AWS::MediaConnect::RouterOutputType | ::String), "outputType", converter: AWS::MediaConnect::Converters::RouterOutputType, required: true

    # **Required.**
    # The overall state of the router output.
    member state : (AWS::MediaConnect::RouterOutputState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterOutputState, required: true

    # **Required.**
    # The current state of the association between the router output and its
    # input.
    member routed_state : (AWS::MediaConnect::RouterOutputRoutedState | ::String), "routedState", converter: AWS::MediaConnect::Converters::RouterOutputRoutedState, required: true

    # **Required.**
    # The AAmazon Web Services Region where the router output is located.
    member region_name : ::String, "regionName", required: true

    # **Required.**
    # The Availability Zone of the router output.
    member availability_zone : ::String, "availabilityZone", required: true

    # **Required.**
    # The maximum bitrate of the router output.
    member maximum_bitrate : ::Int64, "maximumBitrate", required: true

    # **Required.**
    # Indicates whether the router output is configured for Regional or
    # global routing.
    member routing_scope : (AWS::MediaConnect::RoutingScope | ::String), "routingScope", converter: AWS::MediaConnect::Converters::RoutingScope, required: true

    # **Required.**
    # The timestamp when the router output was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the router output was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The number of messages associated with the router output.
    member message_count : ::Int32, "messageCount", required: true

    # The ARN of the router input associated with the output.
    member routed_input_arn : ::String, "routedInputArn"

    # The ARN of the network interface associated with the router output.
    member network_interface_arn : ::String, "networkInterfaceArn"

    # The type of maintenance schedule currently associated with the listed
    # router output.
    member maintenance_schedule_type : (AWS::MediaConnect::MaintenanceScheduleType | ::String), "maintenanceScheduleType", converter: AWS::MediaConnect::Converters::MaintenanceScheduleType

    # The details of the maintenance schedule for the listed router output.
    member maintenance_schedule : AWS::MediaConnect::MaintenanceSchedule::Type, "maintenanceSchedule", converter: AWS::MediaConnect::MaintenanceSchedule

    define_shape_methods
  end

  # A summary of a source endpoint that the `ListSourceEndpoints` operation
  # returns.
  class ListedSourceEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the source endpoint.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the source endpoint.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the source endpoint.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the source endpoint. Valid values include the following:
    #
    # - `STANDARD` – A source endpoint that represents an external source
    #   over a standard protocol, such as RTP, RIST, or SRT.
    # - `ROUTER_OUTPUT` – A source endpoint that represents a router
    #   output.
    member source_type : (AWS::MediaConnect::SourceEndpointType | ::String), "sourceType", converter: AWS::MediaConnect::Converters::SourceEndpointType, required: true

    # **Required.**
    # The name of the Amazon Web Services Region in which the source
    # endpoint is located.
    member region_name : ::String, "regionName", required: true

    # **Required.**
    # The date and time when the source endpoint was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the source endpoint was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The entity that manages the lifecycle of the source endpoint.
    member lifecycle_management : (AWS::MediaConnect::EndpointLifecycle | ::String), "lifecycleManagement", converter: AWS::MediaConnect::Converters::EndpointLifecycle, required: true

    # **Required.**
    # The number of status messages for the source endpoint.
    member message_count : ::Int32, "messageCount", required: true

    # **Required.**
    # Indicates whether this account owns the source endpoint or consumes it
    # from another account through RAM.
    member resource_share_ownership : (AWS::MediaConnect::ResourceShareOwnership | ::String), "resourceShareOwnership", converter: AWS::MediaConnect::Converters::ResourceShareOwnership, required: true

    # **Required.**
    # The sharing state of the source endpoint.
    member resource_share_state : (AWS::MediaConnect::ResourceShareState | ::String), "resourceShareState", converter: AWS::MediaConnect::Converters::ResourceShareState, required: true

    # **Required.**
    # The registration state of the source endpoint. Valid values include
    # the following:
    #
    # - `REGISTERED` – The source endpoint is registered and ready to use.
    # - `REGISTERING` – MediaConnect is registering the source endpoint.
    # - `DEREGISTERING` – MediaConnect is deregistering the source
    #   endpoint.
    # - `REGISTRATION_FAILED` – MediaConnect couldn't register the source
    #   endpoint.
    member registration_state : (AWS::MediaConnect::SourceEndpointRegistrationState | ::String), "registrationState", converter: AWS::MediaConnect::Converters::SourceEndpointRegistrationState, required: true

    # **Required.**
    # The connection state of the source endpoint. Valid values include the
    # following:
    #
    # - `CONNECTED` – The source endpoint is connected to a destination
    #   endpoint.
    # - `DISCONNECTED` – The source endpoint isn't connected to a
    #   destination endpoint.
    # - `CONNECTING` – The source endpoint is connecting to a destination
    #   endpoint.
    # - `DISCONNECTING` – The source endpoint is disconnecting from a
    #   destination endpoint.
    member connection_state : (AWS::MediaConnect::SourceEndpointConnectionState | ::String), "connectionState", converter: AWS::MediaConnect::Converters::SourceEndpointConnectionState, required: true

    # **Required.**
    # The number of destination endpoints that are connected to the source
    # endpoint.
    member connected_destination_count : ::Int32, "connectedDestinationCount", required: true

    # The Availability Zone in which the source endpoint is located.
    member availability_zone : ::String, "availabilityZone"

    # The ID of the Availability Zone in which the source endpoint is
    # located.
    member availability_zone_id : ::String, "availabilityZoneId"

    # The type of encryption used for the source endpoint connection.
    member encryption_type : (AWS::MediaConnect::EndpointEncryptionType | ::String), "encryptionType", converter: AWS::MediaConnect::Converters::EndpointEncryptionType

    # The Amazon Resource Name (ARN) of the resource that is associated with
    # the source endpoint.
    member associated_resource_arn : ::String, "associatedResourceArn"

    define_shape_methods
  end

  # The maintenance setting of a flow.
  class Maintenance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A day of a week when the maintenance will happen. Use
    # Monday/Tuesday/Wednesday/Thursday/Friday/Saturday/Sunday.
    member maintenance_day : (AWS::MediaConnect::MaintenanceDay | ::String), "maintenanceDay", converter: AWS::MediaConnect::Converters::MaintenanceDay

    # The Maintenance has to be performed before this deadline in ISO UTC
    # format. Example: 2021-01-30T08:30:00Z.
    member maintenance_deadline : ::String, "maintenanceDeadline"

    # A scheduled date in ISO UTC format when the maintenance will happen.
    # Use YYYY-MM-DD format. Example: 2021-01-30.
    member maintenance_scheduled_date : ::String, "maintenanceScheduledDate"

    # UTC time when the maintenance will happen. Use 24-hour HH:MM format.
    # Minutes must be 00. Example: 13:00. The default value is 02:00.
    member maintenance_start_hour : ::String, "maintenanceStartHour"

    define_shape_methods
  end

  # The configuration settings for maintenance operations, including preferred
  # maintenance windows and schedules.
  module MaintenanceConfiguration
    module Readers
      define_variant_readers(
        {as_preferred_day_time, Variants::PreferredDayTime, AWS::MediaConnect::PreferredDayTimeMaintenanceConfiguration},
        {as_default, Variants::Default, AWS::MediaConnect::DefaultMaintenanceConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Preferred day and time maintenance configuration settings.
      class PreferredDayTime
        getter value : AWS::MediaConnect::PreferredDayTimeMaintenanceConfiguration

        def initialize(@value : AWS::MediaConnect::PreferredDayTimeMaintenanceConfiguration)
        end

        include Readers
        override_variant_reader(as_preferred_day_time, AWS::MediaConnect::PreferredDayTimeMaintenanceConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::PreferredDayTimeMaintenanceConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Default maintenance configuration settings.
      class Default
        getter value : AWS::MediaConnect::DefaultMaintenanceConfiguration

        def initialize(@value : AWS::MediaConnect::DefaultMaintenanceConfiguration)
        end

        include Readers
        override_variant_reader(as_default, AWS::MediaConnect::DefaultMaintenanceConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::DefaultMaintenanceConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PreferredDayTime | Variants::Default | Unknown

    define_variant_factories(
      {preferred_day_time, PreferredDayTime, AWS::MediaConnect::PreferredDayTimeMaintenanceConfiguration},
      {default, Default, AWS::MediaConnect::DefaultMaintenanceConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "preferredDayTime" then Variants::PreferredDayTime.new(pull)
                 when "default"          then Variants::Default.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MaintenanceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MaintenanceConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::PreferredDayTime then "preferredDayTime"
              in Variants::Default          then "default"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::MaintenanceConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::MaintenanceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::MaintenanceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::MaintenanceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::MaintenanceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::MaintenanceDay, MaintenanceDay,
    {Monday, "Monday", ""},
    {Tuesday, "Tuesday", ""},
    {Wednesday, "Wednesday", ""},
    {Thursday, "Thursday", ""},
    {Friday, "Friday", ""},
    {Saturday, "Saturday", ""},
    {Sunday, "Sunday", ""},
  )

  # The details of the maintenance schedule.
  module MaintenanceSchedule
    module Readers
      define_variant_readers(
        {as_window, Variants::Window, AWS::MediaConnect::WindowMaintenanceSchedule},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Window
        getter value : AWS::MediaConnect::WindowMaintenanceSchedule

        def initialize(@value : AWS::MediaConnect::WindowMaintenanceSchedule)
        end

        include Readers
        override_variant_reader(as_window, AWS::MediaConnect::WindowMaintenanceSchedule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::WindowMaintenanceSchedule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Window | Unknown

    define_variant_factories(
      {window, Window, AWS::MediaConnect::WindowMaintenanceSchedule},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "window" then Variants::Window.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MaintenanceSchedule",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MaintenanceSchedule",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Window then "window"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::MaintenanceSchedule::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::MaintenanceSchedule.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::MaintenanceSchedule.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::MaintenanceSchedule.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::MaintenanceSchedule.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::MaintenanceScheduleType, MaintenanceScheduleType,
    {Window, "WINDOW", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::MaintenanceType, MaintenanceType,
    {PreferredDayTime, "PREFERRED_DAY_TIME", ""},
    {Default, "DEFAULT", ""},
  )

  # The manual RTMP naming configuration, where you specify the application
  # and stream names.
  class ManualRtmpPushNamingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the RTMP application. Together with the stream name, the
    # application name forms the RTMP URL path, in the pattern
    # `rtmp://ingestAddress/applicationName/streamName`.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # The name of the RTMP stream. The stream name forms the final segment
    # of the RTMP URL path.
    member stream_name : ::String, "streamName", required: true

    define_shape_methods
  end

  # Configuration settings for connecting a router input to a flow output.
  #
  # To connect the router input to the flow output, provide both `flowArn`
  # and `flowOutputArn`. To disconnect it, call the update operation and
  # omit both fields while keeping this configuration object.
  #
  # **Note:**
  #
  # You can't change `sourceTransitDecryption` while the router input is
  # connected to a flow output. To change it, first disconnect the router
  # input, then update the decryption.
  class MediaConnectFlowRouterInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The decryption configuration for the flow source when connected to
    # this router input.
    member source_transit_decryption : AWS::MediaConnect::FlowTransitEncryption, "sourceTransitDecryption", required: true

    # The ARN of the flow to connect to.
    member flow_arn : ::String, "flowArn"

    # The ARN of the flow output to connect to this router input.
    member flow_output_arn : ::String, "flowOutputArn"

    define_shape_methods
  end

  # Configuration details for a MediaConnect flow when used as a router
  # input source.
  class MediaConnectFlowRouterInputStreamDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Configuration settings for connecting a router output to a MediaConnect
  # flow source.
  #
  # To connect the router output to the flow source, provide both `flowArn`
  # and `flowSourceArn`. To disconnect it, call the update operation and
  # omit both fields while keeping this configuration object.
  #
  # **Note:**
  #
  # You can't change `destinationTransitEncryption` while the router output
  # is connected to a flow source. To change it, first disconnect the router
  # output, then update the encryption.
  class MediaConnectFlowRouterOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The encryption configuration for the flow destination when connected
    # to this router output.
    member destination_transit_encryption : AWS::MediaConnect::FlowTransitEncryption, "destinationTransitEncryption", required: true

    # The ARN of the flow to connect to this router output.
    member flow_arn : ::String, "flowArn"

    # The ARN of the flow source to connect to this router output.
    member flow_source_arn : ::String, "flowSourceArn"

    define_shape_methods
  end

  # Configuration details for a MediaConnect flow when used as a router
  # output destination.
  class MediaConnectFlowRouterOutputStreamDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::MediaLiveChannelPipelineId, MediaLiveChannelPipelineId,
    {Pipeline0, "PIPELINE_0", ""},
    {Pipeline1, "PIPELINE_1", ""},
  )

  # Configuration settings for connecting a router input to a MediaLive
  # channel output.
  #
  # To connect the router input to the MediaLive channel output, provide all
  # three of `mediaLiveChannelArn`, `mediaLivePipelineId`, and
  # `mediaLiveChannelOutputName`. To disconnect it, call the update
  # operation and omit all three fields while keeping this configuration
  # object.
  #
  # **Note:**
  #
  # You can't change `sourceTransitDecryption` while the router input is
  # connected to a MediaLive channel output. To change it, first disconnect
  # the router input, then update the decryption.
  class MediaLiveChannelRouterInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member source_transit_decryption : AWS::MediaConnect::MediaLiveTransitEncryption, "sourceTransitDecryption", required: true

    # The ARN of the MediaLive channel to connect to this router input.
    member media_live_channel_arn : ::String, "mediaLiveChannelArn"

    # The index of the MediaLive pipeline to connect to this router input.
    member media_live_pipeline_id : (AWS::MediaConnect::MediaLiveChannelPipelineId | ::String), "mediaLivePipelineId", converter: AWS::MediaConnect::Converters::MediaLiveChannelPipelineId

    # The name of the MediaLive channel output to connect to this router
    # input.
    member media_live_channel_output_name : ::String, "mediaLiveChannelOutputName"

    define_shape_methods
  end

  # Configuration details for a MediaLive channel when used as a router
  # input source.
  class MediaLiveChannelRouterInputStreamDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::MediaLiveInputPipelineId, MediaLiveInputPipelineId,
    {Pipeline0, "PIPELINE_0", ""},
    {Pipeline1, "PIPELINE_1", ""},
  )

  # Configuration settings for connecting a router output to a MediaLive
  # input.
  #
  # To connect the router output to the MediaLive input, provide both
  # `mediaLiveInputArn` and `mediaLivePipelineId`. To disconnect it, call
  # the update operation and omit both fields while keeping this
  # configuration object.
  #
  # **Note:**
  #
  # You can't change `destinationTransitEncryption` while the router output
  # is connected to a MediaLive input. To change it, first disconnect the
  # router output, then update the encryption.
  class MediaLiveInputRouterOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The encryption configuration for the MediaLive input when connected to
    # this router output.
    member destination_transit_encryption : AWS::MediaConnect::MediaLiveTransitEncryption, "destinationTransitEncryption", required: true

    # The ARN of the MediaLive input to connect to this router output.
    member media_live_input_arn : ::String, "mediaLiveInputArn"

    # The index of the MediaLive pipeline to connect to this router output.
    member media_live_pipeline_id : (AWS::MediaConnect::MediaLiveInputPipelineId | ::String), "mediaLivePipelineId", converter: AWS::MediaConnect::Converters::MediaLiveInputPipelineId

    define_shape_methods
  end

  # Configuration details for a MediaLive input when used as a router output
  # destination.
  class MediaLiveInputRouterOutputStreamDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The encryption configuration that defines how content is encrypted
  # during transit between MediaConnect Router and MediaLive. This
  # configuration determines whether encryption keys are automatically
  # managed by the service or manually managed through Secrets Manager.
  class MediaLiveTransitEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration details for the MediaLive encryption key.
    member encryption_key_configuration : AWS::MediaConnect::MediaLiveTransitEncryptionKeyConfiguration::Type, "encryptionKeyConfiguration", converter: AWS::MediaConnect::MediaLiveTransitEncryptionKeyConfiguration, required: true

    # The type of encryption key to use for MediaLive transit encryption.
    member encryption_key_type : (AWS::MediaConnect::MediaLiveTransitEncryptionKeyType | ::String), "encryptionKeyType", converter: AWS::MediaConnect::Converters::MediaLiveTransitEncryptionKeyType

    define_shape_methods
  end

  # Configuration settings for the MediaLive transit encryption key.
  module MediaLiveTransitEncryptionKeyConfiguration
    module Readers
      define_variant_readers(
        {as_secrets_manager, Variants::SecretsManager, AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration},
        {as_automatic, Variants::Automatic, AWS::MediaConnect::AutomaticEncryptionKeyConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class SecretsManager
        getter value : AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration

        def initialize(@value : AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration)
        end

        include Readers
        override_variant_reader(as_secrets_manager, AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Automatic
        getter value : AWS::MediaConnect::AutomaticEncryptionKeyConfiguration

        def initialize(@value : AWS::MediaConnect::AutomaticEncryptionKeyConfiguration)
        end

        include Readers
        override_variant_reader(as_automatic, AWS::MediaConnect::AutomaticEncryptionKeyConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::AutomaticEncryptionKeyConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SecretsManager | Variants::Automatic | Unknown

    define_variant_factories(
      {secrets_manager, SecretsManager, AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration},
      {automatic, Automatic, AWS::MediaConnect::AutomaticEncryptionKeyConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "secretsManager" then Variants::SecretsManager.new(pull)
                 when "automatic"      then Variants::Automatic.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MediaLiveTransitEncryptionKeyConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MediaLiveTransitEncryptionKeyConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::SecretsManager then "secretsManager"
              in Variants::Automatic      then "automatic"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::MediaLiveTransitEncryptionKeyConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::MediaLiveTransitEncryptionKeyConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::MediaLiveTransitEncryptionKeyConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::MediaLiveTransitEncryptionKeyConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::MediaLiveTransitEncryptionKeyConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::MediaLiveTransitEncryptionKeyType, MediaLiveTransitEncryptionKeyType,
    {SecretsManager, "SECRETS_MANAGER", ""},
    {Automatic, "AUTOMATIC", ""},
  )

  # A media stream represents one component of your content, such as video,
  # audio, or ancillary data. After you add a media stream to your flow, you
  # can associate it with sources and outputs that use the ST 2110 JPEG XS
  # or CDI protocol.
  class MediaStream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Attributes that are related to the media stream.
    member attributes : AWS::MediaConnect::MediaStreamAttributes, "attributes"

    # The sample rate for the stream. This value is measured in Hz.
    member clock_rate : ::Int32, "clockRate"

    # A description that can help you quickly identify what your media
    # stream is used for.
    member description : ::String, "description"

    # **Required.**
    # The format type number (sometimes referred to as RTP payload type) of
    # the media stream. MediaConnect assigns this value to the media stream.
    # For ST 2110 JPEG XS outputs, you need to provide this value to the
    # receiver.
    member fmt : ::Int32, "fmt", required: true

    # **Required.**
    # A unique identifier for the media stream.
    member media_stream_id : ::Int32, "mediaStreamId", required: true

    # **Required.**
    # A name that helps you distinguish one media stream from another.
    member media_stream_name : ::String, "mediaStreamName", required: true

    # **Required.**
    # The type of media stream.
    member media_stream_type : (AWS::MediaConnect::MediaStreamType | ::String), "mediaStreamType", converter: AWS::MediaConnect::Converters::MediaStreamType, required: true

    # The resolution of the video.
    member video_format : ::String, "videoFormat"

    define_shape_methods
  end

  # Attributes that are related to the media stream.
  class MediaStreamAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The settings that you want to use to define the media stream.
    member fmtp : AWS::MediaConnect::Fmtp, "fmtp", required: true

    # The audio language, in a format that is recognized by the receiver.
    member lang : ::String, "lang"

    define_shape_methods
  end

  # Attributes that are related to the media stream.
  class MediaStreamAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The settings that you want to use to define the media stream.
    member fmtp : AWS::MediaConnect::FmtpRequest, "fmtp"

    # The audio language, in a format that is recognized by the receiver.
    member lang : ::String, "lang"

    define_shape_methods
  end

  # The media stream that is associated with the output, and the parameters
  # for that association.
  class MediaStreamOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The transport parameters that are associated with each outbound media
    # stream.
    member destination_configurations : ::Array(AWS::MediaConnect::DestinationConfiguration), "destinationConfigurations"

    # **Required.**
    # The format that was used to encode the data. For ancillary data
    # streams, set the encoding name to smpte291. For audio streams, set the
    # encoding name to pcm. For video, 2110 streams, set the encoding name
    # to raw. For video, JPEG XS streams, set the encoding name to jxsv.
    member encoding_name : (AWS::MediaConnect::EncodingName | ::String), "encodingName", converter: AWS::MediaConnect::Converters::EncodingName, required: true

    # A collection of parameters that determine how MediaConnect will
    # convert the content. These fields only apply to outputs on flows that
    # have a CDI source.
    member encoding_parameters : AWS::MediaConnect::EncodingParameters, "encodingParameters"

    # **Required.**
    # The name of the media stream.
    member media_stream_name : ::String, "mediaStreamName", required: true

    define_shape_methods
  end

  # The media stream that you want to associate with the output, and the
  # parameters for that association.
  class MediaStreamOutputConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The media streams that you want to associate with the output.
    member destination_configurations : ::Array(AWS::MediaConnect::DestinationConfigurationRequest), "destinationConfigurations"

    # **Required.**
    # The format that will be used to encode the data. For ancillary data
    # streams, set the encoding name to smpte291. For audio streams, set the
    # encoding name to pcm. For video, 2110 streams, set the encoding name
    # to raw. For video, JPEG XS streams, set the encoding name to jxsv.
    member encoding_name : (AWS::MediaConnect::EncodingName | ::String), "encodingName", converter: AWS::MediaConnect::Converters::EncodingName, required: true

    # A collection of parameters that determine how MediaConnect will
    # convert the content. These fields only apply to outputs on flows that
    # have a CDI source.
    member encoding_parameters : AWS::MediaConnect::EncodingParametersRequest, "encodingParameters"

    # **Required.**
    # The name of the media stream that is associated with the output.
    member media_stream_name : ::String, "mediaStreamName", required: true

    define_shape_methods
  end

  # The media stream that is associated with the source, and the parameters
  # for that association.
  class MediaStreamSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format that was used to encode the data. For ancillary data
    # streams, set the encoding name to smpte291. For audio streams, set the
    # encoding name to pcm. For video, 2110 streams, set the encoding name
    # to raw. For video, JPEG XS streams, set the encoding name to jxsv.
    member encoding_name : (AWS::MediaConnect::EncodingName | ::String), "encodingName", converter: AWS::MediaConnect::Converters::EncodingName, required: true

    # The media streams that you want to associate with the source.
    member input_configurations : ::Array(AWS::MediaConnect::InputConfiguration), "inputConfigurations"

    # **Required.**
    # A name that helps you distinguish one media stream from another.
    member media_stream_name : ::String, "mediaStreamName", required: true

    define_shape_methods
  end

  # The media stream that you want to associate with the source, and the
  # parameters for that association.
  class MediaStreamSourceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The format that was used to encode the data. For ancillary data
    # streams, set the encoding name to smpte291. For audio streams, set the
    # encoding name to pcm. For video, 2110 streams, set the encoding name
    # to raw. For video, JPEG XS streams, set the encoding name to jxsv.
    member encoding_name : (AWS::MediaConnect::EncodingName | ::String), "encodingName", converter: AWS::MediaConnect::Converters::EncodingName, required: true

    # The media streams that you want to associate with the source.
    member input_configurations : ::Array(AWS::MediaConnect::InputConfigurationRequest), "inputConfigurations"

    # **Required.**
    # The name of the media stream.
    member media_stream_name : ::String, "mediaStreamName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::MediaStreamType, MediaStreamType,
    {Video, "video", ""},
    {Audio, "audio", ""},
    {AncillaryData, "ancillary-data", ""},
  )

  # Configuration settings for a merge router input that combines two input
  # sources.
  class MergeRouterInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the network interface to use for this merge router input.
    member network_interface_arn : ::String, "networkInterfaceArn", required: true

    # **Required.**
    # A list of exactly two protocol configurations for the merge input
    # sources. Both must use the same protocol type.
    member protocol_configurations : ::Array(AWS::MediaConnect::MergeRouterInputProtocolConfiguration::Type), "protocolConfigurations", converter: AWS::MediaConnect::MergeRouterInputProtocolConfiguration::JSONArrayConverter, required: true

    # **Required.**
    # The time window in milliseconds for merging the two input sources.
    member merge_recovery_window_milliseconds : ::Int64, "mergeRecoveryWindowMilliseconds", required: true

    define_shape_methods
  end

  # Configuration details for an indexed stream in a merge router input
  # setup.
  class MergeRouterInputIndexedStreamDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The index number (0 or 1) assigned to this source in the merge
    # configuration.
    member source_index : ::Int32, "sourceIndex", required: true

    # The IP address of the source for this indexed stream in the merge
    # setup.
    member source_ip_address : ::String, "sourceIpAddress"

    define_shape_methods
  end

  # Protocol configuration settings for merge router inputs.
  module MergeRouterInputProtocolConfiguration
    module Readers
      define_variant_readers(
        {as_rtp, Variants::Rtp, AWS::MediaConnect::RtpRouterInputConfiguration},
        {as_rist, Variants::Rist, AWS::MediaConnect::RistRouterInputConfiguration},
        {as_srt_listener, Variants::SrtListener, AWS::MediaConnect::SrtListenerRouterInputConfiguration},
        {as_srt_caller, Variants::SrtCaller, AWS::MediaConnect::SrtCallerRouterInputConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Rtp
        getter value : AWS::MediaConnect::RtpRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::RtpRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_rtp, AWS::MediaConnect::RtpRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RtpRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Rist
        getter value : AWS::MediaConnect::RistRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::RistRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_rist, AWS::MediaConnect::RistRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RistRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class SrtListener
        getter value : AWS::MediaConnect::SrtListenerRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::SrtListenerRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_srt_listener, AWS::MediaConnect::SrtListenerRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SrtListenerRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class SrtCaller
        getter value : AWS::MediaConnect::SrtCallerRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::SrtCallerRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_srt_caller, AWS::MediaConnect::SrtCallerRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SrtCallerRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Rtp | Variants::Rist | Variants::SrtListener | Variants::SrtCaller | Unknown

    define_variant_factories(
      {rtp, Rtp, AWS::MediaConnect::RtpRouterInputConfiguration},
      {rist, Rist, AWS::MediaConnect::RistRouterInputConfiguration},
      {srt_listener, SrtListener, AWS::MediaConnect::SrtListenerRouterInputConfiguration},
      {srt_caller, SrtCaller, AWS::MediaConnect::SrtCallerRouterInputConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "rtp"         then Variants::Rtp.new(pull)
                 when "rist"        then Variants::Rist.new(pull)
                 when "srtListener" then Variants::SrtListener.new(pull)
                 when "srtCaller"   then Variants::SrtCaller.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MergeRouterInputProtocolConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MergeRouterInputProtocolConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Rtp         then "rtp"
              in Variants::Rist        then "rist"
              in Variants::SrtListener then "srtListener"
              in Variants::SrtCaller   then "srtCaller"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::MergeRouterInputProtocolConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::MergeRouterInputProtocolConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::MergeRouterInputProtocolConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::MergeRouterInputProtocolConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::MergeRouterInputProtocolConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration details for a merge router input that combines two input
  # sources.
  class MergeRouterInputStreamDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configuration details for the first source (index 0) in the merge
    # setup.
    member source_index_zero_stream_details : AWS::MediaConnect::MergeRouterInputIndexedStreamDetails, "sourceIndexZeroStreamDetails", required: true

    # **Required.**
    # Configuration details for the second source (index 1) in the merge
    # setup.
    member source_index_one_stream_details : AWS::MediaConnect::MergeRouterInputIndexedStreamDetails, "sourceIndexOneStreamDetails", required: true

    define_shape_methods
  end

  # The details of an error message.
  class MessageDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : ::String, "code", required: true

    # **Required.**
    # The specific error message that MediaConnect returns to help you
    # understand the reason that the request did not succeed.
    member message : ::String, "message", required: true

    # The name of the resource.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # Messages that provide the state of the flow.
  class Messages
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of errors that might have been generated from processes on this
    # flow.
    member errors : ::Array(::String), "errors", required: true

    define_shape_methods
  end

  # The settings for source monitoring.
  class MonitoringConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether thumbnails are enabled or disabled.
    member thumbnail_state : (AWS::MediaConnect::ThumbnailState | ::String), "thumbnailState", converter: AWS::MediaConnect::Converters::ThumbnailState

    # Contains the settings for audio stream metrics monitoring.
    member audio_monitoring_settings : ::Array(AWS::MediaConnect::AudioMonitoringSetting), "audioMonitoringSettings"

    # Indicates whether content quality analysis is enabled or disabled.
    member content_quality_analysis_state : (AWS::MediaConnect::ContentQualityAnalysisState | ::String), "contentQualityAnalysisState", converter: AWS::MediaConnect::Converters::ContentQualityAnalysisState

    # Contains the settings for video stream metrics monitoring.
    member video_monitoring_settings : ::Array(AWS::MediaConnect::VideoMonitoringSetting), "videoMonitoringSettings"

    define_shape_methods
  end

  # The settings related to the multicast source.
  class MulticastSourceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IP address of the source for source-specific multicast (SSM).
    member multicast_source_ip : ::String, "multicastSourceIp"

    define_shape_methods
  end

  # Specifies the configuration settings for NDI sources and outputs.
  class NdiConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A setting that controls whether NDI® sources or outputs can be used
    # in the flow.
    #
    # The default value is `DISABLED`. This value must be set as `ENABLED`
    # for your flow to support NDI sources or outputs.
    member ndi_state : (AWS::MediaConnect::NdiState | ::String), "ndiState", converter: AWS::MediaConnect::Converters::NdiState

    # A prefix for the names of the NDI sources that the flow creates. If a
    # custom name isn't specified, MediaConnect generates a unique
    # 12-character ID as the prefix.
    member machine_name : ::String, "machineName"

    # A list of up to three NDI discovery server configurations. While not
    # required by the API, this configuration is necessary for NDI
    # functionality to work properly.
    member ndi_discovery_servers : ::Array(AWS::MediaConnect::NdiDiscoveryServerConfig), "ndiDiscoveryServers"

    define_shape_methods
  end

  # Specifies the configuration settings for individual NDI® discovery
  # servers. A maximum of 3 servers is allowed.
  class NdiDiscoveryServerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique network address of the NDI discovery server.
    member discovery_server_address : ::String, "discoveryServerAddress", required: true

    # The port for the NDI discovery server. Defaults to 5959 if a custom
    # port isn't specified.
    member discovery_server_port : ::Int32, "discoveryServerPort"

    # **Required.**
    # The identifier for the Virtual Private Cloud (VPC) network interface
    # used by the flow.
    member vpc_interface_adapter : ::String, "vpcInterfaceAdapter", required: true

    define_shape_methods
  end

  # Metadata about the audio and video media that is part of the NDI®
  # source content. This includes details about the individual media
  # streams.
  class NdiMediaInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the individual media streams that make up the NDI source.
    # This includes details about each stream's codec, resolution, frame
    # rate, audio channels, and other parameters.
    member streams : ::Array(AWS::MediaConnect::NdiMediaStreamInfo), "streams", required: true

    define_shape_methods
  end

  # Detailed information about a single media stream that is part of an
  # NDI® source. This includes details about the stream type, codec,
  # resolution, frame rate, audio channels, and sample rate.
  class NdiMediaStreamInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of media stream (for example, `Video` or `Audio`).
    member stream_type : ::String, "streamType", required: true

    # **Required.**
    # The codec used for the media stream. For NDI sources, use `speed-hq`.
    member codec : ::String, "codec", required: true

    # **Required.**
    # A unique identifier for the media stream.
    member stream_id : ::Int32, "streamId", required: true

    # The method used to display video frames. Used when the `streamType` is
    # `Video`.
    member scan_mode : (AWS::MediaConnect::ScanMode | ::String), "scanMode", converter: AWS::MediaConnect::Converters::ScanMode

    # The color signaling of the video stream. Used when the `streamType` is
    # `Video`.
    member color : AWS::MediaConnect::ColorInformation, "color"

    # The width and height dimensions of the video frame in pixels. Used
    # when the `streamType` is `Video`.
    member frame_resolution : AWS::MediaConnect::FrameResolution, "frameResolution"

    # The number of video frames displayed per second. Used when the
    # `streamType` is `Video`.
    member frame_rate : ::String, "frameRate"

    # The number of audio channels in the stream. Used when the `streamType`
    # is `Audio`.
    member channels : ::Int32, "channels"

    # The number of audio samples captured per second, measured in kilohertz
    # (kHz). Used when the `streamType` is `Audio`.
    member sample_rate : ::Int32, "sampleRate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::NdiOutputTimecodeSource, NdiOutputTimecodeSource,
    {EmbeddedTimecode, "EMBEDDED_TIMECODE", ""},
    {UtcSystemTime, "UTC_SYSTEM_TIME", ""},
  )

  # Information about a single NDI® sender, including its name.
  class NdiSourceInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the upstream NDI sender.
    member source_name : ::String, "sourceName", required: true

    define_shape_methods
  end

  # Comprehensive information about the NDI® source that's associated with
  # a flow. This includes the currently active NDI source, a list of all
  # discovered NDI senders, metadata about the media streams, and any
  # relevant status messages.
  class NdiSourceMetadataInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The connected NDI sender that's currently sending source content to
    # the flow's NDI source.
    member active_source : AWS::MediaConnect::NdiSourceInfo, "activeSource"

    # **Required.**
    # A list of the available upstream NDI senders aggregated from all of
    # your configured discovery servers.
    member discovered_sources : ::Array(AWS::MediaConnect::NdiSourceInfo), "discoveredSources", required: true

    # **Required.**
    # Detailed information about the media streams (video, audio, and so on)
    # that are part of the active NDI source.
    member media_info : AWS::MediaConnect::NdiMediaInfo, "mediaInfo", required: true

    # **Required.**
    # Any status messages or error codes related to the NDI source and its
    # metadata.
    member messages : ::Array(AWS::MediaConnect::MessageDetail), "messages", required: true

    define_shape_methods
  end

  # The settings for the NDI® source. This includes the exact name of the
  # upstream NDI sender that you want to connect to your source.
  #
  # **Note:**
  #
  # When you update the NDI source, include only the members you want to
  # change. MediaConnect leaves the members that you don't specify
  # unchanged.
  class NdiSourceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The exact name of an existing NDI sender that's registered with your
    # discovery server. If included, the format of this name must be
    # `MACHINENAME (ProgramName)`.
    member source_name : ::String, "sourceName"

    # The audio reference level of the NDI sender, in decibels relative to
    # full scale (dBFS). Common values are `-20` (NDI and SMPTE) and `-18`
    # (EBU). If you don't specify this field, MediaConnect uses `-20`.
    member audio_reference_level : ::Int32, "audioReferenceLevel"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::NdiState, NdiState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::NetworkInterfaceType, NetworkInterfaceType,
    {Ena, "ena", ""},
    {Efa, "efa", ""},
  )

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # One or more of the resources in the request does not exist in the
  # system.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A savings plan that reserves a certain amount of outbound bandwidth
  # usage at a discounted rate each month over a period of time.
  class Offering
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of currency that is used for billing. The currencyCode used
    # for all reservations is US dollars.
    member currency_code : ::String, "currencyCode", required: true

    # **Required.**
    # The length of time that your reservation would be active.
    member duration : ::Int32, "duration", required: true

    # **Required.**
    # The unit of measurement for the duration of the offering.
    member duration_units : (AWS::MediaConnect::DurationUnits | ::String), "durationUnits", converter: AWS::MediaConnect::Converters::DurationUnits, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that MediaConnect assigns to the
    # offering.
    member offering_arn : ::String, "offeringArn", required: true

    # **Required.**
    # A description of the offering.
    member offering_description : ::String, "offeringDescription", required: true

    # **Required.**
    # The cost of a single unit. This value, in combination with priceUnits,
    # makes up the rate.
    member price_per_unit : ::String, "pricePerUnit", required: true

    # **Required.**
    # The unit of measurement that is used for billing. This value, in
    # combination with pricePerUnit, makes up the rate.
    member price_units : (AWS::MediaConnect::PriceUnits | ::String), "priceUnits", converter: AWS::MediaConnect::Converters::PriceUnits, required: true

    # **Required.**
    # A definition of the amount of outbound bandwidth that you would be
    # reserving if you purchase the offering.
    member resource_specification : AWS::MediaConnect::ResourceSpecification, "resourceSpecification", required: true

    define_shape_methods
  end

  # The settings for an output.
  class Output
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Percentage from 0-100 of the data transfer cost to be billed to the
    # subscriber.
    member data_transfer_subscriber_fee_percent : ::Int32, "dataTransferSubscriberFeePercent"

    # A description of the output.
    member description : ::String, "description"

    # The address where you want to send the output.
    member destination : ::String, "destination"

    # The type of key used for the encryption. If no keyType is provided,
    # the service will use the default setting (static-key).
    member encryption : AWS::MediaConnect::Encryption, "encryption"

    # The ARN of the entitlement on the originator''s flow. This value is
    # relevant only on entitled flows.
    member entitlement_arn : ::String, "entitlementArn"

    # The IP address that the receiver requires in order to establish a
    # connection with the flow. For public networking, the ListenerAddress
    # is represented by the elastic IP address of the flow. For private
    # networking, the ListenerAddress is represented by the elastic network
    # interface IP address of the VPC. This field applies only to outputs
    # that use the Zixi pull or SRT listener protocol.
    member listener_address : ::String, "listenerAddress"

    # The input ARN of the MediaLive channel. This parameter is relevant
    # only for outputs that were added by creating a MediaLive input.
    member media_live_input_arn : ::String, "mediaLiveInputArn"

    # The configuration for each media stream that is associated with the
    # output.
    member media_stream_output_configurations : ::Array(AWS::MediaConnect::MediaStreamOutputConfiguration), "mediaStreamOutputConfigurations"

    # **Required.**
    # The name of the output. This value must be unique within the current
    # flow.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the output.
    member output_arn : ::String, "outputArn", required: true

    # The port to use when content is distributed to this output.
    member port : ::Int32, "port"

    # Attributes related to the transport stream that are used in the
    # output.
    member transport : AWS::MediaConnect::Transport, "transport"

    # The name of the VPC interface attachment to use for this output.
    member vpc_interface_attachment : AWS::MediaConnect::VpcInterfaceAttachment, "vpcInterfaceAttachment"

    # The ARN of the bridge added to this output.
    member bridge_arn : ::String, "bridgeArn"

    # The bridge output ports currently in use.
    member bridge_ports : ::Array(::Int32), "bridgePorts"

    # An indication of whether the output is transmitting data or not.
    member output_status : (AWS::MediaConnect::OutputStatus | ::String), "outputStatus", converter: AWS::MediaConnect::Converters::OutputStatus

    # The IP address of the device that is currently receiving content from
    # this output.
    #
    # **Note:**
    #
    # - For outputs that use protocols where you specify the destination
    #   (such as SRT Caller or Zixi Push), this value matches the configured
    #   destination address.
    # - For outputs that use listener protocols (such as SRT Listener), this
    #   value shows the address of the connected receiver.
    # - Peer IP addresses aren't available for entitlements, managed
    #   MediaLive outputs, NDI® sources and outputs, and CDI/ST2110
    #   outputs.
    # - The peer IP address might not be visible for flows that haven't been
    #   started yet, or flows that were started before May 2025. In these
    #   cases, restart your flow to see the peer IP address.
    member peer_ip_address : ::String, "peerIpAddress"

    # Indicates if router integration is enabled or disabled on the flow
    # output.
    member router_integration_state : (AWS::MediaConnect::State | ::String), "routerIntegrationState", converter: AWS::MediaConnect::Converters::State

    # The encryption configuration for the output when router integration is
    # enabled.
    member router_integration_transit_encryption : AWS::MediaConnect::FlowTransitEncryption, "routerIntegrationTransitEncryption"

    # The ARN of the router input that's connected to this flow output.
    member connected_router_input_arn : ::String, "connectedRouterInputArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::OutputStatus, OutputStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The cross-account sharing details for an endpoint that this account owns
  # and shares with other accounts.
  class OwnedResourceShareDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sharing state of the endpoint. Valid values include the following:
    #
    # - `SHARED` – The endpoint is shared with one or more accounts.
    # - `UNSHARED` – The endpoint is not shared with other accounts.
    member share_state : (AWS::MediaConnect::ResourceShareState | ::String), "shareState", converter: AWS::MediaConnect::Converters::ResourceShareState, required: true

    define_shape_methods
  end

  # The configuration that passes through the value from the source. This
  # type does not require any additional settings.
  class Passthrough
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # A rule that selects elementary streams and specifies the action to apply
  # to them.
  class PidMapRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An expression that selects the elementary streams that this rule
    # applies to.
    member match_expression : ::String, "matchExpression", required: true

    # **Required.**
    # The action to apply to the elementary streams that match this rule.
    member action : ::String, "action", required: true

    define_shape_methods
  end

  # Configuration for preferred day and time maintenance settings.
  class PreferredDayTimeMaintenanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The preferred day for maintenance operations.
    member day : (AWS::MediaConnect::Day | ::String), "day", converter: AWS::MediaConnect::Converters::Day, required: true

    # **Required.**
    # The preferred time for maintenance operations.
    member time : ::String, "time", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::PriceUnits, PriceUnits,
    {Hourly, "HOURLY", ""},
  )

  # The configuration settings for the Program Clock Reference (PCR) Packet ID
  # (PID).
  module ProgramClockReferencePidConfiguration
    module Readers
      define_variant_readers(
        {as_passthrough, Variants::Passthrough, AWS::MediaConnect::Passthrough},
        {as_set, Variants::Set_, ::Int32},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The PCR PID configuration that passes through the PCR PID from the
      # source.
      class Passthrough
        getter value : AWS::MediaConnect::Passthrough

        def initialize(@value : AWS::MediaConnect::Passthrough)
        end

        include Readers
        override_variant_reader(as_passthrough, AWS::MediaConnect::Passthrough)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::Passthrough.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The PCR PID to use for the router output. MediaConnect applies this
      # value only when the PCR is carried on its own PID. If the PCR is
      # carried on an elementary stream, this value has no effect. If you also
      # set the PMT PID, the two values must be different.
      class Set_
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_set, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Passthrough | Variants::Set_ | Unknown

    define_variant_factories(
      {passthrough, Passthrough, AWS::MediaConnect::Passthrough},
      {set, Set_, ::Int32},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "passthrough" then Variants::Passthrough.new(pull)
                 when "set"         then Variants::Set_.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProgramClockReferencePidConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProgramClockReferencePidConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Passthrough then "passthrough"
              in Variants::Set_        then "set"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::ProgramClockReferencePidConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::ProgramClockReferencePidConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::ProgramClockReferencePidConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::ProgramClockReferencePidConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::ProgramClockReferencePidConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The configuration settings for the Program Map Table (PMT) Packet ID
  # (PID).
  module ProgramMapTablePidConfiguration
    module Readers
      define_variant_readers(
        {as_passthrough, Variants::Passthrough, AWS::MediaConnect::Passthrough},
        {as_set, Variants::Set_, ::Int32},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The PMT PID configuration that passes through the PMT PID from the
      # source.
      class Passthrough
        getter value : AWS::MediaConnect::Passthrough

        def initialize(@value : AWS::MediaConnect::Passthrough)
        end

        include Readers
        override_variant_reader(as_passthrough, AWS::MediaConnect::Passthrough)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::Passthrough.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The PMT PID to use for the router output. If you also set the PCR PID,
      # the two values must be different.
      class Set_
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_set, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Passthrough | Variants::Set_ | Unknown

    define_variant_factories(
      {passthrough, Passthrough, AWS::MediaConnect::Passthrough},
      {set, Set_, ::Int32},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "passthrough" then Variants::Passthrough.new(pull)
                 when "set"         then Variants::Set_.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProgramMapTablePidConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProgramMapTablePidConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Passthrough then "passthrough"
              in Variants::Set_        then "set"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::ProgramMapTablePidConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::ProgramMapTablePidConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::ProgramMapTablePidConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::ProgramMapTablePidConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::ProgramMapTablePidConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The configuration settings for the program number.
  module ProgramNumberConfiguration
    module Readers
      define_variant_readers(
        {as_passthrough, Variants::Passthrough, AWS::MediaConnect::Passthrough},
        {as_set, Variants::Set_, ::Int32},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The program number configuration that passes through the program
      # number from the source.
      class Passthrough
        getter value : AWS::MediaConnect::Passthrough

        def initialize(@value : AWS::MediaConnect::Passthrough)
        end

        include Readers
        override_variant_reader(as_passthrough, AWS::MediaConnect::Passthrough)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::Passthrough.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The program number to use for the router output.
      class Set_
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_set, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Passthrough | Variants::Set_ | Unknown

    define_variant_factories(
      {passthrough, Passthrough, AWS::MediaConnect::Passthrough},
      {set, Set_, ::Int32},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "passthrough" then Variants::Passthrough.new(pull)
                 when "set"         then Variants::Set_.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProgramNumberConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProgramNumberConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Passthrough then "passthrough"
              in Variants::Set_        then "set"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::ProgramNumberConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::ProgramNumberConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::ProgramNumberConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::ProgramNumberConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::ProgramNumberConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::Protocol, Protocol,
    {ZixiPush, "zixi-push", ""},
    {RtpFec, "rtp-fec", ""},
    {Rtp, "rtp", ""},
    {ZixiPull, "zixi-pull", ""},
    {Rist, "rist", ""},
    {St2110Jpegxs, "st2110-jpegxs", ""},
    {Cdi, "cdi", ""},
    {SrtListener, "srt-listener", ""},
    {SrtCaller, "srt-caller", ""},
    {FujitsuQos, "fujitsu-qos", ""},
    {Udp, "udp", ""},
    {NdiSpeedHq, "ndi-speed-hq", ""},
    {RtmpPush, "rtmp-push", ""},
  )

  # The networking configuration for a publicly accessible destination
  # endpoint, including the CIDR blocks that are allowed to connect.
  class PublicDestinationEndpointNetworkingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The rules that specify which CIDR blocks can connect to the
    # destination endpoint. You can specify up to 10 rules.
    member destination_allow_rules : ::Array(AWS::MediaConnect::PublicDestinationEndpointNetworkingConfigurationAllowRule), "destinationAllowRules", required: true

    define_shape_methods
  end

  # A rule that allows a specific CIDR block to connect to the public
  # destination endpoint.
  class PublicDestinationEndpointNetworkingConfigurationAllowRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The CIDR block that is allowed to connect to the destination endpoint,
    # in CIDR notation.
    member cidr : ::String, "cidr", required: true

    define_shape_methods
  end

  # The configuration settings for a public router network interface,
  # including the list of allowed CIDR blocks.
  class PublicRouterNetworkInterfaceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of allowed CIDR blocks for the public router network
    # interface.
    member allow_rules : ::Array(AWS::MediaConnect::PublicRouterNetworkInterfaceRule), "allowRules", required: true

    define_shape_methods
  end

  # A rule that allows a specific CIDR block to access the public router
  # network interface.
  class PublicRouterNetworkInterfaceRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The CIDR block that is allowed to access the public router network
    # interface.
    member cidr : ::String, "cidr", required: true

    define_shape_methods
  end

  # The networking configuration for a publicly accessible source endpoint,
  # including the CIDR blocks that are allowed to connect.
  class PublicSourceEndpointNetworkingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The rules that specify which CIDR blocks can connect to the source
    # endpoint. You can specify up to 10 rules.
    member source_allow_rules : ::Array(AWS::MediaConnect::PublicSourceEndpointNetworkingConfigurationAllowRule), "sourceAllowRules", required: true

    define_shape_methods
  end

  # A rule that allows a specific CIDR block to connect to the public source
  # endpoint.
  class PublicSourceEndpointNetworkingConfigurationAllowRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The CIDR block that is allowed to connect to the source endpoint, in
    # CIDR notation.
    member cidr : ::String, "cidr", required: true

    define_shape_methods
  end

  # The TLS encryption configuration for destinations that present a
  # certificate from a publicly trusted certificate authority. This type
  # does not require any additional settings.
  class PublicTlsEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class PurchaseOfferingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the offering.
    member offering_arn : ::String, "OfferingArn", ignore_serialize: true, required: true, http: {location: :label, wire: "OfferingArn"}

    # **Required.**
    # The name that you want to use for the reservation.
    member reservation_name : ::String, "reservationName", required: true

    # **Required.**
    # The date and time that you want the reservation to begin, in
    # Coordinated Universal Time (UTC).
    #
    # You can specify any date and time between 12:00am on the first day of
    # the current month to the current time on today's date, inclusive.
    # Specify the start in a 24-hour notation. Use the following format:
    # `YYYY-MM-DDTHH:mm:SSZ`, where `T` and `Z` are literal characters. For
    # example, to specify 11:30pm on March 5, 2020, enter
    # `2020-03-05T23:30:00Z`.
    member start : ::String, "start", required: true

    define_shape_methods
  end

  class PurchaseOfferingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the reservation that you just created when you
    # purchased the offering.
    member reservation : AWS::MediaConnect::Reservation, "reservation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::Range, Range,
    {Narrow, "NARROW", ""},
    {Full, "FULL", ""},
    {Fullprotect, "FULLPROTECT", ""},
  )

  class RegisterDestinationEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A description to help you identify the destination endpoint.
    member description : ::String, "description"

    # **Required.**
    # The configuration settings for the destination endpoint.
    member configuration : AWS::MediaConnect::DestinationEndpointConfiguration::Type, "configuration", converter: AWS::MediaConnect::DestinationEndpointConfiguration, required: true

    # The name of the Amazon Web Services Region in which to register the
    # destination endpoint. Defaults to the current region if not specified.
    member region_name : ::String, "regionName"

    # The tags to apply to the destination endpoint. Each tag is a key-value
    # pair.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If this token matches a previous request,
    # the service ignores the request, but does not return an error.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RegisterDestinationEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the destination endpoint that was registered.
    member destination_endpoint : AWS::MediaConnect::DestinationEndpoint, "destinationEndpoint", required: true

    define_shape_methods
  end

  class RegisterSourceEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the Amazon Web Services Region in which to register the
    # source endpoint. Defaults to the current region if not specified.
    member region_name : ::String, "regionName"

    # A description to help you identify the source endpoint.
    member description : ::String, "description"

    # **Required.**
    # The configuration settings for the source endpoint.
    member configuration : AWS::MediaConnect::SourceEndpointConfiguration::Type, "configuration", converter: AWS::MediaConnect::SourceEndpointConfiguration, required: true

    # The tags to apply to the source endpoint. Each tag is a key-value
    # pair.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If this token matches a previous request,
    # the service ignores the request, but does not return an error.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RegisterSourceEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the source endpoint that was registered.
    member source_endpoint : AWS::MediaConnect::SourceEndpoint, "sourceEndpoint", required: true

    define_shape_methods
  end

  class RemoveBridgeOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bridge that you want to update.
    member bridge_arn : ::String, "BridgeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "BridgeArn"}

    # **Required.**
    # The name of the bridge output that you want to remove.
    member output_name : ::String, "OutputName", ignore_serialize: true, required: true, http: {location: :label, wire: "OutputName"}

    define_shape_methods
  end

  class RemoveBridgeOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the bridge from which the output was removed.
    member bridge_arn : ::String, "bridgeArn"

    # The name of the bridge output that was removed.
    member output_name : ::String, "outputName"

    define_shape_methods
  end

  class RemoveBridgeSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bridge that you want to update.
    member bridge_arn : ::String, "BridgeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "BridgeArn"}

    # **Required.**
    # The name of the bridge source that you want to remove.
    member source_name : ::String, "SourceName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceName"}

    define_shape_methods
  end

  class RemoveBridgeSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the bridge from which the source was removed.
    member bridge_arn : ::String, "bridgeArn"

    # The name of the bridge source that was removed.
    member source_name : ::String, "sourceName"

    define_shape_methods
  end

  class RemoveFlowMediaStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that you want to update.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    # **Required.**
    # The name of the media stream that you want to remove.
    member media_stream_name : ::String, "MediaStreamName", ignore_serialize: true, required: true, http: {location: :label, wire: "MediaStreamName"}

    define_shape_methods
  end

  class RemoveFlowMediaStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that was updated.
    member flow_arn : ::String, "flowArn"

    # The name of the media stream that was removed.
    member media_stream_name : ::String, "mediaStreamName"

    define_shape_methods
  end

  class RemoveFlowOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that you want to remove an
    # output from.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    # **Required.**
    # The ARN of the output that you want to remove.
    member output_arn : ::String, "OutputArn", ignore_serialize: true, required: true, http: {location: :label, wire: "OutputArn"}

    define_shape_methods
  end

  class RemoveFlowOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that the output was removed from.
    member flow_arn : ::String, "flowArn"

    # The ARN of the output that was removed.
    member output_arn : ::String, "outputArn"

    define_shape_methods
  end

  class RemoveFlowSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that you want to remove a
    # source from.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    # **Required.**
    # The ARN of the source that you want to remove.
    member source_arn : ::String, "SourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceArn"}

    define_shape_methods
  end

  class RemoveFlowSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that the source was removed from.
    member flow_arn : ::String, "flowArn"

    # The ARN of the source that was removed.
    member source_arn : ::String, "sourceArn"

    define_shape_methods
  end

  class RemoveFlowVpcInterfaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that you want to remove a
    # VPC interface from.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    # **Required.**
    # The name of the VPC interface that you want to remove.
    member vpc_interface_name : ::String, "VpcInterfaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "VpcInterfaceName"}

    define_shape_methods
  end

  class RemoveFlowVpcInterfaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that is associated with the VPC interface you
    # removed.
    member flow_arn : ::String, "flowArn"

    # IDs of network interfaces associated with the removed VPC interface
    # that MediaConnect was unable to remove.
    member non_deleted_network_interface_ids : ::Array(::String), "nonDeletedNetworkInterfaceIds"

    # The name of the VPC interface that was removed.
    member vpc_interface_name : ::String, "vpcInterfaceName"

    define_shape_methods
  end

  # A pricing agreement for a discounted rate for a specific outbound
  # bandwidth that your MediaConnect account will use each month over a
  # specific time period. The discounted rate in the reservation applies to
  # outbound bandwidth for all flows from your account until your account
  # reaches the amount of bandwidth in your reservation. If you use more
  # outbound bandwidth than the agreed upon amount in a single month, the
  # overage is charged at the on-demand rate.
  class Reservation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of currency that is used for billing. The currencyCode used
    # for your reservation is US dollars.
    member currency_code : ::String, "currencyCode", required: true

    # **Required.**
    # The length of time that this reservation is active. MediaConnect
    # defines this value in the offering.
    member duration : ::Int32, "duration", required: true

    # **Required.**
    # The unit of measurement for the duration of the reservation.
    # MediaConnect defines this value in the offering.
    member duration_units : (AWS::MediaConnect::DurationUnits | ::String), "durationUnits", converter: AWS::MediaConnect::Converters::DurationUnits, required: true

    # **Required.**
    # The day and time that this reservation expires. This value is
    # calculated based on the start date and time that you set and the
    # offering's duration.
    member end_ : ::String, "end", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that MediaConnect assigns to the
    # offering.
    member offering_arn : ::String, "offeringArn", required: true

    # **Required.**
    # A description of the offering. MediaConnect defines this value in the
    # offering.
    member offering_description : ::String, "offeringDescription", required: true

    # **Required.**
    # The cost of a single unit. This value, in combination with priceUnits,
    # makes up the rate. MediaConnect defines this value in the offering.
    member price_per_unit : ::String, "pricePerUnit", required: true

    # **Required.**
    # The unit of measurement that is used for billing. This value, in
    # combination with pricePerUnit, makes up the rate. MediaConnect defines
    # this value in the offering.
    member price_units : (AWS::MediaConnect::PriceUnits | ::String), "priceUnits", converter: AWS::MediaConnect::Converters::PriceUnits, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that MediaConnect assigns to the
    # reservation when you purchase an offering.
    member reservation_arn : ::String, "reservationArn", required: true

    # **Required.**
    # The name that you assigned to the reservation when you purchased the
    # offering.
    member reservation_name : ::String, "reservationName", required: true

    # **Required.**
    # The status of your reservation.
    member reservation_state : (AWS::MediaConnect::ReservationState | ::String), "reservationState", converter: AWS::MediaConnect::Converters::ReservationState, required: true

    # **Required.**
    # A definition of the amount of outbound bandwidth that you would be
    # reserving if you purchase the offering. MediaConnect defines the
    # values that make up the resourceSpecification in the offering.
    member resource_specification : AWS::MediaConnect::ResourceSpecification, "resourceSpecification", required: true

    # **Required.**
    # The day and time that the reservation becomes active. You set this
    # value when you purchase the offering.
    member start : ::String, "start", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::ReservationState, ReservationState,
    {Active, "ACTIVE", ""},
    {Expired, "EXPIRED", ""},
    {Processing, "PROCESSING", ""},
    {Canceled, "CANCELED", ""},
  )

  # The cross-account sharing details for an endpoint. Endpoints are shared
  # through Resource Access Manager (RAM). This is a union type, so exactly
  # one of its members is set: `owned` when this account owns the endpoint and
  # shares it with other accounts, or `consumed` when this account consumes an
  # endpoint that another account shares. To change how an endpoint is shared,
  # use RAM.
  module ResourceShareDetails
    module Readers
      define_variant_readers(
        {as_owned, Variants::Owned, AWS::MediaConnect::OwnedResourceShareDetails},
        {as_consumed, Variants::Consumed, AWS::MediaConnect::ConsumedResourceShareDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The sharing details for an endpoint that this account owns and shares
      # with other accounts through RAM.
      class Owned
        getter value : AWS::MediaConnect::OwnedResourceShareDetails

        def initialize(@value : AWS::MediaConnect::OwnedResourceShareDetails)
        end

        include Readers
        override_variant_reader(as_owned, AWS::MediaConnect::OwnedResourceShareDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::OwnedResourceShareDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The sharing details for an endpoint that another account shares with
      # this account through RAM.
      class Consumed
        getter value : AWS::MediaConnect::ConsumedResourceShareDetails

        def initialize(@value : AWS::MediaConnect::ConsumedResourceShareDetails)
        end

        include Readers
        override_variant_reader(as_consumed, AWS::MediaConnect::ConsumedResourceShareDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::ConsumedResourceShareDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Owned | Variants::Consumed | Unknown

    define_variant_factories(
      {owned, Owned, AWS::MediaConnect::OwnedResourceShareDetails},
      {consumed, Consumed, AWS::MediaConnect::ConsumedResourceShareDetails},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "owned"    then Variants::Owned.new(pull)
                 when "consumed" then Variants::Consumed.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceShareDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceShareDetails",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Owned    then "owned"
              in Variants::Consumed then "consumed"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::ResourceShareDetails::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::ResourceShareDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::ResourceShareDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::ResourceShareDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::ResourceShareDetails.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::ResourceShareOwnership, ResourceShareOwnership,
    {Owned, "OWNED", ""},
    {Consumed, "CONSUMED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::ResourceShareState, ResourceShareState,
    {Shared, "SHARED", ""},
    {Unshared, "UNSHARED", ""},
  )

  # A definition of what is being billed for, including the type and amount.
  class ResourceSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of outbound bandwidth that is discounted in the offering.
    member reserved_bitrate : ::Int32, "reservedBitrate"

    # **Required.**
    # The type of resource and the unit that is being billed for.
    member resource_type : (AWS::MediaConnect::ResourceType | ::String), "resourceType", converter: AWS::MediaConnect::Converters::ResourceType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::ResourceType, ResourceType,
    {MbpsOutboundBandwidth, "Mbps_Outbound_Bandwidth", ""},
  )

  class RestartRouterInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router input that you want to
    # restart.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class RestartRouterInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the router input that was restarted.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the router input that was restarted.
    member name : ::String, "name", required: true

    # **Required.**
    # The current state of the router input after the restart operation.
    member state : (AWS::MediaConnect::RouterInputState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterInputState, required: true

    define_shape_methods
  end

  class RestartRouterOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router output that you want to
    # restart.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class RestartRouterOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the router output that was restarted.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the router output that was restarted.
    member name : ::String, "name", required: true

    # **Required.**
    # The current state of the router output after the restart operation.
    member state : (AWS::MediaConnect::RouterOutputState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterOutputState, required: true

    define_shape_methods
  end

  class RevokeFlowEntitlementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the entitlement that you want to
    # revoke.
    member entitlement_arn : ::String, "EntitlementArn", ignore_serialize: true, required: true, http: {location: :label, wire: "EntitlementArn"}

    # **Required.**
    # The flow that you want to revoke an entitlement from.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    define_shape_methods
  end

  class RevokeFlowEntitlementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the entitlement that was revoked.
    member entitlement_arn : ::String, "entitlementArn"

    # The ARN of the flow that the entitlement was revoked from.
    member flow_arn : ::String, "flowArn"

    define_shape_methods
  end

  # The configuration settings for a router input using the RIST (Reliable
  # Internet Stream Transport) protocol, including the port and recovery
  # latency.
  class RistRouterInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port number used for the RIST protocol in the router input
    # configuration.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The recovery latency in milliseconds for the RIST protocol in the
    # router input configuration.
    member recovery_latency_milliseconds : ::Int64, "recoveryLatencyMilliseconds", required: true

    define_shape_methods
  end

  # The configuration settings for a router output using the RIST (Reliable
  # Internet Stream Transport) protocol, including the destination address
  # and port.
  class RistRouterOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination IP address for the RIST protocol in the router output
    # configuration.
    member destination_address : ::String, "destinationAddress", required: true

    # **Required.**
    # The destination port number for the RIST protocol in the router output
    # configuration.
    member destination_port : ::Int32, "destinationPort", required: true

    define_shape_methods
  end

  # The configuration settings for a destination endpoint that uses the RIST
  # protocol.
  class RistStandardDestinationEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IP address on which the destination endpoint receives content.
    member destination_address : ::String, "destinationAddress", required: true

    # **Required.**
    # The port on which the destination endpoint receives content. The valid
    # range is 1024 to 65531.
    member destination_ingest_port : ::Int32, "destinationIngestPort", required: true

    define_shape_methods
  end

  # The configuration settings for a source endpoint that uses the RIST
  # protocol.
  class RistStandardSourceEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port on the destination that receives the content. The valid range
    # is 3000 to 30000.
    member destination_ingest_port : ::Int32, "destinationIngestPort", required: true

    # **Required.**
    # The amount of time, in milliseconds, that the source endpoint allows
    # for recovering lost packets. The valid range is 10 to 10000.
    member recovery_latency_milliseconds : ::Int64, "recoveryLatencyMilliseconds", required: true

    define_shape_methods
  end

  # The content quality analysis configuration for the router input.
  #
  # **Important:**
  #
  # The content quality analysis feature only monitors the first video stream
  # and the first audio stream it encounters within the router input source.
  module RouterContentQualityAnalysisConfiguration
    module Readers
      define_variant_readers(
        {as_content_level, Variants::ContentLevel, AWS::MediaConnect::ContentQualityAnalysisFeatureConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The content quality analysis configuration.
      class ContentLevel
        getter value : AWS::MediaConnect::ContentQualityAnalysisFeatureConfiguration

        def initialize(@value : AWS::MediaConnect::ContentQualityAnalysisFeatureConfiguration)
        end

        include Readers
        override_variant_reader(as_content_level, AWS::MediaConnect::ContentQualityAnalysisFeatureConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::ContentQualityAnalysisFeatureConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ContentLevel | Unknown

    define_variant_factories(
      {content_level, ContentLevel, AWS::MediaConnect::ContentQualityAnalysisFeatureConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "contentLevel" then Variants::ContentLevel.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RouterContentQualityAnalysisConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RouterContentQualityAnalysisConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::ContentLevel then "contentLevel"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::RouterContentQualityAnalysisConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::RouterContentQualityAnalysisConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::RouterContentQualityAnalysisConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::RouterContentQualityAnalysisConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::RouterContentQualityAnalysisConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RouterContentQualityAnalysisType, RouterContentQualityAnalysisType,
    {ContentLevel, "CONTENT_LEVEL", ""},
  )

  # A router input in AWS Elemental MediaConnect. A router input is a source
  # of media content that can be routed to one or more router outputs.
  class RouterInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the router input.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the router input.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the router input.
    member id : ::String, "id", required: true

    # **Required.**
    # The current state of the router input.
    member state : (AWS::MediaConnect::RouterInputState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterInputState, required: true

    # **Required.**
    # The type of the router input.
    member input_type : (AWS::MediaConnect::RouterInputType | ::String), "inputType", converter: AWS::MediaConnect::Converters::RouterInputType, required: true

    # **Required.**
    member configuration : AWS::MediaConnect::RouterInputConfiguration::Type, "configuration", converter: AWS::MediaConnect::RouterInputConfiguration, required: true

    # **Required.**
    # The number of router outputs associated with the router input.
    member routed_outputs : ::Int32, "routedOutputs", required: true

    # **Required.**
    # The Amazon Web Services Region where the router input is located.
    member region_name : ::String, "regionName", required: true

    # **Required.**
    # The Availability Zone of the router input.
    member availability_zone : ::String, "availabilityZone", required: true

    # **Required.**
    # The maximum bitrate for the router input.
    member maximum_bitrate : ::Int64, "maximumBitrate", required: true

    # **Required.**
    # The tier level for the router input. The tier sets the maximum
    # bitrate, in Mbps, for the router input. Valid values include the
    # following:
    #
    # - `INPUT_20` – 20 Mbps
    # - `INPUT_50` – 50 Mbps
    # - `INPUT_100` – 100 Mbps
    # - `INPUT_250` – 250 Mbps
    # - `INPUT_500` – 500 Mbps
    #
    # The 250 Mbps and 500 Mbps tiers are high-bitrate tiers that support
    # TR-07 (JPEG XS) workflows.
    member tier : (AWS::MediaConnect::RouterInputTier | ::String), "tier", converter: AWS::MediaConnect::Converters::RouterInputTier, required: true

    # **Required.**
    # Indicates whether the router input is configured for Regional or
    # global routing.
    member routing_scope : (AWS::MediaConnect::RoutingScope | ::String), "routingScope", converter: AWS::MediaConnect::Converters::RoutingScope, required: true

    # **Required.**
    # The timestamp when the router input was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the router input was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The messages associated with the router input.
    member messages : ::Array(AWS::MediaConnect::RouterInputMessage), "messages", required: true

    # **Required.**
    member transit_encryption : AWS::MediaConnect::RouterInputTransitEncryption, "transitEncryption", required: true

    # **Required.**
    # Key-value pairs that can be used to tag and organize this router
    # input.
    member tags : ::Hash(::String, ::String), "tags", required: true

    # **Required.**
    member stream_details : AWS::MediaConnect::RouterInputStreamDetails::Type, "streamDetails", converter: AWS::MediaConnect::RouterInputStreamDetails, required: true

    # **Required.**
    # The type of maintenance configuration applied to this router input.
    member maintenance_type : (AWS::MediaConnect::MaintenanceType | ::String), "maintenanceType", converter: AWS::MediaConnect::Converters::MaintenanceType, required: true

    # **Required.**
    # The maintenance configuration settings applied to this router input.
    member maintenance_configuration : AWS::MediaConnect::MaintenanceConfiguration::Type, "maintenanceConfiguration", converter: AWS::MediaConnect::MaintenanceConfiguration, required: true

    # The maximum number of outputs that can be simultaneously routed to
    # this input.
    member maximum_routed_outputs : ::Int32, "maximumRoutedOutputs"

    # The IP address of the router input.
    member ip_address : ::String, "ipAddress"

    # The type of maintenance schedule currently in effect for this router
    # input.
    member maintenance_schedule_type : (AWS::MediaConnect::MaintenanceScheduleType | ::String), "maintenanceScheduleType", converter: AWS::MediaConnect::Converters::MaintenanceScheduleType

    # The current maintenance schedule details for this router input.
    member maintenance_schedule : AWS::MediaConnect::MaintenanceSchedule::Type, "maintenanceSchedule", converter: AWS::MediaConnect::MaintenanceSchedule

    # **Required.**
    # The type of content quality analysis applied to the router input.
    member content_quality_analysis_type : (AWS::MediaConnect::RouterContentQualityAnalysisType | ::String), "contentQualityAnalysisType", converter: AWS::MediaConnect::Converters::RouterContentQualityAnalysisType, required: true

    # **Required.**
    # The content quality analysis configuration for the router input.
    member content_quality_analysis_configuration : AWS::MediaConnect::RouterContentQualityAnalysisConfiguration::Type, "contentQualityAnalysisConfiguration", converter: AWS::MediaConnect::RouterContentQualityAnalysisConfiguration, required: true

    # The Amazon Resource Names (ARNs) of one or more destination endpoints
    # that are associated with this router input.
    member associated_destination_endpoint_arns : ::Array(::String), "associatedDestinationEndpointArns"

    define_shape_methods
  end

  # The configuration settings for a router input.
  module RouterInputConfiguration
    module Readers
      define_variant_readers(
        {as_destination_endpoint, Variants::DestinationEndpoint, AWS::MediaConnect::DestinationEndpointRouterInputConfiguration},
        {as_standard, Variants::Standard, AWS::MediaConnect::StandardRouterInputConfiguration},
        {as_media_live_channel, Variants::MediaLiveChannel, AWS::MediaConnect::MediaLiveChannelRouterInputConfiguration},
        {as_failover, Variants::Failover, AWS::MediaConnect::FailoverRouterInputConfiguration},
        {as_media_connect_flow, Variants::MediaConnectFlow, AWS::MediaConnect::MediaConnectFlowRouterInputConfiguration},
        {as_merge, Variants::Merge, AWS::MediaConnect::MergeRouterInputConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration settings for a router input that is represented by a
      # destination endpoint.
      class DestinationEndpoint
        getter value : AWS::MediaConnect::DestinationEndpointRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::DestinationEndpointRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_destination_endpoint, AWS::MediaConnect::DestinationEndpointRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::DestinationEndpointRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Standard
        getter value : AWS::MediaConnect::StandardRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::StandardRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_standard, AWS::MediaConnect::StandardRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::StandardRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class MediaLiveChannel
        getter value : AWS::MediaConnect::MediaLiveChannelRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::MediaLiveChannelRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_media_live_channel, AWS::MediaConnect::MediaLiveChannelRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::MediaLiveChannelRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Failover
        getter value : AWS::MediaConnect::FailoverRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::FailoverRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_failover, AWS::MediaConnect::FailoverRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::FailoverRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class MediaConnectFlow
        getter value : AWS::MediaConnect::MediaConnectFlowRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::MediaConnectFlowRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_media_connect_flow, AWS::MediaConnect::MediaConnectFlowRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::MediaConnectFlowRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Merge
        getter value : AWS::MediaConnect::MergeRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::MergeRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_merge, AWS::MediaConnect::MergeRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::MergeRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DestinationEndpoint | Variants::Standard | Variants::MediaLiveChannel | Variants::Failover | Variants::MediaConnectFlow | Variants::Merge | Unknown

    define_variant_factories(
      {destination_endpoint, DestinationEndpoint, AWS::MediaConnect::DestinationEndpointRouterInputConfiguration},
      {standard, Standard, AWS::MediaConnect::StandardRouterInputConfiguration},
      {media_live_channel, MediaLiveChannel, AWS::MediaConnect::MediaLiveChannelRouterInputConfiguration},
      {failover, Failover, AWS::MediaConnect::FailoverRouterInputConfiguration},
      {media_connect_flow, MediaConnectFlow, AWS::MediaConnect::MediaConnectFlowRouterInputConfiguration},
      {merge, Merge, AWS::MediaConnect::MergeRouterInputConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "destinationEndpoint" then Variants::DestinationEndpoint.new(pull)
                 when "standard"            then Variants::Standard.new(pull)
                 when "mediaLiveChannel"    then Variants::MediaLiveChannel.new(pull)
                 when "failover"            then Variants::Failover.new(pull)
                 when "mediaConnectFlow"    then Variants::MediaConnectFlow.new(pull)
                 when "merge"               then Variants::Merge.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RouterInputConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RouterInputConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::DestinationEndpoint then "destinationEndpoint"
              in Variants::Standard            then "standard"
              in Variants::MediaLiveChannel    then "mediaLiveChannel"
              in Variants::Failover            then "failover"
              in Variants::MediaConnectFlow    then "mediaConnectFlow"
              in Variants::Merge               then "merge"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::RouterInputConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::RouterInputConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::RouterInputConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::RouterInputConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::RouterInputConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The details of the router input that is associated with a destination
  # endpoint.
  class RouterInputDestinationEndpointAssociatedResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the router input.
    member name : ::String, "name", required: true

    # **Required.**
    # The maximum bitrate of the router input, in bits per second.
    member maximum_bitrate : ::Int64, "maximumBitrate", required: true

    # **Required.**
    # The state of the router input.
    member state : (AWS::MediaConnect::RouterInputState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterInputState, required: true

    # **Required.**
    # The status messages for the router input.
    member messages : ::Array(AWS::MediaConnect::RouterInputMessage), "messages", required: true

    define_shape_methods
  end

  # The configuration settings for a destination endpoint that represents a
  # router input.
  class RouterInputDestinationEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router input that the
    # destination endpoint represents.
    member router_input_arn : ::String, "routerInputArn", required: true

    define_shape_methods
  end

  # The connection details for a destination endpoint that represents a
  # router input.
  class RouterInputDestinationEndpointConnectionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of encryption that the source uses for the connection.
    member source_encryption_type : (AWS::MediaConnect::EndpointEncryptionType | ::String), "sourceEncryptionType", converter: AWS::MediaConnect::Converters::EndpointEncryptionType

    member source_encryption_configuration : AWS::MediaConnect::EndpointEncryptionConfiguration::Type, "sourceEncryptionConfiguration", converter: AWS::MediaConnect::EndpointEncryptionConfiguration

    # The type of the connected source endpoint.
    member source_endpoint_type : (AWS::MediaConnect::SourceEndpointType | ::String), "sourceEndpointType", converter: AWS::MediaConnect::Converters::SourceEndpointType

    define_shape_methods
  end

  # A filter that can be used to retrieve a list of router inputs.
  module RouterInputFilter
    module Readers
      define_variant_readers(
        {as_name_contains, Variants::NameContains, ::Array(::String)},
        {as_region_names, Variants::RegionNames, ::Array(::String)},
        {as_network_interface_arns, Variants::NetworkInterfaceArns, ::Array(::String)},
        {as_routing_scopes, Variants::RoutingScopes, ::Array((AWS::MediaConnect::RoutingScope | ::String))},
        {as_input_types, Variants::InputTypes, ::Array((AWS::MediaConnect::RouterInputType | ::String))},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The names of the router inputs to include in the filter.
      class NameContains
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_name_contains, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The AWS Regions of the router inputs to include in the filter.
      class RegionNames
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_region_names, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Amazon Resource Names (ARNs) of the network interfaces associated
      # with the router inputs to include in the filter.
      class NetworkInterfaceArns
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_network_interface_arns, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter criteria to list router inputs based on their routing scope
      # (REGIONAL or GLOBAL).
      class RoutingScopes
        getter value : ::Array((AWS::MediaConnect::RoutingScope | ::String))

        def initialize(@value : ::Array((AWS::MediaConnect::RoutingScope | ::String)))
        end

        include Readers
        override_variant_reader(as_routing_scopes, ::Array((AWS::MediaConnect::RoutingScope | ::String)))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of (AWS::MediaConnect::RoutingScope | ::String)
          pull.read_array { arr << AWS::MediaConnect::Converters::RoutingScope.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          ::JSON::ArrayConverter(AWS::MediaConnect::Converters::RoutingScope).to_json(value, json)
        end
      end

      # The types of router inputs to include in the filter.
      class InputTypes
        getter value : ::Array((AWS::MediaConnect::RouterInputType | ::String))

        def initialize(@value : ::Array((AWS::MediaConnect::RouterInputType | ::String)))
        end

        include Readers
        override_variant_reader(as_input_types, ::Array((AWS::MediaConnect::RouterInputType | ::String)))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of (AWS::MediaConnect::RouterInputType | ::String)
          pull.read_array { arr << AWS::MediaConnect::Converters::RouterInputType.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          ::JSON::ArrayConverter(AWS::MediaConnect::Converters::RouterInputType).to_json(value, json)
        end
      end
    end

    alias Type = Variants::NameContains | Variants::RegionNames | Variants::NetworkInterfaceArns | Variants::RoutingScopes | Variants::InputTypes | Unknown

    define_variant_factories(
      {name_contains, NameContains, ::Array(::String)},
      {region_names, RegionNames, ::Array(::String)},
      {network_interface_arns, NetworkInterfaceArns, ::Array(::String)},
      {routing_scopes, RoutingScopes, ::Array((AWS::MediaConnect::RoutingScope | ::String))},
      {input_types, InputTypes, ::Array((AWS::MediaConnect::RouterInputType | ::String))},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "nameContains"         then Variants::NameContains.new(pull)
                 when "regionNames"          then Variants::RegionNames.new(pull)
                 when "networkInterfaceArns" then Variants::NetworkInterfaceArns.new(pull)
                 when "routingScopes"        then Variants::RoutingScopes.new(pull)
                 when "inputTypes"           then Variants::InputTypes.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RouterInputFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RouterInputFilter",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::NameContains         then "nameContains"
              in Variants::RegionNames          then "regionNames"
              in Variants::NetworkInterfaceArns then "networkInterfaceArns"
              in Variants::RoutingScopes        then "routingScopes"
              in Variants::InputTypes           then "inputTypes"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::RouterInputFilter::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::RouterInputFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::RouterInputFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::RouterInputFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::RouterInputFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # A message associated with a router input, including a code and a
  # message.
  class RouterInputMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The code associated with the router input message.
    member code : ::String, "code", required: true

    # **Required.**
    # The message text associated with the router input message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Metadata information associated with the router input, including stream
  # details and connection state.
  module RouterInputMetadata
    module Readers
      define_variant_readers(
        {as_transport_stream_media_info, Variants::TransportStreamMediaInfo, AWS::MediaConnect::TransportMediaInfo},
        {as_rtmp_info, Variants::RtmpInfo, AWS::MediaConnect::RtmpSourceMetadataInfo},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class TransportStreamMediaInfo
        getter value : AWS::MediaConnect::TransportMediaInfo

        def initialize(@value : AWS::MediaConnect::TransportMediaInfo)
        end

        include Readers
        override_variant_reader(as_transport_stream_media_info, AWS::MediaConnect::TransportMediaInfo)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::TransportMediaInfo.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The RTMP (Real-Time Messaging Protocol) specific information about the
      # router input's source. This includes the application name, the stream
      # name, and the associated audio and video streams.
      class RtmpInfo
        getter value : AWS::MediaConnect::RtmpSourceMetadataInfo

        def initialize(@value : AWS::MediaConnect::RtmpSourceMetadataInfo)
        end

        include Readers
        override_variant_reader(as_rtmp_info, AWS::MediaConnect::RtmpSourceMetadataInfo)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RtmpSourceMetadataInfo.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TransportStreamMediaInfo | Variants::RtmpInfo | Unknown

    define_variant_factories(
      {transport_stream_media_info, TransportStreamMediaInfo, AWS::MediaConnect::TransportMediaInfo},
      {rtmp_info, RtmpInfo, AWS::MediaConnect::RtmpSourceMetadataInfo},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "transportStreamMediaInfo" then Variants::TransportStreamMediaInfo.new(pull)
                 when "rtmpInfo"                 then Variants::RtmpInfo.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RouterInputMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RouterInputMetadata",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::TransportStreamMediaInfo then "transportStreamMediaInfo"
              in Variants::RtmpInfo                 then "rtmpInfo"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::RouterInputMetadata::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::RouterInputMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::RouterInputMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::RouterInputMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::RouterInputMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RouterInputProtocol, RouterInputProtocol,
    {Rtp, "RTP", ""},
    {Rist, "RIST", ""},
    {SrtCaller, "SRT_CALLER", ""},
    {SrtListener, "SRT_LISTENER", ""},
    {RtmpPush, "RTMP_PUSH", ""},
  )

  # The protocol configuration settings for a router input.
  module RouterInputProtocolConfiguration
    module Readers
      define_variant_readers(
        {as_rist, Variants::Rist, AWS::MediaConnect::RistRouterInputConfiguration},
        {as_srt_listener, Variants::SrtListener, AWS::MediaConnect::SrtListenerRouterInputConfiguration},
        {as_rtmp_push, Variants::RtmpPush, AWS::MediaConnect::RtmpPushRouterInputConfiguration},
        {as_srt_caller, Variants::SrtCaller, AWS::MediaConnect::SrtCallerRouterInputConfiguration},
        {as_rtp, Variants::Rtp, AWS::MediaConnect::RtpRouterInputConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Rist
        getter value : AWS::MediaConnect::RistRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::RistRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_rist, AWS::MediaConnect::RistRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RistRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class SrtListener
        getter value : AWS::MediaConnect::SrtListenerRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::SrtListenerRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_srt_listener, AWS::MediaConnect::SrtListenerRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SrtListenerRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration settings for a router input that uses the RTMP
      # protocol.
      class RtmpPush
        getter value : AWS::MediaConnect::RtmpPushRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::RtmpPushRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_rtmp_push, AWS::MediaConnect::RtmpPushRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RtmpPushRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class SrtCaller
        getter value : AWS::MediaConnect::SrtCallerRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::SrtCallerRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_srt_caller, AWS::MediaConnect::SrtCallerRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SrtCallerRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Rtp
        getter value : AWS::MediaConnect::RtpRouterInputConfiguration

        def initialize(@value : AWS::MediaConnect::RtpRouterInputConfiguration)
        end

        include Readers
        override_variant_reader(as_rtp, AWS::MediaConnect::RtpRouterInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RtpRouterInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Rist | Variants::SrtListener | Variants::RtmpPush | Variants::SrtCaller | Variants::Rtp | Unknown

    define_variant_factories(
      {rist, Rist, AWS::MediaConnect::RistRouterInputConfiguration},
      {srt_listener, SrtListener, AWS::MediaConnect::SrtListenerRouterInputConfiguration},
      {rtmp_push, RtmpPush, AWS::MediaConnect::RtmpPushRouterInputConfiguration},
      {srt_caller, SrtCaller, AWS::MediaConnect::SrtCallerRouterInputConfiguration},
      {rtp, Rtp, AWS::MediaConnect::RtpRouterInputConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "rist"        then Variants::Rist.new(pull)
                 when "srtListener" then Variants::SrtListener.new(pull)
                 when "rtmpPush"    then Variants::RtmpPush.new(pull)
                 when "srtCaller"   then Variants::SrtCaller.new(pull)
                 when "rtp"         then Variants::Rtp.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RouterInputProtocolConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RouterInputProtocolConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Rist        then "rist"
              in Variants::SrtListener then "srtListener"
              in Variants::RtmpPush    then "rtmpPush"
              in Variants::SrtCaller   then "srtCaller"
              in Variants::Rtp         then "rtp"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::RouterInputProtocolConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::RouterInputProtocolConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::RouterInputProtocolConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::RouterInputProtocolConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::RouterInputProtocolConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  struct RouterInputServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request to create a new router input would exceed the service quotas
  # for the account.
  class RouterInputServiceQuotaExceededException < ServiceError
    json_error RouterInputServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Detailed metadata information about a router input source.
  class RouterInputSourceMetadataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Collection of metadata messages associated with the router input
    # source.
    member source_metadata_messages : ::Array(AWS::MediaConnect::RouterInputMessage), "sourceMetadataMessages", required: true

    # **Required.**
    # The timestamp when the metadata was last updated.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Metadata information specific to the router input configuration and
    # state.
    member router_input_metadata : AWS::MediaConnect::RouterInputMetadata::Type, "routerInputMetadata", converter: AWS::MediaConnect::RouterInputMetadata

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RouterInputState, RouterInputState,
    {Creating, "CREATING", ""},
    {Standby, "STANDBY", ""},
    {Starting, "STARTING", ""},
    {Active, "ACTIVE", ""},
    {Stopping, "STOPPING", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
    {Error, "ERROR", ""},
    {Recovering, "RECOVERING", ""},
    {Migrating, "MIGRATING", ""},
  )

  # Configuration details for the router input stream.
  module RouterInputStreamDetails
    module Readers
      define_variant_readers(
        {as_destination_endpoint, Variants::DestinationEndpoint, AWS::MediaConnect::DestinationEndpointRouterInputStreamDetails},
        {as_standard, Variants::Standard, AWS::MediaConnect::StandardRouterInputStreamDetails},
        {as_media_live_channel, Variants::MediaLiveChannel, AWS::MediaConnect::MediaLiveChannelRouterInputStreamDetails},
        {as_failover, Variants::Failover, AWS::MediaConnect::FailoverRouterInputStreamDetails},
        {as_media_connect_flow, Variants::MediaConnectFlow, AWS::MediaConnect::MediaConnectFlowRouterInputStreamDetails},
        {as_merge, Variants::Merge, AWS::MediaConnect::MergeRouterInputStreamDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration details for a router input stream that is represented by
      # a destination endpoint.
      class DestinationEndpoint
        getter value : AWS::MediaConnect::DestinationEndpointRouterInputStreamDetails

        def initialize(@value : AWS::MediaConnect::DestinationEndpointRouterInputStreamDetails)
        end

        include Readers
        override_variant_reader(as_destination_endpoint, AWS::MediaConnect::DestinationEndpointRouterInputStreamDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::DestinationEndpointRouterInputStreamDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Standard
        getter value : AWS::MediaConnect::StandardRouterInputStreamDetails

        def initialize(@value : AWS::MediaConnect::StandardRouterInputStreamDetails)
        end

        include Readers
        override_variant_reader(as_standard, AWS::MediaConnect::StandardRouterInputStreamDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::StandardRouterInputStreamDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class MediaLiveChannel
        getter value : AWS::MediaConnect::MediaLiveChannelRouterInputStreamDetails

        def initialize(@value : AWS::MediaConnect::MediaLiveChannelRouterInputStreamDetails)
        end

        include Readers
        override_variant_reader(as_media_live_channel, AWS::MediaConnect::MediaLiveChannelRouterInputStreamDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::MediaLiveChannelRouterInputStreamDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Failover
        getter value : AWS::MediaConnect::FailoverRouterInputStreamDetails

        def initialize(@value : AWS::MediaConnect::FailoverRouterInputStreamDetails)
        end

        include Readers
        override_variant_reader(as_failover, AWS::MediaConnect::FailoverRouterInputStreamDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::FailoverRouterInputStreamDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class MediaConnectFlow
        getter value : AWS::MediaConnect::MediaConnectFlowRouterInputStreamDetails

        def initialize(@value : AWS::MediaConnect::MediaConnectFlowRouterInputStreamDetails)
        end

        include Readers
        override_variant_reader(as_media_connect_flow, AWS::MediaConnect::MediaConnectFlowRouterInputStreamDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::MediaConnectFlowRouterInputStreamDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Merge
        getter value : AWS::MediaConnect::MergeRouterInputStreamDetails

        def initialize(@value : AWS::MediaConnect::MergeRouterInputStreamDetails)
        end

        include Readers
        override_variant_reader(as_merge, AWS::MediaConnect::MergeRouterInputStreamDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::MergeRouterInputStreamDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DestinationEndpoint | Variants::Standard | Variants::MediaLiveChannel | Variants::Failover | Variants::MediaConnectFlow | Variants::Merge | Unknown

    define_variant_factories(
      {destination_endpoint, DestinationEndpoint, AWS::MediaConnect::DestinationEndpointRouterInputStreamDetails},
      {standard, Standard, AWS::MediaConnect::StandardRouterInputStreamDetails},
      {media_live_channel, MediaLiveChannel, AWS::MediaConnect::MediaLiveChannelRouterInputStreamDetails},
      {failover, Failover, AWS::MediaConnect::FailoverRouterInputStreamDetails},
      {media_connect_flow, MediaConnectFlow, AWS::MediaConnect::MediaConnectFlowRouterInputStreamDetails},
      {merge, Merge, AWS::MediaConnect::MergeRouterInputStreamDetails},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "destinationEndpoint" then Variants::DestinationEndpoint.new(pull)
                 when "standard"            then Variants::Standard.new(pull)
                 when "mediaLiveChannel"    then Variants::MediaLiveChannel.new(pull)
                 when "failover"            then Variants::Failover.new(pull)
                 when "mediaConnectFlow"    then Variants::MediaConnectFlow.new(pull)
                 when "merge"               then Variants::Merge.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RouterInputStreamDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RouterInputStreamDetails",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::DestinationEndpoint then "destinationEndpoint"
              in Variants::Standard            then "standard"
              in Variants::MediaLiveChannel    then "mediaLiveChannel"
              in Variants::Failover            then "failover"
              in Variants::MediaConnectFlow    then "mediaConnectFlow"
              in Variants::Merge               then "merge"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::RouterInputStreamDetails::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::RouterInputStreamDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::RouterInputStreamDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::RouterInputStreamDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::RouterInputStreamDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # The details of a thumbnail associated with a router input, including the
  # thumbnail messages, the thumbnail image, the timecode, and the
  # timestamp.
  class RouterInputThumbnailDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The messages associated with the router input thumbnail.
    member thumbnail_messages : ::Array(AWS::MediaConnect::RouterInputMessage), "thumbnailMessages", required: true

    # The thumbnail image, encoded as a Base64-encoded binary data object.
    member thumbnail : ::Bytes, "thumbnail", converter: AWS::JSON::Base64Converter

    # The timecode associated with the thumbnail.
    member timecode : ::String, "timecode"

    # The timestamp associated with the thumbnail.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RouterInputTier, RouterInputTier,
    {Input100, "INPUT_100", ""},
    {Input50, "INPUT_50", ""},
    {Input20, "INPUT_20", ""},
    {Input500, "INPUT_500", ""},
    {Input250, "INPUT_250", ""},
  )

  # The transit encryption settings for a router input.
  class RouterInputTransitEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains the configuration details for the encryption key used in
    # transit encryption, including the key source and associated
    # parameters.
    member encryption_key_configuration : AWS::MediaConnect::RouterInputTransitEncryptionKeyConfiguration::Type, "encryptionKeyConfiguration", converter: AWS::MediaConnect::RouterInputTransitEncryptionKeyConfiguration, required: true

    # Specifies the type of encryption key to use for transit encryption.
    member encryption_key_type : (AWS::MediaConnect::RouterInputTransitEncryptionKeyType | ::String), "encryptionKeyType", converter: AWS::MediaConnect::Converters::RouterInputTransitEncryptionKeyType

    define_shape_methods
  end

  # Defines the configuration settings for transit encryption keys.
  module RouterInputTransitEncryptionKeyConfiguration
    module Readers
      define_variant_readers(
        {as_secrets_manager, Variants::SecretsManager, AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration},
        {as_automatic, Variants::Automatic, AWS::MediaConnect::AutomaticEncryptionKeyConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class SecretsManager
        getter value : AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration

        def initialize(@value : AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration)
        end

        include Readers
        override_variant_reader(as_secrets_manager, AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Automatic
        getter value : AWS::MediaConnect::AutomaticEncryptionKeyConfiguration

        def initialize(@value : AWS::MediaConnect::AutomaticEncryptionKeyConfiguration)
        end

        include Readers
        override_variant_reader(as_automatic, AWS::MediaConnect::AutomaticEncryptionKeyConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::AutomaticEncryptionKeyConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SecretsManager | Variants::Automatic | Unknown

    define_variant_factories(
      {secrets_manager, SecretsManager, AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration},
      {automatic, Automatic, AWS::MediaConnect::AutomaticEncryptionKeyConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "secretsManager" then Variants::SecretsManager.new(pull)
                 when "automatic"      then Variants::Automatic.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RouterInputTransitEncryptionKeyConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RouterInputTransitEncryptionKeyConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::SecretsManager then "secretsManager"
              in Variants::Automatic      then "automatic"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::RouterInputTransitEncryptionKeyConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::RouterInputTransitEncryptionKeyConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::RouterInputTransitEncryptionKeyConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::RouterInputTransitEncryptionKeyConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::RouterInputTransitEncryptionKeyConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RouterInputTransitEncryptionKeyType, RouterInputTransitEncryptionKeyType,
    {SecretsManager, "SECRETS_MANAGER", ""},
    {Automatic, "AUTOMATIC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RouterInputType, RouterInputType,
    {Standard, "STANDARD", ""},
    {Failover, "FAILOVER", ""},
    {Merge, "MERGE", ""},
    {MediaconnectFlow, "MEDIACONNECT_FLOW", ""},
    {MedialiveChannel, "MEDIALIVE_CHANNEL", ""},
    {DestinationEndpoint, "DESTINATION_ENDPOINT", ""},
  )

  # A router network interface in AWS Elemental MediaConnect. A router
  # network interface is a network interface that can be associated with one
  # or more router inputs and outputs.
  class RouterNetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the router network interface.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the router network interface.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the router network interface.
    member id : ::String, "id", required: true

    # **Required.**
    # The current state of the router network interface.
    member state : (AWS::MediaConnect::RouterNetworkInterfaceState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterNetworkInterfaceState, required: true

    # **Required.**
    # The type of the router network interface.
    member network_interface_type : (AWS::MediaConnect::RouterNetworkInterfaceType | ::String), "networkInterfaceType", converter: AWS::MediaConnect::Converters::RouterNetworkInterfaceType, required: true

    # **Required.**
    member configuration : AWS::MediaConnect::RouterNetworkInterfaceConfiguration::Type, "configuration", converter: AWS::MediaConnect::RouterNetworkInterfaceConfiguration, required: true

    # **Required.**
    # The number of router outputs associated with the network interface.
    member associated_output_count : ::Int32, "associatedOutputCount", required: true

    # **Required.**
    # The number of router inputs associated with the network interface.
    member associated_input_count : ::Int32, "associatedInputCount", required: true

    # **Required.**
    # The Amazon Web Services Region where the router network interface is
    # located.
    member region_name : ::String, "regionName", required: true

    # **Required.**
    # The timestamp when the router network interface was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the router network interface was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Key-value pairs that can be used to tag and organize this router
    # network interface.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # The configuration settings for a router network interface.
  module RouterNetworkInterfaceConfiguration
    module Readers
      define_variant_readers(
        {as_public, Variants::Public, AWS::MediaConnect::PublicRouterNetworkInterfaceConfiguration},
        {as_vpc, Variants::Vpc, AWS::MediaConnect::VpcRouterNetworkInterfaceConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Public
        getter value : AWS::MediaConnect::PublicRouterNetworkInterfaceConfiguration

        def initialize(@value : AWS::MediaConnect::PublicRouterNetworkInterfaceConfiguration)
        end

        include Readers
        override_variant_reader(as_public, AWS::MediaConnect::PublicRouterNetworkInterfaceConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::PublicRouterNetworkInterfaceConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Vpc
        getter value : AWS::MediaConnect::VpcRouterNetworkInterfaceConfiguration

        def initialize(@value : AWS::MediaConnect::VpcRouterNetworkInterfaceConfiguration)
        end

        include Readers
        override_variant_reader(as_vpc, AWS::MediaConnect::VpcRouterNetworkInterfaceConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::VpcRouterNetworkInterfaceConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Public | Variants::Vpc | Unknown

    define_variant_factories(
      {public, Public, AWS::MediaConnect::PublicRouterNetworkInterfaceConfiguration},
      {vpc, Vpc, AWS::MediaConnect::VpcRouterNetworkInterfaceConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "public" then Variants::Public.new(pull)
                 when "vpc"    then Variants::Vpc.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RouterNetworkInterfaceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RouterNetworkInterfaceConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Public then "public"
              in Variants::Vpc    then "vpc"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::RouterNetworkInterfaceConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::RouterNetworkInterfaceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::RouterNetworkInterfaceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::RouterNetworkInterfaceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::RouterNetworkInterfaceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # A filter that can be used to retrieve a list of router network interfaces.
  module RouterNetworkInterfaceFilter
    module Readers
      define_variant_readers(
        {as_region_names, Variants::RegionNames, ::Array(::String)},
        {as_network_interface_types, Variants::NetworkInterfaceTypes, ::Array((AWS::MediaConnect::RouterNetworkInterfaceType | ::String))},
        {as_name_contains, Variants::NameContains, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The AWS Regions of the router network interfaces to include in the
      # filter.
      class RegionNames
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_region_names, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The types of router network interfaces to include in the filter.
      class NetworkInterfaceTypes
        getter value : ::Array((AWS::MediaConnect::RouterNetworkInterfaceType | ::String))

        def initialize(@value : ::Array((AWS::MediaConnect::RouterNetworkInterfaceType | ::String)))
        end

        include Readers
        override_variant_reader(as_network_interface_types, ::Array((AWS::MediaConnect::RouterNetworkInterfaceType | ::String)))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of (AWS::MediaConnect::RouterNetworkInterfaceType | ::String)
          pull.read_array { arr << AWS::MediaConnect::Converters::RouterNetworkInterfaceType.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          ::JSON::ArrayConverter(AWS::MediaConnect::Converters::RouterNetworkInterfaceType).to_json(value, json)
        end
      end

      # The names of the router network interfaces to include in the filter.
      class NameContains
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_name_contains, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RegionNames | Variants::NetworkInterfaceTypes | Variants::NameContains | Unknown

    define_variant_factories(
      {region_names, RegionNames, ::Array(::String)},
      {network_interface_types, NetworkInterfaceTypes, ::Array((AWS::MediaConnect::RouterNetworkInterfaceType | ::String))},
      {name_contains, NameContains, ::Array(::String)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "regionNames"           then Variants::RegionNames.new(pull)
                 when "networkInterfaceTypes" then Variants::NetworkInterfaceTypes.new(pull)
                 when "nameContains"          then Variants::NameContains.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RouterNetworkInterfaceFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RouterNetworkInterfaceFilter",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::RegionNames           then "regionNames"
              in Variants::NetworkInterfaceTypes then "networkInterfaceTypes"
              in Variants::NameContains          then "nameContains"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::RouterNetworkInterfaceFilter::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::RouterNetworkInterfaceFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::RouterNetworkInterfaceFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::RouterNetworkInterfaceFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::RouterNetworkInterfaceFilter.to_json(__v, json) } }
        end
      end
    end
  end

  struct RouterNetworkInterfaceServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request to create a new router network interface would exceed the
  # service quotas (limits) set for the account.
  class RouterNetworkInterfaceServiceQuotaExceededException < ServiceError
    json_error RouterNetworkInterfaceServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RouterNetworkInterfaceState, RouterNetworkInterfaceState,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Error, "ERROR", ""},
    {Recovering, "RECOVERING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RouterNetworkInterfaceType, RouterNetworkInterfaceType,
    {Public, "PUBLIC", ""},
    {Vpc, "VPC", ""},
  )

  # A router output in AWS Elemental MediaConnect. A router output is a
  # destination for media content that can receive input from one or more
  # router inputs.
  class RouterOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the router output.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the router output.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the router output.
    member id : ::String, "id", required: true

    # **Required.**
    # The overall state of the router output.
    member state : (AWS::MediaConnect::RouterOutputState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterOutputState, required: true

    # **Required.**
    # The type of the router output.
    member output_type : (AWS::MediaConnect::RouterOutputType | ::String), "outputType", converter: AWS::MediaConnect::Converters::RouterOutputType, required: true

    # **Required.**
    member configuration : AWS::MediaConnect::RouterOutputConfiguration::Type, "configuration", converter: AWS::MediaConnect::RouterOutputConfiguration, required: true

    # **Required.**
    # The current state of the association between the router output and its
    # input.
    member routed_state : (AWS::MediaConnect::RouterOutputRoutedState | ::String), "routedState", converter: AWS::MediaConnect::Converters::RouterOutputRoutedState, required: true

    # **Required.**
    # The Amazon Web Services Region where the router output is located.
    member region_name : ::String, "regionName", required: true

    # **Required.**
    # The Availability Zone of the router output.
    member availability_zone : ::String, "availabilityZone", required: true

    # **Required.**
    # The maximum bitrate for the router output.
    member maximum_bitrate : ::Int64, "maximumBitrate", required: true

    # **Required.**
    # Indicates whether the router output is configured for Regional or
    # global routing.
    member routing_scope : (AWS::MediaConnect::RoutingScope | ::String), "routingScope", converter: AWS::MediaConnect::Converters::RoutingScope, required: true

    # **Required.**
    # The tier level for the router output. The tier sets the maximum
    # bitrate, in Mbps, for the router output. Valid values include the
    # following:
    #
    # - `OUTPUT_20` – 20 Mbps
    # - `OUTPUT_50` – 50 Mbps
    # - `OUTPUT_100` – 100 Mbps
    # - `OUTPUT_250` – 250 Mbps
    # - `OUTPUT_500` – 500 Mbps
    #
    # The 250 Mbps and 500 Mbps tiers are high-bitrate tiers that support
    # TR-07 (JPEG XS) workflows.
    member tier : (AWS::MediaConnect::RouterOutputTier | ::String), "tier", converter: AWS::MediaConnect::Converters::RouterOutputTier, required: true

    # **Required.**
    # The timestamp when the router output was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the router output was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The messages associated with the router output.
    member messages : ::Array(AWS::MediaConnect::RouterOutputMessage), "messages", required: true

    # **Required.**
    # Key-value pairs that can be used to tag and organize this router
    # output.
    member tags : ::Hash(::String, ::String), "tags", required: true

    # **Required.**
    member stream_details : AWS::MediaConnect::RouterOutputStreamDetails::Type, "streamDetails", converter: AWS::MediaConnect::RouterOutputStreamDetails, required: true

    # **Required.**
    # The type of maintenance configuration applied to this router output.
    member maintenance_type : (AWS::MediaConnect::MaintenanceType | ::String), "maintenanceType", converter: AWS::MediaConnect::Converters::MaintenanceType, required: true

    # **Required.**
    # The maintenance configuration settings applied to this router output.
    member maintenance_configuration : AWS::MediaConnect::MaintenanceConfiguration::Type, "maintenanceConfiguration", converter: AWS::MediaConnect::MaintenanceConfiguration, required: true

    # The IP address of the router output.
    member ip_address : ::String, "ipAddress"

    # The Amazon Resource Name (ARN) of the router input associated with the
    # output.
    member routed_input_arn : ::String, "routedInputArn"

    # The type of maintenance schedule currently in effect for this router
    # output.
    member maintenance_schedule_type : (AWS::MediaConnect::MaintenanceScheduleType | ::String), "maintenanceScheduleType", converter: AWS::MediaConnect::Converters::MaintenanceScheduleType

    # The current maintenance schedule details for this router output.
    member maintenance_schedule : AWS::MediaConnect::MaintenanceSchedule::Type, "maintenanceSchedule", converter: AWS::MediaConnect::MaintenanceSchedule

    # **Required.**
    # The fabric configuration settings for the router output.
    member fabric_configuration : AWS::MediaConnect::FabricConfiguration, "fabricConfiguration", required: true

    # The processor settings for the router output.
    member processors : AWS::MediaConnect::RouterOutputProcessors, "processors"

    # The Amazon Resource Names (ARNs) of one or more source endpoints that
    # are associated with this router output.
    member associated_source_endpoint_arns : ::Array(::String), "associatedSourceEndpointArns"

    define_shape_methods
  end

  # The configuration settings for a router output.
  module RouterOutputConfiguration
    module Readers
      define_variant_readers(
        {as_standard, Variants::Standard, AWS::MediaConnect::StandardRouterOutputConfiguration},
        {as_media_connect_flow, Variants::MediaConnectFlow, AWS::MediaConnect::MediaConnectFlowRouterOutputConfiguration},
        {as_media_live_input, Variants::MediaLiveInput, AWS::MediaConnect::MediaLiveInputRouterOutputConfiguration},
        {as_source_endpoint, Variants::SourceEndpoint, AWS::MediaConnect::SourceEndpointRouterOutputConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Standard
        getter value : AWS::MediaConnect::StandardRouterOutputConfiguration

        def initialize(@value : AWS::MediaConnect::StandardRouterOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_standard, AWS::MediaConnect::StandardRouterOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::StandardRouterOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class MediaConnectFlow
        getter value : AWS::MediaConnect::MediaConnectFlowRouterOutputConfiguration

        def initialize(@value : AWS::MediaConnect::MediaConnectFlowRouterOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_media_connect_flow, AWS::MediaConnect::MediaConnectFlowRouterOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::MediaConnectFlowRouterOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class MediaLiveInput
        getter value : AWS::MediaConnect::MediaLiveInputRouterOutputConfiguration

        def initialize(@value : AWS::MediaConnect::MediaLiveInputRouterOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_media_live_input, AWS::MediaConnect::MediaLiveInputRouterOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::MediaLiveInputRouterOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration settings for a router output that is represented by a
      # source endpoint.
      class SourceEndpoint
        getter value : AWS::MediaConnect::SourceEndpointRouterOutputConfiguration

        def initialize(@value : AWS::MediaConnect::SourceEndpointRouterOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_source_endpoint, AWS::MediaConnect::SourceEndpointRouterOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SourceEndpointRouterOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Standard | Variants::MediaConnectFlow | Variants::MediaLiveInput | Variants::SourceEndpoint | Unknown

    define_variant_factories(
      {standard, Standard, AWS::MediaConnect::StandardRouterOutputConfiguration},
      {media_connect_flow, MediaConnectFlow, AWS::MediaConnect::MediaConnectFlowRouterOutputConfiguration},
      {media_live_input, MediaLiveInput, AWS::MediaConnect::MediaLiveInputRouterOutputConfiguration},
      {source_endpoint, SourceEndpoint, AWS::MediaConnect::SourceEndpointRouterOutputConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "standard"         then Variants::Standard.new(pull)
                 when "mediaConnectFlow" then Variants::MediaConnectFlow.new(pull)
                 when "mediaLiveInput"   then Variants::MediaLiveInput.new(pull)
                 when "sourceEndpoint"   then Variants::SourceEndpoint.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RouterOutputConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RouterOutputConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Standard         then "standard"
              in Variants::MediaConnectFlow then "mediaConnectFlow"
              in Variants::MediaLiveInput   then "mediaLiveInput"
              in Variants::SourceEndpoint   then "sourceEndpoint"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::RouterOutputConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::RouterOutputConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::RouterOutputConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::RouterOutputConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::RouterOutputConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # A filter that can be used to retrieve a list of router outputs.
  module RouterOutputFilter
    module Readers
      define_variant_readers(
        {as_region_names, Variants::RegionNames, ::Array(::String)},
        {as_network_interface_arns, Variants::NetworkInterfaceArns, ::Array(::String)},
        {as_routing_scopes, Variants::RoutingScopes, ::Array((AWS::MediaConnect::RoutingScope | ::String))},
        {as_output_types, Variants::OutputTypes, ::Array((AWS::MediaConnect::RouterOutputType | ::String))},
        {as_routed_input_arns, Variants::RoutedInputArns, ::Array(::String)},
        {as_name_contains, Variants::NameContains, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The AWS Regions of the router outputs to include in the filter.
      class RegionNames
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_region_names, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Amazon Resource Names (ARNs) of the network interfaces associated
      # with the router outputs to include in the filter.
      class NetworkInterfaceArns
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_network_interface_arns, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter criteria to list router outputs based on their routing scope.
      class RoutingScopes
        getter value : ::Array((AWS::MediaConnect::RoutingScope | ::String))

        def initialize(@value : ::Array((AWS::MediaConnect::RoutingScope | ::String)))
        end

        include Readers
        override_variant_reader(as_routing_scopes, ::Array((AWS::MediaConnect::RoutingScope | ::String)))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of (AWS::MediaConnect::RoutingScope | ::String)
          pull.read_array { arr << AWS::MediaConnect::Converters::RoutingScope.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          ::JSON::ArrayConverter(AWS::MediaConnect::Converters::RoutingScope).to_json(value, json)
        end
      end

      # The types of router outputs to include in the filter.
      class OutputTypes
        getter value : ::Array((AWS::MediaConnect::RouterOutputType | ::String))

        def initialize(@value : ::Array((AWS::MediaConnect::RouterOutputType | ::String)))
        end

        include Readers
        override_variant_reader(as_output_types, ::Array((AWS::MediaConnect::RouterOutputType | ::String)))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of (AWS::MediaConnect::RouterOutputType | ::String)
          pull.read_array { arr << AWS::MediaConnect::Converters::RouterOutputType.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          ::JSON::ArrayConverter(AWS::MediaConnect::Converters::RouterOutputType).to_json(value, json)
        end
      end

      # The ARNs of the router inputs associated with the router outputs to
      # include in the filter.
      class RoutedInputArns
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_routed_input_arns, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The names of the router outputs to include in the filter.
      class NameContains
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_name_contains, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RegionNames | Variants::NetworkInterfaceArns | Variants::RoutingScopes | Variants::OutputTypes | Variants::RoutedInputArns | Variants::NameContains | Unknown

    define_variant_factories(
      {region_names, RegionNames, ::Array(::String)},
      {network_interface_arns, NetworkInterfaceArns, ::Array(::String)},
      {routing_scopes, RoutingScopes, ::Array((AWS::MediaConnect::RoutingScope | ::String))},
      {output_types, OutputTypes, ::Array((AWS::MediaConnect::RouterOutputType | ::String))},
      {routed_input_arns, RoutedInputArns, ::Array(::String)},
      {name_contains, NameContains, ::Array(::String)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "regionNames"          then Variants::RegionNames.new(pull)
                 when "networkInterfaceArns" then Variants::NetworkInterfaceArns.new(pull)
                 when "routingScopes"        then Variants::RoutingScopes.new(pull)
                 when "outputTypes"          then Variants::OutputTypes.new(pull)
                 when "routedInputArns"      then Variants::RoutedInputArns.new(pull)
                 when "nameContains"         then Variants::NameContains.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RouterOutputFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RouterOutputFilter",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::RegionNames          then "regionNames"
              in Variants::NetworkInterfaceArns then "networkInterfaceArns"
              in Variants::RoutingScopes        then "routingScopes"
              in Variants::OutputTypes          then "outputTypes"
              in Variants::RoutedInputArns      then "routedInputArns"
              in Variants::NameContains         then "nameContains"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::RouterOutputFilter::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::RouterOutputFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::RouterOutputFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::RouterOutputFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::RouterOutputFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # A message associated with a router output.
  class RouterOutputMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The code associated with the router output message.
    member code : ::String, "code", required: true

    # **Required.**
    # The message text associated with the router output message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The processor settings for a router output.
  class RouterOutputProcessors
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration settings for remapping the identification numbers of
    # elementary streams and program identifiers of a single-program
    # transport stream.
    member single_program_transport_stream_pid_map : AWS::MediaConnect::SingleProgramTransportStreamPidMapConfiguration, "singleProgramTransportStreamPidMap"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RouterOutputProtocol, RouterOutputProtocol,
    {Rtp, "RTP", ""},
    {Rist, "RIST", ""},
    {SrtCaller, "SRT_CALLER", ""},
    {SrtListener, "SRT_LISTENER", ""},
    {RtmpPush, "RTMP_PUSH", ""},
  )

  # The protocol configuration settings for a router output.
  module RouterOutputProtocolConfiguration
    module Readers
      define_variant_readers(
        {as_rist, Variants::Rist, AWS::MediaConnect::RistRouterOutputConfiguration},
        {as_srt_listener, Variants::SrtListener, AWS::MediaConnect::SrtListenerRouterOutputConfiguration},
        {as_rtmp_push, Variants::RtmpPush, AWS::MediaConnect::RtmpPushRouterOutputConfiguration},
        {as_srt_caller, Variants::SrtCaller, AWS::MediaConnect::SrtCallerRouterOutputConfiguration},
        {as_rtp, Variants::Rtp, AWS::MediaConnect::RtpRouterOutputConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Rist
        getter value : AWS::MediaConnect::RistRouterOutputConfiguration

        def initialize(@value : AWS::MediaConnect::RistRouterOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_rist, AWS::MediaConnect::RistRouterOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RistRouterOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class SrtListener
        getter value : AWS::MediaConnect::SrtListenerRouterOutputConfiguration

        def initialize(@value : AWS::MediaConnect::SrtListenerRouterOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_srt_listener, AWS::MediaConnect::SrtListenerRouterOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SrtListenerRouterOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class RtmpPush
        getter value : AWS::MediaConnect::RtmpPushRouterOutputConfiguration

        def initialize(@value : AWS::MediaConnect::RtmpPushRouterOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_rtmp_push, AWS::MediaConnect::RtmpPushRouterOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RtmpPushRouterOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class SrtCaller
        getter value : AWS::MediaConnect::SrtCallerRouterOutputConfiguration

        def initialize(@value : AWS::MediaConnect::SrtCallerRouterOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_srt_caller, AWS::MediaConnect::SrtCallerRouterOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SrtCallerRouterOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Rtp
        getter value : AWS::MediaConnect::RtpRouterOutputConfiguration

        def initialize(@value : AWS::MediaConnect::RtpRouterOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_rtp, AWS::MediaConnect::RtpRouterOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RtpRouterOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Rist | Variants::SrtListener | Variants::RtmpPush | Variants::SrtCaller | Variants::Rtp | Unknown

    define_variant_factories(
      {rist, Rist, AWS::MediaConnect::RistRouterOutputConfiguration},
      {srt_listener, SrtListener, AWS::MediaConnect::SrtListenerRouterOutputConfiguration},
      {rtmp_push, RtmpPush, AWS::MediaConnect::RtmpPushRouterOutputConfiguration},
      {srt_caller, SrtCaller, AWS::MediaConnect::SrtCallerRouterOutputConfiguration},
      {rtp, Rtp, AWS::MediaConnect::RtpRouterOutputConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "rist"        then Variants::Rist.new(pull)
                 when "srtListener" then Variants::SrtListener.new(pull)
                 when "rtmpPush"    then Variants::RtmpPush.new(pull)
                 when "srtCaller"   then Variants::SrtCaller.new(pull)
                 when "rtp"         then Variants::Rtp.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RouterOutputProtocolConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RouterOutputProtocolConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Rist        then "rist"
              in Variants::SrtListener then "srtListener"
              in Variants::RtmpPush    then "rtmpPush"
              in Variants::SrtCaller   then "srtCaller"
              in Variants::Rtp         then "rtp"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::RouterOutputProtocolConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::RouterOutputProtocolConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::RouterOutputProtocolConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::RouterOutputProtocolConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::RouterOutputProtocolConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RouterOutputRoutedState, RouterOutputRoutedState,
    {Routed, "ROUTED", ""},
    {Routing, "ROUTING", ""},
    {Unrouted, "UNROUTED", ""},
  )

  struct RouterOutputServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request to create a new router output would exceed the service
  # quotas (limits) set for the account.
  class RouterOutputServiceQuotaExceededException < ServiceError
    json_error RouterOutputServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The details of the router output that is associated with a source
  # endpoint.
  class RouterOutputSourceEndpointAssociatedResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the router output.
    member name : ::String, "name", required: true

    # **Required.**
    # The maximum bitrate of the router output, in bits per second.
    member maximum_bitrate : ::Int64, "maximumBitrate", required: true

    # **Required.**
    # The state of the router output.
    member state : (AWS::MediaConnect::RouterOutputState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterOutputState, required: true

    # **Required.**
    # The status messages for the router output.
    member messages : ::Array(AWS::MediaConnect::RouterOutputMessage), "messages", required: true

    define_shape_methods
  end

  # The configuration settings for a source endpoint that represents a
  # router output.
  class RouterOutputSourceEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router output that the source
    # endpoint represents.
    member router_output_arn : ::String, "routerOutputArn", required: true

    define_shape_methods
  end

  # The connection details for a source endpoint that represents a router
  # output.
  class RouterOutputSourceEndpointConnectionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of decryption that the destination uses for the connection.
    member destination_decryption_type : (AWS::MediaConnect::EndpointEncryptionType | ::String), "destinationDecryptionType", converter: AWS::MediaConnect::Converters::EndpointEncryptionType

    member destination_decryption_configuration : AWS::MediaConnect::EndpointEncryptionConfiguration::Type, "destinationDecryptionConfiguration", converter: AWS::MediaConnect::EndpointEncryptionConfiguration

    # The type of the connected destination endpoint.
    member destination_endpoint_type : (AWS::MediaConnect::DestinationEndpointType | ::String), "destinationEndpointType", converter: AWS::MediaConnect::Converters::DestinationEndpointType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RouterOutputState, RouterOutputState,
    {Creating, "CREATING", ""},
    {Standby, "STANDBY", ""},
    {Starting, "STARTING", ""},
    {Active, "ACTIVE", ""},
    {Stopping, "STOPPING", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
    {Error, "ERROR", ""},
    {Recovering, "RECOVERING", ""},
    {Migrating, "MIGRATING", ""},
  )

  # Information about the router output's stream, including connection state
  # and destination details. The specific details provided vary based on the
  # router output type.
  module RouterOutputStreamDetails
    module Readers
      define_variant_readers(
        {as_standard, Variants::Standard, AWS::MediaConnect::StandardRouterOutputStreamDetails},
        {as_media_connect_flow, Variants::MediaConnectFlow, AWS::MediaConnect::MediaConnectFlowRouterOutputStreamDetails},
        {as_media_live_input, Variants::MediaLiveInput, AWS::MediaConnect::MediaLiveInputRouterOutputStreamDetails},
        {as_source_endpoint, Variants::SourceEndpoint, AWS::MediaConnect::SourceEndpointRouterOutputStreamDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Standard
        getter value : AWS::MediaConnect::StandardRouterOutputStreamDetails

        def initialize(@value : AWS::MediaConnect::StandardRouterOutputStreamDetails)
        end

        include Readers
        override_variant_reader(as_standard, AWS::MediaConnect::StandardRouterOutputStreamDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::StandardRouterOutputStreamDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class MediaConnectFlow
        getter value : AWS::MediaConnect::MediaConnectFlowRouterOutputStreamDetails

        def initialize(@value : AWS::MediaConnect::MediaConnectFlowRouterOutputStreamDetails)
        end

        include Readers
        override_variant_reader(as_media_connect_flow, AWS::MediaConnect::MediaConnectFlowRouterOutputStreamDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::MediaConnectFlowRouterOutputStreamDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class MediaLiveInput
        getter value : AWS::MediaConnect::MediaLiveInputRouterOutputStreamDetails

        def initialize(@value : AWS::MediaConnect::MediaLiveInputRouterOutputStreamDetails)
        end

        include Readers
        override_variant_reader(as_media_live_input, AWS::MediaConnect::MediaLiveInputRouterOutputStreamDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::MediaLiveInputRouterOutputStreamDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration details for a router output stream that is represented
      # by a source endpoint.
      class SourceEndpoint
        getter value : AWS::MediaConnect::SourceEndpointRouterOutputStreamDetails

        def initialize(@value : AWS::MediaConnect::SourceEndpointRouterOutputStreamDetails)
        end

        include Readers
        override_variant_reader(as_source_endpoint, AWS::MediaConnect::SourceEndpointRouterOutputStreamDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SourceEndpointRouterOutputStreamDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Standard | Variants::MediaConnectFlow | Variants::MediaLiveInput | Variants::SourceEndpoint | Unknown

    define_variant_factories(
      {standard, Standard, AWS::MediaConnect::StandardRouterOutputStreamDetails},
      {media_connect_flow, MediaConnectFlow, AWS::MediaConnect::MediaConnectFlowRouterOutputStreamDetails},
      {media_live_input, MediaLiveInput, AWS::MediaConnect::MediaLiveInputRouterOutputStreamDetails},
      {source_endpoint, SourceEndpoint, AWS::MediaConnect::SourceEndpointRouterOutputStreamDetails},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "standard"         then Variants::Standard.new(pull)
                 when "mediaConnectFlow" then Variants::MediaConnectFlow.new(pull)
                 when "mediaLiveInput"   then Variants::MediaLiveInput.new(pull)
                 when "sourceEndpoint"   then Variants::SourceEndpoint.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RouterOutputStreamDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RouterOutputStreamDetails",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Standard         then "standard"
              in Variants::MediaConnectFlow then "mediaConnectFlow"
              in Variants::MediaLiveInput   then "mediaLiveInput"
              in Variants::SourceEndpoint   then "sourceEndpoint"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::RouterOutputStreamDetails::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::RouterOutputStreamDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::RouterOutputStreamDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::RouterOutputStreamDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::RouterOutputStreamDetails.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RouterOutputTier, RouterOutputTier,
    {Output100, "OUTPUT_100", ""},
    {Output50, "OUTPUT_50", ""},
    {Output20, "OUTPUT_20", ""},
    {Output500, "OUTPUT_500", ""},
    {Output250, "OUTPUT_250", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RouterOutputType, RouterOutputType,
    {Standard, "STANDARD", ""},
    {MediaconnectFlow, "MEDIACONNECT_FLOW", ""},
    {MedialiveInput, "MEDIALIVE_INPUT", ""},
    {SourceEndpoint, "SOURCE_ENDPOINT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RoutingScope, RoutingScope,
    {Regional, "REGIONAL", ""},
    {Global, "GLOBAL", ""},
  )

  # Metadata about the audio and video media that is part of the RTMP source
  # content. This includes details about the individual streams.
  class RtmpMediaInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the individual audio and video streams that make up the RTMP
    # source. This includes details about each stream's codec, resolution,
    # frame rate, audio channels, and other parameters.
    member streams : ::Array(AWS::MediaConnect::RtmpMediaStreamInfo), "streams", required: true

    define_shape_methods
  end

  # Information about a single audio or video stream that is part of an RTMP
  # source. This includes details about the stream type, codec, resolution,
  # frame rate, audio channels, and sample rate.
  class RtmpMediaStreamInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the stream.
    member stream_id : ::Int32, "streamId", required: true

    # **Required.**
    # The type of stream (for example, `VIDEO` or `AUDIO`).
    member stream_type : (AWS::MediaConnect::SourceMediaStreamType | ::String), "streamType", converter: AWS::MediaConnect::Converters::SourceMediaStreamType, required: true

    # **Required.**
    # The codec used for the stream.
    member codec : ::String, "codec", required: true

    # The number of video frames displayed per second. Used when the
    # `streamType` is `VIDEO`.
    member frame_rate : ::String, "frameRate"

    # The width and height dimensions of the video frame in pixels. Used
    # when the `streamType` is `VIDEO`.
    member frame_resolution : AWS::MediaConnect::FrameResolution, "frameResolution"

    # The method used to display video frames. Used when the `streamType` is
    # `VIDEO`.
    member scan_mode : (AWS::MediaConnect::ScanMode | ::String), "scanMode", converter: AWS::MediaConnect::Converters::ScanMode

    # The color signaling of the video stream. Used when the `streamType` is
    # `VIDEO`.
    member color : AWS::MediaConnect::ColorInformation, "color"

    # The number of audio channels in the stream. Used when the `streamType`
    # is `AUDIO`.
    member channels : ::Int32, "channels"

    # The number of audio samples captured per second. Used when the
    # `streamType` is `AUDIO`.
    member sample_rate : ::Int32, "sampleRate"

    # The sample bit size used by the audio stream. Used when the
    # `streamType` is `AUDIO`.
    member sample_size : ::Int32, "sampleSize"

    # The language of the audio stream. Used when the `streamType` is
    # `AUDIO`.
    member language : ::String, "language"

    define_shape_methods
  end

  # The configuration settings for the RTMP (Real-Time Messaging Protocol)
  # application and stream names.
  module RtmpPushNamingConfiguration
    module Readers
      define_variant_readers(
        {as_manual, Variants::Manual, AWS::MediaConnect::ManualRtmpPushNamingConfiguration},
        {as_automatic, Variants::Automatic, AWS::MediaConnect::AutomaticRtmpPushNamingConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The naming configuration where you specify the application and stream
      # names.
      class Manual
        getter value : AWS::MediaConnect::ManualRtmpPushNamingConfiguration

        def initialize(@value : AWS::MediaConnect::ManualRtmpPushNamingConfiguration)
        end

        include Readers
        override_variant_reader(as_manual, AWS::MediaConnect::ManualRtmpPushNamingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::ManualRtmpPushNamingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The naming configuration where MediaConnect generates the application
      # and stream names.
      class Automatic
        getter value : AWS::MediaConnect::AutomaticRtmpPushNamingConfiguration

        def initialize(@value : AWS::MediaConnect::AutomaticRtmpPushNamingConfiguration)
        end

        include Readers
        override_variant_reader(as_automatic, AWS::MediaConnect::AutomaticRtmpPushNamingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::AutomaticRtmpPushNamingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Manual | Variants::Automatic | Unknown

    define_variant_factories(
      {manual, Manual, AWS::MediaConnect::ManualRtmpPushNamingConfiguration},
      {automatic, Automatic, AWS::MediaConnect::AutomaticRtmpPushNamingConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "manual"    then Variants::Manual.new(pull)
                 when "automatic" then Variants::Automatic.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RtmpPushNamingConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RtmpPushNamingConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Manual    then "manual"
              in Variants::Automatic then "automatic"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::RtmpPushNamingConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::RtmpPushNamingConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::RtmpPushNamingConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::RtmpPushNamingConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::RtmpPushNamingConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::RtmpPushNamingType, RtmpPushNamingType,
    {Manual, "MANUAL", ""},
    {Automatic, "AUTOMATIC", ""},
  )

  # The settings for an output that pushes a stream to a destination using
  # the RTMP (Real-Time Messaging Protocol) protocol, or RTMPS (RTMP over
  # TLS) when TLS encryption is specified. These settings include the
  # application and stream names, and optional TLS encryption configuration.
  class RtmpPushOutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the RTMP application on the destination server. Together
    # with the stream name, the application name forms the RTMP URL path, in
    # the pattern `rtmp://destinationAddress/applicationName/streamName`.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # The name of the RTMP stream that the output publishes to the
    # destination application. The stream name forms the final segment of
    # the RTMP URL path.
    member stream_name : ::String, "streamName", required: true

    # The TLS encryption settings for the output. When you specify these
    # settings, the output uses RTMPS (RTMP over TLS) to establish a secure,
    # encrypted connection to the destination server.
    member tls_encryption : AWS::MediaConnect::TlsEncryption, "tlsEncryption"

    define_shape_methods
  end

  # The configuration settings for a router input using the RTMP (Real-Time
  # Messaging Protocol) protocol.
  class RtmpPushRouterInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port number for the RTMP protocol. The only valid value is `1935`.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The configuration settings for the application and stream names.
    member naming_configuration : AWS::MediaConnect::RtmpPushNamingConfiguration::Type, "namingConfiguration", converter: AWS::MediaConnect::RtmpPushNamingConfiguration, required: true

    # The naming type. If you specify it, it must match the naming
    # configuration.
    member naming_type : (AWS::MediaConnect::RtmpPushNamingType | ::String), "namingType", converter: AWS::MediaConnect::Converters::RtmpPushNamingType

    define_shape_methods
  end

  # The configuration settings for a router output that pushes a stream to a
  # destination using the RTMP (Real-Time Messaging Protocol) protocol, or
  # RTMPS (RTMP over TLS) when TLS encryption is specified. These settings
  # include the destination address and port, the application and stream
  # names, and optional TLS encryption configuration.
  class RtmpPushRouterOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IP address or hostname of the destination RTMP server that the
    # router output pushes the stream to. Provide only the server address;
    # specify the application and stream names separately.
    member destination_address : ::String, "destinationAddress", required: true

    # **Required.**
    # The TCP port on the destination RTMP server. For RTMP, valid values
    # range from `1024` to `65535`. For RTMPS (RTMP over TLS), valid values
    # are `443` or `1024` to `65535`. RTMP typically uses port `1935`, and
    # RTMPS typically uses port `443`.
    member destination_port : ::Int32, "destinationPort", required: true

    # **Required.**
    # The name of the RTMP application on the destination server. Together
    # with the stream name, the application name forms the RTMP URL path, in
    # the pattern `rtmp://destinationAddress/applicationName/streamName`.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # The name of the RTMP stream that the output publishes to the
    # destination application. The stream name forms the final segment of
    # the RTMP URL path.
    member stream_name : ::String, "streamName", required: true

    # The TLS encryption settings for the output. When you specify these
    # settings, the output uses RTMPS (RTMP over TLS) to establish a secure,
    # encrypted connection to the destination server.
    member tls_encryption : AWS::MediaConnect::TlsEncryption, "tlsEncryption"

    define_shape_methods
  end

  # The settings for the RTMP (Real-Time Messaging Protocol) source.
  class RtmpPushSourceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the RTMP application. Together with the stream name, the
    # application name forms the RTMP URL path, in the pattern
    # `rtmp://ingestAddress/applicationName/streamName`.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # The name of the RTMP stream. The stream name forms the final segment
    # of the RTMP URL path.
    member stream_name : ::String, "streamName", required: true

    # **Required.**
    # The naming type that the source uses. With `AUTOMATIC` naming,
    # MediaConnect generates the application and stream names.
    member naming_type : (AWS::MediaConnect::RtmpPushNamingType | ::String), "namingType", converter: AWS::MediaConnect::Converters::RtmpPushNamingType, required: true

    define_shape_methods
  end

  # Configuration details for an RTMP (Real-Time Messaging Protocol) router
  # input stream, including the application and stream names.
  class RtmpPushStreamDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the RTMP application.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # The name of the RTMP stream.
    member stream_name : ::String, "streamName", required: true

    define_shape_methods
  end

  # Information about the RTMP (Real-Time Messaging Protocol) source. This
  # includes the application name, the stream name, and metadata about the
  # audio and video streams.
  class RtmpSourceMetadataInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the RTMP application.
    member application_name : ::String, "applicationName"

    # The name of the RTMP stream.
    member stream_name : ::String, "streamName"

    # **Required.**
    # Information about the audio and video streams that are part of the
    # RTMP source.
    member media_info : AWS::MediaConnect::RtmpMediaInfo, "mediaInfo", required: true

    define_shape_methods
  end

  # The configuration settings for a Router Input using the RTP (Real-Time
  # Transport Protocol) protocol, including the port and forward error
  # correction state.
  class RtpRouterInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port number used for the RTP protocol in the router input
    # configuration.
    member port : ::Int32, "port", required: true

    # The state of forward error correction for the RTP protocol in the
    # router input configuration.
    member forward_error_correction : (AWS::MediaConnect::ForwardErrorCorrectionState | ::String), "forwardErrorCorrection", converter: AWS::MediaConnect::Converters::ForwardErrorCorrectionState

    define_shape_methods
  end

  # The configuration settings for a router output using the RTP (Real-Time
  # Transport Protocol) protocol, including the destination address and
  # port, and forward error correction state.
  class RtpRouterOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination IP address for the RTP protocol in the router output
    # configuration.
    member destination_address : ::String, "destinationAddress", required: true

    # **Required.**
    # The destination port number for the RTP protocol in the router output
    # configuration.
    member destination_port : ::Int32, "destinationPort", required: true

    # The state of forward error correction for the RTP protocol in the
    # router output configuration.
    member forward_error_correction : (AWS::MediaConnect::ForwardErrorCorrectionState | ::String), "forwardErrorCorrection", converter: AWS::MediaConnect::Converters::ForwardErrorCorrectionState

    define_shape_methods
  end

  # The configuration settings for a destination endpoint that uses the RTP
  # protocol.
  class RtpStandardDestinationEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IP address on which the destination endpoint receives content.
    member destination_address : ::String, "destinationAddress", required: true

    # **Required.**
    # The port on which the destination endpoint receives content. The valid
    # range is 1024 to 65531.
    member destination_ingest_port : ::Int32, "destinationIngestPort", required: true

    # **Required.**
    # Indicates whether forward error correction (FEC) is enabled for the
    # destination endpoint.
    member forward_error_correction_state : (AWS::MediaConnect::ForwardErrorCorrectionState | ::String), "forwardErrorCorrectionState", converter: AWS::MediaConnect::Converters::ForwardErrorCorrectionState, required: true

    define_shape_methods
  end

  # The configuration settings for a source endpoint that uses the RTP
  # protocol.
  class RtpStandardSourceEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port on the destination that receives the content. The valid range
    # is 3000 to 30000.
    member destination_ingest_port : ::Int32, "destinationIngestPort", required: true

    # **Required.**
    # Indicates whether forward error correction (FEC) is enabled for the
    # source endpoint.
    member forward_error_correction_state : (AWS::MediaConnect::ForwardErrorCorrectionState | ::String), "forwardErrorCorrectionState", converter: AWS::MediaConnect::Converters::ForwardErrorCorrectionState, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::ScanMode, ScanMode,
    {Progressive, "progressive", ""},
    {Interlace, "interlace", ""},
    {ProgressiveSegmentedFrame, "progressive-segmented-frame", ""},
  )

  # The configuration settings for transit encryption using Secrets Manager,
  # including the secret ARN and role ARN.
  class SecretsManagerEncryptionKeyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Secrets Manager secret used for transit encryption.
    member secret_arn : ::String, "secretArn", required: true

    # **Required.**
    # The ARN of the IAM role assumed by MediaConnect to access the Secrets
    # Manager secret.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # The endpoint encryption configuration for connections that use a key or
  # passphrase that you store in Secrets Manager.
  class SecretsManagerEndpointEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Secrets Manager secret that holds the key or passphrase used to
    # encrypt the connection.
    member encryption_secret : AWS::MediaConnect::EndpointEncryptionSecretConfiguration, "encryptionSecret", required: true

    # The type of secret used to encrypt the connection. Valid values
    # include the following:
    #
    # - `AES_128_KEY` – A 128-bit AES encryption key.
    # - `AES_192_KEY` – A 192-bit AES encryption key.
    # - `AES_256_KEY` – A 256-bit AES encryption key.
    # - `SRT_PASSPHRASE` – An SRT passphrase.
    member encryption_secret_type : (AWS::MediaConnect::EndpointEncryptionSecretType | ::String), "encryptionSecretType", converter: AWS::MediaConnect::Converters::EndpointEncryptionSecretType

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The service is currently unavailable or busy.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # The source configuration for cloud flows receiving a stream from a
  # bridge.
  class SetGatewayBridgeSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the bridge feeding this flow.
    member bridge_arn : ::String, "bridgeArn", required: true

    # The name of the VPC interface attachment to use for this bridge
    # source.
    member vpc_interface_attachment : AWS::MediaConnect::VpcInterfaceAttachment, "vpcInterfaceAttachment"

    define_shape_methods
  end

  # The settings for the RTMP (Real-Time Messaging Protocol) source.
  class SetRtmpPushSourceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration settings for the application and stream names.
    member naming_configuration : AWS::MediaConnect::RtmpPushNamingConfiguration::Type, "namingConfiguration", converter: AWS::MediaConnect::RtmpPushNamingConfiguration, required: true

    define_shape_methods
  end

  # The settings for the source of the flow.
  class SetSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of encryption that is used on the content ingested from this
    # source. Allowable encryption types: static-key.
    member decryption : AWS::MediaConnect::Encryption, "decryption"

    # A description for the source. This value is not used or seen outside
    # of the current MediaConnect account.
    member description : ::String, "description"

    # The ARN of the entitlement that allows you to subscribe to this flow.
    # The entitlement is set by the flow originator, and the ARN is
    # generated as part of the originator's flow.
    member entitlement_arn : ::String, "entitlementArn"

    # The port that the flow will be listening on for incoming content.
    member ingest_port : ::Int32, "ingestPort"

    # The smoothing max bitrate (in bps) for RIST, RTP, and RTP-FEC streams.
    member max_bitrate : ::Int32, "maxBitrate"

    # The maximum latency in milliseconds. This parameter applies only to
    # RIST-based and Zixi-based streams.
    member max_latency : ::Int32, "maxLatency"

    # The size of the buffer (in milliseconds) to use to sync incoming
    # source data.
    member max_sync_buffer : ::Int32, "maxSyncBuffer"

    # The media streams that are associated with the source, and the
    # parameters for those associations.
    member media_stream_source_configurations : ::Array(AWS::MediaConnect::MediaStreamSourceConfigurationRequest), "mediaStreamSourceConfigurations"

    # The minimum latency in milliseconds for SRT-based streams. In streams
    # that use the SRT protocol, this value that you set on your
    # MediaConnect source or output represents the minimal potential latency
    # of that connection. The latency of the stream is set to the highest
    # number between the sender’s minimum latency and the receiver’s
    # minimum latency.
    member min_latency : ::Int32, "minLatency"

    # The name of the source.
    member name : ::String, "name"

    # The protocol that is used by the source.
    #
    # **Note:**
    #
    # Elemental MediaConnect no longer supports the Fujitsu QoS protocol.
    # This reference is maintained for legacy purposes only.
    member protocol : (AWS::MediaConnect::Protocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::Protocol

    # The port that the flow uses to send outbound requests to initiate
    # connection with the sender.
    member sender_control_port : ::Int32, "senderControlPort"

    # The IP address that the flow communicates with to initiate connection
    # with the sender.
    member sender_ip_address : ::String, "senderIpAddress"

    # Source IP or domain name for SRT-caller protocol.
    member source_listener_address : ::String, "sourceListenerAddress"

    # Source port for SRT-caller protocol.
    member source_listener_port : ::Int32, "sourceListenerPort"

    # The stream ID that you want to use for this transport. This parameter
    # applies only to Zixi and SRT caller-based streams.
    member stream_id : ::String, "streamId"

    # The name of the VPC interface to use for this source.
    member vpc_interface_name : ::String, "vpcInterfaceName"

    # The range of IP addresses that should be allowed to contribute content
    # to your source. These IP addresses should be in the form of a
    # Classless Inter-Domain Routing (CIDR) block; for example, 10.0.0.0/16.
    member whitelist_cidr : ::String, "whitelistCidr"

    # The source configuration for cloud flows receiving a stream from a
    # bridge.
    member gateway_bridge_source : AWS::MediaConnect::SetGatewayBridgeSourceRequest, "gatewayBridgeSource"

    # The settings for the NDI® source. This includes the exact name of the
    # upstream NDI sender that you want to connect to your source.
    member ndi_source_settings : AWS::MediaConnect::NdiSourceSettings, "ndiSourceSettings"

    # The key-value pairs that can be used to tag and organize the source.
    member source_tags : ::Hash(::String, ::String), "sourceTags"

    # Indicates whether to enable or disable router integration when setting
    # a flow source.
    member router_integration_state : (AWS::MediaConnect::State | ::String), "routerIntegrationState", converter: AWS::MediaConnect::Converters::State

    # The decryption configuration for the flow source when router
    # integration is enabled. Specifies how the source content should be
    # decrypted when router integration is used.
    member router_integration_transit_decryption : AWS::MediaConnect::FlowTransitEncryption, "routerIntegrationTransitDecryption"

    # The settings for the RTMP (Real-Time Messaging Protocol) source.
    member rtmp_push_settings : AWS::MediaConnect::SetRtmpPushSourceSettings, "rtmpPushSettings"

    define_shape_methods
  end

  # Configures settings for the `SilentAudio` metric.
  class SilentAudio
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether the `SilentAudio` metric is enabled or disabled.
    member state : (AWS::MediaConnect::State | ::String), "state", converter: AWS::MediaConnect::Converters::State

    # Specifies the number of consecutive seconds of silence that triggers
    # an event or alert.
    member threshold_seconds : ::Int32, "thresholdSeconds"

    define_shape_methods
  end

  # Detects silent audio in the router input's source content and reports it
  # through a CloudWatch metric, an EventBridge event, and a router input
  # message.
  class SilentAudioConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether silent audio detection is enabled or disabled.
    member state : (AWS::MediaConnect::ContentQualityAnalysisState | ::String), "state", converter: AWS::MediaConnect::Converters::ContentQualityAnalysisState, required: true

    # **Required.**
    # The number of consecutive seconds of silence that MediaConnect must
    # detect before it reports an issue.
    member threshold_seconds : ::Int32, "thresholdSeconds", required: true

    define_shape_methods
  end

  # The configuration settings for remapping the identification numbers of
  # elementary streams and program identifiers of a single-program transport
  # stream.
  class SingleProgramTransportStreamPidMapConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ordered list of up to 32 rules that determine the action for each
    # elementary stream. MediaConnect applies the first rule that matches.
    member rules : ::Array(AWS::MediaConnect::PidMapRule), "rules", required: true

    # **Required.**
    # The action to apply to an elementary stream that doesn't match any
    # rule.
    member default_action : ::String, "defaultAction", required: true

    # The transport stream ID (TSID) settings for the router output. By
    # default, the router output passes through the TSID from the source.
    member transport_stream_id : AWS::MediaConnect::TransportStreamIdConfiguration::Type, "transportStreamId", converter: AWS::MediaConnect::TransportStreamIdConfiguration

    # The program number settings for the router output. By default, the
    # router output passes through the program number from the source.
    member program_number : AWS::MediaConnect::ProgramNumberConfiguration::Type, "programNumber", converter: AWS::MediaConnect::ProgramNumberConfiguration

    # The Program Map Table (PMT) PID settings for the router output. By
    # default, the router output passes through the PMT PID from the source.
    member program_map_table_pid : AWS::MediaConnect::ProgramMapTablePidConfiguration::Type, "programMapTablePid", converter: AWS::MediaConnect::ProgramMapTablePidConfiguration

    # The Program Clock Reference (PCR) PID settings for the router output.
    # By default, the router output passes through the PCR PID from the
    # source.
    member program_clock_reference_pid : AWS::MediaConnect::ProgramClockReferencePidConfiguration::Type, "programClockReferencePid", converter: AWS::MediaConnect::ProgramClockReferencePidConfiguration

    # The settings for automatic Packet ID (PID) assignment. The default
    # start PID is 512, with 32 PIDs per program.
    member auto : AWS::MediaConnect::AutoPidMapConfiguration, "auto"

    define_shape_methods
  end

  # The settings for the source of the flow.
  class Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Percentage from 0-100 of the data transfer cost to be billed to the
    # subscriber.
    member data_transfer_subscriber_fee_percent : ::Int32, "dataTransferSubscriberFeePercent"

    # The type of encryption that is used on the content ingested from this
    # source.
    member decryption : AWS::MediaConnect::Encryption, "decryption"

    # A description for the source. This value is not used or seen outside
    # of the current MediaConnect account.
    member description : ::String, "description"

    # The ARN of the entitlement that allows you to subscribe to content
    # that comes from another Amazon Web Services account. The entitlement
    # is set by the content originator and the ARN is generated as part of
    # the originator's flow.
    member entitlement_arn : ::String, "entitlementArn"

    # The IP address that the flow will be listening on for incoming
    # content.
    member ingest_ip : ::String, "ingestIp"

    # The port that the flow will be listening on for incoming content.
    member ingest_port : ::Int32, "ingestPort"

    # The media streams that are associated with the source, and the
    # parameters for those associations.
    member media_stream_source_configurations : ::Array(AWS::MediaConnect::MediaStreamSourceConfiguration), "mediaStreamSourceConfigurations"

    # **Required.**
    # The name of the source.
    member name : ::String, "name", required: true

    # The port that the flow uses to send outbound requests to initiate
    # connection with the sender.
    member sender_control_port : ::Int32, "senderControlPort"

    # The IP address that the flow communicates with to initiate connection
    # with the sender.
    member sender_ip_address : ::String, "senderIpAddress"

    # **Required.**
    # The ARN of the source.
    member source_arn : ::String, "sourceArn", required: true

    # Attributes related to the transport stream that are used in the
    # source.
    member transport : AWS::MediaConnect::Transport, "transport"

    # The name of the VPC interface that is used for this source.
    member vpc_interface_name : ::String, "vpcInterfaceName"

    # The range of IP addresses that should be allowed to contribute content
    # to your source. These IP addresses should be in the form of a
    # Classless Inter-Domain Routing (CIDR) block; for example, 10.0.0.0/16.
    member whitelist_cidr : ::String, "whitelistCidr"

    # The source configuration for cloud flows receiving a stream from a
    # bridge.
    member gateway_bridge_source : AWS::MediaConnect::GatewayBridgeSource, "gatewayBridgeSource"

    # The IP address of the device that is currently sending content to this
    # source.
    #
    # **Note:**
    #
    # - For sources that use protocols where you specify the origin (such as
    #   SRT Caller), this value matches the configured origin address.
    # - For sources that use listener protocols (such as SRT Listener or
    #   RTP), this value shows the address of the connected sender.
    # - Peer IP addresses aren't available for entitlements and CDI/ST2110
    #   sources.
    # - The peer IP address might not be visible for flows that haven't been
    #   started yet, or flows that were started before May 2025. In these
    #   cases, restart your flow to see the peer IP address.
    member peer_ip_address : ::String, "peerIpAddress"

    # Indicates if router integration is enabled or disabled on the flow
    # source.
    member router_integration_state : (AWS::MediaConnect::State | ::String), "routerIntegrationState", converter: AWS::MediaConnect::Converters::State

    # The decryption configuration for the flow source when router
    # integration is enabled.
    member router_integration_transit_decryption : AWS::MediaConnect::FlowTransitEncryption, "routerIntegrationTransitDecryption"

    # The ARN of the router output that's currently connected to this
    # source.
    member connected_router_output_arn : ::String, "connectedRouterOutputArn"

    define_shape_methods
  end

  # The details of a source endpoint in MediaConnect, including its
  # configuration, state, and connection details.
  class SourceEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the source endpoint.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the source endpoint.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the source endpoint.
    member id : ::String, "id", required: true

    # **Required.**
    # The description of the source endpoint.
    member description : ::String, "description", required: true

    # **Required.**
    # The name of the Amazon Web Services Region in which the source
    # endpoint is located.
    member region_name : ::String, "regionName", required: true

    # **Required.**
    # The date and time when the source endpoint was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the source endpoint was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The entity that manages the lifecycle of the source endpoint.
    member lifecycle_management : (AWS::MediaConnect::EndpointLifecycle | ::String), "lifecycleManagement", converter: AWS::MediaConnect::Converters::EndpointLifecycle, required: true

    # **Required.**
    # The status messages for the source endpoint.
    member messages : ::Array(AWS::MediaConnect::SourceEndpointMessage), "messages", required: true

    # **Required.**
    # The type of the source endpoint. Valid values include the following:
    #
    # - `STANDARD` – A source endpoint that represents an external source
    #   over a standard protocol, such as RTP, RIST, or SRT.
    # - `ROUTER_OUTPUT` – A source endpoint that represents a router
    #   output.
    member source_type : (AWS::MediaConnect::SourceEndpointType | ::String), "sourceType", converter: AWS::MediaConnect::Converters::SourceEndpointType, required: true

    # **Required.**
    # The configuration settings for the source endpoint.
    member configuration : AWS::MediaConnect::SourceEndpointConfiguration::Type, "configuration", converter: AWS::MediaConnect::SourceEndpointConfiguration, required: true

    # **Required.**
    # Indicates whether this account owns the source endpoint or consumes it
    # from another account through RAM.
    member resource_share_ownership : (AWS::MediaConnect::ResourceShareOwnership | ::String), "resourceShareOwnership", converter: AWS::MediaConnect::Converters::ResourceShareOwnership, required: true

    # **Required.**
    member resource_share_details : AWS::MediaConnect::ResourceShareDetails::Type, "resourceShareDetails", converter: AWS::MediaConnect::ResourceShareDetails, required: true

    # **Required.**
    # The registration state of the source endpoint. Valid values include
    # the following:
    #
    # - `REGISTERED` – The source endpoint is registered and ready to use.
    # - `REGISTERING` – MediaConnect is registering the source endpoint.
    # - `DEREGISTERING` – MediaConnect is deregistering the source
    #   endpoint.
    # - `REGISTRATION_FAILED` – MediaConnect couldn't register the source
    #   endpoint.
    member registration_state : (AWS::MediaConnect::SourceEndpointRegistrationState | ::String), "registrationState", converter: AWS::MediaConnect::Converters::SourceEndpointRegistrationState, required: true

    # **Required.**
    # The connection state of the source endpoint. Valid values include the
    # following:
    #
    # - `CONNECTED` – The source endpoint is connected to a destination
    #   endpoint.
    # - `DISCONNECTED` – The source endpoint isn't connected to a
    #   destination endpoint.
    # - `CONNECTING` – The source endpoint is connecting to a destination
    #   endpoint.
    # - `DISCONNECTING` – The source endpoint is disconnecting from a
    #   destination endpoint.
    member connection_state : (AWS::MediaConnect::SourceEndpointConnectionState | ::String), "connectionState", converter: AWS::MediaConnect::Converters::SourceEndpointConnectionState, required: true

    # **Required.**
    # The Amazon Resource Names (ARNs) of the destination endpoints that are
    # connected to the source endpoint.
    member connected_destinations : ::Array(::String), "connectedDestinations", required: true

    # **Required.**
    # The details of the resource that is associated with the source
    # endpoint.
    member associated_resource_details : AWS::MediaConnect::SourceEndpointAssociatedResourceDetails::Type, "associatedResourceDetails", converter: AWS::MediaConnect::SourceEndpointAssociatedResourceDetails, required: true

    # **Required.**
    # The tags associated with the source endpoint. Each tag is a key-value
    # pair.
    member tags : ::Hash(::String, ::String), "tags", required: true

    # The Availability Zone in which the source endpoint is located.
    member availability_zone : ::String, "availabilityZone"

    # The ID of the Availability Zone in which the source endpoint is
    # located.
    member availability_zone_id : ::String, "availabilityZoneId"

    # The connection details for the source endpoint.
    member connection_details : AWS::MediaConnect::SourceEndpointConnectionDetails::Type, "connectionDetails", converter: AWS::MediaConnect::SourceEndpointConnectionDetails

    # The type of encryption used for the source endpoint connection.
    member encryption_type : (AWS::MediaConnect::EndpointEncryptionType | ::String), "encryptionType", converter: AWS::MediaConnect::Converters::EndpointEncryptionType

    member encryption_configuration : AWS::MediaConnect::EndpointEncryptionConfiguration::Type, "encryptionConfiguration", converter: AWS::MediaConnect::EndpointEncryptionConfiguration

    define_shape_methods
  end

  # The details of the resource that is associated with a source endpoint.
  # This is a union type, so exactly one of its members is set, depending on
  # the type of the source endpoint.
  module SourceEndpointAssociatedResourceDetails
    module Readers
      define_variant_readers(
        {as_standard, Variants::Standard, AWS::MediaConnect::StandardSourceEndpointAssociatedResourceDetails},
        {as_router_output, Variants::RouterOutput, AWS::MediaConnect::RouterOutputSourceEndpointAssociatedResourceDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The associated resource details for a standard source endpoint.
      class Standard
        getter value : AWS::MediaConnect::StandardSourceEndpointAssociatedResourceDetails

        def initialize(@value : AWS::MediaConnect::StandardSourceEndpointAssociatedResourceDetails)
        end

        include Readers
        override_variant_reader(as_standard, AWS::MediaConnect::StandardSourceEndpointAssociatedResourceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::StandardSourceEndpointAssociatedResourceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The associated resource details for a source endpoint that represents
      # a router output.
      class RouterOutput
        getter value : AWS::MediaConnect::RouterOutputSourceEndpointAssociatedResourceDetails

        def initialize(@value : AWS::MediaConnect::RouterOutputSourceEndpointAssociatedResourceDetails)
        end

        include Readers
        override_variant_reader(as_router_output, AWS::MediaConnect::RouterOutputSourceEndpointAssociatedResourceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RouterOutputSourceEndpointAssociatedResourceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Standard | Variants::RouterOutput | Unknown

    define_variant_factories(
      {standard, Standard, AWS::MediaConnect::StandardSourceEndpointAssociatedResourceDetails},
      {router_output, RouterOutput, AWS::MediaConnect::RouterOutputSourceEndpointAssociatedResourceDetails},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "standard"     then Variants::Standard.new(pull)
                 when "routerOutput" then Variants::RouterOutput.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SourceEndpointAssociatedResourceDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SourceEndpointAssociatedResourceDetails",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Standard     then "standard"
              in Variants::RouterOutput then "routerOutput"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::SourceEndpointAssociatedResourceDetails::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::SourceEndpointAssociatedResourceDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::SourceEndpointAssociatedResourceDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::SourceEndpointAssociatedResourceDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::SourceEndpointAssociatedResourceDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # The configuration settings for a source endpoint. This is a union type, so
  # exactly one of its members is set, depending on the type of the source
  # endpoint.
  module SourceEndpointConfiguration
    module Readers
      define_variant_readers(
        {as_standard, Variants::Standard, AWS::MediaConnect::StandardSourceEndpointConfiguration},
        {as_router_output, Variants::RouterOutput, AWS::MediaConnect::RouterOutputSourceEndpointConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration settings for a standard source endpoint, which
      # represents an external source.
      class Standard
        getter value : AWS::MediaConnect::StandardSourceEndpointConfiguration

        def initialize(@value : AWS::MediaConnect::StandardSourceEndpointConfiguration)
        end

        include Readers
        override_variant_reader(as_standard, AWS::MediaConnect::StandardSourceEndpointConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::StandardSourceEndpointConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration settings for a source endpoint that represents a
      # router output.
      class RouterOutput
        getter value : AWS::MediaConnect::RouterOutputSourceEndpointConfiguration

        def initialize(@value : AWS::MediaConnect::RouterOutputSourceEndpointConfiguration)
        end

        include Readers
        override_variant_reader(as_router_output, AWS::MediaConnect::RouterOutputSourceEndpointConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RouterOutputSourceEndpointConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Standard | Variants::RouterOutput | Unknown

    define_variant_factories(
      {standard, Standard, AWS::MediaConnect::StandardSourceEndpointConfiguration},
      {router_output, RouterOutput, AWS::MediaConnect::RouterOutputSourceEndpointConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "standard"     then Variants::Standard.new(pull)
                 when "routerOutput" then Variants::RouterOutput.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SourceEndpointConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SourceEndpointConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Standard     then "standard"
              in Variants::RouterOutput then "routerOutput"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::SourceEndpointConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::SourceEndpointConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::SourceEndpointConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::SourceEndpointConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::SourceEndpointConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The connection details for a source endpoint. After the source endpoint
  # connects to a destination endpoint, MediaConnect populates these details
  # to describe the connected destination and how the source delivers content
  # to it. This is a union type, so exactly one of its members is set,
  # depending on the source endpoint type.
  module SourceEndpointConnectionDetails
    module Readers
      define_variant_readers(
        {as_standard, Variants::Standard, AWS::MediaConnect::StandardSourceEndpointConnectionDetails},
        {as_router_output, Variants::RouterOutput, AWS::MediaConnect::RouterOutputSourceEndpointConnectionDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The connection details for a standard source endpoint.
      class Standard
        getter value : AWS::MediaConnect::StandardSourceEndpointConnectionDetails

        def initialize(@value : AWS::MediaConnect::StandardSourceEndpointConnectionDetails)
        end

        include Readers
        override_variant_reader(as_standard, AWS::MediaConnect::StandardSourceEndpointConnectionDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::StandardSourceEndpointConnectionDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The connection details for a source endpoint that represents a router
      # output.
      class RouterOutput
        getter value : AWS::MediaConnect::RouterOutputSourceEndpointConnectionDetails

        def initialize(@value : AWS::MediaConnect::RouterOutputSourceEndpointConnectionDetails)
        end

        include Readers
        override_variant_reader(as_router_output, AWS::MediaConnect::RouterOutputSourceEndpointConnectionDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RouterOutputSourceEndpointConnectionDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Standard | Variants::RouterOutput | Unknown

    define_variant_factories(
      {standard, Standard, AWS::MediaConnect::StandardSourceEndpointConnectionDetails},
      {router_output, RouterOutput, AWS::MediaConnect::RouterOutputSourceEndpointConnectionDetails},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "standard"     then Variants::Standard.new(pull)
                 when "routerOutput" then Variants::RouterOutput.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SourceEndpointConnectionDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SourceEndpointConnectionDetails",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Standard     then "standard"
              in Variants::RouterOutput then "routerOutput"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::SourceEndpointConnectionDetails::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::SourceEndpointConnectionDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::SourceEndpointConnectionDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::SourceEndpointConnectionDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::SourceEndpointConnectionDetails.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::SourceEndpointConnectionState, SourceEndpointConnectionState,
    {Connected, "CONNECTED", ""},
    {Disconnected, "DISCONNECTED", ""},
    {Connecting, "CONNECTING", ""},
    {Disconnecting, "DISCONNECTING", ""},
  )

  # A filter to apply when listing source endpoints. This is a union type, so
  # exactly one of its members is set.
  module SourceEndpointFilter
    module Readers
      define_variant_readers(
        {as_region_names, Variants::RegionNames, ::Array(::String)},
        {as_source_types, Variants::SourceTypes, ::Array((AWS::MediaConnect::SourceEndpointType | ::String))},
        {as_name_contains, Variants::NameContains, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filters the results to source endpoints in the specified Amazon Web
      # Services Regions.
      class RegionNames
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_region_names, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filters the results to source endpoints of the specified types.
      class SourceTypes
        getter value : ::Array((AWS::MediaConnect::SourceEndpointType | ::String))

        def initialize(@value : ::Array((AWS::MediaConnect::SourceEndpointType | ::String)))
        end

        include Readers
        override_variant_reader(as_source_types, ::Array((AWS::MediaConnect::SourceEndpointType | ::String)))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of (AWS::MediaConnect::SourceEndpointType | ::String)
          pull.read_array { arr << AWS::MediaConnect::Converters::SourceEndpointType.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          ::JSON::ArrayConverter(AWS::MediaConnect::Converters::SourceEndpointType).to_json(value, json)
        end
      end

      # Filters the results to source endpoints whose names contain the
      # specified strings.
      class NameContains
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_name_contains, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RegionNames | Variants::SourceTypes | Variants::NameContains | Unknown

    define_variant_factories(
      {region_names, RegionNames, ::Array(::String)},
      {source_types, SourceTypes, ::Array((AWS::MediaConnect::SourceEndpointType | ::String))},
      {name_contains, NameContains, ::Array(::String)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "regionNames"  then Variants::RegionNames.new(pull)
                 when "sourceTypes"  then Variants::SourceTypes.new(pull)
                 when "nameContains" then Variants::NameContains.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SourceEndpointFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SourceEndpointFilter",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::RegionNames  then "regionNames"
              in Variants::SourceTypes  then "sourceTypes"
              in Variants::NameContains then "nameContains"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::SourceEndpointFilter::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::SourceEndpointFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::SourceEndpointFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::SourceEndpointFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::SourceEndpointFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # A status message for a source endpoint.
  class SourceEndpointMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message code.
    member code : ::String, "code", required: true

    # **Required.**
    # The message text.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::SourceEndpointNetworkingType, SourceEndpointNetworkingType,
    {Public, "PUBLIC", ""},
    {Vpc, "VPC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::SourceEndpointProtocol, SourceEndpointProtocol,
    {Rtp, "RTP", ""},
    {Rist, "RIST", ""},
    {SrtCaller, "SRT_CALLER", ""},
    {SrtListener, "SRT_LISTENER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::SourceEndpointRegistrationState, SourceEndpointRegistrationState,
    {Registered, "REGISTERED", ""},
    {Registering, "REGISTERING", ""},
    {Deregistering, "DEREGISTERING", ""},
    {RegistrationFailed, "REGISTRATION_FAILED", ""},
  )

  # Configuration settings for a router output that is represented by a
  # source endpoint.
  class SourceEndpointRouterOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The entity that manages the lifecycle of the associated source
    # endpoint. Valid values include the following:
    #
    # - `MANAGED` – MediaConnect manages the lifecycle of the associated
    #   source endpoint.
    # - `UNMANAGED` – You manage the lifecycle of the associated source
    #   endpoint.
    member endpoint_lifecycle_management : (AWS::MediaConnect::EndpointLifecycle | ::String), "endpointLifecycleManagement", converter: AWS::MediaConnect::Converters::EndpointLifecycle, required: true

    # **Required.**
    member destination_transit_encryption : AWS::MediaConnect::EndpointEncryptionConfiguration::Type, "destinationTransitEncryption", converter: AWS::MediaConnect::EndpointEncryptionConfiguration, required: true

    # The type of transit encryption applied to the destination content that
    # this router output sends. Valid values include the following:
    #
    # - `SECRETS_MANAGER` – The encryption key or passphrase is stored in
    #   Secrets Manager.
    # - `AUTOMATIC` – MediaConnect determines the encryption key when the
    #   endpoint connects.
    member destination_transit_encryption_type : (AWS::MediaConnect::EndpointEncryptionType | ::String), "destinationTransitEncryptionType", converter: AWS::MediaConnect::Converters::EndpointEncryptionType

    define_shape_methods
  end

  # Configuration details for a router output stream that is represented by
  # a source endpoint.
  class SourceEndpointRouterOutputStreamDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct SourceEndpointServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request would cause you to exceed a service quota for source
  # endpoints. Delete unused source endpoints or request a quota increase,
  # then try your request again.
  class SourceEndpointServiceQuotaExceededException < ServiceError
    json_error SourceEndpointServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::SourceEndpointType, SourceEndpointType,
    {Standard, "STANDARD", ""},
    {RouterOutput, "ROUTER_OUTPUT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::SourceMediaStreamType, SourceMediaStreamType,
    {Video, "VIDEO", ""},
    {Audio, "AUDIO", ""},
    {Data, "DATA", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # The priority you want to assign to a source. You can have a primary
  # stream and a backup stream or two equally prioritized streams.
  class SourcePriority
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the source you choose as the primary source for this flow.
    member primary_source : ::String, "primarySource"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::SourceType, SourceType,
    {Owned, "OWNED", ""},
    {Entitled, "ENTITLED", ""},
  )

  # The configuration settings for a router input using the SRT (Secure
  # Reliable Transport) protocol in caller mode, including the source
  # address and port, minimum latency, stream ID, and decryption key
  # configuration.
  class SrtCallerRouterInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source IP address for the SRT protocol in caller mode.
    member source_address : ::String, "sourceAddress", required: true

    # **Required.**
    # The source port number for the SRT protocol in caller mode.
    member source_port : ::Int32, "sourcePort", required: true

    # **Required.**
    # The minimum latency in milliseconds for the SRT protocol in caller
    # mode.
    member minimum_latency_milliseconds : ::Int64, "minimumLatencyMilliseconds", required: true

    # The stream ID for the SRT protocol in caller mode.
    member stream_id : ::String, "streamId"

    # Specifies the decryption settings for an SRT caller input, including
    # the encryption key configuration and associated parameters.
    member decryption_configuration : AWS::MediaConnect::SrtDecryptionConfiguration, "decryptionConfiguration"

    define_shape_methods
  end

  # The configuration settings for a router output using the SRT (Secure
  # Reliable Transport) protocol in caller mode, including the destination
  # address and port, minimum latency, stream ID, and encryption key
  # configuration.
  class SrtCallerRouterOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination IP address for the SRT protocol in caller mode.
    member destination_address : ::String, "destinationAddress", required: true

    # **Required.**
    # The destination port number for the SRT protocol in caller mode.
    member destination_port : ::Int32, "destinationPort", required: true

    # **Required.**
    # The minimum latency in milliseconds for the SRT protocol in caller
    # mode.
    member minimum_latency_milliseconds : ::Int64, "minimumLatencyMilliseconds", required: true

    # The stream ID for the SRT protocol in caller mode.
    member stream_id : ::String, "streamId"

    # Defines the encryption settings for an SRT caller output, including
    # the encryption key configuration and associated parameters.
    member encryption_configuration : AWS::MediaConnect::SrtEncryptionConfiguration, "encryptionConfiguration"

    define_shape_methods
  end

  # The configuration settings for a destination endpoint that uses SRT in
  # caller mode.
  class SrtCallerStandardDestinationEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port on which the source listens for the connection. The valid
    # range is 3000 to 30000.
    member source_listener_port : ::Int32, "sourceListenerPort", required: true

    # **Required.**
    # The minimum latency, in milliseconds, for the SRT connection. The
    # valid range is 10 to 10000.
    member minimum_latency_milliseconds : ::Int64, "minimumLatencyMilliseconds", required: true

    member encryption_passphrase : AWS::MediaConnect::EndpointEncryptionSecretConfiguration, "encryptionPassphrase"

    define_shape_methods
  end

  # The configuration settings for a source endpoint that uses SRT in caller
  # mode.
  class SrtCallerStandardSourceEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port on which the destination listens for the connection. The
    # valid range is 3000 to 30000.
    member destination_ingest_port : ::Int32, "destinationIngestPort", required: true

    # **Required.**
    # The minimum latency, in milliseconds, for the SRT connection. The
    # valid range is 10 to 10000.
    member minimum_latency_milliseconds : ::Int64, "minimumLatencyMilliseconds", required: true

    member encryption_passphrase : AWS::MediaConnect::EndpointEncryptionSecretConfiguration, "encryptionPassphrase"

    define_shape_methods
  end

  # Contains the configuration settings for decrypting SRT streams,
  # including the encryption key details and decryption parameters.
  class SrtDecryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the encryption key configuration used for decrypting SRT
    # streams, including the key source and associated credentials.
    member encryption_key : AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration, "encryptionKey", required: true

    define_shape_methods
  end

  # Contains the configuration settings for encrypting SRT streams,
  # including the encryption key details and encryption parameters.
  class SrtEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the encryption key configuration used for encrypting SRT
    # streams, including the key source and associated credentials.
    member encryption_key : AWS::MediaConnect::SecretsManagerEncryptionKeyConfiguration, "encryptionKey", required: true

    define_shape_methods
  end

  # The configuration settings for a router input using the SRT (Secure
  # Reliable Transport) protocol in listener mode, including the port,
  # minimum latency, and decryption key configuration.
  class SrtListenerRouterInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port number for the SRT protocol in listener mode.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The minimum latency in milliseconds for the SRT protocol in listener
    # mode.
    member minimum_latency_milliseconds : ::Int64, "minimumLatencyMilliseconds", required: true

    # Specifies the decryption settings for an SRT listener input, including
    # the encryption key configuration and associated parameters.
    member decryption_configuration : AWS::MediaConnect::SrtDecryptionConfiguration, "decryptionConfiguration"

    define_shape_methods
  end

  # The configuration settings for a router output using the SRT (Secure
  # Reliable Transport) protocol in listener mode, including the port,
  # minimum latency, and encryption key configuration.
  class SrtListenerRouterOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port number for the SRT protocol in listener mode.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The minimum latency in milliseconds for the SRT protocol in listener
    # mode.
    member minimum_latency_milliseconds : ::Int64, "minimumLatencyMilliseconds", required: true

    # Defines the encryption settings for an SRT listener output, including
    # the encryption key configuration and associated parameters.
    member encryption_configuration : AWS::MediaConnect::SrtEncryptionConfiguration, "encryptionConfiguration"

    define_shape_methods
  end

  # The configuration settings for a destination endpoint that uses SRT in
  # listener mode.
  class SrtListenerStandardDestinationEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IP address on which the destination endpoint listens for incoming
    # connections.
    member destination_address : ::String, "destinationAddress", required: true

    # **Required.**
    # The port on which the destination endpoint listens for incoming
    # connections. The valid range is 0 to 65531.
    member destination_ingest_port : ::Int32, "destinationIngestPort", required: true

    # **Required.**
    # The minimum latency, in milliseconds, for the SRT connection. The
    # valid range is 10 to 10000.
    member minimum_latency_milliseconds : ::Int64, "minimumLatencyMilliseconds", required: true

    # The stream ID that identifies the content for the SRT connection.
    member stream_id : ::String, "streamId"

    member encryption_passphrase : AWS::MediaConnect::EndpointEncryptionSecretConfiguration, "encryptionPassphrase"

    define_shape_methods
  end

  # The configuration settings for a source endpoint that uses SRT in
  # listener mode.
  class SrtListenerStandardSourceEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port that the source endpoint listens on for incoming connections.
    # The valid range is 1024 to 65535.
    member source_listener_port : ::Int32, "sourceListenerPort", required: true

    # **Required.**
    # The IP address that the source endpoint listens on for incoming
    # connections.
    member source_address : ::String, "sourceAddress", required: true

    # **Required.**
    # The minimum latency, in milliseconds, for the SRT connection. The
    # valid range is 10 to 10000.
    member minimum_latency_milliseconds : ::Int64, "minimumLatencyMilliseconds", required: true

    # The stream ID that identifies the content for the SRT connection.
    member stream_id : ::String, "streamId"

    member encryption_passphrase : AWS::MediaConnect::EndpointEncryptionSecretConfiguration, "encryptionPassphrase"

    define_shape_methods
  end

  # The associated resource details for a standard destination endpoint.
  # This type does not require any additional settings.
  class StandardDestinationEndpointAssociatedResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The configuration settings for a standard destination endpoint.
  class StandardDestinationEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the destination endpoint.
    member name : ::String, "name", required: true

    # **Required.**
    # The networking configuration for the destination endpoint, which
    # determines whether it is publicly accessible or in a virtual private
    # cloud (VPC).
    member destination_networking_configuration : AWS::MediaConnect::StandardDestinationEndpointNetworkingConfiguration::Type, "destinationNetworkingConfiguration", converter: AWS::MediaConnect::StandardDestinationEndpointNetworkingConfiguration, required: true

    # **Required.**
    # The protocol configuration for the destination endpoint.
    member protocol_configuration : AWS::MediaConnect::StandardDestinationEndpointProtocolConfiguration::Type, "protocolConfiguration", converter: AWS::MediaConnect::StandardDestinationEndpointProtocolConfiguration, required: true

    # The networking type of the destination endpoint. Valid values include
    # the following:
    #
    # - `PUBLIC` – The destination endpoint is publicly accessible.
    # - `VPC` – The destination endpoint is in a virtual private cloud
    #   (VPC).
    member destination_networking_type : (AWS::MediaConnect::DestinationEndpointNetworkingType | ::String), "destinationNetworkingType", converter: AWS::MediaConnect::Converters::DestinationEndpointNetworkingType

    # The protocol used by the destination endpoint. Valid values include
    # the following:
    #
    # - `RTP` – Real-time Transport Protocol.
    # - `RIST` – Reliable Internet Stream Transport.
    # - `SRT_CALLER` – Secure Reliable Transport (SRT) in caller mode.
    # - `SRT_LISTENER` – Secure Reliable Transport (SRT) in listener mode.
    member protocol : (AWS::MediaConnect::DestinationEndpointProtocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::DestinationEndpointProtocol

    define_shape_methods
  end

  # The connection details for a standard destination endpoint.
  class StandardDestinationEndpointConnectionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP address of the source that is connected to the destination
    # endpoint.
    member source_ip_address : ::String, "sourceIpAddress"

    # The port on which the source listens for the connection.
    member source_listener_port : ::Int32, "sourceListenerPort"

    # The type of encryption that the source uses for the connection.
    member source_encryption_type : (AWS::MediaConnect::EndpointEncryptionType | ::String), "sourceEncryptionType", converter: AWS::MediaConnect::Converters::EndpointEncryptionType

    member source_encryption_configuration : AWS::MediaConnect::EndpointEncryptionConfiguration::Type, "sourceEncryptionConfiguration", converter: AWS::MediaConnect::EndpointEncryptionConfiguration

    # The type of the connected source endpoint.
    member source_endpoint_type : (AWS::MediaConnect::SourceEndpointType | ::String), "sourceEndpointType", converter: AWS::MediaConnect::Converters::SourceEndpointType

    define_shape_methods
  end

  # The networking configuration for a standard destination endpoint. This is
  # a union type, so exactly one of its members is set: `public` for a
  # publicly accessible endpoint, or `vpc` for an endpoint in a virtual
  # private cloud (VPC).
  module StandardDestinationEndpointNetworkingConfiguration
    module Readers
      define_variant_readers(
        {as_public, Variants::Public, AWS::MediaConnect::PublicDestinationEndpointNetworkingConfiguration},
        {as_vpc, Variants::Vpc, AWS::MediaConnect::VpcDestinationEndpointNetworkingConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for a publicly accessible destination endpoint.
      class Public
        getter value : AWS::MediaConnect::PublicDestinationEndpointNetworkingConfiguration

        def initialize(@value : AWS::MediaConnect::PublicDestinationEndpointNetworkingConfiguration)
        end

        include Readers
        override_variant_reader(as_public, AWS::MediaConnect::PublicDestinationEndpointNetworkingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::PublicDestinationEndpointNetworkingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for a destination endpoint in a virtual private
      # cloud (VPC).
      class Vpc
        getter value : AWS::MediaConnect::VpcDestinationEndpointNetworkingConfiguration

        def initialize(@value : AWS::MediaConnect::VpcDestinationEndpointNetworkingConfiguration)
        end

        include Readers
        override_variant_reader(as_vpc, AWS::MediaConnect::VpcDestinationEndpointNetworkingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::VpcDestinationEndpointNetworkingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Public | Variants::Vpc | Unknown

    define_variant_factories(
      {public, Public, AWS::MediaConnect::PublicDestinationEndpointNetworkingConfiguration},
      {vpc, Vpc, AWS::MediaConnect::VpcDestinationEndpointNetworkingConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "public" then Variants::Public.new(pull)
                 when "vpc"    then Variants::Vpc.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StandardDestinationEndpointNetworkingConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StandardDestinationEndpointNetworkingConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Public then "public"
              in Variants::Vpc    then "vpc"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::StandardDestinationEndpointNetworkingConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::StandardDestinationEndpointNetworkingConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::StandardDestinationEndpointNetworkingConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::StandardDestinationEndpointNetworkingConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::StandardDestinationEndpointNetworkingConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The protocol configuration for a standard destination endpoint. This is a
  # union type, so exactly one of its members is set, depending on the
  # protocol that the destination endpoint uses.
  module StandardDestinationEndpointProtocolConfiguration
    module Readers
      define_variant_readers(
        {as_rist, Variants::Rist, AWS::MediaConnect::RistStandardDestinationEndpointConfiguration},
        {as_srt_listener, Variants::SrtListener, AWS::MediaConnect::SrtListenerStandardDestinationEndpointConfiguration},
        {as_srt_caller, Variants::SrtCaller, AWS::MediaConnect::SrtCallerStandardDestinationEndpointConfiguration},
        {as_rtp, Variants::Rtp, AWS::MediaConnect::RtpStandardDestinationEndpointConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration settings for a destination endpoint that uses the
      # RIST protocol.
      class Rist
        getter value : AWS::MediaConnect::RistStandardDestinationEndpointConfiguration

        def initialize(@value : AWS::MediaConnect::RistStandardDestinationEndpointConfiguration)
        end

        include Readers
        override_variant_reader(as_rist, AWS::MediaConnect::RistStandardDestinationEndpointConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RistStandardDestinationEndpointConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration settings for a destination endpoint that uses SRT in
      # listener mode.
      class SrtListener
        getter value : AWS::MediaConnect::SrtListenerStandardDestinationEndpointConfiguration

        def initialize(@value : AWS::MediaConnect::SrtListenerStandardDestinationEndpointConfiguration)
        end

        include Readers
        override_variant_reader(as_srt_listener, AWS::MediaConnect::SrtListenerStandardDestinationEndpointConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SrtListenerStandardDestinationEndpointConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration settings for a destination endpoint that uses SRT in
      # caller mode.
      class SrtCaller
        getter value : AWS::MediaConnect::SrtCallerStandardDestinationEndpointConfiguration

        def initialize(@value : AWS::MediaConnect::SrtCallerStandardDestinationEndpointConfiguration)
        end

        include Readers
        override_variant_reader(as_srt_caller, AWS::MediaConnect::SrtCallerStandardDestinationEndpointConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SrtCallerStandardDestinationEndpointConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration settings for a destination endpoint that uses the
      # RTP protocol.
      class Rtp
        getter value : AWS::MediaConnect::RtpStandardDestinationEndpointConfiguration

        def initialize(@value : AWS::MediaConnect::RtpStandardDestinationEndpointConfiguration)
        end

        include Readers
        override_variant_reader(as_rtp, AWS::MediaConnect::RtpStandardDestinationEndpointConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RtpStandardDestinationEndpointConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Rist | Variants::SrtListener | Variants::SrtCaller | Variants::Rtp | Unknown

    define_variant_factories(
      {rist, Rist, AWS::MediaConnect::RistStandardDestinationEndpointConfiguration},
      {srt_listener, SrtListener, AWS::MediaConnect::SrtListenerStandardDestinationEndpointConfiguration},
      {srt_caller, SrtCaller, AWS::MediaConnect::SrtCallerStandardDestinationEndpointConfiguration},
      {rtp, Rtp, AWS::MediaConnect::RtpStandardDestinationEndpointConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "rist"        then Variants::Rist.new(pull)
                 when "srtListener" then Variants::SrtListener.new(pull)
                 when "srtCaller"   then Variants::SrtCaller.new(pull)
                 when "rtp"         then Variants::Rtp.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StandardDestinationEndpointProtocolConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StandardDestinationEndpointProtocolConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Rist        then "rist"
              in Variants::SrtListener then "srtListener"
              in Variants::SrtCaller   then "srtCaller"
              in Variants::Rtp         then "rtp"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::StandardDestinationEndpointProtocolConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::StandardDestinationEndpointProtocolConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::StandardDestinationEndpointProtocolConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::StandardDestinationEndpointProtocolConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::StandardDestinationEndpointProtocolConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The configuration settings for a standard router input, including the
  # protocol, protocol-specific configuration, network interface, and
  # availability zone.
  class StandardRouterInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the network interface associated
    # with the standard router input.
    member network_interface_arn : ::String, "networkInterfaceArn", required: true

    # **Required.**
    # The configuration settings for the protocol used by the standard
    # router input.
    member protocol_configuration : AWS::MediaConnect::RouterInputProtocolConfiguration::Type, "protocolConfiguration", converter: AWS::MediaConnect::RouterInputProtocolConfiguration, required: true

    # The protocol used by the standard router input.
    member protocol : (AWS::MediaConnect::RouterInputProtocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::RouterInputProtocol

    define_shape_methods
  end

  # Configuration details for a standard router input stream type.
  class StandardRouterInputStreamDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source IP address for the standard router input stream.
    member source_ip_address : ::String, "sourceIpAddress"

    # The RTMP stream details for the standard router input stream,
    # including the application and stream names.
    member rtmp_push : AWS::MediaConnect::RtmpPushStreamDetails, "rtmpPush"

    define_shape_methods
  end

  # The configuration settings for a standard router output, including the
  # protocol, protocol-specific configuration, network interface, and
  # availability zone.
  class StandardRouterOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the network interface associated
    # with the standard router output.
    member network_interface_arn : ::String, "networkInterfaceArn", required: true

    # **Required.**
    # The configuration settings for the protocol used by the standard
    # router output.
    member protocol_configuration : AWS::MediaConnect::RouterOutputProtocolConfiguration::Type, "protocolConfiguration", converter: AWS::MediaConnect::RouterOutputProtocolConfiguration, required: true

    # The protocol used by the standard router output.
    member protocol : (AWS::MediaConnect::RouterOutputProtocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::RouterOutputProtocol

    define_shape_methods
  end

  # Configuration details for a standard router output stream type. Contains
  # information about the destination IP address and connection state for
  # basic output routing.
  class StandardRouterOutputStreamDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP address where the output stream will be sent. This is the
    # destination address that will receive the routed media content.
    member destination_ip_address : ::String, "destinationIpAddress"

    define_shape_methods
  end

  # The associated resource details for a standard source endpoint. This
  # type does not require any additional settings.
  class StandardSourceEndpointAssociatedResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The configuration settings for a standard source endpoint.
  class StandardSourceEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the source endpoint.
    member name : ::String, "name", required: true

    # **Required.**
    # The networking configuration for the source endpoint, which determines
    # whether it is publicly accessible or in a virtual private cloud (VPC).
    member source_networking_configuration : AWS::MediaConnect::StandardSourceEndpointNetworkingConfiguration::Type, "sourceNetworkingConfiguration", converter: AWS::MediaConnect::StandardSourceEndpointNetworkingConfiguration, required: true

    # **Required.**
    # The protocol configuration for the source endpoint.
    member protocol_configuration : AWS::MediaConnect::StandardSourceEndpointProtocolConfiguration::Type, "protocolConfiguration", converter: AWS::MediaConnect::StandardSourceEndpointProtocolConfiguration, required: true

    # The networking type of the source endpoint. Valid values include the
    # following:
    #
    # - `PUBLIC` – The source endpoint is publicly accessible.
    # - `VPC` – The source endpoint is in a virtual private cloud (VPC).
    member source_networking_type : (AWS::MediaConnect::SourceEndpointNetworkingType | ::String), "sourceNetworkingType", converter: AWS::MediaConnect::Converters::SourceEndpointNetworkingType

    # The protocol used by the source endpoint. Valid values include the
    # following:
    #
    # - `RTP` – Real-time Transport Protocol.
    # - `RIST` – Reliable Internet Stream Transport.
    # - `SRT_CALLER` – Secure Reliable Transport (SRT) in caller mode.
    # - `SRT_LISTENER` – Secure Reliable Transport (SRT) in listener mode.
    member protocol : (AWS::MediaConnect::SourceEndpointProtocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::SourceEndpointProtocol

    define_shape_methods
  end

  # The connection details for a standard source endpoint.
  class StandardSourceEndpointConnectionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP address of the destination that receives the content.
    member destination_ip_address : ::String, "destinationIpAddress"

    # The port on the destination that receives the content.
    member destination_ingest_port : ::Int32, "destinationIngestPort"

    # The type of decryption that the destination uses for the connection.
    member destination_decryption_type : (AWS::MediaConnect::EndpointEncryptionType | ::String), "destinationDecryptionType", converter: AWS::MediaConnect::Converters::EndpointEncryptionType

    member destination_decryption_configuration : AWS::MediaConnect::EndpointEncryptionConfiguration::Type, "destinationDecryptionConfiguration", converter: AWS::MediaConnect::EndpointEncryptionConfiguration

    # The type of the connected destination endpoint.
    member destination_endpoint_type : (AWS::MediaConnect::DestinationEndpointType | ::String), "destinationEndpointType", converter: AWS::MediaConnect::Converters::DestinationEndpointType

    define_shape_methods
  end

  # The networking configuration for a standard source endpoint. This is a
  # union type, so exactly one of its members is set: `public` for a publicly
  # accessible endpoint, or `vpc` for an endpoint in a virtual private cloud
  # (VPC).
  module StandardSourceEndpointNetworkingConfiguration
    module Readers
      define_variant_readers(
        {as_public, Variants::Public, AWS::MediaConnect::PublicSourceEndpointNetworkingConfiguration},
        {as_vpc, Variants::Vpc, AWS::MediaConnect::VpcSourceEndpointNetworkingConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for a publicly accessible source endpoint.
      class Public
        getter value : AWS::MediaConnect::PublicSourceEndpointNetworkingConfiguration

        def initialize(@value : AWS::MediaConnect::PublicSourceEndpointNetworkingConfiguration)
        end

        include Readers
        override_variant_reader(as_public, AWS::MediaConnect::PublicSourceEndpointNetworkingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::PublicSourceEndpointNetworkingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for a source endpoint in a virtual private cloud
      # (VPC).
      class Vpc
        getter value : AWS::MediaConnect::VpcSourceEndpointNetworkingConfiguration

        def initialize(@value : AWS::MediaConnect::VpcSourceEndpointNetworkingConfiguration)
        end

        include Readers
        override_variant_reader(as_vpc, AWS::MediaConnect::VpcSourceEndpointNetworkingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::VpcSourceEndpointNetworkingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Public | Variants::Vpc | Unknown

    define_variant_factories(
      {public, Public, AWS::MediaConnect::PublicSourceEndpointNetworkingConfiguration},
      {vpc, Vpc, AWS::MediaConnect::VpcSourceEndpointNetworkingConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "public" then Variants::Public.new(pull)
                 when "vpc"    then Variants::Vpc.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StandardSourceEndpointNetworkingConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StandardSourceEndpointNetworkingConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Public then "public"
              in Variants::Vpc    then "vpc"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::StandardSourceEndpointNetworkingConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::StandardSourceEndpointNetworkingConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::StandardSourceEndpointNetworkingConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::StandardSourceEndpointNetworkingConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::StandardSourceEndpointNetworkingConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The protocol configuration for a standard source endpoint. This is a union
  # type, so exactly one of its members is set, depending on the protocol that
  # the source endpoint uses.
  module StandardSourceEndpointProtocolConfiguration
    module Readers
      define_variant_readers(
        {as_rist, Variants::Rist, AWS::MediaConnect::RistStandardSourceEndpointConfiguration},
        {as_srt_listener, Variants::SrtListener, AWS::MediaConnect::SrtListenerStandardSourceEndpointConfiguration},
        {as_srt_caller, Variants::SrtCaller, AWS::MediaConnect::SrtCallerStandardSourceEndpointConfiguration},
        {as_rtp, Variants::Rtp, AWS::MediaConnect::RtpStandardSourceEndpointConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration settings for a source endpoint that uses the RIST
      # protocol.
      class Rist
        getter value : AWS::MediaConnect::RistStandardSourceEndpointConfiguration

        def initialize(@value : AWS::MediaConnect::RistStandardSourceEndpointConfiguration)
        end

        include Readers
        override_variant_reader(as_rist, AWS::MediaConnect::RistStandardSourceEndpointConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RistStandardSourceEndpointConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration settings for a source endpoint that uses SRT in
      # listener mode.
      class SrtListener
        getter value : AWS::MediaConnect::SrtListenerStandardSourceEndpointConfiguration

        def initialize(@value : AWS::MediaConnect::SrtListenerStandardSourceEndpointConfiguration)
        end

        include Readers
        override_variant_reader(as_srt_listener, AWS::MediaConnect::SrtListenerStandardSourceEndpointConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SrtListenerStandardSourceEndpointConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration settings for a source endpoint that uses SRT in
      # caller mode.
      class SrtCaller
        getter value : AWS::MediaConnect::SrtCallerStandardSourceEndpointConfiguration

        def initialize(@value : AWS::MediaConnect::SrtCallerStandardSourceEndpointConfiguration)
        end

        include Readers
        override_variant_reader(as_srt_caller, AWS::MediaConnect::SrtCallerStandardSourceEndpointConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::SrtCallerStandardSourceEndpointConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration settings for a source endpoint that uses the RTP
      # protocol.
      class Rtp
        getter value : AWS::MediaConnect::RtpStandardSourceEndpointConfiguration

        def initialize(@value : AWS::MediaConnect::RtpStandardSourceEndpointConfiguration)
        end

        include Readers
        override_variant_reader(as_rtp, AWS::MediaConnect::RtpStandardSourceEndpointConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::RtpStandardSourceEndpointConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Rist | Variants::SrtListener | Variants::SrtCaller | Variants::Rtp | Unknown

    define_variant_factories(
      {rist, Rist, AWS::MediaConnect::RistStandardSourceEndpointConfiguration},
      {srt_listener, SrtListener, AWS::MediaConnect::SrtListenerStandardSourceEndpointConfiguration},
      {srt_caller, SrtCaller, AWS::MediaConnect::SrtCallerStandardSourceEndpointConfiguration},
      {rtp, Rtp, AWS::MediaConnect::RtpStandardSourceEndpointConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "rist"        then Variants::Rist.new(pull)
                 when "srtListener" then Variants::SrtListener.new(pull)
                 when "srtCaller"   then Variants::SrtCaller.new(pull)
                 when "rtp"         then Variants::Rtp.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StandardSourceEndpointProtocolConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StandardSourceEndpointProtocolConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Rist        then "rist"
              in Variants::SrtListener then "srtListener"
              in Variants::SrtCaller   then "srtCaller"
              in Variants::Rtp         then "rtp"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::StandardSourceEndpointProtocolConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::StandardSourceEndpointProtocolConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::StandardSourceEndpointProtocolConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::StandardSourceEndpointProtocolConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::StandardSourceEndpointProtocolConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  class StartFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that you want to start.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    define_shape_methods
  end

  class StartFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that you started.
    member flow_arn : ::String, "flowArn"

    # The status of the flow when the `StartFlow` process begins.
    member status : (AWS::MediaConnect::Status | ::String), "status", converter: AWS::MediaConnect::Converters::Status

    define_shape_methods
  end

  class StartRouterInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router input that you want to
    # start.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class StartRouterInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the router input that was started.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the router input that was started.
    member name : ::String, "name", required: true

    # **Required.**
    # The current state of the router input after being started.
    member state : (AWS::MediaConnect::RouterInputState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterInputState, required: true

    # **Required.**
    # The type of maintenance schedule associated with the router input.
    member maintenance_schedule_type : (AWS::MediaConnect::MaintenanceScheduleType | ::String), "maintenanceScheduleType", converter: AWS::MediaConnect::Converters::MaintenanceScheduleType, required: true

    # **Required.**
    # The details of the maintenance schedule for the router input.
    member maintenance_schedule : AWS::MediaConnect::MaintenanceSchedule::Type, "maintenanceSchedule", converter: AWS::MediaConnect::MaintenanceSchedule, required: true

    define_shape_methods
  end

  class StartRouterOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router output that you want to
    # start.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class StartRouterOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the router output that was started.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the router output that was started.
    member name : ::String, "name", required: true

    # **Required.**
    # The current state of the router output after being started.
    member state : (AWS::MediaConnect::RouterOutputState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterOutputState, required: true

    # **Required.**
    # The type of maintenance schedule associated with the router output.
    member maintenance_schedule_type : (AWS::MediaConnect::MaintenanceScheduleType | ::String), "maintenanceScheduleType", converter: AWS::MediaConnect::Converters::MaintenanceScheduleType, required: true

    # **Required.**
    # The details of the maintenance schedule for the router output.
    member maintenance_schedule : AWS::MediaConnect::MaintenanceSchedule::Type, "maintenanceSchedule", converter: AWS::MediaConnect::MaintenanceSchedule, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::State, State,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::Status, Status,
    {Standby, "STANDBY", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Starting, "STARTING", ""},
    {Stopping, "STOPPING", ""},
    {Error, "ERROR", ""},
  )

  class StopFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that you want to stop.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    define_shape_methods
  end

  class StopFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that you stopped.
    member flow_arn : ::String, "flowArn"

    # The status of the flow when the `StopFlow` process begins.
    member status : (AWS::MediaConnect::Status | ::String), "status", converter: AWS::MediaConnect::Converters::Status

    define_shape_methods
  end

  class StopRouterInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router input that you want to
    # stop.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class StopRouterInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the router input that was stopped.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the router input that was stopped.
    member name : ::String, "name", required: true

    # **Required.**
    # The current state of the router input after being stopped.
    member state : (AWS::MediaConnect::RouterInputState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterInputState, required: true

    define_shape_methods
  end

  class StopRouterOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router output that you want to
    # stop.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class StopRouterOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the router output that was stopped.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the router output that was stopped.
    member name : ::String, "name", required: true

    # **Required.**
    # The current state of the router output after being stopped.
    member state : (AWS::MediaConnect::RouterOutputState | ::String), "state", converter: AWS::MediaConnect::Converters::RouterOutputState, required: true

    define_shape_methods
  end

  class TagGlobalResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the global resource to tag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # A map of tag keys and values to add to the global resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the MediaConnect
    # resource to which to add tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # A map from tag keys to values. Tag keys can have a maximum character
    # length of 128 characters, and tag values can have a maximum length of
    # 256 characters.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TakeRouterInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router output that you want to
    # associate with a router input.
    member router_output_arn : ::String, "RouterOutputArn", ignore_serialize: true, required: true, http: {location: :label, wire: "RouterOutputArn"}

    # The Amazon Resource Name (ARN) of the router input that you want to
    # associate with a router output.
    member router_input_arn : ::String, "routerInputArn"

    define_shape_methods
  end

  class TakeRouterInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The state of the association between the router input and output.
    member routed_state : (AWS::MediaConnect::RouterOutputRoutedState | ::String), "routedState", converter: AWS::MediaConnect::Converters::RouterOutputRoutedState, required: true

    # **Required.**
    # The ARN of the associated router output.
    member router_output_arn : ::String, "routerOutputArn", required: true

    # **Required.**
    # The name of the associated router output.
    member router_output_name : ::String, "routerOutputName", required: true

    # The ARN of the associated router input.
    member router_input_arn : ::String, "routerInputArn"

    # The name of the associated router input.
    member router_input_name : ::String, "routerInputName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::Tcs, Tcs,
    {Sdr, "SDR", ""},
    {Pq, "PQ", ""},
    {Hlg, "HLG", ""},
    {Linear, "LINEAR", ""},
    {Bt2100Linpq, "BT2100LINPQ", ""},
    {Bt2100Linhlg, "BT2100LINHLG", ""},
    {St20651, "ST2065-1", ""},
    {St4281, "ST428-1", ""},
    {Density, "DENSITY", ""},
  )

  # The details of the thumbnail, including thumbnail base64 string,
  # timecode and the time when thumbnail was generated.
  class ThumbnailDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the flow that DescribeFlowSourceThumbnail was performed on.
    member flow_arn : ::String, "flowArn", required: true

    # Thumbnail Base64 string.
    member thumbnail : ::String, "thumbnail"

    # **Required.**
    # Status code and messages about the flow source thumbnail.
    member thumbnail_messages : ::Array(AWS::MediaConnect::MessageDetail), "thumbnailMessages", required: true

    # Timecode of thumbnail.
    member timecode : ::String, "timecode"

    # The timestamp of when thumbnail was generated.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::ThumbnailState, ThumbnailState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The Transport Layer Security (TLS) encryption settings used to establish
  # a secure connection to a destination.
  class TlsEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration settings for the specified TLS encryption type.
    member encryption_configuration : AWS::MediaConnect::TlsEncryptionConfiguration::Type, "encryptionConfiguration", converter: AWS::MediaConnect::TlsEncryptionConfiguration, required: true

    # The type of TLS encryption to use for the connection.
    member encryption_type : (AWS::MediaConnect::TlsEncryptionType | ::String), "encryptionType", converter: AWS::MediaConnect::Converters::TlsEncryptionType

    define_shape_methods
  end

  # The configuration settings for TLS encryption.
  module TlsEncryptionConfiguration
    module Readers
      define_variant_readers(
        {as_public, Variants::Public, AWS::MediaConnect::PublicTlsEncryptionConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The TLS encryption configuration that validates the destination by
      # using a publicly trusted certificate authority.
      class Public
        getter value : AWS::MediaConnect::PublicTlsEncryptionConfiguration

        def initialize(@value : AWS::MediaConnect::PublicTlsEncryptionConfiguration)
        end

        include Readers
        override_variant_reader(as_public, AWS::MediaConnect::PublicTlsEncryptionConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::PublicTlsEncryptionConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Public | Unknown

    define_variant_factories(
      {public, Public, AWS::MediaConnect::PublicTlsEncryptionConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "public" then Variants::Public.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TlsEncryptionConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TlsEncryptionConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Public then "public"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::TlsEncryptionConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::TlsEncryptionConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::TlsEncryptionConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::TlsEncryptionConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::TlsEncryptionConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::TlsEncryptionType, TlsEncryptionType,
    {Public, "PUBLIC", ""},
  )

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  # Attributes related to the transport stream that are used in a source or
  # output.
  class Transport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The range of IP addresses that should be allowed to initiate output
    # requests to this flow. These IP addresses should be in the form of a
    # Classless Inter-Domain Routing (CIDR) block; for example, 10.0.0.0/16
    member cidr_allow_list : ::Array(::String), "cidrAllowList"

    # The smoothing max bitrate (in bps) for RIST, RTP, and RTP-FEC streams.
    member max_bitrate : ::Int32, "maxBitrate"

    # The maximum latency in milliseconds. This parameter applies only to
    # RIST-based and Zixi-based streams.
    member max_latency : ::Int32, "maxLatency"

    # The size of the buffer (in milliseconds) to use to sync incoming
    # source data.
    member max_sync_buffer : ::Int32, "maxSyncBuffer"

    # The minimum latency in milliseconds for SRT-based streams. In streams
    # that use the SRT protocol, this value that you set on your
    # MediaConnect source or output represents the minimal potential latency
    # of that connection. The latency of the stream is set to the highest
    # number between the sender’s minimum latency and the receiver’s
    # minimum latency.
    member min_latency : ::Int32, "minLatency"

    # **Required.**
    # The protocol that is used by the source or output.
    #
    # **Note:**
    #
    # Elemental MediaConnect no longer supports the Fujitsu QoS protocol.
    # This reference is maintained for legacy purposes only.
    member protocol : (AWS::MediaConnect::Protocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::Protocol, required: true

    # The remote ID for the Zixi-pull stream.
    member remote_id : ::String, "remoteId"

    # The port that the flow uses to send outbound requests to initiate
    # connection with the sender.
    member sender_control_port : ::Int32, "senderControlPort"

    # The IP address that the flow communicates with to initiate connection
    # with the sender.
    member sender_ip_address : ::String, "senderIpAddress"

    # The smoothing latency in milliseconds for RIST, RTP, and RTP-FEC
    # streams.
    member smoothing_latency : ::Int32, "smoothingLatency"

    # Source IP or domain name for SRT-caller protocol.
    member source_listener_address : ::String, "sourceListenerAddress"

    # Source port for SRT-caller protocol.
    member source_listener_port : ::Int32, "sourceListenerPort"

    # The stream ID that you want to use for this transport. This parameter
    # applies only to Zixi and SRT caller-based streams.
    member stream_id : ::String, "streamId"

    # A quality setting for the NDI Speed HQ encoder.
    member ndi_speed_hq_quality : ::Int32, "ndiSpeedHqQuality"

    # A suffix for the name of the NDI® sender that the flow creates. If a
    # custom name isn't specified, MediaConnect uses the output name.
    member ndi_program_name : ::String, "ndiProgramName"

    # The settings for the NDI source. This includes the exact name of the
    # upstream NDI sender that you want to connect to your source.
    member ndi_source_settings : AWS::MediaConnect::NdiSourceSettings, "ndiSourceSettings"

    # The timecode source for NDI output frames. For NDI outputs, this field
    # is always present and defaults to `EMBEDDED_TIMECODE`.
    #
    # - `EMBEDDED_TIMECODE` - Preserves timecodes from the input transport
    #   stream. The timecodes must be embedded in the video stream as SEI
    #   timing messages. If no embedded timecode is detected, MediaConnect
    #   uses the UTC system time instead.
    # - `UTC_SYSTEM_TIME` - Generates timecodes based on the system clock
    #   time when each frame is sent.
    member ndi_output_timecode_source : (AWS::MediaConnect::NdiOutputTimecodeSource | ::String), "ndiOutputTimecodeSource", converter: AWS::MediaConnect::Converters::NdiOutputTimecodeSource

    # The audio reference level of the NDI receiver, in decibels relative to
    # full scale (dBFS). Common values are `-20` (NDI and SMPTE) and `-18`
    # (EBU). For NDI outputs, this field is always present and defaults to
    # `-20`.
    member ndi_audio_reference_level : ::Int32, "ndiAudioReferenceLevel"

    # The settings for the RTMP (Real-Time Messaging Protocol) source.
    member rtmp_push_source_settings : AWS::MediaConnect::RtmpPushSourceSettings, "rtmpPushSourceSettings"

    # The settings for an output that pushes a stream to a destination using
    # the RTMP (Real-Time Messaging Protocol) protocol, or RTMPS (RTMP over
    # TLS) when TLS encryption is specified.
    member rtmp_push_output_settings : AWS::MediaConnect::RtmpPushOutputSettings, "rtmpPushOutputSettings"

    define_shape_methods
  end

  # The metadata of the transport stream in the current flow's source.
  class TransportMediaInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of transport stream programs in the current flow's source.
    member programs : ::Array(AWS::MediaConnect::TransportStreamProgram), "programs", required: true

    # The transport stream ID (TSID) of the source, from the Program
    # Association Table (PAT).
    member ts_id : ::Int32, "tsId"

    define_shape_methods
  end

  # The metadata of an elementary transport stream.
  class TransportStream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of channels in the audio stream.
    member channels : ::Int32, "channels"

    # The codec used by the stream.
    member codec : ::String, "codec"

    # The color signaling of the video stream.
    member color : AWS::MediaConnect::ColorInformation, "color"

    # The frame rate used by the video stream.
    member frame_rate : ::String, "frameRate"

    # The frame resolution used by the video stream.
    member frame_resolution : AWS::MediaConnect::FrameResolution, "frameResolution"

    # **Required.**
    # The Packet ID (PID) as it is reported in the Program Map Table.
    member pid : ::Int32, "pid", required: true

    # The sample rate used by the audio stream.
    member sample_rate : ::Int32, "sampleRate"

    # The sample bit size used by the audio stream.
    member sample_size : ::Int32, "sampleSize"

    # The scan mode used by the video stream.
    member scan_mode : (AWS::MediaConnect::ScanMode | ::String), "scanMode", converter: AWS::MediaConnect::Converters::ScanMode

    # **Required.**
    # The Stream Type as it is reported in the Program Map Table.
    member stream_type : ::String, "streamType", required: true

    # The language of the elementary stream.
    member language : ::String, "language"

    define_shape_methods
  end

  # The configuration settings for the transport stream ID (TSID).
  module TransportStreamIdConfiguration
    module Readers
      define_variant_readers(
        {as_passthrough, Variants::Passthrough, AWS::MediaConnect::Passthrough},
        {as_set, Variants::Set_, ::Int32},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The TSID configuration that passes through the TSID from the source.
      class Passthrough
        getter value : AWS::MediaConnect::Passthrough

        def initialize(@value : AWS::MediaConnect::Passthrough)
        end

        include Readers
        override_variant_reader(as_passthrough, AWS::MediaConnect::Passthrough)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MediaConnect::Passthrough.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The TSID to use for the router output.
      class Set_
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_set, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Passthrough | Variants::Set_ | Unknown

    define_variant_factories(
      {passthrough, Passthrough, AWS::MediaConnect::Passthrough},
      {set, Set_, ::Int32},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "passthrough" then Variants::Passthrough.new(pull)
                 when "set"         then Variants::Set_.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TransportStreamIdConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TransportStreamIdConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Passthrough then "passthrough"
              in Variants::Set_        then "set"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaConnect::TransportStreamIdConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MediaConnect::TransportStreamIdConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaConnect::TransportStreamIdConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaConnect::TransportStreamIdConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaConnect::TransportStreamIdConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The metadata of a single transport stream program.
  class TransportStreamProgram
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Program Clock Reference (PCR) Packet ID (PID) as it is reported in
    # the Program Association Table.
    member pcr_pid : ::Int32, "pcrPid", required: true

    # The program name as it is reported in the Program Association Table.
    member program_name : ::String, "programName"

    # **Required.**
    # The program number as it is reported in the Program Association Table.
    member program_number : ::Int32, "programNumber", required: true

    # **Required.**
    # The program Packet ID (PID) as it is reported in the Program
    # Association Table.
    member program_pid : ::Int32, "programPid", required: true

    # **Required.**
    # The list of elementary transport streams in the program. The list
    # includes video, audio, and data streams.
    member streams : ::Array(AWS::MediaConnect::TransportStream), "streams", required: true

    define_shape_methods
  end

  class UntagGlobalResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the global resource to remove tags
    # from.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The keys of the tags to remove from the global resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to untag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The keys of the tags to be removed.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # Update the flow source of the bridge.
  class UpdateBridgeFlowSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) that identifies the MediaConnect
    # resource from which to delete tags.
    member flow_arn : ::String, "flowArn"

    # The name of the VPC interface attachment to use for this source.
    member flow_vpc_interface_attachment : AWS::MediaConnect::VpcInterfaceAttachment, "flowVpcInterfaceAttachment"

    define_shape_methods
  end

  # Update an existing network output.
  class UpdateBridgeNetworkOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The network output IP Address.
    member ip_address : ::String, "ipAddress"

    # The network output's gateway network name.
    member network_name : ::String, "networkName"

    # The network output port.
    member port : ::Int32, "port"

    # The network output protocol.
    #
    # **Note:**
    #
    # Elemental MediaConnect no longer supports the Fujitsu QoS protocol.
    # This reference is maintained for legacy purposes only.
    member protocol : (AWS::MediaConnect::Protocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::Protocol

    # The network output TTL.
    member ttl : ::Int32, "ttl"

    define_shape_methods
  end

  # Update the network source of the bridge.
  class UpdateBridgeNetworkSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The network source multicast IP.
    member multicast_ip : ::String, "multicastIp"

    # The settings related to the multicast source.
    member multicast_source_settings : AWS::MediaConnect::MulticastSourceSettings, "multicastSourceSettings"

    # The network source's gateway network name.
    member network_name : ::String, "networkName"

    # The network source port.
    member port : ::Int32, "port"

    # The network source protocol.
    #
    # **Note:**
    #
    # Elemental MediaConnect no longer supports the Fujitsu QoS protocol.
    # This reference is maintained for legacy purposes only.
    member protocol : (AWS::MediaConnect::Protocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::Protocol

    define_shape_methods
  end

  class UpdateBridgeOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bridge that you want to update.
    member bridge_arn : ::String, "BridgeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "BridgeArn"}

    # The network of the bridge output.
    member network_output : AWS::MediaConnect::UpdateBridgeNetworkOutputRequest, "networkOutput"

    # **Required.**
    # Tname of the output that you want to update.
    member output_name : ::String, "OutputName", ignore_serialize: true, required: true, http: {location: :label, wire: "OutputName"}

    define_shape_methods
  end

  class UpdateBridgeOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the bridge that was updated.
    member bridge_arn : ::String, "bridgeArn"

    # The bridge output that was updated.
    member output : AWS::MediaConnect::BridgeOutput, "output"

    define_shape_methods
  end

  class UpdateBridgeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # TheAmazon Resource Name (ARN) of the bridge that you want to update.
    member bridge_arn : ::String, "BridgeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "BridgeArn"}

    # A cloud-to-ground bridge. The content comes from an existing
    # MediaConnect flow and is delivered to your premises.
    member egress_gateway_bridge : AWS::MediaConnect::UpdateEgressGatewayBridgeRequest, "egressGatewayBridge"

    # A ground-to-cloud bridge. The content originates at your premises and
    # is delivered to the cloud.
    member ingress_gateway_bridge : AWS::MediaConnect::UpdateIngressGatewayBridgeRequest, "ingressGatewayBridge"

    # The settings for source failover.
    member source_failover_config : AWS::MediaConnect::UpdateFailoverConfig, "sourceFailoverConfig"

    define_shape_methods
  end

  class UpdateBridgeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bridge that was updated.
    member bridge : AWS::MediaConnect::Bridge, "bridge"

    define_shape_methods
  end

  class UpdateBridgeSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bridge that you want to update.
    member bridge_arn : ::String, "BridgeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "BridgeArn"}

    # The name of the flow that you want to update.
    member flow_source : AWS::MediaConnect::UpdateBridgeFlowSourceRequest, "flowSource"

    # The network for the bridge source.
    member network_source : AWS::MediaConnect::UpdateBridgeNetworkSourceRequest, "networkSource"

    # **Required.**
    # The name of the source that you want to update.
    member source_name : ::String, "SourceName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceName"}

    define_shape_methods
  end

  class UpdateBridgeSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the updated bridge source.
    member bridge_arn : ::String, "bridgeArn"

    # The updated bridge source.
    member source : AWS::MediaConnect::BridgeSource, "source"

    define_shape_methods
  end

  class UpdateBridgeStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bridge that you want to update
    # the state of.
    member bridge_arn : ::String, "BridgeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "BridgeArn"}

    # **Required.**
    # The desired state for the bridge.
    member desired_state : (AWS::MediaConnect::DesiredState | ::String), "desiredState", converter: AWS::MediaConnect::Converters::DesiredState, required: true

    define_shape_methods
  end

  class UpdateBridgeStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the updated bridge.
    member bridge_arn : ::String, "bridgeArn"

    # The new state of the bridge.
    member desired_state : (AWS::MediaConnect::DesiredState | ::String), "desiredState", converter: AWS::MediaConnect::Converters::DesiredState

    define_shape_methods
  end

  class UpdateDestinationEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination endpoint to update.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # A description to help you identify the destination endpoint.
    member description : ::String, "description"

    # The updated configuration settings for the destination endpoint.
    member configuration : AWS::MediaConnect::DestinationEndpointConfiguration::Type, "configuration", converter: AWS::MediaConnect::DestinationEndpointConfiguration

    define_shape_methods
  end

  class UpdateDestinationEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the updated destination endpoint.
    member destination_endpoint : AWS::MediaConnect::DestinationEndpoint, "destinationEndpoint", required: true

    define_shape_methods
  end

  # Update an existing egress-type bridge.
  class UpdateEgressGatewayBridgeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum expected bitrate (in bps).
    member max_bitrate : ::Int32, "maxBitrate"

    define_shape_methods
  end

  # Information about the encryption of the flow.
  class UpdateEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of algorithm that is used for the encryption (such as aes128,
    # aes192, or aes256).
    member algorithm : (AWS::MediaConnect::Algorithm | ::String), "algorithm", converter: AWS::MediaConnect::Converters::Algorithm

    # A 128-bit, 16-byte hex value represented by a 32-character string, to
    # be used with the key for encrypting content. This parameter is not
    # valid for static key encryption.
    member constant_initialization_vector : ::String, "constantInitializationVector"

    # The value of one of the devices that you configured with your digital
    # rights management (DRM) platform key provider. This parameter is
    # required for SPEKE encryption and is not valid for static key
    # encryption.
    member device_id : ::String, "deviceId"

    # The type of key that is used for the encryption. If no keyType is
    # provided, the service will use the default setting (static-key).
    member key_type : (AWS::MediaConnect::KeyType | ::String), "keyType", converter: AWS::MediaConnect::Converters::KeyType

    # The Amazon Web Services Region that the API Gateway proxy endpoint was
    # created in. This parameter is required for SPEKE encryption and is not
    # valid for static key encryption.
    member region : ::String, "region"

    # An identifier for the content. The service sends this value to the key
    # server to identify the current endpoint. The resource ID is also known
    # as the content ID. This parameter is required for SPEKE encryption and
    # is not valid for static key encryption.
    member resource_id : ::String, "resourceId"

    # The ARN of the role that you created during setup (when you set up
    # MediaConnect as a trusted entity).
    member role_arn : ::String, "roleArn"

    # The ARN of the secret that you created in Secrets Manager to store the
    # encryption key. This parameter is required for static key encryption
    # and is not valid for SPEKE encryption.
    member secret_arn : ::String, "secretArn"

    # The URL from the API Gateway proxy that you set up to talk to your key
    # server. This parameter is required for SPEKE encryption and is not
    # valid for static key encryption.
    member url : ::String, "url"

    define_shape_methods
  end

  # The settings for source failover.
  class UpdateFailoverConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of failover you choose for this flow. MERGE combines the
    # source streams into a single stream, allowing graceful recovery from
    # any single-source loss. FAILOVER allows switching between different
    # streams.
    member failover_mode : (AWS::MediaConnect::FailoverMode | ::String), "failoverMode", converter: AWS::MediaConnect::Converters::FailoverMode

    # Recovery window time to look for dash-7 packets.
    member recovery_window : ::Int32, "recoveryWindow"

    # The priority you want to assign to a source. You can have a primary
    # stream and a backup stream or two equally prioritized streams.
    member source_priority : AWS::MediaConnect::SourcePriority, "sourcePriority"

    # The state of source failover on the flow. If the state is inactive,
    # the flow can have only one source. If the state is active, the flow
    # can have one or two sources.
    member state : (AWS::MediaConnect::State | ::String), "state", converter: AWS::MediaConnect::Converters::State

    define_shape_methods
  end

  class UpdateFlowEntitlementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A description of the entitlement. This description appears only on the
    # MediaConnect console and will not be seen by the subscriber or end
    # user.
    member description : ::String, "description"

    # The type of encryption that will be used on the output associated with
    # this entitlement. Allowable encryption types: static-key, speke.
    member encryption : AWS::MediaConnect::UpdateEncryption, "encryption"

    # **Required.**
    # The Amazon Resource Name (ARN) of the entitlement that you want to
    # update.
    member entitlement_arn : ::String, "EntitlementArn", ignore_serialize: true, required: true, http: {location: :label, wire: "EntitlementArn"}

    # An indication of whether you want to enable the entitlement to allow
    # access, or disable it to stop streaming content to the subscriber’s
    # flow temporarily. If you don’t specify the `entitlementStatus` field
    # in your request, MediaConnect leaves the value unchanged.
    member entitlement_status : (AWS::MediaConnect::EntitlementStatus | ::String), "entitlementStatus", converter: AWS::MediaConnect::Converters::EntitlementStatus

    # **Required.**
    # The ARN of the flow that is associated with the entitlement that you
    # want to update.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    # The Amazon Web Services account IDs that you want to share your
    # content with. The receiving accounts (subscribers) will be allowed to
    # create their own flow using your content as the source.
    member subscribers : ::Array(::String), "subscribers"

    define_shape_methods
  end

  class UpdateFlowEntitlementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new configuration of the entitlement that you updated.
    member entitlement : AWS::MediaConnect::Entitlement, "entitlement"

    # The ARN of the flow that this entitlement was granted on.
    member flow_arn : ::String, "flowArn"

    define_shape_methods
  end

  class UpdateFlowMediaStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The attributes that you want to assign to the media stream.
    member attributes : AWS::MediaConnect::MediaStreamAttributesRequest, "attributes"

    # The sample rate for the stream. This value in measured in kHz.
    member clock_rate : ::Int32, "clockRate"

    # A description that can help you quickly identify what your media
    # stream is used for.
    member description : ::String, "description"

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that is associated with the
    # media stream that you updated.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    # **Required.**
    # The media stream that you updated.
    member media_stream_name : ::String, "MediaStreamName", ignore_serialize: true, required: true, http: {location: :label, wire: "MediaStreamName"}

    # The type of media stream.
    member media_stream_type : (AWS::MediaConnect::MediaStreamType | ::String), "mediaStreamType", converter: AWS::MediaConnect::Converters::MediaStreamType

    # The resolution of the video.
    member video_format : ::String, "videoFormat"

    define_shape_methods
  end

  class UpdateFlowMediaStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that is associated with the media stream that you
    # updated.
    member flow_arn : ::String, "flowArn"

    # The media stream that you updated.
    member media_stream : AWS::MediaConnect::MediaStream, "mediaStream"

    define_shape_methods
  end

  class UpdateFlowOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The range of IP addresses that should be allowed to initiate output
    # requests to this flow. These IP addresses should be in the form of a
    # Classless Inter-Domain Routing (CIDR) block; for example, 10.0.0.0/16.
    member cidr_allow_list : ::Array(::String), "cidrAllowList"

    # A description of the output. This description appears only on the
    # MediaConnect console and will not be seen by the end user.
    member description : ::String, "description"

    # The IP address where you want to send the output.
    member destination : ::String, "destination"

    # The type of key used for the encryption. If no `keyType` is provided,
    # the service will use the default setting (static-key). Allowable
    # encryption types: static-key.
    member encryption : AWS::MediaConnect::UpdateEncryption, "encryption"

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that is associated with the
    # output that you want to update.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    # The maximum latency in milliseconds. This parameter applies only to
    # RIST-based and Zixi-based streams.
    member max_latency : ::Int32, "maxLatency"

    # The media streams that are associated with the output, and the
    # parameters for those associations.
    member media_stream_output_configurations : ::Array(AWS::MediaConnect::MediaStreamOutputConfigurationRequest), "mediaStreamOutputConfigurations"

    # The minimum latency in milliseconds for SRT-based streams. In streams
    # that use the SRT protocol, this value that you set on your
    # MediaConnect source or output represents the minimal potential latency
    # of that connection. The latency of the stream is set to the highest
    # number between the sender’s minimum latency and the receiver’s
    # minimum latency.
    member min_latency : ::Int32, "minLatency"

    # **Required.**
    # The ARN of the output that you want to update.
    member output_arn : ::String, "OutputArn", ignore_serialize: true, required: true, http: {location: :label, wire: "OutputArn"}

    # The port to use when content is distributed to this output.
    member port : ::Int32, "port"

    # The protocol to use for the output.
    #
    # **Note:**
    #
    # Elemental MediaConnect no longer supports the Fujitsu QoS protocol.
    # This reference is maintained for legacy purposes only.
    member protocol : (AWS::MediaConnect::Protocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::Protocol

    # The remote ID for the Zixi-pull stream.
    member remote_id : ::String, "remoteId"

    # The port that the flow uses to send outbound requests to initiate
    # connection with the sender.
    member sender_control_port : ::Int32, "senderControlPort"

    # The IP address that the flow communicates with to initiate connection
    # with the sender.
    member sender_ip_address : ::String, "senderIpAddress"

    # The smoothing latency in milliseconds for RIST, RTP, and RTP-FEC
    # streams.
    member smoothing_latency : ::Int32, "smoothingLatency"

    # The stream ID that you want to use for this transport. This parameter
    # applies only to Zixi and SRT caller-based streams.
    member stream_id : ::String, "streamId"

    # The name of the VPC interface attachment to use for this output.
    member vpc_interface_attachment : AWS::MediaConnect::VpcInterfaceAttachment, "vpcInterfaceAttachment"

    # An indication of whether the output should transmit data or not. If
    # you don't specify the `outputStatus` field in your request,
    # MediaConnect leaves the value unchanged.
    member output_status : (AWS::MediaConnect::OutputStatus | ::String), "outputStatus", converter: AWS::MediaConnect::Converters::OutputStatus

    # A suffix for the name of the NDI® sender that the flow creates. If a
    # custom name isn't specified, MediaConnect uses the output name.
    member ndi_program_name : ::String, "ndiProgramName"

    # A quality setting for the NDI Speed HQ encoder.
    member ndi_speed_hq_quality : ::Int32, "ndiSpeedHqQuality"

    # Indicates whether to enable or disable router integration for this
    # flow output.
    member router_integration_state : (AWS::MediaConnect::State | ::String), "routerIntegrationState", converter: AWS::MediaConnect::Converters::State

    member router_integration_transit_encryption : AWS::MediaConnect::FlowTransitEncryption, "routerIntegrationTransitEncryption"

    # Controls how MediaConnect generates timecodes for NDI output frames.
    # If you don't specify this field, MediaConnect leaves the value
    # unchanged.
    #
    # - `EMBEDDED_TIMECODE` - Preserves timecodes from the input transport
    #   stream. The timecodes must be embedded in the video stream as SEI
    #   timing messages. If no embedded timecode is detected, MediaConnect
    #   uses the UTC system time instead.
    # - `UTC_SYSTEM_TIME` - Generates timecodes based on the system clock
    #   time when each frame is sent.
    member ndi_output_timecode_source : (AWS::MediaConnect::NdiOutputTimecodeSource | ::String), "ndiOutputTimecodeSource", converter: AWS::MediaConnect::Converters::NdiOutputTimecodeSource

    # The audio reference level of the NDI receiver, in decibels relative to
    # full scale (dBFS). Common values are `-20` (NDI and SMPTE) and `-18`
    # (EBU). If you don't specify this field, MediaConnect leaves the value
    # unchanged.
    member ndi_audio_reference_level : ::Int32, "ndiAudioReferenceLevel"

    # The settings for an output that pushes a stream to a destination using
    # the RTMP (Real-Time Messaging Protocol) protocol, or RTMPS (RTMP over
    # TLS) when TLS encryption is specified.
    member rtmp_push_settings : AWS::MediaConnect::RtmpPushOutputSettings, "rtmpPushSettings"

    define_shape_methods
  end

  class UpdateFlowOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that is associated with the updated output.
    member flow_arn : ::String, "flowArn"

    # The new settings of the output that you updated.
    member output : AWS::MediaConnect::Output, "output"

    define_shape_methods
  end

  class UpdateFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that you want to update.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    # The settings for source failover.
    member source_failover_config : AWS::MediaConnect::UpdateFailoverConfig, "sourceFailoverConfig"

    # The maintenance setting of the flow.
    member maintenance : AWS::MediaConnect::UpdateMaintenance, "maintenance"

    # The settings for source monitoring.
    member source_monitoring_config : AWS::MediaConnect::MonitoringConfig, "sourceMonitoringConfig"

    # Specifies the configuration settings for a flow's NDI source or
    # output. Required when the flow includes an NDI source or output.
    member ndi_config : AWS::MediaConnect::NdiConfig, "ndiConfig"

    # Determines the processing capacity and feature set of the flow.
    member flow_size : (AWS::MediaConnect::FlowSize | ::String), "flowSize", converter: AWS::MediaConnect::Converters::FlowSize

    member encoding_config : AWS::MediaConnect::EncodingConfig, "encodingConfig"

    define_shape_methods
  end

  class UpdateFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated flow.
    member flow : AWS::MediaConnect::Flow, "flow"

    define_shape_methods
  end

  class UpdateFlowSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of encryption that is used on the content ingested from the
    # source.
    member decryption : AWS::MediaConnect::UpdateEncryption, "decryption"

    # A description of the source. This description is not visible outside
    # of the current Amazon Web Services account.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the entitlement that allows you to
    # subscribe to the flow. The entitlement is set by the content
    # originator, and the ARN is generated as part of the originator's flow.
    member entitlement_arn : ::String, "entitlementArn"

    # **Required.**
    # The ARN of the flow that you want to update.
    member flow_arn : ::String, "FlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "FlowArn"}

    # The port that the flow listens on for incoming content. If the
    # protocol of the source is Zixi, the port must be set to 2088.
    member ingest_port : ::Int32, "ingestPort"

    # The maximum bitrate for RIST, RTP, and RTP-FEC streams.
    member max_bitrate : ::Int32, "maxBitrate"

    # The maximum latency in milliseconds. This parameter applies only to
    # RIST-based and Zixi-based streams.
    member max_latency : ::Int32, "maxLatency"

    # The size of the buffer (in milliseconds) to use to sync incoming
    # source data.
    member max_sync_buffer : ::Int32, "maxSyncBuffer"

    # The media stream that is associated with the source, and the
    # parameters for that association.
    member media_stream_source_configurations : ::Array(AWS::MediaConnect::MediaStreamSourceConfigurationRequest), "mediaStreamSourceConfigurations"

    # The minimum latency in milliseconds for SRT-based streams. In streams
    # that use the SRT protocol, this value that you set on your
    # MediaConnect source or output represents the minimal potential latency
    # of that connection. The latency of the stream is set to the highest
    # number between the sender’s minimum latency and the receiver’s
    # minimum latency.
    member min_latency : ::Int32, "minLatency"

    # The protocol that the source uses to deliver the content to
    # MediaConnect.
    #
    # **Note:**
    #
    # Elemental MediaConnect no longer supports the Fujitsu QoS protocol.
    # This reference is maintained for legacy purposes only.
    member protocol : (AWS::MediaConnect::Protocol | ::String), "protocol", converter: AWS::MediaConnect::Converters::Protocol

    # The port that the flow uses to send outbound requests to initiate
    # connection with the sender.
    member sender_control_port : ::Int32, "senderControlPort"

    # The IP address that the flow communicates with to initiate connection
    # with the sender.
    member sender_ip_address : ::String, "senderIpAddress"

    # **Required.**
    # The ARN of the source that you want to update.
    member source_arn : ::String, "SourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceArn"}

    # The source IP or domain name for SRT-caller protocol.
    member source_listener_address : ::String, "sourceListenerAddress"

    # Source port for SRT-caller protocol.
    member source_listener_port : ::Int32, "sourceListenerPort"

    # The stream ID that you want to use for this transport. This parameter
    # applies only to Zixi and SRT caller-based streams.
    member stream_id : ::String, "streamId"

    # The name of the VPC interface that you want to send your output to.
    member vpc_interface_name : ::String, "vpcInterfaceName"

    # The range of IP addresses that are allowed to contribute content to
    # your source. Format the IP addresses as a Classless Inter-Domain
    # Routing (CIDR) block; for example, 10.0.0.0/16.
    member whitelist_cidr : ::String, "whitelistCidr"

    # The source configuration for cloud flows receiving a stream from a
    # bridge.
    member gateway_bridge_source : AWS::MediaConnect::UpdateGatewayBridgeSourceRequest, "gatewayBridgeSource"

    # The settings for the NDI source. This includes the exact name of the
    # upstream NDI sender that you want to connect to your source.
    member ndi_source_settings : AWS::MediaConnect::NdiSourceSettings, "ndiSourceSettings"

    # Indicates whether to enable or disable router integration for this
    # flow source.
    member router_integration_state : (AWS::MediaConnect::State | ::String), "routerIntegrationState", converter: AWS::MediaConnect::Converters::State

    # The encryption configuration for the flow source when router
    # integration is enabled.
    member router_integration_transit_decryption : AWS::MediaConnect::FlowTransitEncryption, "routerIntegrationTransitDecryption"

    # The settings for the RTMP (Real-Time Messaging Protocol) source.
    member rtmp_push_settings : AWS::MediaConnect::SetRtmpPushSourceSettings, "rtmpPushSettings"

    define_shape_methods
  end

  class UpdateFlowSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the flow that you updated.
    member flow_arn : ::String, "flowArn"

    # The details of the sources that are assigned to the flow.
    member source : AWS::MediaConnect::Source, "source"

    define_shape_methods
  end

  # The source configuration for cloud flows receiving a stream from a
  # bridge.
  class UpdateGatewayBridgeSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the bridge feeding this flow.
    member bridge_arn : ::String, "bridgeArn"

    # The name of the VPC interface attachment to use for this bridge
    # source.
    member vpc_interface_attachment : AWS::MediaConnect::VpcInterfaceAttachment, "vpcInterfaceAttachment"

    define_shape_methods
  end

  class UpdateGatewayInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The state of the instance. `ACTIVE` or `INACTIVE`.
    member bridge_placement : (AWS::MediaConnect::BridgePlacement | ::String), "bridgePlacement", converter: AWS::MediaConnect::Converters::BridgePlacement

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway instance that you want
    # to update.
    member gateway_instance_arn : ::String, "GatewayInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "GatewayInstanceArn"}

    define_shape_methods
  end

  class UpdateGatewayInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the instance. `ACTIVE` or `INACTIVE`.
    member bridge_placement : (AWS::MediaConnect::BridgePlacement | ::String), "bridgePlacement", converter: AWS::MediaConnect::Converters::BridgePlacement

    # The ARN of the instance that was updated.
    member gateway_instance_arn : ::String, "gatewayInstanceArn"

    define_shape_methods
  end

  # Update an existing ingress-type bridge.
  class UpdateIngressGatewayBridgeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum expected bitrate (in bps).
    member max_bitrate : ::Int32, "maxBitrate"

    # The maximum number of expected outputs.
    member max_outputs : ::Int32, "maxOutputs"

    define_shape_methods
  end

  # Update maintenance setting for a flow.
  class UpdateMaintenance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A day of a week when the maintenance will happen.
    member maintenance_day : (AWS::MediaConnect::MaintenanceDay | ::String), "maintenanceDay", converter: AWS::MediaConnect::Converters::MaintenanceDay

    # A scheduled date in ISO UTC format when the maintenance will happen.
    # Use YYYY-MM-DD format. Example: 2021-01-30.
    member maintenance_scheduled_date : ::String, "maintenanceScheduledDate"

    # UTC time when the maintenance will happen. Use 24-hour HH:MM format.
    # Minutes must be 00. Example: 13:00. The default value is 02:00.
    member maintenance_start_hour : ::String, "maintenanceStartHour"

    define_shape_methods
  end

  class UpdateRouterInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router input that you want to
    # update.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # The updated name for the router input.
    member name : ::String, "name"

    # The updated configuration settings for the router input. Changing the
    # type of the configuration is not supported.
    member configuration : AWS::MediaConnect::RouterInputConfiguration::Type, "configuration", converter: AWS::MediaConnect::RouterInputConfiguration

    # The updated maximum bitrate for the router input.
    member maximum_bitrate : ::Int64, "maximumBitrate"

    # Specifies whether the router input can be assigned to outputs in
    # different Regions. REGIONAL (default) - can be assigned only to
    # outputs in the same Region. GLOBAL - can be assigned to outputs in any
    # Region.
    member routing_scope : (AWS::MediaConnect::RoutingScope | ::String), "routingScope", converter: AWS::MediaConnect::Converters::RoutingScope

    # The updated tier level for the router input. The tier sets the maximum
    # bitrate, in Mbps, for the router input. Valid values include the
    # following:
    #
    # - `INPUT_20` – 20 Mbps
    # - `INPUT_50` – 50 Mbps
    # - `INPUT_100` – 100 Mbps
    # - `INPUT_250` – 250 Mbps
    # - `INPUT_500` – 500 Mbps
    #
    # The 250 Mbps and 500 Mbps tiers are high-bitrate tiers that support
    # TR-07 (JPEG XS) workflows.
    member tier : (AWS::MediaConnect::RouterInputTier | ::String), "tier", converter: AWS::MediaConnect::Converters::RouterInputTier

    # The updated transit encryption settings for the router input.
    member transit_encryption : AWS::MediaConnect::RouterInputTransitEncryption, "transitEncryption"

    # The updated maintenance configuration settings for the router input,
    # including any changes to preferred maintenance windows and schedules.
    member maintenance_configuration : AWS::MediaConnect::MaintenanceConfiguration::Type, "maintenanceConfiguration", converter: AWS::MediaConnect::MaintenanceConfiguration

    # The content quality analysis configuration for the router input.
    member content_quality_analysis_configuration : AWS::MediaConnect::RouterContentQualityAnalysisConfiguration::Type, "contentQualityAnalysisConfiguration", converter: AWS::MediaConnect::RouterContentQualityAnalysisConfiguration

    define_shape_methods
  end

  class UpdateRouterInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated router input.
    member router_input : AWS::MediaConnect::RouterInput, "routerInput", required: true

    define_shape_methods
  end

  class UpdateRouterNetworkInterfaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router network interface that
    # you want to update.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # The updated name for the router network interface.
    member name : ::String, "name"

    # The updated configuration settings for the router network interface.
    # Changing the type of the configuration is not supported.
    member configuration : AWS::MediaConnect::RouterNetworkInterfaceConfiguration::Type, "configuration", converter: AWS::MediaConnect::RouterNetworkInterfaceConfiguration

    define_shape_methods
  end

  class UpdateRouterNetworkInterfaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated router network interface.
    member router_network_interface : AWS::MediaConnect::RouterNetworkInterface, "routerNetworkInterface", required: true

    define_shape_methods
  end

  class UpdateRouterOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the router output that you want to
    # update.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # The updated name for the router output.
    member name : ::String, "name"

    # The updated configuration settings for the router output. Changing the
    # type of the configuration is not supported.
    member configuration : AWS::MediaConnect::RouterOutputConfiguration::Type, "configuration", converter: AWS::MediaConnect::RouterOutputConfiguration

    # The updated maximum bitrate for the router output.
    member maximum_bitrate : ::Int64, "maximumBitrate"

    # Specifies whether the router output can take inputs that are in
    # different Regions. REGIONAL (default) - can only take inputs from same
    # Region. GLOBAL - can take inputs from any Region.
    member routing_scope : (AWS::MediaConnect::RoutingScope | ::String), "routingScope", converter: AWS::MediaConnect::Converters::RoutingScope

    # The updated tier level for the router output. The tier sets the
    # maximum bitrate, in Mbps, for the router output. Valid values include
    # the following:
    #
    # - `OUTPUT_20` – 20 Mbps
    # - `OUTPUT_50` – 50 Mbps
    # - `OUTPUT_100` – 100 Mbps
    # - `OUTPUT_250` – 250 Mbps
    # - `OUTPUT_500` – 500 Mbps
    #
    # The 250 Mbps and 500 Mbps tiers are high-bitrate tiers that support
    # TR-07 (JPEG XS) workflows.
    member tier : (AWS::MediaConnect::RouterOutputTier | ::String), "tier", converter: AWS::MediaConnect::Converters::RouterOutputTier

    # The updated maintenance configuration settings for the router output,
    # including any changes to preferred maintenance windows and schedules.
    member maintenance_configuration : AWS::MediaConnect::MaintenanceConfiguration::Type, "maintenanceConfiguration", converter: AWS::MediaConnect::MaintenanceConfiguration

    # The updated fabric configuration settings for the router output. You
    # cannot update the fabric configuration while the output has an active
    # route. You must unroute the output before updating the fabric
    # configuration.
    member fabric_configuration : AWS::MediaConnect::FabricConfiguration, "fabricConfiguration"

    # The updated processor settings for the router output. When you update
    # the processors, include every setting that you want to keep.
    # MediaConnect resets the settings that you don't specify to their
    # defaults.
    member processors : AWS::MediaConnect::RouterOutputProcessors, "processors"

    define_shape_methods
  end

  class UpdateRouterOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated router output.
    member router_output : AWS::MediaConnect::RouterOutput, "routerOutput", required: true

    define_shape_methods
  end

  class UpdateSourceEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the source endpoint to update.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # A description to help you identify the source endpoint.
    member description : ::String, "description"

    # The updated configuration settings for the source endpoint.
    member configuration : AWS::MediaConnect::SourceEndpointConfiguration::Type, "configuration", converter: AWS::MediaConnect::SourceEndpointConfiguration

    define_shape_methods
  end

  class UpdateSourceEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the updated source endpoint.
    member source_endpoint : AWS::MediaConnect::SourceEndpoint, "sourceEndpoint", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::VideoColorimetry, VideoColorimetry,
    {Bt709, "BT709", ""},
    {Bt470M, "BT470M", ""},
    {Bt470Bg, "BT470BG", ""},
    {Bt601, "BT601", ""},
    {Smpte240M, "SMPTE240M", ""},
    {GenericFilm, "GENERIC_FILM", ""},
    {Bt2020, "BT2020", ""},
    {Smpte428, "SMPTE428", ""},
    {Smpte431, "SMPTE431", ""},
    {Smpte432, "SMPTE432", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::VideoMatrixCoefficients, VideoMatrixCoefficients,
    {Identity, "IDENTITY", ""},
    {Bt709, "BT709", ""},
    {Fcc, "FCC", ""},
    {Bt470Bg, "BT470BG", ""},
    {Bt601, "BT601", ""},
    {Smpte240M, "SMPTE240M", ""},
    {Ycgco, "YCGCO", ""},
    {Bt2020Ncl, "BT2020_NCL", ""},
    {Bt2020Cl, "BT2020_CL", ""},
    {Smpte2085, "SMPTE2085", ""},
    {ChromaticityDerivedNcl, "CHROMATICITY_DERIVED_NCL", ""},
    {ChromaticityDerivedCl, "CHROMATICITY_DERIVED_CL", ""},
    {Bt2100Ictcp, "BT2100_ICTCP", ""},
    {IptC2, "IPT_C2", ""},
  )

  # Specifies the configuration for video stream metrics monitoring.
  class VideoMonitoringSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Detects video frames that are black.
    member black_frames : AWS::MediaConnect::BlackFrames, "blackFrames"

    # Detects video frames that have not changed.
    member frozen_frames : AWS::MediaConnect::FrozenFrames, "frozenFrames"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaConnect::VideoTransferCharacteristics, VideoTransferCharacteristics,
    {Bt709, "BT709", ""},
    {Bt470M, "BT470M", ""},
    {Bt470Bg, "BT470BG", ""},
    {Bt601, "BT601", ""},
    {Smpte240M, "SMPTE240M", ""},
    {Linear, "LINEAR", ""},
    {Log100, "LOG100", ""},
    {Log316, "LOG316", ""},
    {Iec6196624, "IEC61966_2_4", ""},
    {Bt1361Ecg, "BT1361_ECG", ""},
    {Iec6196621, "IEC61966_2_1", ""},
    {Bt202010, "BT2020_10", ""},
    {Bt202012, "BT2020_12", ""},
    {Bt2100Pq, "BT2100_PQ", ""},
    {Smpte428, "SMPTE428", ""},
    {Bt2100Hlg, "BT2100_HLG", ""},
  )

  # The networking configuration for a destination endpoint in a virtual
  # private cloud (VPC).
  class VpcDestinationEndpointNetworkingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IDs of the security groups to associate with the destination
    # endpoint. You can specify from 1 to 5 security groups.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # **Required.**
    # The ID of the subnet to use for the destination endpoint.
    member subnet_id : ::String, "subnetId", required: true

    define_shape_methods
  end

  # The settings for a VPC source.
  class VpcInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Immutable and has to be a unique against other VpcInterfaces in this
    # Flow.
    member name : ::String, "name", required: true

    # **Required.**
    # IDs of the network interfaces created in customer's account by
    # MediaConnect.
    member network_interface_ids : ::Array(::String), "networkInterfaceIds", required: true

    # **Required.**
    # The type of network interface.
    member network_interface_type : (AWS::MediaConnect::NetworkInterfaceType | ::String), "networkInterfaceType", converter: AWS::MediaConnect::Converters::NetworkInterfaceType, required: true

    # **Required.**
    # A role Arn MediaConnect can assume to create ENIs in your account.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Security Group IDs to be used on ENI.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # **Required.**
    # Subnet must be in the AZ of the Flow.
    member subnet_id : ::String, "subnetId", required: true

    define_shape_methods
  end

  # The settings for attaching a VPC interface to an resource.
  class VpcInterfaceAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the VPC interface to use for this resource.
    member vpc_interface_name : ::String, "vpcInterfaceName"

    define_shape_methods
  end

  # The details of the VPC interfaces that you want to add to the flow.
  class VpcInterfaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the VPC interface. This name must be unique within the
    # flow.
    member name : ::String, "name", required: true

    # The type of network interface.
    member network_interface_type : (AWS::MediaConnect::NetworkInterfaceType | ::String), "networkInterfaceType", converter: AWS::MediaConnect::Converters::NetworkInterfaceType

    # **Required.**
    # The Amazon Resource Name (ARN) of the role that you created when you
    # set up MediaConnect as a trusted service.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # A virtual firewall to control inbound and outbound traffic.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # **Required.**
    # The subnet IDs that you want to use for your VPC interface. A range of
    # IP addresses in your VPC. When you create your VPC, you specify a
    # range of IPv4 addresses for the VPC in the form of a Classless
    # Inter-Domain Routing (CIDR) block; for example, 10.0.0.0/16. This is
    # the primary CIDR block for your VPC. When you create a subnet for your
    # VPC, you specify the CIDR block for the subnet, which is a subset of
    # the VPC CIDR block. The subnets that you use across all VPC interfaces
    # on the flow must be in the same Availability Zone as the flow.
    member subnet_id : ::String, "subnetId", required: true

    # The key-value pairs that can be used to tag and organize the VPC
    # network interface.
    member vpc_interface_tags : ::Hash(::String, ::String), "vpcInterfaceTags"

    define_shape_methods
  end

  # The configuration settings for a router network interface within a VPC,
  # including the security group IDs and subnet ID.
  class VpcRouterNetworkInterfaceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IDs of the security groups to associate with the router network
    # interface within the VPC.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # **Required.**
    # The ID of the subnet within the VPC to associate the router network
    # interface with.
    member subnet_id : ::String, "subnetId", required: true

    define_shape_methods
  end

  # The networking configuration for a source endpoint in a virtual private
  # cloud (VPC).
  class VpcSourceEndpointNetworkingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IDs of the security groups to associate with the source endpoint.
    # You can specify from 1 to 5 security groups.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # **Required.**
    # The ID of the subnet to use for the source endpoint.
    member subnet_id : ::String, "subnetId", required: true

    define_shape_methods
  end

  # Defines a specific time window for maintenance operations.
  class WindowMaintenanceSchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start time of the maintenance window.
    member start : ::Time, "start", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The end time of the maintenance window.
    member end_ : ::Time, "end", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the maintenance window is scheduled to occur.
    member scheduled_time : ::Time, "scheduledTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end
end
