require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::KinesisVideo
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("kinesisvideo", config, sdk_id: "Kinesis Video")
    end

    # Creates a signaling channel.
    #
    # `CreateSignalingChannel` is an asynchronous operation.
    rest_operation create_signaling_channel, "CreateSignalingChannel", ::AWS::KinesisVideo::CreateSignalingChannelRequest, ::AWS::KinesisVideo::CreateSignalingChannelResponse, "POST", "/createSignalingChannel",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, AccountChannelLimitExceededException, ClientLimitExceededException, InvalidArgumentException, ResourceInUseException, TagsPerResourceExceededLimitException]

    # Creates a new Kinesis video stream.
    #
    # When you create a new stream, Kinesis Video Streams assigns it a
    # version number. When you change the stream's metadata, Kinesis Video
    # Streams updates the version.
    #
    # `CreateStream` is an asynchronous operation.
    #
    # For information about how the service works, see [How it
    # Works](https://docs.aws.amazon.com/kinesisvideostreams/latest/dg/how-it-works.html).
    #
    # You must have permissions for the `KinesisVideo:CreateStream` action.
    rest_operation create_stream, "CreateStream", ::AWS::KinesisVideo::CreateStreamRequest, ::AWS::KinesisVideo::CreateStreamResponse, "POST", "/createStream",
      body: input.to_json, content_type: "application/json",
      errors: [AccountStreamLimitExceededException, ClientLimitExceededException, DeviceStreamLimitExceededException, InvalidArgumentException, InvalidDeviceException, ResourceInUseException, TagsPerResourceExceededLimitException]

    # An asynchronous API that deletes a stream’s existing edge
    # configuration, as well as the corresponding media from the Edge Agent.
    #
    # When you invoke this API, the sync status is set to `DELETING`. A
    # deletion process starts, in which active edge jobs are stopped and all
    # media is deleted from the edge device. The time to delete varies,
    # depending on the total amount of stored media. If the deletion process
    # fails, the sync status changes to `DELETE_FAILED`. You will need to
    # re-try the deletion.
    #
    # When the deletion process has completed successfully, the edge
    # configuration is no longer accessible.
    rest_operation delete_edge_configuration, "DeleteEdgeConfiguration", ::AWS::KinesisVideo::DeleteEdgeConfigurationRequest, ::AWS::KinesisVideo::DeleteEdgeConfigurationResponse, "POST", "/deleteEdgeConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceNotFoundException, StreamEdgeConfigurationNotFoundException]

    # Deletes a specified signaling channel. `DeleteSignalingChannel` is an
    # asynchronous operation. If you don't specify the channel's current
    # version, the most recent version is deleted.
    rest_operation delete_signaling_channel, "DeleteSignalingChannel", ::AWS::KinesisVideo::DeleteSignalingChannelRequest, ::AWS::KinesisVideo::DeleteSignalingChannelResponse, "POST", "/deleteSignalingChannel",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceInUseException, ResourceNotFoundException, VersionMismatchException]

    # Deletes a Kinesis video stream and the data contained in the stream.
    #
    # This method marks the stream for deletion, and makes the data in the
    # stream inaccessible immediately.
    #
    # To ensure that you have the latest version of the stream before
    # deleting it, you can specify the stream version. Kinesis Video Streams
    # assigns a version to each stream. When you update a stream, Kinesis
    # Video Streams assigns a new version number. To get the latest stream
    # version, use the `DescribeStream` API.
    #
    # This operation requires permission for the `KinesisVideo:DeleteStream`
    # action.
    rest_operation delete_stream, "DeleteStream", ::AWS::KinesisVideo::DeleteStreamRequest, ::AWS::KinesisVideo::DeleteStreamResponse, "POST", "/deleteStream",
      body: input.to_json, content_type: "application/json",
      errors: [ClientLimitExceededException, InvalidArgumentException, NotAuthorizedException, ResourceInUseException, ResourceNotFoundException, VersionMismatchException]

    # Describes a stream’s edge configuration that was set using the
    # `StartEdgeConfigurationUpdate` API and the latest status of the edge
    # agent's recorder and uploader jobs. Use this API to get the status of
    # the configuration to determine if the configuration is in sync with
    # the Edge Agent. Use this API to evaluate the health of the Edge Agent.
    rest_operation describe_edge_configuration, "DescribeEdgeConfiguration", ::AWS::KinesisVideo::DescribeEdgeConfigurationRequest, ::AWS::KinesisVideo::DescribeEdgeConfigurationResponse, "POST", "/describeEdgeConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceNotFoundException, StreamEdgeConfigurationNotFoundException],
      traits: {response_contains_sensitive: true}

    # Gets the `ImageGenerationConfiguration` for a given Kinesis video
    # stream.
    rest_operation describe_image_generation_configuration, "DescribeImageGenerationConfiguration", ::AWS::KinesisVideo::DescribeImageGenerationConfigurationRequest, ::AWS::KinesisVideo::DescribeImageGenerationConfigurationResponse, "POST", "/describeImageGenerationConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceNotFoundException]

    # Returns the most current information about the stream. The
    # `streamName` or `streamARN` should be provided in the input.
    rest_operation describe_mapped_resource_configuration, "DescribeMappedResourceConfiguration", ::AWS::KinesisVideo::DescribeMappedResourceConfigurationRequest, ::AWS::KinesisVideo::DescribeMappedResourceConfigurationResponse, "POST", "/describeMappedResourceConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceNotFoundException]

    # Returns the most current information about the channel. Specify the
    # `ChannelName` or `ChannelARN` in the input.
    rest_operation describe_media_storage_configuration, "DescribeMediaStorageConfiguration", ::AWS::KinesisVideo::DescribeMediaStorageConfigurationRequest, ::AWS::KinesisVideo::DescribeMediaStorageConfigurationResponse, "POST", "/describeMediaStorageConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceNotFoundException]

    # Gets the `NotificationConfiguration` for a given Kinesis video stream.
    rest_operation describe_notification_configuration, "DescribeNotificationConfiguration", ::AWS::KinesisVideo::DescribeNotificationConfigurationRequest, ::AWS::KinesisVideo::DescribeNotificationConfigurationResponse, "POST", "/describeNotificationConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceNotFoundException]

    # Returns the most current information about the signaling channel. You
    # must specify either the name or the Amazon Resource Name (ARN) of the
    # channel that you want to describe.
    rest_operation describe_signaling_channel, "DescribeSignalingChannel", ::AWS::KinesisVideo::DescribeSignalingChannelRequest, ::AWS::KinesisVideo::DescribeSignalingChannelResponse, "POST", "/describeSignalingChannel",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceNotFoundException]

    # Returns the most current information about the specified stream. You
    # must specify either the `StreamName` or the `StreamARN`.
    rest_operation describe_stream, "DescribeStream", ::AWS::KinesisVideo::DescribeStreamRequest, ::AWS::KinesisVideo::DescribeStreamResponse, "POST", "/describeStream",
      body: input.to_json, content_type: "application/json",
      errors: [ClientLimitExceededException, InvalidArgumentException, NotAuthorizedException, ResourceNotFoundException]

    # Retrieves the current storage configuration for the specified Kinesis
    # video stream.
    #
    # In the request, you must specify either the `StreamName` or the
    # `StreamARN`.
    #
    # You must have permissions for the
    # `KinesisVideo:DescribeStreamStorageConfiguration` action.
    rest_operation describe_stream_storage_configuration, "DescribeStreamStorageConfiguration", ::AWS::KinesisVideo::DescribeStreamStorageConfigurationRequest, ::AWS::KinesisVideo::DescribeStreamStorageConfigurationResponse, "POST", "/describeStreamStorageConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceNotFoundException]

    # Gets an endpoint for a specified stream for either reading or writing.
    # Use this endpoint in your application to read from the specified
    # stream (using the `GetMedia` or `GetMediaForFragmentList` operations)
    # or write to it (using the `PutMedia` operation).
    #
    # **Note:**
    #
    # The returned endpoint does not have the API name appended. The client
    # needs to add the API name to the returned endpoint.
    #
    # In the request, specify the stream either by `StreamName` or
    # `StreamARN`.
    rest_operation get_data_endpoint, "GetDataEndpoint", ::AWS::KinesisVideo::GetDataEndpointRequest, ::AWS::KinesisVideo::GetDataEndpointResponse, "POST", "/getDataEndpoint",
      body: input.to_json, content_type: "application/json",
      errors: [ClientLimitExceededException, InvalidArgumentException, NotAuthorizedException, ResourceNotFoundException]

    # Provides an endpoint for the specified signaling channel to send and
    # receive messages. This API uses the
    # `SingleMasterChannelEndpointConfiguration` input parameter, which
    # consists of the `Protocols` and `Role` properties.
    #
    # `Protocols` is used to determine the communication mechanism. For
    # example, if you specify `WSS` as the protocol, this API produces a
    # secure websocket endpoint. If you specify `HTTPS` as the protocol,
    # this API generates an HTTPS endpoint. If you specify `WEBRTC` as the
    # protocol, but the signaling channel isn't configured for ingestion,
    # you will receive the error `InvalidArgumentException`.
    #
    # `Role` determines the messaging permissions. A `MASTER` role results
    # in this API generating an endpoint that a client can use to
    # communicate with any of the viewers on the channel. A `VIEWER` role
    # results in this API generating an endpoint that a client can use to
    # communicate only with a `MASTER`.
    rest_operation get_signaling_channel_endpoint, "GetSignalingChannelEndpoint", ::AWS::KinesisVideo::GetSignalingChannelEndpointRequest, ::AWS::KinesisVideo::GetSignalingChannelEndpointResponse, "POST", "/getSignalingChannelEndpoint",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceInUseException, ResourceNotFoundException]

    # Returns an array of edge configurations associated with the specified
    # Edge Agent.
    #
    # In the request, you must specify the Edge Agent `HubDeviceArn`.
    rest_operation list_edge_agent_configurations, "ListEdgeAgentConfigurations", ::AWS::KinesisVideo::ListEdgeAgentConfigurationsRequest, ::AWS::KinesisVideo::ListEdgeAgentConfigurationsResponse, "POST", "/listEdgeAgentConfigurations",
      body: input.to_json, content_type: "application/json",
      errors: [ClientLimitExceededException, InvalidArgumentException, NotAuthorizedException],
      traits: {response_contains_sensitive: true}

    # Returns an array of `ChannelInfo` objects. Each object describes a
    # signaling channel. To retrieve only those channels that satisfy a
    # specific condition, you can specify a `ChannelNameCondition`.
    rest_operation list_signaling_channels, "ListSignalingChannels", ::AWS::KinesisVideo::ListSignalingChannelsRequest, ::AWS::KinesisVideo::ListSignalingChannelsResponse, "POST", "/listSignalingChannels",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException]

    # Returns an array of `StreamInfo` objects. Each object describes a
    # stream. To retrieve only streams that satisfy a specific condition,
    # you can specify a `StreamNameCondition`.
    rest_operation list_streams, "ListStreams", ::AWS::KinesisVideo::ListStreamsRequest, ::AWS::KinesisVideo::ListStreamsResponse, "POST", "/listStreams",
      body: input.to_json, content_type: "application/json",
      errors: [ClientLimitExceededException, InvalidArgumentException]

    # Returns a list of tags associated with the specified signaling
    # channel.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::KinesisVideo::ListTagsForResourceRequest, ::AWS::KinesisVideo::ListTagsForResourceResponse, "POST", "/ListTagsForResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceNotFoundException]

    # Returns a list of tags associated with the specified stream.
    #
    # In the request, you must specify either the `StreamName` or the
    # `StreamARN`.
    rest_operation list_tags_for_stream, "ListTagsForStream", ::AWS::KinesisVideo::ListTagsForStreamRequest, ::AWS::KinesisVideo::ListTagsForStreamResponse, "POST", "/listTagsForStream",
      body: input.to_json, content_type: "application/json",
      errors: [ClientLimitExceededException, InvalidArgumentException, InvalidResourceFormatException, NotAuthorizedException, ResourceNotFoundException]

    # An asynchronous API that updates a stream’s existing edge
    # configuration. The Kinesis Video Stream will sync the stream’s edge
    # configuration with the Edge Agent IoT Greengrass component that runs
    # on an IoT Hub Device, setup at your premise. The time to sync can vary
    # and depends on the connectivity of the Hub Device. The `SyncStatus`
    # will be updated as the edge configuration is acknowledged, and synced
    # with the Edge Agent.
    #
    # If this API is invoked for the first time, a new edge configuration
    # will be created for the stream, and the sync status will be set to
    # `SYNCING`. You will have to wait for the sync status to reach a
    # terminal state such as: `IN_SYNC`, or `SYNC_FAILED`, before using this
    # API again. If you invoke this API during the syncing process, a
    # `ResourceInUseException` will be thrown. The connectivity of the
    # stream’s edge configuration and the Edge Agent will be retried for
    # 15 minutes. After 15 minutes, the status will transition into the
    # `SYNC_FAILED` state.
    #
    # To move an edge configuration from one device to another, use
    # DeleteEdgeConfiguration to delete the current edge configuration. You
    # can then invoke StartEdgeConfigurationUpdate with an updated Hub
    # Device ARN.
    rest_operation start_edge_configuration_update, "StartEdgeConfigurationUpdate", ::AWS::KinesisVideo::StartEdgeConfigurationUpdateRequest, ::AWS::KinesisVideo::StartEdgeConfigurationUpdateResponse, "POST", "/startEdgeConfigurationUpdate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, NoDataRetentionException, ResourceInUseException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Adds one or more tags to a signaling channel. A *tag* is a key-value
    # pair (the value is optional) that you can define and assign to Amazon
    # Web Services resources. If you specify a tag that already exists, the
    # tag value is replaced with the value that you specify in the request.
    # For more information, see [Using Cost Allocation
    # Tags](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-alloc-tags.html)
    # in the *Billing and Cost Management and Cost Management User Guide*.
    rest_operation tag_resource, "TagResource", ::AWS::KinesisVideo::TagResourceRequest, ::AWS::KinesisVideo::TagResourceResponse, "POST", "/TagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceNotFoundException, TagsPerResourceExceededLimitException]

    # Adds one or more tags to a stream. A *tag* is a key-value pair (the
    # value is optional) that you can define and assign to Amazon Web
    # Services resources. If you specify a tag that already exists, the tag
    # value is replaced with the value that you specify in the request. For
    # more information, see [Using Cost Allocation
    # Tags](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-alloc-tags.html)
    # in the *Billing and Cost Management and Cost Management User Guide*.
    #
    # You must provide either the `StreamName` or the `StreamARN`.
    #
    # This operation requires permission for the `KinesisVideo:TagStream`
    # action.
    #
    # A Kinesis video stream can support up to 50 tags.
    rest_operation tag_stream, "TagStream", ::AWS::KinesisVideo::TagStreamRequest, ::AWS::KinesisVideo::TagStreamResponse, "POST", "/tagStream",
      body: input.to_json, content_type: "application/json",
      errors: [ClientLimitExceededException, InvalidArgumentException, InvalidResourceFormatException, NotAuthorizedException, ResourceNotFoundException, TagsPerResourceExceededLimitException]

    # Removes one or more tags from a signaling channel. In the request,
    # specify only a tag key or keys; don't specify the value. If you
    # specify a tag key that does not exist, it's ignored.
    rest_operation untag_resource, "UntagResource", ::AWS::KinesisVideo::UntagResourceRequest, ::AWS::KinesisVideo::UntagResourceResponse, "POST", "/UntagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceNotFoundException]

    # Removes one or more tags from a stream. In the request, specify only a
    # tag key or keys; don't specify the value. If you specify a tag key
    # that does not exist, it's ignored.
    #
    # In the request, you must provide the `StreamName` or `StreamARN`.
    rest_operation untag_stream, "UntagStream", ::AWS::KinesisVideo::UntagStreamRequest, ::AWS::KinesisVideo::UntagStreamResponse, "POST", "/untagStream",
      body: input.to_json, content_type: "application/json",
      errors: [ClientLimitExceededException, InvalidArgumentException, InvalidResourceFormatException, NotAuthorizedException, ResourceNotFoundException]

    # Increases or decreases the stream's data retention period by the value
    # that you specify. To indicate whether you want to increase or decrease
    # the data retention period, specify the `Operation` parameter in the
    # request body. In the request, you must specify either the `StreamName`
    # or the `StreamARN`.
    #
    # This operation requires permission for the
    # `KinesisVideo:UpdateDataRetention` action.
    #
    # Changing the data retention period affects the data in the stream as
    # follows:
    #
    # - If the data retention period is increased, existing data is retained
    #   for the new retention period. For example, if the data retention
    #   period is increased from one hour to seven hours, all existing data
    #   is retained for seven hours.
    # - If the data retention period is decreased, existing data is retained
    #   for the new retention period. For example, if the data retention
    #   period is decreased from seven hours to one hour, all existing data
    #   is retained for one hour, and any data older than one hour is
    #   deleted immediately.
    rest_operation update_data_retention, "UpdateDataRetention", ::AWS::KinesisVideo::UpdateDataRetentionRequest, ::AWS::KinesisVideo::UpdateDataRetentionResponse, "POST", "/updateDataRetention",
      body: input.to_json, content_type: "application/json",
      errors: [ClientLimitExceededException, InvalidArgumentException, NotAuthorizedException, ResourceInUseException, ResourceNotFoundException, VersionMismatchException]

    # Updates the `StreamInfo` and `ImageProcessingConfiguration` fields.
    rest_operation update_image_generation_configuration, "UpdateImageGenerationConfiguration", ::AWS::KinesisVideo::UpdateImageGenerationConfigurationRequest, ::AWS::KinesisVideo::UpdateImageGenerationConfigurationResponse, "POST", "/updateImageGenerationConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, NoDataRetentionException, ResourceInUseException, ResourceNotFoundException]

    # Associates a `SignalingChannel` to a stream to store the media. There
    # are two signaling modes that you can specify :
    #
    # - If `StorageStatus` is enabled, the data will be stored in the
    #   `StreamARN` provided. In order for WebRTC Ingestion to work, the
    #   stream must have data retention enabled.
    # - If `StorageStatus` is disabled, no data will be stored, and the
    #   `StreamARN` parameter will not be needed.
    #
    # **Important:**
    #
    # If `StorageStatus` is enabled, direct peer-to-peer (master-viewer)
    # connections no longer occur. Peers connect directly to the storage
    # session. You must call the `JoinStorageSession` API to trigger an SDP
    # offer send and establish a connection between a peer and the storage
    # session.
    rest_operation update_media_storage_configuration, "UpdateMediaStorageConfiguration", ::AWS::KinesisVideo::UpdateMediaStorageConfigurationRequest, ::AWS::KinesisVideo::UpdateMediaStorageConfigurationResponse, "POST", "/updateMediaStorageConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, NoDataRetentionException, ResourceInUseException, ResourceNotFoundException]

    # Updates the notification information for a stream.
    rest_operation update_notification_configuration, "UpdateNotificationConfiguration", ::AWS::KinesisVideo::UpdateNotificationConfigurationRequest, ::AWS::KinesisVideo::UpdateNotificationConfigurationResponse, "POST", "/updateNotificationConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, NoDataRetentionException, ResourceInUseException, ResourceNotFoundException]

    # Updates the existing signaling channel. This is an asynchronous
    # operation and takes time to complete.
    #
    # If the `MessageTtlSeconds` value is updated (either increased or
    # reduced), it only applies to new messages sent via this channel after
    # it's been updated. Existing messages are still expired as per the
    # previous `MessageTtlSeconds` value.
    rest_operation update_signaling_channel, "UpdateSignalingChannel", ::AWS::KinesisVideo::UpdateSignalingChannelRequest, ::AWS::KinesisVideo::UpdateSignalingChannelResponse, "POST", "/updateSignalingChannel",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceInUseException, ResourceNotFoundException, VersionMismatchException]

    # Updates stream metadata, such as the device name and media type.
    #
    # You must provide the stream name or the Amazon Resource Name (ARN) of
    # the stream.
    #
    # To make sure that you have the latest version of the stream before
    # updating it, you can specify the stream version. Kinesis Video Streams
    # assigns a version to each stream. When you update a stream, Kinesis
    # Video Streams assigns a new version number. To get the latest stream
    # version, use the `DescribeStream` API.
    #
    # `UpdateStream` is an asynchronous operation, and takes time to
    # complete.
    rest_operation update_stream, "UpdateStream", ::AWS::KinesisVideo::UpdateStreamRequest, ::AWS::KinesisVideo::UpdateStreamResponse, "POST", "/updateStream",
      body: input.to_json, content_type: "application/json",
      errors: [ClientLimitExceededException, InvalidArgumentException, NotAuthorizedException, ResourceInUseException, ResourceNotFoundException, VersionMismatchException]

    # Updates the storage configuration for an existing Kinesis video
    # stream.
    #
    # This operation allows you to modify the storage tier settings for a
    # stream, enabling you to optimize storage costs and performance based
    # on your access patterns.
    #
    # `UpdateStreamStorageConfiguration` is an asynchronous operation.
    #
    # You must have permissions for the
    # `KinesisVideo:UpdateStreamStorageConfiguration` action.
    rest_operation update_stream_storage_configuration, "UpdateStreamStorageConfiguration", ::AWS::KinesisVideo::UpdateStreamStorageConfigurationRequest, ::AWS::KinesisVideo::UpdateStreamStorageConfigurationResponse, "POST", "/updateStreamStorageConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceInUseException, ResourceNotFoundException, VersionMismatchException]

    def describe_mapped_resource_configuration_pages(input : DescribeMappedResourceConfigurationRequest) : ::Iterator(DescribeMappedResourceConfigurationResponse)
      Paginators::DescribeMappedResourceConfiguration.new(self, input)
    end

    define_kwargs_overload(:describe_mapped_resource_configuration_pages, DescribeMappedResourceConfigurationRequest, ::Iterator(DescribeMappedResourceConfigurationResponse))

    def describe_mapped_resource_configuration_each_item(input : DescribeMappedResourceConfigurationRequest) : ::Iterator(MappedResourceConfigurationListItem)
      describe_mapped_resource_configuration_pages(input).flat_map do |page|
        page.mapped_resource_configuration_list || ::Array(MappedResourceConfigurationListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_mapped_resource_configuration_each_item, DescribeMappedResourceConfigurationRequest, ::Iterator(MappedResourceConfigurationListItem))

    def list_edge_agent_configurations_pages(input : ListEdgeAgentConfigurationsRequest) : ::Iterator(ListEdgeAgentConfigurationsResponse)
      Paginators::ListEdgeAgentConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_edge_agent_configurations_pages, ListEdgeAgentConfigurationsRequest, ::Iterator(ListEdgeAgentConfigurationsResponse))

    def list_edge_agent_configurations_each_item(input : ListEdgeAgentConfigurationsRequest) : ::Iterator(ListEdgeAgentConfigurationsEdgeConfig)
      list_edge_agent_configurations_pages(input).flat_map do |page|
        page.edge_configs || ::Array(ListEdgeAgentConfigurationsEdgeConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_edge_agent_configurations_each_item, ListEdgeAgentConfigurationsRequest, ::Iterator(ListEdgeAgentConfigurationsEdgeConfig))

    def list_signaling_channels_pages(input : ListSignalingChannelsRequest) : ::Iterator(ListSignalingChannelsResponse)
      Paginators::ListSignalingChannels.new(self, input)
    end

    define_kwargs_overload(:list_signaling_channels_pages, ListSignalingChannelsRequest, ::Iterator(ListSignalingChannelsResponse))

    def list_signaling_channels_each_item(input : ListSignalingChannelsRequest) : ::Iterator(ChannelInfo)
      list_signaling_channels_pages(input).flat_map do |page|
        page.channel_info_list || ::Array(ChannelInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_signaling_channels_each_item, ListSignalingChannelsRequest, ::Iterator(ChannelInfo))

    def list_streams_pages(input : ListStreamsRequest) : ::Iterator(ListStreamsResponse)
      Paginators::ListStreams.new(self, input)
    end

    define_kwargs_overload(:list_streams_pages, ListStreamsRequest, ::Iterator(ListStreamsResponse))

    def list_streams_each_item(input : ListStreamsRequest) : ::Iterator(StreamInfo)
      list_streams_pages(input).flat_map do |page|
        page.stream_info_list || ::Array(StreamInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_streams_each_item, ListStreamsRequest, ::Iterator(StreamInfo))
    OPERATIONS = {
      {name: :create_signaling_channel, input: CreateSignalingChannelRequest, output: CreateSignalingChannelResponse, kind: :request},
      {name: :create_stream, input: CreateStreamRequest, output: CreateStreamResponse, kind: :request},
      {name: :delete_edge_configuration, input: DeleteEdgeConfigurationRequest, output: DeleteEdgeConfigurationResponse, kind: :request},
      {name: :delete_signaling_channel, input: DeleteSignalingChannelRequest, output: DeleteSignalingChannelResponse, kind: :request},
      {name: :delete_stream, input: DeleteStreamRequest, output: DeleteStreamResponse, kind: :request},
      {name: :describe_edge_configuration, input: DescribeEdgeConfigurationRequest, output: DescribeEdgeConfigurationResponse, kind: :request},
      {name: :describe_image_generation_configuration, input: DescribeImageGenerationConfigurationRequest, output: DescribeImageGenerationConfigurationResponse, kind: :request},
      {name: :describe_mapped_resource_configuration, input: DescribeMappedResourceConfigurationRequest, output: DescribeMappedResourceConfigurationResponse, kind: :request},
      {name: :describe_media_storage_configuration, input: DescribeMediaStorageConfigurationRequest, output: DescribeMediaStorageConfigurationResponse, kind: :request},
      {name: :describe_notification_configuration, input: DescribeNotificationConfigurationRequest, output: DescribeNotificationConfigurationResponse, kind: :request},
      {name: :describe_signaling_channel, input: DescribeSignalingChannelRequest, output: DescribeSignalingChannelResponse, kind: :request},
      {name: :describe_stream, input: DescribeStreamRequest, output: DescribeStreamResponse, kind: :request},
      {name: :describe_stream_storage_configuration, input: DescribeStreamStorageConfigurationRequest, output: DescribeStreamStorageConfigurationResponse, kind: :request},
      {name: :get_data_endpoint, input: GetDataEndpointRequest, output: GetDataEndpointResponse, kind: :request},
      {name: :get_signaling_channel_endpoint, input: GetSignalingChannelEndpointRequest, output: GetSignalingChannelEndpointResponse, kind: :request},
      {name: :list_edge_agent_configurations, input: ListEdgeAgentConfigurationsRequest, output: ListEdgeAgentConfigurationsResponse, kind: :request},
      {name: :list_signaling_channels, input: ListSignalingChannelsRequest, output: ListSignalingChannelsResponse, kind: :request},
      {name: :list_streams, input: ListStreamsRequest, output: ListStreamsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_tags_for_stream, input: ListTagsForStreamRequest, output: ListTagsForStreamResponse, kind: :request},
      {name: :start_edge_configuration_update, input: StartEdgeConfigurationUpdateRequest, output: StartEdgeConfigurationUpdateResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :tag_stream, input: TagStreamRequest, output: TagStreamResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :untag_stream, input: UntagStreamRequest, output: UntagStreamResponse, kind: :request},
      {name: :update_data_retention, input: UpdateDataRetentionRequest, output: UpdateDataRetentionResponse, kind: :request},
      {name: :update_image_generation_configuration, input: UpdateImageGenerationConfigurationRequest, output: UpdateImageGenerationConfigurationResponse, kind: :request},
      {name: :update_media_storage_configuration, input: UpdateMediaStorageConfigurationRequest, output: UpdateMediaStorageConfigurationResponse, kind: :request},
      {name: :update_notification_configuration, input: UpdateNotificationConfigurationRequest, output: UpdateNotificationConfigurationResponse, kind: :request},
      {name: :update_signaling_channel, input: UpdateSignalingChannelRequest, output: UpdateSignalingChannelResponse, kind: :request},
      {name: :update_stream, input: UpdateStreamRequest, output: UpdateStreamResponse, kind: :request},
      {name: :update_stream_storage_configuration, input: UpdateStreamStorageConfigurationRequest, output: UpdateStreamStorageConfigurationResponse, kind: :request},
    }
  end
end
