require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Firehose
  # Describes the buffering to perform before delivering data to the
  # Serverless offering for Amazon OpenSearch Service destination.
  class AmazonOpenSearchServerlessBufferingHints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Buffer incoming data for the specified period of time, in seconds,
    # before delivering it to the destination. The default value is 300 (5
    # minutes).
    member interval_in_seconds : ::Int32, "IntervalInSeconds"

    # Buffer incoming data to the specified size, in MBs, before delivering
    # it to the destination. The default value is 5.
    #
    # We recommend setting this parameter to a value greater than the amount
    # of data you typically ingest into the Firehose stream in 10 seconds.
    # For example, if you typically ingest data at 1 MB/sec, the value
    # should be 10 MB or higher.
    member size_in_m_bs : ::Int32, "SizeInMBs"

    define_shape_methods
  end

  # Describes the configuration of a destination in the Serverless offering
  # for Amazon OpenSearch Service.
  class AmazonOpenSearchServerlessDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to be assumed by
    # Firehose for calling the Serverless offering for Amazon OpenSearch
    # Service Configuration API and for indexing documents.
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # The Serverless offering for Amazon OpenSearch Service index name.
    member index_name : ::String, "IndexName", required: true

    # **Required.**
    member s3_configuration : AWS::Firehose::S3DestinationConfiguration, "S3Configuration", required: true

    # The endpoint to use when communicating with the collection in the
    # Serverless offering for Amazon OpenSearch Service.
    member collection_endpoint : ::String, "CollectionEndpoint"

    # The buffering options. If no value is specified, the default values
    # for AmazonopensearchserviceBufferingHints are used.
    member buffering_hints : AWS::Firehose::AmazonOpenSearchServerlessBufferingHints, "BufferingHints"

    # The retry behavior in case Firehose is unable to deliver documents to
    # the Serverless offering for Amazon OpenSearch Service. The default
    # value is 300 (5 minutes).
    member retry_options : AWS::Firehose::AmazonOpenSearchServerlessRetryOptions, "RetryOptions"

    # Defines how documents should be delivered to Amazon S3. When it is set
    # to FailedDocumentsOnly, Firehose writes any documents that could not
    # be indexed to the configured Amazon S3 destination, with
    # AmazonOpenSearchService-failed/ appended to the key prefix. When set
    # to AllDocuments, Firehose delivers all incoming records to Amazon S3,
    # and also writes failed documents with AmazonOpenSearchService-failed/
    # appended to the prefix.
    member s3_backup_mode : (AWS::Firehose::AmazonOpenSearchServerlessS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::AmazonOpenSearchServerlessS3BackupMode

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    member vpc_configuration : AWS::Firehose::VpcConfiguration, "VpcConfiguration"

    define_shape_methods
  end

  # The destination description in the Serverless offering for Amazon
  # OpenSearch Service.
  class AmazonOpenSearchServerlessDestinationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Web Services credentials.
    member role_arn : ::String, "RoleARN"

    # The endpoint to use when communicating with the collection in the
    # Serverless offering for Amazon OpenSearch Service.
    member collection_endpoint : ::String, "CollectionEndpoint"

    # The Serverless offering for Amazon OpenSearch Service index name.
    member index_name : ::String, "IndexName"

    # The buffering options.
    member buffering_hints : AWS::Firehose::AmazonOpenSearchServerlessBufferingHints, "BufferingHints"

    # The Serverless offering for Amazon OpenSearch Service retry options.
    member retry_options : AWS::Firehose::AmazonOpenSearchServerlessRetryOptions, "RetryOptions"

    # The Amazon S3 backup mode.
    member s3_backup_mode : (AWS::Firehose::AmazonOpenSearchServerlessS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::AmazonOpenSearchServerlessS3BackupMode

    member s3_destination_description : AWS::Firehose::S3DestinationDescription, "S3DestinationDescription"

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    member vpc_configuration_description : AWS::Firehose::VpcConfigurationDescription, "VpcConfigurationDescription"

    define_shape_methods
  end

  # Describes an update for a destination in the Serverless offering for
  # Amazon OpenSearch Service.
  class AmazonOpenSearchServerlessDestinationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the IAM role to be assumed by
    # Firehose for calling the Serverless offering for Amazon OpenSearch
    # Service Configuration API and for indexing documents.
    member role_arn : ::String, "RoleARN"

    # The endpoint to use when communicating with the collection in the
    # Serverless offering for Amazon OpenSearch Service.
    member collection_endpoint : ::String, "CollectionEndpoint"

    # The Serverless offering for Amazon OpenSearch Service index name.
    member index_name : ::String, "IndexName"

    # The buffering options. If no value is specified,
    # AmazonopensearchBufferingHints object default values are used.
    member buffering_hints : AWS::Firehose::AmazonOpenSearchServerlessBufferingHints, "BufferingHints"

    # The retry behavior in case Firehose is unable to deliver documents to
    # the Serverless offering for Amazon OpenSearch Service. The default
    # value is 300 (5 minutes).
    member retry_options : AWS::Firehose::AmazonOpenSearchServerlessRetryOptions, "RetryOptions"

    member s3_update : AWS::Firehose::S3DestinationUpdate, "S3Update"

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    define_shape_methods
  end

  # Configures retry behavior in case Firehose is unable to deliver
  # documents to the Serverless offering for Amazon OpenSearch Service.
  class AmazonOpenSearchServerlessRetryOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # After an initial failure to deliver to the Serverless offering for
    # Amazon OpenSearch Service, the total amount of time during which
    # Firehose retries delivery (including the first attempt). After this
    # time has elapsed, the failed documents are written to Amazon S3.
    # Default value is 300 seconds (5 minutes). A value of 0 (zero) results
    # in no retries.
    member duration_in_seconds : ::Int32, "DurationInSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::AmazonOpenSearchServerlessS3BackupMode, AmazonOpenSearchServerlessS3BackupMode,
    {FailedDocumentsOnly, "FailedDocumentsOnly", ""},
    {AllDocuments, "AllDocuments", ""},
  )

  # Describes the buffering to perform before delivering data to the Amazon
  # OpenSearch Service destination.
  class AmazonopensearchserviceBufferingHints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Buffer incoming data for the specified period of time, in seconds,
    # before delivering it to the destination. The default value is 300 (5
    # minutes).
    member interval_in_seconds : ::Int32, "IntervalInSeconds"

    # Buffer incoming data to the specified size, in MBs, before delivering
    # it to the destination. The default value is 5.
    #
    # We recommend setting this parameter to a value greater than the amount
    # of data you typically ingest into the Firehose stream in 10 seconds.
    # For example, if you typically ingest data at 1 MB/sec, the value
    # should be 10 MB or higher.
    member size_in_m_bs : ::Int32, "SizeInMBs"

    define_shape_methods
  end

  # Describes the configuration of a destination in Amazon OpenSearch
  # Service
  class AmazonopensearchserviceDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to be assumed by
    # Firehose for calling the Amazon OpenSearch Service Configuration API
    # and for indexing documents.
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # The ElasticsearAmazon OpenSearch Service index name.
    member index_name : ::String, "IndexName", required: true

    # **Required.**
    member s3_configuration : AWS::Firehose::S3DestinationConfiguration, "S3Configuration", required: true

    # The ARN of the Amazon OpenSearch Service domain. The IAM role must
    # have permissions for DescribeElasticsearchDomain,
    # DescribeElasticsearchDomains, and DescribeElasticsearchDomainConfig
    # after assuming the role specified in RoleARN.
    member domain_arn : ::String, "DomainARN"

    # The endpoint to use when communicating with the cluster. Specify
    # either this ClusterEndpoint or the DomainARN field.
    member cluster_endpoint : ::String, "ClusterEndpoint"

    # The Amazon OpenSearch Service type name. For Elasticsearch 6.x, there
    # can be only one type per index. If you try to specify a new type for
    # an existing index that already has another type, Firehose returns an
    # error during run time.
    member type_name : ::String, "TypeName"

    # The Amazon OpenSearch Service index rotation period. Index rotation
    # appends a timestamp to the IndexName to facilitate the expiration of
    # old data.
    member index_rotation_period : (AWS::Firehose::AmazonopensearchserviceIndexRotationPeriod | ::String), "IndexRotationPeriod", converter: AWS::Firehose::Converters::AmazonopensearchserviceIndexRotationPeriod

    # The buffering options. If no value is specified, the default values
    # for AmazonopensearchserviceBufferingHints are used.
    member buffering_hints : AWS::Firehose::AmazonopensearchserviceBufferingHints, "BufferingHints"

    # The retry behavior in case Firehose is unable to deliver documents to
    # Amazon OpenSearch Service. The default value is 300 (5 minutes).
    member retry_options : AWS::Firehose::AmazonopensearchserviceRetryOptions, "RetryOptions"

    # Defines how documents should be delivered to Amazon S3. When it is set
    # to FailedDocumentsOnly, Firehose writes any documents that could not
    # be indexed to the configured Amazon S3 destination, with
    # AmazonOpenSearchService-failed/ appended to the key prefix. When set
    # to AllDocuments, Firehose delivers all incoming records to Amazon S3,
    # and also writes failed documents with AmazonOpenSearchService-failed/
    # appended to the prefix.
    member s3_backup_mode : (AWS::Firehose::AmazonopensearchserviceS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::AmazonopensearchserviceS3BackupMode

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    member vpc_configuration : AWS::Firehose::VpcConfiguration, "VpcConfiguration"

    # Indicates the method for setting up document ID. The supported methods
    # are Firehose generated document ID and OpenSearch Service generated
    # document ID.
    member document_id_options : AWS::Firehose::DocumentIdOptions, "DocumentIdOptions"

    define_shape_methods
  end

  # The destination description in Amazon OpenSearch Service.
  class AmazonopensearchserviceDestinationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Web Services credentials.
    member role_arn : ::String, "RoleARN"

    # The ARN of the Amazon OpenSearch Service domain.
    member domain_arn : ::String, "DomainARN"

    # The endpoint to use when communicating with the cluster. Firehose uses
    # either this ClusterEndpoint or the DomainARN field to send data to
    # Amazon OpenSearch Service.
    member cluster_endpoint : ::String, "ClusterEndpoint"

    # The Amazon OpenSearch Service index name.
    member index_name : ::String, "IndexName"

    # The Amazon OpenSearch Service type name. This applies to Elasticsearch
    # 6.x and lower versions. For Elasticsearch 7.x and OpenSearch Service
    # 1.x, there's no value for TypeName.
    member type_name : ::String, "TypeName"

    # The Amazon OpenSearch Service index rotation period
    member index_rotation_period : (AWS::Firehose::AmazonopensearchserviceIndexRotationPeriod | ::String), "IndexRotationPeriod", converter: AWS::Firehose::Converters::AmazonopensearchserviceIndexRotationPeriod

    # The buffering options.
    member buffering_hints : AWS::Firehose::AmazonopensearchserviceBufferingHints, "BufferingHints"

    # The Amazon OpenSearch Service retry options.
    member retry_options : AWS::Firehose::AmazonopensearchserviceRetryOptions, "RetryOptions"

    # The Amazon S3 backup mode.
    member s3_backup_mode : (AWS::Firehose::AmazonopensearchserviceS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::AmazonopensearchserviceS3BackupMode

    member s3_destination_description : AWS::Firehose::S3DestinationDescription, "S3DestinationDescription"

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    member vpc_configuration_description : AWS::Firehose::VpcConfigurationDescription, "VpcConfigurationDescription"

    # Indicates the method for setting up document ID. The supported methods
    # are Firehose generated document ID and OpenSearch Service generated
    # document ID.
    member document_id_options : AWS::Firehose::DocumentIdOptions, "DocumentIdOptions"

    define_shape_methods
  end

  # Describes an update for a destination in Amazon OpenSearch Service.
  class AmazonopensearchserviceDestinationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the IAM role to be assumed by
    # Firehose for calling the Amazon OpenSearch Service Configuration API
    # and for indexing documents.
    member role_arn : ::String, "RoleARN"

    # The ARN of the Amazon OpenSearch Service domain. The IAM role must
    # have permissions for DescribeDomain, DescribeDomains, and
    # DescribeDomainConfig after assuming the IAM role specified in RoleARN.
    member domain_arn : ::String, "DomainARN"

    # The endpoint to use when communicating with the cluster. Specify
    # either this ClusterEndpoint or the DomainARN field.
    member cluster_endpoint : ::String, "ClusterEndpoint"

    # The Amazon OpenSearch Service index name.
    member index_name : ::String, "IndexName"

    # The Amazon OpenSearch Service type name. For Elasticsearch 6.x, there
    # can be only one type per index. If you try to specify a new type for
    # an existing index that already has another type, Firehose returns an
    # error during runtime.
    #
    # If you upgrade Elasticsearch from 6.x to 7.x and don’t update your
    # Firehose stream, Firehose still delivers data to Elasticsearch with
    # the old index name and type name. If you want to update your Firehose
    # stream with a new index name, provide an empty string for TypeName.
    member type_name : ::String, "TypeName"

    # The Amazon OpenSearch Service index rotation period. Index rotation
    # appends a timestamp to IndexName to facilitate the expiration of old
    # data.
    member index_rotation_period : (AWS::Firehose::AmazonopensearchserviceIndexRotationPeriod | ::String), "IndexRotationPeriod", converter: AWS::Firehose::Converters::AmazonopensearchserviceIndexRotationPeriod

    # The buffering options. If no value is specified,
    # AmazonopensearchBufferingHints object default values are used.
    member buffering_hints : AWS::Firehose::AmazonopensearchserviceBufferingHints, "BufferingHints"

    # The retry behavior in case Firehose is unable to deliver documents to
    # Amazon OpenSearch Service. The default value is 300 (5 minutes).
    member retry_options : AWS::Firehose::AmazonopensearchserviceRetryOptions, "RetryOptions"

    member s3_update : AWS::Firehose::S3DestinationUpdate, "S3Update"

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # Indicates the method for setting up document ID. The supported methods
    # are Firehose generated document ID and OpenSearch Service generated
    # document ID.
    member document_id_options : AWS::Firehose::DocumentIdOptions, "DocumentIdOptions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::AmazonopensearchserviceIndexRotationPeriod, AmazonopensearchserviceIndexRotationPeriod,
    {NoRotation, "NoRotation", ""},
    {OneHour, "OneHour", ""},
    {OneDay, "OneDay", ""},
    {OneWeek, "OneWeek", ""},
    {OneMonth, "OneMonth", ""},
  )

  # Configures retry behavior in case Firehose is unable to deliver
  # documents to Amazon OpenSearch Service.
  class AmazonopensearchserviceRetryOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # After an initial failure to deliver to Amazon OpenSearch Service, the
    # total amount of time during which Firehose retries delivery (including
    # the first attempt). After this time has elapsed, the failed documents
    # are written to Amazon S3. Default value is 300 seconds (5 minutes). A
    # value of 0 (zero) results in no retries.
    member duration_in_seconds : ::Int32, "DurationInSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::AmazonopensearchserviceS3BackupMode, AmazonopensearchserviceS3BackupMode,
    {FailedDocumentsOnly, "FailedDocumentsOnly", ""},
    {AllDocuments, "AllDocuments", ""},
  )

  # The authentication configuration of the Amazon MSK cluster.
  class AuthenticationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the role used to access the Amazon MSK cluster.
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # The type of connectivity used to access the Amazon MSK cluster.
    member connectivity : (AWS::Firehose::Connectivity | ::String), "Connectivity", converter: AWS::Firehose::Converters::Connectivity, required: true

    define_shape_methods
  end

  # Describes hints for the buffering to perform before delivering data to
  # the destination. These options are treated as hints, and therefore
  # Firehose might choose to use different values when it is optimal. The
  # `SizeInMBs` and `IntervalInSeconds` parameters are optional. However, if
  # specify a value for one of them, you must also provide a value for the
  # other.
  class BufferingHints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Buffer incoming data to the specified size, in MiBs, before delivering
    # it to the destination. The default value is 5. This parameter is
    # optional but if you specify a value for it, you must also specify a
    # value for `IntervalInSeconds`, and vice versa.
    #
    # We recommend setting this parameter to a value greater than the amount
    # of data you typically ingest into the Firehose stream in 10 seconds.
    # For example, if you typically ingest data at 1 MiB/sec, the value
    # should be 10 MiB or higher.
    member size_in_m_bs : ::Int32, "SizeInMBs"

    # Buffer incoming data for the specified period of time, in seconds,
    # before delivering it to the destination. The default value is 300.
    # This parameter is optional but if you specify a value for it, you must
    # also specify a value for `SizeInMBs`, and vice versa.
    member interval_in_seconds : ::Int32, "IntervalInSeconds"

    define_shape_methods
  end

  # Describes the containers where the destination Apache Iceberg Tables are
  # persisted.
  class CatalogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the Glue catalog ARN identifier of the destination Apache
    # Iceberg Tables. You must specify the ARN in the format
    # `arn:aws:glue:region:account-id:catalog`.
    member catalog_arn : ::String, "CatalogARN"

    # The warehouse location for Apache Iceberg tables. You must configure
    # this when schema evolution and table creation is enabled.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member warehouse_location : ::String, "WarehouseLocation"

    define_shape_methods
  end

  # Describes the Amazon CloudWatch logging options for your Firehose
  # stream.
  class CloudWatchLoggingOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Enables or disables CloudWatch logging.
    member enabled : ::Bool, "Enabled"

    # The CloudWatch group name for logging. This value is required if
    # CloudWatch logging is enabled.
    member log_group_name : ::String, "LogGroupName"

    # The CloudWatch log stream name for logging. This value is required if
    # CloudWatch logging is enabled.
    member log_stream_name : ::String, "LogStreamName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::CompressionFormat, CompressionFormat,
    {Uncompressed, "UNCOMPRESSED", ""},
    {Gzip, "GZIP", ""},
    {Zip, "ZIP", ""},
    {Snappy, "Snappy", ""},
    {HadoopSnappy, "HADOOP_SNAPPY", ""},
  )

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Another modification has already happened. Fetch `VersionId` again and
  # use it to update the destination.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::Connectivity, Connectivity,
    {Public, "PUBLIC", ""},
    {Private, "PRIVATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Firehose::ContentEncoding, ContentEncoding,
    {None, "NONE", ""},
    {Gzip, "GZIP", ""},
  )

  # Describes a `COPY` command for Amazon Redshift.
  class CopyCommand
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the target table. The table must already exist in the
    # database.
    member data_table_name : ::String, "DataTableName", required: true

    # A comma-separated list of column names.
    member data_table_columns : ::String, "DataTableColumns"

    # Optional parameters to use with the Amazon Redshift `COPY` command.
    # For more information, see the "Optional Parameters" section of [Amazon
    # Redshift COPY
    # command](https://docs.aws.amazon.com/redshift/latest/dg/r_COPY.html).
    # Some possible examples that would apply to Firehose are as follows:
    #
    # `delimiter '\t' lzop;` - fields are delimited with "\t" (TAB
    # character) and compressed using lzop.
    #
    # `delimiter '|'` - fields are delimited with "|" (this is the default
    # delimiter).
    #
    # `delimiter '|' escape` - the delimiter should be escaped.
    #
    # `fixedwidth
    # 'venueid:3,venuename:25,venuecity:12,venuestate:2,venueseats:6'` -
    # fields are fixed width in the source, with each width specified after
    # every column in the table.
    #
    # `JSON 's3://mybucket/jsonpaths.txt'` - data is in JSON format, and the
    # path specified is the format of the data.
    #
    # For more examples, see [Amazon Redshift COPY command
    # examples](https://docs.aws.amazon.com/redshift/latest/dg/r_COPY_command_examples.html).
    member copy_options : ::String, "CopyOptions"

    define_shape_methods
  end

  class CreateDeliveryStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Firehose stream. This name must be unique per Amazon
    # Web Services account in the same Amazon Web Services Region. If the
    # Firehose streams are in different accounts or different Regions, you
    # can have multiple Firehose streams with the same name.
    member delivery_stream_name : ::String, "DeliveryStreamName", required: true

    # The Firehose stream type. This parameter can be one of the following
    # values:
    #
    # - `DirectPut`: Provider applications access the Firehose stream
    #   directly.
    # - `KinesisStreamAsSource`: The Firehose stream uses a Kinesis data
    #   stream as a source.
    member delivery_stream_type : (AWS::Firehose::DeliveryStreamType | ::String), "DeliveryStreamType", converter: AWS::Firehose::Converters::DeliveryStreamType

    # The structure that configures parameters such as `ThroughputHintInMBs`
    # for a stream configured with Direct PUT as a source.
    member direct_put_source_configuration : AWS::Firehose::DirectPutSourceConfiguration, "DirectPutSourceConfiguration"

    # When a Kinesis data stream is used as the source for the Firehose
    # stream, a KinesisStreamSourceConfiguration containing the Kinesis data
    # stream Amazon Resource Name (ARN) and the role ARN for the source
    # stream.
    member kinesis_stream_source_configuration : AWS::Firehose::KinesisStreamSourceConfiguration, "KinesisStreamSourceConfiguration"

    # Used to specify the type and Amazon Resource Name (ARN) of the KMS key
    # needed for Server-Side Encryption (SSE).
    member delivery_stream_encryption_configuration_input : AWS::Firehose::DeliveryStreamEncryptionConfigurationInput, "DeliveryStreamEncryptionConfigurationInput"

    # **Deprecated.**
    #
    # [Deprecated] The destination in Amazon S3. You can specify only one
    # destination.
    member s3_destination_configuration : AWS::Firehose::S3DestinationConfiguration, "S3DestinationConfiguration"

    # The destination in Amazon S3. You can specify only one destination.
    member extended_s3_destination_configuration : AWS::Firehose::ExtendedS3DestinationConfiguration, "ExtendedS3DestinationConfiguration"

    # The destination in Amazon Redshift. You can specify only one
    # destination.
    member redshift_destination_configuration : AWS::Firehose::RedshiftDestinationConfiguration, "RedshiftDestinationConfiguration"

    # The destination in Amazon OpenSearch Service. You can specify only one
    # destination.
    member elasticsearch_destination_configuration : AWS::Firehose::ElasticsearchDestinationConfiguration, "ElasticsearchDestinationConfiguration"

    # The destination in Amazon OpenSearch Service. You can specify only one
    # destination.
    member amazonopensearchservice_destination_configuration : AWS::Firehose::AmazonopensearchserviceDestinationConfiguration, "AmazonopensearchserviceDestinationConfiguration"

    # The destination in Splunk. You can specify only one destination.
    member splunk_destination_configuration : AWS::Firehose::SplunkDestinationConfiguration, "SplunkDestinationConfiguration"

    # Enables configuring Kinesis Firehose to deliver data to any HTTP
    # endpoint destination. You can specify only one destination.
    member http_endpoint_destination_configuration : AWS::Firehose::HttpEndpointDestinationConfiguration, "HttpEndpointDestinationConfiguration"

    # A set of tags to assign to the Firehose stream. A tag is a key-value
    # pair that you can define and assign to Amazon Web Services resources.
    # Tags are metadata. For example, you can add friendly names and
    # descriptions or other types of information that can help you
    # distinguish the Firehose stream. For more information about tags, see
    # [Using Cost Allocation
    # Tags](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-alloc-tags.html)
    # in the Amazon Web Services Billing and Cost Management User Guide.
    #
    # You can specify up to 50 tags when creating a Firehose stream.
    #
    # If you specify tags in the `CreateDeliveryStream` action, Amazon Data
    # Firehose performs an additional authorization on the
    # `firehose:TagDeliveryStream` action to verify if users have
    # permissions to create tags. If you do not provide this permission,
    # requests to create new Firehose streams with IAM resource tags will
    # fail with an `AccessDeniedException` such as following.
    #
    # **AccessDeniedException**
    #
    # User: arn:aws:sts::x:assumed-role/x/x is not authorized to perform:
    # firehose:TagDeliveryStream on resource:
    # arn:aws:firehose:us-east-1:x:deliverystream/x with an explicit deny in
    # an identity-based policy.
    #
    # For an example IAM policy, see [Tag
    # example.](https://docs.aws.amazon.com/firehose/latest/APIReference/API_CreateDeliveryStream.html#API_CreateDeliveryStream_Examples)
    member tags : ::Array(AWS::Firehose::Tag), "Tags"

    # The destination in the Serverless offering for Amazon OpenSearch
    # Service. You can specify only one destination.
    member amazon_open_search_serverless_destination_configuration : AWS::Firehose::AmazonOpenSearchServerlessDestinationConfiguration, "AmazonOpenSearchServerlessDestinationConfiguration"

    member msk_source_configuration : AWS::Firehose::MSKSourceConfiguration, "MSKSourceConfiguration"

    # Configure Snowflake destination
    member snowflake_destination_configuration : AWS::Firehose::SnowflakeDestinationConfiguration, "SnowflakeDestinationConfiguration"

    # Configure Apache Iceberg Tables destination.
    member iceberg_destination_configuration : AWS::Firehose::IcebergDestinationConfiguration, "IcebergDestinationConfiguration"

    # The top level object for configuring streams with database as a
    # source.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member database_source_configuration : AWS::Firehose::DatabaseSourceConfiguration, "DatabaseSourceConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delivery_stream_name="
      @delivery_stream_name.inspect(io)
      io << ", delivery_stream_type="
      @delivery_stream_type.inspect(io)
      io << ", direct_put_source_configuration="
      @direct_put_source_configuration.inspect(io)
      io << ", kinesis_stream_source_configuration="
      @kinesis_stream_source_configuration.inspect(io)
      io << ", delivery_stream_encryption_configuration_input="
      @delivery_stream_encryption_configuration_input.inspect(io)
      io << ", s3_destination_configuration="
      @s3_destination_configuration.inspect(io)
      io << ", extended_s3_destination_configuration="
      @extended_s3_destination_configuration.inspect(io)
      io << ", redshift_destination_configuration="
      io << "[REDACTED]"
      io << ", elasticsearch_destination_configuration="
      @elasticsearch_destination_configuration.inspect(io)
      io << ", amazonopensearchservice_destination_configuration="
      @amazonopensearchservice_destination_configuration.inspect(io)
      io << ", splunk_destination_configuration="
      @splunk_destination_configuration.inspect(io)
      io << ", http_endpoint_destination_configuration="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", amazon_open_search_serverless_destination_configuration="
      @amazon_open_search_serverless_destination_configuration.inspect(io)
      io << ", msk_source_configuration="
      @msk_source_configuration.inspect(io)
      io << ", snowflake_destination_configuration="
      io << "[REDACTED]"
      io << ", iceberg_destination_configuration="
      @iceberg_destination_configuration.inspect(io)
      io << ", database_source_configuration="
      @database_source_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateDeliveryStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Firehose stream.
    member delivery_stream_arn : ::String, "DeliveryStreamARN"

    define_shape_methods
  end

  # Specifies that you want Firehose to convert data from the JSON format to
  # the Parquet or ORC format before writing it to Amazon S3. Firehose uses
  # the serializer and deserializer that you specify, in addition to the
  # column information from the Amazon Web Services Glue table, to
  # deserialize your input data from JSON and then serialize it to the
  # Parquet or ORC format. For more information, see [Firehose Record Format
  # Conversion](https://docs.aws.amazon.com/firehose/latest/dev/record-format-conversion.html).
  class DataFormatConversionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the Amazon Web Services Glue Data Catalog table that
    # contains the column information. This parameter is required if
    # `Enabled` is set to true.
    member schema_configuration : AWS::Firehose::SchemaConfiguration, "SchemaConfiguration"

    # Specifies the deserializer that you want Firehose to use to convert
    # the format of your data from JSON. This parameter is required if
    # `Enabled` is set to true.
    member input_format_configuration : AWS::Firehose::InputFormatConfiguration, "InputFormatConfiguration"

    # Specifies the serializer that you want Firehose to use to convert the
    # format of your data to the Parquet or ORC format. This parameter is
    # required if `Enabled` is set to true.
    member output_format_configuration : AWS::Firehose::OutputFormatConfiguration, "OutputFormatConfiguration"

    # Defaults to `true`. Set it to `false` if you want to disable format
    # conversion while preserving the configuration details.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  # The structure used to configure the list of column patterns in source
  # database endpoint for Firehose to read from.
  #
  # Amazon Data Firehose is in preview release and is subject to change.
  class DatabaseColumnList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of column patterns in source database to be included for
    # Firehose to read from.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member include_ : ::Array(::String), "Include"

    # The list of column patterns in source database to be excluded for
    # Firehose to read from.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member exclude : ::Array(::String), "Exclude"

    define_shape_methods
  end

  # The structure used to configure the list of database patterns in source
  # database endpoint for Firehose to read from.
  #
  # Amazon Data Firehose is in preview release and is subject to change.
  class DatabaseList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of database patterns in source database endpoint to be
    # included for Firehose to read from.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member include_ : ::Array(::String), "Include"

    # The list of database patterns in source database endpoint to be
    # excluded for Firehose to read from.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member exclude : ::Array(::String), "Exclude"

    define_shape_methods
  end

  # The structure that describes the snapshot information of a table in
  # source database endpoint that Firehose reads.
  #
  # Amazon Data Firehose is in preview release and is subject to change.
  class DatabaseSnapshotInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the current snapshot of the table in source database
    # endpoint.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member id : ::String, "Id", required: true

    # **Required.**
    # The fully qualified name of the table in source database endpoint that
    # Firehose reads.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member table : ::String, "Table", required: true

    # **Required.**
    # The timestamp when the current snapshot is taken on the table.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member request_timestamp : ::Time, "RequestTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The principal that sent the request to take the current snapshot on
    # the table.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member requested_by : (AWS::Firehose::SnapshotRequestedBy | ::String), "RequestedBy", converter: AWS::Firehose::Converters::SnapshotRequestedBy, required: true

    # **Required.**
    # The status of the current snapshot of the table.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member status : (AWS::Firehose::SnapshotStatus | ::String), "Status", converter: AWS::Firehose::Converters::SnapshotStatus, required: true

    member failure_description : AWS::Firehose::FailureDescription, "FailureDescription"

    define_shape_methods
  end

  # The structure to configure the authentication methods for Firehose to
  # connect to source database endpoint.
  #
  # Amazon Data Firehose is in preview release and is subject to change.
  class DatabaseSourceAuthenticationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member secrets_manager_configuration : AWS::Firehose::SecretsManagerConfiguration, "SecretsManagerConfiguration", required: true

    define_shape_methods
  end

  # The top level object for configuring streams with database as a source.
  #
  # Amazon Data Firehose is in preview release and is subject to change.
  class DatabaseSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of database engine. This can be one of the following values.
    #
    # - MySQL
    # - PostgreSQL
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member type_ : (AWS::Firehose::DatabaseType | ::String), "Type", converter: AWS::Firehose::Converters::DatabaseType, required: true

    # **Required.**
    # The endpoint of the database server.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member endpoint : ::String, "Endpoint", required: true

    # **Required.**
    # The port of the database. This can be one of the following values.
    #
    # - 3306 for MySQL database type
    # - 5432 for PostgreSQL database type
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member port : ::Int32, "Port", required: true

    # **Required.**
    # The list of database patterns in source database endpoint for Firehose
    # to read from.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member databases : AWS::Firehose::DatabaseList, "Databases", required: true

    # **Required.**
    # The list of table patterns in source database endpoint for Firehose to
    # read from.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member tables : AWS::Firehose::DatabaseTableList, "Tables", required: true

    # **Required.**
    # The fully qualified name of the table in source database endpoint that
    # Firehose uses to track snapshot progress.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member snapshot_watermark_table : ::String, "SnapshotWatermarkTable", required: true

    # **Required.**
    # The structure to configure the authentication methods for Firehose to
    # connect to source database endpoint.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member database_source_authentication_configuration : AWS::Firehose::DatabaseSourceAuthenticationConfiguration, "DatabaseSourceAuthenticationConfiguration", required: true

    # **Required.**
    # The details of the VPC Endpoint Service which Firehose uses to create
    # a PrivateLink to the database.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member database_source_vpc_configuration : AWS::Firehose::DatabaseSourceVPCConfiguration, "DatabaseSourceVPCConfiguration", required: true

    # The mode to enable or disable SSL when Firehose connects to the
    # database endpoint.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member ssl_mode : (AWS::Firehose::SSLMode | ::String), "SSLMode", converter: AWS::Firehose::Converters::SSLMode

    # The list of column patterns in source database endpoint for Firehose
    # to read from.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member columns : AWS::Firehose::DatabaseColumnList, "Columns"

    # The optional list of table and column names used as unique key columns
    # when taking snapshot if the tables don’t have primary keys
    # configured.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member surrogate_keys : ::Array(::String), "SurrogateKeys"

    define_shape_methods
  end

  # The top level object for database source description.
  #
  # Amazon Data Firehose is in preview release and is subject to change.
  class DatabaseSourceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of database engine. This can be one of the following values.
    #
    # - MySQL
    # - PostgreSQL
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member type_ : (AWS::Firehose::DatabaseType | ::String), "Type", converter: AWS::Firehose::Converters::DatabaseType

    # The endpoint of the database server.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member endpoint : ::String, "Endpoint"

    # The port of the database. This can be one of the following values.
    #
    # - 3306 for MySQL database type
    # - 5432 for PostgreSQL database type
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member port : ::Int32, "Port"

    # The mode to enable or disable SSL when Firehose connects to the
    # database endpoint.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member ssl_mode : (AWS::Firehose::SSLMode | ::String), "SSLMode", converter: AWS::Firehose::Converters::SSLMode

    # The list of database patterns in source database endpoint for Firehose
    # to read from.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member databases : AWS::Firehose::DatabaseList, "Databases"

    # The list of table patterns in source database endpoint for Firehose to
    # read from.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member tables : AWS::Firehose::DatabaseTableList, "Tables"

    # The list of column patterns in source database endpoint for Firehose
    # to read from.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member columns : AWS::Firehose::DatabaseColumnList, "Columns"

    # The optional list of table and column names used as unique key columns
    # when taking snapshot if the tables don’t have primary keys
    # configured.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member surrogate_keys : ::Array(::String), "SurrogateKeys"

    # The fully qualified name of the table in source database endpoint that
    # Firehose uses to track snapshot progress.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member snapshot_watermark_table : ::String, "SnapshotWatermarkTable"

    # The structure that describes the snapshot information of a table in
    # source database endpoint that Firehose reads.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member snapshot_info : ::Array(AWS::Firehose::DatabaseSnapshotInfo), "SnapshotInfo"

    # The structure to configure the authentication methods for Firehose to
    # connect to source database endpoint.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member database_source_authentication_configuration : AWS::Firehose::DatabaseSourceAuthenticationConfiguration, "DatabaseSourceAuthenticationConfiguration"

    # The details of the VPC Endpoint Service which Firehose uses to create
    # a PrivateLink to the database.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member database_source_vpc_configuration : AWS::Firehose::DatabaseSourceVPCConfiguration, "DatabaseSourceVPCConfiguration"

    define_shape_methods
  end

  # The structure for details of the VPC Endpoint Service which Firehose
  # uses to create a PrivateLink to the database.
  #
  # Amazon Data Firehose is in preview release and is subject to change.
  class DatabaseSourceVPCConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The VPC endpoint service name which Firehose uses to create a
    # PrivateLink to the database. The endpoint service must have the
    # Firehose service principle `firehose.amazonaws.com` as an allowed
    # principal on the VPC endpoint service. The VPC endpoint service name
    # is a string that looks like `com.amazonaws.vpce..`.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member vpc_endpoint_service_name : ::String, "VpcEndpointServiceName", required: true

    define_shape_methods
  end

  # The structure used to configure the list of table patterns in source
  # database endpoint for Firehose to read from.
  #
  # Amazon Data Firehose is in preview release and is subject to change.
  class DatabaseTableList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of table patterns in source database endpoint to be included
    # for Firehose to read from.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member include_ : ::Array(::String), "Include"

    # The list of table patterns in source database endpoint to be excluded
    # for Firehose to read from.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member exclude : ::Array(::String), "Exclude"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::DatabaseType, DatabaseType,
    {Mysql, "MySQL", ""},
    {Postgresql, "PostgreSQL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Firehose::DefaultDocumentIdFormat, DefaultDocumentIdFormat,
    {FirehoseDefault, "FIREHOSE_DEFAULT", ""},
    {NoDocumentId, "NO_DOCUMENT_ID", ""},
  )

  class DeleteDeliveryStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Firehose stream.
    member delivery_stream_name : ::String, "DeliveryStreamName", required: true

    # Set this to true if you want to delete the Firehose stream even if
    # Firehose is unable to retire the grant for the CMK. Firehose might be
    # unable to retire the grant due to a customer error, such as when the
    # CMK or the grant are in an invalid state. If you force deletion, you
    # can then use the
    # [RevokeGrant](https://docs.aws.amazon.com/kms/latest/APIReference/API_RevokeGrant.html)
    # operation to revoke the grant you gave to Firehose. If a failure to
    # retire the grant happens due to an Amazon Web Services KMS issue,
    # Firehose keeps retrying the delete operation.
    #
    # The default value is false.
    member allow_force_delete : ::Bool, "AllowForceDelete"

    define_shape_methods
  end

  class DeleteDeliveryStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information about a Firehose stream.
  class DeliveryStreamDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Firehose stream.
    member delivery_stream_name : ::String, "DeliveryStreamName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Firehose stream. For more
    # information, see [Amazon Resource Names (ARNs) and Amazon Web Services
    # Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member delivery_stream_arn : ::String, "DeliveryStreamARN", required: true

    # **Required.**
    # The status of the Firehose stream. If the status of a Firehose stream
    # is `CREATING_FAILED`, this status doesn't change, and you can't invoke
    # `CreateDeliveryStream` again on it. However, you can invoke the
    # DeleteDeliveryStream operation to delete it.
    member delivery_stream_status : (AWS::Firehose::DeliveryStreamStatus | ::String), "DeliveryStreamStatus", converter: AWS::Firehose::Converters::DeliveryStreamStatus, required: true

    # **Required.**
    # The Firehose stream type. This can be one of the following values:
    #
    # - `DirectPut`: Provider applications access the Firehose stream
    #   directly.
    # - `KinesisStreamAsSource`: The Firehose stream uses a Kinesis data
    #   stream as a source.
    member delivery_stream_type : (AWS::Firehose::DeliveryStreamType | ::String), "DeliveryStreamType", converter: AWS::Firehose::Converters::DeliveryStreamType, required: true

    # **Required.**
    # Each time the destination is updated for a Firehose stream, the
    # version ID is changed, and the current version ID is required when
    # updating the destination. This is so that the service knows it is
    # applying the changes to the correct version of the delivery stream.
    member version_id : ::String, "VersionId", required: true

    # **Required.**
    # The destinations.
    member destinations : ::Array(AWS::Firehose::DestinationDescription), "Destinations", required: true

    # **Required.**
    # Indicates whether there are more destinations available to list.
    member has_more_destinations : ::Bool, "HasMoreDestinations", required: true

    # Provides details in case one of the following operations fails due to
    # an error related to KMS: CreateDeliveryStream, DeleteDeliveryStream,
    # StartDeliveryStreamEncryption, StopDeliveryStreamEncryption.
    member failure_description : AWS::Firehose::FailureDescription, "FailureDescription"

    # Indicates the server-side encryption (SSE) status for the Firehose
    # stream.
    member delivery_stream_encryption_configuration : AWS::Firehose::DeliveryStreamEncryptionConfiguration, "DeliveryStreamEncryptionConfiguration"

    # The date and time that the Firehose stream was created.
    member create_timestamp : ::Time, "CreateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the Firehose stream was last updated.
    member last_update_timestamp : ::Time, "LastUpdateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # If the `DeliveryStreamType` parameter is `KinesisStreamAsSource`, a
    # SourceDescription object describing the source Kinesis data stream.
    member source : AWS::Firehose::SourceDescription, "Source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delivery_stream_name="
      @delivery_stream_name.inspect(io)
      io << ", delivery_stream_arn="
      @delivery_stream_arn.inspect(io)
      io << ", delivery_stream_status="
      @delivery_stream_status.inspect(io)
      io << ", delivery_stream_type="
      @delivery_stream_type.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", destinations="
      io << "[REDACTED]"
      io << ", has_more_destinations="
      @has_more_destinations.inspect(io)
      io << ", failure_description="
      @failure_description.inspect(io)
      io << ", delivery_stream_encryption_configuration="
      @delivery_stream_encryption_configuration.inspect(io)
      io << ", create_timestamp="
      @create_timestamp.inspect(io)
      io << ", last_update_timestamp="
      @last_update_timestamp.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ">"
    end
  end

  # Contains information about the server-side encryption (SSE) status for
  # the delivery stream, the type customer master key (CMK) in use, if any,
  # and the ARN of the CMK. You can get
  # `DeliveryStreamEncryptionConfiguration` by invoking the
  # DescribeDeliveryStream operation.
  class DeliveryStreamEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If `KeyType` is `CUSTOMER_MANAGED_CMK`, this field contains the ARN of
    # the customer managed CMK. If `KeyType` is `Amazon Web
    # Services_OWNED_CMK`, `DeliveryStreamEncryptionConfiguration` doesn't
    # contain a value for `KeyARN`.
    member key_arn : ::String, "KeyARN"

    # Indicates the type of customer master key (CMK) that is used for
    # encryption. The default setting is `Amazon Web Services_OWNED_CMK`.
    # For more information about CMKs, see [Customer Master Keys
    # (CMKs)](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#master_keys).
    member key_type : (AWS::Firehose::KeyType | ::String), "KeyType", converter: AWS::Firehose::Converters::KeyType

    # This is the server-side encryption (SSE) status for the Firehose
    # stream. For a full description of the different values of this status,
    # see StartDeliveryStreamEncryption and StopDeliveryStreamEncryption. If
    # this status is `ENABLING_FAILED` or `DISABLING_FAILED`, it is the
    # status of the most recent attempt to enable or disable SSE,
    # respectively.
    member status : (AWS::Firehose::DeliveryStreamEncryptionStatus | ::String), "Status", converter: AWS::Firehose::Converters::DeliveryStreamEncryptionStatus

    # Provides details in case one of the following operations fails due to
    # an error related to KMS: CreateDeliveryStream, DeleteDeliveryStream,
    # StartDeliveryStreamEncryption, StopDeliveryStreamEncryption.
    member failure_description : AWS::Firehose::FailureDescription, "FailureDescription"

    define_shape_methods
  end

  # Specifies the type and Amazon Resource Name (ARN) of the CMK to use for
  # Server-Side Encryption (SSE).
  class DeliveryStreamEncryptionConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the type of customer master key (CMK) to use for encryption.
    # The default setting is `Amazon Web Services_OWNED_CMK`. For more
    # information about CMKs, see [Customer Master Keys
    # (CMKs)](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#master_keys).
    # When you invoke CreateDeliveryStream or StartDeliveryStreamEncryption
    # with `KeyType` set to CUSTOMER_MANAGED_CMK, Firehose invokes the
    # Amazon KMS operation
    # [CreateGrant](https://docs.aws.amazon.com/kms/latest/APIReference/API_CreateGrant.html)
    # to create a grant that allows the Firehose service to use the customer
    # managed CMK to perform encryption and decryption. Firehose manages
    # that grant.
    #
    # When you invoke StartDeliveryStreamEncryption to change the CMK for a
    # Firehose stream that is encrypted with a customer managed CMK,
    # Firehose schedules the grant it had on the old CMK for retirement.
    #
    # You can use a CMK of type CUSTOMER_MANAGED_CMK to encrypt up to 500
    # Firehose streams. If a CreateDeliveryStream or
    # StartDeliveryStreamEncryption operation exceeds this limit, Firehose
    # throws a `LimitExceededException`.
    #
    # **Important:**
    #
    # To encrypt your Firehose stream, use symmetric CMKs. Firehose doesn't
    # support asymmetric CMKs. For information about symmetric and
    # asymmetric CMKs, see [About Symmetric and Asymmetric
    # CMKs](https://docs.aws.amazon.com/kms/latest/developerguide/symm-asymm-concepts.html)
    # in the Amazon Web Services Key Management Service developer guide.
    member key_type : (AWS::Firehose::KeyType | ::String), "KeyType", converter: AWS::Firehose::Converters::KeyType, required: true

    # If you set `KeyType` to `CUSTOMER_MANAGED_CMK`, you must specify the
    # Amazon Resource Name (ARN) of the CMK. If you set `KeyType` to `Amazon
    # Web Services_OWNED_CMK`, Firehose uses a service-account CMK.
    member key_arn : ::String, "KeyARN"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::DeliveryStreamEncryptionStatus, DeliveryStreamEncryptionStatus,
    {Enabled, "ENABLED", ""},
    {Enabling, "ENABLING", ""},
    {EnablingFailed, "ENABLING_FAILED", ""},
    {Disabled, "DISABLED", ""},
    {Disabling, "DISABLING", ""},
    {DisablingFailed, "DISABLING_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Firehose::DeliveryStreamFailureType, DeliveryStreamFailureType,
    {VpcEndpointServiceNameNotFound, "VPC_ENDPOINT_SERVICE_NAME_NOT_FOUND", ""},
    {VpcInterfaceEndpointServiceAccessDenied, "VPC_INTERFACE_ENDPOINT_SERVICE_ACCESS_DENIED", ""},
    {RetireKmsGrantFailed, "RETIRE_KMS_GRANT_FAILED", ""},
    {CreateKmsGrantFailed, "CREATE_KMS_GRANT_FAILED", ""},
    {KmsAccessDenied, "KMS_ACCESS_DENIED", ""},
    {DisabledKmsKey, "DISABLED_KMS_KEY", ""},
    {InvalidKmsKey, "INVALID_KMS_KEY", ""},
    {KmsKeyNotFound, "KMS_KEY_NOT_FOUND", ""},
    {KmsOptInRequired, "KMS_OPT_IN_REQUIRED", ""},
    {CreateEniFailed, "CREATE_ENI_FAILED", ""},
    {DeleteEniFailed, "DELETE_ENI_FAILED", ""},
    {SubnetNotFound, "SUBNET_NOT_FOUND", ""},
    {SecurityGroupNotFound, "SECURITY_GROUP_NOT_FOUND", ""},
    {EniAccessDenied, "ENI_ACCESS_DENIED", ""},
    {SubnetAccessDenied, "SUBNET_ACCESS_DENIED", ""},
    {SecurityGroupAccessDenied, "SECURITY_GROUP_ACCESS_DENIED", ""},
    {UnknownError, "UNKNOWN_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Firehose::DeliveryStreamStatus, DeliveryStreamStatus,
    {Creating, "CREATING", ""},
    {CreatingFailed, "CREATING_FAILED", ""},
    {Deleting, "DELETING", ""},
    {DeletingFailed, "DELETING_FAILED", ""},
    {Active, "ACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Firehose::DeliveryStreamType, DeliveryStreamType,
    {DirectPut, "DirectPut", ""},
    {KinesisStreamAsSource, "KinesisStreamAsSource", ""},
    {MskAsSource, "MSKAsSource", ""},
    {DatabaseAsSource, "DatabaseAsSource", ""},
  )

  class DescribeDeliveryStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Firehose stream.
    member delivery_stream_name : ::String, "DeliveryStreamName", required: true

    # The limit on the number of destinations to return. You can have one
    # destination per Firehose stream.
    member limit : ::Int32, "Limit"

    # The ID of the destination to start returning the destination
    # information. Firehose supports one destination per Firehose stream.
    member exclusive_start_destination_id : ::String, "ExclusiveStartDestinationId"

    define_shape_methods
  end

  class DescribeDeliveryStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the Firehose stream.
    member delivery_stream_description : AWS::Firehose::DeliveryStreamDescription, "DeliveryStreamDescription", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delivery_stream_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The deserializer you want Firehose to use for converting the input data
  # from JSON. Firehose then serializes the data to its final format using
  # the Serializer. Firehose supports two types of deserializers: the
  # [Apache Hive JSON
  # SerDe](https://cwiki.apache.org/confluence/display/Hive/LanguageManual+DDL#LanguageManualDDL-JSON)
  # and the [OpenX JSON SerDe](https://github.com/rcongiu/Hive-JSON-Serde).
  class Deserializer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OpenX SerDe. Used by Firehose for deserializing data, which means
    # converting it from the JSON format in preparation for serializing it
    # to the Parquet or ORC format. This is one of two deserializers you can
    # choose, depending on which one offers the functionality you need. The
    # other option is the native Hive / HCatalog JsonSerDe.
    member open_x_json_ser_de : AWS::Firehose::OpenXJsonSerDe, "OpenXJsonSerDe"

    # The native Hive / HCatalog JsonSerDe. Used by Firehose for
    # deserializing data, which means converting it from the JSON format in
    # preparation for serializing it to the Parquet or ORC format. This is
    # one of two deserializers you can choose, depending on which one offers
    # the functionality you need. The other option is the OpenX SerDe.
    member hive_json_ser_de : AWS::Firehose::HiveJsonSerDe, "HiveJsonSerDe"

    define_shape_methods
  end

  # Describes the destination for a Firehose stream.
  class DestinationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the destination.
    member destination_id : ::String, "DestinationId", required: true

    # [Deprecated] The destination in Amazon S3.
    member s3_destination_description : AWS::Firehose::S3DestinationDescription, "S3DestinationDescription"

    # The destination in Amazon S3.
    member extended_s3_destination_description : AWS::Firehose::ExtendedS3DestinationDescription, "ExtendedS3DestinationDescription"

    # The destination in Amazon Redshift.
    member redshift_destination_description : AWS::Firehose::RedshiftDestinationDescription, "RedshiftDestinationDescription"

    # The destination in Amazon OpenSearch Service.
    member elasticsearch_destination_description : AWS::Firehose::ElasticsearchDestinationDescription, "ElasticsearchDestinationDescription"

    # The destination in Amazon OpenSearch Service.
    member amazonopensearchservice_destination_description : AWS::Firehose::AmazonopensearchserviceDestinationDescription, "AmazonopensearchserviceDestinationDescription"

    # The destination in Splunk.
    member splunk_destination_description : AWS::Firehose::SplunkDestinationDescription, "SplunkDestinationDescription"

    # Describes the specified HTTP endpoint destination.
    member http_endpoint_destination_description : AWS::Firehose::HttpEndpointDestinationDescription, "HttpEndpointDestinationDescription"

    # Optional description for the destination
    member snowflake_destination_description : AWS::Firehose::SnowflakeDestinationDescription, "SnowflakeDestinationDescription"

    # The destination in the Serverless offering for Amazon OpenSearch
    # Service.
    member amazon_open_search_serverless_destination_description : AWS::Firehose::AmazonOpenSearchServerlessDestinationDescription, "AmazonOpenSearchServerlessDestinationDescription"

    # Describes a destination in Apache Iceberg Tables.
    member iceberg_destination_description : AWS::Firehose::IcebergDestinationDescription, "IcebergDestinationDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " destination_id="
      @destination_id.inspect(io)
      io << ", s3_destination_description="
      @s3_destination_description.inspect(io)
      io << ", extended_s3_destination_description="
      @extended_s3_destination_description.inspect(io)
      io << ", redshift_destination_description="
      io << "[REDACTED]"
      io << ", elasticsearch_destination_description="
      @elasticsearch_destination_description.inspect(io)
      io << ", amazonopensearchservice_destination_description="
      @amazonopensearchservice_destination_description.inspect(io)
      io << ", splunk_destination_description="
      @splunk_destination_description.inspect(io)
      io << ", http_endpoint_destination_description="
      io << "[REDACTED]"
      io << ", snowflake_destination_description="
      io << "[REDACTED]"
      io << ", amazon_open_search_serverless_destination_description="
      @amazon_open_search_serverless_destination_description.inspect(io)
      io << ", iceberg_destination_description="
      @iceberg_destination_description.inspect(io)
      io << ">"
    end
  end

  # Describes the configuration of a destination in Apache Iceberg Tables.
  class DestinationTableConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name of the Apache Iceberg Table.
    member destination_table_name : ::String, "DestinationTableName", required: true

    # **Required.**
    # The name of the Apache Iceberg database.
    member destination_database_name : ::String, "DestinationDatabaseName", required: true

    # A list of unique keys for a given Apache Iceberg table. Firehose will
    # use these for running Create, Update, or Delete operations on the
    # given Iceberg table.
    member unique_keys : ::Array(::String), "UniqueKeys"

    # The partition spec configuration for a table that is used by automatic
    # table creation.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member partition_spec : AWS::Firehose::PartitionSpec, "PartitionSpec"

    # The table specific S3 error output prefix. All the errors that
    # occurred while delivering to this table will be prefixed with this
    # value in S3 destination.
    member s3_error_output_prefix : ::String, "S3ErrorOutputPrefix"

    define_shape_methods
  end

  # The structure that configures parameters such as `ThroughputHintInMBs`
  # for a stream configured with Direct PUT as a source.
  class DirectPutSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value that you configure for this parameter is for information
    # purpose only and does not affect Firehose delivery throughput limit.
    # You can use the [Firehose Limits
    # form](https://support.console.aws.amazon.com/support/home#/case/create%3FissueType=service-limit-increase%26limitType=kinesis-firehose-limits)
    # to request a throughput limit increase.
    member throughput_hint_in_m_bs : ::Int32, "ThroughputHintInMBs", required: true

    define_shape_methods
  end

  # The structure that configures parameters such as `ThroughputHintInMBs`
  # for a stream configured with Direct PUT as a source.
  class DirectPutSourceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value that you configure for this parameter is for information
    # purpose only and does not affect Firehose delivery throughput limit.
    # You can use the [Firehose Limits
    # form](https://support.console.aws.amazon.com/support/home#/case/create%3FissueType=service-limit-increase%26limitType=kinesis-firehose-limits)
    # to request a throughput limit increase.
    member throughput_hint_in_m_bs : ::Int32, "ThroughputHintInMBs"

    define_shape_methods
  end

  # Indicates the method for setting up document ID. The supported methods
  # are Firehose generated document ID and OpenSearch Service generated
  # document ID.
  class DocumentIdOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # When the `FIREHOSE_DEFAULT` option is chosen, Firehose generates a
    # unique document ID for each record based on a unique internal
    # identifier. The generated document ID is stable across multiple
    # delivery attempts, which helps prevent the same record from being
    # indexed multiple times with different document IDs.
    #
    # When the `NO_DOCUMENT_ID` option is chosen, Firehose does not include
    # any document IDs in the requests it sends to the Amazon OpenSearch
    # Service. This causes the Amazon OpenSearch Service domain to generate
    # document IDs. In case of multiple delivery attempts, this may cause
    # the same record to be indexed more than once with different document
    # IDs. This option enables write-heavy operations, such as the ingestion
    # of logs and observability data, to consume less resources in the
    # Amazon OpenSearch Service domain, resulting in improved performance.
    member default_document_id_format : (AWS::Firehose::DefaultDocumentIdFormat | ::String), "DefaultDocumentIdFormat", converter: AWS::Firehose::Converters::DefaultDocumentIdFormat, required: true

    define_shape_methods
  end

  # The configuration of the dynamic partitioning mechanism that creates
  # smaller data sets from the streaming data by partitioning it based on
  # partition keys. Currently, dynamic partitioning is only supported for
  # Amazon S3 destinations.
  class DynamicPartitioningConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The retry behavior in case Firehose is unable to deliver data to an
    # Amazon S3 prefix.
    member retry_options : AWS::Firehose::RetryOptions, "RetryOptions"

    # Specifies that the dynamic partitioning is enabled for this Firehose
    # stream.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  # Describes the buffering to perform before delivering data to the Amazon
  # OpenSearch Service destination.
  class ElasticsearchBufferingHints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Buffer incoming data for the specified period of time, in seconds,
    # before delivering it to the destination. The default value is 300 (5
    # minutes).
    member interval_in_seconds : ::Int32, "IntervalInSeconds"

    # Buffer incoming data to the specified size, in MBs, before delivering
    # it to the destination. The default value is 5.
    #
    # We recommend setting this parameter to a value greater than the amount
    # of data you typically ingest into the Firehose stream in 10 seconds.
    # For example, if you typically ingest data at 1 MB/sec, the value
    # should be 10 MB or higher.
    member size_in_m_bs : ::Int32, "SizeInMBs"

    define_shape_methods
  end

  # Describes the configuration of a destination in Amazon OpenSearch
  # Service.
  class ElasticsearchDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to be assumed by
    # Firehose for calling the Amazon OpenSearch Service Configuration API
    # and for indexing documents. For more information, see [Grant Firehose
    # Access to an Amazon S3
    # Destination](https://docs.aws.amazon.com/firehose/latest/dev/controlling-access.html#using-iam-s3)
    # and [Amazon Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # The Elasticsearch index name.
    member index_name : ::String, "IndexName", required: true

    # **Required.**
    # The configuration for the backup Amazon S3 location.
    member s3_configuration : AWS::Firehose::S3DestinationConfiguration, "S3Configuration", required: true

    # The ARN of the Amazon OpenSearch Service domain. The IAM role must
    # have permissions for `DescribeDomain`, `DescribeDomains`, and
    # `DescribeDomainConfig` after assuming the role specified in
    # **RoleARN**. For more information, see [Amazon Resource Names (ARNs)
    # and Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    #
    # Specify either `ClusterEndpoint` or `DomainARN`.
    member domain_arn : ::String, "DomainARN"

    # The endpoint to use when communicating with the cluster. Specify
    # either this `ClusterEndpoint` or the `DomainARN` field.
    member cluster_endpoint : ::String, "ClusterEndpoint"

    # The Elasticsearch type name. For Elasticsearch 6.x, there can be only
    # one type per index. If you try to specify a new type for an existing
    # index that already has another type, Firehose returns an error during
    # run time.
    #
    # For Elasticsearch 7.x, don't specify a `TypeName`.
    member type_name : ::String, "TypeName"

    # The Elasticsearch index rotation period. Index rotation appends a
    # timestamp to the `IndexName` to facilitate the expiration of old data.
    # For more information, see [Index Rotation for the Amazon OpenSearch
    # Service
    # Destination](https://docs.aws.amazon.com/firehose/latest/dev/basic-deliver.html#es-index-rotation).
    # The default value is `OneDay`.
    member index_rotation_period : (AWS::Firehose::ElasticsearchIndexRotationPeriod | ::String), "IndexRotationPeriod", converter: AWS::Firehose::Converters::ElasticsearchIndexRotationPeriod

    # The buffering options. If no value is specified, the default values
    # for `ElasticsearchBufferingHints` are used.
    member buffering_hints : AWS::Firehose::ElasticsearchBufferingHints, "BufferingHints"

    # The retry behavior in case Firehose is unable to deliver documents to
    # Amazon OpenSearch Service. The default value is 300 (5 minutes).
    member retry_options : AWS::Firehose::ElasticsearchRetryOptions, "RetryOptions"

    # Defines how documents should be delivered to Amazon S3. When it is set
    # to `FailedDocumentsOnly`, Firehose writes any documents that could not
    # be indexed to the configured Amazon S3 destination, with
    # `AmazonOpenSearchService-failed/` appended to the key prefix. When set
    # to `AllDocuments`, Firehose delivers all incoming records to Amazon
    # S3, and also writes failed documents with
    # `AmazonOpenSearchService-failed/` appended to the prefix. For more
    # information, see [Amazon S3 Backup for the Amazon OpenSearch Service
    # Destination](https://docs.aws.amazon.com/firehose/latest/dev/basic-deliver.html#es-s3-backup).
    # Default value is `FailedDocumentsOnly`.
    #
    # You can't change this backup mode after you create the Firehose
    # stream.
    member s3_backup_mode : (AWS::Firehose::ElasticsearchS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::ElasticsearchS3BackupMode

    # The data processing configuration.
    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # The Amazon CloudWatch logging options for your Firehose stream.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # The details of the VPC of the Amazon destination.
    member vpc_configuration : AWS::Firehose::VpcConfiguration, "VpcConfiguration"

    # Indicates the method for setting up document ID. The supported methods
    # are Firehose generated document ID and OpenSearch Service generated
    # document ID.
    member document_id_options : AWS::Firehose::DocumentIdOptions, "DocumentIdOptions"

    define_shape_methods
  end

  # The destination description in Amazon OpenSearch Service.
  class ElasticsearchDestinationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Web Services credentials.
    # For more information, see [Amazon Resource Names (ARNs) and Amazon Web
    # Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member role_arn : ::String, "RoleARN"

    # The ARN of the Amazon OpenSearch Service domain. For more information,
    # see [Amazon Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    #
    # Firehose uses either `ClusterEndpoint` or `DomainARN` to send data to
    # Amazon OpenSearch Service.
    member domain_arn : ::String, "DomainARN"

    # The endpoint to use when communicating with the cluster. Firehose uses
    # either this `ClusterEndpoint` or the `DomainARN` field to send data to
    # Amazon OpenSearch Service.
    member cluster_endpoint : ::String, "ClusterEndpoint"

    # The Elasticsearch index name.
    member index_name : ::String, "IndexName"

    # The Elasticsearch type name. This applies to Elasticsearch 6.x and
    # lower versions. For Elasticsearch 7.x and OpenSearch Service 1.x,
    # there's no value for `TypeName`.
    member type_name : ::String, "TypeName"

    # The Elasticsearch index rotation period
    member index_rotation_period : (AWS::Firehose::ElasticsearchIndexRotationPeriod | ::String), "IndexRotationPeriod", converter: AWS::Firehose::Converters::ElasticsearchIndexRotationPeriod

    # The buffering options.
    member buffering_hints : AWS::Firehose::ElasticsearchBufferingHints, "BufferingHints"

    # The Amazon OpenSearch Service retry options.
    member retry_options : AWS::Firehose::ElasticsearchRetryOptions, "RetryOptions"

    # The Amazon S3 backup mode.
    member s3_backup_mode : (AWS::Firehose::ElasticsearchS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::ElasticsearchS3BackupMode

    # The Amazon S3 destination.
    member s3_destination_description : AWS::Firehose::S3DestinationDescription, "S3DestinationDescription"

    # The data processing configuration.
    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # The Amazon CloudWatch logging options.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # The details of the VPC of the Amazon OpenSearch or the Amazon
    # OpenSearch Serverless destination.
    member vpc_configuration_description : AWS::Firehose::VpcConfigurationDescription, "VpcConfigurationDescription"

    # Indicates the method for setting up document ID. The supported methods
    # are Firehose generated document ID and OpenSearch Service generated
    # document ID.
    member document_id_options : AWS::Firehose::DocumentIdOptions, "DocumentIdOptions"

    define_shape_methods
  end

  # Describes an update for a destination in Amazon OpenSearch Service.
  class ElasticsearchDestinationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the IAM role to be assumed by
    # Firehose for calling the Amazon OpenSearch Service Configuration API
    # and for indexing documents. For more information, see [Grant Firehose
    # Access to an Amazon S3
    # Destination](https://docs.aws.amazon.com/firehose/latest/dev/controlling-access.html#using-iam-s3)
    # and [Amazon Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member role_arn : ::String, "RoleARN"

    # The ARN of the Amazon OpenSearch Service domain. The IAM role must
    # have permissions for `DescribeDomain`, `DescribeDomains`, and
    # `DescribeDomainConfig` after assuming the IAM role specified in
    # `RoleARN`. For more information, see [Amazon Resource Names (ARNs) and
    # Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    #
    # Specify either `ClusterEndpoint` or `DomainARN`.
    member domain_arn : ::String, "DomainARN"

    # The endpoint to use when communicating with the cluster. Specify
    # either this `ClusterEndpoint` or the `DomainARN` field.
    member cluster_endpoint : ::String, "ClusterEndpoint"

    # The Elasticsearch index name.
    member index_name : ::String, "IndexName"

    # The Elasticsearch type name. For Elasticsearch 6.x, there can be only
    # one type per index. If you try to specify a new type for an existing
    # index that already has another type, Firehose returns an error during
    # runtime.
    #
    # If you upgrade Elasticsearch from 6.x to 7.x and don’t update your
    # Firehose stream, Firehose still delivers data to Elasticsearch with
    # the old index name and type name. If you want to update your Firehose
    # stream with a new index name, provide an empty string for `TypeName`.
    member type_name : ::String, "TypeName"

    # The Elasticsearch index rotation period. Index rotation appends a
    # timestamp to `IndexName` to facilitate the expiration of old data. For
    # more information, see [Index Rotation for the Amazon OpenSearch
    # Service
    # Destination](https://docs.aws.amazon.com/firehose/latest/dev/basic-deliver.html#es-index-rotation).
    # Default value is `OneDay`.
    member index_rotation_period : (AWS::Firehose::ElasticsearchIndexRotationPeriod | ::String), "IndexRotationPeriod", converter: AWS::Firehose::Converters::ElasticsearchIndexRotationPeriod

    # The buffering options. If no value is specified,
    # `ElasticsearchBufferingHints` object default values are used.
    member buffering_hints : AWS::Firehose::ElasticsearchBufferingHints, "BufferingHints"

    # The retry behavior in case Firehose is unable to deliver documents to
    # Amazon OpenSearch Service. The default value is 300 (5 minutes).
    member retry_options : AWS::Firehose::ElasticsearchRetryOptions, "RetryOptions"

    # The Amazon S3 destination.
    member s3_update : AWS::Firehose::S3DestinationUpdate, "S3Update"

    # The data processing configuration.
    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # The CloudWatch logging options for your Firehose stream.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # Indicates the method for setting up document ID. The supported methods
    # are Firehose generated document ID and OpenSearch Service generated
    # document ID.
    member document_id_options : AWS::Firehose::DocumentIdOptions, "DocumentIdOptions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::ElasticsearchIndexRotationPeriod, ElasticsearchIndexRotationPeriod,
    {NoRotation, "NoRotation", ""},
    {OneHour, "OneHour", ""},
    {OneDay, "OneDay", ""},
    {OneWeek, "OneWeek", ""},
    {OneMonth, "OneMonth", ""},
  )

  # Configures retry behavior in case Firehose is unable to deliver
  # documents to Amazon OpenSearch Service.
  class ElasticsearchRetryOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # After an initial failure to deliver to Amazon OpenSearch Service, the
    # total amount of time during which Firehose retries delivery (including
    # the first attempt). After this time has elapsed, the failed documents
    # are written to Amazon S3. Default value is 300 seconds (5 minutes). A
    # value of 0 (zero) results in no retries.
    member duration_in_seconds : ::Int32, "DurationInSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::ElasticsearchS3BackupMode, ElasticsearchS3BackupMode,
    {FailedDocumentsOnly, "FailedDocumentsOnly", ""},
    {AllDocuments, "AllDocuments", ""},
  )

  # Describes the encryption for a destination in Amazon S3.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifically override existing encryption information to ensure that
    # no encryption is used.
    member no_encryption_config : (AWS::Firehose::NoEncryptionConfig | ::String), "NoEncryptionConfig", converter: AWS::Firehose::Converters::NoEncryptionConfig

    # The encryption key.
    member kms_encryption_config : AWS::Firehose::KMSEncryptionConfig, "KMSEncryptionConfig"

    define_shape_methods
  end

  # Describes the configuration of a destination in Amazon S3.
  class ExtendedS3DestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services credentials.
    # For more information, see [Amazon Resource Names (ARNs) and Amazon Web
    # Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # The ARN of the S3 bucket. For more information, see [Amazon Resource
    # Names (ARNs) and Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member bucket_arn : ::String, "BucketARN", required: true

    # The "YYYY/MM/DD/HH" time format prefix is automatically used for
    # delivered Amazon S3 files. You can also specify a custom prefix, as
    # described in [Custom Prefixes for Amazon S3
    # Objects](https://docs.aws.amazon.com/firehose/latest/dev/s3-prefixes.html).
    member prefix : ::String, "Prefix"

    # A prefix that Firehose evaluates and adds to failed records before
    # writing them to S3. This prefix appears immediately following the
    # bucket name. For information about how to specify this prefix, see
    # [Custom Prefixes for Amazon S3
    # Objects](https://docs.aws.amazon.com/firehose/latest/dev/s3-prefixes.html).
    member error_output_prefix : ::String, "ErrorOutputPrefix"

    # The buffering option.
    member buffering_hints : AWS::Firehose::BufferingHints, "BufferingHints"

    # The compression format. If no value is specified, the default is
    # UNCOMPRESSED.
    member compression_format : (AWS::Firehose::CompressionFormat | ::String), "CompressionFormat", converter: AWS::Firehose::Converters::CompressionFormat

    # The encryption configuration. If no value is specified, the default is
    # no encryption.
    member encryption_configuration : AWS::Firehose::EncryptionConfiguration, "EncryptionConfiguration"

    # The Amazon CloudWatch logging options for your Firehose stream.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # The data processing configuration.
    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # The Amazon S3 backup mode. After you create a Firehose stream, you can
    # update it to enable Amazon S3 backup if it is disabled. If backup is
    # enabled, you can't update the Firehose stream to disable it.
    member s3_backup_mode : (AWS::Firehose::S3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::S3BackupMode

    # The configuration for backup in Amazon S3.
    member s3_backup_configuration : AWS::Firehose::S3DestinationConfiguration, "S3BackupConfiguration"

    # The serializer, deserializer, and schema for converting data from the
    # JSON format to the Parquet or ORC format before writing it to Amazon
    # S3.
    member data_format_conversion_configuration : AWS::Firehose::DataFormatConversionConfiguration, "DataFormatConversionConfiguration"

    # The configuration of the dynamic partitioning mechanism that creates
    # smaller data sets from the streaming data by partitioning it based on
    # partition keys. Currently, dynamic partitioning is only supported for
    # Amazon S3 destinations.
    member dynamic_partitioning_configuration : AWS::Firehose::DynamicPartitioningConfiguration, "DynamicPartitioningConfiguration"

    # Specify a file extension. It will override the default file extension
    member file_extension : ::String, "FileExtension"

    # The time zone you prefer. UTC is the default.
    member custom_time_zone : ::String, "CustomTimeZone"

    define_shape_methods
  end

  # Describes a destination in Amazon S3.
  class ExtendedS3DestinationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services credentials.
    # For more information, see [Amazon Resource Names (ARNs) and Amazon Web
    # Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # The ARN of the S3 bucket. For more information, see [Amazon Resource
    # Names (ARNs) and Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member bucket_arn : ::String, "BucketARN", required: true

    # **Required.**
    # The buffering option.
    member buffering_hints : AWS::Firehose::BufferingHints, "BufferingHints", required: true

    # **Required.**
    # The compression format. If no value is specified, the default is
    # `UNCOMPRESSED`.
    member compression_format : (AWS::Firehose::CompressionFormat | ::String), "CompressionFormat", converter: AWS::Firehose::Converters::CompressionFormat, required: true

    # **Required.**
    # The encryption configuration. If no value is specified, the default is
    # no encryption.
    member encryption_configuration : AWS::Firehose::EncryptionConfiguration, "EncryptionConfiguration", required: true

    # The "YYYY/MM/DD/HH" time format prefix is automatically used for
    # delivered Amazon S3 files. You can also specify a custom prefix, as
    # described in [Custom Prefixes for Amazon S3
    # Objects](https://docs.aws.amazon.com/firehose/latest/dev/s3-prefixes.html).
    member prefix : ::String, "Prefix"

    # A prefix that Firehose evaluates and adds to failed records before
    # writing them to S3. This prefix appears immediately following the
    # bucket name. For information about how to specify this prefix, see
    # [Custom Prefixes for Amazon S3
    # Objects](https://docs.aws.amazon.com/firehose/latest/dev/s3-prefixes.html).
    member error_output_prefix : ::String, "ErrorOutputPrefix"

    # The Amazon CloudWatch logging options for your Firehose stream.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # The data processing configuration.
    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # The Amazon S3 backup mode.
    member s3_backup_mode : (AWS::Firehose::S3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::S3BackupMode

    # The configuration for backup in Amazon S3.
    member s3_backup_description : AWS::Firehose::S3DestinationDescription, "S3BackupDescription"

    # The serializer, deserializer, and schema for converting data from the
    # JSON format to the Parquet or ORC format before writing it to Amazon
    # S3.
    member data_format_conversion_configuration : AWS::Firehose::DataFormatConversionConfiguration, "DataFormatConversionConfiguration"

    # The configuration of the dynamic partitioning mechanism that creates
    # smaller data sets from the streaming data by partitioning it based on
    # partition keys. Currently, dynamic partitioning is only supported for
    # Amazon S3 destinations.
    member dynamic_partitioning_configuration : AWS::Firehose::DynamicPartitioningConfiguration, "DynamicPartitioningConfiguration"

    # Specify a file extension. It will override the default file extension
    member file_extension : ::String, "FileExtension"

    # The time zone you prefer. UTC is the default.
    member custom_time_zone : ::String, "CustomTimeZone"

    define_shape_methods
  end

  # Describes an update for a destination in Amazon S3.
  class ExtendedS3DestinationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Web Services credentials.
    # For more information, see [Amazon Resource Names (ARNs) and Amazon Web
    # Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member role_arn : ::String, "RoleARN"

    # The ARN of the S3 bucket. For more information, see [Amazon Resource
    # Names (ARNs) and Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member bucket_arn : ::String, "BucketARN"

    # The "YYYY/MM/DD/HH" time format prefix is automatically used for
    # delivered Amazon S3 files. You can also specify a custom prefix, as
    # described in [Custom Prefixes for Amazon S3
    # Objects](https://docs.aws.amazon.com/firehose/latest/dev/s3-prefixes.html).
    member prefix : ::String, "Prefix"

    # A prefix that Firehose evaluates and adds to failed records before
    # writing them to S3. This prefix appears immediately following the
    # bucket name. For information about how to specify this prefix, see
    # [Custom Prefixes for Amazon S3
    # Objects](https://docs.aws.amazon.com/firehose/latest/dev/s3-prefixes.html).
    member error_output_prefix : ::String, "ErrorOutputPrefix"

    # The buffering option.
    member buffering_hints : AWS::Firehose::BufferingHints, "BufferingHints"

    # The compression format. If no value is specified, the default is
    # `UNCOMPRESSED`.
    member compression_format : (AWS::Firehose::CompressionFormat | ::String), "CompressionFormat", converter: AWS::Firehose::Converters::CompressionFormat

    # The encryption configuration. If no value is specified, the default is
    # no encryption.
    member encryption_configuration : AWS::Firehose::EncryptionConfiguration, "EncryptionConfiguration"

    # The Amazon CloudWatch logging options for your Firehose stream.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # The data processing configuration.
    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # You can update a Firehose stream to enable Amazon S3 backup if it is
    # disabled. If backup is enabled, you can't update the Firehose stream
    # to disable it.
    member s3_backup_mode : (AWS::Firehose::S3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::S3BackupMode

    # The Amazon S3 destination for backup.
    member s3_backup_update : AWS::Firehose::S3DestinationUpdate, "S3BackupUpdate"

    # The serializer, deserializer, and schema for converting data from the
    # JSON format to the Parquet or ORC format before writing it to Amazon
    # S3.
    member data_format_conversion_configuration : AWS::Firehose::DataFormatConversionConfiguration, "DataFormatConversionConfiguration"

    # The configuration of the dynamic partitioning mechanism that creates
    # smaller data sets from the streaming data by partitioning it based on
    # partition keys. Currently, dynamic partitioning is only supported for
    # Amazon S3 destinations.
    member dynamic_partitioning_configuration : AWS::Firehose::DynamicPartitioningConfiguration, "DynamicPartitioningConfiguration"

    # Specify a file extension. It will override the default file extension
    member file_extension : ::String, "FileExtension"

    # The time zone you prefer. UTC is the default.
    member custom_time_zone : ::String, "CustomTimeZone"

    define_shape_methods
  end

  # Provides details in case one of the following operations fails due to an
  # error related to KMS: CreateDeliveryStream, DeleteDeliveryStream,
  # StartDeliveryStreamEncryption, StopDeliveryStreamEncryption.
  class FailureDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of error that caused the failure.
    member type_ : (AWS::Firehose::DeliveryStreamFailureType | ::String), "Type", converter: AWS::Firehose::Converters::DeliveryStreamFailureType, required: true

    # **Required.**
    # A message providing details about the error that caused the failure.
    member details : ::String, "Details", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::HECEndpointType, HECEndpointType,
    {Raw, "Raw", ""},
    {Event, "Event", ""},
  )

  # The native Hive / HCatalog JsonSerDe. Used by Firehose for deserializing
  # data, which means converting it from the JSON format in preparation for
  # serializing it to the Parquet or ORC format. This is one of two
  # deserializers you can choose, depending on which one offers the
  # functionality you need. The other option is the OpenX SerDe.
  class HiveJsonSerDe
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates how you want Firehose to parse the date and timestamps that
    # may be present in your input data JSON. To specify these format
    # strings, follow the pattern syntax of JodaTime's DateTimeFormat format
    # strings. For more information, see [Class
    # DateTimeFormat](https://www.joda.org/joda-time/apidocs/org/joda/time/format/DateTimeFormat.html).
    # You can also use the special value `millis` to parse timestamps in
    # epoch milliseconds. If you don't specify a format, Firehose uses
    # `java.sql.Timestamp::valueOf` by default.
    member timestamp_formats : ::Array(::String), "TimestampFormats"

    define_shape_methods
  end

  # Describes the buffering options that can be applied before data is
  # delivered to the HTTP endpoint destination. Firehose treats these
  # options as hints, and it might choose to use more optimal values. The
  # `SizeInMBs` and `IntervalInSeconds` parameters are optional. However, if
  # specify a value for one of them, you must also provide a value for the
  # other.
  class HttpEndpointBufferingHints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Buffer incoming data to the specified size, in MBs, before delivering
    # it to the destination. The default value is 5.
    #
    # We recommend setting this parameter to a value greater than the amount
    # of data you typically ingest into the Firehose stream in 10 seconds.
    # For example, if you typically ingest data at 1 MB/sec, the value
    # should be 10 MB or higher.
    member size_in_m_bs : ::Int32, "SizeInMBs"

    # Buffer incoming data for the specified period of time, in seconds,
    # before delivering it to the destination. The default value is 300 (5
    # minutes).
    member interval_in_seconds : ::Int32, "IntervalInSeconds"

    define_shape_methods
  end

  # Describes the metadata that's delivered to the specified HTTP endpoint
  # destination.
  class HttpEndpointCommonAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the HTTP endpoint common attribute.
    member attribute_name : ::String, "AttributeName", required: true

    # **Required.**
    # The value of the HTTP endpoint common attribute.
    member attribute_value : ::String, "AttributeValue", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attribute_name="
      io << "[REDACTED]"
      io << ", attribute_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the configuration of the HTTP endpoint to which Kinesis
  # Firehose delivers data.
  class HttpEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL of the HTTP endpoint selected as the destination.
    #
    # **Important:**
    #
    # If you choose an HTTP endpoint as your destination, review and follow
    # the instructions in the [Appendix - HTTP Endpoint Delivery Request and
    # Response
    # Specifications](https://docs.aws.amazon.com/firehose/latest/dev/httpdeliveryrequestresponse.html).
    member url : ::String, "Url", required: true

    # The name of the HTTP endpoint selected as the destination.
    member name : ::String, "Name"

    # The access key required for Kinesis Firehose to authenticate with the
    # HTTP endpoint selected as the destination.
    member access_key : ::String, "AccessKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " url="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", access_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the HTTP endpoint selected as the destination.
  class HttpEndpointDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL of the HTTP endpoint selected as the destination.
    member url : ::String, "Url"

    # The name of the HTTP endpoint selected as the destination.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " url="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  # Describes the configuration of the HTTP endpoint destination.
  class HttpEndpointDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration of the HTTP endpoint selected as the destination.
    member endpoint_configuration : AWS::Firehose::HttpEndpointConfiguration, "EndpointConfiguration", required: true

    # **Required.**
    member s3_configuration : AWS::Firehose::S3DestinationConfiguration, "S3Configuration", required: true

    # The buffering options that can be used before data is delivered to the
    # specified destination. Firehose treats these options as hints, and it
    # might choose to use more optimal values. The `SizeInMBs` and
    # `IntervalInSeconds` parameters are optional. However, if you specify a
    # value for one of them, you must also provide a value for the other.
    member buffering_hints : AWS::Firehose::HttpEndpointBufferingHints, "BufferingHints"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # The configuration of the request sent to the HTTP endpoint that is
    # specified as the destination.
    member request_configuration : AWS::Firehose::HttpEndpointRequestConfiguration, "RequestConfiguration"

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # Firehose uses this IAM role for all the permissions that the delivery
    # stream needs.
    member role_arn : ::String, "RoleARN"

    # Describes the retry behavior in case Firehose is unable to deliver
    # data to the specified HTTP endpoint destination, or if it doesn't
    # receive a valid acknowledgment of receipt from the specified HTTP
    # endpoint destination.
    member retry_options : AWS::Firehose::HttpEndpointRetryOptions, "RetryOptions"

    # Describes the S3 bucket backup options for the data that Firehose
    # delivers to the HTTP endpoint destination. You can back up all
    # documents (`AllData`) or only the documents that Firehose could not
    # deliver to the specified HTTP endpoint destination (`FailedDataOnly`).
    member s3_backup_mode : (AWS::Firehose::HttpEndpointS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::HttpEndpointS3BackupMode

    # The configuration that defines how you access secrets for HTTP
    # Endpoint destination.
    member secrets_manager_configuration : AWS::Firehose::SecretsManagerConfiguration, "SecretsManagerConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_configuration="
      io << "[REDACTED]"
      io << ", s3_configuration="
      @s3_configuration.inspect(io)
      io << ", buffering_hints="
      @buffering_hints.inspect(io)
      io << ", cloud_watch_logging_options="
      @cloud_watch_logging_options.inspect(io)
      io << ", request_configuration="
      io << "[REDACTED]"
      io << ", processing_configuration="
      @processing_configuration.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", retry_options="
      @retry_options.inspect(io)
      io << ", s3_backup_mode="
      @s3_backup_mode.inspect(io)
      io << ", secrets_manager_configuration="
      @secrets_manager_configuration.inspect(io)
      io << ">"
    end
  end

  # Describes the HTTP endpoint destination.
  class HttpEndpointDestinationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration of the specified HTTP endpoint destination.
    member endpoint_configuration : AWS::Firehose::HttpEndpointDescription, "EndpointConfiguration"

    # Describes buffering options that can be applied to the data before it
    # is delivered to the HTTPS endpoint destination. Firehose teats these
    # options as hints, and it might choose to use more optimal values. The
    # `SizeInMBs` and `IntervalInSeconds` parameters are optional. However,
    # if specify a value for one of them, you must also provide a value for
    # the other.
    member buffering_hints : AWS::Firehose::HttpEndpointBufferingHints, "BufferingHints"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # The configuration of request sent to the HTTP endpoint specified as
    # the destination.
    member request_configuration : AWS::Firehose::HttpEndpointRequestConfiguration, "RequestConfiguration"

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # Firehose uses this IAM role for all the permissions that the delivery
    # stream needs.
    member role_arn : ::String, "RoleARN"

    # Describes the retry behavior in case Firehose is unable to deliver
    # data to the specified HTTP endpoint destination, or if it doesn't
    # receive a valid acknowledgment of receipt from the specified HTTP
    # endpoint destination.
    member retry_options : AWS::Firehose::HttpEndpointRetryOptions, "RetryOptions"

    # Describes the S3 bucket backup options for the data that Kinesis
    # Firehose delivers to the HTTP endpoint destination. You can back up
    # all documents (`AllData`) or only the documents that Firehose could
    # not deliver to the specified HTTP endpoint destination
    # (`FailedDataOnly`).
    member s3_backup_mode : (AWS::Firehose::HttpEndpointS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::HttpEndpointS3BackupMode

    member s3_destination_description : AWS::Firehose::S3DestinationDescription, "S3DestinationDescription"

    # The configuration that defines how you access secrets for HTTP
    # Endpoint destination.
    member secrets_manager_configuration : AWS::Firehose::SecretsManagerConfiguration, "SecretsManagerConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_configuration="
      io << "[REDACTED]"
      io << ", buffering_hints="
      @buffering_hints.inspect(io)
      io << ", cloud_watch_logging_options="
      @cloud_watch_logging_options.inspect(io)
      io << ", request_configuration="
      io << "[REDACTED]"
      io << ", processing_configuration="
      @processing_configuration.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", retry_options="
      @retry_options.inspect(io)
      io << ", s3_backup_mode="
      @s3_backup_mode.inspect(io)
      io << ", s3_destination_description="
      @s3_destination_description.inspect(io)
      io << ", secrets_manager_configuration="
      @secrets_manager_configuration.inspect(io)
      io << ">"
    end
  end

  # Updates the specified HTTP endpoint destination.
  class HttpEndpointDestinationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the configuration of the HTTP endpoint destination.
    member endpoint_configuration : AWS::Firehose::HttpEndpointConfiguration, "EndpointConfiguration"

    # Describes buffering options that can be applied to the data before it
    # is delivered to the HTTPS endpoint destination. Firehose teats these
    # options as hints, and it might choose to use more optimal values. The
    # `SizeInMBs` and `IntervalInSeconds` parameters are optional. However,
    # if specify a value for one of them, you must also provide a value for
    # the other.
    member buffering_hints : AWS::Firehose::HttpEndpointBufferingHints, "BufferingHints"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # The configuration of the request sent to the HTTP endpoint specified
    # as the destination.
    member request_configuration : AWS::Firehose::HttpEndpointRequestConfiguration, "RequestConfiguration"

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # Firehose uses this IAM role for all the permissions that the delivery
    # stream needs.
    member role_arn : ::String, "RoleARN"

    # Describes the retry behavior in case Firehose is unable to deliver
    # data to the specified HTTP endpoint destination, or if it doesn't
    # receive a valid acknowledgment of receipt from the specified HTTP
    # endpoint destination.
    member retry_options : AWS::Firehose::HttpEndpointRetryOptions, "RetryOptions"

    # Describes the S3 bucket backup options for the data that Kinesis
    # Firehose delivers to the HTTP endpoint destination. You can back up
    # all documents (`AllData`) or only the documents that Firehose could
    # not deliver to the specified HTTP endpoint destination
    # (`FailedDataOnly`).
    member s3_backup_mode : (AWS::Firehose::HttpEndpointS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::HttpEndpointS3BackupMode

    member s3_update : AWS::Firehose::S3DestinationUpdate, "S3Update"

    # The configuration that defines how you access secrets for HTTP
    # Endpoint destination.
    member secrets_manager_configuration : AWS::Firehose::SecretsManagerConfiguration, "SecretsManagerConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_configuration="
      io << "[REDACTED]"
      io << ", buffering_hints="
      @buffering_hints.inspect(io)
      io << ", cloud_watch_logging_options="
      @cloud_watch_logging_options.inspect(io)
      io << ", request_configuration="
      io << "[REDACTED]"
      io << ", processing_configuration="
      @processing_configuration.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", retry_options="
      @retry_options.inspect(io)
      io << ", s3_backup_mode="
      @s3_backup_mode.inspect(io)
      io << ", s3_update="
      @s3_update.inspect(io)
      io << ", secrets_manager_configuration="
      @secrets_manager_configuration.inspect(io)
      io << ">"
    end
  end

  # The configuration of the HTTP endpoint request.
  class HttpEndpointRequestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Firehose uses the content encoding to compress the body of a request
    # before sending the request to the destination. For more information,
    # see
    # [Content-Encoding](https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Content-Encoding)
    # in MDN Web Docs, the official Mozilla documentation.
    member content_encoding : (AWS::Firehose::ContentEncoding | ::String), "ContentEncoding", converter: AWS::Firehose::Converters::ContentEncoding

    # Describes the metadata sent to the HTTP endpoint destination.
    member common_attributes : ::Array(AWS::Firehose::HttpEndpointCommonAttribute), "CommonAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content_encoding="
      @content_encoding.inspect(io)
      io << ", common_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the retry behavior in case Firehose is unable to deliver data
  # to the specified HTTP endpoint destination, or if it doesn't receive a
  # valid acknowledgment of receipt from the specified HTTP endpoint
  # destination.
  class HttpEndpointRetryOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total amount of time that Firehose spends on retries. This
    # duration starts after the initial attempt to send data to the custom
    # destination via HTTPS endpoint fails. It doesn't include the periods
    # during which Firehose waits for acknowledgment from the specified
    # destination after each attempt.
    member duration_in_seconds : ::Int32, "DurationInSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::HttpEndpointS3BackupMode, HttpEndpointS3BackupMode,
    {FailedDataOnly, "FailedDataOnly", ""},
    {AllData, "AllData", ""},
  )

  # Specifies the destination configure settings for Apache Iceberg Table.
  class IcebergDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to be assumed by
    # Firehose for calling Apache Iceberg Tables.
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # Configuration describing where the destination Apache Iceberg Tables
    # are persisted.
    member catalog_configuration : AWS::Firehose::CatalogConfiguration, "CatalogConfiguration", required: true

    # **Required.**
    member s3_configuration : AWS::Firehose::S3DestinationConfiguration, "S3Configuration", required: true

    # Provides a list of `DestinationTableConfigurations` which Firehose
    # uses to deliver data to Apache Iceberg Tables. Firehose will write
    # data with insert if table specific configuration is not provided here.
    member destination_table_configuration_list : ::Array(AWS::Firehose::DestinationTableConfiguration), "DestinationTableConfigurationList"

    # The configuration to enable automatic schema evolution.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member schema_evolution_configuration : AWS::Firehose::SchemaEvolutionConfiguration, "SchemaEvolutionConfiguration"

    # The configuration to enable automatic table creation.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member table_creation_configuration : AWS::Firehose::TableCreationConfiguration, "TableCreationConfiguration"

    member buffering_hints : AWS::Firehose::BufferingHints, "BufferingHints"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # Describes how Firehose will backup records. Currently,S3 backup only
    # supports `FailedDataOnly`.
    member s3_backup_mode : (AWS::Firehose::IcebergS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::IcebergS3BackupMode

    member retry_options : AWS::Firehose::RetryOptions, "RetryOptions"

    # Describes whether all incoming data for this delivery stream will be
    # append only (inserts only and not for updates and deletes) for Iceberg
    # delivery. This feature is only applicable for Apache Iceberg Tables.
    #
    # The default value is false. If you set this value to true, Firehose
    # automatically increases the throughput limit of a stream based on the
    # throttling levels of the stream. If you set this parameter to true for
    # a stream with updates and deletes, you will see out of order delivery.
    member append_only : ::Bool, "AppendOnly"

    define_shape_methods
  end

  # Describes a destination in Apache Iceberg Tables.
  class IcebergDestinationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides a list of `DestinationTableConfigurations` which Firehose
    # uses to deliver data to Apache Iceberg Tables. Firehose will write
    # data with insert if table specific configuration is not provided here.
    member destination_table_configuration_list : ::Array(AWS::Firehose::DestinationTableConfiguration), "DestinationTableConfigurationList"

    # The description of automatic schema evolution configuration.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member schema_evolution_configuration : AWS::Firehose::SchemaEvolutionConfiguration, "SchemaEvolutionConfiguration"

    # The description of table creation configuration.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member table_creation_configuration : AWS::Firehose::TableCreationConfiguration, "TableCreationConfiguration"

    member buffering_hints : AWS::Firehose::BufferingHints, "BufferingHints"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # Describes how Firehose will backup records. Currently,Firehose only
    # supports `FailedDataOnly`.
    member s3_backup_mode : (AWS::Firehose::IcebergS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::IcebergS3BackupMode

    member retry_options : AWS::Firehose::RetryOptions, "RetryOptions"

    # The Amazon Resource Name (ARN) of the IAM role to be assumed by
    # Firehose for calling Apache Iceberg Tables.
    member role_arn : ::String, "RoleARN"

    # Describes whether all incoming data for this delivery stream will be
    # append only (inserts only and not for updates and deletes) for Iceberg
    # delivery. This feature is only applicable for Apache Iceberg Tables.
    #
    # The default value is false. If you set this value to true, Firehose
    # automatically increases the throughput limit of a stream based on the
    # throttling levels of the stream. If you set this parameter to true for
    # a stream with updates and deletes, you will see out of order delivery.
    member append_only : ::Bool, "AppendOnly"

    # Configuration describing where the destination Iceberg tables are
    # persisted.
    member catalog_configuration : AWS::Firehose::CatalogConfiguration, "CatalogConfiguration"

    member s3_destination_description : AWS::Firehose::S3DestinationDescription, "S3DestinationDescription"

    define_shape_methods
  end

  # Describes an update for a destination in Apache Iceberg Tables.
  class IcebergDestinationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides a list of `DestinationTableConfigurations` which Firehose
    # uses to deliver data to Apache Iceberg Tables. Firehose will write
    # data with insert if table specific configuration is not provided here.
    member destination_table_configuration_list : ::Array(AWS::Firehose::DestinationTableConfiguration), "DestinationTableConfigurationList"

    # The configuration to enable automatic schema evolution.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member schema_evolution_configuration : AWS::Firehose::SchemaEvolutionConfiguration, "SchemaEvolutionConfiguration"

    # The configuration to enable automatic table creation.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member table_creation_configuration : AWS::Firehose::TableCreationConfiguration, "TableCreationConfiguration"

    member buffering_hints : AWS::Firehose::BufferingHints, "BufferingHints"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # Describes how Firehose will backup records. Currently,Firehose only
    # supports `FailedDataOnly`.
    member s3_backup_mode : (AWS::Firehose::IcebergS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::IcebergS3BackupMode

    member retry_options : AWS::Firehose::RetryOptions, "RetryOptions"

    # The Amazon Resource Name (ARN) of the IAM role to be assumed by
    # Firehose for calling Apache Iceberg Tables.
    member role_arn : ::String, "RoleARN"

    # Describes whether all incoming data for this delivery stream will be
    # append only (inserts only and not for updates and deletes) for Iceberg
    # delivery. This feature is only applicable for Apache Iceberg Tables.
    #
    # The default value is false. If you set this value to true, Firehose
    # automatically increases the throughput limit of a stream based on the
    # throttling levels of the stream. If you set this parameter to true for
    # a stream with updates and deletes, you will see out of order delivery.
    member append_only : ::Bool, "AppendOnly"

    # Configuration describing where the destination Iceberg tables are
    # persisted.
    member catalog_configuration : AWS::Firehose::CatalogConfiguration, "CatalogConfiguration"

    member s3_configuration : AWS::Firehose::S3DestinationConfiguration, "S3Configuration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::IcebergS3BackupMode, IcebergS3BackupMode,
    {FailedDataOnly, "FailedDataOnly", ""},
    {AllData, "AllData", ""},
  )

  # Specifies the deserializer you want to use to convert the format of the
  # input data. This parameter is required if `Enabled` is set to true.
  class InputFormatConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies which deserializer to use. You can choose either the Apache
    # Hive JSON SerDe or the OpenX JSON SerDe. If both are non-null, the
    # server rejects the request.
    member deserializer : AWS::Firehose::Deserializer, "Deserializer"

    define_shape_methods
  end

  struct InvalidArgumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified input parameter has a value that is not valid.
  class InvalidArgumentException < ServiceError
    json_error InvalidArgumentExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidKMSResourceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "code"

    member message : ::String, "message"

    define_shape_methods
  end

  # Firehose throws this exception when an attempt to put records or to
  # start or stop Firehose stream encryption fails. This happens when the
  # KMS service throws one of the following exception types:
  # `AccessDeniedException`, `InvalidStateException`, `DisabledException`,
  # or `NotFoundException`.
  class InvalidKMSResourceException < ServiceError
    json_error InvalidKMSResourceExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidSourceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "code"

    member message : ::String, "message"

    define_shape_methods
  end

  # Only requests from CloudWatch Logs are supported when CloudWatch Logs
  # decompression is enabled.
  class InvalidSourceException < ServiceError
    json_error InvalidSourceExceptionPayload, message: message, message_key: "message"
  end

  # Describes an encryption key for a destination in Amazon S3.
  class KMSEncryptionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the encryption key. Must belong to
    # the same Amazon Web Services Region as the destination Amazon S3
    # bucket. For more information, see [Amazon Resource Names (ARNs) and
    # Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member awskms_key_arn : ::String, "AWSKMSKeyARN", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::KeyType, KeyType,
    {AwsOwnedCmk, "AWS_OWNED_CMK", ""},
    {CustomerManagedCmk, "CUSTOMER_MANAGED_CMK", ""},
  )

  # The stream and role Amazon Resource Names (ARNs) for a Kinesis data
  # stream used as the source for a Firehose stream.
  class KinesisStreamSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the source Kinesis data stream. For more information, see
    # [Amazon Kinesis Data Streams ARN
    # Format](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-kinesis-streams).
    member kinesis_stream_arn : ::String, "KinesisStreamARN", required: true

    # **Required.**
    # The ARN of the role that provides access to the source Kinesis data
    # stream. For more information, see [Amazon Web Services Identity and
    # Access Management (IAM) ARN
    # Format](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-iam).
    member role_arn : ::String, "RoleARN", required: true

    define_shape_methods
  end

  # Details about a Kinesis data stream used as the source for a Firehose
  # stream.
  class KinesisStreamSourceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the source Kinesis data stream. For
    # more information, see [Amazon Kinesis Data Streams ARN
    # Format](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-kinesis-streams).
    member kinesis_stream_arn : ::String, "KinesisStreamARN"

    # The ARN of the role used by the source Kinesis data stream. For more
    # information, see [Amazon Web Services Identity and Access Management
    # (IAM) ARN
    # Format](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-iam).
    member role_arn : ::String, "RoleARN"

    # Firehose starts retrieving records from the Kinesis data stream
    # starting with this timestamp.
    member delivery_start_timestamp : ::Time, "DeliveryStartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # You have already reached the limit for a requested resource.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListDeliveryStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of Firehose streams to list. The default value is
    # 10.
    member limit : ::Int32, "Limit"

    # The Firehose stream type. This can be one of the following values:
    #
    # - `DirectPut`: Provider applications access the Firehose stream
    #   directly.
    # - `KinesisStreamAsSource`: The Firehose stream uses a Kinesis data
    #   stream as a source.
    #
    # This parameter is optional. If this parameter is omitted, Firehose
    # streams of all types are returned.
    member delivery_stream_type : (AWS::Firehose::DeliveryStreamType | ::String), "DeliveryStreamType", converter: AWS::Firehose::Converters::DeliveryStreamType

    # The list of Firehose streams returned by this call to
    # `ListDeliveryStreams` will start with the Firehose stream whose name
    # comes alphabetically immediately after the name you specify in
    # `ExclusiveStartDeliveryStreamName`.
    member exclusive_start_delivery_stream_name : ::String, "ExclusiveStartDeliveryStreamName"

    define_shape_methods
  end

  class ListDeliveryStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names of the Firehose streams.
    member delivery_stream_names : ::Array(::String), "DeliveryStreamNames", required: true

    # **Required.**
    # Indicates whether there are more Firehose streams available to list.
    member has_more_delivery_streams : ::Bool, "HasMoreDeliveryStreams", required: true

    define_shape_methods
  end

  class ListTagsForDeliveryStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Firehose stream whose tags you want to list.
    member delivery_stream_name : ::String, "DeliveryStreamName", required: true

    # The key to use as the starting point for the list of tags. If you set
    # this parameter, `ListTagsForDeliveryStream` gets all tags that occur
    # after `ExclusiveStartTagKey`.
    member exclusive_start_tag_key : ::String, "ExclusiveStartTagKey"

    # The number of tags to return. If this number is less than the total
    # number of tags associated with the Firehose stream, `HasMoreTags` is
    # set to `true` in the response. To list additional tags, set
    # `ExclusiveStartTagKey` to the last key in the response.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListTagsForDeliveryStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of tags associated with `DeliveryStreamName`, starting with the
    # first tag after `ExclusiveStartTagKey` and up to the specified
    # `Limit`.
    member tags : ::Array(AWS::Firehose::Tag), "Tags", required: true

    # **Required.**
    # If this is `true` in the response, more tags are available. To list
    # the remaining tags, set `ExclusiveStartTagKey` to the key of the last
    # tag returned and call `ListTagsForDeliveryStream` again.
    member has_more_tags : ::Bool, "HasMoreTags", required: true

    define_shape_methods
  end

  # The configuration for the Amazon MSK cluster to be used as the source
  # for a delivery stream.
  class MSKSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Amazon MSK cluster.
    member msk_cluster_arn : ::String, "MSKClusterARN", required: true

    # **Required.**
    # The topic name within the Amazon MSK cluster.
    member topic_name : ::String, "TopicName", required: true

    # **Required.**
    # The authentication configuration of the Amazon MSK cluster.
    member authentication_configuration : AWS::Firehose::AuthenticationConfiguration, "AuthenticationConfiguration", required: true

    # The start date and time in UTC for the offset position within your MSK
    # topic from where Firehose begins to read. By default, this is set to
    # timestamp when Firehose becomes Active.
    #
    # If you want to create a Firehose stream with Earliest start position
    # from SDK or CLI, you need to set the `ReadFromTimestamp` parameter to
    # Epoch (1970-01-01T00:00:00Z).
    member read_from_timestamp : ::Time, "ReadFromTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Details about the Amazon MSK cluster used as the source for a Firehose
  # stream.
  class MSKSourceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Amazon MSK cluster.
    member msk_cluster_arn : ::String, "MSKClusterARN"

    # The topic name within the Amazon MSK cluster.
    member topic_name : ::String, "TopicName"

    # The authentication configuration of the Amazon MSK cluster.
    member authentication_configuration : AWS::Firehose::AuthenticationConfiguration, "AuthenticationConfiguration"

    # Firehose starts retrieving records from the topic within the Amazon
    # MSK cluster starting with this timestamp.
    member delivery_start_timestamp : ::Time, "DeliveryStartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The start date and time in UTC for the offset position within your MSK
    # topic from where Firehose begins to read. By default, this is set to
    # timestamp when Firehose becomes Active.
    #
    # If you want to create a Firehose stream with Earliest start position
    # from SDK or CLI, you need to set the `ReadFromTimestampUTC` parameter
    # to Epoch (1970-01-01T00:00:00Z).
    member read_from_timestamp : ::Time, "ReadFromTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::NoEncryptionConfig, NoEncryptionConfig,
    {NoEncryption, "NoEncryption", ""},
  )

  # The OpenX SerDe. Used by Firehose for deserializing data, which means
  # converting it from the JSON format in preparation for serializing it to
  # the Parquet or ORC format. This is one of two deserializers you can
  # choose, depending on which one offers the functionality you need. The
  # other option is the native Hive / HCatalog JsonSerDe.
  class OpenXJsonSerDe
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When set to `true`, specifies that the names of the keys include dots
    # and that you want Firehose to replace them with underscores. This is
    # useful because Apache Hive does not allow dots in column names. For
    # example, if the JSON contains a key whose name is "a.b", you can
    # define the column name to be "a_b" when using this option.
    #
    # The default is `false`.
    member convert_dots_in_json_keys_to_underscores : ::Bool, "ConvertDotsInJsonKeysToUnderscores"

    # When set to `true`, which is the default, Firehose converts JSON keys
    # to lowercase before deserializing them.
    member case_insensitive : ::Bool, "CaseInsensitive"

    # Maps column names to JSON keys that aren't identical to the column
    # names. This is useful when the JSON contains keys that are Hive
    # keywords. For example, `timestamp` is a Hive keyword. If you have a
    # JSON key named `timestamp`, set this parameter to `{"ts":
    # "timestamp"}` to map this key to a column named `ts`.
    member column_to_json_key_mappings : ::Hash(::String, ::String), "ColumnToJsonKeyMappings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::OrcCompression, OrcCompression,
    {None, "NONE", ""},
    {Zlib, "ZLIB", ""},
    {Snappy, "SNAPPY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Firehose::OrcFormatVersion, OrcFormatVersion,
    {V011, "V0_11", ""},
    {V012, "V0_12", ""},
  )

  # A serializer to use for converting data to the ORC format before storing
  # it in Amazon S3. For more information, see [Apache
  # ORC](https://orc.apache.org/docs/).
  class OrcSerDe
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of bytes in each stripe. The default is 64 MiB and the
    # minimum is 8 MiB.
    member stripe_size_bytes : ::Int32, "StripeSizeBytes"

    # The Hadoop Distributed File System (HDFS) block size. This is useful
    # if you intend to copy the data from Amazon S3 to HDFS before querying.
    # The default is 256 MiB and the minimum is 64 MiB. Firehose uses this
    # value for padding calculations.
    member block_size_bytes : ::Int32, "BlockSizeBytes"

    # The number of rows between index entries. The default is 10,000 and
    # the minimum is 1,000.
    member row_index_stride : ::Int32, "RowIndexStride"

    # Set this to `true` to indicate that you want stripes to be padded to
    # the HDFS block boundaries. This is useful if you intend to copy the
    # data from Amazon S3 to HDFS before querying. The default is `false`.
    member enable_padding : ::Bool, "EnablePadding"

    # A number between 0 and 1 that defines the tolerance for block padding
    # as a decimal fraction of stripe size. The default value is 0.05, which
    # means 5 percent of stripe size.
    #
    # For the default values of 64 MiB ORC stripes and 256 MiB HDFS blocks,
    # the default block padding tolerance of 5 percent reserves a maximum of
    # 3.2 MiB for padding within the 256 MiB block. In such a case, if the
    # available size within the block is more than 3.2 MiB, a new, smaller
    # stripe is inserted to fit within that space. This ensures that no
    # stripe crosses block boundaries and causes remote reads within a
    # node-local task.
    #
    # Firehose ignores this parameter when OrcSerDe$EnablePadding is
    # `false`.
    member padding_tolerance : ::Float64, "PaddingTolerance", converter: AWS::JSON::Float64Converter

    # The compression code to use over data blocks. The default is `SNAPPY`.
    member compression : (AWS::Firehose::OrcCompression | ::String), "Compression", converter: AWS::Firehose::Converters::OrcCompression

    # The column names for which you want Firehose to create bloom filters.
    # The default is `null`.
    member bloom_filter_columns : ::Array(::String), "BloomFilterColumns"

    # The Bloom filter false positive probability (FPP). The lower the FPP,
    # the bigger the Bloom filter. The default value is 0.05, the minimum is
    # 0, and the maximum is 1.
    member bloom_filter_false_positive_probability : ::Float64, "BloomFilterFalsePositiveProbability", converter: AWS::JSON::Float64Converter

    # Represents the fraction of the total number of non-null rows. To turn
    # off dictionary encoding, set this fraction to a number that is less
    # than the number of distinct keys in a dictionary. To always use
    # dictionary encoding, set this threshold to 1.
    member dictionary_key_threshold : ::Float64, "DictionaryKeyThreshold", converter: AWS::JSON::Float64Converter

    # The version of the file to write. The possible values are `V0_11` and
    # `V0_12`. The default is `V0_12`.
    member format_version : (AWS::Firehose::OrcFormatVersion | ::String), "FormatVersion", converter: AWS::Firehose::Converters::OrcFormatVersion

    define_shape_methods
  end

  # Specifies the serializer that you want Firehose to use to convert the
  # format of your data before it writes it to Amazon S3. This parameter is
  # required if `Enabled` is set to true.
  class OutputFormatConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies which serializer to use. You can choose either the ORC SerDe
    # or the Parquet SerDe. If both are non-null, the server rejects the
    # request.
    member serializer : AWS::Firehose::Serializer, "Serializer"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::ParquetCompression, ParquetCompression,
    {Uncompressed, "UNCOMPRESSED", ""},
    {Gzip, "GZIP", ""},
    {Snappy, "SNAPPY", ""},
  )

  # A serializer to use for converting data to the Parquet format before
  # storing it in Amazon S3. For more information, see [Apache
  # Parquet](https://parquet.apache.org/docs/).
  class ParquetSerDe
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Hadoop Distributed File System (HDFS) block size. This is useful
    # if you intend to copy the data from Amazon S3 to HDFS before querying.
    # The default is 256 MiB and the minimum is 64 MiB. Firehose uses this
    # value for padding calculations.
    member block_size_bytes : ::Int32, "BlockSizeBytes"

    # The Parquet page size. Column chunks are divided into pages. A page is
    # conceptually an indivisible unit (in terms of compression and
    # encoding). The minimum value is 64 KiB and the default is 1 MiB.
    member page_size_bytes : ::Int32, "PageSizeBytes"

    # The compression code to use over data blocks. The possible values are
    # `UNCOMPRESSED`, `SNAPPY`, and `GZIP`, with the default being `SNAPPY`.
    # Use `SNAPPY` for higher decompression speed. Use `GZIP` if the
    # compression ratio is more important than speed.
    member compression : (AWS::Firehose::ParquetCompression | ::String), "Compression", converter: AWS::Firehose::Converters::ParquetCompression

    # Indicates whether to enable dictionary compression.
    member enable_dictionary_compression : ::Bool, "EnableDictionaryCompression"

    # The maximum amount of padding to apply. This is useful if you intend
    # to copy the data from Amazon S3 to HDFS before querying. The default
    # is 0.
    member max_padding_bytes : ::Int32, "MaxPaddingBytes"

    # Indicates the version of row format to output. The possible values are
    # `V1` and `V2`. The default is `V1`.
    member writer_version : (AWS::Firehose::ParquetWriterVersion | ::String), "WriterVersion", converter: AWS::Firehose::Converters::ParquetWriterVersion

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::ParquetWriterVersion, ParquetWriterVersion,
    {V1, "V1", ""},
    {V2, "V2", ""},
  )

  # Represents a single field in a `PartitionSpec`.
  #
  # Amazon Data Firehose is in preview release and is subject to change.
  class PartitionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The column name to be configured in partition spec.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member source_name : ::String, "SourceName", required: true

    define_shape_methods
  end

  # Represents how to produce partition data for a table. Partition data is
  # produced by transforming columns in a table. Each column transform is
  # represented by a named `PartitionField`.
  #
  # Here is an example of the schema in JSON.
  #
  # `"partitionSpec": { "identity": [ {"sourceName": "column1"},
  # {"sourceName": "column2"}, {"sourceName": "column3"} ] }`
  #
  # Amazon Data Firehose is in preview release and is subject to change.
  class PartitionSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of identity
    # [transforms](https://iceberg.apache.org/spec/#partition-transforms)
    # that performs an identity transformation. The transform takes the
    # source value, and does not modify it. Result type is the source type.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member identity : ::Array(AWS::Firehose::PartitionField), "Identity"

    define_shape_methods
  end

  # Describes a data processing configuration.
  class ProcessingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Enables or disables data processing.
    member enabled : ::Bool, "Enabled"

    # The data processors.
    member processors : ::Array(AWS::Firehose::Processor), "Processors"

    define_shape_methods
  end

  # Describes a data processor.
  #
  # **Note:**
  #
  # If you want to add a new line delimiter between records in objects that
  # are delivered to Amazon S3, choose `AppendDelimiterToRecord` as a
  # processor type. You don’t have to put a processor parameter when you
  # select `AppendDelimiterToRecord`.
  class Processor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of processor.
    member type_ : (AWS::Firehose::ProcessorType | ::String), "Type", converter: AWS::Firehose::Converters::ProcessorType, required: true

    # The processor parameters.
    member parameters : ::Array(AWS::Firehose::ProcessorParameter), "Parameters"

    define_shape_methods
  end

  # Describes the processor parameter.
  class ProcessorParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter. Currently the following default values are
    # supported: 3 for `NumberOfRetries` and 60 for the
    # `BufferIntervalInSeconds`. The `BufferSizeInMBs` ranges between 0.2 MB
    # and up to 3MB. The default buffering hint is 1MB for all destinations,
    # except Splunk. For Splunk, the default buffering hint is 256 KB.
    member parameter_name : (AWS::Firehose::ProcessorParameterName | ::String), "ParameterName", converter: AWS::Firehose::Converters::ProcessorParameterName, required: true

    # **Required.**
    # The parameter value.
    member parameter_value : ::String, "ParameterValue", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::ProcessorParameterName, ProcessorParameterName,
    {LambdaArn, "LambdaArn", ""},
    {LambdaNumberOfRetries, "NumberOfRetries", ""},
    {MetadataExtractionQuery, "MetadataExtractionQuery", ""},
    {JsonParsingEngine, "JsonParsingEngine", ""},
    {RoleArn, "RoleArn", ""},
    {BufferSizeInMb, "BufferSizeInMBs", ""},
    {BufferIntervalInSeconds, "BufferIntervalInSeconds", ""},
    {SubRecordType, "SubRecordType", ""},
    {Delimiter, "Delimiter", ""},
    {CompressionFormat, "CompressionFormat", ""},
    {DataMessageExtraction, "DataMessageExtraction", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Firehose::ProcessorType, ProcessorType,
    {RecordDeAggregation, "RecordDeAggregation", ""},
    {Decompression, "Decompression", ""},
    {CloudWatchLogProcessing, "CloudWatchLogProcessing", ""},
    {Lambda, "Lambda", ""},
    {MetadataExtraction, "MetadataExtraction", ""},
    {AppendDelimiterToRecord, "AppendDelimiterToRecord", ""},
  )

  class PutRecordBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Firehose stream.
    member delivery_stream_name : ::String, "DeliveryStreamName", required: true

    # **Required.**
    # One or more records.
    member records : ::Array(AWS::Firehose::Record), "Records", required: true

    define_shape_methods
  end

  class PutRecordBatchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of records that might have failed processing. This number
    # might be greater than 0 even if the PutRecordBatch call succeeds.
    # Check `FailedPutCount` to determine whether there are records that you
    # need to resend.
    member failed_put_count : ::Int32, "FailedPutCount", required: true

    # **Required.**
    # The results array. For each record, the index of the response element
    # is the same as the index used in the request array.
    member request_responses : ::Array(AWS::Firehose::PutRecordBatchResponseEntry), "RequestResponses", required: true

    # Indicates whether server-side encryption (SSE) was enabled during this
    # operation.
    member encrypted : ::Bool, "Encrypted"

    define_shape_methods
  end

  # Contains the result for an individual record from a PutRecordBatch
  # request. If the record is successfully added to your Firehose stream, it
  # receives a record ID. If the record fails to be added to your Firehose
  # stream, the result includes an error code and an error message.
  class PutRecordBatchResponseEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the record.
    member record_id : ::String, "RecordId"

    # The error code for an individual record result.
    member error_code : ::String, "ErrorCode"

    # The error message for an individual record result.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class PutRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Firehose stream.
    member delivery_stream_name : ::String, "DeliveryStreamName", required: true

    # **Required.**
    # The record.
    member record : AWS::Firehose::Record, "Record", required: true

    define_shape_methods
  end

  class PutRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the record.
    member record_id : ::String, "RecordId", required: true

    # Indicates whether server-side encryption (SSE) was enabled during this
    # operation.
    member encrypted : ::Bool, "Encrypted"

    define_shape_methods
  end

  # The unit of data in a Firehose stream.
  class Record
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data blob, which is base64-encoded when the blob is serialized.
    # The maximum size of the data blob, before base64-encoding, is 1,000
    # KiB.
    member data : ::Bytes, "Data", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  # Describes the configuration of a destination in Amazon Redshift.
  class RedshiftDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services credentials.
    # For more information, see [Amazon Resource Names (ARNs) and Amazon Web
    # Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # The database connection string.
    member cluster_jdbcurl : ::String, "ClusterJDBCURL", required: true

    # **Required.**
    # The `COPY` command.
    member copy_command : AWS::Firehose::CopyCommand, "CopyCommand", required: true

    # **Required.**
    # The configuration for the intermediate Amazon S3 location from which
    # Amazon Redshift obtains data. Restrictions are described in the topic
    # for CreateDeliveryStream.
    #
    # The compression formats `SNAPPY` or `ZIP` cannot be specified in
    # `RedshiftDestinationConfiguration.S3Configuration` because the Amazon
    # Redshift `COPY` operation that reads from the S3 bucket doesn't
    # support these compression formats.
    member s3_configuration : AWS::Firehose::S3DestinationConfiguration, "S3Configuration", required: true

    # The name of the user.
    member username : ::String, "Username"

    # The user password.
    member password : ::String, "Password"

    # The retry behavior in case Firehose is unable to deliver documents to
    # Amazon Redshift. Default value is 3600 (60 minutes).
    member retry_options : AWS::Firehose::RedshiftRetryOptions, "RetryOptions"

    # The data processing configuration.
    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # The Amazon S3 backup mode. After you create a Firehose stream, you can
    # update it to enable Amazon S3 backup if it is disabled. If backup is
    # enabled, you can't update the Firehose stream to disable it.
    member s3_backup_mode : (AWS::Firehose::RedshiftS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::RedshiftS3BackupMode

    # The configuration for backup in Amazon S3.
    member s3_backup_configuration : AWS::Firehose::S3DestinationConfiguration, "S3BackupConfiguration"

    # The CloudWatch logging options for your Firehose stream.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # The configuration that defines how you access secrets for Amazon
    # Redshift.
    member secrets_manager_configuration : AWS::Firehose::SecretsManagerConfiguration, "SecretsManagerConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role_arn="
      @role_arn.inspect(io)
      io << ", cluster_jdbcurl="
      @cluster_jdbcurl.inspect(io)
      io << ", copy_command="
      @copy_command.inspect(io)
      io << ", s3_configuration="
      @s3_configuration.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", password="
      io << "[REDACTED]"
      io << ", retry_options="
      @retry_options.inspect(io)
      io << ", processing_configuration="
      @processing_configuration.inspect(io)
      io << ", s3_backup_mode="
      @s3_backup_mode.inspect(io)
      io << ", s3_backup_configuration="
      @s3_backup_configuration.inspect(io)
      io << ", cloud_watch_logging_options="
      @cloud_watch_logging_options.inspect(io)
      io << ", secrets_manager_configuration="
      @secrets_manager_configuration.inspect(io)
      io << ">"
    end
  end

  # Describes a destination in Amazon Redshift.
  class RedshiftDestinationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services credentials.
    # For more information, see [Amazon Resource Names (ARNs) and Amazon Web
    # Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # The database connection string.
    member cluster_jdbcurl : ::String, "ClusterJDBCURL", required: true

    # **Required.**
    # The `COPY` command.
    member copy_command : AWS::Firehose::CopyCommand, "CopyCommand", required: true

    # **Required.**
    # The Amazon S3 destination.
    member s3_destination_description : AWS::Firehose::S3DestinationDescription, "S3DestinationDescription", required: true

    # The name of the user.
    member username : ::String, "Username"

    # The retry behavior in case Firehose is unable to deliver documents to
    # Amazon Redshift. Default value is 3600 (60 minutes).
    member retry_options : AWS::Firehose::RedshiftRetryOptions, "RetryOptions"

    # The data processing configuration.
    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # The Amazon S3 backup mode.
    member s3_backup_mode : (AWS::Firehose::RedshiftS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::RedshiftS3BackupMode

    # The configuration for backup in Amazon S3.
    member s3_backup_description : AWS::Firehose::S3DestinationDescription, "S3BackupDescription"

    # The Amazon CloudWatch logging options for your Firehose stream.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # The configuration that defines how you access secrets for Amazon
    # Redshift.
    member secrets_manager_configuration : AWS::Firehose::SecretsManagerConfiguration, "SecretsManagerConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role_arn="
      @role_arn.inspect(io)
      io << ", cluster_jdbcurl="
      @cluster_jdbcurl.inspect(io)
      io << ", copy_command="
      @copy_command.inspect(io)
      io << ", s3_destination_description="
      @s3_destination_description.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", retry_options="
      @retry_options.inspect(io)
      io << ", processing_configuration="
      @processing_configuration.inspect(io)
      io << ", s3_backup_mode="
      @s3_backup_mode.inspect(io)
      io << ", s3_backup_description="
      @s3_backup_description.inspect(io)
      io << ", cloud_watch_logging_options="
      @cloud_watch_logging_options.inspect(io)
      io << ", secrets_manager_configuration="
      @secrets_manager_configuration.inspect(io)
      io << ">"
    end
  end

  # Describes an update for a destination in Amazon Redshift.
  class RedshiftDestinationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Web Services credentials.
    # For more information, see [Amazon Resource Names (ARNs) and Amazon Web
    # Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member role_arn : ::String, "RoleARN"

    # The database connection string.
    member cluster_jdbcurl : ::String, "ClusterJDBCURL"

    # The `COPY` command.
    member copy_command : AWS::Firehose::CopyCommand, "CopyCommand"

    # The name of the user.
    member username : ::String, "Username"

    # The user password.
    member password : ::String, "Password"

    # The retry behavior in case Firehose is unable to deliver documents to
    # Amazon Redshift. Default value is 3600 (60 minutes).
    member retry_options : AWS::Firehose::RedshiftRetryOptions, "RetryOptions"

    # The Amazon S3 destination.
    #
    # The compression formats `SNAPPY` or `ZIP` cannot be specified in
    # `RedshiftDestinationUpdate.S3Update` because the Amazon Redshift
    # `COPY` operation that reads from the S3 bucket doesn't support these
    # compression formats.
    member s3_update : AWS::Firehose::S3DestinationUpdate, "S3Update"

    # The data processing configuration.
    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # You can update a Firehose stream to enable Amazon S3 backup if it is
    # disabled. If backup is enabled, you can't update the Firehose stream
    # to disable it.
    member s3_backup_mode : (AWS::Firehose::RedshiftS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::RedshiftS3BackupMode

    # The Amazon S3 destination for backup.
    member s3_backup_update : AWS::Firehose::S3DestinationUpdate, "S3BackupUpdate"

    # The Amazon CloudWatch logging options for your Firehose stream.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # The configuration that defines how you access secrets for Amazon
    # Redshift.
    member secrets_manager_configuration : AWS::Firehose::SecretsManagerConfiguration, "SecretsManagerConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role_arn="
      @role_arn.inspect(io)
      io << ", cluster_jdbcurl="
      @cluster_jdbcurl.inspect(io)
      io << ", copy_command="
      @copy_command.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", password="
      io << "[REDACTED]"
      io << ", retry_options="
      @retry_options.inspect(io)
      io << ", s3_update="
      @s3_update.inspect(io)
      io << ", processing_configuration="
      @processing_configuration.inspect(io)
      io << ", s3_backup_mode="
      @s3_backup_mode.inspect(io)
      io << ", s3_backup_update="
      @s3_backup_update.inspect(io)
      io << ", cloud_watch_logging_options="
      @cloud_watch_logging_options.inspect(io)
      io << ", secrets_manager_configuration="
      @secrets_manager_configuration.inspect(io)
      io << ">"
    end
  end

  # Configures retry behavior in case Firehose is unable to deliver
  # documents to Amazon Redshift.
  class RedshiftRetryOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The length of time during which Firehose retries delivery after a
    # failure, starting from the initial request and including the first
    # attempt. The default value is 3600 seconds (60 minutes). Firehose does
    # not retry if the value of `DurationInSeconds` is 0 (zero) or if the
    # first delivery attempt takes longer than the current value.
    member duration_in_seconds : ::Int32, "DurationInSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::RedshiftS3BackupMode, RedshiftS3BackupMode,
    {Disabled, "Disabled", ""},
    {Enabled, "Enabled", ""},
  )

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource is already in use and not available for this operation.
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

  # The specified resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The retry behavior in case Firehose is unable to deliver data to a
  # destination.
  class RetryOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The period of time during which Firehose retries to deliver data to
    # the specified destination.
    member duration_in_seconds : ::Int32, "DurationInSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::S3BackupMode, S3BackupMode,
    {Disabled, "Disabled", ""},
    {Enabled, "Enabled", ""},
  )

  # Describes the configuration of a destination in Amazon S3.
  class S3DestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services credentials.
    # For more information, see [Amazon Resource Names (ARNs) and Amazon Web
    # Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # The ARN of the S3 bucket. For more information, see [Amazon Resource
    # Names (ARNs) and Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member bucket_arn : ::String, "BucketARN", required: true

    # The "YYYY/MM/DD/HH" time format prefix is automatically used for
    # delivered Amazon S3 files. You can also specify a custom prefix, as
    # described in [Custom Prefixes for Amazon S3
    # Objects](https://docs.aws.amazon.com/firehose/latest/dev/s3-prefixes.html).
    member prefix : ::String, "Prefix"

    # A prefix that Firehose evaluates and adds to failed records before
    # writing them to S3. This prefix appears immediately following the
    # bucket name. For information about how to specify this prefix, see
    # [Custom Prefixes for Amazon S3
    # Objects](https://docs.aws.amazon.com/firehose/latest/dev/s3-prefixes.html).
    member error_output_prefix : ::String, "ErrorOutputPrefix"

    # The buffering option. If no value is specified, `BufferingHints`
    # object default values are used.
    member buffering_hints : AWS::Firehose::BufferingHints, "BufferingHints"

    # The compression format. If no value is specified, the default is
    # `UNCOMPRESSED`.
    #
    # The compression formats `SNAPPY` or `ZIP` cannot be specified for
    # Amazon Redshift destinations because they are not supported by the
    # Amazon Redshift `COPY` operation that reads from the S3 bucket.
    member compression_format : (AWS::Firehose::CompressionFormat | ::String), "CompressionFormat", converter: AWS::Firehose::Converters::CompressionFormat

    # The encryption configuration. If no value is specified, the default is
    # no encryption.
    member encryption_configuration : AWS::Firehose::EncryptionConfiguration, "EncryptionConfiguration"

    # The CloudWatch logging options for your Firehose stream.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    define_shape_methods
  end

  # Describes a destination in Amazon S3.
  class S3DestinationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services credentials.
    # For more information, see [Amazon Resource Names (ARNs) and Amazon Web
    # Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # The ARN of the S3 bucket. For more information, see [Amazon Resource
    # Names (ARNs) and Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member bucket_arn : ::String, "BucketARN", required: true

    # **Required.**
    # The buffering option. If no value is specified, `BufferingHints`
    # object default values are used.
    member buffering_hints : AWS::Firehose::BufferingHints, "BufferingHints", required: true

    # **Required.**
    # The compression format. If no value is specified, the default is
    # `UNCOMPRESSED`.
    member compression_format : (AWS::Firehose::CompressionFormat | ::String), "CompressionFormat", converter: AWS::Firehose::Converters::CompressionFormat, required: true

    # **Required.**
    # The encryption configuration. If no value is specified, the default is
    # no encryption.
    member encryption_configuration : AWS::Firehose::EncryptionConfiguration, "EncryptionConfiguration", required: true

    # The "YYYY/MM/DD/HH" time format prefix is automatically used for
    # delivered Amazon S3 files. You can also specify a custom prefix, as
    # described in [Custom Prefixes for Amazon S3
    # Objects](https://docs.aws.amazon.com/firehose/latest/dev/s3-prefixes.html).
    member prefix : ::String, "Prefix"

    # A prefix that Firehose evaluates and adds to failed records before
    # writing them to S3. This prefix appears immediately following the
    # bucket name. For information about how to specify this prefix, see
    # [Custom Prefixes for Amazon S3
    # Objects](https://docs.aws.amazon.com/firehose/latest/dev/s3-prefixes.html).
    member error_output_prefix : ::String, "ErrorOutputPrefix"

    # The Amazon CloudWatch logging options for your Firehose stream.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    define_shape_methods
  end

  # Describes an update for a destination in Amazon S3.
  class S3DestinationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Web Services credentials.
    # For more information, see [Amazon Resource Names (ARNs) and Amazon Web
    # Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member role_arn : ::String, "RoleARN"

    # The ARN of the S3 bucket. For more information, see [Amazon Resource
    # Names (ARNs) and Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member bucket_arn : ::String, "BucketARN"

    # The "YYYY/MM/DD/HH" time format prefix is automatically used for
    # delivered Amazon S3 files. You can also specify a custom prefix, as
    # described in [Custom Prefixes for Amazon S3
    # Objects](https://docs.aws.amazon.com/firehose/latest/dev/s3-prefixes.html).
    member prefix : ::String, "Prefix"

    # A prefix that Firehose evaluates and adds to failed records before
    # writing them to S3. This prefix appears immediately following the
    # bucket name. For information about how to specify this prefix, see
    # [Custom Prefixes for Amazon S3
    # Objects](https://docs.aws.amazon.com/firehose/latest/dev/s3-prefixes.html).
    member error_output_prefix : ::String, "ErrorOutputPrefix"

    # The buffering option. If no value is specified, `BufferingHints`
    # object default values are used.
    member buffering_hints : AWS::Firehose::BufferingHints, "BufferingHints"

    # The compression format. If no value is specified, the default is
    # `UNCOMPRESSED`.
    #
    # The compression formats `SNAPPY` or `ZIP` cannot be specified for
    # Amazon Redshift destinations because they are not supported by the
    # Amazon Redshift `COPY` operation that reads from the S3 bucket.
    member compression_format : (AWS::Firehose::CompressionFormat | ::String), "CompressionFormat", converter: AWS::Firehose::Converters::CompressionFormat

    # The encryption configuration. If no value is specified, the default is
    # no encryption.
    member encryption_configuration : AWS::Firehose::EncryptionConfiguration, "EncryptionConfiguration"

    # The CloudWatch logging options for your Firehose stream.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::SSLMode, SSLMode,
    {Disabled, "Disabled", ""},
    {Enabled, "Enabled", ""},
  )

  # Specifies the schema to which you want Firehose to configure your data
  # before it writes it to Amazon S3. This parameter is required if
  # `Enabled` is set to true.
  class SchemaConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The role that Firehose can use to access Amazon Web Services Glue.
    # This role must be in the same account you use for Firehose.
    # Cross-account roles aren't allowed.
    #
    # **Important:**
    #
    # If the `SchemaConfiguration` request parameter is used as part of
    # invoking the `CreateDeliveryStream` API, then the `RoleARN` property
    # is required and its value must be specified.
    member role_arn : ::String, "RoleARN"

    # The ID of the Amazon Web Services Glue Data Catalog. If you don't
    # supply this, the Amazon Web Services account ID is used by default.
    member catalog_id : ::String, "CatalogId"

    # Specifies the name of the Amazon Web Services Glue database that
    # contains the schema for the output data.
    #
    # **Important:**
    #
    # If the `SchemaConfiguration` request parameter is used as part of
    # invoking the `CreateDeliveryStream` API, then the `DatabaseName`
    # property is required and its value must be specified.
    member database_name : ::String, "DatabaseName"

    # Specifies the Amazon Web Services Glue table that contains the column
    # information that constitutes your data schema.
    #
    # **Important:**
    #
    # If the `SchemaConfiguration` request parameter is used as part of
    # invoking the `CreateDeliveryStream` API, then the `TableName` property
    # is required and its value must be specified.
    member table_name : ::String, "TableName"

    # If you don't specify an Amazon Web Services Region, the default is the
    # current Region.
    member region : ::String, "Region"

    # Specifies the table version for the output data schema. If you don't
    # specify this version ID, or if you set it to `LATEST`, Firehose uses
    # the most recent version. This means that any updates to the table are
    # automatically picked up.
    member version_id : ::String, "VersionId"

    define_shape_methods
  end

  # The configuration to enable schema evolution.
  #
  # Amazon Data Firehose is in preview release and is subject to change.
  class SchemaEvolutionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify whether you want to enable schema evolution.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member enabled : ::Bool, "Enabled", required: true

    define_shape_methods
  end

  # The structure that defines how Firehose accesses the secret.
  class SecretsManagerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether you want to use the secrets manager feature. When
    # set as `True` the secrets manager configuration overwrites the
    # existing secrets in the destination configuration. When it's set to
    # `False` Firehose falls back to the credentials in the destination
    # configuration.
    member enabled : ::Bool, "Enabled", required: true

    # The ARN of the secret that stores your credentials. It must be in the
    # same region as the Firehose stream and the role. The secret ARN can
    # reside in a different account than the Firehose stream and role as
    # Firehose supports cross-account secret access. This parameter is
    # required when **Enabled** is set to `True`.
    member secret_arn : ::String, "SecretARN"

    # Specifies the role that Firehose assumes when calling the Secrets
    # Manager API operation. When you provide the role, it overrides any
    # destination specific role defined in the destination configuration. If
    # you do not provide the then we use the destination specific role. This
    # parameter is required for Splunk.
    member role_arn : ::String, "RoleARN"

    define_shape_methods
  end

  # The serializer that you want Firehose to use to convert data to the
  # target format before writing it to Amazon S3. Firehose supports two
  # types of serializers: the ORC SerDe and the Parquet SerDe.
  class Serializer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A serializer to use for converting data to the Parquet format before
    # storing it in Amazon S3. For more information, see [Apache
    # Parquet](https://parquet.apache.org/docs/contribution-guidelines/).
    member parquet_ser_de : AWS::Firehose::ParquetSerDe, "ParquetSerDe"

    # A serializer to use for converting data to the ORC format before
    # storing it in Amazon S3. For more information, see [Apache
    # ORC](https://orc.apache.org/docs/).
    member orc_ser_de : AWS::Firehose::OrcSerDe, "OrcSerDe"

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that provides information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The service is unavailable. Back off and retry the operation. If you
  # continue to see the exception, throughput limits for the Firehose stream
  # may have been exceeded. For more information about limits and how to
  # request an increase, see [Amazon Firehose
  # Limits](https://docs.aws.amazon.com/firehose/latest/dev/limits.html).
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::SnapshotRequestedBy, SnapshotRequestedBy,
    {User, "USER", ""},
    {Firehose, "FIREHOSE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Firehose::SnapshotStatus, SnapshotStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Suspended, "SUSPENDED", ""},
  )

  # Describes the buffering to perform before delivering data to the
  # Snowflake destination. If you do not specify any value, Firehose uses
  # the default values.
  class SnowflakeBufferingHints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Buffer incoming data to the specified size, in MBs, before delivering
    # it to the destination. The default value is 128.
    member size_in_m_bs : ::Int32, "SizeInMBs"

    # Buffer incoming data for the specified period of time, in seconds,
    # before delivering it to the destination. The default value is 0.
    member interval_in_seconds : ::Int32, "IntervalInSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::SnowflakeDataLoadingOption, SnowflakeDataLoadingOption,
    {JsonMapping, "JSON_MAPPING", ""},
    {VariantContentMapping, "VARIANT_CONTENT_MAPPING", ""},
    {VariantContentAndMetadataMapping, "VARIANT_CONTENT_AND_METADATA_MAPPING", ""},
  )

  # Configure Snowflake destination
  class SnowflakeDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # URL for accessing your Snowflake account. This URL must include your
    # [account
    # identifier](https://docs.snowflake.com/en/user-guide/admin-account-identifier).
    # Note that the protocol (https://) and port number are optional.
    member account_url : ::String, "AccountUrl", required: true

    # **Required.**
    # All data in Snowflake is maintained in databases.
    member database : ::String, "Database", required: true

    # **Required.**
    # Each database consists of one or more schemas, which are logical
    # groupings of database objects, such as tables and views
    member schema : ::String, "Schema", required: true

    # **Required.**
    # All data in Snowflake is stored in database tables, logically
    # structured as collections of columns and rows.
    member table : ::String, "Table", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Snowflake role
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    member s3_configuration : AWS::Firehose::S3DestinationConfiguration, "S3Configuration", required: true

    # The private key used to encrypt your Snowflake client. For
    # information, see [Using Key Pair Authentication & Key
    # Rotation](https://docs.snowflake.com/en/user-guide/data-load-snowpipe-streaming-configuration#using-key-pair-authentication-key-rotation).
    member private_key : ::String, "PrivateKey"

    # Passphrase to decrypt the private key when the key is encrypted. For
    # information, see [Using Key Pair Authentication & Key
    # Rotation](https://docs.snowflake.com/en/user-guide/data-load-snowpipe-streaming-configuration#using-key-pair-authentication-key-rotation).
    member key_passphrase : ::String, "KeyPassphrase"

    # User login name for the Snowflake account.
    member user : ::String, "User"

    # Optionally configure a Snowflake role. Otherwise the default user role
    # will be used.
    member snowflake_role_configuration : AWS::Firehose::SnowflakeRoleConfiguration, "SnowflakeRoleConfiguration"

    # Choose to load JSON keys mapped to table column names or choose to
    # split the JSON payload where content is mapped to a record content
    # column and source metadata is mapped to a record metadata column.
    member data_loading_option : (AWS::Firehose::SnowflakeDataLoadingOption | ::String), "DataLoadingOption", converter: AWS::Firehose::Converters::SnowflakeDataLoadingOption

    # Specify a column name in the table, where the metadata information has
    # to be loaded. When you enable this field, you will see the following
    # column in the snowflake table, which differs based on the source type.
    #
    # For Direct PUT as source
    #
    # `{ "firehoseDeliveryStreamName" : "streamname", "IngestionTime" :
    # "timestamp" }`
    #
    # For Kinesis Data Stream as source
    #
    # `"kinesisStreamName" : "streamname", "kinesisShardId" : "Id",
    # "kinesisPartitionKey" : "key", "kinesisSequenceNumber" : "1234",
    # "subsequenceNumber" : "2334", "IngestionTime" : "timestamp" }`
    member meta_data_column_name : ::String, "MetaDataColumnName"

    # The name of the record content column.
    member content_column_name : ::String, "ContentColumnName"

    # The VPCE ID for Firehose to privately connect with Snowflake. The ID
    # format is com.amazonaws.vpce.[region].vpce-svc-. For more information,
    # see [Amazon PrivateLink &
    # Snowflake](https://docs.snowflake.com/en/user-guide/admin-security-privatelink)
    member snowflake_vpc_configuration : AWS::Firehose::SnowflakeVpcConfiguration, "SnowflakeVpcConfiguration"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # The time period where Firehose will retry sending data to the chosen
    # HTTP endpoint.
    member retry_options : AWS::Firehose::SnowflakeRetryOptions, "RetryOptions"

    # Choose an S3 backup mode
    member s3_backup_mode : (AWS::Firehose::SnowflakeS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::SnowflakeS3BackupMode

    # The configuration that defines how you access secrets for Snowflake.
    member secrets_manager_configuration : AWS::Firehose::SecretsManagerConfiguration, "SecretsManagerConfiguration"

    # Describes the buffering to perform before delivering data to the
    # Snowflake destination. If you do not specify any value, Firehose uses
    # the default values.
    member buffering_hints : AWS::Firehose::SnowflakeBufferingHints, "BufferingHints"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_url="
      io << "[REDACTED]"
      io << ", database="
      io << "[REDACTED]"
      io << ", schema="
      io << "[REDACTED]"
      io << ", table="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", s3_configuration="
      @s3_configuration.inspect(io)
      io << ", private_key="
      io << "[REDACTED]"
      io << ", key_passphrase="
      io << "[REDACTED]"
      io << ", user="
      io << "[REDACTED]"
      io << ", snowflake_role_configuration="
      io << "[REDACTED]"
      io << ", data_loading_option="
      @data_loading_option.inspect(io)
      io << ", meta_data_column_name="
      io << "[REDACTED]"
      io << ", content_column_name="
      io << "[REDACTED]"
      io << ", snowflake_vpc_configuration="
      io << "[REDACTED]"
      io << ", cloud_watch_logging_options="
      @cloud_watch_logging_options.inspect(io)
      io << ", processing_configuration="
      @processing_configuration.inspect(io)
      io << ", retry_options="
      @retry_options.inspect(io)
      io << ", s3_backup_mode="
      @s3_backup_mode.inspect(io)
      io << ", secrets_manager_configuration="
      @secrets_manager_configuration.inspect(io)
      io << ", buffering_hints="
      @buffering_hints.inspect(io)
      io << ">"
    end
  end

  # Optional Snowflake destination description
  class SnowflakeDestinationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # URL for accessing your Snowflake account. This URL must include your
    # [account
    # identifier](https://docs.snowflake.com/en/user-guide/admin-account-identifier).
    # Note that the protocol (https://) and port number are optional.
    member account_url : ::String, "AccountUrl"

    # User login name for the Snowflake account.
    member user : ::String, "User"

    # All data in Snowflake is maintained in databases.
    member database : ::String, "Database"

    # Each database consists of one or more schemas, which are logical
    # groupings of database objects, such as tables and views
    member schema : ::String, "Schema"

    # All data in Snowflake is stored in database tables, logically
    # structured as collections of columns and rows.
    member table : ::String, "Table"

    # Optionally configure a Snowflake role. Otherwise the default user role
    # will be used.
    member snowflake_role_configuration : AWS::Firehose::SnowflakeRoleConfiguration, "SnowflakeRoleConfiguration"

    # Choose to load JSON keys mapped to table column names or choose to
    # split the JSON payload where content is mapped to a record content
    # column and source metadata is mapped to a record metadata column.
    member data_loading_option : (AWS::Firehose::SnowflakeDataLoadingOption | ::String), "DataLoadingOption", converter: AWS::Firehose::Converters::SnowflakeDataLoadingOption

    # The name of the record metadata column
    member meta_data_column_name : ::String, "MetaDataColumnName"

    # The name of the record content column
    member content_column_name : ::String, "ContentColumnName"

    # The VPCE ID for Firehose to privately connect with Snowflake. The ID
    # format is com.amazonaws.vpce.[region].vpce-svc-. For more information,
    # see [Amazon PrivateLink &
    # Snowflake](https://docs.snowflake.com/en/user-guide/admin-security-privatelink)
    member snowflake_vpc_configuration : AWS::Firehose::SnowflakeVpcConfiguration, "SnowflakeVpcConfiguration"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # The Amazon Resource Name (ARN) of the Snowflake role
    member role_arn : ::String, "RoleARN"

    # The time period where Firehose will retry sending data to the chosen
    # HTTP endpoint.
    member retry_options : AWS::Firehose::SnowflakeRetryOptions, "RetryOptions"

    # Choose an S3 backup mode
    member s3_backup_mode : (AWS::Firehose::SnowflakeS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::SnowflakeS3BackupMode

    member s3_destination_description : AWS::Firehose::S3DestinationDescription, "S3DestinationDescription"

    # The configuration that defines how you access secrets for Snowflake.
    member secrets_manager_configuration : AWS::Firehose::SecretsManagerConfiguration, "SecretsManagerConfiguration"

    # Describes the buffering to perform before delivering data to the
    # Snowflake destination. If you do not specify any value, Firehose uses
    # the default values.
    member buffering_hints : AWS::Firehose::SnowflakeBufferingHints, "BufferingHints"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_url="
      io << "[REDACTED]"
      io << ", user="
      io << "[REDACTED]"
      io << ", database="
      io << "[REDACTED]"
      io << ", schema="
      io << "[REDACTED]"
      io << ", table="
      io << "[REDACTED]"
      io << ", snowflake_role_configuration="
      io << "[REDACTED]"
      io << ", data_loading_option="
      @data_loading_option.inspect(io)
      io << ", meta_data_column_name="
      io << "[REDACTED]"
      io << ", content_column_name="
      io << "[REDACTED]"
      io << ", snowflake_vpc_configuration="
      io << "[REDACTED]"
      io << ", cloud_watch_logging_options="
      @cloud_watch_logging_options.inspect(io)
      io << ", processing_configuration="
      @processing_configuration.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", retry_options="
      @retry_options.inspect(io)
      io << ", s3_backup_mode="
      @s3_backup_mode.inspect(io)
      io << ", s3_destination_description="
      @s3_destination_description.inspect(io)
      io << ", secrets_manager_configuration="
      @secrets_manager_configuration.inspect(io)
      io << ", buffering_hints="
      @buffering_hints.inspect(io)
      io << ">"
    end
  end

  # Update to configuration settings
  class SnowflakeDestinationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # URL for accessing your Snowflake account. This URL must include your
    # [account
    # identifier](https://docs.snowflake.com/en/user-guide/admin-account-identifier).
    # Note that the protocol (https://) and port number are optional.
    member account_url : ::String, "AccountUrl"

    # The private key used to encrypt your Snowflake client. For
    # information, see [Using Key Pair Authentication & Key
    # Rotation](https://docs.snowflake.com/en/user-guide/data-load-snowpipe-streaming-configuration#using-key-pair-authentication-key-rotation).
    member private_key : ::String, "PrivateKey"

    # Passphrase to decrypt the private key when the key is encrypted. For
    # information, see [Using Key Pair Authentication & Key
    # Rotation](https://docs.snowflake.com/en/user-guide/data-load-snowpipe-streaming-configuration#using-key-pair-authentication-key-rotation).
    member key_passphrase : ::String, "KeyPassphrase"

    # User login name for the Snowflake account.
    member user : ::String, "User"

    # All data in Snowflake is maintained in databases.
    member database : ::String, "Database"

    # Each database consists of one or more schemas, which are logical
    # groupings of database objects, such as tables and views
    member schema : ::String, "Schema"

    # All data in Snowflake is stored in database tables, logically
    # structured as collections of columns and rows.
    member table : ::String, "Table"

    # Optionally configure a Snowflake role. Otherwise the default user role
    # will be used.
    member snowflake_role_configuration : AWS::Firehose::SnowflakeRoleConfiguration, "SnowflakeRoleConfiguration"

    # JSON keys mapped to table column names or choose to split the JSON
    # payload where content is mapped to a record content column and source
    # metadata is mapped to a record metadata column.
    member data_loading_option : (AWS::Firehose::SnowflakeDataLoadingOption | ::String), "DataLoadingOption", converter: AWS::Firehose::Converters::SnowflakeDataLoadingOption

    # The name of the record metadata column
    member meta_data_column_name : ::String, "MetaDataColumnName"

    # The name of the content metadata column
    member content_column_name : ::String, "ContentColumnName"

    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # The Amazon Resource Name (ARN) of the Snowflake role
    member role_arn : ::String, "RoleARN"

    # Specify how long Firehose retries sending data to the New Relic HTTP
    # endpoint.
    #
    # After sending data, Firehose first waits for an acknowledgment from
    # the HTTP endpoint. If an error occurs or the acknowledgment doesn’t
    # arrive within the acknowledgment timeout period, Firehose starts the
    # retry duration counter. It keeps retrying until the retry duration
    # expires. After that, Firehose considers it a data delivery failure and
    # backs up the data to your Amazon S3 bucket.
    #
    # Every time that Firehose sends data to the HTTP endpoint (either the
    # initial attempt or a retry), it restarts the acknowledgement timeout
    # counter and waits for an acknowledgement from the HTTP endpoint.
    #
    # Even if the retry duration expires, Firehose still waits for the
    # acknowledgment until it receives it or the acknowledgement timeout
    # period is reached. If the acknowledgment times out, Firehose
    # determines whether there's time left in the retry counter. If there is
    # time left, it retries again and repeats the logic until it receives an
    # acknowledgment or determines that the retry time has expired.
    #
    # If you don't want Firehose to retry sending data, set this value to 0.
    member retry_options : AWS::Firehose::SnowflakeRetryOptions, "RetryOptions"

    # Choose an S3 backup mode. Once you set the mode as `AllData`, you can
    # not change it to `FailedDataOnly`.
    member s3_backup_mode : (AWS::Firehose::SnowflakeS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::SnowflakeS3BackupMode

    member s3_update : AWS::Firehose::S3DestinationUpdate, "S3Update"

    # Describes the Secrets Manager configuration in Snowflake.
    member secrets_manager_configuration : AWS::Firehose::SecretsManagerConfiguration, "SecretsManagerConfiguration"

    # Describes the buffering to perform before delivering data to the
    # Snowflake destination.
    member buffering_hints : AWS::Firehose::SnowflakeBufferingHints, "BufferingHints"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_url="
      io << "[REDACTED]"
      io << ", private_key="
      io << "[REDACTED]"
      io << ", key_passphrase="
      io << "[REDACTED]"
      io << ", user="
      io << "[REDACTED]"
      io << ", database="
      io << "[REDACTED]"
      io << ", schema="
      io << "[REDACTED]"
      io << ", table="
      io << "[REDACTED]"
      io << ", snowflake_role_configuration="
      io << "[REDACTED]"
      io << ", data_loading_option="
      @data_loading_option.inspect(io)
      io << ", meta_data_column_name="
      io << "[REDACTED]"
      io << ", content_column_name="
      io << "[REDACTED]"
      io << ", cloud_watch_logging_options="
      @cloud_watch_logging_options.inspect(io)
      io << ", processing_configuration="
      @processing_configuration.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", retry_options="
      @retry_options.inspect(io)
      io << ", s3_backup_mode="
      @s3_backup_mode.inspect(io)
      io << ", s3_update="
      @s3_update.inspect(io)
      io << ", secrets_manager_configuration="
      @secrets_manager_configuration.inspect(io)
      io << ", buffering_hints="
      @buffering_hints.inspect(io)
      io << ">"
    end
  end

  # Specify how long Firehose retries sending data to the New Relic HTTP
  # endpoint.
  #
  # After sending data, Firehose first waits for an acknowledgment from the
  # HTTP endpoint. If an error occurs or the acknowledgment doesn’t arrive
  # within the acknowledgment timeout period, Firehose starts the retry
  # duration counter. It keeps retrying until the retry duration expires.
  # After that, Firehose considers it a data delivery failure and backs up
  # the data to your Amazon S3 bucket.
  #
  # Every time that Firehose sends data to the HTTP endpoint (either the
  # initial attempt or a retry), it restarts the acknowledgement timeout
  # counter and waits for an acknowledgement from the HTTP endpoint.
  #
  # Even if the retry duration expires, Firehose still waits for the
  # acknowledgment until it receives it or the acknowledgement timeout
  # period is reached. If the acknowledgment times out, Firehose determines
  # whether there's time left in the retry counter. If there is time left,
  # it retries again and repeats the logic until it receives an
  # acknowledgment or determines that the retry time has expired.
  #
  # If you don't want Firehose to retry sending data, set this value to 0.
  class SnowflakeRetryOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # the time period where Firehose will retry sending data to the chosen
    # HTTP endpoint.
    member duration_in_seconds : ::Int32, "DurationInSeconds"

    define_shape_methods
  end

  # Optionally configure a Snowflake role. Otherwise the default user role
  # will be used.
  class SnowflakeRoleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Enable Snowflake role
    member enabled : ::Bool, "Enabled"

    # The Snowflake role you wish to configure
    member snowflake_role : ::String, "SnowflakeRole"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " enabled="
      @enabled.inspect(io)
      io << ", snowflake_role="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::SnowflakeS3BackupMode, SnowflakeS3BackupMode,
    {FailedDataOnly, "FailedDataOnly", ""},
    {AllData, "AllData", ""},
  )

  # Configure a Snowflake VPC
  class SnowflakeVpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The VPCE ID for Firehose to privately connect with Snowflake. The ID
    # format is com.amazonaws.vpce.[region].vpce-svc-. For more information,
    # see [Amazon PrivateLink &
    # Snowflake](https://docs.snowflake.com/en/user-guide/admin-security-privatelink)
    member private_link_vpce_id : ::String, "PrivateLinkVpceId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " private_link_vpce_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a Kinesis data stream used as the source for a Firehose
  # stream.
  class SourceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about Direct PUT used as the source for a Firehose stream.
    member direct_put_source_description : AWS::Firehose::DirectPutSourceDescription, "DirectPutSourceDescription"

    # The KinesisStreamSourceDescription value for the source Kinesis data
    # stream.
    member kinesis_stream_source_description : AWS::Firehose::KinesisStreamSourceDescription, "KinesisStreamSourceDescription"

    # The configuration description for the Amazon MSK cluster to be used as
    # the source for a delivery stream.
    member msk_source_description : AWS::Firehose::MSKSourceDescription, "MSKSourceDescription"

    # Details about a database used as the source for a Firehose stream.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member database_source_description : AWS::Firehose::DatabaseSourceDescription, "DatabaseSourceDescription"

    define_shape_methods
  end

  # The buffering options. If no value is specified, the default values for
  # Splunk are used.
  class SplunkBufferingHints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Buffer incoming data for the specified period of time, in seconds,
    # before delivering it to the destination. The default value is 60 (1
    # minute).
    member interval_in_seconds : ::Int32, "IntervalInSeconds"

    # Buffer incoming data to the specified size, in MBs, before delivering
    # it to the destination. The default value is 5.
    member size_in_m_bs : ::Int32, "SizeInMBs"

    define_shape_methods
  end

  # Describes the configuration of a destination in Splunk.
  class SplunkDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP Event Collector (HEC) endpoint to which Firehose sends your
    # data.
    member hec_endpoint : ::String, "HECEndpoint", required: true

    # **Required.**
    # This type can be either "Raw" or "Event."
    member hec_endpoint_type : (AWS::Firehose::HECEndpointType | ::String), "HECEndpointType", converter: AWS::Firehose::Converters::HECEndpointType, required: true

    # **Required.**
    # The configuration for the backup Amazon S3 location.
    member s3_configuration : AWS::Firehose::S3DestinationConfiguration, "S3Configuration", required: true

    # This is a GUID that you obtain from your Splunk cluster when you
    # create a new HEC endpoint.
    member hec_token : ::String, "HECToken"

    # The amount of time that Firehose waits to receive an acknowledgment
    # from Splunk after it sends it data. At the end of the timeout period,
    # Firehose either tries to send the data again or considers it an error,
    # based on your retry settings.
    member hec_acknowledgment_timeout_in_seconds : ::Int32, "HECAcknowledgmentTimeoutInSeconds"

    # The retry behavior in case Firehose is unable to deliver data to
    # Splunk, or if it doesn't receive an acknowledgment of receipt from
    # Splunk.
    member retry_options : AWS::Firehose::SplunkRetryOptions, "RetryOptions"

    # Defines how documents should be delivered to Amazon S3. When set to
    # `FailedEventsOnly`, Firehose writes any data that could not be indexed
    # to the configured Amazon S3 destination. When set to `AllEvents`,
    # Firehose delivers all incoming records to Amazon S3, and also writes
    # failed documents to Amazon S3. The default value is
    # `FailedEventsOnly`.
    #
    # You can update this backup mode from `FailedEventsOnly` to
    # `AllEvents`. You can't update it from `AllEvents` to
    # `FailedEventsOnly`.
    member s3_backup_mode : (AWS::Firehose::SplunkS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::SplunkS3BackupMode

    # The data processing configuration.
    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # The Amazon CloudWatch logging options for your Firehose stream.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # The buffering options. If no value is specified, the default values
    # for Splunk are used.
    member buffering_hints : AWS::Firehose::SplunkBufferingHints, "BufferingHints"

    # The configuration that defines how you access secrets for Splunk.
    member secrets_manager_configuration : AWS::Firehose::SecretsManagerConfiguration, "SecretsManagerConfiguration"

    define_shape_methods
  end

  # Describes a destination in Splunk.
  class SplunkDestinationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP Event Collector (HEC) endpoint to which Firehose sends your
    # data.
    member hec_endpoint : ::String, "HECEndpoint"

    # This type can be either "Raw" or "Event."
    member hec_endpoint_type : (AWS::Firehose::HECEndpointType | ::String), "HECEndpointType", converter: AWS::Firehose::Converters::HECEndpointType

    # A GUID you obtain from your Splunk cluster when you create a new HEC
    # endpoint.
    member hec_token : ::String, "HECToken"

    # The amount of time that Firehose waits to receive an acknowledgment
    # from Splunk after it sends it data. At the end of the timeout period,
    # Firehose either tries to send the data again or considers it an error,
    # based on your retry settings.
    member hec_acknowledgment_timeout_in_seconds : ::Int32, "HECAcknowledgmentTimeoutInSeconds"

    # The retry behavior in case Firehose is unable to deliver data to
    # Splunk or if it doesn't receive an acknowledgment of receipt from
    # Splunk.
    member retry_options : AWS::Firehose::SplunkRetryOptions, "RetryOptions"

    # Defines how documents should be delivered to Amazon S3. When set to
    # `FailedDocumentsOnly`, Firehose writes any data that could not be
    # indexed to the configured Amazon S3 destination. When set to
    # `AllDocuments`, Firehose delivers all incoming records to Amazon S3,
    # and also writes failed documents to Amazon S3. Default value is
    # `FailedDocumentsOnly`.
    member s3_backup_mode : (AWS::Firehose::SplunkS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::SplunkS3BackupMode

    # The Amazon S3 destination.>
    member s3_destination_description : AWS::Firehose::S3DestinationDescription, "S3DestinationDescription"

    # The data processing configuration.
    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # The Amazon CloudWatch logging options for your Firehose stream.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # The buffering options. If no value is specified, the default values
    # for Splunk are used.
    member buffering_hints : AWS::Firehose::SplunkBufferingHints, "BufferingHints"

    # The configuration that defines how you access secrets for Splunk.
    member secrets_manager_configuration : AWS::Firehose::SecretsManagerConfiguration, "SecretsManagerConfiguration"

    define_shape_methods
  end

  # Describes an update for a destination in Splunk.
  class SplunkDestinationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP Event Collector (HEC) endpoint to which Firehose sends your
    # data.
    member hec_endpoint : ::String, "HECEndpoint"

    # This type can be either "Raw" or "Event."
    member hec_endpoint_type : (AWS::Firehose::HECEndpointType | ::String), "HECEndpointType", converter: AWS::Firehose::Converters::HECEndpointType

    # A GUID that you obtain from your Splunk cluster when you create a new
    # HEC endpoint.
    member hec_token : ::String, "HECToken"

    # The amount of time that Firehose waits to receive an acknowledgment
    # from Splunk after it sends data. At the end of the timeout period,
    # Firehose either tries to send the data again or considers it an error,
    # based on your retry settings.
    member hec_acknowledgment_timeout_in_seconds : ::Int32, "HECAcknowledgmentTimeoutInSeconds"

    # The retry behavior in case Firehose is unable to deliver data to
    # Splunk or if it doesn't receive an acknowledgment of receipt from
    # Splunk.
    member retry_options : AWS::Firehose::SplunkRetryOptions, "RetryOptions"

    # Specifies how you want Firehose to back up documents to Amazon S3.
    # When set to `FailedDocumentsOnly`, Firehose writes any data that could
    # not be indexed to the configured Amazon S3 destination. When set to
    # `AllEvents`, Firehose delivers all incoming records to Amazon S3, and
    # also writes failed documents to Amazon S3. The default value is
    # `FailedEventsOnly`.
    #
    # You can update this backup mode from `FailedEventsOnly` to
    # `AllEvents`. You can't update it from `AllEvents` to
    # `FailedEventsOnly`.
    member s3_backup_mode : (AWS::Firehose::SplunkS3BackupMode | ::String), "S3BackupMode", converter: AWS::Firehose::Converters::SplunkS3BackupMode

    # Your update to the configuration of the backup Amazon S3 location.
    member s3_update : AWS::Firehose::S3DestinationUpdate, "S3Update"

    # The data processing configuration.
    member processing_configuration : AWS::Firehose::ProcessingConfiguration, "ProcessingConfiguration"

    # The Amazon CloudWatch logging options for your Firehose stream.
    member cloud_watch_logging_options : AWS::Firehose::CloudWatchLoggingOptions, "CloudWatchLoggingOptions"

    # The buffering options. If no value is specified, the default values
    # for Splunk are used.
    member buffering_hints : AWS::Firehose::SplunkBufferingHints, "BufferingHints"

    # The configuration that defines how you access secrets for Splunk.
    member secrets_manager_configuration : AWS::Firehose::SecretsManagerConfiguration, "SecretsManagerConfiguration"

    define_shape_methods
  end

  # Configures retry behavior in case Firehose is unable to deliver
  # documents to Splunk, or if it doesn't receive an acknowledgment from
  # Splunk.
  class SplunkRetryOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total amount of time that Firehose spends on retries. This
    # duration starts after the initial attempt to send data to Splunk
    # fails. It doesn't include the periods during which Firehose waits for
    # acknowledgment from Splunk after each attempt.
    member duration_in_seconds : ::Int32, "DurationInSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Firehose::SplunkS3BackupMode, SplunkS3BackupMode,
    {FailedEventsOnly, "FailedEventsOnly", ""},
    {AllEvents, "AllEvents", ""},
  )

  class StartDeliveryStreamEncryptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Firehose stream for which you want to enable
    # server-side encryption (SSE).
    member delivery_stream_name : ::String, "DeliveryStreamName", required: true

    # Used to specify the type and Amazon Resource Name (ARN) of the KMS key
    # needed for Server-Side Encryption (SSE).
    member delivery_stream_encryption_configuration_input : AWS::Firehose::DeliveryStreamEncryptionConfigurationInput, "DeliveryStreamEncryptionConfigurationInput"

    define_shape_methods
  end

  class StartDeliveryStreamEncryptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopDeliveryStreamEncryptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Firehose stream for which you want to disable
    # server-side encryption (SSE).
    member delivery_stream_name : ::String, "DeliveryStreamName", required: true

    define_shape_methods
  end

  class StopDeliveryStreamEncryptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The configuration to enable automatic table creation.
  #
  # Amazon Data Firehose is in preview release and is subject to change.
  class TableCreationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify whether you want to enable automatic table creation.
    #
    # Amazon Data Firehose is in preview release and is subject to change.
    member enabled : ::Bool, "Enabled", required: true

    define_shape_methods
  end

  # Metadata that you can assign to a Firehose stream, consisting of a
  # key-value pair.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the tag. Maximum length: 128 characters. Valid
    # characters: Unicode letters, digits, white space, _ . / = + - % @
    member key : ::String, "Key", required: true

    # An optional string, which you can use to describe or define the tag.
    # Maximum length: 256 characters. Valid characters: Unicode letters,
    # digits, white space, _ . / = + - % @
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagDeliveryStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Firehose stream to which you want to add the tags.
    member delivery_stream_name : ::String, "DeliveryStreamName", required: true

    # **Required.**
    # A set of key-value pairs to use to create the tags.
    member tags : ::Array(AWS::Firehose::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagDeliveryStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UntagDeliveryStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Firehose stream.
    member delivery_stream_name : ::String, "DeliveryStreamName", required: true

    # **Required.**
    # A list of tag keys. Each corresponding tag is removed from the
    # delivery stream.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagDeliveryStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Firehose stream.
    member delivery_stream_name : ::String, "DeliveryStreamName", required: true

    # **Required.**
    # Obtain this value from the `VersionId` result of
    # DeliveryStreamDescription. This value is required, and helps the
    # service perform conditional operations. For example, if there is an
    # interleaving update and this value is null, then the update
    # destination fails. After the update is successful, the `VersionId`
    # value is updated. The service then performs a merge of the old
    # configuration with the new configuration.
    member current_delivery_stream_version_id : ::String, "CurrentDeliveryStreamVersionId", required: true

    # **Required.**
    # The ID of the destination.
    member destination_id : ::String, "DestinationId", required: true

    # **Deprecated.**
    #
    # [Deprecated] Describes an update for a destination in Amazon S3.
    member s3_destination_update : AWS::Firehose::S3DestinationUpdate, "S3DestinationUpdate"

    # Describes an update for a destination in Amazon S3.
    member extended_s3_destination_update : AWS::Firehose::ExtendedS3DestinationUpdate, "ExtendedS3DestinationUpdate"

    # Describes an update for a destination in Amazon Redshift.
    member redshift_destination_update : AWS::Firehose::RedshiftDestinationUpdate, "RedshiftDestinationUpdate"

    # Describes an update for a destination in Amazon OpenSearch Service.
    member elasticsearch_destination_update : AWS::Firehose::ElasticsearchDestinationUpdate, "ElasticsearchDestinationUpdate"

    # Describes an update for a destination in Amazon OpenSearch Service.
    member amazonopensearchservice_destination_update : AWS::Firehose::AmazonopensearchserviceDestinationUpdate, "AmazonopensearchserviceDestinationUpdate"

    # Describes an update for a destination in Splunk.
    member splunk_destination_update : AWS::Firehose::SplunkDestinationUpdate, "SplunkDestinationUpdate"

    # Describes an update to the specified HTTP endpoint destination.
    member http_endpoint_destination_update : AWS::Firehose::HttpEndpointDestinationUpdate, "HttpEndpointDestinationUpdate"

    # Describes an update for a destination in the Serverless offering for
    # Amazon OpenSearch Service.
    member amazon_open_search_serverless_destination_update : AWS::Firehose::AmazonOpenSearchServerlessDestinationUpdate, "AmazonOpenSearchServerlessDestinationUpdate"

    # Update to the Snowflake destination configuration settings.
    member snowflake_destination_update : AWS::Firehose::SnowflakeDestinationUpdate, "SnowflakeDestinationUpdate"

    # Describes an update for a destination in Apache Iceberg Tables.
    member iceberg_destination_update : AWS::Firehose::IcebergDestinationUpdate, "IcebergDestinationUpdate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delivery_stream_name="
      @delivery_stream_name.inspect(io)
      io << ", current_delivery_stream_version_id="
      @current_delivery_stream_version_id.inspect(io)
      io << ", destination_id="
      @destination_id.inspect(io)
      io << ", s3_destination_update="
      @s3_destination_update.inspect(io)
      io << ", extended_s3_destination_update="
      @extended_s3_destination_update.inspect(io)
      io << ", redshift_destination_update="
      io << "[REDACTED]"
      io << ", elasticsearch_destination_update="
      @elasticsearch_destination_update.inspect(io)
      io << ", amazonopensearchservice_destination_update="
      @amazonopensearchservice_destination_update.inspect(io)
      io << ", splunk_destination_update="
      @splunk_destination_update.inspect(io)
      io << ", http_endpoint_destination_update="
      io << "[REDACTED]"
      io << ", amazon_open_search_serverless_destination_update="
      @amazon_open_search_serverless_destination_update.inspect(io)
      io << ", snowflake_destination_update="
      io << "[REDACTED]"
      io << ", iceberg_destination_update="
      @iceberg_destination_update.inspect(io)
      io << ">"
    end
  end

  class UpdateDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The details of the VPC of the Amazon OpenSearch or Amazon OpenSearch
  # Serverless destination.
  class VpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of the subnets that you want Firehose to use to create ENIs in
    # the VPC of the Amazon OpenSearch Service destination. Make sure that
    # the routing tables and inbound and outbound rules allow traffic to
    # flow from the subnets whose IDs are specified here to the subnets that
    # have the destination Amazon OpenSearch Service endpoints. Firehose
    # creates at least one ENI in each of the subnets that are specified
    # here. Do not delete or modify these ENIs.
    #
    # The number of ENIs that Firehose creates in the subnets specified here
    # scales up and down automatically based on throughput. To enable
    # Firehose to scale up the number of ENIs to match throughput, ensure
    # that you have sufficient quota. To help you calculate the quota you
    # need, assume that Firehose can create up to three ENIs for this
    # Firehose stream for each of the subnets specified here. For more
    # information about ENI quota, see [Network
    # Interfaces](https://docs.aws.amazon.com/vpc/latest/userguide/amazon-vpc-limits.html#vpc-limits-enis)
    # in the Amazon VPC Quotas topic.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # **Required.**
    # The ARN of the IAM role that you want the Firehose stream to use to
    # create endpoints in the destination VPC. You can use your existing
    # Firehose delivery role or you can specify a new role. In either case,
    # make sure that the role trusts the Firehose service principal and that
    # it grants the following permissions:
    #
    # - `ec2:DescribeVpcs`
    # - `ec2:DescribeVpcAttribute`
    # - `ec2:DescribeSubnets`
    # - `ec2:DescribeSecurityGroups`
    # - `ec2:DescribeNetworkInterfaces`
    # - `ec2:CreateNetworkInterface`
    # - `ec2:CreateNetworkInterfacePermission`
    # - `ec2:DeleteNetworkInterface`
    #
    # **Important:**
    #
    # When you specify subnets for delivering data to the destination in a
    # private VPC, make sure you have enough number of free IP addresses in
    # chosen subnets. If there is no available free IP address in a
    # specified subnet, Firehose cannot create or add ENIs for the data
    # delivery in the private VPC, and the delivery will be degraded or
    # fail.
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # The IDs of the security groups that you want Firehose to use when it
    # creates ENIs in the VPC of the Amazon OpenSearch Service destination.
    # You can use the same security group that the Amazon OpenSearch Service
    # domain uses or different ones. If you specify different security
    # groups here, ensure that they allow outbound HTTPS traffic to the
    # Amazon OpenSearch Service domain's security group. Also ensure that
    # the Amazon OpenSearch Service domain's security group allows HTTPS
    # traffic from the security groups specified here. If you use the same
    # security group for both your delivery stream and the Amazon OpenSearch
    # Service domain, make sure the security group inbound rule allows HTTPS
    # traffic. For more information about security group rules, see
    # [Security group
    # rules](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_SecurityGroups.html#SecurityGroupRules)
    # in the Amazon VPC documentation.
    member security_group_ids : ::Array(::String), "SecurityGroupIds", required: true

    define_shape_methods
  end

  # The details of the VPC of the Amazon OpenSearch Service destination.
  class VpcConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of the subnets that Firehose uses to create ENIs in the VPC of
    # the Amazon OpenSearch Service destination. Make sure that the routing
    # tables and inbound and outbound rules allow traffic to flow from the
    # subnets whose IDs are specified here to the subnets that have the
    # destination Amazon OpenSearch Service endpoints. Firehose creates at
    # least one ENI in each of the subnets that are specified here. Do not
    # delete or modify these ENIs.
    #
    # The number of ENIs that Firehose creates in the subnets specified here
    # scales up and down automatically based on throughput. To enable
    # Firehose to scale up the number of ENIs to match throughput, ensure
    # that you have sufficient quota. To help you calculate the quota you
    # need, assume that Firehose can create up to three ENIs for this
    # Firehose stream for each of the subnets specified here. For more
    # information about ENI quota, see [Network
    # Interfaces](https://docs.aws.amazon.com/vpc/latest/userguide/amazon-vpc-limits.html#vpc-limits-enis)
    # in the Amazon VPC Quotas topic.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # **Required.**
    # The ARN of the IAM role that the Firehose stream uses to create
    # endpoints in the destination VPC. You can use your existing Firehose
    # delivery role or you can specify a new role. In either case, make sure
    # that the role trusts the Firehose service principal and that it grants
    # the following permissions:
    #
    # - `ec2:DescribeVpcs`
    # - `ec2:DescribeVpcAttribute`
    # - `ec2:DescribeSubnets`
    # - `ec2:DescribeSecurityGroups`
    # - `ec2:DescribeNetworkInterfaces`
    # - `ec2:CreateNetworkInterface`
    # - `ec2:CreateNetworkInterfacePermission`
    # - `ec2:DeleteNetworkInterface`
    #
    # If you revoke these permissions after you create the Firehose stream,
    # Firehose can't scale out by creating more ENIs when necessary. You
    # might therefore see a degradation in performance.
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # The IDs of the security groups that Firehose uses when it creates ENIs
    # in the VPC of the Amazon OpenSearch Service destination. You can use
    # the same security group that the Amazon ES domain uses or different
    # ones. If you specify different security groups, ensure that they allow
    # outbound HTTPS traffic to the Amazon OpenSearch Service domain's
    # security group. Also ensure that the Amazon OpenSearch Service
    # domain's security group allows HTTPS traffic from the security groups
    # specified here. If you use the same security group for both your
    # Firehose stream and the Amazon OpenSearch Service domain, make sure
    # the security group inbound rule allows HTTPS traffic. For more
    # information about security group rules, see [Security group
    # rules](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_SecurityGroups.html#SecurityGroupRules)
    # in the Amazon VPC documentation.
    member security_group_ids : ::Array(::String), "SecurityGroupIds", required: true

    # **Required.**
    # The ID of the Amazon OpenSearch Service destination's VPC.
    member vpc_id : ::String, "VpcId", required: true

    define_shape_methods
  end
end
