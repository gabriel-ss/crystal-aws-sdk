require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::TimestreamQuery
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have the necessary permissions to access the account
  # settings.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Configuration settings for notifications related to account settings.
  class AccountSettingsNotificationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An Amazon Resource Name (ARN) that grants Timestream permission to
    # publish notifications. This field is only visible if SNS Topic is
    # provided when updating the account settings.
    member role_arn : ::String, "RoleArn", required: true

    member sns_configuration : AWS::TimestreamQuery::SnsConfiguration, "SnsConfiguration"

    define_shape_methods
  end

  class CancelQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the query that needs to be cancelled. `QueryID` is returned
    # as part of the query result.
    member query_id : ::String, "QueryId", required: true

    define_shape_methods
  end

  class CancelQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `CancellationMessage` is returned when a `CancelQuery` request for
    # the query specified by `QueryId` has already been issued.
    member cancellation_message : ::String, "CancellationMessage"

    define_shape_methods
  end

  # Contains the metadata for query results such as the column names, data
  # types, and other attributes.
  class ColumnInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data type of the result set column. The data type can be a scalar
    # or complex. Scalar data types are integers, strings, doubles,
    # Booleans, and others. Complex data types are types such as arrays,
    # rows, and others.
    member type_ : AWS::TimestreamQuery::Type, "Type", required: true

    # The name of the result set column. The name of the result set is
    # available for columns of all data types except for arrays.
    member name : ::String, "Name"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamQuery::ComputeMode, ComputeMode,
    {OnDemand, "ON_DEMAND", ""},
    {Provisioned, "PROVISIONED", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Unable to poll results for a cancelled query.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateScheduledQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the scheduled query.
    member name : ::String, "Name", required: true

    # **Required.**
    # The query string to run. Parameter names can be specified in the query
    # string `@` character followed by an identifier. The named Parameter
    # `@scheduled_runtime` is reserved and can be used in the query to get
    # the time at which the query is scheduled to run.
    #
    # The timestamp calculated according to the ScheduleConfiguration
    # parameter, will be the value of `@scheduled_runtime` paramater for
    # each query run. For example, consider an instance of a scheduled query
    # executing on 2021-12-01 00:00:00. For this instance, the
    # `@scheduled_runtime` parameter is initialized to the timestamp
    # 2021-12-01 00:00:00 when invoking the query.
    member query_string : ::String, "QueryString", required: true

    # **Required.**
    # The schedule configuration for the query.
    member schedule_configuration : AWS::TimestreamQuery::ScheduleConfiguration, "ScheduleConfiguration", required: true

    # **Required.**
    # Notification configuration for the scheduled query. A notification is
    # sent by Timestream when a query run finishes, when the state is
    # updated or when you delete it.
    member notification_configuration : AWS::TimestreamQuery::NotificationConfiguration, "NotificationConfiguration", required: true

    # Configuration used for writing the result of a query.
    member target_configuration : AWS::TimestreamQuery::TargetConfiguration, "TargetConfiguration"

    # Using a ClientToken makes the call to CreateScheduledQuery idempotent,
    # in other words, making the same request repeatedly will produce the
    # same result. Making multiple identical CreateScheduledQuery requests
    # has the same effect as making a single request.
    #
    # - If CreateScheduledQuery is called without a `ClientToken`, the Query
    #   SDK generates a `ClientToken` on your behalf.
    # - After 8 hours, any request with the same `ClientToken` is treated as
    #   a new request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN for the IAM role that Timestream will assume when running the
    # scheduled query.
    member scheduled_query_execution_role_arn : ::String, "ScheduledQueryExecutionRoleArn", required: true

    # A list of key-value pairs to label the scheduled query.
    member tags : ::Array(AWS::TimestreamQuery::Tag), "Tags"

    # The Amazon KMS key used to encrypt the scheduled query resource,
    # at-rest. If the Amazon KMS key is not specified, the scheduled query
    # resource will be encrypted with a Timestream owned Amazon KMS key. To
    # specify a KMS key, use the key ID, key ARN, alias name, or alias ARN.
    # When using an alias name, prefix the name with *alias/*
    #
    # If ErrorReportConfiguration uses `SSE_KMS` as encryption type, the
    # same KmsKeyId is used to encrypt the error report at rest.
    member kms_key_id : ::String, "KmsKeyId"

    # **Required.**
    # Configuration for error reporting. Error reports will be generated
    # when a problem is encountered when writing the query results.
    member error_report_configuration : AWS::TimestreamQuery::ErrorReportConfiguration, "ErrorReportConfiguration", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", query_string="
      io << "[REDACTED]"
      io << ", schedule_configuration="
      @schedule_configuration.inspect(io)
      io << ", notification_configuration="
      @notification_configuration.inspect(io)
      io << ", target_configuration="
      @target_configuration.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ", scheduled_query_execution_role_arn="
      @scheduled_query_execution_role_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", error_report_configuration="
      @error_report_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateScheduledQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN for the created scheduled query.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  # Datum represents a single data point in a query result.
  class Datum
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates if the data point is a scalar value such as integer, string,
    # double, or Boolean.
    member scalar_value : ::String, "ScalarValue"

    # Indicates if the data point is a timeseries data type.
    member time_series_value : ::Array(AWS::TimestreamQuery::TimeSeriesDataPoint), "TimeSeriesValue"

    # Indicates if the data point is an array.
    member array_value : ::Array(AWS::TimestreamQuery::Datum), "ArrayValue"

    # Indicates if the data point is a row.
    member row_value : AWS::TimestreamQuery::Row, "RowValue"

    # Indicates if the data point is null.
    member null_value : ::Bool, "NullValue"

    define_shape_methods
  end

  class DeleteScheduledQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the scheduled query.
    member scheduled_query_arn : ::String, "ScheduledQueryArn", required: true

    define_shape_methods
  end

  class DescribeAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of [Timestream compute
    # units](https://docs.aws.amazon.com/timestream/latest/developerguide/tcu.html)
    # (TCUs) the service will use at any point in time to serve your
    # queries. To run queries, you must set a minimum capacity of 4 TCU. You
    # can set the maximum number of TCU in multiples of 4, for example, 4,
    # 8, 16, 32, and so on. This configuration is applicable only for
    # on-demand usage of (TCUs).
    member max_query_tcu : ::Int32, "MaxQueryTCU"

    # The pricing model for queries in your account.
    #
    # **Note:**
    #
    # The `QueryPricingModel` parameter is used by several Timestream
    # operations; however, the `UpdateAccountSettings` API operation doesn't
    # recognize any values other than `COMPUTE_UNITS`.
    member query_pricing_model : (AWS::TimestreamQuery::QueryPricingModel | ::String), "QueryPricingModel", converter: AWS::TimestreamQuery::Converters::QueryPricingModel

    # An object that contains the usage settings for Timestream Compute
    # Units (TCUs) in your account for the query workload.
    member query_compute : AWS::TimestreamQuery::QueryComputeResponse, "QueryCompute"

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
    member endpoints : ::Array(AWS::TimestreamQuery::Endpoint), "Endpoints", required: true

    define_shape_methods
  end

  class DescribeScheduledQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the scheduled query.
    member scheduled_query_arn : ::String, "ScheduledQueryArn", required: true

    define_shape_methods
  end

  class DescribeScheduledQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The scheduled query.
    member scheduled_query : AWS::TimestreamQuery::ScheduledQueryDescription, "ScheduledQuery", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " scheduled_query="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # This type is used to map column(s) from the query result to a dimension
  # in the destination table.
  class DimensionMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Column name from query result.
    member name : ::String, "Name", required: true

    # **Required.**
    # Type for the dimension.
    member dimension_value_type : (AWS::TimestreamQuery::DimensionValueType | ::String), "DimensionValueType", converter: AWS::TimestreamQuery::Converters::DimensionValueType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamQuery::DimensionValueType, DimensionValueType,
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

  # Configuration required for error reporting.
  class ErrorReportConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 configuration for the error reports.
    member s3_configuration : AWS::TimestreamQuery::S3Configuration, "S3Configuration", required: true

    define_shape_methods
  end

  # This contains the location of the error report for a single scheduled
  # query call.
  class ErrorReportLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The S3 location where error reports are written.
    member s3_report_location : AWS::TimestreamQuery::S3ReportLocation, "S3ReportLocation"

    define_shape_methods
  end

  class ExecuteScheduledQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the scheduled query.
    member scheduled_query_arn : ::String, "ScheduledQueryArn", required: true

    # **Required.**
    # The timestamp in UTC. Query will be run as if it was invoked at this
    # timestamp.
    member invocation_time : ::Time, "InvocationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Not used.
    member client_token : ::String, "ClientToken"

    # Encapsulates settings for enabling `QueryInsights`.
    #
    # Enabling `QueryInsights` returns insights and metrics as a part of the
    # Amazon SNS notification for the query that you executed. You can use
    # `QueryInsights` to tune your query performance and cost.
    member query_insights : AWS::TimestreamQuery::ScheduledQueryInsights, "QueryInsights"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " scheduled_query_arn="
      @scheduled_query_arn.inspect(io)
      io << ", invocation_time="
      @invocation_time.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ", query_insights="
      @query_insights.inspect(io)
      io << ">"
    end
  end

  # Statistics for a single scheduled query run.
  class ExecutionStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Total time, measured in milliseconds, that was needed for the
    # scheduled query run to complete.
    member execution_time_in_millis : ::Int64, "ExecutionTimeInMillis", default: 0_i64

    # Data writes metered for records ingested in a single scheduled query
    # run.
    member data_writes : ::Int64, "DataWrites", default: 0_i64

    # Bytes metered for a single scheduled query run.
    member bytes_metered : ::Int64, "BytesMetered", default: 0_i64

    # Bytes scanned for a single scheduled query run.
    member cumulative_bytes_scanned : ::Int64, "CumulativeBytesScanned", default: 0_i64

    # The number of records ingested for a single scheduled query run.
    member records_ingested : ::Int64, "RecordsIngested", default: 0_i64

    # Number of rows present in the output from running a query before
    # ingestion to destination data source.
    member query_result_rows : ::Int64, "QueryResultRows", default: 0_i64

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal server error occurred while processing the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidEndpointExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested endpoint is invalid.
  class InvalidEndpointException < ServiceError
    json_error InvalidEndpointExceptionPayload, message: message, message_key: "Message"
  end

  # Configuration object that contains the most recent account settings
  # update, visible only if settings have been updated previously.
  class LastUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of TimeStream Compute Units (TCUs) requested in the last
    # account settings update.
    member target_query_tcu : ::Int32, "TargetQueryTCU"

    # The status of the last update. Can be either `PENDING`, `FAILED`, or
    # `SUCCEEDED`.
    member status : (AWS::TimestreamQuery::LastUpdateStatus | ::String), "Status", converter: AWS::TimestreamQuery::Converters::LastUpdateStatus

    # Error message describing the last account settings update status,
    # visible only if an error occurred.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamQuery::LastUpdateStatus, LastUpdateStatus,
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  class ListScheduledQueriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of items to return in the output. If the total
    # number of items available is more than the value specified, a
    # `NextToken` is provided in the output. To resume pagination, provide
    # the `NextToken` value as the argument to the subsequent call to
    # `ListScheduledQueriesRequest`.
    member max_results : ::Int32, "MaxResults"

    # A pagination token to resume pagination.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListScheduledQueriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of scheduled queries.
    member scheduled_queries : ::Array(AWS::TimestreamQuery::ScheduledQuery), "ScheduledQueries", required: true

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

    # The maximum number of tags to return.
    member max_results : ::Int32, "MaxResults"

    # A pagination token to resume pagination.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tags currently associated with the Timestream resource.
    member tags : ::Array(AWS::TimestreamQuery::Tag), "Tags", required: true

    # A pagination token to resume pagination with a subsequent call to
    # `ListTagsForResourceResponse`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamQuery::MeasureValueType, MeasureValueType,
    {Bigint, "BIGINT", ""},
    {Boolean, "BOOLEAN", ""},
    {Double, "DOUBLE", ""},
    {Varchar, "VARCHAR", ""},
    {Multi, "MULTI", ""},
  )

  # MixedMeasureMappings are mappings that can be used to ingest data into a
  # mixture of narrow and multi measures in the derived table.
  class MixedMeasureMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Type of the value that is to be read from sourceColumn. If the mapping
    # is for MULTI, use MeasureValueType.MULTI.
    member measure_value_type : (AWS::TimestreamQuery::MeasureValueType | ::String), "MeasureValueType", converter: AWS::TimestreamQuery::Converters::MeasureValueType, required: true

    # Refers to the value of measure_name in a result row. This field is
    # required if MeasureNameColumn is provided.
    member measure_name : ::String, "MeasureName"

    # This field refers to the source column from which measure-value is to
    # be read for result materialization.
    member source_column : ::String, "SourceColumn"

    # Target measure name to be used. If not provided, the target measure
    # name by default would be measure-name if provided, or sourceColumn
    # otherwise.
    member target_measure_name : ::String, "TargetMeasureName"

    # Required when measureValueType is MULTI. Attribute mappings for MULTI
    # value measures.
    member multi_measure_attribute_mappings : ::Array(AWS::TimestreamQuery::MultiMeasureAttributeMapping), "MultiMeasureAttributeMappings"

    define_shape_methods
  end

  # Attribute mapping for MULTI value measures.
  class MultiMeasureAttributeMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Source column from where the attribute value is to be read.
    member source_column : ::String, "SourceColumn", required: true

    # **Required.**
    # Type of the attribute to be read from the source column.
    member measure_value_type : (AWS::TimestreamQuery::ScalarMeasureValueType | ::String), "MeasureValueType", converter: AWS::TimestreamQuery::Converters::ScalarMeasureValueType, required: true

    # Custom name to be used for attribute name in derived table. If not
    # provided, source column name would be used.
    member target_multi_measure_attribute_name : ::String, "TargetMultiMeasureAttributeName"

    define_shape_methods
  end

  # Only one of MixedMeasureMappings or MultiMeasureMappings is to be
  # provided. MultiMeasureMappings can be used to ingest data as multi
  # measures in the derived table.
  class MultiMeasureMappings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Required. Attribute mappings to be used for mapping query results to
    # ingest data for multi-measure attributes.
    member multi_measure_attribute_mappings : ::Array(AWS::TimestreamQuery::MultiMeasureAttributeMapping), "MultiMeasureAttributeMappings", required: true

    # The name of the target multi-measure name in the derived table. This
    # input is required when measureNameColumn is not provided. If
    # MeasureNameColumn is provided, then value from that column will be
    # used as multi-measure name.
    member target_multi_measure_name : ::String, "TargetMultiMeasureName"

    define_shape_methods
  end

  # Notification configuration for a scheduled query. A notification is sent
  # by Timestream when a scheduled query is created, its state is updated or
  # when it is deleted.
  class NotificationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the Amazon Simple Notification Service (SNS)
    # configuration. This field is visible only when SNS Topic is provided
    # when updating the account settings.
    member sns_configuration : AWS::TimestreamQuery::SnsConfiguration, "SnsConfiguration", required: true

    define_shape_methods
  end

  # Mapping for named parameters.
  class ParameterMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Parameter name.
    member name : ::String, "Name", required: true

    # **Required.**
    member type_ : AWS::TimestreamQuery::Type, "Type", required: true

    define_shape_methods
  end

  class PrepareQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Timestream query string that you want to use as a prepared
    # statement. Parameter names can be specified in the query string `@`
    # character followed by an identifier.
    member query_string : ::String, "QueryString", required: true

    # By setting this value to `true`, Timestream will only validate that
    # the query string is a valid Timestream query, and not store the
    # prepared query for later use.
    member validate_only : ::Bool, "ValidateOnly"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_string="
      io << "[REDACTED]"
      io << ", validate_only="
      @validate_only.inspect(io)
      io << ">"
    end
  end

  class PrepareQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The query string that you want prepare.
    member query_string : ::String, "QueryString", required: true

    # **Required.**
    # A list of SELECT clause columns of the submitted query string.
    member columns : ::Array(AWS::TimestreamQuery::SelectColumn), "Columns", required: true

    # **Required.**
    # A list of parameters used in the submitted query string.
    member parameters : ::Array(AWS::TimestreamQuery::ParameterMapping), "Parameters", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_string="
      io << "[REDACTED]"
      io << ", columns="
      @columns.inspect(io)
      io << ", parameters="
      @parameters.inspect(io)
      io << ">"
    end
  end

  # A request to update the provisioned capacity settings for querying data.
  class ProvisionedCapacityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The target compute capacity for querying data, specified in Timestream
    # Compute Units (TCUs).
    member target_query_tcu : ::Int32, "TargetQueryTCU", required: true

    # Configuration settings for notifications related to the provisioned
    # capacity update.
    member notification_configuration : AWS::TimestreamQuery::AccountSettingsNotificationConfiguration, "NotificationConfiguration"

    define_shape_methods
  end

  # The response to a request to update the provisioned capacity settings
  # for querying data.
  class ProvisionedCapacityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of Timestream Compute Units (TCUs) provisioned in the
    # account. This field is only visible when the compute mode is
    # `PROVISIONED`.
    member active_query_tcu : ::Int32, "ActiveQueryTCU"

    # An object that contains settings for notifications that are sent
    # whenever the provisioned capacity settings are modified. This field is
    # only visible when the compute mode is `PROVISIONED`.
    member notification_configuration : AWS::TimestreamQuery::AccountSettingsNotificationConfiguration, "NotificationConfiguration"

    # Information about the last update to the provisioned capacity
    # settings.
    member last_update : AWS::TimestreamQuery::LastUpdate, "LastUpdate"

    define_shape_methods
  end

  # A request to retrieve or update the compute capacity settings for
  # querying data.
  class QueryComputeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The mode in which Timestream Compute Units (TCUs) are allocated and
    # utilized within an account. Note that in the Asia Pacific (Mumbai)
    # region, the API operation only recognizes the value `PROVISIONED`.
    member compute_mode : (AWS::TimestreamQuery::ComputeMode | ::String), "ComputeMode", converter: AWS::TimestreamQuery::Converters::ComputeMode

    # Configuration object that contains settings for provisioned Timestream
    # Compute Units (TCUs) in your account.
    member provisioned_capacity : AWS::TimestreamQuery::ProvisionedCapacityRequest, "ProvisionedCapacity"

    define_shape_methods
  end

  # The response to a request to retrieve or update the compute capacity
  # settings for querying data.
  class QueryComputeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The mode in which Timestream Compute Units (TCUs) are allocated and
    # utilized within an account. Note that in the Asia Pacific (Mumbai)
    # region, the API operation only recognizes the value `PROVISIONED`.
    member compute_mode : (AWS::TimestreamQuery::ComputeMode | ::String), "ComputeMode", converter: AWS::TimestreamQuery::Converters::ComputeMode

    # Configuration object that contains settings for provisioned Timestream
    # Compute Units (TCUs) in your account.
    member provisioned_capacity : AWS::TimestreamQuery::ProvisionedCapacityResponse, "ProvisionedCapacity"

    define_shape_methods
  end

  struct QueryExecutionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Timestream was unable to run the query successfully.
  class QueryExecutionException < ServiceError
    json_error QueryExecutionExceptionPayload, message: message, message_key: "Message"
  end

  # `QueryInsights` is a performance tuning feature that helps you optimize
  # your queries, reducing costs and improving performance. With
  # `QueryInsights`, you can assess the pruning efficiency of your queries
  # and identify areas for improvement to enhance query performance. With
  # `QueryInsights`, you can also analyze the effectiveness of your queries
  # in terms of temporal and spatial pruning, and identify opportunities to
  # improve performance. Specifically, you can evaluate how well your
  # queries use time-based and partition key-based indexing strategies to
  # optimize data retrieval. To optimize query performance, it's essential
  # that you fine-tune both the temporal and spatial parameters that govern
  # query execution.
  #
  # The key metrics provided by `QueryInsights` are `QuerySpatialCoverage`
  # and `QueryTemporalRange`. `QuerySpatialCoverage` indicates how much of
  # the spatial axis the query scans, with lower values being more
  # efficient. `QueryTemporalRange` shows the time range scanned, with
  # narrower ranges being more performant.
  #
  # **Benefits of QueryInsights**
  #
  # The following are the key benefits of using `QueryInsights`:
  #
  # - **Identifying inefficient queries** – `QueryInsights` provides
  #   information on the time-based and attribute-based pruning of the
  #   tables accessed by the query. This information helps you identify the
  #   tables that are sub-optimally accessed.
  # - **Optimizing your data model and partitioning** – You can use the
  #   `QueryInsights` information to access and fine-tune your data model
  #   and partitioning strategy.
  # - **Tuning queries** – `QueryInsights` highlights opportunities to use
  #   indexes more effectively.
  #
  # **Note:**
  #
  # The maximum number of `Query` API requests you're allowed to make with
  # `QueryInsights` enabled is 1 query per second (QPS). If you exceed this
  # query rate, it might result in throttling.
  class QueryInsights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides the following modes to enable `QueryInsights`:
    #
    # - `ENABLED_WITH_RATE_CONTROL` – Enables `QueryInsights` for the
    #   queries being processed. This mode also includes a rate control
    #   mechanism, which limits the `QueryInsights` feature to 1 query per
    #   second (QPS).
    # - `DISABLED` – Disables `QueryInsights`.
    member mode : (AWS::TimestreamQuery::QueryInsightsMode | ::String), "Mode", converter: AWS::TimestreamQuery::Converters::QueryInsightsMode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamQuery::QueryInsightsMode, QueryInsightsMode,
    {EnabledWithRateControl, "ENABLED_WITH_RATE_CONTROL", ""},
    {Disabled, "DISABLED", ""},
  )

  # Provides various insights and metrics related to the query that you
  # executed.
  class QueryInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides insights into the spatial coverage of the query, including
    # the table with sub-optimal (max) spatial pruning. This information can
    # help you identify areas for improvement in your partitioning strategy
    # to enhance spatial pruning.
    member query_spatial_coverage : AWS::TimestreamQuery::QuerySpatialCoverage, "QuerySpatialCoverage"

    # Provides insights into the temporal range of the query, including the
    # table with the largest (max) time range. Following are some of the
    # potential options for optimizing time-based pruning:
    #
    # - Add missing time-predicates.
    # - Remove functions around the time predicates.
    # - Add time predicates to all the sub-queries.
    member query_temporal_range : AWS::TimestreamQuery::QueryTemporalRange, "QueryTemporalRange"

    # Indicates the number of tables in the query.
    member query_table_count : ::Int64, "QueryTableCount"

    # Indicates the total number of rows returned as part of the query
    # result set. You can use this data to validate if the number of rows in
    # the result set have changed as part of the query tuning exercise.
    member output_rows : ::Int64, "OutputRows"

    # Indicates the size of query result set in bytes. You can use this data
    # to validate if the result set has changed as part of the query tuning
    # exercise.
    member output_bytes : ::Int64, "OutputBytes"

    # Indicates the partitions created by the `Unload` operation.
    member unload_partition_count : ::Int64, "UnloadPartitionCount"

    # Indicates the rows written by the `Unload` query.
    member unload_written_rows : ::Int64, "UnloadWrittenRows"

    # Indicates the size, in bytes, written by the `Unload` operation.
    member unload_written_bytes : ::Int64, "UnloadWrittenBytes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamQuery::QueryPricingModel, QueryPricingModel,
    {BytesScanned, "BYTES_SCANNED", ""},
    {ComputeUnits, "COMPUTE_UNITS", ""},
  )

  class QueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The query to be run by Timestream.
    member query_string : ::String, "QueryString", required: true

    # Unique, case-sensitive string of up to 64 ASCII characters specified
    # when a `Query` request is made. Providing a `ClientToken` makes the
    # call to `Query` *idempotent*. This means that running the same query
    # repeatedly will produce the same result. In other words, making
    # multiple identical `Query` requests has the same effect as making a
    # single request. When using `ClientToken` in a query, note the
    # following:
    #
    # - If the Query API is instantiated without a `ClientToken`, the Query
    #   SDK generates a `ClientToken` on your behalf.
    # - If the `Query` invocation only contains the `ClientToken` but does
    #   not include a `NextToken`, that invocation of `Query` is assumed to
    #   be a new query run.
    # - If the invocation contains `NextToken`, that particular invocation
    #   is assumed to be a subsequent invocation of a prior call to the
    #   Query API, and a result set is returned.
    # - After 4 hours, any request with the same `ClientToken` is treated as
    #   a new request.
    member client_token : ::String, "ClientToken"

    # A pagination token used to return a set of results. When the `Query`
    # API is invoked using `NextToken`, that particular invocation is
    # assumed to be a subsequent invocation of a prior call to `Query`, and
    # a result set is returned. However, if the `Query` invocation only
    # contains the `ClientToken`, that invocation of `Query` is assumed to
    # be a new query run.
    #
    # Note the following when using NextToken in a query:
    #
    # - A pagination token can be used for up to five `Query` invocations,
    #   OR for a duration of up to 1 hour – whichever comes first.
    # - Using the same `NextToken` will return the same set of records. To
    #   keep paginating through the result set, you must to use the most
    #   recent `nextToken`.
    # - Suppose a `Query` invocation returns two `NextToken` values,
    #   `TokenA` and `TokenB`. If `TokenB` is used in a subsequent `Query`
    #   invocation, then `TokenA` is invalidated and cannot be reused.
    # - To request a previous result set from a query after pagination has
    #   begun, you must re-invoke the Query API.
    # - The latest `NextToken` should be used to paginate until `null` is
    #   returned, at which point a new `NextToken` should be used.
    # - If the IAM principal of the query initiator and the result reader
    #   are not the same and/or the query initiator and the result reader do
    #   not have the same query string in the query requests, the query will
    #   fail with an `Invalid pagination token` error.
    member next_token : ::String, "NextToken"

    # The total number of rows to be returned in the `Query` output. The
    # initial run of `Query` with a `MaxRows` value specified will return
    # the result set of the query in two cases:
    #
    # - The size of the result is less than `1MB`.
    # - The number of rows in the result set is less than the value of
    #   `maxRows`.
    #
    # Otherwise, the initial invocation of `Query` only returns a
    # `NextToken`, which can then be used in subsequent calls to fetch the
    # result set. To resume pagination, provide the `NextToken` value in the
    # subsequent command.
    #
    # If the row size is large (e.g. a row has many columns), Timestream may
    # return fewer rows to keep the response size from exceeding the 1 MB
    # limit. If `MaxRows` is not provided, Timestream will send the
    # necessary number of rows to meet the 1 MB limit.
    member max_rows : ::Int32, "MaxRows"

    # Encapsulates settings for enabling `QueryInsights`.
    #
    # Enabling `QueryInsights` returns insights and metrics in addition to
    # query results for the query that you executed. You can use
    # `QueryInsights` to tune your query performance.
    member query_insights : AWS::TimestreamQuery::QueryInsights, "QueryInsights"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_string="
      io << "[REDACTED]"
      io << ", client_token="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_rows="
      @max_rows.inspect(io)
      io << ", query_insights="
      @query_insights.inspect(io)
      io << ">"
    end
  end

  class QueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique ID for the given query.
    member query_id : ::String, "QueryId", required: true

    # **Required.**
    # The result set rows returned by the query.
    member rows : ::Array(AWS::TimestreamQuery::Row), "Rows", required: true

    # **Required.**
    # The column data types of the returned result set.
    member column_info : ::Array(AWS::TimestreamQuery::ColumnInfo), "ColumnInfo", required: true

    # A pagination token that can be used again on a `Query` call to get the
    # next set of results.
    member next_token : ::String, "NextToken"

    # Information about the status of the query, including progress and
    # bytes scanned.
    member query_status : AWS::TimestreamQuery::QueryStatus, "QueryStatus"

    # Encapsulates `QueryInsights` containing insights and metrics related
    # to the query that you executed.
    member query_insights_response : AWS::TimestreamQuery::QueryInsightsResponse, "QueryInsightsResponse"

    define_shape_methods
  end

  # Provides insights into the spatial coverage of the query, including the
  # table with sub-optimal (max) spatial pruning. This information can help
  # you identify areas for improvement in your partitioning strategy to
  # enhance spatial pruning
  #
  # For example, you can do the following with the `QuerySpatialCoverage`
  # information:
  #
  # - Add measure_name or use [customer-defined partition
  #   key](https://docs.aws.amazon.com/timestream/latest/developerguide/customer-defined-partition-keys.html)
  #   (CDPK) predicates.
  # - If you've already done the preceding action, remove functions around
  #   them or clauses, such as `LIKE`.
  class QuerySpatialCoverage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides insights into the spatial coverage of the executed query and
    # the table with the most inefficient spatial pruning.
    #
    # - `Value` – The maximum ratio of spatial coverage.
    # - `TableArn` – The Amazon Resource Name (ARN) of the table with
    #   sub-optimal spatial pruning.
    # - `PartitionKey` – The partition key used for partitioning, which
    #   can be a default `measure_name` or a CDPK.
    member max : AWS::TimestreamQuery::QuerySpatialCoverageMax, "Max"

    define_shape_methods
  end

  # Provides insights into the table with the most sub-optimal spatial range
  # scanned by your query.
  class QuerySpatialCoverageMax
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum ratio of spatial coverage.
    member value : ::Float64, "Value", default: 0.0, converter: AWS::JSON::Float64Converter

    # The Amazon Resource Name (ARN) of the table with the most sub-optimal
    # spatial pruning.
    member table_arn : ::String, "TableArn"

    # The partition key used for partitioning, which can be a default
    # `measure_name` or a [customer defined partition
    # key](https://docs.aws.amazon.com/timestream/latest/developerguide/customer-defined-partition-keys.html).
    member partition_key : ::Array(::String), "PartitionKey"

    define_shape_methods
  end

  # Information about the status of the query, including progress and bytes
  # scanned.
  class QueryStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The progress of the query, expressed as a percentage.
    member progress_percentage : ::Float64, "ProgressPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    # The amount of data scanned by the query in bytes. This is a cumulative
    # sum and represents the total amount of bytes scanned since the query
    # was started.
    member cumulative_bytes_scanned : ::Int64, "CumulativeBytesScanned", default: 0_i64

    # The amount of data scanned by the query in bytes that you will be
    # charged for. This is a cumulative sum and represents the total amount
    # of data that you will be charged for since the query was started. The
    # charge is applied only once and is either applied when the query
    # completes running or when the query is cancelled.
    member cumulative_bytes_metered : ::Int64, "CumulativeBytesMetered", default: 0_i64

    define_shape_methods
  end

  # Provides insights into the temporal range of the query, including the
  # table with the largest (max) time range.
  class QueryTemporalRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Encapsulates the following properties that provide insights into the
    # most sub-optimal performing table on the temporal axis:
    #
    # - `Value` – The maximum duration in nanoseconds between the start
    #   and end of the query.
    # - `TableArn` – The Amazon Resource Name (ARN) of the table which is
    #   queried with the largest time range.
    member max : AWS::TimestreamQuery::QueryTemporalRangeMax, "Max"

    define_shape_methods
  end

  # Provides insights into the table with the most sub-optimal temporal
  # pruning scanned by your query.
  class QueryTemporalRangeMax
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum duration in nanoseconds between the start and end of the
    # query.
    member value : ::Int64, "Value", default: 0_i64

    # The Amazon Resource Name (ARN) of the table which is queried with the
    # largest time range.
    member table_arn : ::String, "TableArn"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The ARN of the scheduled query.
    member scheduled_query_arn : ::String, "ScheduledQueryArn"

    define_shape_methods
  end

  # The requested resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Represents a single row in the query results.
  class Row
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of data points in a single row of the result set.
    member data : ::Array(AWS::TimestreamQuery::Datum), "Data", required: true

    define_shape_methods
  end

  # Details on S3 location for error reports that result from running a
  # query.
  class S3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the S3 bucket under which error reports will be created.
    member bucket_name : ::String, "BucketName", required: true

    # Prefix for the error report key. Timestream by default adds the
    # following prefix to the error report path.
    member object_key_prefix : ::String, "ObjectKeyPrefix"

    # Encryption at rest options for the error reports. If no encryption
    # option is specified, Timestream will choose SSE_S3 as default.
    member encryption_option : (AWS::TimestreamQuery::S3EncryptionOption | ::String), "EncryptionOption", converter: AWS::TimestreamQuery::Converters::S3EncryptionOption

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamQuery::S3EncryptionOption, S3EncryptionOption,
    {SseS3, "SSE_S3", ""},
    {SseKms, "SSE_KMS", ""},
  )

  # S3 report location for the scheduled query run.
  class S3ReportLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # S3 bucket name.
    member bucket_name : ::String, "BucketName"

    # S3 key.
    member object_key : ::String, "ObjectKey"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamQuery::ScalarMeasureValueType, ScalarMeasureValueType,
    {Bigint, "BIGINT", ""},
    {Boolean, "BOOLEAN", ""},
    {Double, "DOUBLE", ""},
    {Varchar, "VARCHAR", ""},
    {Timestamp, "TIMESTAMP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TimestreamQuery::ScalarType, ScalarType,
    {Varchar, "VARCHAR", ""},
    {Boolean, "BOOLEAN", ""},
    {Bigint, "BIGINT", ""},
    {Double, "DOUBLE", ""},
    {Timestamp, "TIMESTAMP", ""},
    {Date, "DATE", ""},
    {Time, "TIME", ""},
    {IntervalDayToSecond, "INTERVAL_DAY_TO_SECOND", ""},
    {IntervalYearToMonth, "INTERVAL_YEAR_TO_MONTH", ""},
    {Unknown, "UNKNOWN", ""},
    {Integer, "INTEGER", ""},
  )

  # Configuration of the schedule of the query.
  class ScheduleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An expression that denotes when to trigger the scheduled query run.
    # This can be a cron expression or a rate expression.
    member schedule_expression : ::String, "ScheduleExpression", required: true

    define_shape_methods
  end

  # Scheduled Query
  class ScheduledQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the scheduled query.
    member name : ::String, "Name", required: true

    # **Required.**
    # State of scheduled query.
    member state : (AWS::TimestreamQuery::ScheduledQueryState | ::String), "State", converter: AWS::TimestreamQuery::Converters::ScheduledQueryState, required: true

    # The creation time of the scheduled query.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the scheduled query was run.
    member previous_invocation_time : ::Time, "PreviousInvocationTime", converter: AWS::JSON::EpochSecondsConverter

    # The next time the scheduled query is to be run.
    member next_invocation_time : ::Time, "NextInvocationTime", converter: AWS::JSON::EpochSecondsConverter

    # Configuration for scheduled query error reporting.
    member error_report_configuration : AWS::TimestreamQuery::ErrorReportConfiguration, "ErrorReportConfiguration"

    # Target data source where final scheduled query result will be written.
    member target_destination : AWS::TimestreamQuery::TargetDestination, "TargetDestination"

    # Status of the last scheduled query run.
    member last_run_status : (AWS::TimestreamQuery::ScheduledQueryRunStatus | ::String), "LastRunStatus", converter: AWS::TimestreamQuery::Converters::ScheduledQueryRunStatus

    define_shape_methods
  end

  # Structure that describes scheduled query.
  class ScheduledQueryDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Scheduled query ARN.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # Name of the scheduled query.
    member name : ::String, "Name", required: true

    # **Required.**
    # The query to be run.
    member query_string : ::String, "QueryString", required: true

    # **Required.**
    # State of the scheduled query.
    member state : (AWS::TimestreamQuery::ScheduledQueryState | ::String), "State", converter: AWS::TimestreamQuery::Converters::ScheduledQueryState, required: true

    # **Required.**
    # Schedule configuration.
    member schedule_configuration : AWS::TimestreamQuery::ScheduleConfiguration, "ScheduleConfiguration", required: true

    # **Required.**
    # Notification configuration.
    member notification_configuration : AWS::TimestreamQuery::NotificationConfiguration, "NotificationConfiguration", required: true

    # Creation time of the scheduled query.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # Last time the query was run.
    member previous_invocation_time : ::Time, "PreviousInvocationTime", converter: AWS::JSON::EpochSecondsConverter

    # The next time the scheduled query is scheduled to run.
    member next_invocation_time : ::Time, "NextInvocationTime", converter: AWS::JSON::EpochSecondsConverter

    # Scheduled query target store configuration.
    member target_configuration : AWS::TimestreamQuery::TargetConfiguration, "TargetConfiguration"

    # IAM role that Timestream uses to run the schedule query.
    member scheduled_query_execution_role_arn : ::String, "ScheduledQueryExecutionRoleArn"

    # A customer provided KMS key used to encrypt the scheduled query
    # resource.
    member kms_key_id : ::String, "KmsKeyId"

    # Error-reporting configuration for the scheduled query.
    member error_report_configuration : AWS::TimestreamQuery::ErrorReportConfiguration, "ErrorReportConfiguration"

    # Runtime summary for the last scheduled query run.
    member last_run_summary : AWS::TimestreamQuery::ScheduledQueryRunSummary, "LastRunSummary"

    # Runtime summary for the last five failed scheduled query runs.
    member recently_failed_runs : ::Array(AWS::TimestreamQuery::ScheduledQueryRunSummary), "RecentlyFailedRuns"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", query_string="
      io << "[REDACTED]"
      io << ", state="
      @state.inspect(io)
      io << ", schedule_configuration="
      @schedule_configuration.inspect(io)
      io << ", notification_configuration="
      @notification_configuration.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", previous_invocation_time="
      @previous_invocation_time.inspect(io)
      io << ", next_invocation_time="
      @next_invocation_time.inspect(io)
      io << ", target_configuration="
      @target_configuration.inspect(io)
      io << ", scheduled_query_execution_role_arn="
      @scheduled_query_execution_role_arn.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", error_report_configuration="
      @error_report_configuration.inspect(io)
      io << ", last_run_summary="
      @last_run_summary.inspect(io)
      io << ", recently_failed_runs="
      @recently_failed_runs.inspect(io)
      io << ">"
    end
  end

  # Encapsulates settings for enabling `QueryInsights` on an
  # `ExecuteScheduledQueryRequest`.
  class ScheduledQueryInsights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides the following modes to enable `ScheduledQueryInsights`:
    #
    # - `ENABLED_WITH_RATE_CONTROL` – Enables `ScheduledQueryInsights` for
    #   the queries being processed. This mode also includes a rate control
    #   mechanism, which limits the `QueryInsights` feature to 1 query per
    #   second (QPS).
    # - `DISABLED` – Disables `ScheduledQueryInsights`.
    member mode : (AWS::TimestreamQuery::ScheduledQueryInsightsMode | ::String), "Mode", converter: AWS::TimestreamQuery::Converters::ScheduledQueryInsightsMode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamQuery::ScheduledQueryInsightsMode, ScheduledQueryInsightsMode,
    {EnabledWithRateControl, "ENABLED_WITH_RATE_CONTROL", ""},
    {Disabled, "DISABLED", ""},
  )

  # Provides various insights and metrics related to the
  # `ExecuteScheduledQueryRequest` that was executed.
  class ScheduledQueryInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides insights into the spatial coverage of the query, including
    # the table with sub-optimal (max) spatial pruning. This information can
    # help you identify areas for improvement in your partitioning strategy
    # to enhance spatial pruning.
    member query_spatial_coverage : AWS::TimestreamQuery::QuerySpatialCoverage, "QuerySpatialCoverage"

    # Provides insights into the temporal range of the query, including the
    # table with the largest (max) time range. Following are some of the
    # potential options for optimizing time-based pruning:
    #
    # - Add missing time-predicates.
    # - Remove functions around the time predicates.
    # - Add time predicates to all the sub-queries.
    member query_temporal_range : AWS::TimestreamQuery::QueryTemporalRange, "QueryTemporalRange"

    # Indicates the number of tables in the query.
    member query_table_count : ::Int64, "QueryTableCount"

    # Indicates the total number of rows returned as part of the query
    # result set. You can use this data to validate if the number of rows in
    # the result set have changed as part of the query tuning exercise.
    member output_rows : ::Int64, "OutputRows"

    # Indicates the size of query result set in bytes. You can use this data
    # to validate if the result set has changed as part of the query tuning
    # exercise.
    member output_bytes : ::Int64, "OutputBytes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamQuery::ScheduledQueryRunStatus, ScheduledQueryRunStatus,
    {AutoTriggerSuccess, "AUTO_TRIGGER_SUCCESS", ""},
    {AutoTriggerFailure, "AUTO_TRIGGER_FAILURE", ""},
    {ManualTriggerSuccess, "MANUAL_TRIGGER_SUCCESS", ""},
    {ManualTriggerFailure, "MANUAL_TRIGGER_FAILURE", ""},
  )

  # Run summary for the scheduled query
  class ScheduledQueryRunSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # InvocationTime for this run. This is the time at which the query is
    # scheduled to run. Parameter `@scheduled_runtime` can be used in the
    # query to get the value.
    member invocation_time : ::Time, "InvocationTime", converter: AWS::JSON::EpochSecondsConverter

    # The actual time when the query was run.
    member trigger_time : ::Time, "TriggerTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of a scheduled query run.
    member run_status : (AWS::TimestreamQuery::ScheduledQueryRunStatus | ::String), "RunStatus", converter: AWS::TimestreamQuery::Converters::ScheduledQueryRunStatus

    # Runtime statistics for a scheduled run.
    member execution_stats : AWS::TimestreamQuery::ExecutionStats, "ExecutionStats"

    # Provides various insights and metrics related to the run summary of
    # the scheduled query.
    member query_insights_response : AWS::TimestreamQuery::ScheduledQueryInsightsResponse, "QueryInsightsResponse"

    # S3 location for error report.
    member error_report_location : AWS::TimestreamQuery::ErrorReportLocation, "ErrorReportLocation"

    # Error message for the scheduled query in case of failure. You might
    # have to look at the error report to get more detailed error reasons.
    member failure_reason : ::String, "FailureReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamQuery::ScheduledQueryState, ScheduledQueryState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Details of the column that is returned by the query.
  class SelectColumn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the column.
    member name : ::String, "Name"

    member type_ : AWS::TimestreamQuery::Type, "Type"

    # Database that has this column.
    member database_name : ::String, "DatabaseName"

    # Table within the database that has this column.
    member table_name : ::String, "TableName"

    # True, if the column name was aliased by the query. False otherwise.
    member aliased : ::Bool, "Aliased"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have exceeded the service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Details on SNS that are required to send the notification.
  class SnsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # SNS topic ARN that the scheduled query status notifications will be
    # sent to.
    member topic_arn : ::String, "TopicArn", required: true

    define_shape_methods
  end

  # A tag is a label that you assign to a Timestream database and/or table.
  # Each tag consists of a key and an optional value, both of which you
  # define. Tags enable you to categorize databases and/or tables, for
  # example, by purpose, owner, or environment.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the tag. Tag keys are case sensitive.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the tag. Tag values are case sensitive and can be null.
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
    member tags : ::Array(AWS::TimestreamQuery::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Configuration used for writing the output of a query.
  class TargetConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configuration needed to write data into the Timestream database and
    # table.
    member timestream_configuration : AWS::TimestreamQuery::TimestreamConfiguration, "TimestreamConfiguration", required: true

    define_shape_methods
  end

  # Destination details to write data for a target data source. Current
  # supported data source is Timestream.
  class TargetDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Query result destination details for Timestream data source.
    member timestream_destination : AWS::TimestreamQuery::TimestreamDestination, "TimestreamDestination"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was throttled due to excessive requests.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  # The timeseries data type represents the values of a measure over time. A
  # time series is an array of rows of timestamps and measure values, with
  # rows sorted in ascending order of time. A TimeSeriesDataPoint is a
  # single data point in the time series. It represents a tuple of (time,
  # measure value) in a time series.
  class TimeSeriesDataPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp when the measure value was collected.
    member time : ::String, "Time", required: true

    # **Required.**
    # The measure value for the data point.
    member value : AWS::TimestreamQuery::Datum, "Value", required: true

    define_shape_methods
  end

  # Configuration to write data into Timestream database and table. This
  # configuration allows the user to map the query result select columns
  # into the destination table columns.
  class TimestreamConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of Timestream database to which the query result will be written.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # Name of Timestream table that the query result will be written to. The
    # table should be within the same database that is provided in
    # Timestream configuration.
    member table_name : ::String, "TableName", required: true

    # **Required.**
    # Column from query result that should be used as the time column in
    # destination table. Column type for this should be TIMESTAMP.
    member time_column : ::String, "TimeColumn", required: true

    # **Required.**
    # This is to allow mapping column(s) from the query result to the
    # dimension in the destination table.
    member dimension_mappings : ::Array(AWS::TimestreamQuery::DimensionMapping), "DimensionMappings", required: true

    # Multi-measure mappings.
    member multi_measure_mappings : AWS::TimestreamQuery::MultiMeasureMappings, "MultiMeasureMappings"

    # Specifies how to map measures to multi-measure records.
    member mixed_measure_mappings : ::Array(AWS::TimestreamQuery::MixedMeasureMapping), "MixedMeasureMappings"

    # Name of the measure column.
    member measure_name_column : ::String, "MeasureNameColumn"

    define_shape_methods
  end

  # Destination for scheduled query.
  class TimestreamDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Timestream database name.
    member database_name : ::String, "DatabaseName"

    # Timestream table name.
    member table_name : ::String, "TableName"

    define_shape_methods
  end

  # Contains the data type of a column in a query result set. The data type
  # can be scalar or complex. The supported scalar data types are integers,
  # Boolean, string, double, timestamp, date, time, and intervals. The
  # supported complex data types are arrays, rows, and timeseries.
  class Type
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates if the column is of type string, integer, Boolean, double,
    # timestamp, date, time. For more information, see [Supported data
    # types](https://docs.aws.amazon.com/timestream/latest/developerguide/supported-data-types.html).
    member scalar_type : (AWS::TimestreamQuery::ScalarType | ::String), "ScalarType", converter: AWS::TimestreamQuery::Converters::ScalarType

    # Indicates if the column is an array.
    member array_column_info : AWS::TimestreamQuery::ColumnInfo, "ArrayColumnInfo"

    # Indicates if the column is a timeseries data type.
    member time_series_measure_value_column_info : AWS::TimestreamQuery::ColumnInfo, "TimeSeriesMeasureValueColumnInfo"

    # Indicates if the column is a row.
    member row_column_info : ::Array(AWS::TimestreamQuery::ColumnInfo), "RowColumnInfo"

    define_shape_methods
  end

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

  class UpdateAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of compute units the service will use at any point
    # in time to serve your queries. To run queries, you must set a minimum
    # capacity of 4 TCU. You can set the maximum number of TCU in multiples
    # of 4, for example, 4, 8, 16, 32, and so on. The maximum value
    # supported for `MaxQueryTCU` is 1000. To request an increase to this
    # soft limit, contact Amazon Web Services Support. For information about
    # the default quota for maxQueryTCU, see Default quotas. This
    # configuration is applicable only for on-demand usage of Timestream
    # Compute Units (TCUs).
    #
    # The maximum value supported for `MaxQueryTCU` is 1000. To request an
    # increase to this soft limit, contact Amazon Web Services Support. For
    # information about the default quota for `maxQueryTCU`, see [Default
    # quotas](https://docs.aws.amazon.com/timestream/latest/developerguide/ts-limits.html#limits.default).
    member max_query_tcu : ::Int32, "MaxQueryTCU"

    # The pricing model for queries in an account.
    #
    # **Note:**
    #
    # The `QueryPricingModel` parameter is used by several Timestream
    # operations; however, the `UpdateAccountSettings` API operation doesn't
    # recognize any values other than `COMPUTE_UNITS`.
    member query_pricing_model : (AWS::TimestreamQuery::QueryPricingModel | ::String), "QueryPricingModel", converter: AWS::TimestreamQuery::Converters::QueryPricingModel

    # Modifies the query compute settings configured in your account,
    # including the query pricing model and provisioned Timestream Compute
    # Units (TCUs) in your account.
    #
    # **Note:**
    #
    # This API is idempotent, meaning that making the same request multiple
    # times will have the same effect as making the request once.
    member query_compute : AWS::TimestreamQuery::QueryComputeRequest, "QueryCompute"

    define_shape_methods
  end

  class UpdateAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configured maximum number of compute units the service will use at
    # any point in time to serve your queries.
    member max_query_tcu : ::Int32, "MaxQueryTCU"

    # The pricing model for an account.
    member query_pricing_model : (AWS::TimestreamQuery::QueryPricingModel | ::String), "QueryPricingModel", converter: AWS::TimestreamQuery::Converters::QueryPricingModel

    # Confirms the updated account settings for querying data in your
    # account.
    member query_compute : AWS::TimestreamQuery::QueryComputeResponse, "QueryCompute"

    define_shape_methods
  end

  class UpdateScheduledQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the scheuled query.
    member scheduled_query_arn : ::String, "ScheduledQueryArn", required: true

    # **Required.**
    # State of the scheduled query.
    member state : (AWS::TimestreamQuery::ScheduledQueryState | ::String), "State", converter: AWS::TimestreamQuery::Converters::ScheduledQueryState, required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Invalid or malformed request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
