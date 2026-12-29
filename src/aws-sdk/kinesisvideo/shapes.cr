require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::KinesisVideo
  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::APIName, APIName,
    {PutMedia, "PUT_MEDIA", ""},
    {GetMedia, "GET_MEDIA", ""},
    {ListFragments, "LIST_FRAGMENTS", ""},
    {GetMediaForFragmentList, "GET_MEDIA_FOR_FRAGMENT_LIST", ""},
    {GetHlsStreamingSessionUrl, "GET_HLS_STREAMING_SESSION_URL", ""},
    {GetDashStreamingSessionUrl, "GET_DASH_STREAMING_SESSION_URL", ""},
    {GetClip, "GET_CLIP", ""},
    {GetImages, "GET_IMAGES", ""},
  )

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have required permissions to perform this operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  struct AccountChannelLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have reached the maximum limit of active signaling channels for this
  # Amazon Web Services account in this region.
  class AccountChannelLimitExceededException < ServiceError
    json_error AccountChannelLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct AccountStreamLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The number of streams created for the account is too high.
  class AccountStreamLimitExceededException < ServiceError
    json_error AccountStreamLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # A structure that encapsulates a signaling channel's metadata and
  # properties.
  class ChannelInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the signaling channel.
    member channel_name : ::String, "ChannelName"

    # The Amazon Resource Name (ARN) of the signaling channel.
    member channel_arn : ::String, "ChannelARN"

    # The type of the signaling channel.
    member channel_type : (AWS::KinesisVideo::ChannelType | ::String), "ChannelType", converter: AWS::KinesisVideo::Converters::ChannelType

    # Current status of the signaling channel.
    member channel_status : (AWS::KinesisVideo::Status | ::String), "ChannelStatus", converter: AWS::KinesisVideo::Converters::Status

    # The time at which the signaling channel was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A structure that contains the configuration for the `SINGLE_MASTER`
    # channel type.
    member single_master_configuration : AWS::KinesisVideo::SingleMasterConfiguration, "SingleMasterConfiguration"

    # The current version of the signaling channel.
    member version : ::String, "Version"

    define_shape_methods
  end

  # An optional input parameter for the `ListSignalingChannels` API. When
  # this parameter is specified while invoking `ListSignalingChannels`, the
  # API returns only the channels that satisfy a condition specified in
  # `ChannelNameCondition`.
  class ChannelNameCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A comparison operator. Currently, you can only specify the
    # `BEGINS_WITH` operator, which finds signaling channels whose names
    # begin with a given prefix.
    member comparison_operator : (AWS::KinesisVideo::ComparisonOperator | ::String), "ComparisonOperator", converter: AWS::KinesisVideo::Converters::ComparisonOperator

    # A value to compare.
    member comparison_value : ::String, "ComparisonValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::ChannelProtocol, ChannelProtocol,
    {Wss, "WSS", ""},
    {Https, "HTTPS", ""},
    {Webrtc, "WEBRTC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::ChannelRole, ChannelRole,
    {Master, "MASTER", ""},
    {Viewer, "VIEWER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::ChannelType, ChannelType,
    {SingleMaster, "SINGLE_MASTER", ""},
    {FullMesh, "FULL_MESH", ""},
  )

  struct ClientLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Kinesis Video Streams has throttled the request because you have
  # exceeded the limit of allowed client calls. Try making the call later.
  class ClientLimitExceededException < ServiceError
    json_error ClientLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::ComparisonOperator, ComparisonOperator,
    {BeginsWith, "BEGINS_WITH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::ConfigurationStatus, ConfigurationStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class CreateSignalingChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the signaling channel that you are creating. It must be
    # unique for each Amazon Web Services account and Amazon Web Services
    # Region.
    member channel_name : ::String, "ChannelName", required: true

    # A type of the signaling channel that you are creating. Currently,
    # `SINGLE_MASTER` is the only supported channel type.
    member channel_type : (AWS::KinesisVideo::ChannelType | ::String), "ChannelType", converter: AWS::KinesisVideo::Converters::ChannelType

    # A structure containing the configuration for the `SINGLE_MASTER`
    # channel type. The default configuration for the channel message's time
    # to live is 60 seconds (1 minute).
    member single_master_configuration : AWS::KinesisVideo::SingleMasterConfiguration, "SingleMasterConfiguration"

    # A set of tags (key-value pairs) that you want to associate with this
    # channel.
    member tags : ::Array(AWS::KinesisVideo::Tag), "Tags"

    define_shape_methods
  end

  class CreateSignalingChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the created channel.
    member channel_arn : ::String, "ChannelARN"

    define_shape_methods
  end

  class CreateStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the device that is writing to the stream.
    #
    # **Note:**
    #
    # In the current implementation, Kinesis Video Streams doesn't use this
    # name.
    member device_name : ::String, "DeviceName"

    # **Required.**
    # A name for the stream that you are creating.
    #
    # The stream name is an identifier for the stream, and must be unique
    # for each account and region.
    member stream_name : ::String, "StreamName", required: true

    # The media type of the stream. Consumers of the stream can use this
    # information when processing the stream. For more information about
    # media types, see [Media
    # Types](http://www.iana.org/assignments/media-types/media-types.xhtml).
    # If you choose to specify the `MediaType`, see [Naming
    # Requirements](https://tools.ietf.org/html/rfc6838#section-4.2) for
    # guidelines.
    #
    # Example valid values include "video/h264" and "video/h264,audio/aac".
    #
    # This parameter is optional; the default value is `null` (or empty in
    # JSON).
    member media_type : ::String, "MediaType"

    # The ID of the Key Management Service (KMS) key that you want Kinesis
    # Video Streams to use to encrypt stream data.
    #
    # If no key ID is specified, the default, Kinesis Video-managed key
    # (`aws/kinesisvideo`) is used.
    #
    # For more information, see
    # [DescribeKey](https://docs.aws.amazon.com/kms/latest/APIReference/API_DescribeKey.html#API_DescribeKey_RequestParameters).
    member kms_key_id : ::String, "KmsKeyId"

    # The number of hours that you want to retain the data in the stream.
    # Kinesis Video Streams retains the data in a data store that is
    # associated with the stream.
    #
    # The default value is 0, indicating that the stream does not persist
    # data. The minimum is 1 hour.
    #
    # When the `DataRetentionInHours` value is 0, consumers can still
    # consume the fragments that remain in the service host buffer, which
    # has a retention time limit of 5 minutes and a retention memory limit
    # of 200 MB. Fragments are removed from the buffer when either limit is
    # reached.
    member data_retention_in_hours : ::Int32, "DataRetentionInHours"

    # A list of tags to associate with the specified stream. Each tag is a
    # key-value pair (the value is optional).
    member tags : ::Hash(::String, ::String), "Tags"

    # The configuration for the stream's storage, including the default
    # storage tier for stream data. This configuration determines how stream
    # data is stored and accessed, with different tiers offering varying
    # levels of performance and cost optimization.
    #
    # If not specified, the stream will use the default storage
    # configuration with HOT tier for optimal performance.
    member stream_storage_configuration : AWS::KinesisVideo::StreamStorageConfiguration, "StreamStorageConfiguration"

    define_shape_methods
  end

  class CreateStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the stream.
    member stream_arn : ::String, "StreamARN"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::DefaultStorageTier, DefaultStorageTier,
    {Hot, "HOT", ""},
    {Warm, "WARM", ""},
  )

  class DeleteEdgeConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream from which to delete the edge configuration.
    # Specify either the `StreamName` or the `StreamARN`.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream. Specify either the
    # `StreamName` or the `StreamARN`.
    member stream_arn : ::String, "StreamARN"

    define_shape_methods
  end

  class DeleteEdgeConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSignalingChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the signaling channel that you want
    # to delete.
    member channel_arn : ::String, "ChannelARN", required: true

    # The current version of the signaling channel that you want to delete.
    # You can obtain the current version by invoking the
    # `DescribeSignalingChannel` or `ListSignalingChannels` API operations.
    member current_version : ::String, "CurrentVersion"

    define_shape_methods
  end

  class DeleteSignalingChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the stream that you want to delete.
    member stream_arn : ::String, "StreamARN", required: true

    # Optional: The version of the stream that you want to delete.
    #
    # Specify the version as a safeguard to ensure that your are deleting
    # the correct stream. To get the stream version, use the
    # `DescribeStream` API.
    #
    # If not specified, only the `CreationTime` is checked before deleting
    # the stream.
    member current_version : ::String, "CurrentVersion"

    define_shape_methods
  end

  class DeleteStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The configuration details required to delete the connection of the
  # stream from the Edge Agent.
  class DeletionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of hours that you want to retain the data in the stream on
    # the Edge Agent. The default value of the retention time is 720 hours,
    # which translates to 30 days.
    member edge_retention_in_hours : ::Int32, "EdgeRetentionInHours"

    # The value of the local size required in order to delete the edge
    # configuration.
    member local_size_config : AWS::KinesisVideo::LocalSizeConfig, "LocalSizeConfig"

    # The `boolean` value used to indicate whether or not you want to mark
    # the media for deletion, once it has been uploaded to the Kinesis Video
    # Stream cloud. The media files can be deleted if any of the deletion
    # configuration values are set to `true`, such as when the limit for the
    # `EdgeRetentionInHours`, or the `MaxLocalMediaSizeInMB`, has been
    # reached.
    #
    # Since the default value is set to `true`, configure the uploader
    # schedule such that the media files are not being deleted before they
    # are initially uploaded to the Amazon Web Services cloud.
    member delete_after_upload : ::Bool, "DeleteAfterUpload"

    define_shape_methods
  end

  class DescribeEdgeConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream whose edge configuration you want to update.
    # Specify either the `StreamName` or the `StreamARN`.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream. Specify either the
    # `StreamName`or the `StreamARN`.
    member stream_arn : ::String, "StreamARN"

    define_shape_methods
  end

  class DescribeEdgeConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream from which the edge configuration was updated.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream.
    member stream_arn : ::String, "StreamARN"

    # The timestamp at which a stream’s edge configuration was first
    # created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp at which a stream’s edge configuration was last
    # updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The latest status of the edge configuration update.
    member sync_status : (AWS::KinesisVideo::SyncStatus | ::String), "SyncStatus", converter: AWS::KinesisVideo::Converters::SyncStatus

    # A description of the generated failure status.
    member failed_status_details : ::String, "FailedStatusDetails"

    # A description of the stream's edge configuration that will be used to
    # sync with the Edge Agent IoT Greengrass component. The Edge Agent
    # component will run on an IoT Hub Device setup at your premise.
    member edge_config : AWS::KinesisVideo::EdgeConfig, "EdgeConfig"

    # An object that contains the latest status details for an edge agent's
    # recorder and uploader jobs. Use this information to determine the
    # current health of an edge agent.
    member edge_agent_status : AWS::KinesisVideo::EdgeAgentStatus, "EdgeAgentStatus"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stream_name="
      @stream_name.inspect(io)
      io << ", stream_arn="
      @stream_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", sync_status="
      @sync_status.inspect(io)
      io << ", failed_status_details="
      @failed_status_details.inspect(io)
      io << ", edge_config="
      io << "[REDACTED]"
      io << ", edge_agent_status="
      @edge_agent_status.inspect(io)
      io << ">"
    end
  end

  class DescribeImageGenerationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream from which to retrieve the image generation
    # configuration. You must specify either the `StreamName` or the
    # `StreamARN`.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the Kinesis video stream from which
    # to retrieve the image generation configuration. You must specify
    # either the `StreamName` or the `StreamARN`.
    member stream_arn : ::String, "StreamARN"

    define_shape_methods
  end

  class DescribeImageGenerationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The structure that contains the information required for the Kinesis
    # video stream (KVS) images delivery. If this structure is null, the
    # configuration will be deleted from the stream.
    member image_generation_configuration : AWS::KinesisVideo::ImageGenerationConfiguration, "ImageGenerationConfiguration"

    define_shape_methods
  end

  class DescribeMappedResourceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream.
    member stream_arn : ::String, "StreamARN"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "MaxResults"

    # The token to provide in your next request, to get another batch of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMappedResourceConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that encapsulates, or contains, the media storage
    # configuration properties.
    member mapped_resource_configuration_list : ::Array(AWS::KinesisVideo::MappedResourceConfigurationListItem), "MappedResourceConfigurationList"

    # The token that was used in the `NextToken`request to fetch the next
    # set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMediaStorageConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the channel.
    member channel_name : ::String, "ChannelName"

    # The Amazon Resource Name (ARN) of the channel.
    member channel_arn : ::String, "ChannelARN"

    define_shape_methods
  end

  class DescribeMediaStorageConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that encapsulates, or contains, the media storage
    # configuration properties.
    member media_storage_configuration : AWS::KinesisVideo::MediaStorageConfiguration, "MediaStorageConfiguration"

    define_shape_methods
  end

  class DescribeNotificationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream from which to retrieve the notification
    # configuration. You must specify either the `StreamName` or the
    # `StreamARN`.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the Kinesis video stream from where
    # you want to retrieve the notification configuration. You must specify
    # either the `StreamName` or the StreamARN.
    member stream_arn : ::String, "StreamARN"

    define_shape_methods
  end

  class DescribeNotificationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The structure that contains the information required for
    # notifications. If the structure is null, the configuration will be
    # deleted from the stream.
    member notification_configuration : AWS::KinesisVideo::NotificationConfiguration, "NotificationConfiguration"

    define_shape_methods
  end

  class DescribeSignalingChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the signaling channel that you want to describe.
    member channel_name : ::String, "ChannelName"

    # The ARN of the signaling channel that you want to describe.
    member channel_arn : ::String, "ChannelARN"

    define_shape_methods
  end

  class DescribeSignalingChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that encapsulates the specified signaling channel's
    # metadata and properties.
    member channel_info : AWS::KinesisVideo::ChannelInfo, "ChannelInfo"

    define_shape_methods
  end

  class DescribeStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream.
    member stream_arn : ::String, "StreamARN"

    define_shape_methods
  end

  class DescribeStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the stream.
    member stream_info : AWS::KinesisVideo::StreamInfo, "StreamInfo"

    define_shape_methods
  end

  class DescribeStreamStorageConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream for which you want to retrieve the storage
    # configuration.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream for which you want to
    # retrieve the storage configuration.
    member stream_arn : ::String, "StreamARN"

    define_shape_methods
  end

  class DescribeStreamStorageConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream.
    member stream_arn : ::String, "StreamARN"

    # The current storage configuration for the stream, including the
    # default storage tier and other storage-related settings.
    member stream_storage_configuration : AWS::KinesisVideo::StreamStorageConfiguration, "StreamStorageConfiguration"

    define_shape_methods
  end

  struct DeviceStreamLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Not implemented.
  class DeviceStreamLimitExceededException < ServiceError
    json_error DeviceStreamLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # An object that contains the latest status details for an edge agent's
  # recorder and uploader jobs. Use this information to determine the
  # current health of an edge agent.
  class EdgeAgentStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The latest status of a stream’s edge recording job.
    member last_recorder_status : AWS::KinesisVideo::LastRecorderStatus, "LastRecorderStatus"

    # The latest status of a stream’s edge to cloud uploader job.
    member last_uploader_status : AWS::KinesisVideo::LastUploaderStatus, "LastUploaderStatus"

    define_shape_methods
  end

  # A description of the stream's edge configuration that will be used to
  # sync with the Edge Agent IoT Greengrass component. The Edge Agent
  # component will run on an IoT Hub Device setup at your premise.
  class EdgeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The "**Internet of Things (IoT) Thing**" Arn of the stream.
    member hub_device_arn : ::String, "HubDeviceArn", required: true

    # **Required.**
    # The recorder configuration consists of the local `MediaSourceConfig`
    # details, that are used as credentials to access the local media files
    # streamed on the camera.
    member recorder_config : AWS::KinesisVideo::RecorderConfig, "RecorderConfig", required: true

    # The uploader configuration contains the `ScheduleExpression` details
    # that are used to schedule upload jobs for the recorded media files
    # from the Edge Agent to a Kinesis Video Stream.
    member uploader_config : AWS::KinesisVideo::UploaderConfig, "UploaderConfig"

    # The deletion configuration is made up of the retention time
    # (`EdgeRetentionInHours`) and local size configuration
    # (`LocalSizeConfig`) details that are used to make the deletion.
    member deletion_config : AWS::KinesisVideo::DeletionConfig, "DeletionConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " hub_device_arn="
      @hub_device_arn.inspect(io)
      io << ", recorder_config="
      io << "[REDACTED]"
      io << ", uploader_config="
      @uploader_config.inspect(io)
      io << ", deletion_config="
      @deletion_config.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::Format, Format,
    {Jpeg, "JPEG", ""},
    {Png, "PNG", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::FormatConfigKey, FormatConfigKey,
    {JpegQuality, "JPEGQuality", ""},
  )

  class GetDataEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream that you want to get the endpoint for. You must
    # specify either this parameter or a `StreamARN` in the request.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream that you want to get the
    # endpoint for. You must specify either this parameter or a `StreamName`
    # in the request.
    member stream_arn : ::String, "StreamARN"

    # **Required.**
    # The name of the API action for which to get an endpoint.
    member api_name : (AWS::KinesisVideo::APIName | ::String), "APIName", converter: AWS::KinesisVideo::Converters::APIName, required: true

    define_shape_methods
  end

  class GetDataEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint value. To read data from the stream or to write data to
    # it, specify this endpoint in your application.
    member data_endpoint : ::String, "DataEndpoint"

    define_shape_methods
  end

  class GetSignalingChannelEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the signalling channel for which you
    # want to get an endpoint.
    member channel_arn : ::String, "ChannelARN", required: true

    # A structure containing the endpoint configuration for the
    # `SINGLE_MASTER` channel type.
    member single_master_channel_endpoint_configuration : AWS::KinesisVideo::SingleMasterChannelEndpointConfiguration, "SingleMasterChannelEndpointConfiguration"

    define_shape_methods
  end

  class GetSignalingChannelEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of endpoints for the specified signaling channel.
    member resource_endpoint_list : ::Array(AWS::KinesisVideo::ResourceEndpointListItem), "ResourceEndpointList"

    define_shape_methods
  end

  # The structure that contains the information required for the KVS images
  # delivery. If null, the configuration will be deleted from the stream.
  class ImageGenerationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the `ContinuousImageGenerationConfigurations` API is
    # enabled or disabled.
    member status : (AWS::KinesisVideo::ConfigurationStatus | ::String), "Status", converter: AWS::KinesisVideo::Converters::ConfigurationStatus, required: true

    # **Required.**
    # The origin of the Server or Producer timestamps to use to generate the
    # images.
    member image_selector_type : (AWS::KinesisVideo::ImageSelectorType | ::String), "ImageSelectorType", converter: AWS::KinesisVideo::Converters::ImageSelectorType, required: true

    # **Required.**
    # The structure that contains the information required to deliver images
    # to a customer.
    member destination_config : AWS::KinesisVideo::ImageGenerationDestinationConfig, "DestinationConfig", required: true

    # **Required.**
    # The time interval in milliseconds (ms) at which the images need to be
    # generated from the stream. The minimum value that can be provided is
    # 200 ms. If the timestamp range is less than the sampling interval, the
    # Image from the `StartTimestamp` will be returned if available.
    member sampling_interval : ::Int32, "SamplingInterval", required: true

    # **Required.**
    # The accepted image format.
    member format : (AWS::KinesisVideo::Format | ::String), "Format", converter: AWS::KinesisVideo::Converters::Format, required: true

    # The list of a key-value pair structure that contains extra parameters
    # that can be applied when the image is generated. The `FormatConfig`
    # key is the `JPEGQuality`, which indicates the JPEG quality key to be
    # used to generate the image. The `FormatConfig` value accepts ints from
    # 1 to 100. If the value is 1, the image will be generated with less
    # quality and the best compression. If the value is 100, the image will
    # be generated with the best quality and less compression. If no value
    # is provided, the default value of the `JPEGQuality` key will be set to
    # 80.
    member format_config : ::Hash((AWS::KinesisVideo::FormatConfigKey | ::String), ::String), "FormatConfig", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::KinesisVideo::FormatConfigKey, AWS::JSON::IdentityConverter(::String))

    # The width of the output image that is used in conjunction with the
    # `HeightPixels` parameter. When both `WidthPixels` and `HeightPixels`
    # parameters are provided, the image will be stretched to fit the
    # specified aspect ratio. If only the `WidthPixels` parameter is
    # provided, its original aspect ratio will be used to calculate the
    # `HeightPixels` ratio. If neither parameter is provided, the original
    # image size will be returned.
    member width_pixels : ::Int32, "WidthPixels"

    # The height of the output image that is used in conjunction with the
    # `WidthPixels` parameter. When both `HeightPixels` and `WidthPixels`
    # parameters are provided, the image will be stretched to fit the
    # specified aspect ratio. If only the `HeightPixels` parameter is
    # provided, its original aspect ratio will be used to calculate the
    # `WidthPixels` ratio. If neither parameter is provided, the original
    # image size will be returned.
    member height_pixels : ::Int32, "HeightPixels"

    define_shape_methods
  end

  # The structure that contains the information required to deliver images
  # to a customer.
  class ImageGenerationDestinationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Uniform Resource Identifier (URI) that identifies where the images
    # will be delivered.
    member uri : ::String, "Uri", required: true

    # **Required.**
    # The Amazon Web Services Region of the S3 bucket where images will be
    # delivered. This `DestinationRegion` must match the Region where the
    # stream is located.
    member destination_region : ::String, "DestinationRegion", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::ImageSelectorType, ImageSelectorType,
    {ServerTimestamp, "SERVER_TIMESTAMP", ""},
    {ProducerTimestamp, "PRODUCER_TIMESTAMP", ""},
  )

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

  struct InvalidDeviceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Not implemented.
  class InvalidDeviceException < ServiceError
    json_error InvalidDeviceExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidResourceFormatExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The format of the `StreamARN` is invalid.
  class InvalidResourceFormatException < ServiceError
    json_error InvalidResourceFormatExceptionPayload, message: message, message_key: "Message"
  end

  # The latest status of a stream's edge recording job.
  class LastRecorderStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of a recorder job’s latest status.
    member job_status_details : ::String, "JobStatusDetails"

    # The timestamp at which the recorder job was last executed and media
    # stored to local disk.
    member last_collected_time : ::Time, "LastCollectedTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp at which the recorder status was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the latest recorder job.
    member recorder_status : (AWS::KinesisVideo::RecorderStatus | ::String), "RecorderStatus", converter: AWS::KinesisVideo::Converters::RecorderStatus

    define_shape_methods
  end

  # The latest status of a stream’s edge to cloud uploader job.
  class LastUploaderStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of an uploader job’s latest status.
    member job_status_details : ::String, "JobStatusDetails"

    # The timestamp at which the uploader job was last executed and media
    # collected to the cloud.
    member last_collected_time : ::Time, "LastCollectedTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp at which the uploader status was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the latest uploader job.
    member uploader_status : (AWS::KinesisVideo::UploaderStatus | ::String), "UploaderStatus", converter: AWS::KinesisVideo::Converters::UploaderStatus

    define_shape_methods
  end

  # A description of a single stream's edge configuration.
  class ListEdgeAgentConfigurationsEdgeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream.
    member stream_arn : ::String, "StreamARN"

    # The timestamp when the stream first created the edge config.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the stream last updated the edge config.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The current sync status of the stream's edge configuration.
    member sync_status : (AWS::KinesisVideo::SyncStatus | ::String), "SyncStatus", converter: AWS::KinesisVideo::Converters::SyncStatus

    # A description of the generated failure status.
    member failed_status_details : ::String, "FailedStatusDetails"

    member edge_config : AWS::KinesisVideo::EdgeConfig, "EdgeConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stream_name="
      @stream_name.inspect(io)
      io << ", stream_arn="
      @stream_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", sync_status="
      @sync_status.inspect(io)
      io << ", failed_status_details="
      @failed_status_details.inspect(io)
      io << ", edge_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListEdgeAgentConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The "Internet of Things (IoT) Thing" Arn of the edge agent.
    member hub_device_arn : ::String, "HubDeviceArn", required: true

    # The maximum number of edge configurations to return in the response.
    # The default is 5.
    member max_results : ::Int32, "MaxResults"

    # If you specify this parameter, when the result of a
    # `ListEdgeAgentConfigurations` operation is truncated, the call returns
    # the `NextToken` in the response. To get another batch of edge
    # configurations, provide this token in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEdgeAgentConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of a single stream's edge configuration.
    member edge_configs : ::Array(AWS::KinesisVideo::ListEdgeAgentConfigurationsEdgeConfig), "EdgeConfigs"

    # If the response is truncated, the call returns this element with a
    # given token. To get the next batch of edge configurations, use this
    # token in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " edge_configs="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSignalingChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of channels to return in the response. The default
    # is 500.
    member max_results : ::Int32, "MaxResults"

    # If you specify this parameter, when the result of a
    # `ListSignalingChannels` operation is truncated, the call returns the
    # `NextToken` in the response. To get another batch of channels, provide
    # this token in your next request.
    member next_token : ::String, "NextToken"

    # Optional: Returns only the channels that satisfy a specific condition.
    member channel_name_condition : AWS::KinesisVideo::ChannelNameCondition, "ChannelNameCondition"

    define_shape_methods
  end

  class ListSignalingChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `ChannelInfo` objects.
    member channel_info_list : ::Array(AWS::KinesisVideo::ChannelInfo), "ChannelInfoList"

    # If the response is truncated, the call returns this element with a
    # token. To get the next batch of streams, use this token in your next
    # request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of streams to return in the response. The default
    # is 10,000.
    member max_results : ::Int32, "MaxResults"

    # If you specify this parameter, when the result of a `ListStreams`
    # operation is truncated, the call returns the `NextToken` in the
    # response. To get another batch of streams, provide this token in your
    # next request.
    member next_token : ::String, "NextToken"

    # Optional: Returns only streams that satisfy a specific condition.
    # Currently, you can specify only the prefix of a stream name as a
    # condition.
    member stream_name_condition : AWS::KinesisVideo::StreamNameCondition, "StreamNameCondition"

    define_shape_methods
  end

  class ListStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `StreamInfo` objects.
    member stream_info_list : ::Array(AWS::KinesisVideo::StreamInfo), "StreamInfoList"

    # If the response is truncated, the call returns this element with a
    # token. To get the next batch of streams, use this token in your next
    # request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If you specify this parameter and the result of a
    # `ListTagsForResource` call is truncated, the response includes a token
    # that you can use in the next request to fetch the next batch of tags.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the signaling channel for which you
    # want to list tags.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify this parameter and the result of a
    # `ListTagsForResource` call is truncated, the response includes a token
    # that you can use in the next request to fetch the next set of tags.
    member next_token : ::String, "NextToken"

    # A map of tag keys and values associated with the specified signaling
    # channel.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class ListTagsForStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If you specify this parameter and the result of a `ListTagsForStream`
    # call is truncated, the response includes a token that you can use in
    # the next request to fetch the next batch of tags.
    member next_token : ::String, "NextToken"

    # The Amazon Resource Name (ARN) of the stream that you want to list
    # tags for.
    member stream_arn : ::String, "StreamARN"

    # The name of the stream that you want to list tags for.
    member stream_name : ::String, "StreamName"

    define_shape_methods
  end

  class ListTagsForStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify this parameter and the result of a `ListTags` call is
    # truncated, the response includes a token that you can use in the next
    # request to fetch the next set of tags.
    member next_token : ::String, "NextToken"

    # A map of tag keys and values associated with the specified stream.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # The configuration details that include the maximum size of the media
  # (`MaxLocalMediaSizeInMB`) that you want to store for a stream on the
  # Edge Agent, as well as the strategy that should be used
  # (`StrategyOnFullSize`) when a stream's maximum size has been reached.
  class LocalSizeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The overall maximum size of the media that you want to store for a
    # stream on the Edge Agent.
    member max_local_media_size_in_mb : ::Int32, "MaxLocalMediaSizeInMB"

    # The strategy to perform when a stream’s `MaxLocalMediaSizeInMB`
    # limit is reached.
    member strategy_on_full_size : (AWS::KinesisVideo::StrategyOnFullSize | ::String), "StrategyOnFullSize", converter: AWS::KinesisVideo::Converters::StrategyOnFullSize

    define_shape_methods
  end

  # A structure that encapsulates, or contains, the media storage
  # configuration properties.
  class MappedResourceConfigurationListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the associated resource for the kinesis video stream.
    member type_ : ::String, "Type"

    # The Amazon Resource Name (ARN) of the Kinesis Video Stream resource,
    # associated with the stream.
    member arn : ::String, "ARN"

    define_shape_methods
  end

  # The configuration details that consist of the credentials required
  # (`MediaUriSecretArn` and `MediaUriType`) to access the media files that
  # are streamed to the camera.
  class MediaSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Secrets Manager ARN for the username and
    # password of the camera, or a local media file location.
    member media_uri_secret_arn : ::String, "MediaUriSecretArn", required: true

    # **Required.**
    # The Uniform Resource Identifier (URI) type. The `FILE_URI` value can
    # be used to stream local media files.
    #
    # **Note:**
    #
    # Preview only supports the `RTSP_URI` media source URI format .
    member media_uri_type : (AWS::KinesisVideo::MediaUriType | ::String), "MediaUriType", converter: AWS::KinesisVideo::Converters::MediaUriType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_uri_secret_arn="
      io << "[REDACTED]"
      io << ", media_uri_type="
      @media_uri_type.inspect(io)
      io << ">"
    end
  end

  # A structure that encapsulates, or contains, the media storage
  # configuration properties.
  #
  # - If `StorageStatus` is enabled, the data will be stored in the
  #   `StreamARN` provided. In order for WebRTC Ingestion to work, the
  #   stream must have data retention enabled.
  # - If `StorageStatus` is disabled, no data will be stored, and the
  #   `StreamARN` parameter will not be needed.
  class MediaStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status of the media storage configuration.
    member status : (AWS::KinesisVideo::MediaStorageConfigurationStatus | ::String), "Status", converter: AWS::KinesisVideo::Converters::MediaStorageConfigurationStatus, required: true

    # The Amazon Resource Name (ARN) of the stream.
    member stream_arn : ::String, "StreamARN"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::MediaStorageConfigurationStatus, MediaStorageConfigurationStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::MediaUriType, MediaUriType,
    {RtspUri, "RTSP_URI", ""},
    {FileUri, "FILE_URI", ""},
  )

  struct NoDataRetentionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Stream data retention in hours is equal to zero.
  class NoDataRetentionException < ServiceError
    json_error NoDataRetentionExceptionPayload, message: message, message_key: "Message"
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

  # Use this API to configure Amazon Simple Notification Service (Amazon
  # SNS) notifications for when fragments become available in a stream. If
  # this parameter is null, the configuration will be deleted from the
  # stream.
  #
  # See [Notifications in Kinesis Video
  # Streams](https://docs.aws.amazon.com/kinesisvideostreams/latest/dg/notifications.html)
  # for more information.
  class NotificationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates if a notification configuration is enabled or disabled.
    member status : (AWS::KinesisVideo::ConfigurationStatus | ::String), "Status", converter: AWS::KinesisVideo::Converters::ConfigurationStatus, required: true

    # **Required.**
    # The destination information required to deliver a notification to a
    # customer.
    member destination_config : AWS::KinesisVideo::NotificationDestinationConfig, "DestinationConfig", required: true

    define_shape_methods
  end

  # The structure that contains the information required to deliver a
  # notification to a customer.
  class NotificationDestinationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Uniform Resource Identifier (URI) that identifies where the images
    # will be delivered.
    member uri : ::String, "Uri", required: true

    define_shape_methods
  end

  # The recorder configuration consists of the local `MediaSourceConfig`
  # details that are used as credentials to access the local media files
  # streamed on the camera.
  class RecorderConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration details that consist of the credentials required
    # (`MediaUriSecretArn` and `MediaUriType`) to access the media files
    # streamed to the camera.
    member media_source_config : AWS::KinesisVideo::MediaSourceConfig, "MediaSourceConfig", required: true

    # The configuration that consists of the `ScheduleExpression` and the
    # `DurationInMinutes` details that specify the scheduling to record from
    # a camera, or local media file, onto the Edge Agent. If the
    # `ScheduleExpression` attribute is not provided, then the Edge Agent
    # will always be set to recording mode.
    member schedule_config : AWS::KinesisVideo::ScheduleConfig, "ScheduleConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_source_config="
      io << "[REDACTED]"
      io << ", schedule_config="
      @schedule_config.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::RecorderStatus, RecorderStatus,
    {Success, "SUCCESS", ""},
    {UserError, "USER_ERROR", ""},
    {SystemError, "SYSTEM_ERROR", ""},
  )

  # An object that describes the endpoint of the signaling channel returned
  # by the `GetSignalingChannelEndpoint` API.
  #
  # The media server endpoint will correspond to the `WEBRTC` Protocol.
  class ResourceEndpointListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The protocol of the signaling channel returned by the
    # `GetSignalingChannelEndpoint` API.
    member protocol : (AWS::KinesisVideo::ChannelProtocol | ::String), "Protocol", converter: AWS::KinesisVideo::Converters::ChannelProtocol

    # The endpoint of the signaling channel returned by the
    # `GetSignalingChannelEndpoint` API.
    member resource_endpoint : ::String, "ResourceEndpoint"

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # When the input `StreamARN` or `ChannelARN` in `CLOUD_STORAGE_MODE` is
  # already mapped to a different Kinesis Video Stream resource, or if the
  # provided input `StreamARN` or `ChannelARN` is not in Active status, try
  # one of the following :
  #
  # - The `DescribeMediaStorageConfiguration` API to determine what the
  #   stream given channel is mapped to.
  # - The `DescribeMappedResourceConfiguration` API to determine the channel
  #   that the given stream is mapped to.
  # - The `DescribeStream` or `DescribeSignalingChannel` API to determine
  #   the status of the resource.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Amazon Kinesis Video Streams can't find the stream that you specified.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # This API enables you to specify the duration that the camera, or local
  # media file, should record onto the Edge Agent. The `ScheduleConfig`
  # consists of the `ScheduleExpression` and the `DurationInMinutes`
  # attributes.
  #
  # If the `ScheduleConfig` is not provided in the `RecorderConfig`, then
  # the Edge Agent will always be set to recording mode.
  #
  # If the `ScheduleConfig` is not provided in the `UploaderConfig`, then
  # the Edge Agent will upload at regular intervals (every 1 hour).
  class ScheduleConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Quartz cron expression that takes care of scheduling jobs to
    # record from the camera, or local media file, onto the Edge Agent. If
    # the `ScheduleExpression` is not provided for the `RecorderConfig`,
    # then the Edge Agent will always be set to recording mode.
    #
    # For more information about Quartz, refer to the [Cron Trigger
    # Tutorial](https://www.quartz-scheduler.org/documentation/quartz-2.3.0/tutorials/crontrigger.html)
    # page to understand the valid expressions and its use.
    member schedule_expression : ::String, "ScheduleExpression", required: true

    # **Required.**
    # The total duration to record the media. If the `ScheduleExpression`
    # attribute is provided, then the `DurationInSeconds` attribute should
    # also be specified.
    member duration_in_seconds : ::Int32, "DurationInSeconds", required: true

    define_shape_methods
  end

  # An object that contains the endpoint configuration for the
  # `SINGLE_MASTER` channel type.
  class SingleMasterChannelEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This property is used to determine the nature of communication over
    # this `SINGLE_MASTER` signaling channel. If `WSS` is specified, this
    # API returns a websocket endpoint. If `HTTPS` is specified, this API
    # returns an `HTTPS` endpoint.
    member protocols : ::Array((AWS::KinesisVideo::ChannelProtocol | ::String)), "Protocols", converter: ::JSON::ArrayConverter(AWS::KinesisVideo::Converters::ChannelProtocol)

    # This property is used to determine messaging permissions in this
    # `SINGLE_MASTER` signaling channel. If `MASTER` is specified, this API
    # returns an endpoint that a client can use to receive offers from and
    # send answers to any of the viewers on this signaling channel. If
    # `VIEWER` is specified, this API returns an endpoint that a client can
    # use only to send offers to another `MASTER` client on this signaling
    # channel.
    member role : (AWS::KinesisVideo::ChannelRole | ::String), "Role", converter: AWS::KinesisVideo::Converters::ChannelRole

    define_shape_methods
  end

  # A structure that contains the configuration for the `SINGLE_MASTER`
  # channel type.
  class SingleMasterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The period of time (in seconds) a signaling channel retains
    # undelivered messages before they are discarded. Use to update this
    # value.
    member message_ttl_seconds : ::Int32, "MessageTtlSeconds"

    define_shape_methods
  end

  class StartEdgeConfigurationUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream whose edge configuration you want to update.
    # Specify either the `StreamName` or the `StreamARN`.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream. Specify either the
    # `StreamName` or the `StreamARN`.
    member stream_arn : ::String, "StreamARN"

    # **Required.**
    # The edge configuration details required to invoke the update process.
    member edge_config : AWS::KinesisVideo::EdgeConfig, "EdgeConfig", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stream_name="
      @stream_name.inspect(io)
      io << ", stream_arn="
      @stream_arn.inspect(io)
      io << ", edge_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartEdgeConfigurationUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream from which the edge configuration was updated.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream.
    member stream_arn : ::String, "StreamARN"

    # The timestamp at which a stream’s edge configuration was first
    # created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp at which a stream’s edge configuration was last
    # updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The current sync status of the stream's edge configuration. When you
    # invoke this API, the sync status will be set to the `SYNCING` state.
    # Use the `DescribeEdgeConfiguration` API to get the latest status of
    # the edge configuration.
    member sync_status : (AWS::KinesisVideo::SyncStatus | ::String), "SyncStatus", converter: AWS::KinesisVideo::Converters::SyncStatus

    # A description of the generated failure status.
    member failed_status_details : ::String, "FailedStatusDetails"

    # A description of the stream's edge configuration that will be used to
    # sync with the Edge Agent IoT Greengrass component. The Edge Agent
    # component will run on an IoT Hub Device setup at your premise.
    member edge_config : AWS::KinesisVideo::EdgeConfig, "EdgeConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stream_name="
      @stream_name.inspect(io)
      io << ", stream_arn="
      @stream_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", sync_status="
      @sync_status.inspect(io)
      io << ", failed_status_details="
      @failed_status_details.inspect(io)
      io << ", edge_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::Status, Status,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::StrategyOnFullSize, StrategyOnFullSize,
    {DeleteOldestMedia, "DELETE_OLDEST_MEDIA", ""},
    {DenyNewMedia, "DENY_NEW_MEDIA", ""},
  )

  struct StreamEdgeConfigurationNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Exception rendered when the Amazon Kinesis Video Stream can't find a
  # stream's edge configuration that you specified.
  class StreamEdgeConfigurationNotFoundException < ServiceError
    json_error StreamEdgeConfigurationNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # An object describing a Kinesis video stream.
  class StreamInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the device that is associated with the stream.
    member device_name : ::String, "DeviceName"

    # The name of the stream.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream.
    member stream_arn : ::String, "StreamARN"

    # The `MediaType` of the stream.
    member media_type : ::String, "MediaType"

    # The ID of the Key Management Service (KMS) key that Kinesis Video
    # Streams uses to encrypt data on the stream.
    member kms_key_id : ::String, "KmsKeyId"

    # The version of the stream.
    member version : ::String, "Version"

    # The status of the stream.
    member status : (AWS::KinesisVideo::Status | ::String), "Status", converter: AWS::KinesisVideo::Converters::Status

    # A time stamp that indicates when the stream was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # How long the stream retains data, in hours.
    member data_retention_in_hours : ::Int32, "DataRetentionInHours"

    define_shape_methods
  end

  # Specifies the condition that streams must satisfy to be returned when
  # you list streams (see the `ListStreams` API). A condition has a
  # comparison operation and a value. Currently, you can specify only the
  # `BEGINS_WITH` operator, which finds streams whose names start with a
  # given prefix.
  class StreamNameCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A comparison operator. Currently, you can specify only the
    # `BEGINS_WITH` operator, which finds streams whose names start with a
    # given prefix.
    member comparison_operator : (AWS::KinesisVideo::ComparisonOperator | ::String), "ComparisonOperator", converter: AWS::KinesisVideo::Converters::ComparisonOperator

    # A value to compare.
    member comparison_value : ::String, "ComparisonValue"

    define_shape_methods
  end

  # The configuration for stream storage, including the default storage tier
  # for stream data. This configuration determines how stream data is stored
  # and accessed, with different tiers offering varying levels of
  # performance and cost optimization.
  class StreamStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The default storage tier for the stream data. This setting determines
    # the storage class used for stream data, affecting both performance
    # characteristics and storage costs.
    #
    # Available storage tiers:
    #
    # - `HOT` - Optimized for frequent access with the lowest latency and
    #   highest performance. Ideal for real-time applications and frequently
    #   accessed data.
    # - `WARM` - Balanced performance and cost for moderately accessed data.
    #   Suitable for data that is accessed regularly but not continuously.
    member default_storage_tier : (AWS::KinesisVideo::DefaultStorageTier | ::String), "DefaultStorageTier", converter: AWS::KinesisVideo::Converters::DefaultStorageTier, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::SyncStatus, SyncStatus,
    {Syncing, "SYNCING", ""},
    {Acknowledged, "ACKNOWLEDGED", ""},
    {InSync, "IN_SYNC", ""},
    {SyncFailed, "SYNC_FAILED", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {DeletingAcknowledged, "DELETING_ACKNOWLEDGED", ""},
  )

  # A key and value pair that is associated with the specified signaling
  # channel.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the tag that is associated with the specified signaling
    # channel.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the tag that is associated with the specified signaling
    # channel.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the signaling channel to which you
    # want to add tags.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of tags to associate with the specified signaling channel. Each
    # tag is a key-value pair.
    member tags : ::Array(AWS::KinesisVideo::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TagStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the resource that you want to add
    # the tag or tags to.
    member stream_arn : ::String, "StreamARN"

    # The name of the stream that you want to add the tag or tags to.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # A list of tags to associate with the specified stream. Each tag is a
    # key-value pair (the value is optional).
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct TagsPerResourceExceededLimitExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have exceeded the limit of tags that you can associate with the
  # resource. A Kinesis video stream can support up to 50 tags.
  class TagsPerResourceExceededLimitException < ServiceError
    json_error TagsPerResourceExceededLimitExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the signaling channel from which you
    # want to remove tags.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of the keys of the tags that you want to remove.
    member tag_key_list : ::Array(::String), "TagKeyList", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UntagStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the stream that you want to remove
    # tags from.
    member stream_arn : ::String, "StreamARN"

    # The name of the stream that you want to remove tags from.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # A list of the keys of the tags that you want to remove.
    member tag_key_list : ::Array(::String), "TagKeyList", required: true

    define_shape_methods
  end

  class UntagStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDataRetentionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream whose retention period you want to change.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream whose retention period
    # you want to change.
    member stream_arn : ::String, "StreamARN"

    # **Required.**
    # The version of the stream whose retention period you want to change.
    # To get the version, call either the `DescribeStream` or the
    # `ListStreams` API.
    member current_version : ::String, "CurrentVersion", required: true

    # **Required.**
    # Indicates whether you want to increase or decrease the retention
    # period.
    member operation : (AWS::KinesisVideo::UpdateDataRetentionOperation | ::String), "Operation", converter: AWS::KinesisVideo::Converters::UpdateDataRetentionOperation, required: true

    # **Required.**
    # The number of hours to adjust the current retention by. The value you
    # specify is added to or subtracted from the current value, depending on
    # the `operation`.
    #
    # The minimum value for data retention is 0 and the maximum value is
    # 87600 (ten years).
    member data_retention_change_in_hours : ::Int32, "DataRetentionChangeInHours", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::UpdateDataRetentionOperation, UpdateDataRetentionOperation,
    {IncreaseDataRetention, "INCREASE_DATA_RETENTION", ""},
    {DecreaseDataRetention, "DECREASE_DATA_RETENTION", ""},
  )

  class UpdateDataRetentionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateImageGenerationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream from which to update the image generation
    # configuration. You must specify either the `StreamName` or the
    # `StreamARN`.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the Kinesis video stream from where
    # you want to update the image generation configuration. You must
    # specify either the `StreamName` or the `StreamARN`.
    member stream_arn : ::String, "StreamARN"

    # The structure that contains the information required for the KVS
    # images delivery. If the structure is null, the configuration will be
    # deleted from the stream.
    member image_generation_configuration : AWS::KinesisVideo::ImageGenerationConfiguration, "ImageGenerationConfiguration"

    define_shape_methods
  end

  class UpdateImageGenerationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMediaStorageConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the channel.
    member channel_arn : ::String, "ChannelARN", required: true

    # **Required.**
    # A structure that encapsulates, or contains, the media storage
    # configuration properties.
    member media_storage_configuration : AWS::KinesisVideo::MediaStorageConfiguration, "MediaStorageConfiguration", required: true

    define_shape_methods
  end

  class UpdateMediaStorageConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateNotificationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream from which to update the notification
    # configuration. You must specify either the `StreamName` or the
    # `StreamARN`.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the Kinesis video stream from where
    # you want to update the notification configuration. You must specify
    # either the `StreamName` or the `StreamARN`.
    member stream_arn : ::String, "StreamARN"

    # The structure containing the information required for notifications.
    # If the structure is null, the configuration will be deleted from the
    # stream.
    member notification_configuration : AWS::KinesisVideo::NotificationConfiguration, "NotificationConfiguration"

    define_shape_methods
  end

  class UpdateNotificationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateSignalingChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the signaling channel that you want
    # to update.
    member channel_arn : ::String, "ChannelARN", required: true

    # **Required.**
    # The current version of the signaling channel that you want to update.
    member current_version : ::String, "CurrentVersion", required: true

    # The structure containing the configuration for the `SINGLE_MASTER`
    # type of the signaling channel that you want to update. This parameter
    # and the channel message's time-to-live are required for channels with
    # the `SINGLE_MASTER` channel type.
    member single_master_configuration : AWS::KinesisVideo::SingleMasterConfiguration, "SingleMasterConfiguration"

    define_shape_methods
  end

  class UpdateSignalingChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream whose metadata you want to update.
    #
    # The stream name is an identifier for the stream, and must be unique
    # for each account and region.
    member stream_name : ::String, "StreamName"

    # The ARN of the stream whose metadata you want to update.
    member stream_arn : ::String, "StreamARN"

    # **Required.**
    # The version of the stream whose metadata you want to update.
    member current_version : ::String, "CurrentVersion", required: true

    # The name of the device that is writing to the stream.
    #
    # **Note:**
    #
    # In the current implementation, Kinesis Video Streams does not use this
    # name.
    member device_name : ::String, "DeviceName"

    # The stream's media type. Use `MediaType` to specify the type of
    # content that the stream contains to the consumers of the stream. For
    # more information about media types, see [Media
    # Types](http://www.iana.org/assignments/media-types/media-types.xhtml).
    # If you choose to specify the `MediaType`, see [Naming
    # Requirements](https://tools.ietf.org/html/rfc6838#section-4.2).
    #
    # To play video on the console, you must specify the correct video type.
    # For example, if the video in the stream is H.264, specify `video/h264`
    # as the `MediaType`.
    member media_type : ::String, "MediaType"

    define_shape_methods
  end

  class UpdateStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateStreamStorageConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream for which you want to update the storage
    # configuration.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream for which you want to
    # update the storage configuration.
    member stream_arn : ::String, "StreamARN"

    # **Required.**
    # The version of the stream whose storage configuration you want to
    # change. To get the version, call either the `DescribeStream` or the
    # `ListStreams` API.
    member current_version : ::String, "CurrentVersion", required: true

    # **Required.**
    # The new storage configuration for the stream. This includes the
    # default storage tier that determines how stream data is stored and
    # accessed.
    #
    # Different storage tiers offer varying levels of performance and cost
    # optimization to match your specific use case requirements.
    member stream_storage_configuration : AWS::KinesisVideo::StreamStorageConfiguration, "StreamStorageConfiguration", required: true

    define_shape_methods
  end

  class UpdateStreamStorageConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The configuration that consists of the `ScheduleExpression` and the
  # `DurationInMinutes` details that specify the scheduling to record from a
  # camera, or local media file, onto the Edge Agent. If the
  # `ScheduleConfig` is not provided in the `UploaderConfig`, then the Edge
  # Agent will upload at regular intervals (every 1 hour).
  class UploaderConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration that consists of the `ScheduleExpression` and the
    # `DurationInMinutes` details that specify the scheduling to record from
    # a camera, or local media file, onto the Edge Agent. If the
    # `ScheduleConfig` is not provided in this `UploaderConfig`, then the
    # Edge Agent will upload at regular intervals (every 1 hour).
    member schedule_config : AWS::KinesisVideo::ScheduleConfig, "ScheduleConfig", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideo::UploaderStatus, UploaderStatus,
    {Success, "SUCCESS", ""},
    {UserError, "USER_ERROR", ""},
    {SystemError, "SYSTEM_ERROR", ""},
  )

  struct VersionMismatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The stream version that you specified is not the latest version. To get
  # the latest version, use the
  # [DescribeStream](https://docs.aws.amazon.com/kinesisvideostreams/latest/dg/API_DescribeStream.html)
  # API.
  class VersionMismatchException < ServiceError
    json_error VersionMismatchExceptionPayload, message: message, message_key: "Message"
  end
end
