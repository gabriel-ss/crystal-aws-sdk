require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::TimestreamWrite
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You are not authorized to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamWrite::BatchLoadDataFormat, BatchLoadDataFormat,
    {Csv, "CSV", ""},
  )

  # Details about the progress of a batch load task.
  class BatchLoadProgressReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member records_processed : ::Int64, "RecordsProcessed", default: 0_i64

    member records_ingested : ::Int64, "RecordsIngested", default: 0_i64

    member parse_failures : ::Int64, "ParseFailures", default: 0_i64

    member record_ingestion_failures : ::Int64, "RecordIngestionFailures", default: 0_i64

    member file_failures : ::Int64, "FileFailures", default: 0_i64

    member bytes_metered : ::Int64, "BytesMetered", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamWrite::BatchLoadStatus, BatchLoadStatus,
    {Created, "CREATED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {ProgressStopped, "PROGRESS_STOPPED", ""},
    {PendingResume, "PENDING_RESUME", ""},
  )

  # Details about a batch load task.
  class BatchLoadTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the batch load task.
    member task_id : ::String, "TaskId"

    # Status of the batch load task.
    member task_status : (AWS::TimestreamWrite::BatchLoadStatus | ::String), "TaskStatus", converter: AWS::TimestreamWrite::Converters::BatchLoadStatus

    # Database name for the database into which a batch load task loads
    # data.
    member database_name : ::String, "DatabaseName"

    # Table name for the table into which a batch load task loads data.
    member table_name : ::String, "TableName"

    # The time when the Timestream batch load task was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the Timestream batch load task was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    member resumable_until : ::Time, "ResumableUntil", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Details about a batch load task.
  class BatchLoadTaskDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the batch load task.
    member task_id : ::String, "TaskId"

    member error_message : ::String, "ErrorMessage"

    # Configuration details about the data source for a batch load task.
    member data_source_configuration : AWS::TimestreamWrite::DataSourceConfiguration, "DataSourceConfiguration"

    member progress_report : AWS::TimestreamWrite::BatchLoadProgressReport, "ProgressReport"

    # Report configuration for a batch load task. This contains details
    # about where error reports are stored.
    member report_configuration : AWS::TimestreamWrite::ReportConfiguration, "ReportConfiguration"

    # Data model configuration for a batch load task. This contains details
    # about where a data model for a batch load task is stored.
    member data_model_configuration : AWS::TimestreamWrite::DataModelConfiguration, "DataModelConfiguration"

    member target_database_name : ::String, "TargetDatabaseName"

    member target_table_name : ::String, "TargetTableName"

    # Status of the batch load task.
    member task_status : (AWS::TimestreamWrite::BatchLoadStatus | ::String), "TaskStatus", converter: AWS::TimestreamWrite::Converters::BatchLoadStatus

    member record_version : ::Int64, "RecordVersion", default: 0_i64

    # The time when the Timestream batch load task was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the Timestream batch load task was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    member resumable_until : ::Time, "ResumableUntil", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # Timestream was unable to process this request because it contains
  # resource that already exists.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateBatchLoadTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_token : ::String, "ClientToken"

    member data_model_configuration : AWS::TimestreamWrite::DataModelConfiguration, "DataModelConfiguration"

    # **Required.**
    # Defines configuration details about the data source for a batch load
    # task.
    member data_source_configuration : AWS::TimestreamWrite::DataSourceConfiguration, "DataSourceConfiguration", required: true

    # **Required.**
    member report_configuration : AWS::TimestreamWrite::ReportConfiguration, "ReportConfiguration", required: true

    # **Required.**
    # Target Timestream database for a batch load task.
    member target_database_name : ::String, "TargetDatabaseName", required: true

    # **Required.**
    # Target Timestream table for a batch load task.
    member target_table_name : ::String, "TargetTableName", required: true

    member record_version : ::Int64, "RecordVersion"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      io << "[REDACTED]"
      io << ", data_model_configuration="
      @data_model_configuration.inspect(io)
      io << ", data_source_configuration="
      @data_source_configuration.inspect(io)
      io << ", report_configuration="
      @report_configuration.inspect(io)
      io << ", target_database_name="
      @target_database_name.inspect(io)
      io << ", target_table_name="
      @target_table_name.inspect(io)
      io << ", record_version="
      @record_version.inspect(io)
      io << ">"
    end
  end

  class CreateBatchLoadTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the batch load task.
    member task_id : ::String, "TaskId", required: true

    define_shape_methods
  end

  class CreateDatabaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Timestream database.
    member database_name : ::String, "DatabaseName", required: true

    # The KMS key for the database. If the KMS key is not specified, the
    # database will be encrypted with a Timestream managed KMS key located
    # in your account. For more information, see [Amazon Web Services
    # managed
    # keys](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-cmk).
    member kms_key_id : ::String, "KmsKeyId"

    # A list of key-value pairs to label the table.
    member tags : ::Array(AWS::TimestreamWrite::Tag), "Tags"

    define_shape_methods
  end

  class CreateDatabaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The newly created Timestream database.
    member database : AWS::TimestreamWrite::Database, "Database"

    define_shape_methods
  end

  class CreateTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Timestream database.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # The name of the Timestream table.
    member table_name : ::String, "TableName", required: true

    # The duration for which your time-series data must be stored in the
    # memory store and the magnetic store.
    member retention_properties : AWS::TimestreamWrite::RetentionProperties, "RetentionProperties"

    # A list of key-value pairs to label the table.
    member tags : ::Array(AWS::TimestreamWrite::Tag), "Tags"

    # Contains properties to set on the table when enabling magnetic store
    # writes.
    member magnetic_store_write_properties : AWS::TimestreamWrite::MagneticStoreWriteProperties, "MagneticStoreWriteProperties"

    # The schema of the table.
    member schema : AWS::TimestreamWrite::Schema, "Schema"

    define_shape_methods
  end

  class CreateTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The newly created Timestream table.
    member table : AWS::TimestreamWrite::Table, "Table"

    define_shape_methods
  end

  # A delimited data format where the column separator can be a comma and
  # the record separator is a newline character.
  class CsvConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Column separator can be one of comma (','), pipe ('|), semicolon
    # (';'), tab('/t'), or blank space (' ').
    member column_separator : ::String, "ColumnSeparator"

    # Escape character can be one of
    member escape_char : ::String, "EscapeChar"

    # Can be single quote (') or double quote (").
    member quote_char : ::String, "QuoteChar"

    # Can be blank space (' ').
    member null_value : ::String, "NullValue"

    # Specifies to trim leading and trailing white space.
    member trim_white_space : ::Bool, "TrimWhiteSpace"

    define_shape_methods
  end

  # Data model for a batch load task.
  class DataModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Source to target mappings for dimensions.
    member dimension_mappings : ::Array(AWS::TimestreamWrite::DimensionMapping), "DimensionMappings", required: true

    # Source column to be mapped to time.
    member time_column : ::String, "TimeColumn"

    # The granularity of the timestamp unit. It indicates if the time value
    # is in seconds, milliseconds, nanoseconds, or other supported values.
    # Default is `MILLISECONDS`.
    member time_unit : (AWS::TimestreamWrite::TimeUnit | ::String), "TimeUnit", converter: AWS::TimestreamWrite::Converters::TimeUnit

    # Source to target mappings for multi-measure records.
    member multi_measure_mappings : AWS::TimestreamWrite::MultiMeasureMappings, "MultiMeasureMappings"

    # Source to target mappings for measures.
    member mixed_measure_mappings : ::Array(AWS::TimestreamWrite::MixedMeasureMapping), "MixedMeasureMappings"

    member measure_name_column : ::String, "MeasureNameColumn"

    define_shape_methods
  end

  class DataModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member data_model : AWS::TimestreamWrite::DataModel, "DataModel"

    member data_model_s3_configuration : AWS::TimestreamWrite::DataModelS3Configuration, "DataModelS3Configuration"

    define_shape_methods
  end

  class DataModelS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member bucket_name : ::String, "BucketName"

    member object_key : ::String, "ObjectKey"

    define_shape_methods
  end

  # Defines configuration details about the data source.
  class DataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configuration of an S3 location for a file which contains data to
    # load.
    member data_source_s3_configuration : AWS::TimestreamWrite::DataSourceS3Configuration, "DataSourceS3Configuration", required: true

    # **Required.**
    # This is currently CSV.
    member data_format : (AWS::TimestreamWrite::BatchLoadDataFormat | ::String), "DataFormat", converter: AWS::TimestreamWrite::Converters::BatchLoadDataFormat, required: true

    member csv_configuration : AWS::TimestreamWrite::CsvConfiguration, "CsvConfiguration"

    define_shape_methods
  end

  class DataSourceS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The bucket name of the customer S3 bucket.
    member bucket_name : ::String, "BucketName", required: true

    member object_key_prefix : ::String, "ObjectKeyPrefix"

    define_shape_methods
  end

  # A top-level container for a table. Databases and tables are the
  # fundamental management concepts in Amazon Timestream. All tables in a
  # database are encrypted with the same KMS key.
  class Database
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name that uniquely identifies this database.
    member arn : ::String, "Arn"

    # The name of the Timestream database.
    member database_name : ::String, "DatabaseName"

    # The total number of tables found within a Timestream database.
    member table_count : ::Int64, "TableCount", default: 0_i64

    # The identifier of the KMS key used to encrypt the data stored in the
    # database.
    member kms_key_id : ::String, "KmsKeyId"

    # The time when the database was created, calculated from the Unix epoch
    # time.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time that this database was updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteDatabaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Timestream database to be deleted.
    member database_name : ::String, "DatabaseName", required: true

    define_shape_methods
  end

  class DeleteTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the database where the Timestream database is to be
    # deleted.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # The name of the Timestream table to be deleted.
    member table_name : ::String, "TableName", required: true

    define_shape_methods
  end

  class DescribeBatchLoadTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the batch load task.
    member task_id : ::String, "TaskId", required: true

    define_shape_methods
  end

  class DescribeBatchLoadTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the batch load task.
    member batch_load_task_description : AWS::TimestreamWrite::BatchLoadTaskDescription, "BatchLoadTaskDescription", required: true

    define_shape_methods
  end

  class DescribeDatabaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Timestream database.
    member database_name : ::String, "DatabaseName", required: true

    define_shape_methods
  end

  class DescribeDatabaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Timestream table.
    member database : AWS::TimestreamWrite::Database, "Database"

    define_shape_methods
  end

  class DescribeEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An `Endpoints` object is returned when a `DescribeEndpoints` request
    # is made.
    member endpoints : ::Array(AWS::TimestreamWrite::Endpoint), "Endpoints", required: true

    define_shape_methods
  end

  class DescribeTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Timestream database.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # The name of the Timestream table.
    member table_name : ::String, "TableName", required: true

    define_shape_methods
  end

  class DescribeTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Timestream table.
    member table : AWS::TimestreamWrite::Table, "Table"

    define_shape_methods
  end

  # Represents the metadata attributes of the time series. For example, the
  # name and Availability Zone of an EC2 instance or the name of the
  # manufacturer of a wind turbine are dimensions.
  class Dimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Dimension represents the metadata attributes of the time series. For
    # example, the name and Availability Zone of an EC2 instance or the name
    # of the manufacturer of a wind turbine are dimensions.
    #
    # For constraints on dimension names, see [Naming
    # Constraints](https://docs.aws.amazon.com/timestream/latest/developerguide/ts-limits.html#limits.naming).
    member name : ::String, "Name", required: true

    # **Required.**
    # The value of the dimension.
    member value : ::String, "Value", required: true

    # The data type of the dimension for the time-series data point.
    member dimension_value_type : (AWS::TimestreamWrite::DimensionValueType | ::String), "DimensionValueType", converter: AWS::TimestreamWrite::Converters::DimensionValueType

    define_shape_methods
  end

  class DimensionMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member source_column : ::String, "SourceColumn"

    member destination_column : ::String, "DestinationColumn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamWrite::DimensionValueType, DimensionValueType,
    {Varchar, "VARCHAR", ""},
  )

  # Represents an available endpoint against which to make API calls
  # against, as well as the TTL for that endpoint.
  class Endpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An endpoint address.
    member address : ::String, "Address", required: true

    # **Required.**
    # The TTL for the endpoint, in minutes.
    member cache_period_in_minutes : ::Int64, "CachePeriodInMinutes", default: 0_i64, required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # Timestream was unable to fully process this request because of an
  # internal server error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidEndpointExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested endpoint was not valid.
  class InvalidEndpointException < ServiceError
    json_error InvalidEndpointExceptionPayload, message: message, message_key: "Message"
  end

  class ListBatchLoadTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token to specify where to start paginating. This is the NextToken
    # from a previously truncated response.
    member next_token : ::String, "NextToken"

    # The total number of items to return in the output. If the total number
    # of items available is more than the value specified, a NextToken is
    # provided in the output. To resume pagination, provide the NextToken
    # value as argument of a subsequent API invocation.
    member max_results : ::Int32, "MaxResults"

    # Status of the batch load task.
    member task_status : (AWS::TimestreamWrite::BatchLoadStatus | ::String), "TaskStatus", converter: AWS::TimestreamWrite::Converters::BatchLoadStatus

    define_shape_methods
  end

  class ListBatchLoadTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token to specify where to start paginating. Provide the next
    # ListBatchLoadTasksRequest.
    member next_token : ::String, "NextToken"

    # A list of batch load task details.
    member batch_load_tasks : ::Array(AWS::TimestreamWrite::BatchLoadTask), "BatchLoadTasks"

    define_shape_methods
  end

  class ListDatabasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token. To resume pagination, provide the NextToken
    # value as argument of a subsequent API invocation.
    member next_token : ::String, "NextToken"

    # The total number of items to return in the output. If the total number
    # of items available is more than the value specified, a NextToken is
    # provided in the output. To resume pagination, provide the NextToken
    # value as argument of a subsequent API invocation.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDatabasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of database names.
    member databases : ::Array(AWS::TimestreamWrite::Database), "Databases"

    # The pagination token. This parameter is returned when the response is
    # truncated.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTablesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Timestream database.
    member database_name : ::String, "DatabaseName"

    # The pagination token. To resume pagination, provide the NextToken
    # value as argument of a subsequent API invocation.
    member next_token : ::String, "NextToken"

    # The total number of items to return in the output. If the total number
    # of items available is more than the value specified, a NextToken is
    # provided in the output. To resume pagination, provide the NextToken
    # value as argument of a subsequent API invocation.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tables.
    member tables : ::Array(AWS::TimestreamWrite::Table), "Tables"

    # A token to specify where to start paginating. This is the NextToken
    # from a previously truncated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Timestream resource with tags to be listed. This value is an
    # Amazon Resource Name (ARN).
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags currently associated with the Timestream resource.
    member tags : ::Array(AWS::TimestreamWrite::Tag), "Tags"

    define_shape_methods
  end

  # The location to write error reports for records rejected,
  # asynchronously, during magnetic store writes.
  class MagneticStoreRejectedDataLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration of an S3 location to write error reports for records
    # rejected, asynchronously, during magnetic store writes.
    member s3_configuration : AWS::TimestreamWrite::S3Configuration, "S3Configuration"

    define_shape_methods
  end

  # The set of properties on a table for configuring magnetic store writes.
  class MagneticStoreWriteProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A flag to enable magnetic store writes.
    member enable_magnetic_store_writes : ::Bool, "EnableMagneticStoreWrites", required: true

    # The location to write error reports for records rejected
    # asynchronously during magnetic store writes.
    member magnetic_store_rejected_data_location : AWS::TimestreamWrite::MagneticStoreRejectedDataLocation, "MagneticStoreRejectedDataLocation"

    define_shape_methods
  end

  # Represents the data attribute of the time series. For example, the CPU
  # utilization of an EC2 instance or the RPM of a wind turbine are
  # measures. MeasureValue has both name and value.
  #
  # MeasureValue is only allowed for type `MULTI`. Using `MULTI` type, you
  # can pass multiple data attributes associated with the same time series
  # in a single record
  class MeasureValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the MeasureValue.
    #
    # For constraints on MeasureValue names, see [Naming
    # Constraints](https://docs.aws.amazon.com/timestream/latest/developerguide/ts-limits.html#limits.naming)
    # in the Amazon Timestream Developer Guide.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value for the MeasureValue. For information, see [Data
    # types](https://docs.aws.amazon.com/timestream/latest/developerguide/writes.html#writes.data-types).
    member value : ::String, "Value", required: true

    # **Required.**
    # Contains the data type of the MeasureValue for the time-series data
    # point.
    member type_ : (AWS::TimestreamWrite::MeasureValueType | ::String), "Type", converter: AWS::TimestreamWrite::Converters::MeasureValueType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamWrite::MeasureValueType, MeasureValueType,
    {Double, "DOUBLE", ""},
    {Bigint, "BIGINT", ""},
    {Varchar, "VARCHAR", ""},
    {Boolean, "BOOLEAN", ""},
    {Timestamp, "TIMESTAMP", ""},
    {Multi, "MULTI", ""},
  )

  class MixedMeasureMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member measure_value_type : (AWS::TimestreamWrite::MeasureValueType | ::String), "MeasureValueType", converter: AWS::TimestreamWrite::Converters::MeasureValueType, required: true

    member measure_name : ::String, "MeasureName"

    member source_column : ::String, "SourceColumn"

    member target_measure_name : ::String, "TargetMeasureName"

    member multi_measure_attribute_mappings : ::Array(AWS::TimestreamWrite::MultiMeasureAttributeMapping), "MultiMeasureAttributeMappings"

    define_shape_methods
  end

  class MultiMeasureAttributeMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member source_column : ::String, "SourceColumn", required: true

    member target_multi_measure_attribute_name : ::String, "TargetMultiMeasureAttributeName"

    member measure_value_type : (AWS::TimestreamWrite::ScalarMeasureValueType | ::String), "MeasureValueType", converter: AWS::TimestreamWrite::Converters::ScalarMeasureValueType

    define_shape_methods
  end

  class MultiMeasureMappings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member multi_measure_attribute_mappings : ::Array(AWS::TimestreamWrite::MultiMeasureAttributeMapping), "MultiMeasureAttributeMappings", required: true

    member target_multi_measure_name : ::String, "TargetMultiMeasureName"

    define_shape_methods
  end

  # An attribute used in partitioning data in a table. A dimension key
  # partitions data using the values of the dimension specified by the
  # dimension-name as partition key, while a measure key partitions data
  # using measure names (values of the 'measure_name' column).
  class PartitionKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the partition key. Options are DIMENSION (dimension key)
    # and MEASURE (measure key).
    member type_ : (AWS::TimestreamWrite::PartitionKeyType | ::String), "Type", converter: AWS::TimestreamWrite::Converters::PartitionKeyType, required: true

    # The name of the attribute used for a dimension key.
    member name : ::String, "Name"

    # The level of enforcement for the specification of a dimension key in
    # ingested records. Options are REQUIRED (dimension key must be
    # specified) and OPTIONAL (dimension key does not have to be specified).
    member enforcement_in_record : (AWS::TimestreamWrite::PartitionKeyEnforcementLevel | ::String), "EnforcementInRecord", converter: AWS::TimestreamWrite::Converters::PartitionKeyEnforcementLevel

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamWrite::PartitionKeyEnforcementLevel, PartitionKeyEnforcementLevel,
    {Required, "REQUIRED", ""},
    {Optional, "OPTIONAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TimestreamWrite::PartitionKeyType, PartitionKeyType,
    {Dimension, "DIMENSION", ""},
    {Measure, "MEASURE", ""},
  )

  # Represents a time-series data point being written into Timestream. Each
  # record contains an array of dimensions. Dimensions represent the
  # metadata attributes of a time-series data point, such as the instance
  # name or Availability Zone of an EC2 instance. A record also contains the
  # measure name, which is the name of the measure being collected (for
  # example, the CPU utilization of an EC2 instance). Additionally, a record
  # contains the measure value and the value type, which is the data type of
  # the measure value. Also, the record contains the timestamp of when the
  # measure was collected and the timestamp unit, which represents the
  # granularity of the timestamp.
  #
  # Records have a `Version` field, which is a 64-bit `long` that you can
  # use for updating data points. Writes of a duplicate record with the same
  # dimension, timestamp, and measure name but different measure value will
  # only succeed if the `Version` attribute of the record in the write
  # request is higher than that of the existing record. Timestream defaults
  # to a `Version` of `1` for records without the `Version` field.
  class Record
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the list of dimensions for time-series data points.
    member dimensions : ::Array(AWS::TimestreamWrite::Dimension), "Dimensions"

    # Measure represents the data attribute of the time series. For example,
    # the CPU utilization of an EC2 instance or the RPM of a wind turbine
    # are measures.
    member measure_name : ::String, "MeasureName"

    # Contains the measure value for the time-series data point.
    member measure_value : ::String, "MeasureValue"

    # Contains the data type of the measure value for the time-series data
    # point. Default type is `DOUBLE`. For more information, see [Data
    # types](https://docs.aws.amazon.com/timestream/latest/developerguide/writes.html#writes.data-types).
    member measure_value_type : (AWS::TimestreamWrite::MeasureValueType | ::String), "MeasureValueType", converter: AWS::TimestreamWrite::Converters::MeasureValueType

    # Contains the time at which the measure value for the data point was
    # collected. The time value plus the unit provides the time elapsed
    # since the epoch. For example, if the time value is `12345` and the
    # unit is `ms`, then `12345 ms` have elapsed since the epoch.
    member time : ::String, "Time"

    # The granularity of the timestamp unit. It indicates if the time value
    # is in seconds, milliseconds, nanoseconds, or other supported values.
    # Default is `MILLISECONDS`.
    member time_unit : (AWS::TimestreamWrite::TimeUnit | ::String), "TimeUnit", converter: AWS::TimestreamWrite::Converters::TimeUnit

    # 64-bit attribute used for record updates. Write requests for duplicate
    # data with a higher version number will update the existing measure
    # value and version. In cases where the measure value is the same,
    # `Version` will still be updated. Default value is `1`.
    #
    # **Note:**
    #
    # `Version` must be `1` or greater, or you will receive a
    # `ValidationException` error.
    member version : ::Int64, "Version"

    # Contains the list of MeasureValue for time-series data points.
    #
    # This is only allowed for type `MULTI`. For scalar values, use
    # `MeasureValue` attribute of the record directly.
    member measure_values : ::Array(AWS::TimestreamWrite::MeasureValue), "MeasureValues"

    define_shape_methods
  end

  # Information on the records ingested by this request.
  class RecordsIngested
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Total count of successfully ingested records.
    member total : ::Int32, "Total", default: 0

    # Count of records ingested into the memory store.
    member memory_store : ::Int32, "MemoryStore", default: 0

    # Count of records ingested into the magnetic store.
    member magnetic_store : ::Int32, "MagneticStore", default: 0

    define_shape_methods
  end

  # Represents records that were not successfully inserted into Timestream
  # due to data validation issues that must be resolved before reinserting
  # time-series data into the system.
  class RejectedRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The index of the record in the input request for WriteRecords. Indexes
    # begin with 0.
    member record_index : ::Int32, "RecordIndex", default: 0

    # The reason why a record was not successfully inserted into Timestream.
    # Possible causes of failure include:
    #
    # - Records with duplicate data where there are multiple records with
    #   the same dimensions, timestamps, and measure names but: Measure
    #   values are different
    # - Version is not present in the request, *or* the value of version in
    #   the new record is equal to or lower than the existing value
    #
    # If Timestream rejects data for this case, the `ExistingVersion` field
    # in the `RejectedRecords` response will indicate the current record’s
    # version. To force an update, you can resend the request with a version
    # for the record set to a value greater than the `ExistingVersion`.
    #
    # Records with timestamps that lie outside the retention duration of the
    # memory store.
    #
    # **Note:**
    #
    # When the retention window is updated, you will receive a
    # `RejectedRecords` exception if you immediately try to ingest data
    # within the new window. To avoid a `RejectedRecords` exception, wait
    # until the duration of the new window to ingest new data. For further
    # information, see [Best Practices for Configuring
    # Timestream](https://docs.aws.amazon.com/timestream/latest/developerguide/best-practices.html#configuration)
    # and [the explanation of how storage works in
    # Timestream](https://docs.aws.amazon.com/timestream/latest/developerguide/storage.html).
    #
    # Records with dimensions or measures that exceed the Timestream defined
    # limits.
    #
    # For more information, see [Access
    # Management](https://docs.aws.amazon.com/timestream/latest/developerguide/ts-limits.html)
    # in the Timestream Developer Guide.
    member reason : ::String, "Reason"

    # The existing version of the record. This value is populated in
    # scenarios where an identical record exists with a higher version than
    # the version in the write request.
    member existing_version : ::Int64, "ExistingVersion"

    define_shape_methods
  end

  struct RejectedRecordsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member rejected_records : ::Array(AWS::TimestreamWrite::RejectedRecord), "RejectedRecords"

    define_shape_methods
  end

  # WriteRecords would throw this exception in the following cases:
  #
  # - Records with duplicate data where there are multiple records with the
  #   same dimensions, timestamps, and measure names but: Measure values are
  #   different
  # - Version is not present in the request *or* the value of version in the
  #   new record is equal to or lower than the existing value
  #
  # In this case, if Timestream rejects data, the `ExistingVersion` field in
  # the `RejectedRecords` response will indicate the current record’s
  # version. To force an update, you can resend the request with a version
  # for the record set to a value greater than the `ExistingVersion`.
  #
  # Records with timestamps that lie outside the retention duration of the
  # memory store.
  #
  # Records with dimensions or measures that exceed the Timestream defined
  # limits.
  #
  # For more information, see
  # [Quotas](https://docs.aws.amazon.com/timestream/latest/developerguide/ts-limits.html)
  # in the Amazon Timestream Developer Guide.
  class RejectedRecordsException < ServiceError
    json_error RejectedRecordsExceptionPayload, message: message, message_key: "Message"
  end

  # Report configuration for a batch load task. This contains details about
  # where error reports are stored.
  class ReportConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration of an S3 location to write error reports and events for
    # a batch load.
    member report_s3_configuration : AWS::TimestreamWrite::ReportS3Configuration, "ReportS3Configuration"

    define_shape_methods
  end

  class ReportS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member bucket_name : ::String, "BucketName", required: true

    member object_key_prefix : ::String, "ObjectKeyPrefix"

    member encryption_option : (AWS::TimestreamWrite::S3EncryptionOption | ::String), "EncryptionOption", converter: AWS::TimestreamWrite::Converters::S3EncryptionOption

    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation tried to access a nonexistent resource. The resource might
  # not be specified correctly, or its status might not be ACTIVE.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class ResumeBatchLoadTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the batch load task to resume.
    member task_id : ::String, "TaskId", required: true

    define_shape_methods
  end

  class ResumeBatchLoadTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Retention properties contain the duration for which your time-series
  # data must be stored in the magnetic store and the memory store.
  class RetentionProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The duration for which data must be stored in the memory store.
    member memory_store_retention_period_in_hours : ::Int64, "MemoryStoreRetentionPeriodInHours", required: true

    # **Required.**
    # The duration for which data must be stored in the magnetic store.
    member magnetic_store_retention_period_in_days : ::Int64, "MagneticStoreRetentionPeriodInDays", required: true

    define_shape_methods
  end

  # The configuration that specifies an S3 location.
  class S3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bucket name of the customer S3 bucket.
    member bucket_name : ::String, "BucketName"

    # The object key preview for the customer S3 location.
    member object_key_prefix : ::String, "ObjectKeyPrefix"

    # The encryption option for the customer S3 location. Options are S3
    # server-side encryption with an S3 managed key or Amazon Web Services
    # managed key.
    member encryption_option : (AWS::TimestreamWrite::S3EncryptionOption | ::String), "EncryptionOption", converter: AWS::TimestreamWrite::Converters::S3EncryptionOption

    # The KMS key ID for the customer S3 location when encrypting with an
    # Amazon Web Services managed key.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamWrite::S3EncryptionOption, S3EncryptionOption,
    {SseS3, "SSE_S3", ""},
    {SseKms, "SSE_KMS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TimestreamWrite::ScalarMeasureValueType, ScalarMeasureValueType,
    {Double, "DOUBLE", ""},
    {Bigint, "BIGINT", ""},
    {Boolean, "BOOLEAN", ""},
    {Varchar, "VARCHAR", ""},
    {Timestamp, "TIMESTAMP", ""},
  )

  # A Schema specifies the expected data model of the table.
  class Schema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A non-empty list of partition keys defining the attributes used to
    # partition the table data. The order of the list determines the
    # partition hierarchy. The name and type of each partition key as well
    # as the partition key order cannot be changed after the table is
    # created. However, the enforcement level of each partition key can be
    # changed.
    member composite_partition_key : ::Array(AWS::TimestreamWrite::PartitionKey), "CompositePartitionKey"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The instance quota of resource exceeded for this account.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Represents a database table in Timestream. Tables contain one or more
  # related time series. You can modify the retention duration of the memory
  # store and the magnetic store for a table.
  class Table
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name that uniquely identifies this table.
    member arn : ::String, "Arn"

    # The name of the Timestream table.
    member table_name : ::String, "TableName"

    # The name of the Timestream database that contains this table.
    member database_name : ::String, "DatabaseName"

    # The current state of the table:
    #
    # - `DELETING` - The table is being deleted.
    # - `ACTIVE` - The table is ready for use.
    member table_status : (AWS::TimestreamWrite::TableStatus | ::String), "TableStatus", converter: AWS::TimestreamWrite::Converters::TableStatus

    # The retention duration for the memory store and magnetic store.
    member retention_properties : AWS::TimestreamWrite::RetentionProperties, "RetentionProperties"

    # The time when the Timestream table was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the Timestream table was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Contains properties to set on the table when enabling magnetic store
    # writes.
    member magnetic_store_write_properties : AWS::TimestreamWrite::MagneticStoreWriteProperties, "MagneticStoreWriteProperties"

    # The schema of the table.
    member schema : AWS::TimestreamWrite::Schema, "Schema"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamWrite::TableStatus, TableStatus,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Restoring, "RESTORING", ""},
  )

  # A tag is a label that you assign to a Timestream database and/or table.
  # Each tag consists of a key and an optional value, both of which you
  # define. With tags, you can categorize databases and/or tables, for
  # example, by purpose, owner, or environment.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the tag. Tag keys are case sensitive.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the tag. Tag values are case-sensitive and can be null.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifies the Timestream resource to which tags should be added. This
    # value is an Amazon Resource Name (ARN).
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tags to be assigned to the Timestream resource.
    member tags : ::Array(AWS::TimestreamWrite::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # Too many requests were made by a user and they exceeded the service
  # quotas. The request was throttled.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamWrite::TimeUnit, TimeUnit,
    {Milliseconds, "MILLISECONDS", ""},
    {Seconds, "SECONDS", ""},
    {Microseconds, "MICROSECONDS", ""},
    {Nanoseconds, "NANOSECONDS", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Timestream resource that the tags will be removed from. This value
    # is an Amazon Resource Name (ARN).
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of tags keys. Existing tags of the resource whose keys are
    # members of this list will be removed from the Timestream resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDatabaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the database.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # The identifier of the new KMS key (`KmsKeyId`) to be used to encrypt
    # the data stored in the database. If the `KmsKeyId` currently
    # registered with the database is the same as the `KmsKeyId` in the
    # request, there will not be any update.
    #
    # You can specify the `KmsKeyId` using any of the following:
    #
    # - Key ID: `1234abcd-12ab-34cd-56ef-1234567890ab`
    # - Key ARN:
    #   `arn:aws:kms:us-east-1:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`
    # - Alias name: `alias/ExampleAlias`
    # - Alias ARN: `arn:aws:kms:us-east-1:111122223333:alias/ExampleAlias`
    member kms_key_id : ::String, "KmsKeyId", required: true

    define_shape_methods
  end

  class UpdateDatabaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member database : AWS::TimestreamWrite::Database, "Database"

    define_shape_methods
  end

  class UpdateTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Timestream database.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # The name of the Timestream table.
    member table_name : ::String, "TableName", required: true

    # The retention duration of the memory store and the magnetic store.
    member retention_properties : AWS::TimestreamWrite::RetentionProperties, "RetentionProperties"

    # Contains properties to set on the table when enabling magnetic store
    # writes.
    member magnetic_store_write_properties : AWS::TimestreamWrite::MagneticStoreWriteProperties, "MagneticStoreWriteProperties"

    # The schema of the table.
    member schema : AWS::TimestreamWrite::Schema, "Schema"

    define_shape_methods
  end

  class UpdateTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated Timestream table.
    member table : AWS::TimestreamWrite::Table, "Table"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # An invalid or malformed request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  class WriteRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Timestream database.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # The name of the Timestream table.
    member table_name : ::String, "TableName", required: true

    # A record that contains the common measure, dimension, time, and
    # version attributes shared across all the records in the request. The
    # measure and dimension attributes specified will be merged with the
    # measure and dimension attributes in the records object when the data
    # is written into Timestream. Dimensions may not overlap, or a
    # `ValidationException` will be thrown. In other words, a record must
    # contain dimensions with unique names.
    member common_attributes : AWS::TimestreamWrite::Record, "CommonAttributes"

    # **Required.**
    # An array of records that contain the unique measure, dimension, time,
    # and version attributes for each time-series data point.
    member records : ::Array(AWS::TimestreamWrite::Record), "Records", required: true

    define_shape_methods
  end

  class WriteRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information on the records ingested by this request.
    member records_ingested : AWS::TimestreamWrite::RecordsIngested, "RecordsIngested"

    define_shape_methods
  end
end
