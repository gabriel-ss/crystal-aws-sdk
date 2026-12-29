require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PI
  ::AWS::Core.define_aws_enum(::AWS::PI::AcceptLanguage, AcceptLanguage,
    {EnUs, "EN_US", ""},
  )

  # Retrieves the summary of the performance analysis report created for a
  # time period.
  class AnalysisReport
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the analysis report.
    member analysis_report_id : ::String, "AnalysisReportId", required: true

    # The unique identifier of the analysis report.
    member identifier : ::String, "Identifier"

    # List the tags for the Amazon Web Services service for which
    # Performance Insights returns metrics. Valid values are as follows:
    #
    # - `RDS`
    # - `DOCDB`
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType

    # The time you created the analysis report.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The analysis start time in the report.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The analysis end time in the report.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the created analysis report.
    member status : (AWS::PI::AnalysisStatus | ::String), "Status", converter: AWS::PI::Converters::AnalysisStatus

    # The list of identified insights in the analysis report.
    member insights : ::Array(AWS::PI::Insight), "Insights"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " analysis_report_id="
      @analysis_report_id.inspect(io)
      io << ", identifier="
      @identifier.inspect(io)
      io << ", service_type="
      @service_type.inspect(io)
      io << ", create_time="
      @create_time.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", insights="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Retrieves the details of the performance analysis report.
  class AnalysisReportSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the analysis report.
    member analysis_report_id : ::String, "AnalysisReportId"

    # The time you created the analysis report.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The start time of the analysis in the report.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the analysis in the report.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the analysis report.
    member status : (AWS::PI::AnalysisStatus | ::String), "Status", converter: AWS::PI::Converters::AnalysisStatus

    # List of all the tags added to the analysis report.
    member tags : ::Array(AWS::PI::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PI::AnalysisStatus, AnalysisStatus,
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PI::ContextType, ContextType,
    {Causal, "CAUSAL", ""},
    {Contextual, "CONTEXTUAL", ""},
  )

  class CreatePerformanceAnalysisReportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services service for which Performance Insights will
    # return metrics. Valid value is `RDS`.
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType, required: true

    # **Required.**
    # An immutable, Amazon Web Services Region-unique identifier for a data
    # source. Performance Insights gathers metrics from this data source.
    #
    # To use an Amazon RDS instance as a data source, you specify its
    # `DbiResourceId` value. For example, specify
    # `db-ADECBTYHKTSAUMUZQYPDS2GW4A`.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # The start time defined for the analysis report.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The end time defined for the analysis report.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The metadata assigned to the analysis report consisting of a key-value
    # pair.
    member tags : ::Array(AWS::PI::Tag), "Tags"

    define_shape_methods
  end

  class CreatePerformanceAnalysisReportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the created analysis report.
    member analysis_report_id : ::String, "AnalysisReportId"

    define_shape_methods
  end

  # List of data objects which provide details about source metrics. This
  # field can be used to determine the PI metric to render for the insight.
  # This data type also includes static values for the metrics for the
  # Insight that were calculated and included in text and annotations on the
  # DB load chart.
  class Data
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # This field determines the Performance Insights metric to render for
    # the insight. The `name` field refers to a Performance Insights metric.
    member performance_insights_metric : AWS::PI::PerformanceInsightsMetric, "PerformanceInsightsMetric"

    define_shape_methods
  end

  # A timestamp, and a single numerical value, which together represent a
  # measurement at a particular point in time.
  class DataPoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The time, in epoch format, associated with a particular `Value`.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The actual value associated with a particular `Timestamp`.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  class DeletePerformanceAnalysisReportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services service for which Performance Insights will
    # return metrics. Valid value is `RDS`.
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType, required: true

    # **Required.**
    # An immutable identifier for a data source that is unique for an Amazon
    # Web Services Region. Performance Insights gathers metrics from this
    # data source. In the console, the identifier is shown as *ResourceID*.
    # When you call `DescribeDBInstances`, the identifier is returned as
    # `DbiResourceId`.
    #
    # To use a DB instance as a data source, specify its `DbiResourceId`
    # value. For example, specify `db-ABCDEFGHIJKLMNOPQRSTU1VW2X`.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # The unique identifier of the analysis report for deletion.
    member analysis_report_id : ::String, "AnalysisReportId", required: true

    define_shape_methods
  end

  class DeletePerformanceAnalysisReportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeDimensionKeysRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services service for which Performance Insights will
    # return metrics. Valid values are as follows:
    #
    # - `RDS`
    # - `DOCDB`
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType, required: true

    # **Required.**
    # An immutable, Amazon Web Services Region-unique identifier for a data
    # source. Performance Insights gathers metrics from this data source.
    #
    # To use an Amazon RDS instance as a data source, you specify its
    # `DbiResourceId` value. For example, specify
    # `db-FAIHNTYBKTGAUSUZQYPDS2GW4A`.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # The date and time specifying the beginning of the requested time
    # series data. You must specify a `StartTime` within the past 7 days.
    # The value specified is *inclusive*, which means that data points equal
    # to or greater than `StartTime` are returned.
    #
    # The value for `StartTime` must be earlier than the value for
    # `EndTime`.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time specifying the end of the requested time series
    # data. The value specified is *exclusive*, which means that data points
    # less than (but not equal to) `EndTime` are returned.
    #
    # The value for `EndTime` must be later than the value for `StartTime`.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of a Performance Insights metric to be measured.
    #
    # Valid values for `Metric` are:
    #
    # - `db.load.avg` - A scaled representation of the number of active
    #   sessions for the database engine.
    # - `db.sampledload.avg` - The raw number of active sessions for the
    #   database engine.
    #
    # If the number of active sessions is less than an internal Performance
    # Insights threshold, `db.load.avg` and `db.sampledload.avg` are the
    # same value. If the number of active sessions is greater than the
    # internal threshold, Performance Insights samples the active sessions,
    # with `db.load.avg` showing the scaled values, `db.sampledload.avg`
    # showing the raw values, and `db.sampledload.avg` less than
    # `db.load.avg`. For most use cases, you can query `db.load.avg` only.
    member metric : ::String, "Metric", required: true

    # The granularity, in seconds, of the data points returned from
    # Performance Insights. A period can be as short as one second, or as
    # long as one day (86400 seconds). Valid values are:
    #
    # - `1` (one second)
    # - `60` (one minute)
    # - `300` (five minutes)
    # - `3600` (one hour)
    # - `86400` (twenty-four hours)
    #
    # If you don't specify `PeriodInSeconds`, then Performance Insights
    # chooses a value for you, with a goal of returning roughly 100-200 data
    # points in the response.
    member period_in_seconds : ::Int32, "PeriodInSeconds"

    # **Required.**
    # A specification for how to aggregate the data points from a query
    # result. You must specify a valid dimension group. Performance Insights
    # returns all dimensions within this group, unless you provide the names
    # of specific dimensions within this group. You can also request that
    # Performance Insights return a limited number of values for a
    # dimension.
    member group_by : AWS::PI::DimensionGroup, "GroupBy", required: true

    # Additional metrics for the top `N` dimension keys. If the specified
    # dimension group in the `GroupBy` parameter is `db.sql_tokenized`, you
    # can specify per-SQL metrics to get the values for the top `N` SQL
    # digests. The response syntax is as follows: `"AdditionalMetrics" : {
    # "string" : "string" }`.
    #
    # The only supported statistic function is `.avg`.
    member additional_metrics : ::Array(::String), "AdditionalMetrics"

    # For each dimension specified in `GroupBy`, specify a secondary
    # dimension to further subdivide the partition keys in the response.
    member partition_by : AWS::PI::DimensionGroup, "PartitionBy"

    # One or more filters to apply in the request. Restrictions:
    #
    # - Any number of filters by the same dimension, as specified in the
    #   `GroupBy` or `Partition` parameters.
    # - A single filter for any other dimension in this dimension group.
    #
    # **Note:**
    #
    # The `db.sql.db_id` filter isn't available for RDS for SQL Server DB
    # instances.
    member filter : ::Hash(::String, ::String), "Filter"

    # The maximum number of items to return in the response. If more items
    # exist than the specified `MaxRecords` value, a pagination token is
    # included in the response so that the remaining results can be
    # retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # token, up to the value specified by `MaxRecords`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeDimensionKeysResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The start time for the returned dimension keys, after alignment to a
    # granular boundary (as specified by `PeriodInSeconds`).
    # `AlignedStartTime` will be less than or equal to the value of the
    # user-specified `StartTime`.
    member aligned_start_time : ::Time, "AlignedStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time for the returned dimension keys, after alignment to a
    # granular boundary (as specified by `PeriodInSeconds`).
    # `AlignedEndTime` will be greater than or equal to the value of the
    # user-specified `Endtime`.
    member aligned_end_time : ::Time, "AlignedEndTime", converter: AWS::JSON::EpochSecondsConverter

    # If `PartitionBy` was present in the request, `PartitionKeys` contains
    # the breakdown of dimension keys by the specified partitions.
    member partition_keys : ::Array(AWS::PI::ResponsePartitionKey), "PartitionKeys"

    # The dimension keys that were requested.
    member keys : ::Array(AWS::PI::DimensionKeyDescription), "Keys"

    # A pagination token that indicates the response didn’t return all
    # available records because `MaxRecords` was specified in the previous
    # request. To get the remaining records, specify `NextToken` in a
    # separate request with this value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PI::DetailStatus, DetailStatus,
    {Available, "AVAILABLE", ""},
    {Processing, "PROCESSING", ""},
    {Unavailable, "UNAVAILABLE", ""},
  )

  # The information about a dimension.
  class DimensionDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of a dimension.
    member identifier : ::String, "Identifier"

    define_shape_methods
  end

  # A logical grouping of Performance Insights metrics for a related subject
  # area. For example, the `db.sql` dimension group consists of the
  # following dimensions:
  #
  # - `db.sql.id` - The hash of a running SQL statement, generated by
  #   Performance Insights.
  # - `db.sql.db_id` - Either the SQL ID generated by the database engine,
  #   or a value generated by Performance Insights that begins with `pi-`.
  # - `db.sql.statement` - The full text of the SQL statement that is
  #   running, for example, `SELECT * FROM employees`.
  # - `db.sql_tokenized.id` - The hash of the SQL digest generated by
  #   Performance Insights.
  #
  # **Note:**
  #
  # Each response element returns a maximum of 500 bytes. For larger
  # elements, such as SQL statements, only the first 500 bytes are returned.
  class DimensionGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the dimension group. Valid values are as follows:
    #
    # - `db` - The name of the database to which the client is connected.
    #   The following values are permitted: Aurora PostgreSQL
    # - Amazon RDS PostgreSQL
    # - Aurora MySQL
    # - Amazon RDS MySQL
    # - Amazon RDS MariaDB
    # - Amazon DocumentDB
    #
    # `db.application` - The name of the application that is connected to
    # the database. The following values are permitted:
    #
    # - Aurora PostgreSQL
    # - Amazon RDS PostgreSQL
    # - Amazon DocumentDB
    #
    # `db.blocking_sql` - The SQL queries blocking the most DB load.
    #
    # `db.blocking_session` - The sessions blocking the most DB load.
    #
    # `db.blocking_object` - The object resources acquired by other sessions
    # that are blocking the most DB load.
    #
    # `db.host` - The host name of the connected client (all engines).
    #
    # `db.plans` - The execution plans for the query (only Aurora
    # PostgreSQL).
    #
    # `db.query` - The query that is currently running (only Amazon
    # DocumentDB).
    #
    # `db.query_tokenized` - The digest query (only Amazon DocumentDB).
    #
    # `db.session_type` - The type of the current session (only Aurora
    # PostgreSQL and RDS PostgreSQL).
    #
    # `db.sql` - The text of the SQL statement that is currently running
    # (all engines except Amazon DocumentDB).
    #
    # `db.sql_tokenized` - The SQL digest (all engines except Amazon
    # DocumentDB).
    #
    # `db.user` - The user logged in to the database (all engines except
    # Amazon DocumentDB).
    #
    # `db.wait_event` - The event for which the database backend is waiting
    # (all engines except Amazon DocumentDB).
    #
    # `db.wait_event_type` - The type of event for which the database
    # backend is waiting (all engines except Amazon DocumentDB).
    #
    # `db.wait_state` - The event for which the database backend is waiting
    # (only Amazon DocumentDB).
    member group : ::String, "Group", required: true

    # A list of specific dimensions from a dimension group. If this
    # parameter is not present, then it signifies that all of the dimensions
    # in the group were requested, or are present in the response.
    #
    # Valid values for elements in the `Dimensions` array are:
    #
    # - `db.application.name` - The name of the application that is
    #   connected to the database. Valid values are as follows: Aurora
    #   PostgreSQL
    # - Amazon RDS PostgreSQL
    # - Amazon DocumentDB
    #
    # `db.blocking_sql.id` - The ID for each of the SQL queries blocking the
    # most DB load.
    #
    # `db.blocking_sql.sql` - The SQL text for each of the SQL queries
    # blocking the most DB load.
    #
    # `db.blocking_session.id` - The ID for each of the sessions blocking
    # the most DB load.
    #
    # `db.blocking_object.id` - The ID for each of the object resources
    # acquired by other sessions that are blocking the most DB load.
    #
    # `db.blocking_object.type` - The object type for each of the object
    # resources acquired by other sessions that are blocking the most DB
    # load.
    #
    # `db.blocking_object.value` - The value for each of the object
    # resources acquired by other sessions that are blocking the most DB
    # load.
    #
    # `db.host.id` - The host ID of the connected client (all engines).
    #
    # `db.host.name` - The host name of the connected client (all engines).
    #
    # `db.name` - The name of the database to which the client is connected.
    # Valid values are as follows:
    #
    # - Aurora PostgreSQL
    # - Amazon RDS PostgreSQL
    # - Aurora MySQL
    # - Amazon RDS MySQL
    # - Amazon RDS MariaDB
    # - Amazon DocumentDB
    #
    # `db.query.id` - The query ID generated by Performance Insights (only
    # Amazon DocumentDB).
    #
    # `db.query.db_id` - The query ID generated by the database (only Amazon
    # DocumentDB).
    #
    # `db.query.statement` - The text of the query that is being run (only
    # Amazon DocumentDB).
    #
    # `db.query.tokenized_id`
    #
    # `db.query.tokenized.id` - The query digest ID generated by Performance
    # Insights (only Amazon DocumentDB).
    #
    # `db.query.tokenized.db_id` - The query digest ID generated by
    # Performance Insights (only Amazon DocumentDB).
    #
    # `db.query.tokenized.statement` - The text of the query digest (only
    # Amazon DocumentDB).
    #
    # `db.session_type.name` - The type of the current session (only Amazon
    # DocumentDB).
    #
    # `db.sql.id` - The hash of the full, non-tokenized SQL statement
    # generated by Performance Insights (all engines except Amazon
    # DocumentDB).
    #
    # `db.sql.db_id` - Either the SQL ID generated by the database engine,
    # or a value generated by Performance Insights that begins with `pi-`
    # (all engines except Amazon DocumentDB).
    #
    # `db.sql.statement` - The full text of the SQL statement that is
    # running, as in `SELECT * FROM employees` (all engines except Amazon
    # DocumentDB)
    #
    # `db.sql.tokenized_id` - The hash of the SQL digest generated by
    # Performance Insights (all engines except Amazon DocumentDB). The
    # `db.sql.tokenized_id` dimension fetches the value of the
    # `db.sql_tokenized.id` dimension. Amazon RDS returns
    # `db.sql.tokenized_id` from the `db.sql` dimension group.
    #
    # `db.sql_tokenized.id` - The hash of the SQL digest generated by
    # Performance Insights (all engines except Amazon DocumentDB). In the
    # console, `db.sql_tokenized.id` is called the Support ID because Amazon
    # Web Services Support can look at this data to help you troubleshoot
    # database issues.
    #
    # `db.sql_tokenized.db_id` - Either the native database ID used to refer
    # to the SQL statement, or a synthetic ID such as `pi-2372568224` that
    # Performance Insights generates if the native database ID isn't
    # available (all engines except Amazon DocumentDB).
    #
    # `db.sql_tokenized.statement` - The text of the SQL digest, as in
    # `SELECT * FROM employees WHERE employee_id = ?` (all engines except
    # Amazon DocumentDB)
    #
    # `db.user.id` - The ID of the user logged in to the database (all
    # engines except Amazon DocumentDB).
    #
    # `db.user.name` - The name of the user logged in to the database (all
    # engines except Amazon DocumentDB).
    #
    # `db.wait_event.name` - The event for which the backend is waiting (all
    # engines except Amazon DocumentDB).
    #
    # `db.wait_event.type` - The type of event for which the backend is
    # waiting (all engines except Amazon DocumentDB).
    #
    # `db.wait_event_type.name` - The name of the event type for which the
    # backend is waiting (all engines except Amazon DocumentDB).
    #
    # `db.wait_state.name` - The event for which the backend is waiting
    # (only Amazon DocumentDB).
    member dimensions : ::Array(::String), "Dimensions"

    # The maximum number of items to fetch for this dimension group.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # Information about dimensions within a dimension group.
  class DimensionGroupDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the dimension group.
    member group : ::String, "Group"

    # The dimensions within a dimension group.
    member dimensions : ::Array(AWS::PI::DimensionDetail), "Dimensions"

    define_shape_methods
  end

  # An object that includes the requested dimension key values and
  # aggregated metric values within a dimension group.
  class DimensionKeyDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A map of name-value pairs for the dimensions in the group.
    member dimensions : ::Hash(::String, ::String), "Dimensions"

    # The aggregated metric value for the dimensions, over the requested
    # time range.
    member total : ::Float64, "Total", converter: AWS::JSON::Float64Converter

    # A map that contains the value for each additional metric.
    member additional_metrics : ::Hash(::String, ::Float64), "AdditionalMetrics", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    # If `PartitionBy` was specified, `PartitionKeys` contains the
    # dimensions that were.
    member partitions : ::Array(::Float64), "Partitions", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    define_shape_methods
  end

  # An object that describes the details for a specified dimension.
  class DimensionKeyDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The value of the dimension detail data. Depending on the return
    # status, this value is either the full or truncated SQL query for the
    # following dimensions:
    #
    # - `db.query.statement` (Amazon DocumentDB)
    # - `db.sql.statement` (Amazon RDS and Aurora)
    member value : ::String, "Value"

    # The full name of the dimension. The full name includes the group name
    # and key name. The following values are valid:
    #
    # - `db.query.statement` (Amazon DocumentDB)
    # - `db.sql.statement` (Amazon RDS and Aurora)
    member dimension : ::String, "Dimension"

    # The status of the dimension detail data. Possible values include the
    # following:
    #
    # - `AVAILABLE` - The dimension detail data is ready to be retrieved.
    # - `PROCESSING` - The dimension detail data isn't ready to be retrieved
    #   because more processing time is required. If the requested detail
    #   data has the status `PROCESSING`, Performance Insights returns the
    #   truncated query.
    # - `UNAVAILABLE` - The dimension detail data could not be collected
    #   successfully.
    member status : (AWS::PI::DetailStatus | ::String), "Status", converter: AWS::PI::Converters::DetailStatus

    define_shape_methods
  end

  # The metadata for a feature. For example, the metadata might indicate
  # that a feature is turned on or off on a specific DB instance.
  class FeatureMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of the feature on the DB instance. Possible values include
    # the following:
    #
    # - `ENABLED` - The feature is enabled on the instance.
    # - `DISABLED` - The feature is disabled on the instance.
    # - `UNSUPPORTED` - The feature isn't supported on the instance.
    # - `ENABLED_PENDING_REBOOT` - The feature is enabled on the instance
    #   but requires a reboot to take effect.
    # - `DISABLED_PENDING_REBOOT` - The feature is disabled on the instance
    #   but requires a reboot to take effect.
    # - `UNKNOWN` - The feature status couldn't be determined.
    member status : (AWS::PI::FeatureStatus | ::String), "Status", converter: AWS::PI::Converters::FeatureStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PI::FeatureStatus, FeatureStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {Unsupported, "UNSUPPORTED", ""},
    {EnabledPendingReboot, "ENABLED_PENDING_REBOOT", ""},
    {DisabledPendingReboot, "DISABLED_PENDING_REBOOT", ""},
    {Unknown, "UNKNOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PI::FineGrainedAction, FineGrainedAction,
    {DescribeDimensionKeys, "DescribeDimensionKeys", ""},
    {GetDimensionKeyDetails, "GetDimensionKeyDetails", ""},
    {GetResourceMetrics, "GetResourceMetrics", ""},
  )

  class GetDimensionKeyDetailsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services service for which Performance Insights returns
    # data. The only valid value is `RDS`.
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType, required: true

    # **Required.**
    # The ID for a data source from which to gather dimension data. This ID
    # must be immutable and unique within an Amazon Web Services Region.
    # When a DB instance is the data source, specify its `DbiResourceId`
    # value. For example, specify `db-ABCDEFGHIJKLMNOPQRSTU1VW2X`.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # The name of the dimension group. Performance Insights searches the
    # specified group for the dimension group ID. The following group name
    # values are valid:
    #
    # - `db.execution_plan` (Amazon RDS and Aurora only)
    # - `db.lock_snapshot` (Aurora only)
    # - `db.query` (Amazon DocumentDB only)
    # - `db.sql` (Amazon RDS and Aurora only)
    member group : ::String, "Group", required: true

    # **Required.**
    # The ID of the dimension group from which to retrieve dimension
    # details. For dimension group `db.sql`, the group ID is `db.sql.id`.
    # The following group ID values are valid:
    #
    # - `db.execution_plan.id` for dimension group `db.execution_plan`
    #   (Aurora and RDS only)
    # - `db.sql.id` for dimension group `db.sql` (Aurora and RDS only)
    # - `db.query.id` for dimension group `db.query` (DocumentDB only)
    # - For the dimension group `db.lock_snapshot`, the `GroupIdentifier` is
    #   the epoch timestamp when Performance Insights captured the snapshot,
    #   in seconds. You can retrieve this value with the
    #   `GetResourceMetrics` operation for a 1 second period.
    member group_identifier : ::String, "GroupIdentifier", required: true

    # A list of dimensions to retrieve the detail data for within the given
    # dimension group. If you don't specify this parameter, Performance
    # Insights returns all dimension data within the specified dimension
    # group. Specify dimension names for the following dimension groups:
    #
    # - `db.execution_plan` - Specify the dimension name
    #   `db.execution_plan.raw_plan` or the short dimension name `raw_plan`
    #   (Amazon RDS and Aurora only)
    # - `db.lock_snapshot` - Specify the dimension name
    #   `db.lock_snapshot.lock_trees` or the short dimension name
    #   `lock_trees`. (Aurora only)
    # - `db.sql` - Specify either the full dimension name `db.sql.statement`
    #   or the short dimension name `statement` (Aurora and RDS only).
    # - `db.query` - Specify either the full dimension name
    #   `db.query.statement` or the short dimension name `statement`
    #   (DocumentDB only).
    member requested_dimensions : ::Array(::String), "RequestedDimensions"

    define_shape_methods
  end

  class GetDimensionKeyDetailsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details for the requested dimensions.
    member dimensions : ::Array(AWS::PI::DimensionKeyDetail), "Dimensions"

    define_shape_methods
  end

  class GetPerformanceAnalysisReportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services service for which Performance Insights will
    # return metrics. Valid value is `RDS`.
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType, required: true

    # **Required.**
    # An immutable identifier for a data source that is unique for an Amazon
    # Web Services Region. Performance Insights gathers metrics from this
    # data source. In the console, the identifier is shown as *ResourceID*.
    # When you call `DescribeDBInstances`, the identifier is returned as
    # `DbiResourceId`.
    #
    # To use a DB instance as a data source, specify its `DbiResourceId`
    # value. For example, specify `db-ABCDEFGHIJKLMNOPQRSTU1VW2X`.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # A unique identifier of the created analysis report. For example,
    # `report-12345678901234567`
    member analysis_report_id : ::String, "AnalysisReportId", required: true

    # Indicates the text format in the report. The options are `PLAIN_TEXT`
    # or `MARKDOWN`. The default value is `plain text`.
    member text_format : (AWS::PI::TextFormat | ::String), "TextFormat", converter: AWS::PI::Converters::TextFormat

    # The text language in the report. The default language is `EN_US`
    # (English).
    member accept_language : (AWS::PI::AcceptLanguage | ::String), "AcceptLanguage", converter: AWS::PI::Converters::AcceptLanguage

    define_shape_methods
  end

  class GetPerformanceAnalysisReportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The summary of the performance analysis report created for a time
    # period.
    member analysis_report : AWS::PI::AnalysisReport, "AnalysisReport"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " analysis_report="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetResourceMetadataRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services service for which Performance Insights returns
    # metrics.
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType, required: true

    # **Required.**
    # An immutable identifier for a data source that is unique for an Amazon
    # Web Services Region. Performance Insights gathers metrics from this
    # data source. To use a DB instance as a data source, specify its
    # `DbiResourceId` value. For example, specify
    # `db-ABCDEFGHIJKLMNOPQRSTU1VW2X`.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetResourceMetadataResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An immutable identifier for a data source that is unique for an Amazon
    # Web Services Region.
    #
    # Performance Insights gathers metrics from this data source. To use a
    # DB instance as a data source, specify its `DbiResourceId` value. For
    # example, specify `db-ABCDEFGHIJKLMNOPQRSTU1VW2X`.
    member identifier : ::String, "Identifier"

    # The metadata for different features. For example, the metadata might
    # indicate that a feature is turned on or off on a specific DB instance.
    member features : ::Hash(::String, AWS::PI::FeatureMetadata), "Features"

    define_shape_methods
  end

  class GetResourceMetricsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services service for which Performance Insights returns
    # metrics. Valid values are as follows:
    #
    # - `RDS`
    # - `DOCDB`
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType, required: true

    # **Required.**
    # An immutable identifier for a data source that is unique for an Amazon
    # Web Services Region. Performance Insights gathers metrics from this
    # data source. In the console, the identifier is shown as *ResourceID*.
    # When you call `DescribeDBInstances`, the identifier is returned as
    # `DbiResourceId`.
    #
    # To use a DB instance as a data source, specify its `DbiResourceId`
    # value. For example, specify `db-ABCDEFGHIJKLMNOPQRSTU1VW2X`.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # An array of one or more queries to perform. Each query must specify a
    # Performance Insights metric and specify an aggregate function, and you
    # can provide filtering criteria. You must append the aggregate function
    # to the metric. For example, to find the average for the metric
    # `db.load` you must use `db.load.avg`. Valid values for aggregate
    # functions include `.avg`, `.min`, `.max`, and `.sum`.
    member metric_queries : ::Array(AWS::PI::MetricQuery), "MetricQueries", required: true

    # **Required.**
    # The date and time specifying the beginning of the requested time
    # series query range. You can't specify a `StartTime` that is earlier
    # than 7 days ago. By default, Performance Insights has 7 days of
    # retention, but you can extend this range up to 2 years. The value
    # specified is *inclusive*. Thus, the command returns data points equal
    # to or greater than `StartTime`.
    #
    # The value for `StartTime` must be earlier than the value for
    # `EndTime`.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time specifying the end of the requested time series
    # query range. The value specified is *exclusive*. Thus, the command
    # returns data points less than (but not equal to) `EndTime`.
    #
    # The value for `EndTime` must be later than the value for `StartTime`.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The granularity, in seconds, of the data points returned from
    # Performance Insights. A period can be as short as one second, or as
    # long as one day (86400 seconds). Valid values are:
    #
    # - `1` (one second)
    # - `60` (one minute)
    # - `300` (five minutes)
    # - `3600` (one hour)
    # - `86400` (twenty-four hours)
    #
    # If you don't specify `PeriodInSeconds`, then Performance Insights will
    # choose a value for you, with a goal of returning roughly 100-200 data
    # points in the response.
    member period_in_seconds : ::Int32, "PeriodInSeconds"

    # The maximum number of items to return in the response.
    member max_results : ::Int32, "MaxResults"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # token, up to the value specified by `MaxRecords`.
    member next_token : ::String, "NextToken"

    # The returned timestamp which is the start or end time of the time
    # periods. The default value is `END_TIME`.
    member period_alignment : (AWS::PI::PeriodAlignment | ::String), "PeriodAlignment", converter: AWS::PI::Converters::PeriodAlignment

    define_shape_methods
  end

  class GetResourceMetricsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The start time for the returned metrics, after alignment to a granular
    # boundary (as specified by `PeriodInSeconds`). `AlignedStartTime` will
    # be less than or equal to the value of the user-specified `StartTime`.
    member aligned_start_time : ::Time, "AlignedStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time for the returned metrics, after alignment to a granular
    # boundary (as specified by `PeriodInSeconds`). `AlignedEndTime` will be
    # greater than or equal to the value of the user-specified `Endtime`.
    member aligned_end_time : ::Time, "AlignedEndTime", converter: AWS::JSON::EpochSecondsConverter

    # An immutable identifier for a data source that is unique for an Amazon
    # Web Services Region. Performance Insights gathers metrics from this
    # data source. In the console, the identifier is shown as *ResourceID*.
    # When you call `DescribeDBInstances`, the identifier is returned as
    # `DbiResourceId`.
    member identifier : ::String, "Identifier"

    # An array of metric results, where each array element contains all of
    # the data points for a particular dimension.
    member metric_list : ::Array(AWS::PI::MetricKeyDataPoints), "MetricList"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # token, up to the value specified by `MaxRecords`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Retrieves the list of performance issues which are identified.
  class Insight
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for the insight. For example,
    # `insight-12345678901234567`.
    member insight_id : ::String, "InsightId", required: true

    # The type of insight. For example, `HighDBLoad`, `HighCPU`, or
    # `DominatingSQLs`.
    member insight_type : ::String, "InsightType"

    # Indicates if the insight is causal or correlated insight.
    member context : (AWS::PI::ContextType | ::String), "Context", converter: AWS::PI::Converters::ContextType

    # The start time of the insight. For example, `2018-10-30T00:00:00Z`.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the insight. For example, `2018-10-30T00:00:00Z`.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The severity of the insight. The values are: `Low`, `Medium`, or
    # `High`.
    member severity : (AWS::PI::Severity | ::String), "Severity", converter: AWS::PI::Converters::Severity

    # List of supporting insights that provide additional factors for the
    # insight.
    member supporting_insights : ::Array(AWS::PI::Insight), "SupportingInsights"

    # Description of the insight. For example: `A high severity Insight
    # found between 02:00 to 02:30, where there was an unusually high DB
    # load 600x above baseline. Likely performance impact`.
    member description : ::String, "Description"

    # List of recommendations for the insight. For example, `Investigate the
    # following SQLs that contributed to 100% of the total DBLoad during
    # that time period: sql-id`.
    member recommendations : ::Array(AWS::PI::Recommendation), "Recommendations"

    # List of data objects containing metrics and references from the time
    # range while generating the insight.
    member insight_data : ::Array(AWS::PI::Data), "InsightData"

    # Metric names and values from the timeframe used as baseline to
    # generate the insight.
    member baseline_data : ::Array(AWS::PI::Data), "BaselineData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " insight_id="
      @insight_id.inspect(io)
      io << ", insight_type="
      @insight_type.inspect(io)
      io << ", context="
      @context.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", severity="
      @severity.inspect(io)
      io << ", supporting_insights="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", recommendations="
      io << "[REDACTED]"
      io << ", insight_data="
      @insight_data.inspect(io)
      io << ", baseline_data="
      @baseline_data.inspect(io)
      io << ">"
    end
  end

  struct InternalServiceErrorPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed due to an unknown error.
  class InternalServiceError < ServiceError
    cbor_error InternalServiceErrorPayload, message: message
  end

  struct InvalidArgumentExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # One of the arguments provided is invalid for this request.
  class InvalidArgumentException < ServiceError
    cbor_error InvalidArgumentExceptionPayload, message: message
  end

  class ListAvailableResourceDimensionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services service for which Performance Insights returns
    # metrics.
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType, required: true

    # **Required.**
    # An immutable identifier for a data source that is unique within an
    # Amazon Web Services Region. Performance Insights gathers metrics from
    # this data source. To use an Amazon RDS DB instance as a data source,
    # specify its `DbiResourceId` value. For example, specify
    # `db-ABCDEFGHIJKLMNOPQRSTU1VWZ`.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # The types of metrics for which to retrieve dimensions. Valid values
    # include `db.load`.
    member metrics : ::Array(::String), "Metrics", required: true

    # The maximum number of items to return in the response. If more items
    # exist than the specified `MaxRecords` value, a pagination token is
    # included in the response so that the remaining results can be
    # retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # token, up to the value specified by `MaxRecords`.
    member next_token : ::String, "NextToken"

    # The actions to discover the dimensions you are authorized to access.
    # If you specify multiple actions, then the response will contain the
    # dimensions common for all the actions.
    #
    # When you don't specify this request parameter or provide an empty
    # list, the response contains all the available dimensions for the
    # target database engine whether or not you are authorized to access
    # them.
    member authorized_actions : ::Array((AWS::PI::FineGrainedAction | ::String)), "AuthorizedActions", converter: ::JSON::ArrayConverter(AWS::PI::Converters::FineGrainedAction)

    define_shape_methods
  end

  class ListAvailableResourceDimensionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The dimension information returned for requested metric types.
    member metric_dimensions : ::Array(AWS::PI::MetricDimensionGroups), "MetricDimensions"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # token, up to the value specified by `MaxRecords`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAvailableResourceMetricsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services service for which Performance Insights returns
    # metrics.
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType, required: true

    # **Required.**
    # An immutable identifier for a data source that is unique within an
    # Amazon Web Services Region. Performance Insights gathers metrics from
    # this data source. To use an Amazon RDS DB instance as a data source,
    # specify its `DbiResourceId` value. For example, specify
    # `db-ABCDEFGHIJKLMNOPQRSTU1VWZ`.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # The types of metrics to return in the response. Valid values in the
    # array include the following:
    #
    # - `os` (OS counter metrics) - All engines
    # - `db` (DB load metrics) - All engines except for Amazon DocumentDB
    # - `db.sql.stats` (per-SQL metrics) - All engines except for Amazon
    #   DocumentDB
    # - `db.sql_tokenized.stats` (per-SQL digest metrics) - All engines
    #   except for Amazon DocumentDB
    member metric_types : ::Array(::String), "MetricTypes", required: true

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # token, up to the value specified by `MaxRecords`.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return. If the `MaxRecords` value is
    # less than the number of existing items, the response includes a
    # pagination token.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAvailableResourceMetricsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of metrics available to query. Each array element contains
    # the full name, description, and unit of the metric.
    member metrics : ::Array(AWS::PI::ResponseResourceMetric), "Metrics"

    # A pagination token that indicates the response didn’t return all
    # available records because `MaxRecords` was specified in the previous
    # request. To get the remaining records, specify `NextToken` in a
    # separate request with this value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPerformanceAnalysisReportRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services service for which Performance Insights returns
    # metrics. Valid value is `RDS`.
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType, required: true

    # **Required.**
    # An immutable identifier for a data source that is unique for an Amazon
    # Web Services Region. Performance Insights gathers metrics from this
    # data source. In the console, the identifier is shown as *ResourceID*.
    # When you call `DescribeDBInstances`, the identifier is returned as
    # `DbiResourceId`.
    #
    # To use a DB instance as a data source, specify its `DbiResourceId`
    # value. For example, specify `db-ABCDEFGHIJKLMNOPQRSTU1VW2X`.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # A unique identifier of the created analysis report. For example,
    # `report-12345678901234567`
    member analysis_report_id : ::String, "AnalysisReportId", required: true

    # A list of recommendation identifiers to filter the results.
    member recommendation_ids : ::Array(::String), "RecommendationIds"

    # The maximum number of items to return in the response. If more items
    # exist than the specified `MaxResults` value, a pagination token is
    # included in the response so that the remaining results can be
    # retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # token, up to the value specified by `MaxResults`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPerformanceAnalysisReportRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of recommendations for the analysis report.
    member recommendations : ::Array(AWS::PI::Recommendation), "Recommendations"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # token, up to the value specified by `MaxResults`.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendations="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListPerformanceAnalysisReportsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services service for which Performance Insights returns
    # metrics. Valid value is `RDS`.
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType, required: true

    # **Required.**
    # An immutable identifier for a data source that is unique for an Amazon
    # Web Services Region. Performance Insights gathers metrics from this
    # data source. In the console, the identifier is shown as *ResourceID*.
    # When you call `DescribeDBInstances`, the identifier is returned as
    # `DbiResourceId`.
    #
    # To use a DB instance as a data source, specify its `DbiResourceId`
    # value. For example, specify `db-ABCDEFGHIJKLMNOPQRSTU1VW2X`.
    member identifier : ::String, "Identifier", required: true

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # token, up to the value specified by `MaxResults`.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more items
    # exist than the specified `MaxResults` value, a pagination token is
    # included in the response so that the remaining results can be
    # retrieved.
    member max_results : ::Int32, "MaxResults"

    # Specifies whether or not to include the list of tags in the response.
    member list_tags : ::Bool, "ListTags"

    define_shape_methods
  end

  class ListPerformanceAnalysisReportsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of reports including the report identifier, start and end time,
    # creation time, and status.
    member analysis_reports : ::Array(AWS::PI::AnalysisReportSummary), "AnalysisReports"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # token, up to the value specified by `MaxResults`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # List the tags for the Amazon Web Services service for which
    # Performance Insights returns metrics. Valid value is `RDS`.
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType, required: true

    # **Required.**
    # Lists all the tags for the Amazon RDS Performance Insights resource.
    # This value is an Amazon Resource Name (ARN). For information about
    # creating an ARN, see [Constructing an RDS Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.ARN.html#USER_Tagging.ARN.Constructing).
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The metadata assigned to an Amazon RDS resource consisting of a
    # key-value pair.
    member tags : ::Array(AWS::PI::Tag), "Tags"

    define_shape_methods
  end

  # The available dimension information for a metric type.
  class MetricDimensionGroups
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The metric type to which the dimension information belongs.
    member metric : ::String, "Metric"

    # The available dimension groups for a metric type.
    member groups : ::Array(AWS::PI::DimensionGroupDetail), "Groups"

    define_shape_methods
  end

  # A time-ordered series of data points, corresponding to a dimension of a
  # Performance Insights metric.
  class MetricKeyDataPoints
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The dimensions to which the data points apply.
    member key : AWS::PI::ResponseResourceMetricKey, "Key"

    # An array of timestamp-value pairs, representing measurements over a
    # period of time.
    member data_points : ::Array(AWS::PI::DataPoint), "DataPoints"

    define_shape_methods
  end

  # A single query to be processed. You must provide the metric to query and
  # append an aggregate function to the metric. For example, to find the
  # average for the metric `db.load` you must use `db.load.avg`. Valid
  # values for aggregate functions include `.avg`, `.min`, `.max`, and
  # `.sum`. If no other parameters are specified, Performance Insights
  # returns all data points for the specified metric. Optionally, you can
  # request that the data points be aggregated by dimension group
  # (`GroupBy`), and return only those data points that match your criteria
  # (`Filter`).
  class MetricQuery
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of a Performance Insights metric to be measured.
    #
    # Valid values for `Metric` are:
    #
    # - `db.load.avg` - A scaled representation of the number of active
    #   sessions for the database engine.
    # - `db.sampledload.avg` - The raw number of active sessions for the
    #   database engine.
    # - The counter metrics listed in [Performance Insights operating system
    #   counters](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_PerfInsights_Counters.html#USER_PerfInsights_Counters.OS)
    #   in the *Amazon Aurora User Guide*.
    # - The counter metrics listed in [Performance Insights operating system
    #   counters](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PerfInsights_Counters.html#USER_PerfInsights_Counters.OS)
    #   in the *Amazon RDS User Guide*.
    #
    # If the number of active sessions is less than an internal Performance
    # Insights threshold, `db.load.avg` and `db.sampledload.avg` are the
    # same value. If the number of active sessions is greater than the
    # internal threshold, Performance Insights samples the active sessions,
    # with `db.load.avg` showing the scaled values, `db.sampledload.avg`
    # showing the raw values, and `db.sampledload.avg` less than
    # `db.load.avg`. For most use cases, you can query `db.load.avg` only.
    member metric : ::String, "Metric", required: true

    # A specification for how to aggregate the data points from a query
    # result. You must specify a valid dimension group. Performance Insights
    # will return all of the dimensions within that group, unless you
    # provide the names of specific dimensions within that group. You can
    # also request that Performance Insights return a limited number of
    # values for a dimension.
    member group_by : AWS::PI::DimensionGroup, "GroupBy"

    # One or more filters to apply in the request. Restrictions:
    #
    # - Any number of filters by the same dimension, as specified in the
    #   `GroupBy` parameter.
    # - A single filter for any other dimension in this dimension group.
    #
    # **Note:**
    #
    # The `db.sql.db_id` filter isn't available for RDS for SQL Server DB
    # instances.
    member filter : ::Hash(::String, ::String), "Filter"

    define_shape_methods
  end

  struct NotAuthorizedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The user is not authorized to perform this request.
  class NotAuthorizedException < ServiceError
    cbor_error NotAuthorizedExceptionPayload, message: message
  end

  # This data type helps to determine Performance Insights metric to render
  # for the insight.
  class PerformanceInsightsMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Performance Insights metric.
    member metric : ::String, "Metric"

    # The Performance Insights metric name.
    member display_name : ::String, "DisplayName"

    # A dimension map that contains the dimensions for this partition.
    member dimensions : ::Hash(::String, ::String), "Dimensions"

    # The filter for the Performance Insights metric.
    member filter : ::Hash(::String, ::String), "Filter"

    # The value of the metric. For example, `9` for `db.load.avg`.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PI::PeriodAlignment, PeriodAlignment,
    {EndTime, "END_TIME", ""},
    {StartTime, "START_TIME", ""},
  )

  # The list of recommendations for the insight.
  class Recommendation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the recommendation.
    member recommendation_id : ::String, "RecommendationId"

    # The recommendation details to help resolve the performance issue. For
    # example, `Investigate the following SQLs that contributed to 100% of
    # the total DBLoad during that time period: sql-id`
    member recommendation_description : ::String, "RecommendationDescription"

    # Detailed information about the recommendation, including steps to
    # resolve the performance issue.
    member recommendation_details : ::String, "RecommendationDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendation_id="
      @recommendation_id.inspect(io)
      io << ", recommendation_description="
      io << "[REDACTED]"
      io << ", recommendation_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # If `PartitionBy` was specified in a `DescribeDimensionKeys` request, the
  # dimensions are returned in an array. Each element in the array specifies
  # one dimension.
  class ResponsePartitionKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A dimension map that contains the dimensions for this partition.
    member dimensions : ::Hash(::String, ::String), "Dimensions", required: true

    define_shape_methods
  end

  # An object that contains the full name, description, and unit of a
  # metric.
  class ResponseResourceMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The full name of the metric.
    member metric : ::String, "Metric"

    # The description of the metric.
    member description : ::String, "Description"

    # The unit of the metric.
    member unit : ::String, "Unit"

    define_shape_methods
  end

  # An object describing a Performance Insights metric and one or more
  # dimensions for that metric.
  class ResponseResourceMetricKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of a Performance Insights metric to be measured.
    #
    # Valid values for `Metric` are:
    #
    # - `db.load.avg` - A scaled representation of the number of active
    #   sessions for the database engine.
    # - `db.sampledload.avg` - The raw number of active sessions for the
    #   database engine.
    # - The counter metrics listed in [Performance Insights operating system
    #   counters](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_PerfInsights_Counters.html#USER_PerfInsights_Counters.OS)
    #   in the *Amazon Aurora User Guide*.
    # - The counter metrics listed in [Performance Insights operating system
    #   counters](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PerfInsights_Counters.html#USER_PerfInsights_Counters.OS)
    #   in the *Amazon RDS User Guide*.
    #
    # If the number of active sessions is less than an internal Performance
    # Insights threshold, `db.load.avg` and `db.sampledload.avg` are the
    # same value. If the number of active sessions is greater than the
    # internal threshold, Performance Insights samples the active sessions,
    # with `db.load.avg` showing the scaled values, `db.sampledload.avg`
    # showing the raw values, and `db.sampledload.avg` less than
    # `db.load.avg`. For most use cases, you can query `db.load.avg` only.
    member metric : ::String, "Metric", required: true

    # The valid dimensions for the metric.
    member dimensions : ::Hash(::String, ::String), "Dimensions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PI::ServiceType, ServiceType,
    {Rds, "RDS", ""},
    {Docdb, "DOCDB", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PI::Severity, Severity,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  # Metadata assigned to an Amazon RDS resource consisting of a key-value
  # pair.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A key is the required name of the tag. The string value can be from 1
    # to 128 Unicode characters in length and can't be prefixed with `aws:`
    # or `rds:`. The string can only contain only the set of Unicode
    # letters, digits, white-space, '_', '.', ':', '/', '=', '+', '-', '@'
    # (Java regex: `"^([\\p{L}\\p{Z}\\p{N}_.:/=+\\-@]*)$"`).
    member key : ::String, "Key", required: true

    # **Required.**
    # A value is the optional value of the tag. The string value can be from
    # 1 to 256 Unicode characters in length and can't be prefixed with
    # `aws:` or `rds:`. The string can only contain only the set of Unicode
    # letters, digits, white-space, '_', '.', ':', '/', '=', '+', '-', '@'
    # (Java regex: "^([\\p{L}\\p{Z}\\p{N}_.:/=+\\-@]*)$").
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services service for which Performance Insights returns
    # metrics. Valid value is `RDS`.
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType, required: true

    # **Required.**
    # The Amazon RDS Performance Insights resource that the tags are added
    # to. This value is an Amazon Resource Name (ARN). For information about
    # creating an ARN, see [Constructing an RDS Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.ARN.html#USER_Tagging.ARN.Constructing).
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The metadata assigned to an Amazon RDS resource consisting of a
    # key-value pair.
    member tags : ::Array(AWS::PI::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PI::TextFormat, TextFormat,
    {PlainText, "PLAIN_TEXT", ""},
    {Markdown, "MARKDOWN", ""},
  )

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # List the tags for the Amazon Web Services service for which
    # Performance Insights returns metrics. Valid value is `RDS`.
    member service_type : (AWS::PI::ServiceType | ::String), "ServiceType", converter: AWS::PI::Converters::ServiceType, required: true

    # **Required.**
    # The Amazon RDS Performance Insights resource that the tags are added
    # to. This value is an Amazon Resource Name (ARN). For information about
    # creating an ARN, see [Constructing an RDS Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.ARN.html#USER_Tagging.ARN.Constructing).
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The metadata assigned to an Amazon RDS Performance Insights resource
    # consisting of a key-value pair.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end
end
