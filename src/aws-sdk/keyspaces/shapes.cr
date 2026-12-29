require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Keyspaces
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # You don't have the required permissions to perform this operation.
    # Verify your IAM permissions and try again.
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient access permissions to perform this action.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  # Amazon Keyspaces supports the `target tracking` auto scaling policy.
  # With this policy, Amazon Keyspaces auto scaling ensures that the table's
  # ratio of consumed to provisioned capacity stays at or near the target
  # value that you specify. You define the target value as a percentage
  # between 20 and 90.
  class AutoScalingPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Auto scaling scales up capacity automatically when traffic exceeds
    # this target utilization rate, and then back down when it falls below
    # the target. A `double` between 20 and 90.
    member target_tracking_scaling_policy_configuration : AWS::Keyspaces::TargetTrackingScalingPolicyConfiguration, "targetTrackingScalingPolicyConfiguration"

    define_shape_methods
  end

  # The optional auto scaling settings for a table with provisioned
  # throughput capacity.
  #
  # To turn on auto scaling for a table in `throughputMode:PROVISIONED`, you
  # must specify the following parameters.
  #
  # Configure the minimum and maximum capacity units. The auto scaling
  # policy ensures that capacity never goes below the minimum or above the
  # maximum range.
  #
  # - `minimumUnits`: The minimum level of throughput the table should
  #   always be ready to support. The value must be between 1 and the max
  #   throughput per second quota for your account (40,000 by default).
  # - `maximumUnits`: The maximum level of throughput the table should
  #   always be ready to support. The value must be between 1 and the max
  #   throughput per second quota for your account (40,000 by default).
  # - `scalingPolicy`: Amazon Keyspaces supports the `target tracking`
  #   scaling policy. The auto scaling target is the provisioned capacity of
  #   the table. `targetTrackingScalingPolicyConfiguration`: To define the
  #   target tracking policy, you must define the target value.
  #   `targetValue`: The target utilization rate of the table. Amazon
  #   Keyspaces auto scaling ensures that the ratio of consumed capacity to
  #   provisioned capacity stays at or near this value. You define
  #   `targetValue` as a percentage. A `double` between 20 and 90.
  #   (Required)
  # - `disableScaleIn`: A `boolean` that specifies if `scale-in` is disabled
  #   or enabled for the table. This parameter is disabled by default. To
  #   turn on `scale-in`, set the `boolean` value to `FALSE`. This means
  #   that capacity for a table can be automatically scaled down on your
  #   behalf. (Optional)
  # - `scaleInCooldown`: A cooldown period in seconds between scaling
  #   activities that lets the table stabilize before another scale in
  #   activity starts. If no value is provided, the default is 0. (Optional)
  # - `scaleOutCooldown`: A cooldown period in seconds between scaling
  #   activities that lets the table stabilize before another scale out
  #   activity starts. If no value is provided, the default is 0. (Optional)
  #
  # For more information, see [Managing throughput capacity automatically
  # with Amazon Keyspaces auto
  # scaling](https://docs.aws.amazon.com/keyspaces/latest/devguide/autoscaling.html)
  # in the *Amazon Keyspaces Developer Guide*.
  class AutoScalingSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # This optional parameter enables auto scaling for the table if set to
    # `false`.
    member auto_scaling_disabled : ::Bool, "autoScalingDisabled", default: false

    # The minimum level of throughput the table should always be ready to
    # support. The value must be between 1 and the max throughput per second
    # quota for your account (40,000 by default).
    member minimum_units : ::Int64, "minimumUnits"

    # Manage costs by specifying the maximum amount of throughput to
    # provision. The value must be between 1 and the max throughput per
    # second quota for your account (40,000 by default).
    member maximum_units : ::Int64, "maximumUnits"

    # Amazon Keyspaces supports the `target tracking` auto scaling policy.
    # With this policy, Amazon Keyspaces auto scaling ensures that the
    # table's ratio of consumed to provisioned capacity stays at or near the
    # target value that you specify. You define the target value as a
    # percentage between 20 and 90.
    member scaling_policy : AWS::Keyspaces::AutoScalingPolicy, "scalingPolicy"

    define_shape_methods
  end

  # The optional auto scaling capacity settings for a table in provisioned
  # capacity mode.
  class AutoScalingSpecification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The auto scaling settings for the table's write capacity.
    member write_capacity_auto_scaling : AWS::Keyspaces::AutoScalingSettings, "writeCapacityAutoScaling"

    # The auto scaling settings for the table's read capacity.
    member read_capacity_auto_scaling : AWS::Keyspaces::AutoScalingSettings, "readCapacityAutoScaling"

    define_shape_methods
  end

  # Amazon Keyspaces has two read/write capacity modes for processing reads
  # and writes on your tables:
  #
  # - On-demand (default)
  # - Provisioned
  #
  # The read/write capacity mode that you choose controls how you are
  # charged for read and write throughput and how table throughput capacity
  # is managed.
  #
  # For more information, see [Read/write capacity
  # modes](https://docs.aws.amazon.com/keyspaces/latest/devguide/ReadWriteCapacityMode.html)
  # in the *Amazon Keyspaces Developer Guide*.
  class CapacitySpecification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The read/write throughput capacity mode for a table. The options are:
    #
    # - `throughputMode:PAY_PER_REQUEST` and
    # - `throughputMode:PROVISIONED` - Provisioned capacity mode requires
    #   `readCapacityUnits` and `writeCapacityUnits` as input.
    #
    # The default is `throughput_mode:PAY_PER_REQUEST`.
    #
    # For more information, see [Read/write capacity
    # modes](https://docs.aws.amazon.com/keyspaces/latest/devguide/ReadWriteCapacityMode.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member throughput_mode : (AWS::Keyspaces::ThroughputMode | ::String), "throughputMode", converter: AWS::Keyspaces::Converters::ThroughputMode, required: true

    # The throughput capacity specified for `read` operations defined in
    # `read capacity units` `(RCUs)`.
    member read_capacity_units : ::Int64, "readCapacityUnits"

    # The throughput capacity specified for `write` operations defined in
    # `write capacity units` `(WCUs)`.
    member write_capacity_units : ::Int64, "writeCapacityUnits"

    define_shape_methods
  end

  # The read/write throughput capacity mode for a table. The options are:
  #
  # - `throughputMode:PAY_PER_REQUEST` and
  # - `throughputMode:PROVISIONED`.
  #
  # For more information, see [Read/write capacity
  # modes](https://docs.aws.amazon.com/keyspaces/latest/devguide/ReadWriteCapacityMode.html)
  # in the *Amazon Keyspaces Developer Guide*.
  class CapacitySpecificationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The read/write throughput capacity mode for a table. The options are:
    #
    # - `throughputMode:PAY_PER_REQUEST` and
    # - `throughputMode:PROVISIONED` - Provisioned capacity mode requires
    #   `readCapacityUnits` and `writeCapacityUnits` as input.
    #
    # The default is `throughput_mode:PAY_PER_REQUEST`.
    #
    # For more information, see [Read/write capacity
    # modes](https://docs.aws.amazon.com/keyspaces/latest/devguide/ReadWriteCapacityMode.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member throughput_mode : (AWS::Keyspaces::ThroughputMode | ::String), "throughputMode", converter: AWS::Keyspaces::Converters::ThroughputMode, required: true

    # The throughput capacity specified for `read` operations defined in
    # `read capacity units` `(RCUs)`.
    member read_capacity_units : ::Int64, "readCapacityUnits"

    # The throughput capacity specified for `write` operations defined in
    # `write capacity units` `(WCUs)`.
    member write_capacity_units : ::Int64, "writeCapacityUnits"

    # The timestamp of the last operation that changed the provisioned
    # throughput capacity of a table.
    member last_update_to_pay_per_request_timestamp : ::Time, "lastUpdateToPayPerRequestTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Keyspaces::CdcPropagateTags, CdcPropagateTags,
    {Table, "TABLE", ""},
    {None, "NONE", ""},
  )

  # The settings for the CDC stream of a table. For more information about
  # CDC streams, see [Working with change data capture (CDC) streams in
  # Amazon
  # Keyspaces](https://docs.aws.amazon.com/keyspaces/latest/devguide/cdc.html)
  # in the *Amazon Keyspaces Developer Guide*.
  class CdcSpecification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The status of the CDC stream. You can enable or disable a stream for a
    # table.
    member status : (AWS::Keyspaces::CdcStatus | ::String), "status", converter: AWS::Keyspaces::Converters::CdcStatus, required: true

    # The view type specifies the changes Amazon Keyspaces records for each
    # changed row in the stream. After you create the stream, you can't make
    # changes to this selection.
    #
    # The options are:
    #
    # - `NEW_AND_OLD_IMAGES` - both versions of the row, before and after
    #   the change. This is the default.
    # - `NEW_IMAGE` - the version of the row after the change.
    # - `OLD_IMAGE` - the version of the row before the change.
    # - `KEYS_ONLY` - the partition and clustering keys of the row that was
    #   changed.
    member view_type : (AWS::Keyspaces::ViewType | ::String), "viewType", converter: AWS::Keyspaces::Converters::ViewType

    # The tags (key-value pairs) that you want to apply to the stream.
    member tags : ::Array(AWS::Keyspaces::Tag), "tags"

    # Specifies that the stream inherits the tags from the table.
    member propagate_tags : (AWS::Keyspaces::CdcPropagateTags | ::String), "propagateTags", converter: AWS::Keyspaces::Converters::CdcPropagateTags

    define_shape_methods
  end

  # The settings of the CDC stream of the table. For more information about
  # CDC streams, see [Working with change data capture (CDC) streams in
  # Amazon
  # Keyspaces](https://docs.aws.amazon.com/keyspaces/latest/devguide/cdc.html)
  # in the *Amazon Keyspaces Developer Guide*.
  class CdcSpecificationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The status of the CDC stream. Specifies if the table has a CDC stream.
    member status : (AWS::Keyspaces::CdcStatus | ::String), "status", converter: AWS::Keyspaces::Converters::CdcStatus, required: true

    # The view type specifies the changes Amazon Keyspaces records for each
    # changed row in the stream. This setting can't be changed, after the
    # stream has been created.
    #
    # The options are:
    #
    # - `NEW_AND_OLD_IMAGES` - both versions of the row, before and after
    #   the change. This is the default.
    # - `NEW_IMAGE` - the version of the row after the change.
    # - `OLD_IMAGE` - the version of the row before the change.
    # - `KEYS_ONLY` - the partition and clustering keys of the row that was
    #   changed.
    member view_type : (AWS::Keyspaces::ViewType | ::String), "viewType", converter: AWS::Keyspaces::Converters::ViewType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Keyspaces::CdcStatus, CdcStatus,
    {Enabled, "ENABLED", ""},
    {Enabling, "ENABLING", ""},
    {Disabled, "DISABLED", ""},
    {Disabling, "DISABLING", ""},
  )

  # The client-side timestamp setting of the table.
  #
  # For more information, see [How it works: Amazon Keyspaces client-side
  # timestamps](https://docs.aws.amazon.com/keyspaces/latest/devguide/client-side-timestamps-how-it-works.html)
  # in the *Amazon Keyspaces Developer Guide*.
  class ClientSideTimestamps
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Shows how to enable client-side timestamps settings for the specified
    # table.
    member status : (AWS::Keyspaces::ClientSideTimestampsStatus | ::String), "status", converter: AWS::Keyspaces::Converters::ClientSideTimestampsStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Keyspaces::ClientSideTimestampsStatus, ClientSideTimestampsStatus,
    {Enabled, "ENABLED", ""},
  )

  # The optional clustering column portion of your primary key determines
  # how the data is clustered and sorted within each partition.
  class ClusteringKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name(s) of the clustering column(s).
    member name : ::String, "name", required: true

    # **Required.**
    # Sets the ascendant (`ASC`) or descendant (`DESC`) order modifier.
    member order_by : (AWS::Keyspaces::SortOrder | ::String), "orderBy", converter: AWS::Keyspaces::Converters::SortOrder, required: true

    define_shape_methods
  end

  # The names and data types of regular columns.
  class ColumnDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the column.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the column. For a list of available data types, see
    # [Data
    # types](https://docs.aws.amazon.com/keyspaces/latest/devguide/cql.elements.html#cql.data-types)
    # in the *Amazon Keyspaces Developer Guide*.
    member type_ : ::String, "type", required: true

    define_shape_methods
  end

  # An optional comment that describes the table.
  class Comment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An optional description of the table.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The requested operation conflicts with the current state of the
    # resource or another concurrent operation.
    member message : ::String, "message"

    define_shape_methods
  end

  # Amazon Keyspaces couldn't complete the requested action. This error may
  # occur if you try to perform an action and the same or a different action
  # is already in progress, or if you try to create a resource that already
  # exists.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  class CreateKeyspaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace to be created.
    member keyspace_name : ::String, "keyspaceName", required: true

    # A list of key-value pair tags to be attached to the keyspace.
    #
    # For more information, see [Adding tags and labels to Amazon Keyspaces
    # resources](https://docs.aws.amazon.com/keyspaces/latest/devguide/tagging-keyspaces.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member tags : ::Array(AWS::Keyspaces::Tag), "tags"

    # The replication specification of the keyspace includes:
    #
    # - `replicationStrategy` - the required value is `SINGLE_REGION` or
    #   `MULTI_REGION`.
    # - `regionList` - if the `replicationStrategy` is `MULTI_REGION`, the
    #   `regionList` requires the current Region and at least one additional
    #   Amazon Web Services Region where the keyspace is going to be
    #   replicated in.
    member replication_specification : AWS::Keyspaces::ReplicationSpecification, "replicationSpecification"

    define_shape_methods
  end

  class CreateKeyspaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the keyspace in the format of an Amazon
    # Resource Name (ARN).
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class CreateTableRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace that the table is going to be created in.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The name of the table.
    member table_name : ::String, "tableName", required: true

    # **Required.**
    # The `schemaDefinition` consists of the following parameters.
    #
    # For each column to be created:
    #
    # - `name` - The name of the column.
    # - `type` - An Amazon Keyspaces data type. For more information, see
    #   [Data
    #   types](https://docs.aws.amazon.com/keyspaces/latest/devguide/cql.elements.html#cql.data-types)
    #   in the *Amazon Keyspaces Developer Guide*.
    #
    # The primary key of the table consists of the following columns:
    #
    # - `partitionKeys` - The partition key can be a single column, or it
    #   can be a compound value composed of two or more columns. The
    #   partition key portion of the primary key is required and determines
    #   how Amazon Keyspaces stores your data.
    # - `name` - The name of each partition key column.
    # - `clusteringKeys` - The optional clustering column portion of your
    #   primary key determines how the data is clustered and sorted within
    #   each partition.
    # - `name` - The name of the clustering column.
    # - `orderBy` - Sets the ascendant (`ASC`) or descendant (`DESC`) order
    #   modifier. To define a column as static use `staticColumns` - Static
    #   columns store values that are shared by all rows in the same
    #   partition:
    # - `name` - The name of the column.
    # - `type` - An Amazon Keyspaces data type.
    member schema_definition : AWS::Keyspaces::SchemaDefinition, "schemaDefinition", required: true

    # This parameter allows to enter a description of the table.
    member comment : AWS::Keyspaces::Comment, "comment"

    # Specifies the read/write throughput capacity mode for the table. The
    # options are:
    #
    # - `throughputMode:PAY_PER_REQUEST` and
    # - `throughputMode:PROVISIONED` - Provisioned capacity mode requires
    #   `readCapacityUnits` and `writeCapacityUnits` as input.
    #
    # The default is `throughput_mode:PAY_PER_REQUEST`.
    #
    # For more information, see [Read/write capacity
    # modes](https://docs.aws.amazon.com/keyspaces/latest/devguide/ReadWriteCapacityMode.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member capacity_specification : AWS::Keyspaces::CapacitySpecification, "capacitySpecification"

    # Specifies how the encryption key for encryption at rest is managed for
    # the table. You can choose one of the following KMS key (KMS key):
    #
    # - `type:AWS_OWNED_KMS_KEY` - This key is owned by Amazon Keyspaces.
    # - `type:CUSTOMER_MANAGED_KMS_KEY` - This key is stored in your account
    #   and is created, owned, and managed by you. This option requires the
    #   `kms_key_identifier` of the KMS key in Amazon Resource Name (ARN)
    #   format as input.
    #
    # The default is `type:AWS_OWNED_KMS_KEY`.
    #
    # For more information, see [Encryption at
    # rest](https://docs.aws.amazon.com/keyspaces/latest/devguide/EncryptionAtRest.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member encryption_specification : AWS::Keyspaces::EncryptionSpecification, "encryptionSpecification"

    # Specifies if `pointInTimeRecovery` is enabled or disabled for the
    # table. The options are:
    #
    # - `status=ENABLED`
    # - `status=DISABLED`
    #
    # If it's not specified, the default is `status=DISABLED`.
    #
    # For more information, see [Point-in-time
    # recovery](https://docs.aws.amazon.com/keyspaces/latest/devguide/PointInTimeRecovery.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member point_in_time_recovery : AWS::Keyspaces::PointInTimeRecovery, "pointInTimeRecovery"

    # Enables Time to Live custom settings for the table. The options are:
    #
    # - `status:enabled`
    # - `status:disabled`
    #
    # The default is `status:disabled`. After `ttl` is enabled, you can't
    # disable it for the table.
    #
    # For more information, see [Expiring data by using Amazon Keyspaces
    # Time to Live
    # (TTL)](https://docs.aws.amazon.com/keyspaces/latest/devguide/TTL.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member ttl : AWS::Keyspaces::TimeToLive, "ttl"

    # The default Time to Live setting in seconds for the table.
    #
    # For more information, see [Setting the default TTL value for a
    # table](https://docs.aws.amazon.com/keyspaces/latest/devguide/TTL-how-it-works.html#ttl-howitworks_default_ttl)
    # in the *Amazon Keyspaces Developer Guide*.
    member default_time_to_live : ::Int32, "defaultTimeToLive"

    # A list of key-value pair tags to be attached to the resource.
    #
    # For more information, see [Adding tags and labels to Amazon Keyspaces
    # resources](https://docs.aws.amazon.com/keyspaces/latest/devguide/tagging-keyspaces.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member tags : ::Array(AWS::Keyspaces::Tag), "tags"

    # Enables client-side timestamps for the table. By default, the setting
    # is disabled. You can enable client-side timestamps with the following
    # option:
    #
    # - `status: "enabled"`
    #
    # Once client-side timestamps are enabled for a table, this setting
    # cannot be disabled.
    member client_side_timestamps : AWS::Keyspaces::ClientSideTimestamps, "clientSideTimestamps"

    # The optional auto scaling settings for a table in provisioned capacity
    # mode. Specifies if the service can manage throughput capacity
    # automatically on your behalf.
    #
    # Auto scaling helps you provision throughput capacity for variable
    # workloads efficiently by increasing and decreasing your table's read
    # and write capacity automatically in response to application traffic.
    # For more information, see [Managing throughput capacity automatically
    # with Amazon Keyspaces auto
    # scaling](https://docs.aws.amazon.com/keyspaces/latest/devguide/autoscaling.html)
    # in the *Amazon Keyspaces Developer Guide*.
    #
    # By default, auto scaling is disabled for a table.
    member auto_scaling_specification : AWS::Keyspaces::AutoScalingSpecification, "autoScalingSpecification"

    # The optional Amazon Web Services Region specific settings of a
    # multi-Region table. These settings overwrite the general settings of
    # the table for the specified Region.
    #
    # For a multi-Region table in provisioned capacity mode, you can
    # configure the table's read capacity differently for each Region's
    # replica. The write capacity, however, remains synchronized between all
    # replicas to ensure that there's enough capacity to replicate writes
    # across all Regions. To define the read capacity for a table replica in
    # a specific Region, you can do so by configuring the following
    # parameters.
    #
    # - `region`: The Region where these settings are applied. (Required)
    # - `readCapacityUnits`: The provisioned read capacity units. (Optional)
    # - `readCapacityAutoScaling`: The read capacity auto scaling settings
    #   for the table. (Optional)
    member replica_specifications : ::Array(AWS::Keyspaces::ReplicaSpecification), "replicaSpecifications"

    # The CDC stream settings of the table.
    member cdc_specification : AWS::Keyspaces::CdcSpecification, "cdcSpecification"

    # Specifies the warm throughput settings for the table. Pre-warming a
    # table helps you avoid capacity exceeded exceptions by pre-provisioning
    # read and write capacity units to reduce cold start latency when your
    # table receives traffic.
    #
    # For more information about pre-warming in Amazon Keyspaces, see
    # [Pre-warm a table in Amazon
    # Keyspaces](https://docs.aws.amazon.com/keyspaces/latest/devguide/warm-throughput.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member warm_throughput_specification : AWS::Keyspaces::WarmThroughputSpecification, "warmThroughputSpecification"

    define_shape_methods
  end

  class CreateTableResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the table in the format of an Amazon Resource
    # Name (ARN).
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class CreateTypeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The name of the user-defined type.
    #
    # UDT names must contain 48 characters or less, must begin with an
    # alphabetic character, and can only contain alpha-numeric characters
    # and underscores. Amazon Keyspaces converts upper case characters
    # automatically into lower case characters.
    #
    # Alternatively, you can declare a UDT name in double quotes. When
    # declaring a UDT name inside double quotes, Amazon Keyspaces preserves
    # upper casing and allows special characters.
    #
    # You can also use double quotes as part of the name when you create the
    # UDT, but you must escape each double quote character with an
    # additional double quote character.
    member type_name : ::String, "typeName", required: true

    # **Required.**
    # The field definitions, consisting of names and types, that define this
    # type.
    member field_definitions : ::Array(AWS::Keyspaces::FieldDefinition), "fieldDefinitions", required: true

    define_shape_methods
  end

  class CreateTypeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the keyspace that contains the new type in
    # the format of an Amazon Resource Name (ARN).
    member keyspace_arn : ::String, "keyspaceArn", required: true

    # **Required.**
    # The formatted name of the user-defined type that was created. Note
    # that Amazon Keyspaces requires the formatted name of the type for
    # other operations, for example `GetType`.
    member type_name : ::String, "typeName", required: true

    define_shape_methods
  end

  class DeleteKeyspaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace to be deleted.
    member keyspace_name : ::String, "keyspaceName", required: true

    define_shape_methods
  end

  class DeleteKeyspaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteTableRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace of the to be deleted table.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The name of the table to be deleted.
    member table_name : ::String, "tableName", required: true

    define_shape_methods
  end

  class DeleteTableResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteTypeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace of the to be deleted type.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The name of the type to be deleted.
    member type_name : ::String, "typeName", required: true

    define_shape_methods
  end

  class DeleteTypeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the keyspace from which the type was deleted
    # in the format of an Amazon Resource Name (ARN).
    member keyspace_arn : ::String, "keyspaceArn", required: true

    # **Required.**
    # The name of the type that was deleted.
    member type_name : ::String, "typeName", required: true

    define_shape_methods
  end

  # Amazon Keyspaces encrypts and decrypts the table data at rest
  # transparently and integrates with Key Management Service for storing and
  # managing the encryption key. You can choose one of the following KMS
  # keys (KMS keys):
  #
  # - Amazon Web Services owned key - This is the default encryption type.
  #   The key is owned by Amazon Keyspaces (no additional charge).
  # - Customer managed key - This key is stored in your account and is
  #   created, owned, and managed by you. You have full control over the
  #   customer managed key (KMS charges apply).
  #
  # For more information about encryption at rest in Amazon Keyspaces, see
  # [Encryption at
  # rest](https://docs.aws.amazon.com/keyspaces/latest/devguide/EncryptionAtRest.html)
  # in the *Amazon Keyspaces Developer Guide*.
  #
  # For more information about KMS, see [KMS management service
  # concepts](https://docs.aws.amazon.com/keyspaces/latest/devguide/EncryptionAtRest.html)
  # in the *Key Management Service Developer Guide*.
  class EncryptionSpecification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The encryption option specified for the table. You can choose one of
    # the following KMS keys (KMS keys):
    #
    # - `type:AWS_OWNED_KMS_KEY` - This key is owned by Amazon Keyspaces.
    # - `type:CUSTOMER_MANAGED_KMS_KEY` - This key is stored in your account
    #   and is created, owned, and managed by you. This option requires the
    #   `kms_key_identifier` of the KMS key in Amazon Resource Name (ARN)
    #   format as input.
    #
    # The default is `type:AWS_OWNED_KMS_KEY`.
    #
    # For more information, see [Encryption at
    # rest](https://docs.aws.amazon.com/keyspaces/latest/devguide/EncryptionAtRest.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member type_ : (AWS::Keyspaces::EncryptionType | ::String), "type", converter: AWS::Keyspaces::Converters::EncryptionType, required: true

    # The Amazon Resource Name (ARN) of the customer managed KMS key, for
    # example `kms_key_identifier:ARN`.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Keyspaces::EncryptionType, EncryptionType,
    {CustomerManagedKmsKey, "CUSTOMER_MANAGED_KMS_KEY", ""},
    {AwsOwnedKmsKey, "AWS_OWNED_KMS_KEY", ""},
  )

  # A field definition consists out of a name and a type.
  class FieldDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier.
    member name : ::String, "name", required: true

    # **Required.**
    # Any supported Cassandra data type, including collections and other
    # user-defined types that are contained in the same keyspace.
    #
    # For more information, see [Cassandra data type
    # support](https://docs.aws.amazon.com/keyspaces/latest/devguide/cassandra-apis.html#cassandra-data-type)
    # in the *Amazon Keyspaces Developer Guide*.
    member type_ : ::String, "type", required: true

    define_shape_methods
  end

  class GetKeyspaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace.
    member keyspace_name : ::String, "keyspaceName", required: true

    define_shape_methods
  end

  class GetKeyspaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # Returns the ARN of the keyspace.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # Returns the replication strategy of the keyspace. The options are
    # `SINGLE_REGION` or `MULTI_REGION`.
    member replication_strategy : (AWS::Keyspaces::Rs | ::String), "replicationStrategy", converter: AWS::Keyspaces::Converters::Rs, required: true

    # If the `replicationStrategy` of the keyspace is `MULTI_REGION`, a list
    # of replication Regions is returned.
    member replication_regions : ::Array(::String), "replicationRegions"

    # A list of all Regions the keyspace is replicated in after the update
    # keyspace operation and their status.
    member replication_group_statuses : ::Array(AWS::Keyspaces::ReplicationGroupStatus), "replicationGroupStatuses"

    define_shape_methods
  end

  class GetTableAutoScalingSettingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The name of the table.
    member table_name : ::String, "tableName", required: true

    define_shape_methods
  end

  class GetTableAutoScalingSettingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The name of the table.
    member table_name : ::String, "tableName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the table.
    member resource_arn : ::String, "resourceArn", required: true

    # The auto scaling settings of the table.
    member auto_scaling_specification : AWS::Keyspaces::AutoScalingSpecification, "autoScalingSpecification"

    # The Amazon Web Services Region specific settings of a multi-Region
    # table. Returns the settings for all Regions the table is replicated
    # in.
    member replica_specifications : ::Array(AWS::Keyspaces::ReplicaAutoScalingSpecification), "replicaSpecifications"

    define_shape_methods
  end

  class GetTableRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace that the table is stored in.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The name of the table.
    member table_name : ::String, "tableName", required: true

    define_shape_methods
  end

  class GetTableResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace that the specified table is stored in.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The name of the specified table.
    member table_name : ::String, "tableName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the specified table.
    member resource_arn : ::String, "resourceArn", required: true

    # The creation timestamp of the specified table.
    member creation_timestamp : ::Time, "creationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the specified table.
    member status : (AWS::Keyspaces::TableStatus | ::String), "status", converter: AWS::Keyspaces::Converters::TableStatus

    # The schema definition of the specified table.
    member schema_definition : AWS::Keyspaces::SchemaDefinition, "schemaDefinition"

    # The read/write throughput capacity mode for a table. The options are:
    #
    # - `throughputMode:PAY_PER_REQUEST`
    # - `throughputMode:PROVISIONED`
    member capacity_specification : AWS::Keyspaces::CapacitySpecificationSummary, "capacitySpecification"

    # The encryption settings of the specified table.
    member encryption_specification : AWS::Keyspaces::EncryptionSpecification, "encryptionSpecification"

    # The point-in-time recovery status of the specified table.
    member point_in_time_recovery : AWS::Keyspaces::PointInTimeRecoverySummary, "pointInTimeRecovery"

    # The custom Time to Live settings of the specified table.
    member ttl : AWS::Keyspaces::TimeToLive, "ttl"

    # The default Time to Live settings in seconds of the specified table.
    member default_time_to_live : ::Int32, "defaultTimeToLive"

    # The the description of the specified table.
    member comment : AWS::Keyspaces::Comment, "comment"

    # The client-side timestamps setting of the table.
    member client_side_timestamps : AWS::Keyspaces::ClientSideTimestamps, "clientSideTimestamps"

    # Returns the Amazon Web Services Region specific settings of all
    # Regions a multi-Region table is replicated in.
    member replica_specifications : ::Array(AWS::Keyspaces::ReplicaSpecificationSummary), "replicaSpecifications"

    # The Amazon Resource Name (ARN) of the stream.
    member latest_stream_arn : ::String, "latestStreamArn"

    # The CDC stream settings of the table.
    member cdc_specification : AWS::Keyspaces::CdcSpecificationSummary, "cdcSpecification"

    # The warm throughput settings for the table, including the current
    # status and configured read and write capacity units.
    member warm_throughput_specification : AWS::Keyspaces::WarmThroughputSpecificationSummary, "warmThroughputSpecification"

    define_shape_methods
  end

  class GetTypeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace that contains this type.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The formatted name of the type. For example, if the name of the type
    # was created without double quotes, Amazon Keyspaces saved the name in
    # lower-case characters. If the name was created in double quotes, you
    # must use double quotes to specify the type name.
    member type_name : ::String, "typeName", required: true

    define_shape_methods
  end

  class GetTypeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace that contains this type.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The name of the type.
    member type_name : ::String, "typeName", required: true

    # **Required.**
    # The unique identifier of the keyspace that contains this type in the
    # format of an Amazon Resource Name (ARN).
    member keyspace_arn : ::String, "keyspaceArn", required: true

    # The names and types that define this type.
    member field_definitions : ::Array(AWS::Keyspaces::FieldDefinition), "fieldDefinitions"

    # The timestamp that shows when this type was last modified.
    member last_modified_timestamp : ::Time, "lastModifiedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The status of this type.
    member status : (AWS::Keyspaces::TypeStatus | ::String), "status", converter: AWS::Keyspaces::Converters::TypeStatus

    # The tables that use this type.
    member direct_referring_tables : ::Array(::String), "directReferringTables"

    # The types that use this type.
    member direct_parent_types : ::Array(::String), "directParentTypes"

    # The level of nesting implemented for this type.
    member max_nesting_depth : ::Int32, "maxNestingDepth", default: 0

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An internal service error occurred. Retry your request. If the problem
    # persists, contact Amazon Web Services Support.
    member message : ::String, "message"

    define_shape_methods
  end

  # Amazon Keyspaces was unable to fully process this request because of an
  # internal server error.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Keyspaces::KeyspaceStatus, KeyspaceStatus,
    {Active, "ACTIVE", ""},
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
  )

  # Represents the properties of a keyspace.
  class KeyspaceSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The unique identifier of the keyspace in the format of an Amazon
    # Resource Name (ARN).
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # This property specifies if a keyspace is a single Region keyspace or a
    # multi-Region keyspace. The available values are `SINGLE_REGION` or
    # `MULTI_REGION`.
    member replication_strategy : (AWS::Keyspaces::Rs | ::String), "replicationStrategy", converter: AWS::Keyspaces::Converters::Rs, required: true

    # If the `replicationStrategy` of the keyspace is `MULTI_REGION`, a list
    # of replication Regions is returned.
    member replication_regions : ::Array(::String), "replicationRegions"

    define_shape_methods
  end

  class ListKeyspacesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The pagination token. To resume pagination, provide the `NextToken`
    # value as argument of a subsequent API invocation.
    member next_token : ::String, "nextToken"

    # The total number of keyspaces to return in the output. If the total
    # number of keyspaces available is more than the value specified, a
    # `NextToken` is provided in the output. To resume pagination, provide
    # the `NextToken` value as an argument of a subsequent API invocation.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListKeyspacesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of keyspaces.
    member keyspaces : ::Array(AWS::Keyspaces::KeyspaceSummary), "keyspaces", required: true

    # A token to specify where to start paginating. This is the `NextToken`
    # from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTablesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace.
    member keyspace_name : ::String, "keyspaceName", required: true

    # The pagination token. To resume pagination, provide the `NextToken`
    # value as an argument of a subsequent API invocation.
    member next_token : ::String, "nextToken"

    # The total number of tables to return in the output. If the total
    # number of tables available is more than the value specified, a
    # `NextToken` is provided in the output. To resume pagination, provide
    # the `NextToken` value as an argument of a subsequent API invocation.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListTablesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A token to specify where to start paginating. This is the `NextToken`
    # from a previously truncated response.
    member next_token : ::String, "nextToken"

    # A list of tables.
    member tables : ::Array(AWS::Keyspaces::TableSummary), "tables"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Keyspaces resource.
    member resource_arn : ::String, "resourceArn", required: true

    # The pagination token. To resume pagination, provide the `NextToken`
    # value as argument of a subsequent API invocation.
    member next_token : ::String, "nextToken"

    # The total number of tags to return in the output. If the total number
    # of tags available is more than the value specified, a `NextToken` is
    # provided in the output. To resume pagination, provide the `NextToken`
    # value as an argument of a subsequent API invocation.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A token to specify where to start paginating. This is the `NextToken`
    # from a previously truncated response.
    member next_token : ::String, "nextToken"

    # A list of tags.
    member tags : ::Array(AWS::Keyspaces::Tag), "tags"

    define_shape_methods
  end

  class ListTypesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The pagination token. To resume pagination, provide the `NextToken`
    # value as an argument of a subsequent API invocation.
    member next_token : ::String, "nextToken"

    # The total number of types to return in the output. If the total number
    # of types available is more than the value specified, a `NextToken` is
    # provided in the output. To resume pagination, provide the `NextToken`
    # value as an argument of a subsequent API invocation.
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # The name of the keyspace that contains the listed types.
    member keyspace_name : ::String, "keyspaceName", required: true

    define_shape_methods
  end

  class ListTypesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of types contained in the specified keyspace.
    member types : ::Array(::String), "types", required: true

    # The pagination token. To resume pagination, provide the `NextToken`
    # value as an argument of a subsequent API invocation.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The partition key portion of the primary key is required and determines
  # how Amazon Keyspaces stores the data. The partition key can be a single
  # column, or it can be a compound value composed of two or more columns.
  class PartitionKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name(s) of the partition key column(s).
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Point-in-time recovery (PITR) helps protect your Amazon Keyspaces tables
  # from accidental write or delete operations by providing you continuous
  # backups of your table data.
  #
  # For more information, see [Point-in-time
  # recovery](https://docs.aws.amazon.com/keyspaces/latest/devguide/PointInTimeRecovery.html)
  # in the *Amazon Keyspaces Developer Guide*.
  class PointInTimeRecovery
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The options are:
    #
    # - `status=ENABLED`
    # - `status=DISABLED`
    member status : (AWS::Keyspaces::PointInTimeRecoveryStatus | ::String), "status", converter: AWS::Keyspaces::Converters::PointInTimeRecoveryStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Keyspaces::PointInTimeRecoveryStatus, PointInTimeRecoveryStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The point-in-time recovery status of the specified table.
  class PointInTimeRecoverySummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Shows if point-in-time recovery is enabled or disabled for the
    # specified table.
    member status : (AWS::Keyspaces::PointInTimeRecoveryStatus | ::String), "status", converter: AWS::Keyspaces::Converters::PointInTimeRecoveryStatus, required: true

    # Specifies the earliest possible restore point of the table in ISO 8601
    # format.
    member earliest_restorable_timestamp : ::Time, "earliestRestorableTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The auto scaling settings of a multi-Region table in the specified
  # Amazon Web Services Region.
  class ReplicaAutoScalingSpecification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services Region.
    member region : ::String, "region"

    # The auto scaling settings for a multi-Region table in the specified
    # Amazon Web Services Region.
    member auto_scaling_specification : AWS::Keyspaces::AutoScalingSpecification, "autoScalingSpecification"

    define_shape_methods
  end

  # The Amazon Web Services Region specific settings of a multi-Region
  # table.
  #
  # For a multi-Region table, you can configure the table's read capacity
  # differently per Amazon Web Services Region. You can do this by
  # configuring the following parameters.
  #
  # - `region`: The Region where these settings are applied. (Required)
  # - `readCapacityUnits`: The provisioned read capacity units. (Optional)
  # - `readCapacityAutoScaling`: The read capacity auto scaling settings for
  #   the table. (Optional)
  class ReplicaSpecification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services Region.
    member region : ::String, "region", required: true

    # The provisioned read capacity units for the multi-Region table in the
    # specified Amazon Web Services Region.
    member read_capacity_units : ::Int64, "readCapacityUnits"

    # The read capacity auto scaling settings for the multi-Region table in
    # the specified Amazon Web Services Region.
    member read_capacity_auto_scaling : AWS::Keyspaces::AutoScalingSettings, "readCapacityAutoScaling"

    define_shape_methods
  end

  # The Region-specific settings of a multi-Region table in the specified
  # Amazon Web Services Region.
  #
  # If the multi-Region table is using provisioned capacity and has optional
  # auto scaling policies configured, note that the Region specific summary
  # returns both read and write capacity settings. But only Region specific
  # read capacity settings can be configured for a multi-Region table. In a
  # multi-Region table, your write capacity units will be synced across all
  # Amazon Web Services Regions to ensure that there is enough capacity to
  # replicate write events across Regions.
  class ReplicaSpecificationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services Region.
    member region : ::String, "region"

    # The status of the multi-Region table in the specified Amazon Web
    # Services Region.
    member status : (AWS::Keyspaces::TableStatus | ::String), "status", converter: AWS::Keyspaces::Converters::TableStatus

    member capacity_specification : AWS::Keyspaces::CapacitySpecificationSummary, "capacitySpecification"

    # The warm throughput settings for this replica, including the current
    # status and configured read and write capacity units.
    member warm_throughput_specification : AWS::Keyspaces::WarmThroughputSpecificationSummary, "warmThroughputSpecification"

    define_shape_methods
  end

  # This shows the summary status of the keyspace after a new Amazon Web
  # Services Region was added.
  class ReplicationGroupStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Region that was added to the keyspace.
    member region : ::String, "region", required: true

    # **Required.**
    # The status of the keyspace.
    member keyspace_status : (AWS::Keyspaces::KeyspaceStatus | ::String), "keyspaceStatus", converter: AWS::Keyspaces::Converters::KeyspaceStatus, required: true

    # This shows the replication progress of tables in the keyspace. The
    # value is expressed as a percentage of the newly replicated tables with
    # status `Active` compared to the total number of tables in the
    # keyspace.
    member tables_replication_progress : ::String, "tablesReplicationProgress"

    define_shape_methods
  end

  # The replication specification of the keyspace includes:
  #
  # - `regionList` - the Amazon Web Services Regions where the keyspace is
  #   replicated in.
  # - `replicationStrategy` - the required value is `SINGLE_REGION` or
  #   `MULTI_REGION`.
  class ReplicationSpecification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The `replicationStrategy` of a keyspace, the required value is
    # `SINGLE_REGION` or `MULTI_REGION`.
    member replication_strategy : (AWS::Keyspaces::Rs | ::String), "replicationStrategy", converter: AWS::Keyspaces::Converters::Rs, required: true

    # The `regionList` contains the Amazon Web Services Regions where the
    # keyspace is replicated in.
    member region_list : ::Array(::String), "regionList"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The specified resource was not found. Verify the resource identifier
    # and ensure the resource exists and is in an ACTIVE state.
    member message : ::String, "message"

    # The unique identifier in the format of Amazon Resource Name (ARN) for
    # the resource couldn't be found.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  # The operation tried to access a keyspace, table, or type that doesn't
  # exist. The resource might not be specified correctly, or its status
  # might not be `ACTIVE`.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  class RestoreTableRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The keyspace name of the source table.
    member source_keyspace_name : ::String, "sourceKeyspaceName", required: true

    # **Required.**
    # The name of the source table.
    member source_table_name : ::String, "sourceTableName", required: true

    # **Required.**
    # The name of the target keyspace.
    member target_keyspace_name : ::String, "targetKeyspaceName", required: true

    # **Required.**
    # The name of the target table.
    member target_table_name : ::String, "targetTableName", required: true

    # The restore timestamp in ISO 8601 format.
    member restore_timestamp : ::Time, "restoreTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the read/write throughput capacity mode for the target
    # table. The options are:
    #
    # - `throughputMode:PAY_PER_REQUEST`
    # - `throughputMode:PROVISIONED` - Provisioned capacity mode requires
    #   `readCapacityUnits` and `writeCapacityUnits` as input.
    #
    # The default is `throughput_mode:PAY_PER_REQUEST`.
    #
    # For more information, see [Read/write capacity
    # modes](https://docs.aws.amazon.com/keyspaces/latest/devguide/ReadWriteCapacityMode.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member capacity_specification_override : AWS::Keyspaces::CapacitySpecification, "capacitySpecificationOverride"

    # Specifies the encryption settings for the target table. You can choose
    # one of the following KMS key (KMS key):
    #
    # - `type:AWS_OWNED_KMS_KEY` - This key is owned by Amazon Keyspaces.
    # - `type:CUSTOMER_MANAGED_KMS_KEY` - This key is stored in your account
    #   and is created, owned, and managed by you. This option requires the
    #   `kms_key_identifier` of the KMS key in Amazon Resource Name (ARN)
    #   format as input.
    #
    # The default is `type:AWS_OWNED_KMS_KEY`.
    #
    # For more information, see [Encryption at
    # rest](https://docs.aws.amazon.com/keyspaces/latest/devguide/EncryptionAtRest.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member encryption_specification_override : AWS::Keyspaces::EncryptionSpecification, "encryptionSpecificationOverride"

    # Specifies the `pointInTimeRecovery` settings for the target table. The
    # options are:
    #
    # - `status=ENABLED`
    # - `status=DISABLED`
    #
    # If it's not specified, the default is `status=DISABLED`.
    #
    # For more information, see [Point-in-time
    # recovery](https://docs.aws.amazon.com/keyspaces/latest/devguide/PointInTimeRecovery.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member point_in_time_recovery_override : AWS::Keyspaces::PointInTimeRecovery, "pointInTimeRecoveryOverride"

    # A list of key-value pair tags to be attached to the restored table.
    #
    # For more information, see [Adding tags and labels to Amazon Keyspaces
    # resources](https://docs.aws.amazon.com/keyspaces/latest/devguide/tagging-keyspaces.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member tags_override : ::Array(AWS::Keyspaces::Tag), "tagsOverride"

    # The optional auto scaling settings for the restored table in
    # provisioned capacity mode. Specifies if the service can manage
    # throughput capacity of a provisioned table automatically on your
    # behalf. Amazon Keyspaces auto scaling helps you provision throughput
    # capacity for variable workloads efficiently by increasing and
    # decreasing your table's read and write capacity automatically in
    # response to application traffic.
    #
    # For more information, see [Managing throughput capacity automatically
    # with Amazon Keyspaces auto
    # scaling](https://docs.aws.amazon.com/keyspaces/latest/devguide/autoscaling.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member auto_scaling_specification : AWS::Keyspaces::AutoScalingSpecification, "autoScalingSpecification"

    # The optional Region specific settings of a multi-Regional table.
    member replica_specifications : ::Array(AWS::Keyspaces::ReplicaSpecification), "replicaSpecifications"

    define_shape_methods
  end

  class RestoreTableResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the restored table.
    member restored_table_arn : ::String, "restoredTableARN", required: true

    define_shape_methods
  end

  # Describes the schema of the table.
  class SchemaDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The regular columns of the table.
    member all_columns : ::Array(AWS::Keyspaces::ColumnDefinition), "allColumns", required: true

    # **Required.**
    # The columns that are part of the partition key of the table .
    member partition_keys : ::Array(AWS::Keyspaces::PartitionKey), "partitionKeys", required: true

    # The columns that are part of the clustering key of the table.
    member clustering_keys : ::Array(AWS::Keyspaces::ClusteringKey), "clusteringKeys"

    # The columns that have been defined as `STATIC`. Static columns store
    # values that are shared by all rows in the same partition.
    member static_columns : ::Array(AWS::Keyspaces::StaticColumn), "staticColumns"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The requested operation would exceed the service quota for this
    # resource. Review the service quotas and adjust your request
    # accordingly.
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation exceeded the service quota for this resource. For more
  # information on service quotas, see
  # [Quotas](https://docs.aws.amazon.com/keyspaces/latest/devguide/quotas.html)
  # in the *Amazon Keyspaces Developer Guide*.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Keyspaces::SortOrder, SortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  # The static columns of the table. Static columns store values that are
  # shared by all rows in the same partition.
  class StaticColumn
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the static column.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Keyspaces::TableStatus, TableStatus,
    {Active, "ACTIVE", ""},
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Restoring, "RESTORING", ""},
    {InaccessibleEncryptionCredentials, "INACCESSIBLE_ENCRYPTION_CREDENTIALS", ""},
  )

  # Returns the name of the specified table, the keyspace it is stored in,
  # and the unique identifier in the format of an Amazon Resource Name
  # (ARN).
  class TableSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace that the table is stored in.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The name of the table.
    member table_name : ::String, "tableName", required: true

    # **Required.**
    # The unique identifier of the table in the format of an Amazon Resource
    # Name (ARN).
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  # Describes a tag. A tag is a key-value pair. You can add up to 50 tags to
  # a single Amazon Keyspaces resource.
  #
  # Amazon Web Services-assigned tag names and values are automatically
  # assigned the `aws:` prefix, which the user cannot assign. Amazon Web
  # Services-assigned tag names do not count towards the tag limit of 50.
  # User-assigned tag names have the prefix `user:` in the Cost Allocation
  # Report. You cannot backdate the application of a tag.
  #
  # For more information, see [Adding tags and labels to Amazon Keyspaces
  # resources](https://docs.aws.amazon.com/keyspaces/latest/devguide/tagging-keyspaces.html)
  # in the *Amazon Keyspaces Developer Guide*.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key of the tag. Tag keys are case sensitive. Each Amazon Keyspaces
    # resource can only have up to one tag with the same key. If you try to
    # add an existing tag (same key), the existing tag value will be updated
    # to the new value.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the tag. Tag values are case-sensitive and can be null.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Keyspaces resource to
    # which to add tags.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags to be assigned to the Amazon Keyspaces resource.
    member tags : ::Array(AWS::Keyspaces::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The auto scaling policy that scales a table based on the ratio of
  # consumed to provisioned capacity.
  class TargetTrackingScalingPolicyConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the target value for the target tracking auto scaling
    # policy.
    #
    # Amazon Keyspaces auto scaling scales up capacity automatically when
    # traffic exceeds this target utilization rate, and then back down when
    # it falls below the target. This ensures that the ratio of consumed
    # capacity to provisioned capacity stays at or near this value. You
    # define `targetValue` as a percentage. A `double` between 20 and 90.
    member target_value : ::Float64, "targetValue", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # Specifies if `scale-in` is enabled.
    #
    # When auto scaling automatically decreases capacity for a table, the
    # table *scales in*. When scaling policies are set, they can't scale in
    # the table lower than its minimum capacity.
    member disable_scale_in : ::Bool, "disableScaleIn", default: false

    # Specifies a `scale-in` cool down period.
    #
    # A cooldown period in seconds between scaling activities that lets the
    # table stabilize before another scaling activity starts.
    member scale_in_cooldown : ::Int32, "scaleInCooldown", default: 0

    # Specifies a scale out cool down period.
    #
    # A cooldown period in seconds between scaling activities that lets the
    # table stabilize before another scaling activity starts.
    member scale_out_cooldown : ::Int32, "scaleOutCooldown", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Keyspaces::ThroughputMode, ThroughputMode,
    {PayPerRequest, "PAY_PER_REQUEST", ""},
    {Provisioned, "PROVISIONED", ""},
  )

  # Enable custom Time to Live (TTL) settings for rows and columns without
  # setting a TTL default for the specified table.
  #
  # For more information, see [Enabling TTL on
  # tables](https://docs.aws.amazon.com/keyspaces/latest/devguide/TTL-how-it-works.html#ttl-howitworks_enabling)
  # in the *Amazon Keyspaces Developer Guide*.
  class TimeToLive
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Shows how to enable custom Time to Live (TTL) settings for the
    # specified table.
    member status : (AWS::Keyspaces::TimeToLiveStatus | ::String), "status", converter: AWS::Keyspaces::Converters::TimeToLiveStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Keyspaces::TimeToLiveStatus, TimeToLiveStatus,
    {Enabled, "ENABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Keyspaces::TypeStatus, TypeStatus,
    {Active, "ACTIVE", ""},
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Restoring, "RESTORING", ""},
  )

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Keyspaces resource that the tags will be removed from. This
    # value is an Amazon Resource Name (ARN).
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of existing tags to be removed from the Amazon Keyspaces
    # resource.
    member tags : ::Array(AWS::Keyspaces::Tag), "tags", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateKeyspaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    member replication_specification : AWS::Keyspaces::ReplicationSpecification, "replicationSpecification", required: true

    member client_side_timestamps : AWS::Keyspaces::ClientSideTimestamps, "clientSideTimestamps"

    define_shape_methods
  end

  class UpdateKeyspaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the keyspace in the format of an Amazon
    # Resource Name (ARN).
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class UpdateTableRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the keyspace the specified table is stored in.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The name of the table.
    member table_name : ::String, "tableName", required: true

    # For each column to be added to the specified table:
    #
    # - `name` - The name of the column.
    # - `type` - An Amazon Keyspaces data type. For more information, see
    #   [Data
    #   types](https://docs.aws.amazon.com/keyspaces/latest/devguide/cql.elements.html#cql.data-types)
    #   in the *Amazon Keyspaces Developer Guide*.
    member add_columns : ::Array(AWS::Keyspaces::ColumnDefinition), "addColumns"

    # Modifies the read/write throughput capacity mode for the table. The
    # options are:
    #
    # - `throughputMode:PAY_PER_REQUEST` and
    # - `throughputMode:PROVISIONED` - Provisioned capacity mode requires
    #   `readCapacityUnits` and `writeCapacityUnits` as input.
    #
    # The default is `throughput_mode:PAY_PER_REQUEST`.
    #
    # For more information, see [Read/write capacity
    # modes](https://docs.aws.amazon.com/keyspaces/latest/devguide/ReadWriteCapacityMode.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member capacity_specification : AWS::Keyspaces::CapacitySpecification, "capacitySpecification"

    # Modifies the encryption settings of the table. You can choose one of
    # the following KMS key (KMS key):
    #
    # - `type:AWS_OWNED_KMS_KEY` - This key is owned by Amazon Keyspaces.
    # - `type:CUSTOMER_MANAGED_KMS_KEY` - This key is stored in your account
    #   and is created, owned, and managed by you. This option requires the
    #   `kms_key_identifier` of the KMS key in Amazon Resource Name (ARN)
    #   format as input.
    #
    # The default is `AWS_OWNED_KMS_KEY`.
    #
    # For more information, see [Encryption at
    # rest](https://docs.aws.amazon.com/keyspaces/latest/devguide/EncryptionAtRest.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member encryption_specification : AWS::Keyspaces::EncryptionSpecification, "encryptionSpecification"

    # Modifies the `pointInTimeRecovery` settings of the table. The options
    # are:
    #
    # - `status=ENABLED`
    # - `status=DISABLED`
    #
    # If it's not specified, the default is `status=DISABLED`.
    #
    # For more information, see [Point-in-time
    # recovery](https://docs.aws.amazon.com/keyspaces/latest/devguide/PointInTimeRecovery.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member point_in_time_recovery : AWS::Keyspaces::PointInTimeRecovery, "pointInTimeRecovery"

    # Modifies Time to Live custom settings for the table. The options are:
    #
    # - `status:enabled`
    # - `status:disabled`
    #
    # The default is `status:disabled`. After `ttl` is enabled, you can't
    # disable it for the table.
    #
    # For more information, see [Expiring data by using Amazon Keyspaces
    # Time to Live
    # (TTL)](https://docs.aws.amazon.com/keyspaces/latest/devguide/TTL.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member ttl : AWS::Keyspaces::TimeToLive, "ttl"

    # The default Time to Live setting in seconds for the table.
    #
    # For more information, see [Setting the default TTL value for a
    # table](https://docs.aws.amazon.com/keyspaces/latest/devguide/TTL-how-it-works.html#ttl-howitworks_default_ttl)
    # in the *Amazon Keyspaces Developer Guide*.
    member default_time_to_live : ::Int32, "defaultTimeToLive"

    # Enables client-side timestamps for the table. By default, the setting
    # is disabled. You can enable client-side timestamps with the following
    # option:
    #
    # - `status: "enabled"`
    #
    # Once client-side timestamps are enabled for a table, this setting
    # cannot be disabled.
    member client_side_timestamps : AWS::Keyspaces::ClientSideTimestamps, "clientSideTimestamps"

    # The optional auto scaling settings to update for a table in
    # provisioned capacity mode. Specifies if the service can manage
    # throughput capacity of a provisioned table automatically on your
    # behalf. Amazon Keyspaces auto scaling helps you provision throughput
    # capacity for variable workloads efficiently by increasing and
    # decreasing your table's read and write capacity automatically in
    # response to application traffic.
    #
    # If auto scaling is already enabled for the table, you can use
    # `UpdateTable` to update the minimum and maximum values or the auto
    # scaling policy settings independently.
    #
    # For more information, see [Managing throughput capacity automatically
    # with Amazon Keyspaces auto
    # scaling](https://docs.aws.amazon.com/keyspaces/latest/devguide/autoscaling.html)
    # in the *Amazon Keyspaces Developer Guide*.
    member auto_scaling_specification : AWS::Keyspaces::AutoScalingSpecification, "autoScalingSpecification"

    # The Region specific settings of a multi-Regional table.
    member replica_specifications : ::Array(AWS::Keyspaces::ReplicaSpecification), "replicaSpecifications"

    # The CDC stream settings of the table.
    member cdc_specification : AWS::Keyspaces::CdcSpecification, "cdcSpecification"

    # Modifies the warm throughput settings for the table. You can update
    # the read and write capacity units to adjust the pre-provisioned
    # throughput.
    member warm_throughput_specification : AWS::Keyspaces::WarmThroughputSpecification, "warmThroughputSpecification"

    define_shape_methods
  end

  class UpdateTableResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the modified table.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The request parameters are invalid or malformed. Review the API
    # documentation and correct the request format.
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed due to an invalid or malformed request.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Keyspaces::ViewType, ViewType,
    {NewImage, "NEW_IMAGE", ""},
    {OldImage, "OLD_IMAGE", ""},
    {KeysOnly, "KEYS_ONLY", ""},
    {NewAndOldImages, "NEW_AND_OLD_IMAGES", ""},
  )

  # Specifies the warm throughput settings for a table. Pre-warming a table
  # by specifying warm throughput pre-provisions read and write capacity
  # units to help avoid capacity exceeded exceptions and reduce latency when
  # your table starts receiving traffic.
  #
  # For more information about pre-warming in Amazon Keyspaces, see
  # [Pre-warm a table in Amazon
  # Keyspaces](https://docs.aws.amazon.com/keyspaces/latest/devguide/warm-throughput.html)
  # in the *Amazon Keyspaces Developer Guide*.
  class WarmThroughputSpecification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of read capacity units per second to pre-warm the table for
    # read capacity throughput. The minimum value is 1.
    member read_units_per_second : ::Int64, "readUnitsPerSecond"

    # The number of write capacity units per second to pre-warm the table
    # for write capacity throughput. The minimum value is 1.
    member write_units_per_second : ::Int64, "writeUnitsPerSecond"

    define_shape_methods
  end

  # Contains the current warm throughput settings for a table, including the
  # configured capacity units and the current status of the warm throughput
  # configuration.
  class WarmThroughputSpecificationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The number of read capacity units per second currently configured for
    # warm throughput.
    member read_units_per_second : ::Int64, "readUnitsPerSecond", required: true

    # **Required.**
    # The number of write capacity units per second currently configured for
    # warm throughput.
    member write_units_per_second : ::Int64, "writeUnitsPerSecond", required: true

    # **Required.**
    # The current status of the warm throughput configuration. Valid values
    # are `AVAILABLE` when the configuration is active, and `UPDATING` when
    # changes are being applied.
    member status : (AWS::Keyspaces::WarmThroughputStatus | ::String), "status", converter: AWS::Keyspaces::Converters::WarmThroughputStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Keyspaces::WarmThroughputStatus, WarmThroughputStatus,
    {Available, "AVAILABLE", ""},
    {Updating, "UPDATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Keyspaces::Rs, Rs,
    {SingleRegion, "SINGLE_REGION", ""},
    {MultiRegion, "MULTI_REGION", ""},
  )
end
