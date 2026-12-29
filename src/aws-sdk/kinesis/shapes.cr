require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Kinesis
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Specifies that you do not have the permissions required to perform this
  # operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # A dead-letter record that was not acknowledged, and why.
  class AcknowledgeDeadLetterQueueRecordsErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record that was not acknowledged.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    # **Required.**
    # A code identifying the type of failure. One of
    # `ResourceNotFoundException`, `InvalidArgumentException`,
    # `ThrottlingException`, or `InternalFailureException`.
    member error_code : ::String, "ErrorCode", required: true

    # A description of the cause of the failure.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class AcknowledgeDeadLetterQueueRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the queue whose dead-letter records are acknowledged.
    member queue_arn : ::String, "QueueARN", required: true, nonblank: true

    # **Required.**
    # The dead-letter records to acknowledge, identified by their receipt
    # handles.
    member entries : ::Array(AWS::Kinesis::AcknowledgeDeadLetterQueueRecordsRequestEntry), "Entries", required: true

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        queue_arn: @queue_arn,
      )
    end
  end

  class AcknowledgeDeadLetterQueueRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The records that were acknowledged.
    member successful : ::Array(AWS::Kinesis::AcknowledgeDeadLetterQueueRecordsResultEntry), "Successful", required: true

    # **Required.**
    # The records that were not acknowledged, each with the reason the entry
    # failed.
    member failed : ::Array(AWS::Kinesis::AcknowledgeDeadLetterQueueRecordsErrorEntry), "Failed", required: true

    define_shape_methods
  end

  # A dead-letter record to acknowledge, identified by its receipt handle.
  class AcknowledgeDeadLetterQueueRecordsRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record to acknowledge, as returned by
    # ReceiveDeadLetterQueueRecords.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    define_shape_methods
  end

  # A dead-letter record that was acknowledged.
  class AcknowledgeDeadLetterQueueRecordsResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record that was acknowledged.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    define_shape_methods
  end

  # A record that was not acknowledged, and why.
  class AcknowledgeQueueRecordsErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record that was not acknowledged.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    # **Required.**
    # A code identifying the type of failure. One of
    # `ResourceNotFoundException`, `InvalidArgumentException`,
    # `ThrottlingException`, or `InternalFailureException`.
    member error_code : ::String, "ErrorCode", required: true

    # A description of the cause of the failure.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class AcknowledgeQueueRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the queue the records were received from.
    member queue_arn : ::String, "QueueARN", required: true, nonblank: true

    # **Required.**
    # The records to acknowledge, identified by their receipt handles.
    member entries : ::Array(AWS::Kinesis::AcknowledgeQueueRecordsRequestEntry), "Entries", required: true

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        queue_arn: @queue_arn,
      )
    end
  end

  class AcknowledgeQueueRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The records that were acknowledged.
    member successful : ::Array(AWS::Kinesis::AcknowledgeQueueRecordsResultEntry), "Successful", required: true

    # **Required.**
    # The records that were not acknowledged, each with the reason the entry
    # failed.
    member failed : ::Array(AWS::Kinesis::AcknowledgeQueueRecordsErrorEntry), "Failed", required: true

    define_shape_methods
  end

  # A record to acknowledge, identified by its receipt handle.
  class AcknowledgeQueueRecordsRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record to acknowledge, as returned by
    # ReceiveQueueRecords.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    define_shape_methods
  end

  # A record that was acknowledged.
  class AcknowledgeQueueRecordsResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record that was acknowledged.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    define_shape_methods
  end

  # Represents the input for `AddTagsToStream`.
  class AddTagsToStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # A set of up to 50 key-value pairs to use to create the tags. A tag
    # consists of a required key and an optional value. You can add up to 50
    # tags per resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  # Describes the configuration and current status of a channel.
  class ChannelDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the channel.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the channel.
    member channel_arn : ::String, "ChannelARN", required: true

    # **Required.**
    # The unique identifier of the channel.
    member channel_id : ::String, "ChannelId", required: true

    # **Required.**
    # The current status of the channel. Valid values:
    #
    # - `CREATING` - The channel is being created.
    # - `ACTIVE` - The channel is ready to deliver records.
    # - `UPDATING` - The channel configuration is being updated.
    # - `DELETING` - The channel is being deleted.
    # - `FAILED` - See `ChannelStatusReason` for the failure cause.
    member channel_status : (AWS::Kinesis::ChannelStatus | ::String), "ChannelStatus", converter: AWS::Kinesis::Converters::ChannelStatus, required: true

    # **Required.**
    # The time at which the channel was created.
    member channel_creation_timestamp : ::Time, "ChannelCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that Amazon Kinesis
    # Data Streams assumes to write records to the destination.
    member service_execution_role_arn : ::String, "ServiceExecutionRoleARN", required: true

    # **Required.**
    # The source stream configuration for the channel.
    member stream_configuration_list : ::Array(AWS::Kinesis::ChannelStreamDescription), "StreamConfigurationList", required: true

    # **Required.**
    # The Amazon CloudWatch Logs configuration for the channel.
    member logging_configuration : AWS::Kinesis::ChannelLoggingConfiguration, "LoggingConfiguration", required: true

    # A message describing the reason for a `FAILED` status.
    member channel_status_reason : ::String, "ChannelStatusReason"

    # The configuration for delivery to a general purpose Amazon S3 bucket.
    # Present only when the channel destination is a general purpose Amazon
    # S3 bucket.
    member s3_destination_configuration : AWS::Kinesis::S3DestinationDescription, "S3DestinationConfiguration"

    # The configuration for delivery to streaming tables on Apache Iceberg
    # in Amazon S3 Tables. Present only when the channel destination is a
    # streaming table.
    member s3_tables_destination_configuration : AWS::Kinesis::S3TablesDestinationDescription, "S3TablesDestinationConfiguration"

    # The Amazon Web Services KMS key configuration that Amazon Kinesis Data
    # Streams uses to encrypt data delivered to the channel's destination.
    member encryption_configuration : AWS::Kinesis::ChannelEncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::ChannelDestinationType, ChannelDestinationType,
    {S3, "S3", ""},
    {S3Tables, "S3_TABLES", ""},
  )

  # Specifies the Amazon Web Services KMS key that Amazon Kinesis Data
  # Streams uses to encrypt data delivered to the channel's destination.
  class ChannelEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The encryption type. The only valid value is `KMS`.
    member encryption_type : (AWS::Kinesis::ChannelEncryptionType | ::String), "EncryptionType", converter: AWS::Kinesis::Converters::ChannelEncryptionType, required: true

    # **Required.**
    # The identifier of the customer managed Amazon Web Services KMS key.
    # You cannot use the Amazon Kinesis Data Streams service key
    # (`aws/kinesis`).
    member key_id : ::String, "KeyId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::ChannelEncryptionType, ChannelEncryptionType,
    {Kms, "KMS", ""},
  )

  # The Amazon CloudWatch Logs configuration for a channel.
  class ChannelLoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon CloudWatch Logs settings for the channel.
    member cloud_watch_logs : AWS::Kinesis::CloudWatchLogs, "CloudWatchLogs", required: true

    define_shape_methods
  end

  # The updated Amazon CloudWatch Logs configuration for a channel. Used in
  # UpdateChannel.
  class ChannelLoggingUpdateInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated Amazon CloudWatch Logs settings, including whether logging
    # is enabled and the target log group and log stream.
    member cloud_watch_logs : AWS::Kinesis::CloudWatchLogsUpdateInput, "CloudWatchLogs", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::ChannelStatus, ChannelStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # Specifies the source stream and record configuration when creating a
  # channel.
  class ChannelStreamConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the source Kinesis data stream.
    member stream_arn : ::String, "StreamARN", required: true

    # **Required.**
    # The record format configuration for the source stream.
    member record_configuration : AWS::Kinesis::RecordConfiguration, "RecordConfiguration", required: true

    define_shape_methods
  end

  # Describes the source stream of a channel.
  class ChannelStreamDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the source Kinesis data stream.
    member stream_arn : ::String, "StreamARN", required: true

    # **Required.**
    # The time at which the source stream was created.
    member stream_creation_timestamp : ::Time, "StreamCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The record format configuration for the source stream.
    member record_configuration : AWS::Kinesis::RecordConfiguration, "RecordConfiguration", required: true

    define_shape_methods
  end

  # Identifies a source stream associated with a channel.
  class ChannelStreamIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the source Kinesis data stream.
    member stream_arn : ::String, "StreamARN", required: true

    # **Required.**
    # The time at which the source stream was created.
    member stream_creation_timestamp : ::Time, "StreamCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # A summary of a channel, returned by ListChannels.
  class ChannelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the channel.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the channel.
    member channel_arn : ::String, "ChannelARN", required: true

    # **Required.**
    # The unique identifier of the channel.
    member channel_id : ::String, "ChannelId", required: true

    # **Required.**
    # The current status of the channel. Valid values:
    #
    # - `CREATING` - The channel is being created.
    # - `ACTIVE` - The channel is ready to deliver records.
    # - `UPDATING` - The channel configuration is being updated.
    # - `DELETING` - The channel is being deleted.
    # - `FAILED` - See `ChannelStatusReason` for the failure cause.
    member channel_status : (AWS::Kinesis::ChannelStatus | ::String), "ChannelStatus", converter: AWS::Kinesis::Converters::ChannelStatus, required: true

    # **Required.**
    # The time at which the channel was created.
    member channel_creation_timestamp : ::Time, "ChannelCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The destination type of the channel. Valid values:
    #
    # - `S3` - Delivery to a general purpose Amazon S3 bucket.
    # - `S3_TABLES` - Delivery to streaming tables on Apache Iceberg.
    member channel_destination_type : (AWS::Kinesis::ChannelDestinationType | ::String), "ChannelDestinationType", converter: AWS::Kinesis::Converters::ChannelDestinationType, required: true

    # **Required.**
    # The source streams associated with the channel.
    member streams : ::Array(AWS::Kinesis::ChannelStreamIdentifier), "Streams", required: true

    # A message describing the reason for a `FAILED` status.
    member channel_status_reason : ::String, "ChannelStatusReason"

    define_shape_methods
  end

  # Output parameter of the GetRecords API. The existing child shard of the
  # current shard.
  class ChildShard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The shard ID of the existing child shard of the current shard.
    member shard_id : ::String, "ShardId", required: true

    # **Required.**
    # The current shard that is the parent of the existing child shard.
    member parent_shards : ::Array(::String), "ParentShards", required: true

    # **Required.**
    member hash_key_range : AWS::Kinesis::HashKeyRange, "HashKeyRange", required: true

    define_shape_methods
  end

  # The Amazon CloudWatch Logs settings for channel logging.
  class CloudWatchLogs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether logging to Amazon CloudWatch Logs is enabled.
    member enabled : ::Bool, "Enabled", required: true

    # The name of the Amazon CloudWatch Logs log group. Defaults to
    # `/aws/kinesis/{channelName}/{channelId}`.
    member log_group_name : ::String, "LogGroupName"

    # The name of the Amazon CloudWatch Logs log stream. Defaults to
    # `DestinationDelivery`.
    member log_stream_name : ::String, "LogStreamName"

    define_shape_methods
  end

  # The updated Amazon CloudWatch Logs settings for a channel.
  class CloudWatchLogsUpdateInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether logging to Amazon CloudWatch Logs is enabled.
    member enabled : ::Bool, "Enabled", required: true

    # The name of the Amazon CloudWatch Logs log group.
    member log_group_name : ::String, "LogGroupName"

    # The name of the Amazon CloudWatch Logs log stream.
    member log_stream_name : ::String, "LogStreamName"

    define_shape_methods
  end

  # An object that represents the details of the consumer you registered.
  # This type of object is returned by RegisterStreamConsumer.
  class Consumer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the consumer is something you choose when you register the
    # consumer.
    member consumer_name : ::String, "ConsumerName", required: true

    # **Required.**
    # When you register a consumer, Kinesis Data Streams generates an ARN
    # for it. You need this ARN to be able to call SubscribeToShard.
    #
    # If you delete a consumer and then create a new one with the same name,
    # it won't have the same ARN. That's because consumer ARNs contain the
    # creation timestamp. This is important to keep in mind if you have IAM
    # policies that reference consumer ARNs.
    member consumer_arn : ::String, "ConsumerARN", required: true

    # **Required.**
    # A consumer can't read data while in the `CREATING` or `DELETING`
    # states.
    member consumer_status : (AWS::Kinesis::ConsumerStatus | ::String), "ConsumerStatus", converter: AWS::Kinesis::Converters::ConsumerStatus, required: true

    # **Required.**
    member consumer_creation_timestamp : ::Time, "ConsumerCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # An object that represents the details of a registered consumer. This
  # type of object is returned by DescribeStreamConsumer.
  class ConsumerDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the consumer is something you choose when you register the
    # consumer.
    member consumer_name : ::String, "ConsumerName", required: true

    # **Required.**
    # When you register a consumer, Kinesis Data Streams generates an ARN
    # for it. You need this ARN to be able to call SubscribeToShard.
    #
    # If you delete a consumer and then create a new one with the same name,
    # it won't have the same ARN. That's because consumer ARNs contain the
    # creation timestamp. This is important to keep in mind if you have IAM
    # policies that reference consumer ARNs.
    member consumer_arn : ::String, "ConsumerARN", required: true

    # **Required.**
    # A consumer can't read data while in the `CREATING` or `DELETING`
    # states.
    member consumer_status : (AWS::Kinesis::ConsumerStatus | ::String), "ConsumerStatus", converter: AWS::Kinesis::Converters::ConsumerStatus, required: true

    # **Required.**
    member consumer_creation_timestamp : ::Time, "ConsumerCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ARN of the stream with which you registered the consumer.
    member stream_arn : ::String, "StreamARN", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::ConsumerStatus, ConsumerStatus,
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Active, "ACTIVE", ""},
  )

  class CreateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the channel. The name is unique within your Amazon Web
    # Services account and Amazon Web Services Region.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that Amazon Kinesis
    # Data Streams assumes to write records to the destination.
    member service_execution_role_arn : ::String, "ServiceExecutionRoleARN", required: true

    # **Required.**
    # The source stream configuration for the channel. Currently, one stream
    # is supported per channel.
    member stream_configuration_list : ::Array(AWS::Kinesis::ChannelStreamConfiguration), "StreamConfigurationList", required: true

    # The configuration for delivery to a general purpose Amazon S3 bucket.
    # Specify this parameter when `S3TablesDestinationConfiguration` is not
    # specified.
    member s3_destination_configuration : AWS::Kinesis::S3DestinationConfiguration, "S3DestinationConfiguration"

    # The configuration for delivery to streaming tables on Apache Iceberg
    # in Amazon S3 Tables. Specify this parameter when
    # `S3DestinationConfiguration` is not specified.
    member s3_tables_destination_configuration : AWS::Kinesis::S3TablesDestinationConfiguration, "S3TablesDestinationConfiguration"

    # The server-side encryption configuration that uses an Amazon Web
    # Services KMS key to encrypt data delivered to the destination.
    member encryption_configuration : AWS::Kinesis::ChannelEncryptionConfiguration, "EncryptionConfiguration"

    # A set of key-value pairs to assign to the channel. A tag consists of a
    # required key and an optional value.
    member tags : ::Hash(::String, ::String), "Tags"

    # The Amazon CloudWatch Logs configuration for the channel.
    member logging_configuration : AWS::Kinesis::ChannelLoggingConfiguration, "LoggingConfiguration"

    define_shape_methods
  end

  class CreateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration and current status of the channel, including its
    # ARN, destination configuration, and lifecycle state. Immediately after
    # creation, the state is `CREATING`.
    member channel_description : AWS::Kinesis::ChannelDescription, "ChannelDescription", required: true

    define_shape_methods
  end

  class CreateQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the queue. The name is scoped to the Amazon Web Services
    # account and Region used by the request, so two queues in different
    # accounts, or in the same account and different Regions, can have the
    # same name.
    member queue_name : ::String, "QueueName", required: true

    # **Required.**
    # The data stream the queue delivers records from, and the position in
    # that stream where delivery begins. The list must contain exactly one
    # entry, because a queue delivers records from a single data stream.
    member stream_configuration_list : ::Array(AWS::Kinesis::QueueStreamConfiguration), "StreamConfigurationList", required: true

    # The configuration attributes for the queue, including its visibility
    # timeout and its dead-letter handling configuration.
    member queue_attributes : AWS::Kinesis::QueueAttributes, "QueueAttributes"

    # A set of up to 50 key-value pairs to apply to the queue. You can also
    # add, change, and remove tags after the queue is created with
    # TagResource and UntagResource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the queue that was created.
    member queue_description : AWS::Kinesis::QueueDescription, "QueueDescription", required: true

    define_shape_methods
  end

  # Represents the input for `CreateStream`.
  class CreateStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name to identify the stream. The stream name is scoped to the Amazon
    # Web Services account used by the application that creates the stream.
    # It is also scoped by Amazon Web Services Region. That is, two streams
    # in two different Amazon Web Services accounts can have the same name.
    # Two streams in the same Amazon Web Services account but in two
    # different Regions can also have the same name.
    member stream_name : ::String, "StreamName", required: true

    # The number of shards that the stream will use. The throughput of the
    # stream is a function of the number of shards; more shards are required
    # for greater provisioned throughput.
    member shard_count : ::Int32, "ShardCount"

    # Indicates the capacity mode of the data stream. Currently, in Kinesis
    # Data Streams, you can choose between an **on-demand** capacity mode
    # and a **provisioned** capacity mode for your data streams.
    member stream_mode_details : AWS::Kinesis::StreamModeDetails, "StreamModeDetails"

    # A set of up to 50 key-value pairs to use to create the tags. A tag
    # consists of a required key and an optional value.
    member tags : ::Hash(::String, ::String), "Tags"

    # The target warm throughput in MB/s that the stream should be scaled to
    # handle. This represents the throughput capacity that will be
    # immediately available for write operations.
    member warm_throughput_mi_bps : ::Int32, "WarmThroughputMiBps"

    # The maximum record size of a single record in kibibyte (KiB) that you
    # can write to, and read from a stream.
    member max_record_size_in_ki_b : ::Int32, "MaxRecordSizeInKiB"

    # The record distribution strategy for the stream, which determines how
    # Amazon Kinesis Data Streams distributes records across shards. Specify
    # one of the following values:
    #
    # - `AUTO` – Amazon Kinesis Data Streams distributes records evenly
    #   across shards and ignores any partition key and `ExplicitHashKey`
    #   that producers supply. Use this value for stateless workloads that
    #   do not require partition-key ordering.
    # - `USER_PARTITION_KEY` – Producers must supply a partition key,
    #   which Amazon Kinesis Data Streams uses to determine shard placement.
    #   This is the default.
    #
    # The record distribution strategy is only supported for streams that
    # use the on-demand capacity mode. If you do not specify this parameter,
    # the stream uses `USER_PARTITION_KEY`.
    member record_distribution_strategy : (AWS::Kinesis::RecordDistributionStrategy | ::String), "RecordDistributionStrategy", converter: AWS::Kinesis::Converters::RecordDistributionStrategy

    define_shape_methods
  end

  # The dead-letter handling configuration for a queue. Each queue has
  # built-in dead-letter handling. When a record has been received
  # `MaxReceiveCount` times without being acknowledged, it becomes a
  # dead-letter record, and ReceiveQueueRecords no longer returns it. The
  # dead-letter record stays in the same queue, and you work with it through
  # ReceiveDeadLetterQueueRecords, AcknowledgeDeadLetterQueueRecords,
  # UpdateDeadLetterQueueRecordsVisibility, and
  # RestoreDeadLetterQueueRecords, which use the same queue ARN.
  #
  # Dead-letter handling is enabled by default, with a `MaxReceiveCount` of
  # 6. To use a different value, or to turn dead-letter handling off,
  # specify this configuration in `QueueAttributes`.
  class DeadLetterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Whether dead-letter handling is enabled for the queue. `BUILT_IN`
    # enables it: when a record has been received `MaxReceiveCount` times
    # without being acknowledged, it becomes a dead-letter record and
    # ReceiveQueueRecords no longer returns it. `NONE` disables it, and an
    # unacknowledged record continues to be redelivered until it is
    # acknowledged or its retention period ends.
    member target_type : (AWS::Kinesis::TargetType | ::String), "TargetType", converter: AWS::Kinesis::Converters::TargetType, required: true

    # The number of times a record can be received without being
    # acknowledged before it becomes a dead-letter record. Required when
    # `TargetType` is `BUILT_IN`. A queue that you create without
    # `DeadLetterConfiguration` gets a `MaxReceiveCount` of 6.
    member max_receive_count : ::Int32, "MaxReceiveCount"

    define_shape_methods
  end

  # The Amazon S3 dead-letter queue configuration for records that cannot be
  # delivered.
  class DeadLetterQueueS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dead-letter queue Amazon S3
    # bucket.
    member bucket_arn : ::String, "BucketARN", required: true

    # **Required.**
    # The Amazon Web Services account ID of the expected owner of the
    # dead-letter queue bucket.
    member expected_bucket_owner : ::String, "ExpectedBucketOwner", required: true

    # The Amazon S3 key prefix for error records.
    member error_output_prefix : ::String, "ErrorOutputPrefix"

    define_shape_methods
  end

  # Represents the input for DecreaseStreamRetentionPeriod.
  class DecreaseStreamRetentionPeriodRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream to modify.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # The new retention period of the stream, in hours. Must be less than
    # the current retention period.
    member retention_period_hours : ::Int32, "RetentionPeriodHours", required: true

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  class DeleteChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the channel to delete.
    member channel_arn : ::String, "ChannelARN", required: true, nonblank: true

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        channel_arn: @channel_arn,
      )
    end
  end

  class DeleteQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the queue to delete.
    member queue_arn : ::String, "QueueARN", required: true, nonblank: true

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        queue_arn: @queue_arn,
      )
    end
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of a data stream, a queue, or an
    # enhanced fan-out consumer.
    member resource_arn : ::String, "ResourceARN", required: true, nonblank: true

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        resource_arn: @resource_arn,
        stream_id: @stream_id,
      )
    end
  end

  # Represents the input for DeleteStream.
  class DeleteStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream to delete.
    member stream_name : ::String, "StreamName"

    # If this parameter is unset (`null`) or if you set it to `false`, and
    # the stream has registered enhanced fan-out consumers, the call to
    # `DeleteStream` fails with a `ResourceInUseException`.
    #
    # If you set it to `true`, `DeleteStream` deletes the stream and every
    # consumer registered with it.
    #
    # This parameter does not apply to queues. A stream that has queues
    # cannot be deleted until every queue on it is deleted with DeleteQueue,
    # whatever this parameter is set to.
    member enforce_consumer_deletion : ::Bool, "EnforceConsumerDeletion"

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  class DeregisterStreamConsumerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Kinesis data stream that the consumer is registered
    # with. For more information, see [Amazon Resource Names (ARNs) and
    # Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-kinesis-streams).
    member stream_arn : ::String, "StreamARN"

    # The name that you gave to the consumer.
    member consumer_name : ::String, "ConsumerName"

    # The ARN returned by Kinesis Data Streams when you registered the
    # consumer. If you don't know the ARN of the consumer that you want to
    # deregister, you can use the ListStreamConsumers operation to get a
    # list of the descriptions of all the consumers that are currently
    # registered with a given data stream. The description of a consumer
    # contains its ARN.
    member consumer_arn : ::String, "ConsumerARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        consumer_arn: @consumer_arn,
        stream_id: @stream_id,
      )
    end
  end

  class DescribeAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current configuration of the minimum throughput billing commitment
    # for your Amazon Web Services account.
    member minimum_throughput_billing_commitment : AWS::Kinesis::MinimumThroughputBillingCommitmentOutput, "MinimumThroughputBillingCommitment"

    define_shape_methods
  end

  class DescribeChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the channel to describe.
    member channel_arn : ::String, "ChannelARN", required: true, nonblank: true

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        channel_arn: @channel_arn,
      )
    end
  end

  class DescribeChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration and current status of the channel, including its
    # ARN, source stream, destination configuration, and lifecycle state.
    member channel_description : AWS::Kinesis::ChannelDescription, "ChannelDescription", required: true

    define_shape_methods
  end

  class DescribeLimitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeLimitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum number of shards.
    member shard_limit : ::Int32, "ShardLimit", required: true

    # **Required.**
    # The number of open shards.
    member open_shard_count : ::Int32, "OpenShardCount", required: true

    # **Required.**
    # Indicates the number of data streams with the on-demand capacity mode.
    member on_demand_stream_count : ::Int32, "OnDemandStreamCount", required: true

    # **Required.**
    # The maximum number of data streams with the on-demand capacity mode.
    member on_demand_stream_count_limit : ::Int32, "OnDemandStreamCountLimit", required: true

    # The number of channels in the account.
    member channel_count : ::Int32, "ChannelCount"

    # The maximum number of channels allowed in the account.
    member channel_count_limit : ::Int32, "ChannelCountLimit"

    define_shape_methods
  end

  class DescribeQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the queue to describe.
    member queue_arn : ::String, "QueueARN", required: true, nonblank: true

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        queue_arn: @queue_arn,
      )
    end
  end

  class DescribeQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the queue.
    member queue_description : AWS::Kinesis::QueueDescription, "QueueDescription", required: true

    define_shape_methods
  end

  class DescribeStreamConsumerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Kinesis data stream that the consumer is registered
    # with. For more information, see [Amazon Resource Names (ARNs) and
    # Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-kinesis-streams).
    member stream_arn : ::String, "StreamARN"

    # The name that you gave to the consumer.
    member consumer_name : ::String, "ConsumerName"

    # The ARN returned by Kinesis Data Streams when you registered the
    # consumer.
    member consumer_arn : ::String, "ConsumerARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        consumer_arn: @consumer_arn,
        stream_id: @stream_id,
      )
    end
  end

  class DescribeStreamConsumerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that represents the details of the consumer.
    member consumer_description : AWS::Kinesis::ConsumerDescription, "ConsumerDescription", required: true

    define_shape_methods
  end

  # Represents the input for `DescribeStream`.
  class DescribeStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream to describe.
    member stream_name : ::String, "StreamName"

    # The maximum number of shards to return in a single call. The default
    # value is 100. If you specify a value greater than 100, at most 100
    # results are returned.
    member limit : ::Int32, "Limit"

    # The shard ID of the shard to start with.
    #
    # Specify this parameter to indicate that you want to describe the
    # stream starting with the shard whose ID immediately follows
    # `ExclusiveStartShardId`.
    #
    # If you don't specify this parameter, the default behavior for
    # `DescribeStream` is to describe the stream starting with the first
    # shard in the stream.
    member exclusive_start_shard_id : ::String, "ExclusiveStartShardId"

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  # Represents the output for `DescribeStream`.
  class DescribeStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the stream, the stream Amazon Resource Name
    # (ARN), an array of shard objects that comprise the stream, and whether
    # there are more shards available.
    member stream_description : AWS::Kinesis::StreamDescription, "StreamDescription", required: true

    define_shape_methods
  end

  class DescribeStreamSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream to describe.
    member stream_name : ::String, "StreamName"

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  class DescribeStreamSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A StreamDescriptionSummary containing information about the stream.
    member stream_description_summary : AWS::Kinesis::StreamDescriptionSummary, "StreamDescriptionSummary", required: true

    define_shape_methods
  end

  # Represents the input for DisableEnhancedMonitoring.
  class DisableEnhancedMonitoringRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Kinesis data stream for which to disable enhanced
    # monitoring.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # List of shard-level metrics to disable.
    #
    # The following are the valid shard-level metrics. The value "`ALL`"
    # disables every metric.
    #
    # - `IncomingBytes`
    # - `IncomingRecords`
    # - `OutgoingBytes`
    # - `OutgoingRecords`
    # - `WriteProvisionedThroughputExceeded`
    # - `ReadProvisionedThroughputExceeded`
    # - `IteratorAgeMilliseconds`
    # - `ALL`
    #
    # For more information, see [Monitoring the Amazon Kinesis Data Streams
    # Service with Amazon
    # CloudWatch](https://docs.aws.amazon.com/kinesis/latest/dev/monitoring-with-cloudwatch.html)
    # in the *Amazon Kinesis Data Streams Developer Guide*.
    member shard_level_metrics : ::Array((AWS::Kinesis::MetricsName | ::String)), "ShardLevelMetrics", converter: ::JSON::ArrayConverter(AWS::Kinesis::Converters::MetricsName), required: true

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  struct DryRunOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was rejected because the DryRun parameter was specified.
  class DryRunOperationException < ServiceError
    json_error DryRunOperationExceptionPayload, message: message, message_key: "message"
  end

  # Represents the input for EnableEnhancedMonitoring.
  class EnableEnhancedMonitoringRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream for which to enable enhanced monitoring.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # List of shard-level metrics to enable.
    #
    # The following are the valid shard-level metrics. The value "`ALL`"
    # enables every metric.
    #
    # - `IncomingBytes`
    # - `IncomingRecords`
    # - `OutgoingBytes`
    # - `OutgoingRecords`
    # - `WriteProvisionedThroughputExceeded`
    # - `ReadProvisionedThroughputExceeded`
    # - `IteratorAgeMilliseconds`
    # - `ALL`
    #
    # For more information, see [Monitoring the Amazon Kinesis Data Streams
    # Service with Amazon
    # CloudWatch](https://docs.aws.amazon.com/kinesis/latest/dev/monitoring-with-cloudwatch.html)
    # in the *Amazon Kinesis Data Streams Developer Guide*.
    member shard_level_metrics : ::Array((AWS::Kinesis::MetricsName | ::String)), "ShardLevelMetrics", converter: ::JSON::ArrayConverter(AWS::Kinesis::Converters::MetricsName), required: true

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::EncryptionType, EncryptionType,
    {None, "NONE", ""},
    {Kms, "KMS", ""},
  )

  # Represents enhanced metrics types.
  class EnhancedMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of shard-level metrics.
    #
    # The following are the valid shard-level metrics. The value "`ALL`"
    # enhances every metric.
    #
    # - `IncomingBytes`
    # - `IncomingRecords`
    # - `OutgoingBytes`
    # - `OutgoingRecords`
    # - `WriteProvisionedThroughputExceeded`
    # - `ReadProvisionedThroughputExceeded`
    # - `IteratorAgeMilliseconds`
    # - `ALL`
    #
    # For more information, see [Monitoring the Amazon Kinesis Data Streams
    # Service with Amazon
    # CloudWatch](https://docs.aws.amazon.com/kinesis/latest/dev/monitoring-with-cloudwatch.html)
    # in the *Amazon Kinesis Data Streams Developer Guide*.
    member shard_level_metrics : ::Array((AWS::Kinesis::MetricsName | ::String)), "ShardLevelMetrics", converter: ::JSON::ArrayConverter(AWS::Kinesis::Converters::MetricsName)

    define_shape_methods
  end

  # Represents the output for EnableEnhancedMonitoring and
  # DisableEnhancedMonitoring.
  class EnhancedMonitoringResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Kinesis data stream.
    member stream_name : ::String, "StreamName"

    # Represents the current state of the metrics that are in the enhanced
    # state before the operation.
    member current_shard_level_metrics : ::Array((AWS::Kinesis::MetricsName | ::String)), "CurrentShardLevelMetrics", converter: ::JSON::ArrayConverter(AWS::Kinesis::Converters::MetricsName)

    # Represents the list of all the metrics that would be in the enhanced
    # state after the operation.
    member desired_shard_level_metrics : ::Array((AWS::Kinesis::MetricsName | ::String)), "DesiredShardLevelMetrics", converter: ::JSON::ArrayConverter(AWS::Kinesis::Converters::MetricsName)

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    define_shape_methods
  end

  struct ExpiredIteratorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The provided iterator exceeds the maximum age allowed.
  class ExpiredIteratorException < ServiceError
    json_error ExpiredIteratorExceptionPayload, message: message, message_key: "message"
  end

  struct ExpiredNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The pagination token passed to the operation is expired.
  class ExpiredNextTokenException < ServiceError
    json_error ExpiredNextTokenExceptionPayload, message: message, message_key: "message"
  end

  # Represents the input for GetRecords.
  class GetRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The position in the shard from which you want to start sequentially
    # reading data records. A shard iterator specifies this position using
    # the sequence number of a data record in the shard.
    member shard_iterator : ::String, "ShardIterator", required: true

    # The maximum number of records to return. Specify a value of up to
    # 10,000. If you specify a value that is greater than 10,000, GetRecords
    # throws `InvalidArgumentException`. The default value is 10,000.
    member limit : ::Int32, "Limit"

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    # Checks if your request will succeed. `DryRun` is an optional
    # parameter.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  # Represents the output for GetRecords.
  class GetRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data records retrieved from the shard.
    member records : ::Array(AWS::Kinesis::Record), "Records", required: true

    # The next position in the shard from which to start sequentially
    # reading data records. If set to `null`, the shard has been closed and
    # the requested iterator does not return any more data.
    member next_shard_iterator : ::String, "NextShardIterator"

    # The number of milliseconds the GetRecords response is from the tip of
    # the stream, indicating how far behind current time the consumer is. A
    # value of zero indicates that record processing is caught up, and there
    # are no new records to process at this moment.
    member millis_behind_latest : ::Int64, "MillisBehindLatest"

    # The list of the current shard's child shards, returned in the
    # `GetRecords` API's response only when the end of the current shard is
    # reached.
    member child_shards : ::Array(AWS::Kinesis::ChildShard), "ChildShards"

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of a data stream, a queue, or an
    # enhanced fan-out consumer.
    member resource_arn : ::String, "ResourceARN", required: true, nonblank: true

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        resource_arn: @resource_arn,
        stream_id: @stream_id,
      )
    end
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of the resource policy. This is formatted as a JSON string.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  # Represents the input for `GetShardIterator`.
  class GetShardIteratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Kinesis data stream.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # The shard ID of the Kinesis Data Streams shard to get the iterator
    # for.
    member shard_id : ::String, "ShardId", required: true

    # **Required.**
    # Determines how the shard iterator is used to start reading data
    # records from the shard.
    #
    # The following are the valid Amazon Kinesis shard iterator types:
    #
    # - AT_SEQUENCE_NUMBER - Start reading from the position denoted by a
    #   specific sequence number, provided in the value
    #   `StartingSequenceNumber`.
    # - AFTER_SEQUENCE_NUMBER - Start reading right after the position
    #   denoted by a specific sequence number, provided in the value
    #   `StartingSequenceNumber`.
    # - AT_TIMESTAMP - Start reading from the position denoted by a specific
    #   time stamp, provided in the value `Timestamp`.
    # - TRIM_HORIZON - Start reading at the last untrimmed record in the
    #   shard in the system, which is the oldest data record in the shard.
    # - LATEST - Start reading just after the most recent record in the
    #   shard, so that you always read the most recent data in the shard.
    member shard_iterator_type : (AWS::Kinesis::ShardIteratorType | ::String), "ShardIteratorType", converter: AWS::Kinesis::Converters::ShardIteratorType, required: true

    # The sequence number of the data record in the shard from which to
    # start reading. Used with shard iterator type AT_SEQUENCE_NUMBER and
    # AFTER_SEQUENCE_NUMBER.
    member starting_sequence_number : ::String, "StartingSequenceNumber"

    # The time stamp of the data record from which to start reading. Used
    # with shard iterator type AT_TIMESTAMP. A time stamp is the Unix epoch
    # date with precision in milliseconds. For example,
    # `2016-04-04T19:58:46.480-00:00` or `1459799926.480`. If a record with
    # this exact time stamp does not exist, the iterator returned is for the
    # next (later) record. If the time stamp is older than the current trim
    # horizon, the iterator returned is for the oldest untrimmed data record
    # (TRIM_HORIZON).
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    # Checks if your request will succeed. `DryRun` is an optional
    # parameter.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  # Represents the output for `GetShardIterator`.
  class GetShardIteratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The position in the shard from which to start reading data records
    # sequentially. A shard iterator specifies this position using the
    # sequence number of a data record in a shard.
    member shard_iterator : ::String, "ShardIterator"

    define_shape_methods
  end

  # The range of possible hash key values for the shard, which is a set of
  # ordered contiguous positive integers.
  class HashKeyRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The starting hash key of the hash key range.
    member starting_hash_key : ::String, "StartingHashKey", required: true

    # **Required.**
    # The ending hash key of the hash key range.
    member ending_hash_key : ::String, "EndingHashKey", required: true

    define_shape_methods
  end

  # Represents the input for IncreaseStreamRetentionPeriod.
  class IncreaseStreamRetentionPeriodRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream to modify.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # The new retention period of the stream, in hours. Must be more than
    # the current retention period.
    member retention_period_hours : ::Int32, "RetentionPeriodHours", required: true

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  struct InternalFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The processing of the request failed because of an unknown error,
  # exception, or failure.
  class InternalFailureException < ServiceError
    json_error InternalFailureExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidArgumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # A specified parameter exceeds its restrictions, is not supported, or
  # can't be used. For more information, see the returned message.
  class InvalidArgumentException < ServiceError
    json_error InvalidArgumentExceptionPayload, message: message, message_key: "message"
  end

  struct KMSAccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The ciphertext references a key that doesn't exist or that you don't
  # have access to.
  class KMSAccessDeniedException < ServiceError
    json_error KMSAccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct KMSDisabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was rejected because the specified KMS key isn't enabled.
  class KMSDisabledException < ServiceError
    json_error KMSDisabledExceptionPayload, message: message, message_key: "message"
  end

  struct KMSInvalidStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was rejected because the state of the specified resource
  # isn't valid for this request. For more information, see [How Key State
  # Affects Use of a Customer Master
  # Key](https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html)
  # in the *Amazon Web Services Key Management Service Developer Guide*.
  class KMSInvalidStateException < ServiceError
    json_error KMSInvalidStateExceptionPayload, message: message, message_key: "message"
  end

  struct KMSNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was rejected because the specified entity or resource can't
  # be found.
  class KMSNotFoundException < ServiceError
    json_error KMSNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct KMSOptInRequiredPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Amazon Web Services access key ID needs a subscription for the
  # service.
  class KMSOptInRequired < ServiceError
    json_error KMSOptInRequiredPayload, message: message, message_key: "message"
  end

  struct KMSThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling. For more information
  # about throttling, see
  # [Limits](https://docs.aws.amazon.com/kms/latest/developerguide/limits.html#requests-per-second)
  # in the *Amazon Web Services Key Management Service Developer Guide*.
  class KMSThrottlingException < ServiceError
    json_error KMSThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource exceeds the maximum number allowed, or the number
  # of concurrent stream requests exceeds the maximum number allowed.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters the results to channels associated with the specified streams.
    member stream_filter : ::Array(AWS::Kinesis::StreamFilter), "StreamFilter"

    # The maximum number of channels to return in a single call. The default
    # value is 100. If you specify a value greater than 100, at most 100
    # results are returned.
    member max_results : ::Int32, "MaxResults"

    # The pagination token returned by a previous call. Specify this token
    # to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of channel summaries.
    member channel_summaries : ::Array(AWS::Kinesis::ChannelSummary), "ChannelSummaries", required: true

    # The pagination token to use in a subsequent call to retrieve the next
    # page of results. This value is `null` when there are no more results
    # to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListQueuesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of queue summaries to return in one response. The
    # response might contain fewer summaries than this value, and might
    # contain a `NextToken` even when it contains fewer.
    member max_results : ::Int32, "MaxResults"

    # The `NextToken` returned by a previous `ListQueues` request. Use it to
    # retrieve the next page of queue summaries.
    member next_token : ::String, "NextToken"

    # Lists only the queues created on the specified data stream.
    member stream_filter : ::Array(AWS::Kinesis::QueueStreamFilter), "StreamFilter"

    define_shape_methods
  end

  class ListQueuesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A summary of each queue that matched the request.
    member queue_summaries : ::Array(AWS::Kinesis::QueueSummary), "QueueSummaries", required: true

    # The token to pass to the next `ListQueues` request to retrieve the
    # next page of queue summaries. This member is absent when no more
    # queues are available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListShardsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the data stream whose shards you want to list.
    #
    # You cannot specify this parameter if you specify the `NextToken`
    # parameter.
    member stream_name : ::String, "StreamName"

    # When the number of shards in the data stream is greater than the
    # default value for the `MaxResults` parameter, or if you explicitly
    # specify a value for `MaxResults` that is less than the number of
    # shards in the data stream, the response includes a pagination token
    # named `NextToken`. You can specify this `NextToken` value in a
    # subsequent call to `ListShards` to list the next set of shards.
    #
    # Don't specify `StreamName` or `StreamCreationTimestamp` if you specify
    # `NextToken` because the latter unambiguously identifies the stream.
    #
    # You can optionally specify a value for the `MaxResults` parameter when
    # you specify `NextToken`. If you specify a `MaxResults` value that is
    # less than the number of shards that the operation returns if you don't
    # specify `MaxResults`, the response will contain a new `NextToken`
    # value. You can use the new `NextToken` value in a subsequent call to
    # the `ListShards` operation.
    #
    # **Important:**
    #
    # Tokens expire after 300 seconds. When you obtain a value for
    # `NextToken` in the response to a call to `ListShards`, you have 300
    # seconds to use that value. If you specify an expired token in a call
    # to `ListShards`, you get `ExpiredNextTokenException`.
    member next_token : ::String, "NextToken"

    # Specify this parameter to indicate that you want to list the shards
    # starting with the shard whose ID immediately follows
    # `ExclusiveStartShardId`.
    #
    # If you don't specify this parameter, the default behavior is for
    # `ListShards` to list the shards starting with the first one in the
    # stream.
    #
    # You cannot specify this parameter if you specify `NextToken`.
    member exclusive_start_shard_id : ::String, "ExclusiveStartShardId"

    # The maximum number of shards to return in a single call to
    # `ListShards`. The maximum number of shards to return in a single call.
    # The default value is 1000. If you specify a value greater than 1000,
    # at most 1000 results are returned.
    #
    # When the number of shards to be listed is greater than the value of
    # `MaxResults`, the response contains a `NextToken` value that you can
    # use in a subsequent call to `ListShards` to list the next set of
    # shards.
    member max_results : ::Int32, "MaxResults"

    # Specify this input parameter to distinguish data streams that have the
    # same name. For example, if you create a data stream and then delete
    # it, and you later create another data stream with the same name, you
    # can use this input parameter to specify which of the two streams you
    # want to list the shards for.
    #
    # You cannot specify this parameter if you specify the `NextToken`
    # parameter.
    member stream_creation_timestamp : ::Time, "StreamCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Enables you to filter out the response of the `ListShards` API. You
    # can only specify one filter at a time.
    #
    # If you use the `ShardFilter` parameter when invoking the ListShards
    # API, the `Type` is the required property and must be specified. If you
    # specify the `AT_TRIM_HORIZON`, `FROM_TRIM_HORIZON`, or `AT_LATEST`
    # types, you do not need to specify either the `ShardId` or the
    # `Timestamp` optional properties.
    #
    # If you specify the `AFTER_SHARD_ID` type, you must also provide the
    # value for the optional `ShardId` property. The `ShardId` property is
    # identical in fuctionality to the `ExclusiveStartShardId` parameter of
    # the `ListShards` API. When `ShardId` property is specified, the
    # response includes the shards starting with the shard whose ID
    # immediately follows the `ShardId` that you provided.
    #
    # If you specify the `AT_TIMESTAMP` or `FROM_TIMESTAMP_ID` type, you
    # must also provide the value for the optional `Timestamp` property. If
    # you specify the AT_TIMESTAMP type, then all shards that were open at
    # the provided timestamp are returned. If you specify the FROM_TIMESTAMP
    # type, then all shards starting from the provided timestamp to TIP are
    # returned.
    member shard_filter : AWS::Kinesis::ShardFilter, "ShardFilter"

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  class ListShardsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of JSON objects. Each object represents one shard and
    # specifies the IDs of the shard, the shard's parent, and the shard
    # that's adjacent to the shard's parent. Each object also contains the
    # starting and ending hash keys and the starting and ending sequence
    # numbers for the shard.
    member shards : ::Array(AWS::Kinesis::Shard), "Shards"

    # When the number of shards in the data stream is greater than the
    # default value for the `MaxResults` parameter, or if you explicitly
    # specify a value for `MaxResults` that is less than the number of
    # shards in the data stream, the response includes a pagination token
    # named `NextToken`. You can specify this `NextToken` value in a
    # subsequent call to `ListShards` to list the next set of shards. For
    # more information about the use of this pagination token when calling
    # the `ListShards` operation, see ListShardsInput$NextToken.
    #
    # **Important:**
    #
    # Tokens expire after 300 seconds. When you obtain a value for
    # `NextToken` in the response to a call to `ListShards`, you have 300
    # seconds to use that value. If you specify an expired token in a call
    # to `ListShards`, you get `ExpiredNextTokenException`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListStreamConsumersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Kinesis data stream for which you want to list the
    # registered consumers. For more information, see [Amazon Resource Names
    # (ARNs) and Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-kinesis-streams).
    member stream_arn : ::String, "StreamARN", required: true, nonblank: true

    # When the number of consumers that are registered with the data stream
    # is greater than the default value for the `MaxResults` parameter, or
    # if you explicitly specify a value for `MaxResults` that is less than
    # the number of consumers that are registered with the data stream, the
    # response includes a pagination token named `NextToken`. You can
    # specify this `NextToken` value in a subsequent call to
    # `ListStreamConsumers` to list the next set of registered consumers.
    #
    # Don't specify `StreamName` or `StreamCreationTimestamp` if you specify
    # `NextToken` because the latter unambiguously identifies the stream.
    #
    # You can optionally specify a value for the `MaxResults` parameter when
    # you specify `NextToken`. If you specify a `MaxResults` value that is
    # less than the number of consumers that the operation returns if you
    # don't specify `MaxResults`, the response will contain a new
    # `NextToken` value. You can use the new `NextToken` value in a
    # subsequent call to the `ListStreamConsumers` operation to list the
    # next set of consumers.
    #
    # **Important:**
    #
    # Tokens expire after 300 seconds. When you obtain a value for
    # `NextToken` in the response to a call to `ListStreamConsumers`, you
    # have 300 seconds to use that value. If you specify an expired token in
    # a call to `ListStreamConsumers`, you get `ExpiredNextTokenException`.
    member next_token : ::String, "NextToken"

    # The maximum number of consumers that you want a single call of
    # `ListStreamConsumers` to return. The default value is 100. If you
    # specify a value greater than 100, at most 100 results are returned.
    member max_results : ::Int32, "MaxResults"

    # Specify this input parameter to distinguish data streams that have the
    # same name. For example, if you create a data stream and then delete
    # it, and you later create another data stream with the same name, you
    # can use this input parameter to specify which of the two streams you
    # want to list the consumers for.
    #
    # You can't specify this parameter if you specify the NextToken
    # parameter.
    member stream_creation_timestamp : ::Time, "StreamCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  class ListStreamConsumersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of JSON objects. Each object represents one registered
    # consumer.
    member consumers : ::Array(AWS::Kinesis::Consumer), "Consumers"

    # When the number of consumers that are registered with the data stream
    # is greater than the default value for the `MaxResults` parameter, or
    # if you explicitly specify a value for `MaxResults` that is less than
    # the number of registered consumers, the response includes a pagination
    # token named `NextToken`. You can specify this `NextToken` value in a
    # subsequent call to `ListStreamConsumers` to list the next set of
    # registered consumers. For more information about the use of this
    # pagination token when calling the `ListStreamConsumers` operation, see
    # ListStreamConsumersInput$NextToken.
    #
    # **Important:**
    #
    # Tokens expire after 300 seconds. When you obtain a value for
    # `NextToken` in the response to a call to `ListStreamConsumers`, you
    # have 300 seconds to use that value. If you specify an expired token in
    # a call to `ListStreamConsumers`, you get `ExpiredNextTokenException`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents the input for `ListStreams`.
  class ListStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of streams to list. The default value is 100. If
    # you specify a value greater than 100, at most 100 results are
    # returned.
    member limit : ::Int32, "Limit"

    # The name of the stream to start the list with.
    member exclusive_start_stream_name : ::String, "ExclusiveStartStreamName"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents the output for `ListStreams`.
  class ListStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names of the streams that are associated with the Amazon Web
    # Services account making the `ListStreams` request.
    member stream_names : ::Array(::String), "StreamNames", required: true

    # **Required.**
    # If set to `true`, there are more streams available to list.
    member has_more_streams : ::Bool, "HasMoreStreams", required: true

    member next_token : ::String, "NextToken"

    member stream_summaries : ::Array(AWS::Kinesis::StreamSummary), "StreamSummaries"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Kinesis resource for which to
    # list tags.
    member resource_arn : ::String, "ResourceARN", required: true, nonblank: true

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        resource_arn: @resource_arn,
        stream_id: @stream_id,
      )
    end
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of tags associated with the specified Kinesis resource.
    member tags : ::Array(AWS::Kinesis::Tag), "Tags"

    define_shape_methods
  end

  # Represents the input for `ListTagsForStream`.
  class ListTagsForStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream.
    member stream_name : ::String, "StreamName"

    # The key to use as the starting point for the list of tags. If this
    # parameter is set, `ListTagsForStream` gets all tags that occur after
    # `ExclusiveStartTagKey`.
    member exclusive_start_tag_key : ::String, "ExclusiveStartTagKey"

    # The number of tags to return. If this number is less than the total
    # number of tags associated with the stream, `HasMoreTags` is set to
    # `true`. To list additional tags, set `ExclusiveStartTagKey` to the
    # last key in the response.
    member limit : ::Int32, "Limit"

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  # Represents the output for `ListTagsForStream`.
  class ListTagsForStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of tags associated with `StreamName`, starting with the first
    # tag after `ExclusiveStartTagKey` and up to the specified `Limit`.
    member tags : ::Array(AWS::Kinesis::Tag), "Tags", required: true

    # **Required.**
    # If set to `true`, more tags are available. To request additional tags,
    # set `ExclusiveStartTagKey` to the key of the last tag returned.
    member has_more_tags : ::Bool, "HasMoreTags", required: true

    define_shape_methods
  end

  # Represents the input for `MergeShards`.
  class MergeShardsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream for the merge.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # The shard ID of the shard to combine with the adjacent shard for the
    # merge.
    member shard_to_merge : ::String, "ShardToMerge", required: true

    # **Required.**
    # The shard ID of the adjacent shard for the merge.
    member adjacent_shard_to_merge : ::String, "AdjacentShardToMerge", required: true

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::MetricsName, MetricsName,
    {IncomingBytes, "IncomingBytes", ""},
    {IncomingRecords, "IncomingRecords", ""},
    {OutgoingBytes, "OutgoingBytes", ""},
    {OutgoingRecords, "OutgoingRecords", ""},
    {WriteProvisionedThroughputExceeded, "WriteProvisionedThroughputExceeded", ""},
    {ReadProvisionedThroughputExceeded, "ReadProvisionedThroughputExceeded", ""},
    {IteratorAgeMilliseconds, "IteratorAgeMilliseconds", ""},
    {All, "ALL", ""},
  )

  # Represents the request parameters for configuring minimum throughput
  # billing commitment.
  #
  # **Note:**
  #
  # - Minimum throughput billing commitments provide cost savings on
  #   on-demand data streams in exchange for committing to a minimum level
  #   of throughput usage.
  # - Commitments have a minimum duration of 24 hours that must be honored
  #   before they can be disabled.
  # - If you attempt to disable a commitment before the minimum commitment
  #   period ends, the commitment will be scheduled for automatic disable at
  #   the earliest allowed end time.
  # - You can cancel a pending disable by enabling the commitment again
  #   before the earliest allowed end time.
  class MinimumThroughputBillingCommitmentInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The desired status of the minimum throughput billing commitment.
    member status : (AWS::Kinesis::MinimumThroughputBillingCommitmentInputStatus | ::String), "Status", converter: AWS::Kinesis::Converters::MinimumThroughputBillingCommitmentInputStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::MinimumThroughputBillingCommitmentInputStatus, MinimumThroughputBillingCommitmentInputStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Represents the current status of minimum throughput billing commitment
  # for an account.
  class MinimumThroughputBillingCommitmentOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the minimum throughput billing commitment.
    member status : (AWS::Kinesis::MinimumThroughputBillingCommitmentOutputStatus | ::String), "Status", converter: AWS::Kinesis::Converters::MinimumThroughputBillingCommitmentOutputStatus, required: true

    # The timestamp when the commitment was started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the commitment was ended.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    # The earliest timestamp when the commitment can be ended.
    member earliest_allowed_end_at : ::Time, "EarliestAllowedEndAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::MinimumThroughputBillingCommitmentOutputStatus, MinimumThroughputBillingCommitmentOutputStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {EnabledUntilEarliestAllowedEnd, "ENABLED_UNTIL_EARLIEST_ALLOWED_END", ""},
  )

  # Specifies a single partition field.
  class PartitionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The partition transform to apply. The only valid value is `TIME_HOUR`.
    member transform : (AWS::Kinesis::PartitionTransform | ::String), "Transform", converter: AWS::Kinesis::Converters::PartitionTransform, required: true

    # **Required.**
    # The name of the source column used for partitioning. This column must
    # be of the `timestamptz` type.
    member source_name : ::String, "SourceName", required: true

    define_shape_methods
  end

  # Specifies how the destination table is partitioned.
  class PartitionSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of partition fields.
    member partition_fields : ::Array(AWS::Kinesis::PartitionField), "PartitionFields", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::PartitionTransform, PartitionTransform,
    {TimeHour, "TIME_HOUR", ""},
  )

  struct ProvisionedThroughputExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request rate for the stream is too high, or the requested data is
  # too large for the available throughput. Reduce the frequency or size of
  # your requests. For more information, see [Streams
  # Limits](https://docs.aws.amazon.com/kinesis/latest/dev/service-sizes-and-limits.html)
  # in the *Amazon Kinesis Data Streams Developer Guide*, and [Error Retries
  # and Exponential Backoff in Amazon Web
  # Services](https://docs.aws.amazon.com/general/latest/gr/api-retries.html)
  # in the *Amazon Web Services General Reference*.
  class ProvisionedThroughputExceededException < ServiceError
    json_error ProvisionedThroughputExceededExceptionPayload, message: message, message_key: "message"
  end

  # Represents the input for `PutRecord`.
  class PutRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream to put the data record into.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # The data blob to put into the record, which is base64-encoded when the
    # blob is serialized. When the data blob (the payload before
    # base64-encoding) is added to the partition key size, the total size
    # must not exceed the maximum record size (10 MiB).
    member data : ::Bytes, "Data", converter: AWS::JSON::Base64Converter, required: true

    # Determines which shard in the stream the data record is assigned to.
    # Partition keys are Unicode strings with a maximum length limit of 256
    # characters for each key. Amazon Kinesis Data Streams uses the
    # partition key as input to a hash function that maps the partition key
    # and associated data to a specific shard. Specifically, an MD5 hash
    # function is used to map partition keys to 128-bit integer values and
    # to map associated data records to shards. As a result of this hashing
    # mechanism, all data records with the same partition key map to the
    # same shard within the stream.
    #
    # If the stream uses the `USER_PARTITION_KEY` record distribution
    # strategy (the default), a partition key is required. If the stream
    # uses the `AUTO` record distribution strategy, the partition key is
    # optional and any value you provide is ignored, along with any
    # `ExplicitHashKey` you provide. In that case, Amazon Kinesis Data
    # Streams distributes the record across shards using service-managed
    # algorithms. For more information, see
    # `UpdateStreamRecordDistributionStrategy`.
    member partition_key : ::String, "PartitionKey"

    # The hash value used to explicitly determine the shard the data record
    # is assigned to by overriding the partition key hash.
    member explicit_hash_key : ::String, "ExplicitHashKey"

    # Guarantees strictly increasing sequence numbers, for puts from the
    # same client and to the same partition key. Usage: set the
    # `SequenceNumberForOrdering` of record *n* to the sequence number of
    # record *n-1* (as returned in the result when putting record *n-1*). If
    # this parameter is not set, records are coarsely ordered based on
    # arrival time.
    member sequence_number_for_ordering : ::String, "SequenceNumberForOrdering"

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    # Checks if your request will succeed. `DryRun` is an optional
    # parameter.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  # Represents the output for `PutRecord`.
  class PutRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The shard ID of the shard where the data record was placed.
    member shard_id : ::String, "ShardId", required: true

    # **Required.**
    # The sequence number identifier that was assigned to the put data
    # record. The sequence number for the record is unique across all
    # records in the stream. A sequence number is the identifier associated
    # with every record put into the stream.
    member sequence_number : ::String, "SequenceNumber", required: true

    # The encryption type to use on the record. This parameter can be one of
    # the following values:
    #
    # - `NONE`: Do not encrypt the records in the stream.
    # - `KMS`: Use server-side encryption on the records in the stream using
    #   a customer-managed Amazon Web Services KMS key.
    member encryption_type : (AWS::Kinesis::EncryptionType | ::String), "EncryptionType", converter: AWS::Kinesis::Converters::EncryptionType

    define_shape_methods
  end

  # A `PutRecords` request.
  class PutRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The records associated with the request.
    member records : ::Array(AWS::Kinesis::PutRecordsRequestEntry), "Records", required: true

    # The stream name associated with the request.
    member stream_name : ::String, "StreamName"

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    # Checks if your request will succeed. `DryRun` is an optional
    # parameter.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  # `PutRecords` results.
  class PutRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of successfully and unsuccessfully processed record results.
    # A record that is successfully added to a stream includes
    # `SequenceNumber` and `ShardId` in the result. A record that fails to
    # be added to a stream includes `ErrorCode` and `ErrorMessage` in the
    # result.
    member records : ::Array(AWS::Kinesis::PutRecordsResultEntry), "Records", required: true

    # The number of unsuccessfully processed records in a `PutRecords`
    # request.
    member failed_record_count : ::Int32, "FailedRecordCount"

    # The encryption type used on the records. This parameter can be one of
    # the following values:
    #
    # - `NONE`: Do not encrypt the records.
    # - `KMS`: Use server-side encryption on the records using a
    #   customer-managed Amazon Web Services KMS key.
    member encryption_type : (AWS::Kinesis::EncryptionType | ::String), "EncryptionType", converter: AWS::Kinesis::Converters::EncryptionType

    define_shape_methods
  end

  # Represents the output for `PutRecords`.
  class PutRecordsRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data blob to put into the record, which is base64-encoded when the
    # blob is serialized. When the data blob (the payload before
    # base64-encoding) is added to the partition key size, the total size
    # must not exceed the maximum record size (10 MiB).
    member data : ::Bytes, "Data", converter: AWS::JSON::Base64Converter, required: true

    # The hash value used to determine explicitly the shard that the data
    # record is assigned to by overriding the partition key hash.
    member explicit_hash_key : ::String, "ExplicitHashKey"

    # Determines which shard in the stream the data record is assigned to.
    # Partition keys are Unicode strings with a maximum length limit of 256
    # characters for each key. Amazon Kinesis Data Streams uses the
    # partition key as input to a hash function that maps the partition key
    # and associated data to a specific shard. Specifically, an MD5 hash
    # function is used to map partition keys to 128-bit integer values and
    # to map associated data records to shards. As a result of this hashing
    # mechanism, all data records with the same partition key map to the
    # same shard within the stream.
    #
    # If the stream uses the `USER_PARTITION_KEY` record distribution
    # strategy (the default), a partition key is required for each record.
    # If the stream uses the `AUTO` record distribution strategy, the
    # partition key is optional and any value you provide is ignored, along
    # with any `ExplicitHashKey` you provide. In that case, Amazon Kinesis
    # Data Streams distributes records across shards using service-managed
    # algorithms. For more information, see
    # `UpdateStreamRecordDistributionStrategy`.
    member partition_key : ::String, "PartitionKey"

    define_shape_methods
  end

  # Represents the result of an individual record from a `PutRecords`
  # request. A record that is successfully added to a stream includes
  # `SequenceNumber` and `ShardId` in the result. A record that fails to be
  # added to the stream includes `ErrorCode` and `ErrorMessage` in the
  # result.
  class PutRecordsResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sequence number for an individual record result.
    member sequence_number : ::String, "SequenceNumber"

    # The shard ID for an individual record result.
    member shard_id : ::String, "ShardId"

    # The error code for an individual record result. `ErrorCodes` can be
    # either `ProvisionedThroughputExceededException` or `InternalFailure`.
    member error_code : ::String, "ErrorCode"

    # The error message for an individual record result. An `ErrorCode`
    # value of `ProvisionedThroughputExceededException` has an error message
    # that includes the account ID, stream name, and shard ID. An
    # `ErrorCode` value of `InternalFailure` has the error message
    # `"Internal Service Failure"`.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of a data stream, a queue, or an
    # enhanced fan-out consumer.
    member resource_arn : ::String, "ResourceARN", required: true, nonblank: true

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    # **Required.**
    # Details of the resource policy. It must include the identity of the
    # principal and the actions allowed on this resource. This is formatted
    # as a JSON string.
    member policy : ::String, "Policy", required: true

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        resource_arn: @resource_arn,
        stream_id: @stream_id,
      )
    end
  end

  # The configuration attributes for a queue.
  class QueueAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The duration, in seconds, that a record is in flight and not visible
    # to any consumer instance after it is received. A record that is not
    # acknowledged before this duration elapses becomes visible in the queue
    # again and can be received by any consumer instance. If you omit this
    # attribute when you create a queue, the queue uses 30 seconds.
    member visibility_timeout_seconds : ::Int32, "VisibilityTimeoutSeconds"

    # The dead-letter handling configuration for the queue. If you omit this
    # attribute, dead-letter handling is enabled with a `MaxReceiveCount` of
    # 6. If you specify it with a `TargetType` of `BUILT_IN`, you must also
    # specify `MaxReceiveCount`.
    member dead_letter_configuration : AWS::Kinesis::DeadLetterConfiguration, "DeadLetterConfiguration"

    define_shape_methods
  end

  # A description of a queue. Returned by CreateQueue, UpdateQueue, and
  # DescribeQueue.
  class QueueDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the queue.
    member queue_name : ::String, "QueueName", required: true

    # **Required.**
    # The ARN of the queue. The resource identifier in the ARN is generated
    # when the queue is created and is not derived from `QueueName`. Use the
    # returned `QueueARN` to identify the queue in subsequent requests.
    member queue_arn : ::String, "QueueARN", required: true

    # **Required.**
    # The current status of the queue.
    member queue_status : (AWS::Kinesis::QueueStatus | ::String), "QueueStatus", converter: AWS::Kinesis::Converters::QueueStatus, required: true

    # **Required.**
    # The time the queue was created.
    member queue_creation_timestamp : ::Time, "QueueCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The data stream the queue delivers records from, and the position in
    # that stream where delivery begins. The list contains exactly one
    # entry, because a queue delivers records from a single data stream.
    member stream_configuration_list : ::Array(AWS::Kinesis::QueueStreamConfiguration), "StreamConfigurationList", required: true

    # The configuration attributes of the queue.
    member queue_attributes : AWS::Kinesis::QueueAttributes, "QueueAttributes"

    define_shape_methods
  end

  # A data stream record, as delivered through a queue.
  class QueueRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier you use to acknowledge this record, change its
    # visibility, or restore it after it becomes a dead-letter record. A new
    # receipt handle is issued each time the record is received.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    # **Required.**
    # The unique identifier of the record. This value stays the same across
    # every delivery of the record, and it is the same in every queue on the
    # stream that delivers the record. To identify a single delivery, use
    # `ReceiptHandle` instead.
    member record_id : ::String, "RecordId", required: true

    # **Required.**
    # The data blob of the record. Amazon Kinesis Data Streams does not
    # inspect, interpret, or change the data.
    member data : ::Bytes, "Data", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The approximate time the record arrived in the data stream. The
    # difference between this value and the current time is how long the
    # record took to reach your queue consumer.
    member approximate_arrival_timestamp : ::Time, "ApproximateArrivalTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The approximate time the record was first received from the queue.
    member first_receive_timestamp : ::Time, "FirstReceiveTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The number of times this record has been received without being
    # acknowledged.
    member receive_count : ::Int32, "ReceiveCount", required: true

    # The partition key the record was written to the data stream with.
    member partition_key : ::String, "PartitionKey"

    define_shape_methods
  end

  # The position in a data stream from which a queue begins delivering
  # records.
  class QueueStartingPosition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # You can set the starting position to one of the following values:
    #
    # `LATEST`: Delivers records that arrive after you create the queue.
    # This is the default.
    #
    # `TRIM_HORIZON`: Start delivering at the last untrimmed record in the
    # stream, which is the oldest record the stream still retains.
    #
    # `AT_TIMESTAMP`: Delivers records that arrive at or after a time stamp
    # that you provide.
    member type_ : (AWS::Kinesis::QueueStartingPositionType | ::String), "Type", converter: AWS::Kinesis::Converters::QueueStartingPositionType, required: true

    # The approximate time from which the queue begins delivering records.
    # Records that arrive at approximately this time or later are delivered.
    #
    # In a request, specify this value only when `Type` is `AT_TIMESTAMP`.
    # It is required in that case, and specifying it for any other type
    # returns a `ValidationException`.
    #
    # In a response, this value is approximate and reflects the queue's
    # effective starting position. While the queue is `CREATING`, the
    # response echoes what you configured: for `AT_TIMESTAMP`, the timestamp
    # you provided, and for `TRIM_HORIZON` and `LATEST`, this member is
    # absent because the effective position is not yet determined. Once the
    # queue is `ACTIVE`, the response always includes this member. For
    # `AT_TIMESTAMP`, it is the timestamp you provided or the earliest time
    # the stream can be read from, whichever is later.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::QueueStartingPositionType, QueueStartingPositionType,
    {TrimHorizon, "TRIM_HORIZON", ""},
    {Latest, "LATEST", ""},
    {AtTimestamp, "AT_TIMESTAMP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::QueueStatus, QueueStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
  )

  # The data stream a queue delivers records from, and the position in that
  # stream where delivery begins.
  class QueueStreamConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the data stream.
    member stream_arn : ::String, "StreamARN", required: true

    # The position in the stream from which the queue begins delivering
    # records. The default is `LATEST`.
    member starting_position : AWS::Kinesis::QueueStartingPosition, "StartingPosition"

    define_shape_methods
  end

  # Filters the queues returned by ListQueues to those created on a
  # particular data stream.
  class QueueStreamFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the data stream to filter on.
    member stream_arn : ::String, "StreamARN", required: true

    # The time the data stream was created. Specify this value to
    # distinguish between a deleted stream and a stream that was recreated
    # with the same name.
    member stream_creation_timestamp : ::Time, "StreamCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Identifies a data stream associated with a queue.
  class QueueStreamIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the data stream.
    member stream_arn : ::String, "StreamARN", required: true

    # **Required.**
    # The time the data stream was created.
    member stream_creation_timestamp : ::Time, "StreamCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # A summary of a queue. Returned by ListQueues. To retrieve a queue's
  # configuration attributes, use DescribeQueue.
  class QueueSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the queue.
    member queue_name : ::String, "QueueName", required: true

    # **Required.**
    # The ARN of the queue.
    member queue_arn : ::String, "QueueARN", required: true

    # **Required.**
    # The current status of the queue.
    member queue_status : (AWS::Kinesis::QueueStatus | ::String), "QueueStatus", converter: AWS::Kinesis::Converters::QueueStatus, required: true

    # **Required.**
    # The time the queue was created.
    member queue_creation_timestamp : ::Time, "QueueCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The data stream the queue delivers records from.
    member streams : ::Array(AWS::Kinesis::QueueStreamIdentifier), "Streams", required: true

    define_shape_methods
  end

  class ReceiveDeadLetterQueueRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the queue whose dead-letter records are received.
    member queue_arn : ::String, "QueueARN", required: true, nonblank: true

    # The maximum number of records to return. The queue never returns more
    # dead-letter records than this value, and might return fewer. The
    # default is 10.
    member limit : ::Int32, "Limit"

    # The duration, in seconds, that the call waits for a record to become
    # visible before returning. The default is 9.
    member wait_time_seconds : ::Int32, "WaitTimeSeconds"

    # The duration, in seconds, that the records returned by this request
    # are in flight and not visible to any consumer instance. If you do not
    # specify this value, the queue's visibility timeout is used.
    member visibility_timeout_seconds : ::Int32, "VisibilityTimeoutSeconds"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        queue_arn: @queue_arn,
      )
    end
  end

  class ReceiveDeadLetterQueueRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The dead-letter records received from the queue. This list is empty
    # when no dead-letter records are visible.
    member queue_records : ::Array(AWS::Kinesis::QueueRecord), "QueueRecords", required: true

    define_shape_methods
  end

  class ReceiveQueueRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the queue to receive records from.
    member queue_arn : ::String, "QueueARN", required: true, nonblank: true

    # The maximum number of records to return. The queue never returns more
    # records than this value, and might return fewer. The default is 10.
    member limit : ::Int32, "Limit"

    # The duration, in seconds, that the call waits for a record to become
    # visible before returning. The default is 9.
    member wait_time_seconds : ::Int32, "WaitTimeSeconds"

    # The duration, in seconds, that the records returned by this request
    # are in flight and not visible to any consumer instance. If you do not
    # specify this value, the queue's visibility timeout is used.
    member visibility_timeout_seconds : ::Int32, "VisibilityTimeoutSeconds"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        queue_arn: @queue_arn,
      )
    end
  end

  class ReceiveQueueRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The records received from the queue. This list is empty when no
    # records are visible.
    member queue_records : ::Array(AWS::Kinesis::QueueRecord), "QueueRecords", required: true

    define_shape_methods
  end

  # The unit of data of the Kinesis data stream, which is composed of a
  # sequence number, a partition key, and a data blob.
  class Record
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the record within its shard.
    member sequence_number : ::String, "SequenceNumber", required: true

    # **Required.**
    # The data blob. The data in the blob is both opaque and immutable to
    # Kinesis Data Streams, which does not inspect, interpret, or change the
    # data in the blob in any way. When the data blob (the payload before
    # base64-encoding) is added to the partition key size, the total size
    # must not exceed the maximum record size (10 MiB).
    member data : ::Bytes, "Data", converter: AWS::JSON::Base64Converter, required: true

    # The approximate time that the record was inserted into the stream.
    member approximate_arrival_timestamp : ::Time, "ApproximateArrivalTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Identifies which shard in the stream the data record is assigned to.
    #
    # For a stream that uses the `AUTO` record distribution strategy, this
    # value is not returned if the producer did not provide a partition key
    # when writing the record. If the producer provided a partition key, the
    # original value is returned even though it was not used to determine
    # shard placement.
    member partition_key : ::String, "PartitionKey"

    # The encryption type used on the record. This parameter can be one of
    # the following values:
    #
    # - `NONE`: Do not encrypt the records in the stream.
    # - `KMS`: Use server-side encryption on the records in the stream using
    #   a customer-managed Amazon Web Services KMS key.
    member encryption_type : (AWS::Kinesis::EncryptionType | ::String), "EncryptionType", converter: AWS::Kinesis::Converters::EncryptionType

    define_shape_methods
  end

  # Specifies the format of records read from the source stream.
  class RecordConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format of records on the source stream. Valid values:
    #
    # - `GSR_JSON` - Supported only for streaming table (Amazon S3 Tables)
    #   destinations.
    # - `JSON` - Supported for both general purpose Amazon S3 and streaming
    #   table destinations.
    # - `STRING` - Supported only for general purpose Amazon S3
    #   destinations.
    # - `BYTE_ARRAY` - Supported only for general purpose Amazon S3
    #   destinations.
    member record_format_type : (AWS::Kinesis::RecordFormatType | ::String), "RecordFormatType", converter: AWS::Kinesis::Converters::RecordFormatType, required: true

    # The Amazon Resource Name (ARN) of the Amazon Web Services Glue Schema
    # Registry schema used to validate records. Required when the channel
    # destination is a streaming table.
    member gsr_schema_arn : ::String, "GSRSchemaARN"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::RecordDistributionStrategy, RecordDistributionStrategy,
    {Auto, "AUTO", ""},
    {UserPartitionKey, "USER_PARTITION_KEY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::RecordFormatType, RecordFormatType,
    {GsrJson, "GSR_JSON", ""},
    {Json, "JSON", ""},
    {String, "STRING", ""},
    {ByteArray, "BYTE_ARRAY", ""},
  )

  class RegisterStreamConsumerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Kinesis data stream that you want to register the
    # consumer with. For more info, see [Amazon Resource Names (ARNs) and
    # Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-kinesis-streams).
    member stream_arn : ::String, "StreamARN", required: true, nonblank: true

    # **Required.**
    # For a given Kinesis data stream, each consumer must have a unique
    # name. However, consumer names don't have to be unique across data
    # streams.
    member consumer_name : ::String, "ConsumerName", required: true

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    # A set of up to 50 key-value pairs. A tag consists of a required key
    # and an optional value.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  class RegisterStreamConsumerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that represents the details of the consumer you registered.
    # When you register a consumer, it gets an ARN that is generated by
    # Kinesis Data Streams.
    member consumer : AWS::Kinesis::Consumer, "Consumer", required: true

    define_shape_methods
  end

  # Represents the input for `RemoveTagsFromStream`.
  class RemoveTagsFromStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # A list of tag keys. Each corresponding tag is removed from the stream.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource is not available for this operation. For successful
  # operation, the resource must be in the `ACTIVE` state.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource could not be found. The stream might not be
  # specified correctly.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A dead-letter record that was not restored, and why.
  class RestoreDeadLetterQueueRecordsErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record that was not restored.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    # **Required.**
    # A code identifying the type of failure. One of
    # `ResourceNotFoundException`, `InvalidArgumentException`,
    # `ThrottlingException`, or `InternalFailureException`.
    member error_code : ::String, "ErrorCode", required: true

    # A description of the cause of the failure.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class RestoreDeadLetterQueueRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the queue whose dead-letter records are restored.
    member queue_arn : ::String, "QueueARN", required: true, nonblank: true

    # **Required.**
    # The dead-letter records to restore, identified by their receipt
    # handles.
    member entries : ::Array(AWS::Kinesis::RestoreDeadLetterQueueRecordsRequestEntry), "Entries", required: true

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        queue_arn: @queue_arn,
      )
    end
  end

  class RestoreDeadLetterQueueRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The records that were restored.
    member successful : ::Array(AWS::Kinesis::RestoreDeadLetterQueueRecordsResultEntry), "Successful", required: true

    # **Required.**
    # The records that were not restored, each with the reason the entry
    # failed.
    member failed : ::Array(AWS::Kinesis::RestoreDeadLetterQueueRecordsErrorEntry), "Failed", required: true

    define_shape_methods
  end

  # A dead-letter record to restore, identified by its receipt handle.
  class RestoreDeadLetterQueueRecordsRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record to restore, as returned by
    # ReceiveDeadLetterQueueRecords.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    define_shape_methods
  end

  # A dead-letter record that was restored.
  class RestoreDeadLetterQueueRecordsResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record that was restored.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::S3CompressionType, S3CompressionType,
    {None, "NONE", ""},
    {Gzip, "GZIP", ""},
    {Zstd, "ZSTD", ""},
  )

  # The configuration for delivery to a general purpose Amazon S3 bucket.
  # Used in CreateChannel.
  class S3DestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon S3 storage configuration for the channel.
    member storage_configuration : AWS::Kinesis::S3StorageConfiguration, "StorageConfiguration", required: true

    # The maximum age, in seconds, of undelivered data before the channel
    # delivers it to the destination. The default value is 300 seconds.
    member data_freshness_in_seconds : ::Int32, "DataFreshnessInSeconds"

    # The dead-letter queue configuration for records that cannot be
    # delivered. Optional for general purpose Amazon S3 destinations. If not
    # specified, it defaults to the destination bucket with an error prefix.
    member dead_letter_queue_s3_configuration : AWS::Kinesis::DeadLetterQueueS3Configuration, "DeadLetterQueueS3Configuration"

    define_shape_methods
  end

  # The configuration for delivery to a general purpose Amazon S3 bucket.
  # Returned in ChannelDescription.
  class S3DestinationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum age, in seconds, of undelivered data.
    member data_freshness_in_seconds : ::Int32, "DataFreshnessInSeconds", required: true

    # **Required.**
    # The dead-letter queue configuration for records that cannot be
    # delivered.
    member dead_letter_queue_s3_configuration : AWS::Kinesis::DeadLetterQueueS3Configuration, "DeadLetterQueueS3Configuration", required: true

    # **Required.**
    # The Amazon S3 storage configuration for the channel.
    member storage_configuration : AWS::Kinesis::S3StorageConfiguration, "StorageConfiguration", required: true

    define_shape_methods
  end

  # The updated configuration for a general purpose Amazon S3 destination.
  # Used in UpdateChannel. Only `DataFreshnessInSeconds` can be updated.
  class S3DestinationUpdateInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum age, in seconds, of undelivered data before the channel
    # delivers it to the destination.
    member data_freshness_in_seconds : ::Int32, "DataFreshnessInSeconds", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::S3StorageClass, S3StorageClass,
    {Standard, "STANDARD", ""},
    {IntelligentTiering, "INTELLIGENT_TIERING", ""},
    {GlacierIr, "GLACIER_IR", ""},
  )

  # The Amazon S3 storage settings for a general purpose Amazon S3
  # destination.
  class S3StorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination Amazon S3 bucket.
    member bucket_arn : ::String, "BucketARN", required: true

    # **Required.**
    # The Amazon Web Services account ID of the expected owner of the
    # destination bucket. This value helps prevent delivery to an unintended
    # bucket if ownership changes.
    member expected_bucket_owner : ::String, "ExpectedBucketOwner", required: true

    # **Required.**
    # The compression applied to delivered objects. Valid values:
    #
    # - `NONE` - No compression.
    # - `GZIP` - gzip compression.
    # - `ZSTD` - Zstandard compression.
    member compression_type : (AWS::Kinesis::S3CompressionType | ::String), "CompressionType", converter: AWS::Kinesis::Converters::S3CompressionType, required: true

    # The template used to construct the Amazon S3 object key for delivered
    # objects. If not specified, a default template is used.
    member output_key_template : ::String, "OutputKeyTemplate"

    # The Amazon S3 storage class for delivered objects. Valid values:
    #
    # - `STANDARD` - The default storage class, for frequently accessed
    #   data.
    # - `INTELLIGENT_TIERING` - Automatically moves objects to the most
    #   cost-effective access tier based on usage patterns.
    # - `GLACIER_IR` - Low-cost storage for rarely accessed data that
    #   requires millisecond retrieval.
    member storage_class : (AWS::Kinesis::S3StorageClass | ::String), "StorageClass", converter: AWS::Kinesis::Converters::S3StorageClass

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::S3TablesCompressionType, S3TablesCompressionType,
    {None, "NONE", ""},
    {Zstd, "ZSTD", ""},
    {Snappy, "SNAPPY", ""},
  )

  # Specifies a destination streaming table on Apache Iceberg.
  class S3TablesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon S3 table bucket.
    member table_bucket_arn : ::String, "TableBucketARN", required: true

    # **Required.**
    # The namespace (database) of the destination table.
    member namespace : ::String, "Namespace", required: true

    # **Required.**
    # The name of the destination table. Amazon Kinesis Data Streams creates
    # this table in the specified table bucket.
    member table_name : ::String, "TableName", required: true

    # **Required.**
    # The compression applied to Parquet data files. Valid values:
    #
    # - `NONE` - No compression.
    # - `ZSTD` - Zstandard compression.
    # - `SNAPPY` - Snappy compression.
    member compression_type : (AWS::Kinesis::S3TablesCompressionType | ::String), "CompressionType", converter: AWS::Kinesis::Converters::S3TablesCompressionType, required: true

    # The partitioning specification for the destination table.
    member partition_spec : AWS::Kinesis::PartitionSpec, "PartitionSpec"

    define_shape_methods
  end

  # The configuration for delivery to streaming tables on Apache Iceberg.
  # Used in CreateChannel.
  class S3TablesDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The dead-letter queue configuration for records that cannot be
    # delivered. Required for streaming table destinations.
    member dead_letter_queue_s3_configuration : AWS::Kinesis::DeadLetterQueueS3Configuration, "DeadLetterQueueS3Configuration", required: true

    # **Required.**
    # The list of streaming table configurations. Currently, one table is
    # supported per channel.
    member s3_tables_configuration_list : ::Array(AWS::Kinesis::S3TablesConfiguration), "S3TablesConfigurationList", required: true

    # The maximum age, in seconds, of undelivered data before the channel
    # delivers it to the destination. The default value is 300 seconds.
    member data_freshness_in_seconds : ::Int32, "DataFreshnessInSeconds"

    define_shape_methods
  end

  # The configuration for delivery to streaming tables on Apache Iceberg.
  # Returned in ChannelDescription.
  class S3TablesDestinationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum age, in seconds, of undelivered data.
    member data_freshness_in_seconds : ::Int32, "DataFreshnessInSeconds", required: true

    # **Required.**
    # The dead-letter queue configuration for records that cannot be
    # delivered.
    member dead_letter_queue_s3_configuration : AWS::Kinesis::DeadLetterQueueS3Configuration, "DeadLetterQueueS3Configuration", required: true

    # **Required.**
    # The list of streaming table configurations.
    member s3_tables_configuration_list : ::Array(AWS::Kinesis::S3TablesConfiguration), "S3TablesConfigurationList", required: true

    define_shape_methods
  end

  # The updated configuration for a streaming table destination. Used in
  # UpdateChannel. Only `DataFreshnessInSeconds` can be updated.
  class S3TablesDestinationUpdateInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum age, in seconds, of undelivered data before the channel
    # delivers it to the destination.
    member data_freshness_in_seconds : ::Int32, "DataFreshnessInSeconds", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::ScalingType, ScalingType,
    {UniformScaling, "UNIFORM_SCALING", ""},
  )

  # The range of possible sequence numbers for the shard.
  class SequenceNumberRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The starting sequence number for the range.
    member starting_sequence_number : ::String, "StartingSequenceNumber", required: true

    # The ending sequence number for the range. Shards that are in the OPEN
    # state have an ending sequence number of `null`.
    member ending_sequence_number : ::String, "EndingSequenceNumber"

    define_shape_methods
  end

  # A uniquely identified group of data records in a Kinesis data stream.
  class Shard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the shard within the stream.
    member shard_id : ::String, "ShardId", required: true

    # **Required.**
    # The range of possible hash key values for the shard, which is a set of
    # ordered contiguous positive integers.
    member hash_key_range : AWS::Kinesis::HashKeyRange, "HashKeyRange", required: true

    # **Required.**
    # The range of possible sequence numbers for the shard.
    member sequence_number_range : AWS::Kinesis::SequenceNumberRange, "SequenceNumberRange", required: true

    # The shard ID of the shard's parent.
    member parent_shard_id : ::String, "ParentShardId"

    # The shard ID of the shard adjacent to the shard's parent.
    member adjacent_parent_shard_id : ::String, "AdjacentParentShardId"

    define_shape_methods
  end

  # The request parameter used to filter out the response of the
  # `ListShards` API.
  class ShardFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The shard type specified in the `ShardFilter` parameter. This is a
    # required property of the `ShardFilter` parameter.
    #
    # You can specify the following valid values:
    #
    # - `AFTER_SHARD_ID` - the response includes all the shards, starting
    #   with the shard whose ID immediately follows the `ShardId` that you
    #   provided.
    # - `AT_TRIM_HORIZON` - the response includes all the shards that were
    #   open at `TRIM_HORIZON`.
    # - `FROM_TRIM_HORIZON` - (default), the response includes all the
    #   shards within the retention period of the data stream (trim to tip).
    # - `AT_LATEST` - the response includes only the currently open shards
    #   of the data stream.
    # - `AT_TIMESTAMP` - the response includes all shards whose start
    #   timestamp is less than or equal to the given timestamp and end
    #   timestamp is greater than or equal to the given timestamp or still
    #   open.
    # - `FROM_TIMESTAMP` - the response incldues all closed shards whose end
    #   timestamp is greater than or equal to the given timestamp and also
    #   all open shards. Corrected to `TRIM_HORIZON` of the data stream if
    #   `FROM_TIMESTAMP` is less than the `TRIM_HORIZON` value.
    member type_ : (AWS::Kinesis::ShardFilterType | ::String), "Type", converter: AWS::Kinesis::Converters::ShardFilterType, required: true

    # The exclusive start `shardID` speified in the `ShardFilter` parameter.
    # This property can only be used if the `AFTER_SHARD_ID` shard type is
    # specified.
    member shard_id : ::String, "ShardId"

    # The timestamps specified in the `ShardFilter` parameter. A timestamp
    # is a Unix epoch date with precision in milliseconds. For example,
    # 2016-04-04T19:58:46.480-00:00 or 1459799926.480. This property can
    # only be used if `FROM_TIMESTAMP` or `AT_TIMESTAMP` shard types are
    # specified.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::ShardFilterType, ShardFilterType,
    {AfterShardId, "AFTER_SHARD_ID", ""},
    {AtTrimHorizon, "AT_TRIM_HORIZON", ""},
    {FromTrimHorizon, "FROM_TRIM_HORIZON", ""},
    {AtLatest, "AT_LATEST", ""},
    {AtTimestamp, "AT_TIMESTAMP", ""},
    {FromTimestamp, "FROM_TIMESTAMP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::ShardIteratorType, ShardIteratorType,
    {AtSequenceNumber, "AT_SEQUENCE_NUMBER", ""},
    {AfterSequenceNumber, "AFTER_SEQUENCE_NUMBER", ""},
    {TrimHorizon, "TRIM_HORIZON", ""},
    {Latest, "LATEST", ""},
    {AtTimestamp, "AT_TIMESTAMP", ""},
  )

  # Represents the input for `SplitShard`.
  class SplitShardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream for the shard split.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # The shard ID of the shard to split.
    member shard_to_split : ::String, "ShardToSplit", required: true

    # **Required.**
    # A hash key value for the starting hash key of one of the child shards
    # created by the split. The hash key range for a given shard constitutes
    # a set of ordered contiguous positive integers. The value for
    # `NewStartingHashKey` must be in the range of hash keys being mapped
    # into the shard. The `NewStartingHashKey` hash key value and all higher
    # hash key values in hash key range are distributed to one of the child
    # shards. All the lower hash key values in the range are distributed to
    # the other child shard.
    member new_starting_hash_key : ::String, "NewStartingHashKey", required: true

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  class StartStreamEncryptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream for which to start encrypting records.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # The encryption type to use. The only valid value is `KMS`.
    member encryption_type : (AWS::Kinesis::EncryptionType | ::String), "EncryptionType", converter: AWS::Kinesis::Converters::EncryptionType, required: true

    # **Required.**
    # The GUID for the customer-managed Amazon Web Services KMS key to use
    # for encryption. This value can be a globally unique identifier, a
    # fully specified Amazon Resource Name (ARN) to either an alias or a
    # key, or an alias name prefixed by "alias/".You can also use a master
    # key owned by Kinesis Data Streams by specifying the alias
    # `aws/kinesis`.
    #
    # - Key ARN example:
    #   `arn:aws:kms:us-east-1:123456789012:key/12345678-1234-1234-1234-123456789012`
    # - Alias ARN example:
    #   `arn:aws:kms:us-east-1:123456789012:alias/MyAliasName`
    # - Globally unique key ID example:
    #   `12345678-1234-1234-1234-123456789012`
    # - Alias name example: `alias/MyAliasName`
    # - Master key owned by Kinesis Data Streams: `alias/aws/kinesis`
    member key_id : ::String, "KeyId", required: true

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  # The starting position in the data stream from which to start streaming.
  class StartingPosition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # You can set the starting position to one of the following values:
    #
    # `AT_SEQUENCE_NUMBER`: Start streaming from the position denoted by the
    # sequence number specified in the `SequenceNumber` field.
    #
    # `AFTER_SEQUENCE_NUMBER`: Start streaming right after the position
    # denoted by the sequence number specified in the `SequenceNumber`
    # field.
    #
    # `AT_TIMESTAMP`: Start streaming from the position denoted by the time
    # stamp specified in the `Timestamp` field.
    #
    # `TRIM_HORIZON`: Start streaming at the last untrimmed record in the
    # shard, which is the oldest data record in the shard.
    #
    # `LATEST`: Start streaming just after the most recent record in the
    # shard, so that you always read the most recent data in the shard.
    member type_ : (AWS::Kinesis::ShardIteratorType | ::String), "Type", converter: AWS::Kinesis::Converters::ShardIteratorType, required: true

    # The sequence number of the data record in the shard from which to
    # start streaming. To specify a sequence number, set `StartingPosition`
    # to `AT_SEQUENCE_NUMBER` or `AFTER_SEQUENCE_NUMBER`.
    member sequence_number : ::String, "SequenceNumber"

    # The time stamp of the data record from which to start reading. To
    # specify a time stamp, set `StartingPosition` to `Type AT_TIMESTAMP`. A
    # time stamp is the Unix epoch date with precision in milliseconds. For
    # example, `2016-04-04T19:58:46.480-00:00` or `1459799926.480`. If a
    # record with this exact time stamp does not exist, records will be
    # streamed from the next (later) record. If the time stamp is older than
    # the current trim horizon, records will be streamed from the oldest
    # untrimmed data record (`TRIM_HORIZON`).
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class StopStreamEncryptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream on which to stop encrypting records.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # The encryption type. The only valid value is `KMS`.
    member encryption_type : (AWS::Kinesis::EncryptionType | ::String), "EncryptionType", converter: AWS::Kinesis::Converters::EncryptionType, required: true

    # **Required.**
    # The GUID for the customer-managed Amazon Web Services KMS key to use
    # for encryption. This value can be a globally unique identifier, a
    # fully specified Amazon Resource Name (ARN) to either an alias or a
    # key, or an alias name prefixed by "alias/".You can also use a master
    # key owned by Kinesis Data Streams by specifying the alias
    # `aws/kinesis`.
    #
    # - Key ARN example:
    #   `arn:aws:kms:us-east-1:123456789012:key/12345678-1234-1234-1234-123456789012`
    # - Alias ARN example:
    #   `arn:aws:kms:us-east-1:123456789012:alias/MyAliasName`
    # - Globally unique key ID example:
    #   `12345678-1234-1234-1234-123456789012`
    # - Alias name example: `alias/MyAliasName`
    # - Master key owned by Kinesis Data Streams: `alias/aws/kinesis`
    member key_id : ::String, "KeyId", required: true

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  # Represents the output for DescribeStream.
  class StreamDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the stream being described.
    member stream_name : ::String, "StreamName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the stream being described.
    member stream_arn : ::String, "StreamARN", required: true

    # **Required.**
    # The current status of the stream being described. The stream status is
    # one of the following states:
    #
    # - `CREATING` - The stream is being created. Kinesis Data Streams
    #   immediately returns and sets `StreamStatus` to `CREATING`.
    # - `DELETING` - The stream is being deleted. The specified stream is in
    #   the `DELETING` state until Kinesis Data Streams completes the
    #   deletion.
    # - `ACTIVE` - The stream exists and is ready for read and write
    #   operations or deletion. You should perform read and write operations
    #   only on an `ACTIVE` stream.
    # - `UPDATING` - Shards in the stream are being merged or split. Read
    #   and write operations continue to work while the stream is in the
    #   `UPDATING` state.
    member stream_status : (AWS::Kinesis::StreamStatus | ::String), "StreamStatus", converter: AWS::Kinesis::Converters::StreamStatus, required: true

    # **Required.**
    # The shards that comprise the stream.
    member shards : ::Array(AWS::Kinesis::Shard), "Shards", required: true

    # **Required.**
    # If set to `true`, more shards in the stream are available to describe.
    member has_more_shards : ::Bool, "HasMoreShards", required: true

    # **Required.**
    # The current retention period, in hours. Minimum value of 24. Maximum
    # value of 168.
    member retention_period_hours : ::Int32, "RetentionPeriodHours", required: true

    # **Required.**
    # The approximate time that the stream was created.
    member stream_creation_timestamp : ::Time, "StreamCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Represents the current enhanced monitoring settings of the stream.
    member enhanced_monitoring : ::Array(AWS::Kinesis::EnhancedMetrics), "EnhancedMonitoring", required: true

    # Specifies the capacity mode to which you want to set your data stream.
    # Currently, in Kinesis Data Streams, you can choose between an
    # **on-demand** capacity mode and a **provisioned** capacity mode for
    # your data streams.
    member stream_mode_details : AWS::Kinesis::StreamModeDetails, "StreamModeDetails"

    # The server-side encryption type used on the stream. This parameter can
    # be one of the following values:
    #
    # - `NONE`: Do not encrypt the records in the stream.
    # - `KMS`: Use server-side encryption on the records in the stream using
    #   a customer-managed Amazon Web Services KMS key.
    member encryption_type : (AWS::Kinesis::EncryptionType | ::String), "EncryptionType", converter: AWS::Kinesis::Converters::EncryptionType

    # The GUID for the customer-managed Amazon Web Services KMS key to use
    # for encryption. This value can be a globally unique identifier, a
    # fully specified ARN to either an alias or a key, or an alias name
    # prefixed by "alias/".You can also use a master key owned by Kinesis
    # Data Streams by specifying the alias `aws/kinesis`.
    #
    # - Key ARN example:
    #   `arn:aws:kms:us-east-1:123456789012:key/12345678-1234-1234-1234-123456789012`
    # - Alias ARN example:
    #   `arn:aws:kms:us-east-1:123456789012:alias/MyAliasName`
    # - Globally unique key ID example:
    #   `12345678-1234-1234-1234-123456789012`
    # - Alias name example: `alias/MyAliasName`
    # - Master key owned by Kinesis Data Streams: `alias/aws/kinesis`
    member key_id : ::String, "KeyId"

    define_shape_methods
  end

  # Represents the output for DescribeStreamSummary
  class StreamDescriptionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the stream being described.
    member stream_name : ::String, "StreamName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the stream being described.
    member stream_arn : ::String, "StreamARN", required: true

    # **Required.**
    # The current status of the stream being described. The stream status is
    # one of the following states:
    #
    # - `CREATING` - The stream is being created. Kinesis Data Streams
    #   immediately returns and sets `StreamStatus` to `CREATING`.
    # - `DELETING` - The stream is being deleted. The specified stream is in
    #   the `DELETING` state until Kinesis Data Streams completes the
    #   deletion.
    # - `ACTIVE` - The stream exists and is ready for read and write
    #   operations or deletion. You should perform read and write operations
    #   only on an `ACTIVE` stream.
    # - `UPDATING` - Shards in the stream are being merged or split. Read
    #   and write operations continue to work while the stream is in the
    #   `UPDATING` state.
    member stream_status : (AWS::Kinesis::StreamStatus | ::String), "StreamStatus", converter: AWS::Kinesis::Converters::StreamStatus, required: true

    # **Required.**
    # The current retention period, in hours.
    member retention_period_hours : ::Int32, "RetentionPeriodHours", required: true

    # **Required.**
    # The approximate time that the stream was created.
    member stream_creation_timestamp : ::Time, "StreamCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Represents the current enhanced monitoring settings of the stream.
    member enhanced_monitoring : ::Array(AWS::Kinesis::EnhancedMetrics), "EnhancedMonitoring", required: true

    # **Required.**
    # The number of open shards in the stream.
    member open_shard_count : ::Int32, "OpenShardCount", required: true

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    # Specifies the capacity mode to which you want to set your data stream.
    # Currently, in Kinesis Data Streams, you can choose between an
    # **on-demand** capacity mode and a **provisioned** capacity mode for
    # your data streams.
    member stream_mode_details : AWS::Kinesis::StreamModeDetails, "StreamModeDetails"

    # The encryption type used. This value is one of the following:
    #
    # - `KMS`
    # - `NONE`
    member encryption_type : (AWS::Kinesis::EncryptionType | ::String), "EncryptionType", converter: AWS::Kinesis::Converters::EncryptionType

    # The GUID for the customer-managed Amazon Web Services KMS key to use
    # for encryption. This value can be a globally unique identifier, a
    # fully specified ARN to either an alias or a key, or an alias name
    # prefixed by "alias/".You can also use a master key owned by Kinesis
    # Data Streams by specifying the alias `aws/kinesis`.
    #
    # - Key ARN example:
    #   `arn:aws:kms:us-east-1:123456789012:key/12345678-1234-1234-1234-123456789012`
    # - Alias ARN example:
    #   `arn:aws:kms:us-east-1:123456789012:alias/MyAliasName`
    # - Globally unique key ID example:
    #   `12345678-1234-1234-1234-123456789012`
    # - Alias name example: `alias/MyAliasName`
    # - Master key owned by Kinesis Data Streams: `alias/aws/kinesis`
    member key_id : ::String, "KeyId"

    # The number of enhanced fan-out consumers registered with the stream.
    # Queues are not included in this count, even though they share the
    # stream's registered consumer limit with enhanced fan-out consumers.
    # `QueueCount` reports the number of queues.
    member consumer_count : ::Int32, "ConsumerCount"

    # The warm throughput in MB/s for the stream. This represents the
    # throughput capacity that will be immediately available for write
    # operations.
    member warm_throughput : AWS::Kinesis::WarmThroughputObject, "WarmThroughput"

    # The maximum record size of a single record in kibibyte (KiB) that you
    # can write to, and read from a stream.
    member max_record_size_in_ki_b : ::Int32, "MaxRecordSizeInKiB"

    # The number of channels associated with the stream.
    member channel_count : ::Int32, "ChannelCount"

    # The record distribution strategy that the stream currently uses. A
    # value of `AUTO` indicates that Amazon Kinesis Data Streams distributes
    # records across shards using service-managed algorithms. A value of
    # `USER_PARTITION_KEY` indicates that shard placement is determined by
    # the partition key that producers supply. This field is only present
    # for streams that use the on-demand capacity mode.
    member record_distribution_strategy : (AWS::Kinesis::RecordDistributionStrategy | ::String), "RecordDistributionStrategy", converter: AWS::Kinesis::Converters::RecordDistributionStrategy

    # The number of queues created on the data stream.
    member queue_count : ::Int32, "QueueCount"

    define_shape_methods
  end

  # Filters ListChannels results by source stream.
  class StreamFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the source stream to filter by.
    member stream_arn : ::String, "StreamARN", required: true

    # The creation timestamp of the source stream.
    member stream_creation_timestamp : ::Time, "StreamCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::StreamMode, StreamMode,
    {Provisioned, "PROVISIONED", ""},
    {OnDemand, "ON_DEMAND", ""},
  )

  # Specifies the capacity mode to which you want to set your data stream.
  # Currently, in Kinesis Data Streams, you can choose between an
  # **on-demand** capacity mode and a **provisioned** capacity mode for your
  # data streams.
  class StreamModeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the capacity mode to which you want to set your data stream.
    # Currently, in Kinesis Data Streams, you can choose between an
    # **on-demand** capacity mode and a **provisioned** capacity mode for
    # your data streams.
    member stream_mode : (AWS::Kinesis::StreamMode | ::String), "StreamMode", converter: AWS::Kinesis::Converters::StreamMode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::StreamStatus, StreamStatus,
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
  )

  # The summary of a stream.
  class StreamSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of a stream.
    member stream_name : ::String, "StreamName", required: true

    # **Required.**
    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN", required: true

    # **Required.**
    # The status of the stream.
    member stream_status : (AWS::Kinesis::StreamStatus | ::String), "StreamStatus", converter: AWS::Kinesis::Converters::StreamStatus, required: true

    member stream_mode_details : AWS::Kinesis::StreamModeDetails, "StreamModeDetails"

    # The timestamp at which the stream was created.
    member stream_creation_timestamp : ::Time, "StreamCreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # After you call SubscribeToShard, Kinesis Data Streams sends events of
  # this type over an HTTP/2 connection to your consumer.
  class SubscribeToShardEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member records : ::Array(AWS::Kinesis::Record), "Records", required: true

    # **Required.**
    # Use this as `SequenceNumber` in the next call to SubscribeToShard,
    # with `StartingPosition` set to `AT_SEQUENCE_NUMBER` or
    # `AFTER_SEQUENCE_NUMBER`. Use `ContinuationSequenceNumber` for
    # checkpointing because it captures your shard progress even when no
    # data is written to the shard.
    member continuation_sequence_number : ::String, "ContinuationSequenceNumber", required: true

    # **Required.**
    # The number of milliseconds the read records are from the tip of the
    # stream, indicating how far behind current time the consumer is. A
    # value of zero indicates that record processing is caught up, and there
    # are no new records to process at this moment.
    member millis_behind_latest : ::Int64, "MillisBehindLatest", required: true

    # The list of the child shards of the current shard, returned only at
    # the end of the current shard.
    member child_shards : ::Array(AWS::Kinesis::ChildShard), "ChildShards"

    define_shape_methods
  end

  # This is a tagged union for all of the types of events an enhanced fan-out
  # consumer can receive over HTTP/2 after a call to SubscribeToShard.
  module SubscribeToShardEventStream
    module Readers
      define_variant_readers(
        {as_subscribe_to_shard_event, Variants::SubscribeToShardEvent, AWS::Kinesis::SubscribeToShardEvent},
        {as_resource_not_found_exception, Variants::ResourceNotFoundException, AWS::Kinesis::ResourceNotFoundException},
        {as_resource_in_use_exception, Variants::ResourceInUseException, AWS::Kinesis::ResourceInUseException},
        {as_kms_disabled_exception, Variants::KMSDisabledException, AWS::Kinesis::KMSDisabledException},
        {as_kms_invalid_state_exception, Variants::KMSInvalidStateException, AWS::Kinesis::KMSInvalidStateException},
        {as_kms_access_denied_exception, Variants::KMSAccessDeniedException, AWS::Kinesis::KMSAccessDeniedException},
        {as_kms_not_found_exception, Variants::KMSNotFoundException, AWS::Kinesis::KMSNotFoundException},
        {as_kms_opt_in_required, Variants::KMSOptInRequired, AWS::Kinesis::KMSOptInRequired},
        {as_kms_throttling_exception, Variants::KMSThrottlingException, AWS::Kinesis::KMSThrottlingException},
        {as_internal_failure_exception, Variants::InternalFailureException, AWS::Kinesis::InternalFailureException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # After you call SubscribeToShard, Kinesis Data Streams sends events of
      # this type to your consumer. For an example of how to handle these
      # events, see [Develop enhanced fan-out consumers with the Amazon Web
      # Services SDK for
      # Java](/streams/latest/dev/building-enhanced-consumers-api.html).
      class SubscribeToShardEvent
        getter value : AWS::Kinesis::SubscribeToShardEvent

        def initialize(@value : AWS::Kinesis::SubscribeToShardEvent)
        end

        include Readers
        override_variant_reader(as_subscribe_to_shard_event, AWS::Kinesis::SubscribeToShardEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Kinesis::SubscribeToShardEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ResourceNotFoundException
        getter value : AWS::Kinesis::ResourceNotFoundException

        def initialize(@value : AWS::Kinesis::ResourceNotFoundException)
        end

        include Readers
        override_variant_reader(as_resource_not_found_exception, AWS::Kinesis::ResourceNotFoundException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Kinesis::ResourceNotFoundException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ResourceInUseException
        getter value : AWS::Kinesis::ResourceInUseException

        def initialize(@value : AWS::Kinesis::ResourceInUseException)
        end

        include Readers
        override_variant_reader(as_resource_in_use_exception, AWS::Kinesis::ResourceInUseException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Kinesis::ResourceInUseException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class KMSDisabledException
        getter value : AWS::Kinesis::KMSDisabledException

        def initialize(@value : AWS::Kinesis::KMSDisabledException)
        end

        include Readers
        override_variant_reader(as_kms_disabled_exception, AWS::Kinesis::KMSDisabledException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Kinesis::KMSDisabledException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class KMSInvalidStateException
        getter value : AWS::Kinesis::KMSInvalidStateException

        def initialize(@value : AWS::Kinesis::KMSInvalidStateException)
        end

        include Readers
        override_variant_reader(as_kms_invalid_state_exception, AWS::Kinesis::KMSInvalidStateException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Kinesis::KMSInvalidStateException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class KMSAccessDeniedException
        getter value : AWS::Kinesis::KMSAccessDeniedException

        def initialize(@value : AWS::Kinesis::KMSAccessDeniedException)
        end

        include Readers
        override_variant_reader(as_kms_access_denied_exception, AWS::Kinesis::KMSAccessDeniedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Kinesis::KMSAccessDeniedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class KMSNotFoundException
        getter value : AWS::Kinesis::KMSNotFoundException

        def initialize(@value : AWS::Kinesis::KMSNotFoundException)
        end

        include Readers
        override_variant_reader(as_kms_not_found_exception, AWS::Kinesis::KMSNotFoundException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Kinesis::KMSNotFoundException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class KMSOptInRequired
        getter value : AWS::Kinesis::KMSOptInRequired

        def initialize(@value : AWS::Kinesis::KMSOptInRequired)
        end

        include Readers
        override_variant_reader(as_kms_opt_in_required, AWS::Kinesis::KMSOptInRequired)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Kinesis::KMSOptInRequired.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class KMSThrottlingException
        getter value : AWS::Kinesis::KMSThrottlingException

        def initialize(@value : AWS::Kinesis::KMSThrottlingException)
        end

        include Readers
        override_variant_reader(as_kms_throttling_exception, AWS::Kinesis::KMSThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Kinesis::KMSThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The processing of the request failed because of an unknown error,
      # exception, or failure.
      class InternalFailureException
        getter value : AWS::Kinesis::InternalFailureException

        def initialize(@value : AWS::Kinesis::InternalFailureException)
        end

        include Readers
        override_variant_reader(as_internal_failure_exception, AWS::Kinesis::InternalFailureException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Kinesis::InternalFailureException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SubscribeToShardEvent | Variants::ResourceNotFoundException | Variants::ResourceInUseException | Variants::KMSDisabledException | Variants::KMSInvalidStateException | Variants::KMSAccessDeniedException | Variants::KMSNotFoundException | Variants::KMSOptInRequired | Variants::KMSThrottlingException | Variants::InternalFailureException | Unknown

    define_variant_factories(
      {subscribe_to_shard_event, SubscribeToShardEvent, AWS::Kinesis::SubscribeToShardEvent},
      {resource_not_found_exception, ResourceNotFoundException, AWS::Kinesis::ResourceNotFoundException},
      {resource_in_use_exception, ResourceInUseException, AWS::Kinesis::ResourceInUseException},
      {kms_disabled_exception, KMSDisabledException, AWS::Kinesis::KMSDisabledException},
      {kms_invalid_state_exception, KMSInvalidStateException, AWS::Kinesis::KMSInvalidStateException},
      {kms_access_denied_exception, KMSAccessDeniedException, AWS::Kinesis::KMSAccessDeniedException},
      {kms_not_found_exception, KMSNotFoundException, AWS::Kinesis::KMSNotFoundException},
      {kms_opt_in_required, KMSOptInRequired, AWS::Kinesis::KMSOptInRequired},
      {kms_throttling_exception, KMSThrottlingException, AWS::Kinesis::KMSThrottlingException},
      {internal_failure_exception, InternalFailureException, AWS::Kinesis::InternalFailureException},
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
                 when "SubscribeToShardEvent"     then Variants::SubscribeToShardEvent.new(pull)
                 when "ResourceNotFoundException" then Variants::ResourceNotFoundException.new(pull)
                 when "ResourceInUseException"    then Variants::ResourceInUseException.new(pull)
                 when "KMSDisabledException"      then Variants::KMSDisabledException.new(pull)
                 when "KMSInvalidStateException"  then Variants::KMSInvalidStateException.new(pull)
                 when "KMSAccessDeniedException"  then Variants::KMSAccessDeniedException.new(pull)
                 when "KMSNotFoundException"      then Variants::KMSNotFoundException.new(pull)
                 when "KMSOptInRequired"          then Variants::KMSOptInRequired.new(pull)
                 when "KMSThrottlingException"    then Variants::KMSThrottlingException.new(pull)
                 when "InternalFailureException"  then Variants::InternalFailureException.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SubscribeToShardEventStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SubscribeToShardEventStream",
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
              in Variants::SubscribeToShardEvent     then "SubscribeToShardEvent"
              in Variants::ResourceNotFoundException then "ResourceNotFoundException"
              in Variants::ResourceInUseException    then "ResourceInUseException"
              in Variants::KMSDisabledException      then "KMSDisabledException"
              in Variants::KMSInvalidStateException  then "KMSInvalidStateException"
              in Variants::KMSAccessDeniedException  then "KMSAccessDeniedException"
              in Variants::KMSNotFoundException      then "KMSNotFoundException"
              in Variants::KMSOptInRequired          then "KMSOptInRequired"
              in Variants::KMSThrottlingException    then "KMSThrottlingException"
              in Variants::InternalFailureException  then "InternalFailureException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Kinesis::SubscribeToShardEventStream::Unknown"))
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
        pull.read_array { arr << ::AWS::Kinesis::SubscribeToShardEventStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Kinesis::SubscribeToShardEventStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Kinesis::SubscribeToShardEventStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Kinesis::SubscribeToShardEventStream.to_json(__v, json) } }
        end
      end
    end
  end

  class SubscribeToShardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # For this parameter, use the value you obtained when you called
    # RegisterStreamConsumer.
    member consumer_arn : ::String, "ConsumerARN", required: true, nonblank: true

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    # **Required.**
    # The ID of the shard you want to subscribe to. To see a list of all the
    # shards for a given stream, use ListShards.
    member shard_id : ::String, "ShardId", required: true

    # **Required.**
    # The starting position in the data stream from which to start
    # streaming.
    member starting_position : AWS::Kinesis::StartingPosition, "StartingPosition", required: true

    # Checks if your request will succeed. `DryRun` is an optional
    # parameter.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        consumer_arn: @consumer_arn,
        stream_id: @stream_id,
      )
    end
  end

  class SubscribeToShardResponse
    include ::JSON::Serializable

    # **Required.**
    # The event stream that your consumer can use to read records from the
    # shard.
    @[::JSON::Field(key: "EventStream", ignore: true)]
    @event_stream : ::AWS::Core::EventStream::EventStream(AWS::Kinesis::SubscribeToShardEventStream::Type)? = nil
    define_field_accessors(event_stream, ::AWS::Core::EventStream::EventStream(AWS::Kinesis::SubscribeToShardEventStream::Type))

    def initialize(
      @event_stream : ::AWS::Core::EventStream::EventStream(AWS::Kinesis::SubscribeToShardEventStream::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_awsjson_event_stream_response(response : ::HTTP::Client::Response, initial_payload : ::Bytes, event_stream : ::AWS::Core::EventStream::EventStream(AWS::Kinesis::SubscribeToShardEventStream::Type)) : self
      result = initial_payload.empty? ? new : from_json(::String.new(initial_payload))
      result.event_stream = event_stream
      result
    end
  end

  # Metadata assigned to the stream or consumer, consisting of a key-value
  # pair.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the tag. Maximum length: 128 characters. Valid
    # characters: Unicode letters, digits, white space, _ . / = + - % @
    member key : ::String, "Key", required: true

    # An optional string, typically used to describe or define the tag.
    # Maximum length: 256 characters. Valid characters: Unicode letters,
    # digits, white space, _ . / = + - % @
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of tags to be added to the Kinesis resource. A tag consists
    # of a required key and an optional value. You can add up to 50 tags per
    # resource.
    #
    # Tags may only contain Unicode letters, digits, white space, or these
    # symbols: _ . : / = + - @.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Kinesis resource to which to add
    # tags.
    member resource_arn : ::String, "ResourceARN", required: true, nonblank: true

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        resource_arn: @resource_arn,
        stream_id: @stream_id,
      )
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Kinesis::TargetType, TargetType,
    {BuiltIn, "BUILT_IN", ""},
    {None, "NONE", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied because the request rate is too high. Reduce the
  # frequency of your requests, and retry them with exponential backoff.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of tag key-value pairs. Existing tags of the resource whose
    # keys are members of this list will be removed from the Kinesis
    # resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Kinesis resource from which to
    # remove tags.
    member resource_arn : ::String, "ResourceARN", required: true, nonblank: true

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        resource_arn: @resource_arn,
        stream_id: @stream_id,
      )
    end
  end

  class UpdateAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the minimum throughput billing commitment configuration for
    # your account.
    member minimum_throughput_billing_commitment : AWS::Kinesis::MinimumThroughputBillingCommitmentInput, "MinimumThroughputBillingCommitment", required: true

    define_shape_methods
  end

  class UpdateAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated configuration of the minimum throughput billing commitment
    # for your account.
    member minimum_throughput_billing_commitment : AWS::Kinesis::MinimumThroughputBillingCommitmentOutput, "MinimumThroughputBillingCommitment"

    define_shape_methods
  end

  class UpdateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the channel to update.
    member channel_arn : ::String, "ChannelARN", required: true, nonblank: true

    # The updated configuration for a general purpose Amazon S3 destination.
    # Specify this parameter when the channel delivers to a general purpose
    # Amazon S3 bucket. Only `DataFreshnessInSeconds` can be updated.
    member s3_destination_configuration : AWS::Kinesis::S3DestinationUpdateInput, "S3DestinationConfiguration"

    # The updated configuration for a streaming table destination. Specify
    # this parameter when the channel delivers to streaming tables on Apache
    # Iceberg in Amazon S3 Tables. Only `DataFreshnessInSeconds` can be
    # updated.
    member s3_tables_destination_configuration : AWS::Kinesis::S3TablesDestinationUpdateInput, "S3TablesDestinationConfiguration"

    # The updated Amazon CloudWatch Logs configuration for the channel.
    member logging_configuration : AWS::Kinesis::ChannelLoggingUpdateInput, "LoggingConfiguration"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        channel_arn: @channel_arn,
      )
    end
  end

  class UpdateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration and current status of the channel after the update,
    # including its ARN, destination configuration, and lifecycle state.
    # Immediately after the request, the state is `UPDATING`.
    member channel_description : AWS::Kinesis::ChannelDescription, "ChannelDescription", required: true

    define_shape_methods
  end

  # A dead-letter record whose visibility timeout was not changed, and why.
  class UpdateDeadLetterQueueRecordsVisibilityErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record whose visibility timeout was not
    # changed.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    # **Required.**
    # A code identifying the type of failure. One of
    # `ResourceNotFoundException`, `InvalidArgumentException`,
    # `ThrottlingException`, or `InternalFailureException`.
    member error_code : ::String, "ErrorCode", required: true

    # A description of the cause of the failure.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class UpdateDeadLetterQueueRecordsVisibilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the queue whose dead-letter records are updated.
    member queue_arn : ::String, "QueueARN", required: true, nonblank: true

    # **Required.**
    # The dead-letter records whose visibility timeout is changed,
    # identified by their receipt handles, and the new visibility timeout
    # for each.
    member entries : ::Array(AWS::Kinesis::UpdateDeadLetterQueueRecordsVisibilityRequestEntry), "Entries", required: true

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        queue_arn: @queue_arn,
      )
    end
  end

  class UpdateDeadLetterQueueRecordsVisibilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The records whose visibility timeout was changed.
    member successful : ::Array(AWS::Kinesis::UpdateDeadLetterQueueRecordsVisibilityResultEntry), "Successful", required: true

    # **Required.**
    # The records whose visibility timeout was not changed, each with the
    # reason the entry failed.
    member failed : ::Array(AWS::Kinesis::UpdateDeadLetterQueueRecordsVisibilityErrorEntry), "Failed", required: true

    define_shape_methods
  end

  # A dead-letter record whose visibility timeout is changed, and the new
  # visibility timeout.
  class UpdateDeadLetterQueueRecordsVisibilityRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record, as returned by
    # ReceiveDeadLetterQueueRecords.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    # **Required.**
    # The new duration, in seconds, that the record is in flight and not
    # visible to any consumer instance, measured from when this request is
    # processed. Specify `0` to make the record visible immediately.
    member visibility_timeout_seconds : ::Int32, "VisibilityTimeoutSeconds", required: true

    define_shape_methods
  end

  # A dead-letter record whose visibility timeout was changed.
  class UpdateDeadLetterQueueRecordsVisibilityResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record whose visibility timeout was changed.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    define_shape_methods
  end

  class UpdateMaxRecordSizeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the stream for the `MaxRecordSize`
    # update.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    # **Required.**
    # The maximum record size of a single record in KiB that you can write
    # to, and read from a stream. Specify a value between 1024 and 10240 KiB
    # (1 to 10 MiB). If you specify a value that is out of this range,
    # `UpdateMaxRecordSize` sends back an `ValidationException` message.
    member max_record_size_in_ki_b : ::Int32, "MaxRecordSizeInKiB", required: true

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  class UpdateQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the queue to update.
    member queue_arn : ::String, "QueueARN", required: true, nonblank: true

    # **Required.**
    # The configuration attributes to apply to the queue. Attributes you do
    # not specify are left unchanged.
    member queue_attributes : AWS::Kinesis::QueueAttributes, "QueueAttributes", required: true

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        queue_arn: @queue_arn,
      )
    end
  end

  class UpdateQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the queue, including the updated attributes.
    member queue_description : AWS::Kinesis::QueueDescription, "QueueDescription", required: true

    define_shape_methods
  end

  # A record whose visibility timeout was not changed, and why.
  class UpdateQueueRecordsVisibilityErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record whose visibility timeout was not
    # changed.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    # **Required.**
    # A code identifying the type of failure. One of
    # `ResourceNotFoundException`, `InvalidArgumentException`,
    # `ThrottlingException`, or `InternalFailureException`.
    member error_code : ::String, "ErrorCode", required: true

    # A description of the cause of the failure.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class UpdateQueueRecordsVisibilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the queue the records were received from.
    member queue_arn : ::String, "QueueARN", required: true, nonblank: true

    # **Required.**
    # The records whose visibility timeout is changed, identified by their
    # receipt handles, and the new visibility timeout for each.
    member entries : ::Array(AWS::Kinesis::UpdateQueueRecordsVisibilityRequestEntry), "Entries", required: true

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        queue_arn: @queue_arn,
      )
    end
  end

  class UpdateQueueRecordsVisibilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The records whose visibility timeout was changed.
    member successful : ::Array(AWS::Kinesis::UpdateQueueRecordsVisibilityResultEntry), "Successful", required: true

    # **Required.**
    # The records whose visibility timeout was not changed, each with the
    # reason the entry failed.
    member failed : ::Array(AWS::Kinesis::UpdateQueueRecordsVisibilityErrorEntry), "Failed", required: true

    define_shape_methods
  end

  # A record whose visibility timeout is changed, and the new visibility
  # timeout.
  class UpdateQueueRecordsVisibilityRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record, as returned by ReceiveQueueRecords.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    # **Required.**
    # The new duration, in seconds, that the record is in flight and not
    # visible to any consumer instance, measured from when this request is
    # processed. Specify `0` to make the record visible in the queue
    # immediately.
    member visibility_timeout_seconds : ::Int32, "VisibilityTimeoutSeconds", required: true

    define_shape_methods
  end

  # A record whose visibility timeout was changed.
  class UpdateQueueRecordsVisibilityResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The receipt handle of the record whose visibility timeout was changed.
    member receipt_handle : ::String, "ReceiptHandle", required: true

    define_shape_methods
  end

  class UpdateShardCountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream.
    member stream_name : ::String, "StreamName"

    # **Required.**
    # The new number of shards. This value has the following default limits.
    # By default, you cannot do the following:
    #
    # - Set this value to more than double your current shard count for a
    #   stream.
    # - Set this value below half your current shard count for a stream.
    # - Set this value to more than 10000 shards in a stream (the default
    #   limit for shard count per stream is 10000 per account per region),
    #   unless you request a limit increase.
    # - Scale a stream with more than 10000 shards down unless you set this
    #   value to less than 10000 shards.
    member target_shard_count : ::Int32, "TargetShardCount", required: true

    # **Required.**
    # The scaling type. Uniform scaling creates shards of equal size.
    member scaling_type : (AWS::Kinesis::ScalingType | ::String), "ScalingType", converter: AWS::Kinesis::Converters::ScalingType, required: true

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  class UpdateShardCountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stream.
    member stream_name : ::String, "StreamName"

    # The current number of shards.
    member current_shard_count : ::Int32, "CurrentShardCount"

    # The updated number of shards.
    member target_shard_count : ::Int32, "TargetShardCount"

    # The ARN of the stream.
    member stream_arn : ::String, "StreamARN"

    define_shape_methods
  end

  class UpdateStreamModeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the data stream whose capacity mode you want to
    # update.
    member stream_arn : ::String, "StreamARN", required: true, nonblank: true

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    # **Required.**
    # Specifies the capacity mode to which you want to set your data stream.
    # Currently, in Kinesis Data Streams, you can choose between an
    # **on-demand** capacity mode and a **provisioned** capacity mode for
    # your data streams.
    member stream_mode_details : AWS::Kinesis::StreamModeDetails, "StreamModeDetails", required: true

    # The target warm throughput in MB/s that the stream should be scaled to
    # handle. This represents the throughput capacity that will be
    # immediately available for write operations. This field is only valid
    # when the stream mode is being updated to on-demand.
    member warm_throughput_mi_bps : ::Int32, "WarmThroughputMiBps"

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  class UpdateStreamRecordDistributionStrategyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the stream to update.
    member stream_arn : ::String, "StreamARN", required: true, nonblank: true

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    # **Required.**
    # The record distribution strategy to apply to the stream. Specify one
    # of the following values:
    #
    # - `AUTO` – Amazon Kinesis Data Streams distributes records evenly
    #   across shards and ignores any partition key and `ExplicitHashKey`
    #   that producers supply.
    # - `USER_PARTITION_KEY` – Producers must supply a partition key,
    #   which Amazon Kinesis Data Streams uses to determine shard placement.
    #   This is the default.
    member record_distribution_strategy : (AWS::Kinesis::RecordDistributionStrategy | ::String), "RecordDistributionStrategy", converter: AWS::Kinesis::Converters::RecordDistributionStrategy, required: true

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  class UpdateStreamWarmThroughputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the stream to be updated.
    member stream_arn : ::String, "StreamARN"

    # The name of the stream to be updated.
    member stream_name : ::String, "StreamName"

    # Not Implemented. Reserved for future use.
    member stream_id : ::String, "StreamId"

    # **Required.**
    # The target warm throughput in MB/s that the stream should be scaled to
    # handle. This represents the throughput capacity that will be
    # immediately available for write operations.
    member warm_throughput_mi_bps : ::Int32, "WarmThroughputMiBps", required: true

    define_shape_methods

    def context_params : ::AWS::Kinesis::Client::EndpointParams
      ::AWS::Kinesis::Client::EndpointParams.new(
        stream_arn: @stream_arn,
        stream_id: @stream_id,
      )
    end
  end

  class UpdateStreamWarmThroughputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the stream that was updated.
    member stream_arn : ::String, "StreamARN"

    # The name of the stream that was updated.
    member stream_name : ::String, "StreamName"

    # Specifies the updated warm throughput configuration for your data
    # stream.
    member warm_throughput : AWS::Kinesis::WarmThroughputObject, "WarmThroughput"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed validation. For example, a parameter value is not
  # valid, a combination of parameters is not supported, or the operation is
  # not supported for the stream's capacity mode. The error message
  # describes the specific reason.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Represents the warm throughput configuration on the stream. This is only
  # present for On-Demand Kinesis Data Streams in accounts that have
  # `MinimumThroughputBillingCommitment` enabled.
  class WarmThroughputObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The target warm throughput value on the stream. This indicates that
    # the stream is currently scaling towards this target value.
    member target_mi_bps : ::Int32, "TargetMiBps"

    # The current warm throughput value on the stream. This is the write
    # throughput in MiBps that the stream is currently scaled to handle.
    member current_mi_bps : ::Int32, "CurrentMiBps"

    define_shape_methods
  end
end
