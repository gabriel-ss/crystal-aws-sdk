require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CleanRooms
  # Controls and tracks usage limits for associated configured tables within
  # a collaboration across queries and job. Supports both period-based
  # budgets that can renew (daily, weekly, or monthly) and fixed lifetime
  # budgets. Contains the resource ARN, remaining budget information, and up
  # to two budget configurations (period-based and lifetime). By default,
  # table usage is unlimited unless a budget is configured.
  class AccessBudget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the access budget resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # Detailed budget information including time bounds, remaining budget,
    # and refresh settings.
    member details : ::Array(AWS::CleanRooms::AccessBudgetDetails), "details", required: true

    # **Required.**
    # The total remaining budget across all budget parameters, showing the
    # lower value between the per-period budget and lifetime budget for this
    # access budget. For individual parameter budgets, see
    # `remainingBudget`.
    member aggregate_remaining_budget : ::Int32, "aggregateRemainingBudget", required: true

    define_shape_methods
  end

  # Detailed information about an access budget including time bounds,
  # budget allocation, and configuration settings.
  class AccessBudgetDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start time for the access budget period.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The remaining budget amount available for use within this access
    # budget.
    member remaining_budget : ::Int32, "remainingBudget", required: true

    # **Required.**
    # The total budget allocation amount for this access budget.
    member budget : ::Int32, "budget", required: true

    # **Required.**
    # Specifies the time period for limiting table usage in queries and
    # jobs. For calendar-based periods, the budget can renew if auto refresh
    # is enabled. For lifetime budgets, the limit applies to the total usage
    # throughout the collaboration. Valid values are:
    #
    # `CALENDAR_DAY` - Limit table usage per day.
    #
    # `CALENDAR_WEEK` - Limit table usage per week.
    #
    # `CALENDAR_MONTH` - Limit table usage per month.
    #
    # `LIFETIME` - Limit total table usage for the collaboration duration.
    member budget_type : (AWS::CleanRooms::AccessBudgetType | ::String), "budgetType", converter: AWS::CleanRooms::Converters::AccessBudgetType, required: true

    # The end time for the access budget period.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the budget automatically refreshes for each time
    # period specified in `budgetType`. Valid values are:
    #
    # `ENABLED` - The budget refreshes automatically at the start of each
    # period.
    #
    # `DISABLED` - The budget must be refreshed manually.
    #
    # `NULL` - The value is null when `budgetType` is set to `LIFETIME`.
    member auto_refresh : (AWS::CleanRooms::AutoRefreshMode | ::String), "autoRefresh", converter: AWS::CleanRooms::Converters::AutoRefreshMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AccessBudgetType, AccessBudgetType,
    {CalendarDay, "CALENDAR_DAY", ""},
    {CalendarMonth, "CALENDAR_MONTH", ""},
    {CalendarWeek, "CALENDAR_WEEK", ""},
    {Lifetime, "LIFETIME", ""},
  )

  # Input parameters for privacy budget templates that support access
  # budgets functionality, enabling enhanced budget management capabilities.
  class AccessBudgetsPrivacyTemplateParametersInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of budget parameters that define the access budget
    # configuration for the privacy template.
    member budget_parameters : ::Array(AWS::CleanRooms::BudgetParameter), "budgetParameters", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource associated with this
    # privacy budget template.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  # Output parameters for privacy budget templates with access budgets
  # support, containing the configured budget information.
  class AccessBudgetsPrivacyTemplateParametersOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of budget parameters returned from the access budget
    # configuration.
    member budget_parameters : ::Array(AWS::CleanRooms::BudgetParameter), "budgetParameters", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource associated with this
    # privacy budget template.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  # Update parameters for privacy budget templates with access budgets
  # functionality, allowing modification of existing budget configurations.
  class AccessBudgetsPrivacyTemplateUpdateParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Updated array of budget parameters for the access budget
    # configuration.
    member budget_parameters : ::Array(AWS::CleanRooms::BudgetParameter), "budgetParameters", required: true

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # A reason code for the exception.
    member reason : (AWS::CleanRooms::AccessDeniedExceptionReason | ::String), "reason", converter: AWS::CleanRooms::Converters::AccessDeniedExceptionReason

    define_shape_methods
  end

  # Caller does not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AccessDeniedExceptionReason, AccessDeniedExceptionReason,
    {InsufficientPermissions, "INSUFFICIENT_PERMISSIONS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AdditionalAnalyses, AdditionalAnalyses,
    {Allowed, "ALLOWED", ""},
    {Required, "REQUIRED", ""},
    {NotAllowed, "NOT_ALLOWED", ""},
  )

  # Column in configured table that can be used in aggregate function in
  # query.
  class AggregateColumn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Column names in configured table of aggregate columns.
    member column_names : ::Array(::String), "columnNames", required: true

    # **Required.**
    # Aggregation function that can be applied to aggregate column in query.
    member function : (AWS::CleanRooms::AggregateFunctionName | ::String), "function", converter: AWS::CleanRooms::Converters::AggregateFunctionName, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AggregateFunctionName, AggregateFunctionName,
    {Sum, "SUM", ""},
    {SumDistinct, "SUM_DISTINCT", ""},
    {Count, "COUNT", ""},
    {CountDistinct, "COUNT_DISTINCT", ""},
    {Avg, "AVG", ""},
  )

  # Constraint on query output removing output rows that do not meet a
  # minimum number of distinct values of a specified column.
  class AggregationConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Column in aggregation constraint for which there must be a minimum
    # number of distinct values in an output row for it to be in the query
    # output.
    member column_name : ::String, "columnName", required: true

    # **Required.**
    # The minimum number of distinct values that an output row must be an
    # aggregation of. Minimum threshold of distinct values for a specified
    # column that must exist in an output row for it to be in the query
    # output.
    member minimum : ::Int32, "minimum", required: true

    # **Required.**
    # The type of aggregation the constraint allows. The only valid value is
    # currently `COUNT_DISTINCT`.
    member type_ : (AWS::CleanRooms::AggregationType | ::String), "type", converter: AWS::CleanRooms::Converters::AggregationType, required: true

    define_shape_methods
  end

  # Specifies the minimum number of distinct identities that each query
  # output group must represent.
  class AggregationThreshold
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identity column, such as `user_id`, whose distinct values Clean
    # Rooms counts to enforce minimum aggregation thresholds. Currently, you
    # can specify only one column, and its data type must be string,
    # varchar, or char.
    member identity_columns : ::Array(::String), "identityColumns", required: true

    # **Required.**
    # The minimum number of distinct identities that each query output group
    # must represent. This threshold applies to all output columns in the
    # table. To override this threshold for a specific column, use
    # `outputColumnThresholds`.
    member minimum_identity_count : ::Int32, "minimumIdentityCount", required: true

    # **Required.**
    # The type of aggregation that the threshold enforces. Currently, the
    # only supported value is `COUNT_DISTINCT`, which counts the distinct
    # values in the identity column.
    member type_ : (AWS::CleanRooms::AggregationThresholdType | ::String), "type", converter: AWS::CleanRooms::Converters::AggregationThresholdType, required: true

    # **Required.**
    # Specifies whether a query can aggregate a transformed column. This
    # applies to the arguments of both aggregate and window functions. Valid
    # values are:
    #
    # `COLUMNS_ONLY` – A query can aggregate only a direct column
    # reference, such as `SUM(amount)`, or a constant. Clean Rooms rejects a
    # query that transforms a column and then aggregates it, such as
    # `SUM(amount * 2)` or `SUM(ROUND(amount))`.
    #
    # `ANY_EXPRESSION` – A query can aggregate any expression. This
    # includes arithmetic, such as `SUM(price * quantity)`; a cast, such as
    # `SUM(CAST(amount AS DECIMAL))`; a nested function call, such as
    # `SUM(COALESCE(amount, 0))`; and a conditional, such as `SUM(CASE WHEN
    # region = 'EU' THEN amount ELSE 0 END)`.
    member allowed_aggregate_expression_type : (AWS::CleanRooms::AllowedAggregateExpressionType | ::String), "allowedAggregateExpressionType", converter: AWS::CleanRooms::Converters::AllowedAggregateExpressionType, required: true

    # The per-column overrides of `minimumIdentityCount`. An output column
    # without an override uses `minimumIdentityCount`.
    member output_column_thresholds : ::Array(AWS::CleanRooms::OutputColumnThreshold), "outputColumnThresholds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AggregationThresholdType, AggregationThresholdType,
    {CountDistinct, "COUNT_DISTINCT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AggregationType, AggregationType,
    {CountDistinct, "COUNT_DISTINCT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AllowedAggregateExpressionType, AllowedAggregateExpressionType,
    {ColumnsOnly, "COLUMNS_ONLY", ""},
    {AnyExpression, "ANY_EXPRESSION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AnalysisFormat, AnalysisFormat,
    {Sql, "SQL", ""},
    {Pyspark10, "PYSPARK_1_0", ""},
    {Pyspark20, "PYSPARK_2_0", ""},
  )

  # An export of the redacted Apache Spark logs for a protected query.
  class AnalysisLogExport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the analysis log export.
    member analysis_log_export_id : ::String, "analysisLogExportId", required: true

    # **Required.**
    # The unique identifier of the protected query that the analysis logs
    # were exported for.
    member analysis_id : ::String, "analysisId", required: true

    # **Required.**
    # The type of analysis that the logs were exported for. Currently, only
    # `PROTECTED_QUERY` is supported.
    member analysis_type : (AWS::CleanRooms::LogExportAnalysisType | ::String), "analysisType", converter: AWS::CleanRooms::Converters::LogExportAnalysisType, required: true

    # **Required.**
    # The unique identifier of the membership that the analysis log export
    # belongs to.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The status of the analysis log export. Possible values are:
    #
    # - `IN_PROGRESS` – The export is currently running.
    # - `SUCCESS` – The export completed successfully.
    # - `FAILED` – The export failed. See the `error` field for details.
    member status : (AWS::CleanRooms::AnalysisLogExportStatus | ::String), "status", converter: AWS::CleanRooms::Converters::AnalysisLogExportStatus, required: true

    # **Required.**
    # Contains the details needed to write the exported analysis logs.
    member result_configuration : AWS::CleanRooms::AnalysisLogExportResultConfiguration, "resultConfiguration", required: true

    # **Required.**
    # The time the analysis log export was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the analysis log export was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The analysis log export error. This is present only when the export
    # `status` is `FAILED`.
    member error : AWS::CleanRooms::AnalysisLogExportError, "error"

    define_shape_methods
  end

  # The analysis log export error.
  class AnalysisLogExportError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code for the analysis log export.
    member code : ::String, "code", required: true

    # **Required.**
    # The message for the analysis log export error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Contains configuration details for analysis log export output.
  class AnalysisLogExportOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required configuration for an analysis log export with an `s3` output
    # type.
    member s3 : AWS::CleanRooms::AnalysisLogExportS3OutputConfiguration, "s3", required: true

    define_shape_methods
  end

  # Contains configurations for analysis log export results.
  class AnalysisLogExportResultConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration for analysis log export results.
    member output_configuration : AWS::CleanRooms::AnalysisLogExportOutputConfiguration, "outputConfiguration", required: true

    define_shape_methods
  end

  # Contains output information for an analysis log export with an S3 output
  # type.
  #
  # The exported logs are written under the bucket and key prefix that you
  # specify. The path includes the collaboration ID, the protected query ID,
  # and the analysis log export ID. Because the path includes the export ID,
  # exporting the same query more than once doesn't overwrite the logs from
  # an earlier export.
  #
  # **Note:**
  #
  # The exported logs are encrypted using the default encryption
  # configuration of the destination bucket. Clean Rooms doesn't accept a
  # KMS key for log export. To encrypt the exported logs with a customer
  # managed key, configure the bucket's default encryption to use that key
  # before you export.
  class AnalysisLogExportS3OutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 bucket that the exported analysis logs are written to. The
    # bucket must be in the same Amazon Web Services Region as the
    # collaboration.
    member bucket : ::String, "bucket", required: true

    # The S3 key prefix under which the exported analysis logs are written.
    #
    # Only one export can be in progress at a time for a given query and
    # destination. To export the same query twice at once, use a different
    # key prefix for the second export.
    member key_prefix : ::String, "keyPrefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AnalysisLogExportStatus, AnalysisLogExportStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  # A summary of an analysis log export, including its identifier, status,
  # analysis type, and creation time. Returned by `ListAnalysisLogExports`.
  class AnalysisLogExportSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the analysis log export.
    member analysis_log_export_id : ::String, "analysisLogExportId", required: true

    # **Required.**
    # The unique identifier of the protected query that the analysis logs
    # were exported for.
    member analysis_id : ::String, "analysisId", required: true

    # **Required.**
    # The type of analysis that the logs were exported for. Currently, only
    # `PROTECTED_QUERY` is supported.
    member analysis_type : (AWS::CleanRooms::LogExportAnalysisType | ::String), "analysisType", converter: AWS::CleanRooms::Converters::LogExportAnalysisType, required: true

    # **Required.**
    # The status of the analysis log export. Possible values are:
    #
    # - `IN_PROGRESS` – The export is currently running.
    # - `SUCCESS` – The export completed successfully.
    # - `FAILED` – The export failed.
    member status : (AWS::CleanRooms::AnalysisLogExportStatus | ::String), "status", converter: AWS::CleanRooms::Converters::AnalysisLogExportStatus, required: true

    # **Required.**
    # The time the analysis log export was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AnalysisMethod, AnalysisMethod,
    {DirectQuery, "DIRECT_QUERY", ""},
    {DirectJob, "DIRECT_JOB", ""},
    {Multiple, "MULTIPLE", ""},
  )

  # Optional. The member who can query can provide this placeholder for a
  # literal data value in an analysis template.
  class AnalysisParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the parameter. The name must use only alphanumeric or
    # underscore (_) characters.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of parameter.
    member type_ : (AWS::CleanRooms::ParameterType | ::String), "type", converter: AWS::CleanRooms::Converters::ParameterType, required: true

    # Optional. The default value that is applied in the analysis template.
    # The member who can query can override this value in the query editor.
    member default_value : ::String, "defaultValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", default_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A specification about how data from the configured table can be used in
  # a query.
  class AnalysisRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID for the associated collaboration.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The type of analysis rule.
    member type_ : (AWS::CleanRooms::AnalysisRuleType | ::String), "type", converter: AWS::CleanRooms::Converters::AnalysisRuleType, required: true

    # **Required.**
    # The name for the analysis rule.
    member name : ::String, "name", required: true

    # **Required.**
    # The time the analysis rule was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the analysis rule was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A policy that describes the associated data usage limitations.
    member policy : AWS::CleanRooms::AnalysisRulePolicy::Type, "policy", converter: AWS::CleanRooms::AnalysisRulePolicy, required: true

    member collaboration_policy : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicy::Type, "collaborationPolicy", converter: AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicy

    # The consolidated policy for the analysis rule.
    member consolidated_policy : AWS::CleanRooms::ConsolidatedPolicy::Type, "consolidatedPolicy", converter: AWS::CleanRooms::ConsolidatedPolicy

    define_shape_methods
  end

  # A type of analysis rule that enables query structure and specified
  # queries that produce aggregate statistics.
  class AnalysisRuleAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The columns that query runners are allowed to use in aggregation
    # queries.
    member aggregate_columns : ::Array(AWS::CleanRooms::AggregateColumn), "aggregateColumns", required: true

    # **Required.**
    # Columns in configured table that can be used in join statements and/or
    # as aggregate columns. They can never be outputted directly.
    member join_columns : ::Array(::String), "joinColumns", required: true

    # **Required.**
    # The columns that query runners are allowed to select, group by, or
    # filter by.
    member dimension_columns : ::Array(::String), "dimensionColumns", required: true

    # **Required.**
    # Set of scalar functions that are allowed to be used on dimension
    # columns and the output of aggregation of metrics.
    member scalar_functions : ::Array((AWS::CleanRooms::ScalarFunctions | ::String)), "scalarFunctions", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::ScalarFunctions), required: true

    # **Required.**
    # Columns that must meet a specific threshold value (after an
    # aggregation function is applied to it) for each output row to be
    # returned.
    member output_constraints : ::Array(AWS::CleanRooms::AggregationConstraint), "outputConstraints", required: true

    # Control that requires member who runs query to do a join with their
    # configured table and/or other configured table in query.
    member join_required : (AWS::CleanRooms::JoinRequiredOption | ::String), "joinRequired", converter: AWS::CleanRooms::Converters::JoinRequiredOption

    # Which logical operators (if any) are to be used in an INNER JOIN match
    # condition. Default is `AND`.
    member allowed_join_operators : ::Array((AWS::CleanRooms::JoinOperator | ::String)), "allowedJoinOperators", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::JoinOperator)

    # An indicator as to whether additional analyses (such as Clean Rooms
    # ML) can be applied to the output of the direct query.
    #
    # The `additionalAnalyses` parameter is currently supported for the list
    # analysis rule (`AnalysisRuleList`) and the custom analysis rule
    # (`AnalysisRuleCustom`).
    member additional_analyses : (AWS::CleanRooms::AdditionalAnalyses | ::String), "additionalAnalyses", converter: AWS::CleanRooms::Converters::AdditionalAnalyses

    define_shape_methods
  end

  # A type of analysis rule that enables the table owner to approve custom
  # SQL queries on their configured tables. It supports differential
  # privacy, minimum aggregation thresholds, and comparison controls.
  class AnalysisRuleCustom
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the analysis templates that are allowed by the custom
    # analysis rule.
    member allowed_analyses : ::Array(::String), "allowedAnalyses", required: true

    # The IDs of the Amazon Web Services accounts that are allowed to query
    # by the custom analysis rule. Required when `allowedAnalyses` is
    # `ANY_QUERY`.
    member allowed_analysis_providers : ::Array(::String), "allowedAnalysisProviders"

    # An indicator as to whether additional analyses (such as Clean Rooms
    # ML) can be applied to the output of the direct query.
    member additional_analyses : (AWS::CleanRooms::AdditionalAnalyses | ::String), "additionalAnalyses", converter: AWS::CleanRooms::Converters::AdditionalAnalyses

    # A list of columns that aren't allowed to be shown in the query output.
    member disallowed_output_columns : ::Array(::String), "disallowedOutputColumns"

    # The differential privacy configuration.
    member differential_privacy : AWS::CleanRooms::DifferentialPrivacyConfiguration, "differentialPrivacy"

    # The aggregation thresholds that each query output group must satisfy.
    # Clean Rooms filters out any group that represents fewer than the
    # specified number of distinct identities. You can specify at most one
    # threshold. You can't use aggregation thresholds with differential
    # privacy, or when `allowedAnalyses` allows only jobs.
    member aggregation_thresholds : ::Array(AWS::CleanRooms::AggregationThreshold), "aggregationThresholds"

    # The controls that restrict how a query can compare the columns in the
    # configured table. You can't use comparison controls with differential
    # privacy, or when `allowedAnalyses` allows only jobs.
    member comparison_controls : AWS::CleanRooms::ComparisonControls, "comparisonControls"

    # The list of Amazon Web Services account IDs that are allowed to
    # receive results from queries run on the configured table.
    member allowed_result_receivers : ::Array(::String), "allowedResultReceivers"

    # The list of allowed additional analyses for the custom analysis rule.
    member allowed_additional_analyses : ::Array(::String), "allowedAdditionalAnalyses"

    define_shape_methods
  end

  # Defines details for the analysis rule ID mapping table.
  class AnalysisRuleIdMappingTable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The columns that query runners are allowed to use in an INNER JOIN
    # statement.
    member join_columns : ::Array(::String), "joinColumns", required: true

    # **Required.**
    # The query constraints of the analysis rule ID mapping table.
    member query_constraints : ::Array(AWS::CleanRooms::QueryConstraint::Type), "queryConstraints", converter: AWS::CleanRooms::QueryConstraint::JSONArrayConverter, required: true

    # The columns that query runners are allowed to select, group by, or
    # filter by.
    member dimension_columns : ::Array(::String), "dimensionColumns"

    define_shape_methods
  end

  # A type of analysis rule that enables row-level analysis.
  class AnalysisRuleList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Columns that can be used to join a configured table with the table of
    # the member who can query and other members' configured tables.
    member join_columns : ::Array(::String), "joinColumns", required: true

    # **Required.**
    # Columns that can be listed in the output.
    member list_columns : ::Array(::String), "listColumns", required: true

    # The logical operators (if any) that are to be used in an INNER JOIN
    # match condition. Default is `AND`.
    member allowed_join_operators : ::Array((AWS::CleanRooms::JoinOperator | ::String)), "allowedJoinOperators", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::JoinOperator)

    # An indicator as to whether additional analyses (such as Clean Rooms
    # ML) can be applied to the output of the direct query.
    member additional_analyses : (AWS::CleanRooms::AdditionalAnalyses | ::String), "additionalAnalyses", converter: AWS::CleanRooms::Converters::AdditionalAnalyses

    define_shape_methods
  end

  # Controls on the query specifications that can be run on configured table.
  module AnalysisRulePolicy
    module Readers
      define_variant_readers(
        {as_v1, Variants::V1, AWS::CleanRooms::AnalysisRulePolicyV1::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Controls on the query specifications that can be run on configured
      # table.
      class V1
        getter value : AWS::CleanRooms::AnalysisRulePolicyV1::Type

        def initialize(@value : AWS::CleanRooms::AnalysisRulePolicyV1::Type)
        end

        include Readers
        override_variant_reader(as_v1, AWS::CleanRooms::AnalysisRulePolicyV1::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AnalysisRulePolicyV1.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::CleanRooms::AnalysisRulePolicyV1.to_json(value, json)
        end
      end
    end

    alias Type = Variants::V1 | Unknown

    define_variant_factories(
      {v1, V1, AWS::CleanRooms::AnalysisRulePolicyV1::Type},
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
                 when "v1" then Variants::V1.new(pull)
                 else           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AnalysisRulePolicy",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AnalysisRulePolicy",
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
              in Variants::V1 then "v1"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::AnalysisRulePolicy::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::AnalysisRulePolicy.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::AnalysisRulePolicy.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::AnalysisRulePolicy.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::AnalysisRulePolicy.to_json(__v, json) } }
        end
      end
    end
  end

  # Controls on the query specifications that can be run on configured table.
  module AnalysisRulePolicyV1
    module Readers
      define_variant_readers(
        {as_list, Variants::List, AWS::CleanRooms::AnalysisRuleList},
        {as_aggregation, Variants::Aggregation, AWS::CleanRooms::AnalysisRuleAggregation},
        {as_custom, Variants::Custom, AWS::CleanRooms::AnalysisRuleCustom},
        {as_id_mapping_table, Variants::IdMappingTable, AWS::CleanRooms::AnalysisRuleIdMappingTable},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Analysis rule type that enables only list queries on a configured
      # table.
      class List
        getter value : AWS::CleanRooms::AnalysisRuleList

        def initialize(@value : AWS::CleanRooms::AnalysisRuleList)
        end

        include Readers
        override_variant_reader(as_list, AWS::CleanRooms::AnalysisRuleList)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AnalysisRuleList.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Analysis rule type that enables only aggregation queries on a
      # configured table.
      class Aggregation
        getter value : AWS::CleanRooms::AnalysisRuleAggregation

        def initialize(@value : AWS::CleanRooms::AnalysisRuleAggregation)
        end

        include Readers
        override_variant_reader(as_aggregation, AWS::CleanRooms::AnalysisRuleAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AnalysisRuleAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Analysis rule type that enables custom SQL queries on a configured
      # table.
      class Custom
        getter value : AWS::CleanRooms::AnalysisRuleCustom

        def initialize(@value : AWS::CleanRooms::AnalysisRuleCustom)
        end

        include Readers
        override_variant_reader(as_custom, AWS::CleanRooms::AnalysisRuleCustom)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AnalysisRuleCustom.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The ID mapping table.
      class IdMappingTable
        getter value : AWS::CleanRooms::AnalysisRuleIdMappingTable

        def initialize(@value : AWS::CleanRooms::AnalysisRuleIdMappingTable)
        end

        include Readers
        override_variant_reader(as_id_mapping_table, AWS::CleanRooms::AnalysisRuleIdMappingTable)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AnalysisRuleIdMappingTable.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::List | Variants::Aggregation | Variants::Custom | Variants::IdMappingTable | Unknown

    define_variant_factories(
      {list, List, AWS::CleanRooms::AnalysisRuleList},
      {aggregation, Aggregation, AWS::CleanRooms::AnalysisRuleAggregation},
      {custom, Custom, AWS::CleanRooms::AnalysisRuleCustom},
      {id_mapping_table, IdMappingTable, AWS::CleanRooms::AnalysisRuleIdMappingTable},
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
                 when "list"           then Variants::List.new(pull)
                 when "aggregation"    then Variants::Aggregation.new(pull)
                 when "custom"         then Variants::Custom.new(pull)
                 when "idMappingTable" then Variants::IdMappingTable.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AnalysisRulePolicyV1",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AnalysisRulePolicyV1",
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
              in Variants::List           then "list"
              in Variants::Aggregation    then "aggregation"
              in Variants::Custom         then "custom"
              in Variants::IdMappingTable then "idMappingTable"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::AnalysisRulePolicyV1::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::AnalysisRulePolicyV1.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::AnalysisRulePolicyV1.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::AnalysisRulePolicyV1.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::AnalysisRulePolicyV1.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AnalysisRuleType, AnalysisRuleType,
    {Aggregation, "AGGREGATION", ""},
    {List, "LIST", ""},
    {Custom, "CUSTOM", ""},
    {IdMappingTable, "ID_MAPPING_TABLE", ""},
  )

  # A relation within an analysis.
  class AnalysisSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tables referenced in the analysis schema.
    member referenced_tables : ::Array(::String), "referencedTables"

    define_shape_methods
  end

  # The structure that defines the body of the analysis template.
  module AnalysisSource
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_artifacts, Variants::Artifacts, AWS::CleanRooms::AnalysisTemplateArtifacts},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The query text.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The artifacts of the analysis source.
      class Artifacts
        getter value : AWS::CleanRooms::AnalysisTemplateArtifacts

        def initialize(@value : AWS::CleanRooms::AnalysisTemplateArtifacts)
        end

        include Readers
        override_variant_reader(as_artifacts, AWS::CleanRooms::AnalysisTemplateArtifacts)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AnalysisTemplateArtifacts.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::Artifacts | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {artifacts, Artifacts, AWS::CleanRooms::AnalysisTemplateArtifacts},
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
                 when "text"      then Variants::Text.new(pull)
                 when "artifacts" then Variants::Artifacts.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AnalysisSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AnalysisSource",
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
              in Variants::Text      then "text"
              in Variants::Artifacts then "artifacts"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::AnalysisSource::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::AnalysisSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::AnalysisSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::AnalysisSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::AnalysisSource.to_json(__v, json) } }
        end
      end
    end
  end

  # The analysis source metadata.
  module AnalysisSourceMetadata
    module Readers
      define_variant_readers(
        {as_artifacts, Variants::Artifacts, AWS::CleanRooms::AnalysisTemplateArtifactMetadata},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The artifacts of the analysis source metadata.
      class Artifacts
        getter value : AWS::CleanRooms::AnalysisTemplateArtifactMetadata

        def initialize(@value : AWS::CleanRooms::AnalysisTemplateArtifactMetadata)
        end

        include Readers
        override_variant_reader(as_artifacts, AWS::CleanRooms::AnalysisTemplateArtifactMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AnalysisTemplateArtifactMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Artifacts | Unknown

    define_variant_factories(
      {artifacts, Artifacts, AWS::CleanRooms::AnalysisTemplateArtifactMetadata},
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
                 when "artifacts" then Variants::Artifacts.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AnalysisSourceMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AnalysisSourceMetadata",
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
              in Variants::Artifacts then "artifacts"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::AnalysisSourceMetadata::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::AnalysisSourceMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::AnalysisSourceMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::AnalysisSourceMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::AnalysisSourceMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  # The analysis template.
  class AnalysisTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the analysis template.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the analysis template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique ID for the associated collaboration of the analysis
    # template.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The unique ARN for the analysis template’s associated collaboration.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The identifier of a member who created the analysis template.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the member who created the analysis
    # template.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The name of the analysis template.
    member name : ::String, "name", required: true

    # **Required.**
    # The time that the analysis template was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time that the analysis template was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The entire schema object.
    member schema : AWS::CleanRooms::AnalysisSchema, "schema", required: true

    # **Required.**
    # The format of the analysis template.
    member format : (AWS::CleanRooms::AnalysisFormat | ::String), "format", converter: AWS::CleanRooms::Converters::AnalysisFormat, required: true

    # **Required.**
    # The source of the analysis template.
    member source : AWS::CleanRooms::AnalysisSource::Type, "source", converter: AWS::CleanRooms::AnalysisSource, required: true

    # The description of the analysis template.
    member description : ::String, "description"

    # The source metadata for the analysis template.
    member source_metadata : AWS::CleanRooms::AnalysisSourceMetadata::Type, "sourceMetadata", converter: AWS::CleanRooms::AnalysisSourceMetadata

    # The parameters of the analysis template.
    member analysis_parameters : ::Array(AWS::CleanRooms::AnalysisParameter), "analysisParameters"

    # Information about the validations performed on the analysis template.
    member validations : ::Array(AWS::CleanRooms::AnalysisTemplateValidationStatusDetail), "validations"

    # The configuration that specifies the level of detail in error messages
    # returned by analyses using this template. When set to `DETAILED`,
    # error messages include more information to help troubleshoot issues
    # with PySpark jobs. Detailed error messages may expose underlying data,
    # including sensitive information. Recommended for faster
    # troubleshooting in development and testing environments.
    member error_message_configuration : AWS::CleanRooms::ErrorMessageConfiguration, "errorMessageConfiguration"

    # The parameters used to generate synthetic data for this analysis
    # template.
    member synthetic_data_parameters : AWS::CleanRooms::SyntheticDataParameters::Type, "syntheticDataParameters", converter: AWS::CleanRooms::SyntheticDataParameters

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", collaboration_id="
      @collaboration_id.inspect(io)
      io << ", collaboration_arn="
      @collaboration_arn.inspect(io)
      io << ", membership_id="
      @membership_id.inspect(io)
      io << ", membership_arn="
      @membership_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", create_time="
      @create_time.inspect(io)
      io << ", update_time="
      @update_time.inspect(io)
      io << ", schema="
      @schema.inspect(io)
      io << ", format="
      @format.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", source_metadata="
      @source_metadata.inspect(io)
      io << ", analysis_parameters="
      io << "[REDACTED]"
      io << ", validations="
      @validations.inspect(io)
      io << ", error_message_configuration="
      @error_message_configuration.inspect(io)
      io << ", synthetic_data_parameters="
      @synthetic_data_parameters.inspect(io)
      io << ">"
    end
  end

  # The analysis template artifact.
  class AnalysisTemplateArtifact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The artifact location.
    member location : AWS::CleanRooms::S3Location, "location", required: true

    define_shape_methods
  end

  # The analysis template artifact metadata.
  class AnalysisTemplateArtifactMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The hash of the entry point for the analysis template artifact
    # metadata.
    member entry_point_hash : AWS::CleanRooms::Hash, "entryPointHash", required: true

    # Additional artifact hashes for the analysis template.
    member additional_artifact_hashes : ::Array(AWS::CleanRooms::Hash), "additionalArtifactHashes"

    define_shape_methods
  end

  # The analysis template artifacts.
  class AnalysisTemplateArtifacts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The entry point for the analysis template artifacts.
    member entry_point : AWS::CleanRooms::AnalysisTemplateArtifact, "entryPoint", required: true

    # **Required.**
    # The role ARN for the analysis template artifacts.
    member role_arn : ::String, "roleArn", required: true

    # Additional artifacts for the analysis template.
    member additional_artifacts : ::Array(AWS::CleanRooms::AnalysisTemplateArtifact), "additionalArtifacts"

    define_shape_methods
  end

  # The metadata of the analysis template.
  class AnalysisTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the analysis template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time that the analysis template summary was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The identifier of the analysis template.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the analysis template.
    member name : ::String, "name", required: true

    # **Required.**
    # The time that the analysis template summary was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the member who created the analysis
    # template.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The identifier for a membership resource.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The unique ARN for the analysis template summary’s associated
    # collaboration.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # A unique identifier for the collaboration that the analysis template
    # summary belongs to. Currently accepts collaboration ID.
    member collaboration_id : ::String, "collaborationId", required: true

    # The description of the analysis template.
    member description : ::String, "description"

    # Indicates if this analysis template summary generated synthetic data.
    member is_synthetic_data : ::Bool, "isSyntheticData"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AnalysisTemplateValidationStatus, AnalysisTemplateValidationStatus,
    {Valid, "VALID", ""},
    {Invalid, "INVALID", ""},
    {UnableToValidate, "UNABLE_TO_VALIDATE", ""},
  )

  # The status details of the analysis template validation. Clean Rooms
  # Differential Privacy uses a general-purpose query structure to support
  # complex SQL queries and validates whether an analysis template fits that
  # general-purpose query structure. Validation is performed when analysis
  # templates are created and fetched. Because analysis templates are
  # immutable by design, we recommend that you create analysis templates
  # after you associate the configured tables with their analysis rule to
  # your collaboration.
  #
  # For more information, see
  # [https://docs.aws.amazon.com/clean-rooms/latest/userguide/analysis-rules-custom.html#custom-diff-privacy](https://docs.aws.amazon.com/clean-rooms/latest/userguide/analysis-rules-custom.html#custom-diff-privacy).
  class AnalysisTemplateValidationStatusDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of validation that was performed.
    member type_ : (AWS::CleanRooms::AnalysisTemplateValidationType | ::String), "type", converter: AWS::CleanRooms::Converters::AnalysisTemplateValidationType, required: true

    # **Required.**
    # The status of the validation.
    member status : (AWS::CleanRooms::AnalysisTemplateValidationStatus | ::String), "status", converter: AWS::CleanRooms::Converters::AnalysisTemplateValidationStatus, required: true

    # The reasons for the validation results.
    member reasons : ::Array(AWS::CleanRooms::AnalysisTemplateValidationStatusReason), "reasons"

    define_shape_methods
  end

  # The reasons for the validation results.
  class AnalysisTemplateValidationStatusReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The validation message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AnalysisTemplateValidationType, AnalysisTemplateValidationType,
    {DifferentialPrivacy, "DIFFERENTIAL_PRIVACY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AnalysisType, AnalysisType,
    {DirectAnalysis, "DIRECT_ANALYSIS", ""},
    {AdditionalAnalysis, "ADDITIONAL_ANALYSIS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AnalyticsEngine, AnalyticsEngine,
    {Spark, "SPARK", ""},
    {CleanRoomsSql, "CLEAN_ROOMS_SQL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ApprovalStatus, ApprovalStatus,
    {Approved, "APPROVED", ""},
    {Denied, "DENIED", ""},
    {Pending, "PENDING", ""},
  )

  # Contains detailed information about the approval state of a given member
  # in the collaboration for a given collaboration change request.
  class ApprovalStatusDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The approval status of a member's vote on the change request. Valid
    # values are PENDING (if they haven't voted), APPROVED, or DENIED.
    member status : (AWS::CleanRooms::ApprovalStatus | ::String), "status", converter: AWS::CleanRooms::Converters::ApprovalStatus, required: true

    define_shape_methods
  end

  # A reference to a table within Athena.
  class AthenaTableReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workgroup of the Athena table reference.
    member work_group : ::String, "workGroup", required: true

    # **Required.**
    # The database name.
    member database_name : ::String, "databaseName", required: true

    # **Required.**
    # The table reference.
    member table_name : ::String, "tableName", required: true

    # The Amazon Web Services Region where the Athena table is located. This
    # parameter is required to uniquely identify and access tables across
    # different Regions.
    member region : (AWS::CleanRooms::CommercialRegion | ::String), "region", converter: AWS::CleanRooms::Converters::CommercialRegion

    # The output location for the Athena table.
    member output_location : ::String, "outputLocation"

    # The catalog name.
    member catalog_name : ::String, "catalogName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AutoApprovedChangeType, AutoApprovedChangeType,
    {AddMember, "ADD_MEMBER", ""},
    {GrantReceiveResultsAbility, "GRANT_RECEIVE_RESULTS_ABILITY", ""},
    {RevokeReceiveResultsAbility, "REVOKE_RECEIVE_RESULTS_ABILITY", ""},
    {GrantExportQueryAnalysisLogAbility, "GRANT_EXPORT_QUERY_ANALYSIS_LOG_ABILITY", ""},
    {RevokeExportQueryAnalysisLogAbility, "REVOKE_EXPORT_QUERY_ANALYSIS_LOG_ABILITY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::AutoRefreshMode, AutoRefreshMode,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::BaseTableDependencyType, BaseTableDependencyType,
    {Table, "TABLE", ""},
    {IntermediateTable, "INTERMEDIATE_TABLE", ""},
    {IdMappingTable, "ID_MAPPING_TABLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::BaseTableParentType, BaseTableParentType,
    {Direct, "DIRECT", ""},
    {Indirect, "INDIRECT", ""},
  )

  # Details of errors thrown by the call to retrieve multiple analysis
  # templates within a collaboration by their identifiers.
  class BatchGetCollaborationAnalysisTemplateError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the analysis template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # An error code for the error.
    member code : ::String, "code", required: true

    # **Required.**
    # A description of why the call failed.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchGetCollaborationAnalysisTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the collaboration that the analysis templates
    # belong to. Currently accepts collaboration ID.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the analysis template
    # within a collaboration.
    member analysis_template_arns : ::Array(::String), "analysisTemplateArns", required: true

    define_shape_methods
  end

  class BatchGetCollaborationAnalysisTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The retrieved list of analysis templates within a collaboration.
    member collaboration_analysis_templates : ::Array(AWS::CleanRooms::CollaborationAnalysisTemplate), "collaborationAnalysisTemplates", required: true

    # **Required.**
    # Error reasons for collaboration analysis templates that could not be
    # retrieved. One error is returned for every collaboration analysis
    # template that could not be retrieved.
    member errors : ::Array(AWS::CleanRooms::BatchGetCollaborationAnalysisTemplateError), "errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " collaboration_analysis_templates="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # An error that describes why a schema could not be fetched.
  class BatchGetSchemaAnalysisRuleError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An error name for the error.
    member name : ::String, "name", required: true

    # **Required.**
    # The analysis rule type.
    member type_ : (AWS::CleanRooms::AnalysisRuleType | ::String), "type", converter: AWS::CleanRooms::Converters::AnalysisRuleType, required: true

    # **Required.**
    # An error code for the error.
    member code : ::String, "code", required: true

    # **Required.**
    # A description of why the call failed.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchGetSchemaAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the collaboration that contains the schema
    # analysis rule.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # The information that's necessary to retrieve a schema analysis rule.
    member schema_analysis_rule_requests : ::Array(AWS::CleanRooms::SchemaAnalysisRuleRequest), "schemaAnalysisRuleRequests", required: true

    define_shape_methods
  end

  class BatchGetSchemaAnalysisRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The retrieved list of analysis rules.
    member analysis_rules : ::Array(AWS::CleanRooms::AnalysisRule), "analysisRules", required: true

    # **Required.**
    # Error reasons for schemas that could not be retrieved. One error is
    # returned for every schema that could not be retrieved.
    member errors : ::Array(AWS::CleanRooms::BatchGetSchemaAnalysisRuleError), "errors", required: true

    define_shape_methods
  end

  # An error describing why a schema could not be fetched.
  class BatchGetSchemaError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An error name for the error.
    member name : ::String, "name", required: true

    # **Required.**
    # An error code for the error.
    member code : ::String, "code", required: true

    # **Required.**
    # An error message for the error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchGetSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the collaboration that the schemas belong to.
    # Currently accepts collaboration ID.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # The names for the schema objects to retrieve.
    member names : ::Array(::String), "names", required: true

    define_shape_methods
  end

  class BatchGetSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The retrieved list of schemas.
    member schemas : ::Array(AWS::CleanRooms::Schema), "schemas", required: true

    # **Required.**
    # Error reasons for schemas that could not be retrieved. One error is
    # returned for every schema that could not be retrieved.
    member errors : ::Array(AWS::CleanRooms::BatchGetSchemaError), "errors", required: true

    define_shape_methods
  end

  # Information related to the utilization of resources that have been
  # billed or charged for in a given context, such as a protected job.
  class BilledJobResourceUtilization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of Clean Rooms Processing Unit (CRPU) hours that have been
    # billed.
    member units : ::Float64, "units", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Information related to the utilization of resources that have been
  # billed or charged for in a given context, such as a protected query.
  class BilledResourceUtilization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of Clean Rooms Processing Unit (CRPU) hours that have been
    # billed.
    member units : ::Float64, "units", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Individual budget parameter configuration that defines specific budget
  # allocation settings for access budgets.
  class BudgetParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of budget parameter being configured.
    member type_ : (AWS::CleanRooms::AccessBudgetType | ::String), "type", converter: AWS::CleanRooms::Converters::AccessBudgetType, required: true

    # **Required.**
    # The budget allocation amount for this specific parameter.
    member budget : ::Int32, "budget", required: true

    # Whether this individual budget parameter automatically refreshes when
    # the budget period resets.
    member auto_refresh : (AWS::CleanRooms::AutoRefreshMode | ::String), "autoRefresh", converter: AWS::CleanRooms::Converters::AutoRefreshMode

    define_shape_methods
  end

  # Represents a single change within a collaboration change request,
  # containing the change identifier and specification.
  class Change
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of specification for this change.
    member specification_type : (AWS::CleanRooms::ChangeSpecificationType | ::String), "specificationType", converter: AWS::CleanRooms::Converters::ChangeSpecificationType, required: true

    # **Required.**
    # The specification details for this change.
    member specification : AWS::CleanRooms::ChangeSpecification::Type, "specification", converter: AWS::CleanRooms::ChangeSpecification, required: true

    # **Required.**
    # The list of change types that were applied.
    member types : ::Array((AWS::CleanRooms::ChangeType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::ChangeType), required: true

    define_shape_methods
  end

  # Specifies a change to apply to a collaboration.
  class ChangeInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of specification for the change. Currently supports `MEMBER`
    # for member-related changes.
    member specification_type : (AWS::CleanRooms::ChangeSpecificationType | ::String), "specificationType", converter: AWS::CleanRooms::Converters::ChangeSpecificationType, required: true

    # **Required.**
    # The specification details for the change. The structure depends on the
    # specification type.
    member specification : AWS::CleanRooms::ChangeSpecification::Type, "specification", converter: AWS::CleanRooms::ChangeSpecification, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ChangeRequestAction, ChangeRequestAction,
    {Approve, "APPROVE", ""},
    {Deny, "DENY", ""},
    {Cancel, "CANCEL", ""},
    {Commit, "COMMIT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ChangeRequestStatus, ChangeRequestStatus,
    {Pending, "PENDING", ""},
    {Approved, "APPROVED", ""},
    {Cancelled, "CANCELLED", ""},
    {Denied, "DENIED", ""},
    {Committed, "COMMITTED", ""},
  )

  # A union that contains the specification details for different types of
  # changes.
  module ChangeSpecification
    module Readers
      define_variant_readers(
        {as_member, Variants::Member, AWS::CleanRooms::MemberChangeSpecification},
        {as_collaboration, Variants::Collaboration, AWS::CleanRooms::CollaborationChangeSpecification},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The member change specification when the change type is `MEMBER`.
      class Member
        getter value : AWS::CleanRooms::MemberChangeSpecification

        def initialize(@value : AWS::CleanRooms::MemberChangeSpecification)
        end

        include Readers
        override_variant_reader(as_member, AWS::CleanRooms::MemberChangeSpecification)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::MemberChangeSpecification.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The collaboration configuration changes being requested. Currently,
      # this only supports modifying which change types are auto-approved for
      # the collaboration.
      class Collaboration
        getter value : AWS::CleanRooms::CollaborationChangeSpecification

        def initialize(@value : AWS::CleanRooms::CollaborationChangeSpecification)
        end

        include Readers
        override_variant_reader(as_collaboration, AWS::CleanRooms::CollaborationChangeSpecification)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::CollaborationChangeSpecification.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Member | Variants::Collaboration | Unknown

    define_variant_factories(
      {member, Member, AWS::CleanRooms::MemberChangeSpecification},
      {collaboration, Collaboration, AWS::CleanRooms::CollaborationChangeSpecification},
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
                 when "member"        then Variants::Member.new(pull)
                 when "collaboration" then Variants::Collaboration.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ChangeSpecification",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ChangeSpecification",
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
              in Variants::Member        then "member"
              in Variants::Collaboration then "collaboration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ChangeSpecification::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ChangeSpecification.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ChangeSpecification.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ChangeSpecification.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ChangeSpecification.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ChangeSpecificationType, ChangeSpecificationType,
    {Member, "MEMBER", ""},
    {Collaboration, "COLLABORATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ChangeType, ChangeType,
    {AddMember, "ADD_MEMBER", ""},
    {GrantReceiveResultsAbility, "GRANT_RECEIVE_RESULTS_ABILITY", ""},
    {RevokeReceiveResultsAbility, "REVOKE_RECEIVE_RESULTS_ABILITY", ""},
    {EditAutoApprovedChangeTypes, "EDIT_AUTO_APPROVED_CHANGE_TYPES", ""},
    {AddPayerCandidate, "ADD_PAYER_CANDIDATE", ""},
    {RemovePayerCandidate, "REMOVE_PAYER_CANDIDATE", ""},
    {GrantCanReceiveModelOutput, "GRANT_CAN_RECEIVE_MODEL_OUTPUT", ""},
    {GrantCanReceiveInferenceOutput, "GRANT_CAN_RECEIVE_INFERENCE_OUTPUT", ""},
    {RevokeCanReceiveModelOutput, "REVOKE_CAN_RECEIVE_MODEL_OUTPUT", ""},
    {RevokeCanReceiveInferenceOutput, "REVOKE_CAN_RECEIVE_INFERENCE_OUTPUT", ""},
    {GrantExportQueryAnalysisLogAbility, "GRANT_EXPORT_QUERY_ANALYSIS_LOG_ABILITY", ""},
    {RevokeExportQueryAnalysisLogAbility, "REVOKE_EXPORT_QUERY_ANALYSIS_LOG_ABILITY", ""},
  )

  # Contains information about a child resource of a given resource in a
  # collaboration.
  class ChildResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the child resource.
    member resource_type : (AWS::CleanRooms::ChildResourceType | ::String), "resourceType", converter: AWS::CleanRooms::Converters::ChildResourceType, required: true

    # **Required.**
    # The name of the child resource.
    member resource_name : ::String, "resourceName", required: true

    # **Required.**
    # The Amazon Web Services account ID of the member who owns the child
    # resource.
    member owner_account_id : ::String, "ownerAccountId", required: true

    # The unique identifier of the child resource.
    member resource_id : ::String, "resourceId"

    # The current status of the child resource.
    member resource_status : (AWS::CleanRooms::ResourceStatus | ::String), "resourceStatus", converter: AWS::CleanRooms::Converters::ResourceStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ChildResourceType, ChildResourceType,
    {IntermediateTable, "INTERMEDIATE_TABLE", ""},
  )

  # The multi-party data share environment. The collaboration contains
  # metadata about its purpose and participants.
  class Collaboration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID for the collaboration.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique ARN for the collaboration.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A human-readable identifier provided by the collaboration owner.
    # Display names are not unique.
    member name : ::String, "name", required: true

    # **Required.**
    # The identifier used to reference members of the collaboration.
    # Currently only supports Amazon Web Services account ID.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # **Required.**
    # A display name of the collaboration creator.
    member creator_display_name : ::String, "creatorDisplayName", required: true

    # **Required.**
    # The time when the collaboration was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the collaboration metadata was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of a member in a collaboration.
    member member_status : (AWS::CleanRooms::MemberStatus | ::String), "memberStatus", converter: AWS::CleanRooms::Converters::MemberStatus, required: true

    # **Required.**
    # An indicator as to whether query logging has been enabled or disabled
    # for the collaboration.
    #
    # When `ENABLED`, Clean Rooms logs details about queries run within this
    # collaboration and those logs can be viewed in Amazon CloudWatch Logs.
    # The default value is `DISABLED`.
    member query_log_status : (AWS::CleanRooms::CollaborationQueryLogStatus | ::String), "queryLogStatus", converter: AWS::CleanRooms::Converters::CollaborationQueryLogStatus, required: true

    # A description of the collaboration provided by the collaboration
    # owner.
    member description : ::String, "description"

    # The unique ID for your membership within the collaboration.
    member membership_id : ::String, "membershipId"

    # The unique ARN for your membership within the collaboration.
    member membership_arn : ::String, "membershipArn"

    # The settings for client-side encryption for cryptographic computing.
    member data_encryption_metadata : AWS::CleanRooms::DataEncryptionMetadata, "dataEncryptionMetadata"

    # An indicator as to whether job logging has been enabled or disabled
    # for the collaboration.
    #
    # When `ENABLED`, Clean Rooms logs details about jobs run within this
    # collaboration and those logs can be viewed in Amazon CloudWatch Logs.
    # The default value is `DISABLED`.
    member job_log_status : (AWS::CleanRooms::CollaborationJobLogStatus | ::String), "jobLogStatus", converter: AWS::CleanRooms::Converters::CollaborationJobLogStatus

    # The analytics engine for the collaboration.
    #
    # **Note:**
    #
    # After July 16, 2025, the `CLEAN_ROOMS_SQL` parameter will no longer be
    # available.
    member analytics_engine : (AWS::CleanRooms::AnalyticsEngine | ::String), "analyticsEngine", converter: AWS::CleanRooms::Converters::AnalyticsEngine

    # The types of change requests that are automatically approved for this
    # collaboration.
    member auto_approved_change_types : ::Array((AWS::CleanRooms::AutoApprovedChangeType | ::String)), "autoApprovedChangeTypes", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::AutoApprovedChangeType)

    # The Amazon Web Services Regions where collaboration query results can
    # be stored. Returns the list of Region identifiers that were specified
    # when the collaboration was created. This list is used to enforce
    # regional storage policies and compliance requirements.
    member allowed_result_regions : ::Array((AWS::CleanRooms::SupportedS3Region | ::String)), "allowedResultRegions", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::SupportedS3Region)

    # An indicator as to whether metrics are enabled for the collaboration.
    #
    # When `true`, collaboration members can opt in to Amazon CloudWatch
    # metrics for their membership queries.
    member is_metrics_enabled : ::Bool, "isMetricsEnabled"

    define_shape_methods
  end

  # The analysis template within a collaboration.
  class CollaborationAnalysisTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the analysis template.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the analysis template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A unique identifier for the collaboration that the analysis templates
    # belong to. Currently accepts collaboration ID.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The unique ARN for the analysis template’s associated collaboration.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The identifier used to reference members of the collaboration.
    # Currently only supports Amazon Web Services account ID.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # **Required.**
    # The name of the analysis template.
    member name : ::String, "name", required: true

    # **Required.**
    # The time that the analysis template within a collaboration was
    # created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time that the analysis template in the collaboration was last
    # updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The entire schema object.
    member schema : AWS::CleanRooms::AnalysisSchema, "schema", required: true

    # **Required.**
    # The format of the analysis template in the collaboration.
    member format : (AWS::CleanRooms::AnalysisFormat | ::String), "format", converter: AWS::CleanRooms::Converters::AnalysisFormat, required: true

    # The description of the analysis template.
    member description : ::String, "description"

    # The source of the analysis template within a collaboration.
    member source : AWS::CleanRooms::AnalysisSource::Type, "source", converter: AWS::CleanRooms::AnalysisSource

    # The source metadata for the collaboration analysis template.
    member source_metadata : AWS::CleanRooms::AnalysisSourceMetadata::Type, "sourceMetadata", converter: AWS::CleanRooms::AnalysisSourceMetadata

    # The analysis parameters that have been specified in the analysis
    # template.
    member analysis_parameters : ::Array(AWS::CleanRooms::AnalysisParameter), "analysisParameters"

    # The validations that were performed.
    member validations : ::Array(AWS::CleanRooms::AnalysisTemplateValidationStatusDetail), "validations"

    # The configuration that specifies the level of detail in error messages
    # returned by analyses using this template. When set to `DETAILED`,
    # error messages include more information to help troubleshoot issues
    # with PySpark jobs. Detailed error messages may expose underlying data,
    # including sensitive information. Recommended for faster
    # troubleshooting in development and testing environments.
    member error_message_configuration : AWS::CleanRooms::ErrorMessageConfiguration, "errorMessageConfiguration"

    # The synthetic data generation parameters configured for this
    # collaboration analysis template.
    member synthetic_data_parameters : AWS::CleanRooms::SyntheticDataParameters::Type, "syntheticDataParameters", converter: AWS::CleanRooms::SyntheticDataParameters

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", collaboration_id="
      @collaboration_id.inspect(io)
      io << ", collaboration_arn="
      @collaboration_arn.inspect(io)
      io << ", creator_account_id="
      @creator_account_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", create_time="
      @create_time.inspect(io)
      io << ", update_time="
      @update_time.inspect(io)
      io << ", schema="
      @schema.inspect(io)
      io << ", format="
      @format.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ", source_metadata="
      @source_metadata.inspect(io)
      io << ", analysis_parameters="
      io << "[REDACTED]"
      io << ", validations="
      @validations.inspect(io)
      io << ", error_message_configuration="
      @error_message_configuration.inspect(io)
      io << ", synthetic_data_parameters="
      @synthetic_data_parameters.inspect(io)
      io << ">"
    end
  end

  # The metadata of the analysis template within a collaboration.
  class CollaborationAnalysisTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the analysis template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time that the summary of the analysis template in a collaboration
    # was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The identifier of the analysis template.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the analysis template.
    member name : ::String, "name", required: true

    # **Required.**
    # The time that the summary of the analysis template in the
    # collaboration was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unique ARN for the analysis template’s associated collaboration.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # A unique identifier for the collaboration that the analysis templates
    # belong to. Currently accepts collaboration ID.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The identifier used to reference members of the collaboration.
    # Currently only supports Amazon Web Services account ID.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # The description of the analysis template.
    member description : ::String, "description"

    # Indicates if this collaboration analysis template uses synthetic data
    # generation.
    member is_synthetic_data : ::Bool, "isSyntheticData"

    define_shape_methods
  end

  # Represents a request to modify a collaboration. Change requests enable
  # structured modifications to collaborations after they have been created.
  class CollaborationChangeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the change request.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique identifier for the collaboration being modified.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The time when the change request was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the change request was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the change request. Valid values are `PENDING`,
    # `APPROVED`, `DENIED`, `COMMITTED`, and `CANCELLED`.
    member status : (AWS::CleanRooms::ChangeRequestStatus | ::String), "status", converter: AWS::CleanRooms::Converters::ChangeRequestStatus, required: true

    # **Required.**
    # Whether the change request was automatically approved based on the
    # collaboration's auto-approval settings.
    member is_auto_approved : ::Bool, "isAutoApproved", required: true

    # **Required.**
    # The list of changes specified in this change request.
    member changes : ::Array(AWS::CleanRooms::Change), "changes", required: true

    # A list of approval details from collaboration members, including
    # approval status and multi-party approval workflow information.
    member approvals : ::Hash(::String, AWS::CleanRooms::ApprovalStatusDetails), "approvals"

    define_shape_methods
  end

  # Summary information about a collaboration change request.
  class CollaborationChangeRequestSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the change request.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique identifier for the collaboration.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The time when the change request was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the change request was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the change request.
    member status : (AWS::CleanRooms::ChangeRequestStatus | ::String), "status", converter: AWS::CleanRooms::Converters::ChangeRequestStatus, required: true

    # **Required.**
    # Whether the change request was automatically approved.
    member is_auto_approved : ::Bool, "isAutoApproved", required: true

    # **Required.**
    # Summary of the changes in this change request.
    member changes : ::Array(AWS::CleanRooms::Change), "changes", required: true

    # Summary of approval statuses from all collaboration members for this
    # change request.
    member approvals : ::Hash(::String, AWS::CleanRooms::ApprovalStatusDetails), "approvals"

    define_shape_methods
  end

  # Defines the specific changes being requested for a collaboration,
  # including configuration modifications and approval requirements.
  class CollaborationChangeSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Defines requested updates to properties of the collaboration.
    # Currently, this only supports modifying which change types are
    # auto-approved for the collaboration.
    member auto_approved_change_types : ::Array((AWS::CleanRooms::AutoApprovedChangeType | ::String)), "autoApprovedChangeTypes", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::AutoApprovedChangeType)

    define_shape_methods
  end

  # The configured audience model association within a collaboration.
  class CollaborationConfiguredAudienceModelAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the configured audience model association.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model
    # association.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A unique identifier for the collaboration that the configured audience
    # model associations belong to. Accepts collaboration ID.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The unique ARN for the configured audience model's associated
    # collaboration.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configure audience model.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", required: true

    # **Required.**
    # The name of the configured audience model association.
    member name : ::String, "name", required: true

    # **Required.**
    # The identifier used to reference members of the collaboration. Only
    # supports Amazon Web Services account ID.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # **Required.**
    # The time at which the configured audience model association was
    # created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which the configured audience model
    # association was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the configured audience model association.
    member description : ::String, "description"

    define_shape_methods
  end

  # A summary of the configured audience model association in the
  # collaboration.
  class CollaborationConfiguredAudienceModelAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model
    # association.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time at which the configured audience model association was
    # created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The identifier of the configured audience model association.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the configured audience model association.
    member name : ::String, "name", required: true

    # **Required.**
    # The most recent time at which the configured audience model
    # association was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unique ARN for the configured audience model's associated
    # collaboration.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # A unique identifier for the collaboration that the configured audience
    # model associations belong to. Accepts collaboration ID.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The identifier used to reference members of the collaboration. Only
    # supports Amazon Web Services account ID.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # The description of the configured audience model association.
    member description : ::String, "description"

    define_shape_methods
  end

  # Defines details for the collaboration ID namespace association.
  class CollaborationIdNamespaceAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collaboration ID namespace association.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collaboration ID namespace
    # association.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the collaboration that contains the
    # collaboration ID namespace association.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collaboration that contains the
    # collaboration ID namespace association.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The name of the collaboration ID namespace association.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the Amazon Web Services account that created
    # the collaboration ID namespace association.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # **Required.**
    # The time at which the collaboration ID namespace association was
    # created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which the collaboration ID namespace was
    # updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The input reference configuration that's necessary to create the
    # collaboration ID namespace association.
    member input_reference_config : AWS::CleanRooms::IdNamespaceAssociationInputReferenceConfig, "inputReferenceConfig", required: true

    # **Required.**
    # The input reference properties that are needed to create the
    # collaboration ID namespace association.
    member input_reference_properties : AWS::CleanRooms::IdNamespaceAssociationInputReferenceProperties, "inputReferenceProperties", required: true

    # The description of the collaboration ID namespace association.
    member description : ::String, "description"

    member id_mapping_config : AWS::CleanRooms::IdMappingConfig, "idMappingConfig"

    define_shape_methods
  end

  # Provides summary information about the collaboration ID namespace
  # association.
  class CollaborationIdNamespaceAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the collaboration ID namespace
    # association.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time at which the collaboration ID namespace association was
    # created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unique identifier of the collaboration ID namespace association.
    member id : ::String, "id", required: true

    # **Required.**
    # The most recent time at which the collaboration ID namespace
    # association was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collaboration that contains this
    # collaboration ID namespace association.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The unique identifier of the collaboration that contains this
    # collaboration ID namespace association.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The Amazon Web Services account that created this collaboration ID
    # namespace association.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # **Required.**
    # The input reference configuration that's used to create the
    # collaboration ID namespace association.
    member input_reference_config : AWS::CleanRooms::IdNamespaceAssociationInputReferenceConfig, "inputReferenceConfig", required: true

    # **Required.**
    # The name of the collaboration ID namespace association.
    member name : ::String, "name", required: true

    # **Required.**
    # The input reference properties that are used to create the
    # collaboration ID namespace association.
    member input_reference_properties : AWS::CleanRooms::IdNamespaceAssociationInputReferencePropertiesSummary, "inputReferenceProperties", required: true

    # The description of the collaboration ID namepsace association.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::CollaborationJobLogStatus, CollaborationJobLogStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # A summary of the collaboration privacy budgets. This summary includes
  # the collaboration information, creation information, epsilon provided,
  # and utility in terms of aggregations.
  class CollaborationPrivacyBudgetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collaboration privacy budget.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique identifier of the collaboration privacy budget template.
    member privacy_budget_template_id : ::String, "privacyBudgetTemplateId", required: true

    # **Required.**
    # The ARN of the collaboration privacy budget template.
    member privacy_budget_template_arn : ::String, "privacyBudgetTemplateArn", required: true

    # **Required.**
    # The unique identifier of the collaboration that includes this privacy
    # budget.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The ARN of the collaboration that includes this privacy budget.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The unique identifier of the account that created this privacy budget.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # **Required.**
    # The type of privacy budget template.
    member type_ : (AWS::CleanRooms::PrivacyBudgetType | ::String), "type", converter: AWS::CleanRooms::Converters::PrivacyBudgetType, required: true

    # **Required.**
    # The time at which the privacy budget was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which the privacy budget was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The includes epsilon provided and utility in terms of aggregations.
    member budget : AWS::CleanRooms::PrivacyBudget::Type, "budget", converter: AWS::CleanRooms::PrivacyBudget, required: true

    define_shape_methods
  end

  # An array that specifies the information for a collaboration's privacy
  # budget template.
  class CollaborationPrivacyBudgetTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collaboration privacy budget template.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the collaboration privacy budget template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the collaboration that includes this
    # collaboration privacy budget template.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The ARN of the collaboration that includes this collaboration privacy
    # budget template.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The unique identifier of the account that created this collaboration
    # privacy budget template.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # **Required.**
    # The time at which the collaboration privacy budget template was
    # created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which the collaboration privacy budget
    # template was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of privacy budget template.
    member privacy_budget_type : (AWS::CleanRooms::PrivacyBudgetType | ::String), "privacyBudgetType", converter: AWS::CleanRooms::Converters::PrivacyBudgetType, required: true

    # **Required.**
    # How often the privacy budget refreshes.
    #
    # **Important:**
    #
    # If you plan to regularly bring new data into the collaboration, use
    # `CALENDAR_MONTH` to automatically get a new privacy budget for the
    # collaboration every calendar month. Choosing this option allows
    # arbitrary amounts of information to be revealed about rows of the data
    # when repeatedly queried across refreshes. Avoid choosing this if the
    # same rows will be repeatedly queried between privacy budget refreshes.
    member auto_refresh : (AWS::CleanRooms::PrivacyBudgetTemplateAutoRefresh | ::String), "autoRefresh", converter: AWS::CleanRooms::Converters::PrivacyBudgetTemplateAutoRefresh, required: true

    # **Required.**
    # Specifies the epsilon and noise parameters for the privacy budget
    # template.
    member parameters : AWS::CleanRooms::PrivacyBudgetTemplateParametersOutput::Type, "parameters", converter: AWS::CleanRooms::PrivacyBudgetTemplateParametersOutput, required: true

    define_shape_methods
  end

  # A summary of the collaboration's privacy budget template. This summary
  # includes information about who created the privacy budget template and
  # what collaborations it belongs to.
  class CollaborationPrivacyBudgetTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collaboration privacy budget template.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the collaboration privacy budget template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the collaboration that contains this
    # collaboration privacy budget template.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The ARN of the collaboration that contains this collaboration privacy
    # budget template.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The unique identifier of the account that created this collaboration
    # privacy budget template.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # **Required.**
    # The type of the privacy budget template.
    member privacy_budget_type : (AWS::CleanRooms::PrivacyBudgetType | ::String), "privacyBudgetType", converter: AWS::CleanRooms::Converters::PrivacyBudgetType, required: true

    # **Required.**
    # The time at which the collaboration privacy budget template was
    # created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which the collaboration privacy budget
    # template was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::CollaborationQueryLogStatus, CollaborationQueryLogStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The metadata of the collaboration.
  class CollaborationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the collaboration.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the collaboration.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A human-readable identifier provided by the collaboration owner.
    # Display names are not unique.
    member name : ::String, "name", required: true

    # **Required.**
    # The identifier used to reference members of the collaboration.
    # Currently only supports Amazon Web Services account ID.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # **Required.**
    # The display name of the collaboration creator.
    member creator_display_name : ::String, "creatorDisplayName", required: true

    # **Required.**
    # The time when the collaboration was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the collaboration metadata was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of a member in a collaboration.
    member member_status : (AWS::CleanRooms::MemberStatus | ::String), "memberStatus", converter: AWS::CleanRooms::Converters::MemberStatus, required: true

    # The identifier of a member in a collaboration.
    member membership_id : ::String, "membershipId"

    # The ARN of a member in a collaboration.
    member membership_arn : ::String, "membershipArn"

    # The analytics engine.
    #
    # **Note:**
    #
    # After July 16, 2025, the `CLEAN_ROOMS_SQL` parameter will no longer be
    # available.
    member analytics_engine : (AWS::CleanRooms::AnalyticsEngine | ::String), "analyticsEngine", converter: AWS::CleanRooms::Converters::AnalyticsEngine

    define_shape_methods
  end

  # A column within a schema relation, derived from the underlying table.
  class Column
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the column.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the column.
    member type_ : ::String, "type", required: true

    define_shape_methods
  end

  # Contains classification information for data columns, including mappings
  # that specify how columns should be handled during synthetic data
  # generation and privacy analysis.
  class ColumnClassificationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A mapping that defines the classification of data columns for
    # synthetic data generation and specifies how each column should be
    # handled during the privacy-preserving data synthesis process.
    member column_mapping : ::Array(AWS::CleanRooms::SyntheticDataColumnProperties), "columnMapping", required: true

    define_shape_methods
  end

  # Contains column lineage information that traces a disallowed output
  # column back to its source in a base table.
  class ColumnLineageEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the column in the intermediate table.
    member column : ::String, "column", required: true

    # **Required.**
    # The name of the column in the source table.
    member source_column : ::String, "sourceColumn", required: true

    # **Required.**
    # The name of the source table.
    member source_name : ::String, "sourceName", required: true

    # **Required.**
    # The unique identifier of the source table.
    member source_id : ::String, "sourceId", required: true

    # **Required.**
    # The type of the source table.
    member source_type : (AWS::CleanRooms::BaseTableDependencyType | ::String), "sourceType", converter: AWS::CleanRooms::Converters::BaseTableDependencyType, required: true

    # **Required.**
    # The Amazon Web Services account ID of the owner of the source table.
    member source_account_id : ::String, "sourceAccountId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::CommercialRegion, CommercialRegion,
    {UsWest1, "us-west-1", ""},
    {UsWest2, "us-west-2", ""},
    {UsEast1, "us-east-1", ""},
    {UsEast2, "us-east-2", ""},
    {AfSouth1, "af-south-1", ""},
    {ApEast1, "ap-east-1", ""},
    {ApSouth2, "ap-south-2", ""},
    {ApSoutheast1, "ap-southeast-1", ""},
    {ApSoutheast2, "ap-southeast-2", ""},
    {ApSoutheast3, "ap-southeast-3", ""},
    {ApSoutheast5, "ap-southeast-5", ""},
    {ApSoutheast4, "ap-southeast-4", ""},
    {ApSoutheast7, "ap-southeast-7", ""},
    {ApSouth1, "ap-south-1", ""},
    {ApNortheast3, "ap-northeast-3", ""},
    {ApNortheast1, "ap-northeast-1", ""},
    {ApNortheast2, "ap-northeast-2", ""},
    {CaCentral1, "ca-central-1", ""},
    {CaWest1, "ca-west-1", ""},
    {EuSouth1, "eu-south-1", ""},
    {EuWest3, "eu-west-3", ""},
    {EuSouth2, "eu-south-2", ""},
    {EuCentral2, "eu-central-2", ""},
    {EuCentral1, "eu-central-1", ""},
    {EuNorth1, "eu-north-1", ""},
    {EuWest1, "eu-west-1", ""},
    {EuWest2, "eu-west-2", ""},
    {MeSouth1, "me-south-1", ""},
    {MeCentral1, "me-central-1", ""},
    {IlCentral1, "il-central-1", ""},
    {SaEast1, "sa-east-1", ""},
    {MxCentral1, "mx-central-1", ""},
    {ApEast2, "ap-east-2", ""},
  )

  # Specifies how a query can compare the columns in a table, including
  # literal comparisons and column-to-column comparisons.
  class ComparisonControls
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The columns that a query can compare to literal values, for example,
    # in a WHERE clause. Clean Rooms rejects a query that compares any other
    # column to a literal value. Specify an empty list to block literal
    # comparison on every column. You can't specify a column that you also
    # use as an identity column in an aggregation threshold.
    member allowed_literal_comparison_columns : ::Array(::String), "allowedLiteralComparisonColumns", required: true

    # **Required.**
    # The columns that a query can compare to another column, for example,
    # in a join, a WHERE clause, a GROUP BY clause, or a window function.
    # Clean Rooms rejects a query that uses any other column in a
    # column-to-column comparison. Specify an empty list to block
    # column-to-column comparison on every column.
    member allowed_column_comparison_columns : ::Array(::String), "allowedColumnComparisonColumns", required: true

    define_shape_methods
  end

  # The configuration of the compute resources for an analysis with the Spark
  # analytics engine.
  module ComputeConfiguration
    module Readers
      define_variant_readers(
        {as_worker, Variants::Worker, AWS::CleanRooms::WorkerComputeConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The worker configuration for the compute environment.
      class Worker
        getter value : AWS::CleanRooms::WorkerComputeConfiguration

        def initialize(@value : AWS::CleanRooms::WorkerComputeConfiguration)
        end

        include Readers
        override_variant_reader(as_worker, AWS::CleanRooms::WorkerComputeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::WorkerComputeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Worker | Unknown

    define_variant_factories(
      {worker, Worker, AWS::CleanRooms::WorkerComputeConfiguration},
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
                 when "worker" then Variants::Worker.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ComputeConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ComputeConfiguration",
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
              in Variants::Worker then "worker"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ComputeConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ComputeConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ComputeConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ComputeConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ComputeConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The configuration details.
  module ConfigurationDetails
    module Readers
      define_variant_readers(
        {as_direct_analysis_configuration_details, Variants::DirectAnalysisConfigurationDetails, AWS::CleanRooms::DirectAnalysisConfigurationDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The direct analysis configuration details.
      class DirectAnalysisConfigurationDetails
        getter value : AWS::CleanRooms::DirectAnalysisConfigurationDetails

        def initialize(@value : AWS::CleanRooms::DirectAnalysisConfigurationDetails)
        end

        include Readers
        override_variant_reader(as_direct_analysis_configuration_details, AWS::CleanRooms::DirectAnalysisConfigurationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::DirectAnalysisConfigurationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DirectAnalysisConfigurationDetails | Unknown

    define_variant_factories(
      {direct_analysis_configuration_details, DirectAnalysisConfigurationDetails, AWS::CleanRooms::DirectAnalysisConfigurationDetails},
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
                 when "directAnalysisConfigurationDetails" then Variants::DirectAnalysisConfigurationDetails.new(pull)
                 else                                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConfigurationDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConfigurationDetails",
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
              in Variants::DirectAnalysisConfigurationDetails then "directAnalysisConfigurationDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ConfigurationDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ConfigurationDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ConfigurationDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ConfigurationDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ConfigurationDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Details about the configured audience model association.
  class ConfiguredAudienceModelAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier of the configured audience model association.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model
    # association.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model that
    # was used for this configured audience model association.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", required: true

    # **Required.**
    # A unique identifier for the membership that contains this configured
    # audience model association.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the membership that contains this
    # configured audience model association.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # A unique identifier of the collaboration that contains this configured
    # audience model association.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collaboration that contains this
    # configured audience model association.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The name of the configured audience model association.
    member name : ::String, "name", required: true

    # **Required.**
    # When `TRUE`, indicates that the resource policy for the configured
    # audience model resource being associated is configured for Clean Rooms
    # to manage permissions related to the given collaboration. When
    # `FALSE`, indicates that the configured audience model resource owner
    # will manage permissions related to the given collaboration.
    member manage_resource_policies : ::Bool, "manageResourcePolicies", required: true

    # **Required.**
    # The time at which the configured audience model association was
    # created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which the configured audience model
    # association was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the configured audience model association.
    member description : ::String, "description"

    define_shape_methods
  end

  # A summary of the configured audience model association.
  class ConfiguredAudienceModelAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier of the membership that contains the configured
    # audience model association.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the membership that contains the
    # configured audience model association.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collaboration that contains the
    # configured audience model association.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # A unique identifier of the collaboration that configured audience
    # model is associated with.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The time at which the configured audience model association was
    # created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which the configured audience model
    # association was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A unique identifier of the configured audience model association.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model
    # association.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the configured audience model association.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model that
    # was used for this configured audience model association.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", required: true

    # The description of the configured audience model association.
    member description : ::String, "description"

    define_shape_methods
  end

  # A table that has been configured for use in a collaboration.
  class ConfiguredTable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID for the configured table.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique ARN for the configured table.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A name for the configured table.
    member name : ::String, "name", required: true

    # **Required.**
    # The table that this configured table represents.
    member table_reference : AWS::CleanRooms::TableReference::Type, "tableReference", converter: AWS::CleanRooms::TableReference, required: true

    # **Required.**
    # The time the configured table was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the configured table was last updated
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The types of analysis rules associated with this configured table.
    # Currently, only one analysis rule may be associated with a configured
    # table.
    member analysis_rule_types : ::Array((AWS::CleanRooms::ConfiguredTableAnalysisRuleType | ::String)), "analysisRuleTypes", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::ConfiguredTableAnalysisRuleType), required: true

    # **Required.**
    # The analysis method for the configured table.
    #
    # `DIRECT_QUERY` allows SQL queries to be run directly on this table.
    #
    # `DIRECT_JOB` allows PySpark jobs to be run directly on this table.
    #
    # `MULTIPLE` allows both SQL queries and PySpark jobs to be run directly
    # on this table.
    member analysis_method : (AWS::CleanRooms::AnalysisMethod | ::String), "analysisMethod", converter: AWS::CleanRooms::Converters::AnalysisMethod, required: true

    # **Required.**
    # The columns within the underlying Glue table that can be used within
    # collaborations.
    member allowed_columns : ::Array(::String), "allowedColumns", required: true

    # A description for the configured table.
    member description : ::String, "description"

    # Type of the Configured Table DataSource, example: Glue, Snowflake,
    # Athena, Databricks
    member table_type : (AWS::CleanRooms::TableReferenceType | ::String), "tableType", converter: AWS::CleanRooms::Converters::TableReferenceType

    # The selected analysis methods for the configured table.
    member selected_analysis_methods : ::Array((AWS::CleanRooms::SelectedAnalysisMethod | ::String)), "selectedAnalysisMethods", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::SelectedAnalysisMethod)

    define_shape_methods
  end

  # A configured table analysis rule, which limits how data for this table
  # can be used.
  class ConfiguredTableAnalysisRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID for the configured table.
    member configured_table_id : ::String, "configuredTableId", required: true

    # **Required.**
    # The unique ARN for the configured table.
    member configured_table_arn : ::String, "configuredTableArn", required: true

    # **Required.**
    # The policy that controls SQL query rules.
    member policy : AWS::CleanRooms::ConfiguredTableAnalysisRulePolicy::Type, "policy", converter: AWS::CleanRooms::ConfiguredTableAnalysisRulePolicy, required: true

    # **Required.**
    # The type of configured table analysis rule.
    member type_ : (AWS::CleanRooms::ConfiguredTableAnalysisRuleType | ::String), "type", converter: AWS::CleanRooms::Converters::ConfiguredTableAnalysisRuleType, required: true

    # **Required.**
    # The time the configured table analysis rule was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the configured table analysis rule was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Controls on the query specifications that can be run on a configured
  # table.
  module ConfiguredTableAnalysisRulePolicy
    module Readers
      define_variant_readers(
        {as_v1, Variants::V1, AWS::CleanRooms::ConfiguredTableAnalysisRulePolicyV1::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Controls on the query specifications that can be run on a configured
      # table.
      class V1
        getter value : AWS::CleanRooms::ConfiguredTableAnalysisRulePolicyV1::Type

        def initialize(@value : AWS::CleanRooms::ConfiguredTableAnalysisRulePolicyV1::Type)
        end

        include Readers
        override_variant_reader(as_v1, AWS::CleanRooms::ConfiguredTableAnalysisRulePolicyV1::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ConfiguredTableAnalysisRulePolicyV1.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::CleanRooms::ConfiguredTableAnalysisRulePolicyV1.to_json(value, json)
        end
      end
    end

    alias Type = Variants::V1 | Unknown

    define_variant_factories(
      {v1, V1, AWS::CleanRooms::ConfiguredTableAnalysisRulePolicyV1::Type},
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
                 when "v1" then Variants::V1.new(pull)
                 else           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConfiguredTableAnalysisRulePolicy",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConfiguredTableAnalysisRulePolicy",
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
              in Variants::V1 then "v1"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ConfiguredTableAnalysisRulePolicy::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ConfiguredTableAnalysisRulePolicy.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ConfiguredTableAnalysisRulePolicy.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ConfiguredTableAnalysisRulePolicy.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ConfiguredTableAnalysisRulePolicy.to_json(__v, json) } }
        end
      end
    end
  end

  # Controls on the query specifications that can be run on a configured
  # table.
  module ConfiguredTableAnalysisRulePolicyV1
    module Readers
      define_variant_readers(
        {as_list, Variants::List, AWS::CleanRooms::AnalysisRuleList},
        {as_aggregation, Variants::Aggregation, AWS::CleanRooms::AnalysisRuleAggregation},
        {as_custom, Variants::Custom, AWS::CleanRooms::AnalysisRuleCustom},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Analysis rule type that enables only list queries on a configured
      # table.
      class List
        getter value : AWS::CleanRooms::AnalysisRuleList

        def initialize(@value : AWS::CleanRooms::AnalysisRuleList)
        end

        include Readers
        override_variant_reader(as_list, AWS::CleanRooms::AnalysisRuleList)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AnalysisRuleList.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Analysis rule type that enables only aggregation queries on a
      # configured table.
      class Aggregation
        getter value : AWS::CleanRooms::AnalysisRuleAggregation

        def initialize(@value : AWS::CleanRooms::AnalysisRuleAggregation)
        end

        include Readers
        override_variant_reader(as_aggregation, AWS::CleanRooms::AnalysisRuleAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AnalysisRuleAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Custom
        getter value : AWS::CleanRooms::AnalysisRuleCustom

        def initialize(@value : AWS::CleanRooms::AnalysisRuleCustom)
        end

        include Readers
        override_variant_reader(as_custom, AWS::CleanRooms::AnalysisRuleCustom)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AnalysisRuleCustom.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::List | Variants::Aggregation | Variants::Custom | Unknown

    define_variant_factories(
      {list, List, AWS::CleanRooms::AnalysisRuleList},
      {aggregation, Aggregation, AWS::CleanRooms::AnalysisRuleAggregation},
      {custom, Custom, AWS::CleanRooms::AnalysisRuleCustom},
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
                 when "list"        then Variants::List.new(pull)
                 when "aggregation" then Variants::Aggregation.new(pull)
                 when "custom"      then Variants::Custom.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConfiguredTableAnalysisRulePolicyV1",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConfiguredTableAnalysisRulePolicyV1",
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
              in Variants::List        then "list"
              in Variants::Aggregation then "aggregation"
              in Variants::Custom      then "custom"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ConfiguredTableAnalysisRulePolicyV1::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ConfiguredTableAnalysisRulePolicyV1.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ConfiguredTableAnalysisRulePolicyV1.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ConfiguredTableAnalysisRulePolicyV1.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ConfiguredTableAnalysisRulePolicyV1.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ConfiguredTableAnalysisRuleType, ConfiguredTableAnalysisRuleType,
    {Aggregation, "AGGREGATION", ""},
    {List, "LIST", ""},
    {Custom, "CUSTOM", ""},
  )

  # A configured table association links a configured table to a
  # collaboration.
  class ConfiguredTableAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ARN for the configured table association.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique ID for the configured table association.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique ID for the configured table that the association refers to.
    member configured_table_id : ::String, "configuredTableId", required: true

    # **Required.**
    # The unique ARN for the configured table that the association refers
    # to.
    member configured_table_arn : ::String, "configuredTableArn", required: true

    # **Required.**
    # The unique ID for the membership this configured table association
    # belongs to.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The unique ARN for the membership this configured table association
    # belongs to.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The service will assume this role to access catalog metadata and query
    # the table.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The name of the configured table association, in lowercase. The table
    # is identified by this name when running protected queries against the
    # underlying data.
    member name : ::String, "name", required: true

    # **Required.**
    # The time the configured table association was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the configured table association was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A description of the configured table association.
    member description : ::String, "description"

    # The analysis rule types for the configured table association.
    member analysis_rule_types : ::Array((AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleType | ::String)), "analysisRuleTypes", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::ConfiguredTableAssociationAnalysisRuleType)

    # The child resources that depend on this configured table association.
    member child_resources : ::Array(AWS::CleanRooms::ChildResource), "childResources"

    define_shape_methods
  end

  # An analysis rule for a configured table association. This analysis rule
  # specifies how data from the table can be used within its associated
  # collaboration. In the console, the
  # `ConfiguredTableAssociationAnalysisRule` is referred to as the
  # *collaboration analysis rule*.
  class ConfiguredTableAssociationAnalysisRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The membership identifier for the configured table association
    # analysis rule.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The unique identifier for the configured table association.
    member configured_table_association_id : ::String, "configuredTableAssociationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured table association.
    member configured_table_association_arn : ::String, "configuredTableAssociationArn", required: true

    # **Required.**
    # The policy of the configured table association analysis rule.
    member policy : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicy::Type, "policy", converter: AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicy, required: true

    # **Required.**
    # The type of the configured table association analysis rule.
    member type_ : (AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleType | ::String), "type", converter: AWS::CleanRooms::Converters::ConfiguredTableAssociationAnalysisRuleType, required: true

    # **Required.**
    # The creation time of the configured table association analysis rule.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The update time of the configured table association analysis rule.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The configured table association analysis rule applied to a configured
  # table with the aggregation analysis rule.
  class ConfiguredTableAssociationAnalysisRuleAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of collaboration members who are allowed to receive results
    # of queries run with this configured table.
    member allowed_result_receivers : ::Array(::String), "allowedResultReceivers"

    # The list of resources or wildcards (ARNs) that are allowed to perform
    # additional analysis on query output.
    #
    # The `allowedAdditionalAnalyses` parameter is currently supported for
    # the list analysis rule (`AnalysisRuleList`) and the custom analysis
    # rule (`AnalysisRuleCustom`).
    member allowed_additional_analyses : ::Array(::String), "allowedAdditionalAnalyses"

    define_shape_methods
  end

  # The configured table association analysis rule applied to a configured
  # table with the custom analysis rule.
  class ConfiguredTableAssociationAnalysisRuleCustom
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of collaboration members who are allowed to receive results
    # of queries run with this configured table.
    member allowed_result_receivers : ::Array(::String), "allowedResultReceivers"

    # The list of resources or wildcards (ARNs) that are allowed to perform
    # additional analysis on query output.
    member allowed_additional_analyses : ::Array(::String), "allowedAdditionalAnalyses"

    define_shape_methods
  end

  # The configured table association analysis rule applied to a configured
  # table with the list analysis rule.
  class ConfiguredTableAssociationAnalysisRuleList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of collaboration members who are allowed to receive results
    # of queries run with this configured table.
    member allowed_result_receivers : ::Array(::String), "allowedResultReceivers"

    # The list of resources or wildcards (ARNs) that are allowed to perform
    # additional analysis on query output.
    member allowed_additional_analyses : ::Array(::String), "allowedAdditionalAnalyses"

    define_shape_methods
  end

  # Controls on the query specifications that can be run on an associated
  # configured table.
  module ConfiguredTableAssociationAnalysisRulePolicy
    module Readers
      define_variant_readers(
        {as_v1, Variants::V1, AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicyV1::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The policy for the configured table association analysis rule.
      class V1
        getter value : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicyV1::Type

        def initialize(@value : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicyV1::Type)
        end

        include Readers
        override_variant_reader(as_v1, AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicyV1::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicyV1.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicyV1.to_json(value, json)
        end
      end
    end

    alias Type = Variants::V1 | Unknown

    define_variant_factories(
      {v1, V1, AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicyV1::Type},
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
                 when "v1" then Variants::V1.new(pull)
                 else           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConfiguredTableAssociationAnalysisRulePolicy",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConfiguredTableAssociationAnalysisRulePolicy",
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
              in Variants::V1 then "v1"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ConfiguredTableAssociationAnalysisRulePolicy::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicy.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicy.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicy.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicy.to_json(__v, json) } }
        end
      end
    end
  end

  # Controls on the query specifications that can be run on an associated
  # configured table.
  module ConfiguredTableAssociationAnalysisRulePolicyV1
    module Readers
      define_variant_readers(
        {as_list, Variants::List, AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleList},
        {as_aggregation, Variants::Aggregation, AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleAggregation},
        {as_custom, Variants::Custom, AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleCustom},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Analysis rule type that enables only list queries on a configured
      # table.
      class List
        getter value : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleList

        def initialize(@value : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleList)
        end

        include Readers
        override_variant_reader(as_list, AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleList)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleList.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Analysis rule type that enables only aggregation queries on a
      # configured table.
      class Aggregation
        getter value : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleAggregation

        def initialize(@value : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleAggregation)
        end

        include Readers
        override_variant_reader(as_aggregation, AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Analysis rule type that enables the table owner to approve custom SQL
      # queries on their configured tables. It supports differential privacy.
      class Custom
        getter value : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleCustom

        def initialize(@value : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleCustom)
        end

        include Readers
        override_variant_reader(as_custom, AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleCustom)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleCustom.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::List | Variants::Aggregation | Variants::Custom | Unknown

    define_variant_factories(
      {list, List, AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleList},
      {aggregation, Aggregation, AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleAggregation},
      {custom, Custom, AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleCustom},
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
                 when "list"        then Variants::List.new(pull)
                 when "aggregation" then Variants::Aggregation.new(pull)
                 when "custom"      then Variants::Custom.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConfiguredTableAssociationAnalysisRulePolicyV1",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConfiguredTableAssociationAnalysisRulePolicyV1",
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
              in Variants::List        then "list"
              in Variants::Aggregation then "aggregation"
              in Variants::Custom      then "custom"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ConfiguredTableAssociationAnalysisRulePolicyV1::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicyV1.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicyV1.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicyV1.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicyV1.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleType, ConfiguredTableAssociationAnalysisRuleType,
    {Aggregation, "AGGREGATION", ""},
    {List, "LIST", ""},
    {Custom, "CUSTOM", ""},
  )

  # Contains the schema type properties for a configured table association.
  class ConfiguredTableAssociationSchemaTypeProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the configured table association.
    member configured_table_association_id : ::String, "configuredTableAssociationId", required: true

    define_shape_methods
  end

  # The configured table association summary for the objects listed by the
  # request.
  class ConfiguredTableAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique configured table ID that this configured table association
    # refers to.
    member configured_table_id : ::String, "configuredTableId", required: true

    # **Required.**
    # The unique ID for the membership that the configured table association
    # belongs to.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The unique ARN for the membership that the configured table
    # association belongs to.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The name of the configured table association. The table is identified
    # by this name when running Protected Queries against the underlying
    # data.
    member name : ::String, "name", required: true

    # **Required.**
    # The time the configured table association was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the configured table association was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unique ID for the configured table association.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique ARN for the configured table association.
    member arn : ::String, "arn", required: true

    # The analysis rule types that are associated with the configured table
    # associations in this summary.
    member analysis_rule_types : ::Array((AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleType | ::String)), "analysisRuleTypes", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::ConfiguredTableAssociationAnalysisRuleType)

    define_shape_methods
  end

  # The configured table summary for the objects listed by the request.
  class ConfiguredTableSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the configured table.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique ARN of the configured table.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the configured table.
    member name : ::String, "name", required: true

    # **Required.**
    # The time the configured table was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the configured table was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The types of analysis rules associated with this configured table.
    member analysis_rule_types : ::Array((AWS::CleanRooms::ConfiguredTableAnalysisRuleType | ::String)), "analysisRuleTypes", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::ConfiguredTableAnalysisRuleType), required: true

    # **Required.**
    # The analysis method for the configured tables.
    #
    # `DIRECT_QUERY` allows SQL queries to be run directly on this table.
    #
    # `DIRECT_JOB` allows PySpark jobs to be run directly on this table.
    #
    # `MULTIPLE` allows both SQL queries and PySpark jobs to be run directly
    # on this table.
    member analysis_method : (AWS::CleanRooms::AnalysisMethod | ::String), "analysisMethod", converter: AWS::CleanRooms::Converters::AnalysisMethod, required: true

    # Type of the Configured Table DataSource, example: Glue, Snowflake,
    # Athena, Databricks
    member table_type : (AWS::CleanRooms::TableReferenceType | ::String), "tableType", converter: AWS::CleanRooms::Converters::TableReferenceType

    # The selected analysis methods for the configured table summary.
    member selected_analysis_methods : ::Array((AWS::CleanRooms::SelectedAnalysisMethod | ::String)), "selectedAnalysisMethods", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::SelectedAnalysisMethod)

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The ID of the conflicting resource.
    member resource_id : ::String, "resourceId"

    # The type of the conflicting resource.
    member resource_type : (AWS::CleanRooms::ResourceType | ::String), "resourceType", converter: AWS::CleanRooms::Converters::ResourceType

    # A reason code for the exception.
    member reason : (AWS::CleanRooms::ConflictExceptionReason | ::String), "reason", converter: AWS::CleanRooms::Converters::ConflictExceptionReason

    define_shape_methods
  end

  # Updating or deleting a resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ConflictExceptionReason, ConflictExceptionReason,
    {AlreadyExists, "ALREADY_EXISTS", ""},
    {SubresourcesExist, "SUBRESOURCES_EXIST", ""},
    {InvalidState, "INVALID_STATE", ""},
  )

  # Controls on the analysis specifications that can be run on a configured
  # table.
  module ConsolidatedPolicy
    module Readers
      define_variant_readers(
        {as_v1, Variants::V1, AWS::CleanRooms::ConsolidatedPolicyV1::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The consolidated policy version 1.
      class V1
        getter value : AWS::CleanRooms::ConsolidatedPolicyV1::Type

        def initialize(@value : AWS::CleanRooms::ConsolidatedPolicyV1::Type)
        end

        include Readers
        override_variant_reader(as_v1, AWS::CleanRooms::ConsolidatedPolicyV1::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ConsolidatedPolicyV1.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::CleanRooms::ConsolidatedPolicyV1.to_json(value, json)
        end
      end
    end

    alias Type = Variants::V1 | Unknown

    define_variant_factories(
      {v1, V1, AWS::CleanRooms::ConsolidatedPolicyV1::Type},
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
                 when "v1" then Variants::V1.new(pull)
                 else           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConsolidatedPolicy",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConsolidatedPolicy",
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
              in Variants::V1 then "v1"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ConsolidatedPolicy::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ConsolidatedPolicy.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ConsolidatedPolicy.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ConsolidatedPolicy.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ConsolidatedPolicy.to_json(__v, json) } }
        end
      end
    end
  end

  # Controls on the analysis specifications that can be run on a configured
  # table.
  class ConsolidatedPolicyAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Aggregate columns in consolidated policy aggregation.
    member aggregate_columns : ::Array(AWS::CleanRooms::AggregateColumn), "aggregateColumns", required: true

    # **Required.**
    # The columns to join on.
    member join_columns : ::Array(::String), "joinColumns", required: true

    # **Required.**
    # The dimension columns of the consolidated policy aggregation.
    member dimension_columns : ::Array(::String), "dimensionColumns", required: true

    # **Required.**
    # The scalar functions.
    member scalar_functions : ::Array((AWS::CleanRooms::ScalarFunctions | ::String)), "scalarFunctions", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::ScalarFunctions), required: true

    # **Required.**
    # The output constraints of the consolidated policy aggregation.
    member output_constraints : ::Array(AWS::CleanRooms::AggregationConstraint), "outputConstraints", required: true

    # Join required
    member join_required : (AWS::CleanRooms::JoinRequiredOption | ::String), "joinRequired", converter: AWS::CleanRooms::Converters::JoinRequiredOption

    # The allowed join operators.
    member allowed_join_operators : ::Array((AWS::CleanRooms::JoinOperator | ::String)), "allowedJoinOperators", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::JoinOperator)

    # Additional analyses for the consolidated policy aggregation.
    member additional_analyses : (AWS::CleanRooms::AdditionalAnalyses | ::String), "additionalAnalyses", converter: AWS::CleanRooms::Converters::AdditionalAnalyses

    # The allowed result receivers.
    member allowed_result_receivers : ::Array(::String), "allowedResultReceivers"

    # The additional analyses allowed by the consolidated policy
    # aggregation.
    member allowed_additional_analyses : ::Array(::String), "allowedAdditionalAnalyses"

    define_shape_methods
  end

  # Controls on the analysis specifications that can be run on a configured
  # table.
  class ConsolidatedPolicyCustom
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The allowed analyses.
    member allowed_analyses : ::Array(::String), "allowedAnalyses", required: true

    # The allowed analysis providers.
    member allowed_analysis_providers : ::Array(::String), "allowedAnalysisProviders"

    # Additional analyses for the consolidated policy.
    member additional_analyses : (AWS::CleanRooms::AdditionalAnalyses | ::String), "additionalAnalyses", converter: AWS::CleanRooms::Converters::AdditionalAnalyses

    # Disallowed output columns
    member disallowed_output_columns : ::Array(::String), "disallowedOutputColumns"

    member differential_privacy : AWS::CleanRooms::DifferentialPrivacyConfiguration, "differentialPrivacy"

    # The aggregation thresholds for the consolidated policy.
    member aggregation_thresholds : ::Array(AWS::CleanRooms::AggregationThreshold), "aggregationThresholds"

    # The comparison controls for the consolidated policy.
    member comparison_controls : AWS::CleanRooms::ComparisonControls, "comparisonControls"

    # The allowed result receivers.
    member allowed_result_receivers : ::Array(::String), "allowedResultReceivers"

    # The additional analyses allowed by the consolidated policy.
    member allowed_additional_analyses : ::Array(::String), "allowedAdditionalAnalyses"

    define_shape_methods
  end

  # Controls on the analysis specifications that can be run on a configured
  # table.
  class ConsolidatedPolicyList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The columns to join on.
    member join_columns : ::Array(::String), "joinColumns", required: true

    # **Required.**
    # The columns in the consolidated policy list.
    member list_columns : ::Array(::String), "listColumns", required: true

    # The allowed join operators in the consolidated policy list.
    member allowed_join_operators : ::Array((AWS::CleanRooms::JoinOperator | ::String)), "allowedJoinOperators", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::JoinOperator)

    # Additional analyses for the consolidated policy list.
    member additional_analyses : (AWS::CleanRooms::AdditionalAnalyses | ::String), "additionalAnalyses", converter: AWS::CleanRooms::Converters::AdditionalAnalyses

    # The allowed result receivers.
    member allowed_result_receivers : ::Array(::String), "allowedResultReceivers"

    # The additional analyses allowed by the consolidated policy list.
    member allowed_additional_analyses : ::Array(::String), "allowedAdditionalAnalyses"

    define_shape_methods
  end

  # Controls on the analysis specifications that can be run on a configured
  # table.
  module ConsolidatedPolicyV1
    module Readers
      define_variant_readers(
        {as_list, Variants::List, AWS::CleanRooms::ConsolidatedPolicyList},
        {as_aggregation, Variants::Aggregation, AWS::CleanRooms::ConsolidatedPolicyAggregation},
        {as_custom, Variants::Custom, AWS::CleanRooms::ConsolidatedPolicyCustom},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The list of consolidated policies.
      class List
        getter value : AWS::CleanRooms::ConsolidatedPolicyList

        def initialize(@value : AWS::CleanRooms::ConsolidatedPolicyList)
        end

        include Readers
        override_variant_reader(as_list, AWS::CleanRooms::ConsolidatedPolicyList)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ConsolidatedPolicyList.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The aggregation setting for the consolidated policy.
      class Aggregation
        getter value : AWS::CleanRooms::ConsolidatedPolicyAggregation

        def initialize(@value : AWS::CleanRooms::ConsolidatedPolicyAggregation)
        end

        include Readers
        override_variant_reader(as_aggregation, AWS::CleanRooms::ConsolidatedPolicyAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ConsolidatedPolicyAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Custom policy
      class Custom
        getter value : AWS::CleanRooms::ConsolidatedPolicyCustom

        def initialize(@value : AWS::CleanRooms::ConsolidatedPolicyCustom)
        end

        include Readers
        override_variant_reader(as_custom, AWS::CleanRooms::ConsolidatedPolicyCustom)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ConsolidatedPolicyCustom.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::List | Variants::Aggregation | Variants::Custom | Unknown

    define_variant_factories(
      {list, List, AWS::CleanRooms::ConsolidatedPolicyList},
      {aggregation, Aggregation, AWS::CleanRooms::ConsolidatedPolicyAggregation},
      {custom, Custom, AWS::CleanRooms::ConsolidatedPolicyCustom},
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
                 when "list"        then Variants::List.new(pull)
                 when "aggregation" then Variants::Aggregation.new(pull)
                 when "custom"      then Variants::Custom.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConsolidatedPolicyV1",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConsolidatedPolicyV1",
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
              in Variants::List        then "list"
              in Variants::Aggregation then "aggregation"
              in Variants::Custom      then "custom"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ConsolidatedPolicyV1::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ConsolidatedPolicyV1.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ConsolidatedPolicyV1.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ConsolidatedPolicyV1.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ConsolidatedPolicyV1.to_json(__v, json) } }
        end
      end
    end
  end

  class CreateAnalysisTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for a membership resource.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The name of the analysis template.
    member name : ::String, "name", required: true

    # **Required.**
    # The format of the analysis template.
    member format : (AWS::CleanRooms::AnalysisFormat | ::String), "format", converter: AWS::CleanRooms::Converters::AnalysisFormat, required: true

    # **Required.**
    # The information in the analysis template.
    member source : AWS::CleanRooms::AnalysisSource::Type, "source", converter: AWS::CleanRooms::AnalysisSource, required: true

    # The description of the analysis template.
    member description : ::String, "description"

    # An optional label that you can assign to a resource when you create
    # it. Each tag consists of a key and an optional value, both of which
    # you define. When you use tagging, you can also use tag-based access
    # control in IAM policies to control access to this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The parameters of the analysis template.
    member analysis_parameters : ::Array(AWS::CleanRooms::AnalysisParameter), "analysisParameters"

    member schema : AWS::CleanRooms::AnalysisSchema, "schema"

    # The configuration that specifies the level of detail in error messages
    # returned by analyses using this template. When set to `DETAILED`,
    # error messages include more information to help troubleshoot issues
    # with PySpark jobs. Detailed error messages may expose underlying data,
    # including sensitive information. Recommended for faster
    # troubleshooting in development and testing environments.
    member error_message_configuration : AWS::CleanRooms::ErrorMessageConfiguration, "errorMessageConfiguration"

    # The parameters for generating synthetic data when running the analysis
    # template.
    member synthetic_data_parameters : AWS::CleanRooms::SyntheticDataParameters::Type, "syntheticDataParameters", converter: AWS::CleanRooms::SyntheticDataParameters

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " membership_identifier="
      @membership_identifier.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", format="
      @format.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", analysis_parameters="
      io << "[REDACTED]"
      io << ", schema="
      @schema.inspect(io)
      io << ", error_message_configuration="
      @error_message_configuration.inspect(io)
      io << ", synthetic_data_parameters="
      @synthetic_data_parameters.inspect(io)
      io << ">"
    end
  end

  class CreateAnalysisTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The analysis template.
    member analysis_template : AWS::CleanRooms::AnalysisTemplate, "analysisTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " analysis_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateCollaborationChangeRequestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the collaboration that the change request is made
    # against.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # The list of changes to apply to the collaboration. Each change
    # specifies the type of modification and the details of what should be
    # changed.
    member changes : ::Array(AWS::CleanRooms::ChangeInput), "changes", required: true

    define_shape_methods
  end

  class CreateCollaborationChangeRequestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member collaboration_change_request : AWS::CleanRooms::CollaborationChangeRequest, "collaborationChangeRequest", required: true

    define_shape_methods
  end

  class CreateCollaborationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of initial members, not including the creator. This list is
    # immutable.
    member members : ::Array(AWS::CleanRooms::MemberSpecification), "members", required: true

    # **Required.**
    # The display name for a collaboration.
    member name : ::String, "name", required: true

    # **Required.**
    # The abilities granted to the collaboration creator.
    member creator_member_abilities : ::Array((AWS::CleanRooms::MemberAbility | ::String)), "creatorMemberAbilities", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::MemberAbility), required: true

    # **Required.**
    # The display name of the collaboration creator.
    member creator_display_name : ::String, "creatorDisplayName", required: true

    # **Required.**
    # An indicator as to whether query logging has been enabled or disabled
    # for the collaboration.
    #
    # When `ENABLED`, Clean Rooms logs details about queries run within this
    # collaboration and those logs can be viewed in Amazon CloudWatch Logs.
    # The default value is `DISABLED`.
    member query_log_status : (AWS::CleanRooms::CollaborationQueryLogStatus | ::String), "queryLogStatus", converter: AWS::CleanRooms::Converters::CollaborationQueryLogStatus, required: true

    # A description of the collaboration provided by the collaboration
    # owner.
    member description : ::String, "description"

    # The ML abilities granted to the collaboration creator.
    member creator_ml_member_abilities : AWS::CleanRooms::MLMemberAbilities, "creatorMLMemberAbilities"

    # The settings for client-side encryption with Cryptographic Computing
    # for Clean Rooms.
    member data_encryption_metadata : AWS::CleanRooms::DataEncryptionMetadata, "dataEncryptionMetadata"

    # Specifies whether job logs are enabled for this collaboration.
    #
    # When `ENABLED`, Clean Rooms logs details about jobs run within this
    # collaboration; those logs can be viewed in Amazon CloudWatch Logs. The
    # default value is `DISABLED`.
    member job_log_status : (AWS::CleanRooms::CollaborationJobLogStatus | ::String), "jobLogStatus", converter: AWS::CleanRooms::Converters::CollaborationJobLogStatus

    # An optional label that you can assign to a resource when you create
    # it. Each tag consists of a key and an optional value, both of which
    # you define. When you use tagging, you can also use tag-based access
    # control in IAM policies to control access to this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The collaboration creator's payment responsibilities set by the
    # collaboration creator.
    #
    # If the collaboration creator hasn't specified anyone as the member
    # paying for query compute costs, then the member who can query is the
    # default payer.
    member creator_payment_configuration : AWS::CleanRooms::PaymentConfiguration, "creatorPaymentConfiguration"

    # The analytics engine.
    #
    # **Note:**
    #
    # After July 16, 2025, the `CLEAN_ROOMS_SQL` parameter will no longer be
    # available.
    member analytics_engine : (AWS::CleanRooms::AnalyticsEngine | ::String), "analyticsEngine", converter: AWS::CleanRooms::Converters::AnalyticsEngine

    # The types of change requests that are automatically approved for this
    # collaboration.
    member auto_approved_change_request_types : ::Array((AWS::CleanRooms::AutoApprovedChangeType | ::String)), "autoApprovedChangeRequestTypes", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::AutoApprovedChangeType)

    # The Amazon Web Services Regions where collaboration query results can
    # be stored. When specified, results can only be written to these
    # Regions. This parameter enables you to meet your compliance and data
    # governance requirements, and implement regional data governance
    # policies.
    member allowed_result_regions : ::Array((AWS::CleanRooms::SupportedS3Region | ::String)), "allowedResultRegions", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::SupportedS3Region)

    # An indicator as to whether metrics have been enabled or disabled for
    # the collaboration.
    #
    # When `true`, collaboration members can opt in to Amazon CloudWatch
    # metrics for their membership queries. The default value is `false`.
    member is_metrics_enabled : ::Bool, "isMetricsEnabled"

    define_shape_methods
  end

  class CreateCollaborationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The collaboration.
    member collaboration : AWS::CleanRooms::Collaboration, "collaboration", required: true

    define_shape_methods
  end

  class CreateConfiguredAudienceModelAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for one of your memberships for a collaboration.
    # The configured audience model is associated to the collaboration that
    # this membership belongs to. Accepts a membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # A unique identifier for the configured audience model that you want to
    # associate.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", required: true

    # **Required.**
    # The name of the configured audience model association.
    member configured_audience_model_association_name : ::String, "configuredAudienceModelAssociationName", required: true

    # **Required.**
    # When `TRUE`, indicates that the resource policy for the configured
    # audience model resource being associated is configured for Clean Rooms
    # to manage permissions related to the given collaboration. When
    # `FALSE`, indicates that the configured audience model resource owner
    # will manage permissions related to the given collaboration.
    #
    # Setting this to `TRUE` requires you to have permissions to create,
    # update, and delete the resource policy for the `cleanrooms-ml`
    # resource when you call the DeleteConfiguredAudienceModelAssociation
    # resource. In addition, if you are the collaboration creator and
    # specify `TRUE`, you must have the same permissions when you call the
    # DeleteMember and DeleteCollaboration APIs.
    member manage_resource_policies : ::Bool, "manageResourcePolicies", required: true

    # An optional label that you can assign to a resource when you create
    # it. Each tag consists of a key and an optional value, both of which
    # you define. When you use tagging, you can also use tag-based access
    # control in IAM policies to control access to this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # A description of the configured audience model association.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateConfiguredAudienceModelAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the configured audience model association.
    member configured_audience_model_association : AWS::CleanRooms::ConfiguredAudienceModelAssociation, "configuredAudienceModelAssociation", required: true

    define_shape_methods
  end

  class CreateConfiguredTableAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the configured table to create the analysis rule
    # for. Currently accepts the configured table ID.
    member configured_table_identifier : ::String, "configuredTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredTableIdentifier"}

    # **Required.**
    # The type of analysis rule.
    member analysis_rule_type : (AWS::CleanRooms::ConfiguredTableAnalysisRuleType | ::String), "analysisRuleType", converter: AWS::CleanRooms::Converters::ConfiguredTableAnalysisRuleType, required: true

    # **Required.**
    # The analysis rule policy that was created for the configured table.
    member analysis_rule_policy : AWS::CleanRooms::ConfiguredTableAnalysisRulePolicy::Type, "analysisRulePolicy", converter: AWS::CleanRooms::ConfiguredTableAnalysisRulePolicy, required: true

    define_shape_methods
  end

  class CreateConfiguredTableAnalysisRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The analysis rule that was created for the configured table.
    member analysis_rule : AWS::CleanRooms::ConfiguredTableAnalysisRule, "analysisRule", required: true

    define_shape_methods
  end

  class CreateConfiguredTableAssociationAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the membership that the configured table
    # association belongs to. Currently accepts the membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The unique ID for the configured table association. Currently accepts
    # the configured table association ID.
    member configured_table_association_identifier : ::String, "configuredTableAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredTableAssociationIdentifier"}

    # **Required.**
    # The type of analysis rule.
    member analysis_rule_type : (AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleType | ::String), "analysisRuleType", converter: AWS::CleanRooms::Converters::ConfiguredTableAssociationAnalysisRuleType, required: true

    # **Required.**
    # The analysis rule policy that was created for the configured table
    # association.
    member analysis_rule_policy : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicy::Type, "analysisRulePolicy", converter: AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicy, required: true

    define_shape_methods
  end

  class CreateConfiguredTableAssociationAnalysisRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The analysis rule for the conﬁgured table association. In the
    # console, the `ConfiguredTableAssociationAnalysisRule` is referred to
    # as the *collaboration analysis rule*.
    member analysis_rule : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRule, "analysisRule", required: true

    define_shape_methods
  end

  class CreateConfiguredTableAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configured table association. This name is used to
    # query the underlying configured table.
    member name : ::String, "name", required: true

    # **Required.**
    # A unique identifier for one of your memberships for a collaboration.
    # The configured table is associated to the collaboration that this
    # membership belongs to. Currently accepts a membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # A unique identifier for the configured table to be associated to.
    # Currently accepts a configured table ID.
    member configured_table_identifier : ::String, "configuredTableIdentifier", required: true

    # **Required.**
    # The service will assume this role to access catalog metadata and query
    # the table.
    member role_arn : ::String, "roleArn", required: true

    # A description for the configured table association.
    member description : ::String, "description"

    # An optional label that you can assign to a resource when you create
    # it. Each tag consists of a key and an optional value, both of which
    # you define. When you use tagging, you can also use tag-based access
    # control in IAM policies to control access to this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateConfiguredTableAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configured table association.
    member configured_table_association : AWS::CleanRooms::ConfiguredTableAssociation, "configuredTableAssociation", required: true

    define_shape_methods
  end

  class CreateConfiguredTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configured table.
    member name : ::String, "name", required: true

    # **Required.**
    # A reference to the table being configured.
    member table_reference : AWS::CleanRooms::TableReference::Type, "tableReference", converter: AWS::CleanRooms::TableReference, required: true

    # **Required.**
    # The columns of the underlying table that can be used by collaborations
    # or analysis rules.
    member allowed_columns : ::Array(::String), "allowedColumns", required: true

    # **Required.**
    # The analysis method allowed for the configured tables.
    #
    # `DIRECT_QUERY` allows SQL queries to be run directly on this table.
    #
    # `DIRECT_JOB` allows PySpark jobs to be run directly on this table.
    #
    # `MULTIPLE` allows both SQL queries and PySpark jobs to be run directly
    # on this table.
    member analysis_method : (AWS::CleanRooms::AnalysisMethod | ::String), "analysisMethod", converter: AWS::CleanRooms::Converters::AnalysisMethod, required: true

    # A description for the configured table.
    member description : ::String, "description"

    # The analysis methods to enable for the configured table. When
    # configured, you must specify at least two analysis methods.
    member selected_analysis_methods : ::Array((AWS::CleanRooms::SelectedAnalysisMethod | ::String)), "selectedAnalysisMethods", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::SelectedAnalysisMethod)

    # An optional label that you can assign to a resource when you create
    # it. Each tag consists of a key and an optional value, both of which
    # you define. When you use tagging, you can also use tag-based access
    # control in IAM policies to control access to this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateConfiguredTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created configured table.
    member configured_table : AWS::CleanRooms::ConfiguredTable, "configuredTable", required: true

    define_shape_methods
  end

  class CreateIdMappingTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership that contains the ID mapping
    # table.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # A name for the ID mapping table.
    member name : ::String, "name", required: true

    # A description of the ID mapping table.
    member description : ::String, "description"

    # **Required.**
    # The input reference configuration needed to create the ID mapping
    # table.
    member input_reference_config : AWS::CleanRooms::IdMappingTableInputReferenceConfig, "inputReferenceConfig", required: true

    # An optional label that you can assign to a resource when you create
    # it. Each tag consists of a key and an optional value, both of which
    # you define. When you use tagging, you can also use tag-based access
    # control in IAM policies to control access to this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Resource Name (ARN) of the Amazon Web Services KMS key.
    # This value is used to encrypt the mapping table data that is stored by
    # Clean Rooms.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class CreateIdMappingTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID mapping table that was created.
    member id_mapping_table : AWS::CleanRooms::IdMappingTable, "idMappingTable", required: true

    define_shape_methods
  end

  class CreateIdNamespaceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership that contains the ID namespace
    # association.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The input reference configuration needed to create the ID namespace
    # association.
    member input_reference_config : AWS::CleanRooms::IdNamespaceAssociationInputReferenceConfig, "inputReferenceConfig", required: true

    # An optional label that you can assign to a resource when you create
    # it. Each tag consists of a key and an optional value, both of which
    # you define. When you use tagging, you can also use tag-based access
    # control in IAM policies to control access to this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # The name for the ID namespace association.
    member name : ::String, "name", required: true

    # The description of the ID namespace association.
    member description : ::String, "description"

    # The configuration settings for the ID mapping table.
    member id_mapping_config : AWS::CleanRooms::IdMappingConfig, "idMappingConfig"

    define_shape_methods
  end

  class CreateIdNamespaceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID namespace association that was created.
    member id_namespace_association : AWS::CleanRooms::IdNamespaceAssociation, "idNamespaceAssociation", required: true

    define_shape_methods
  end

  class CreateIntermediateTableAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership that contains the intermediate
    # table.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The unique identifier of the intermediate table for which to create
    # the analysis rule.
    member intermediate_table_identifier : ::String, "intermediateTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "intermediateTableIdentifier"}

    # **Required.**
    # The type of analysis rule to create. Currently, only `CUSTOM` is
    # supported.
    member analysis_rule_type : (AWS::CleanRooms::IntermediateTableAnalysisRuleType | ::String), "analysisRuleType", converter: AWS::CleanRooms::Converters::IntermediateTableAnalysisRuleType, required: true

    # **Required.**
    # The analysis rule policy to apply to the intermediate table.
    member analysis_rule_policy : AWS::CleanRooms::IntermediateTableAnalysisRulePolicy::Type, "analysisRulePolicy", converter: AWS::CleanRooms::IntermediateTableAnalysisRulePolicy, required: true

    define_shape_methods
  end

  class CreateIntermediateTableAnalysisRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The analysis rule that was created for the intermediate table.
    member analysis_rule : AWS::CleanRooms::IntermediateTableAnalysisRule, "analysisRule", required: true

    define_shape_methods
  end

  class CreateIntermediateTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership where the intermediate table
    # is created.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The display name for the intermediate table.
    member name : ::String, "name", required: true

    # A description of the intermediate table.
    member description : ::String, "description"

    # **Required.**
    # The configuration that defines the analysis used to populate the
    # intermediate table.
    member population_analysis_configuration : AWS::CleanRooms::PopulationAnalysisConfiguration::Type, "populationAnalysisConfiguration", converter: AWS::CleanRooms::PopulationAnalysisConfiguration, required: true

    # The Amazon Resource Name (ARN) of the customer-managed KMS key used to
    # encrypt the intermediate table data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The number of days to retain populated data versions.
    member retention_in_days : ::Int32, "retentionInDays"

    # An optional label that you can assign to a resource when you create
    # it. Each tag consists of a key and an optional value, both of which
    # you define. When you use tagging, you can also use tag-based access
    # control in IAM policies to control access to this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " membership_identifier="
      @membership_identifier.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", population_analysis_configuration="
      io << "[REDACTED]"
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", retention_in_days="
      @retention_in_days.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateIntermediateTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The intermediate table that was created.
    member intermediate_table : AWS::CleanRooms::IntermediateTable, "intermediateTable", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intermediate_table="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for the associated collaboration.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # **Required.**
    # An indicator as to whether query logging has been enabled or disabled
    # for the membership.
    #
    # When `ENABLED`, Clean Rooms logs details about queries run within this
    # collaboration and those logs can be viewed in Amazon CloudWatch Logs.
    # The default value is `DISABLED`.
    member query_log_status : (AWS::CleanRooms::MembershipQueryLogStatus | ::String), "queryLogStatus", converter: AWS::CleanRooms::Converters::MembershipQueryLogStatus, required: true

    # An indicator as to whether job logging has been enabled or disabled
    # for the collaboration.
    #
    # When `ENABLED`, Clean Rooms logs details about jobs run within this
    # collaboration and those logs can be viewed in Amazon CloudWatch Logs.
    # The default value is `DISABLED`.
    member job_log_status : (AWS::CleanRooms::MembershipJobLogStatus | ::String), "jobLogStatus", converter: AWS::CleanRooms::Converters::MembershipJobLogStatus

    # An optional label that you can assign to a resource when you create
    # it. Each tag consists of a key and an optional value, both of which
    # you define. When you use tagging, you can also use tag-based access
    # control in IAM policies to control access to this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The default protected query result configuration as specified by the
    # member who can receive results.
    member default_result_configuration : AWS::CleanRooms::MembershipProtectedQueryResultConfiguration, "defaultResultConfiguration"

    # The default job result configuration that determines how job results
    # are protected and managed within this membership. This configuration
    # applies to all jobs.
    member default_job_result_configuration : AWS::CleanRooms::MembershipProtectedJobResultConfiguration, "defaultJobResultConfiguration"

    # The payment responsibilities accepted by the collaboration member.
    #
    # Not required if the collaboration member has the member ability to run
    # queries.
    #
    # Required if the collaboration member doesn't have the member ability
    # to run queries but is configured as a payer by the collaboration
    # creator.
    member payment_configuration : AWS::CleanRooms::MembershipPaymentConfiguration, "paymentConfiguration"

    # An indicator as to whether Amazon CloudWatch metrics have been enabled
    # or disabled for the membership.
    #
    # Amazon CloudWatch metrics are only available when the collaboration
    # has metrics enabled. This option can be set by collaboration members
    # who have the ability to run queries (analysis runners) or by members
    # who are configured as payers.
    #
    # When `true`, metrics about query execution are collected in Amazon
    # CloudWatch. The default value is `false`.
    member is_metrics_enabled : ::Bool, "isMetricsEnabled"

    define_shape_methods
  end

  class CreateMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The membership that was created.
    member membership : AWS::CleanRooms::Membership, "membership", required: true

    define_shape_methods
  end

  class CreatePrivacyBudgetTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for one of your memberships for a collaboration.
    # The privacy budget template is created in the collaboration that this
    # membership belongs to. Accepts a membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # How often the privacy budget refreshes.
    #
    # **Important:**
    #
    # If you plan to regularly bring new data into the collaboration, you
    # can use `CALENDAR_MONTH` to automatically get a new privacy budget for
    # the collaboration every calendar month. Choosing this option allows
    # arbitrary amounts of information to be revealed about rows of the data
    # when repeatedly queries across refreshes. Avoid choosing this if the
    # same rows will be repeatedly queried between privacy budget refreshes.
    member auto_refresh : (AWS::CleanRooms::PrivacyBudgetTemplateAutoRefresh | ::String), "autoRefresh", converter: AWS::CleanRooms::Converters::PrivacyBudgetTemplateAutoRefresh

    # **Required.**
    # Specifies the type of the privacy budget template.
    member privacy_budget_type : (AWS::CleanRooms::PrivacyBudgetType | ::String), "privacyBudgetType", converter: AWS::CleanRooms::Converters::PrivacyBudgetType, required: true

    # **Required.**
    # Specifies your parameters for the privacy budget template.
    member parameters : AWS::CleanRooms::PrivacyBudgetTemplateParametersInput::Type, "parameters", converter: AWS::CleanRooms::PrivacyBudgetTemplateParametersInput, required: true

    # An optional label that you can assign to a resource when you create
    # it. Each tag consists of a key and an optional value, both of which
    # you define. When you use tagging, you can also use tag-based access
    # control in IAM policies to control access to this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreatePrivacyBudgetTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A summary of the elements in the privacy budget template.
    member privacy_budget_template : AWS::CleanRooms::PrivacyBudgetTemplate, "privacyBudgetTemplate", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::CustomMLMemberAbility, CustomMLMemberAbility,
    {CanReceiveModelOutput, "CAN_RECEIVE_MODEL_OUTPUT", ""},
    {CanReceiveInferenceOutput, "CAN_RECEIVE_INFERENCE_OUTPUT", ""},
  )

  # The settings for client-side encryption for cryptographic computing.
  class DataEncryptionMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether encrypted tables can contain cleartext data (`TRUE`)
    # or are to cryptographically process every column (`FALSE`).
    member allow_cleartext : ::Bool, "allowCleartext", required: true

    # **Required.**
    # Indicates whether Fingerprint columns can contain duplicate entries
    # (`TRUE`) or are to contain only non-repeated values (`FALSE`).
    member allow_duplicates : ::Bool, "allowDuplicates", required: true

    # **Required.**
    # Indicates whether Fingerprint columns can be joined on any other
    # Fingerprint column with a different name (`TRUE`) or can only be
    # joined on Fingerprint columns of the same name (`FALSE`).
    member allow_joins_on_columns_with_different_names : ::Bool, "allowJoinsOnColumnsWithDifferentNames", required: true

    # **Required.**
    # Indicates whether NULL values are to be copied as NULL to encrypted
    # tables (`TRUE`) or cryptographically processed (`FALSE`).
    member preserve_nulls : ::Bool, "preserveNulls", required: true

    define_shape_methods
  end

  # Type of the connector to be used for connecting to Databricks. Supported
  # connector: Delta Sharing
  module DatabricksConnectionType
    module Readers
      define_variant_readers(
        {as_delta_sharing, Variants::DeltaSharing, AWS::CleanRooms::DatabricksDeltaSharingConnection},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details about Connector for Databricks
      class DeltaSharing
        getter value : AWS::CleanRooms::DatabricksDeltaSharingConnection

        def initialize(@value : AWS::CleanRooms::DatabricksDeltaSharingConnection)
        end

        include Readers
        override_variant_reader(as_delta_sharing, AWS::CleanRooms::DatabricksDeltaSharingConnection)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::DatabricksDeltaSharingConnection.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DeltaSharing | Unknown

    define_variant_factories(
      {delta_sharing, DeltaSharing, AWS::CleanRooms::DatabricksDeltaSharingConnection},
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
                 when "deltaSharing" then Variants::DeltaSharing.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DatabricksConnectionType",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DatabricksConnectionType",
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
              in Variants::DeltaSharing then "deltaSharing"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::DatabricksConnectionType::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::DatabricksConnectionType.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::DatabricksConnectionType.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::DatabricksConnectionType.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::DatabricksConnectionType.to_json(__v, json) } }
        end
      end
    end
  end

  # Details about Delta Sharing Connector for Databricks
  class DatabricksDeltaSharingConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The base URL of a Delta Sharing server that hosts shared datasets.
    member delta_share_endpoint : ::String, "deltaShareEndpoint", required: true

    # **Required.**
    # Name of the Share used for OpenSharing (Delta Sharing) the Databricks
    # Table.
    member share_name : ::String, "shareName", required: true

    define_shape_methods
  end

  # A reference to a table within Databricks.
  class DatabricksTableReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the Schema within Databricks.
    member schema_name : ::String, "schemaName", required: true

    # **Required.**
    # Name of the Table within Databricks.
    member table_name : ::String, "tableName", required: true

    # **Required.**
    # URL for the Databricks Workspace.
    member workspace_url : ::String, "workspaceUrl", required: true

    # **Required.**
    # Type of the connector to be used for connecting to Databricks.
    # Supported connector: Delta Sharing
    member connection_type : AWS::CleanRooms::DatabricksConnectionType::Type, "connectionType", converter: AWS::CleanRooms::DatabricksConnectionType, required: true

    define_shape_methods
  end

  class DeleteAnalysisTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for a membership resource.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The identifier for the analysis template resource.
    member analysis_template_identifier : ::String, "analysisTemplateIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "analysisTemplateIdentifier"}

    define_shape_methods
  end

  class DeleteAnalysisTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCollaborationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the collaboration.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    define_shape_methods
  end

  class DeleteCollaborationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteConfiguredAudienceModelAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier of the configured audience model association that
    # you want to delete.
    member configured_audience_model_association_identifier : ::String, "configuredAudienceModelAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredAudienceModelAssociationIdentifier"}

    # **Required.**
    # A unique identifier of the membership that contains the audience model
    # association that you want to delete.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class DeleteConfiguredAudienceModelAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteConfiguredTableAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the configured table that the analysis rule
    # applies to. Currently accepts the configured table ID.
    member configured_table_identifier : ::String, "configuredTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredTableIdentifier"}

    # **Required.**
    # The analysis rule type to be deleted. Configured table analysis rules
    # are uniquely identified by their configured table identifier and
    # analysis rule type.
    member analysis_rule_type : (AWS::CleanRooms::ConfiguredTableAnalysisRuleType | ::String), "analysisRuleType", converter: AWS::CleanRooms::Converters::ConfiguredTableAnalysisRuleType, ignore_serialize: true, required: true, http: {location: :label, wire: "analysisRuleType"}

    define_shape_methods
  end

  # An empty response that indicates a successful delete.
  class DeleteConfiguredTableAnalysisRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteConfiguredTableAssociationAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the membership that the configured table
    # association belongs to. Currently accepts the membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The identiﬁer for the conﬁgured table association that's related
    # to the analysis rule that you want to delete.
    member configured_table_association_identifier : ::String, "configuredTableAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredTableAssociationIdentifier"}

    # **Required.**
    # The type of the analysis rule that you want to delete.
    member analysis_rule_type : (AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleType | ::String), "analysisRuleType", converter: AWS::CleanRooms::Converters::ConfiguredTableAssociationAnalysisRuleType, ignore_serialize: true, required: true, http: {location: :label, wire: "analysisRuleType"}

    define_shape_methods
  end

  class DeleteConfiguredTableAssociationAnalysisRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteConfiguredTableAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for the configured table association to be deleted.
    # Currently accepts the configured table ID.
    member configured_table_association_identifier : ::String, "configuredTableAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredTableAssociationIdentifier"}

    # **Required.**
    # A unique identifier for the membership that the configured table
    # association belongs to. Currently accepts the membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class DeleteConfiguredTableAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteConfiguredTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for the configured table to delete.
    member configured_table_identifier : ::String, "configuredTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredTableIdentifier"}

    define_shape_methods
  end

  # The empty output for a successful deletion.
  class DeleteConfiguredTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIdMappingTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the ID mapping table that you want to delete.
    member id_mapping_table_identifier : ::String, "idMappingTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "idMappingTableIdentifier"}

    # **Required.**
    # The unique identifier of the membership that contains the ID mapping
    # table that you want to delete.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class DeleteIdMappingTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIdNamespaceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the ID namespace association that you want to
    # delete.
    member id_namespace_association_identifier : ::String, "idNamespaceAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "idNamespaceAssociationIdentifier"}

    # **Required.**
    # The unique identifier of the membership that contains the ID namespace
    # association that you want to delete.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class DeleteIdNamespaceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIntermediateTableAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership that contains the intermediate
    # table.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The unique identifier of the intermediate table from which to delete
    # the analysis rule.
    member intermediate_table_identifier : ::String, "intermediateTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "intermediateTableIdentifier"}

    # **Required.**
    # The type of analysis rule to delete. Currently, only `CUSTOM` is
    # supported.
    member analysis_rule_type : (AWS::CleanRooms::IntermediateTableAnalysisRuleType | ::String), "analysisRuleType", converter: AWS::CleanRooms::Converters::IntermediateTableAnalysisRuleType, ignore_serialize: true, required: true, http: {location: :label, wire: "analysisRuleType"}

    define_shape_methods
  end

  class DeleteIntermediateTableAnalysisRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIntermediateTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership that contains the intermediate
    # table.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The unique identifier of the intermediate table to delete.
    member intermediate_table_identifier : ::String, "intermediateTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "intermediateTableIdentifier"}

    define_shape_methods
  end

  class DeleteIntermediateTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the associated collaboration.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # The account ID of the member to remove.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, http: {location: :label, wire: "accountId"}

    define_shape_methods
  end

  class DeleteMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for a membership resource.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class DeleteMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePrivacyBudgetTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for one of your memberships for a collaboration.
    # The privacy budget template is deleted from the collaboration that
    # this membership belongs to. Accepts a membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # A unique identifier for your privacy budget template.
    member privacy_budget_template_identifier : ::String, "privacyBudgetTemplateIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "privacyBudgetTemplateIdentifier"}

    define_shape_methods
  end

  class DeletePrivacyBudgetTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::DifferentialPrivacyAggregationType, DifferentialPrivacyAggregationType,
    {Avg, "AVG", ""},
    {Count, "COUNT", ""},
    {CountDistinct, "COUNT_DISTINCT", ""},
    {Sum, "SUM", ""},
    {Stddev, "STDDEV", ""},
  )

  # Specifies the name of the column that contains the unique identifier of
  # your users, whose privacy you want to protect.
  class DifferentialPrivacyColumn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the column, such as user_id, that contains the unique
    # identifier of your users, whose privacy you want to protect. If you
    # want to turn on differential privacy for two or more tables in a
    # collaboration, you must configure the same column as the user
    # identifier column in both analysis rules.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Specifies the unique identifier for your users.
  class DifferentialPrivacyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the column (such as user_id) that contains the unique
    # identifier of your users whose privacy you want to protect. If you
    # want to turn on diﬀerential privacy for two or more tables in a
    # collaboration, you must conﬁgure the same column as the user
    # identiﬁer column in both analysis rules.
    member columns : ::Array(AWS::CleanRooms::DifferentialPrivacyColumn), "columns", required: true

    define_shape_methods
  end

  # An array that contains the sensitivity parameters.
  class DifferentialPrivacyParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides the sensitivity parameters that you can use to better
    # understand the total amount of noise in query results.
    member sensitivity_parameters : ::Array(AWS::CleanRooms::DifferentialPrivacySensitivityParameters), "sensitivityParameters", required: true

    define_shape_methods
  end

  # Provides an estimate of the number of aggregation functions that the
  # member who can query can run given the epsilon and noise parameters.
  class DifferentialPrivacyPreviewAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of aggregation function.
    member type_ : (AWS::CleanRooms::DifferentialPrivacyAggregationType | ::String), "type", converter: AWS::CleanRooms::Converters::DifferentialPrivacyAggregationType, required: true

    # **Required.**
    # The maximum number of aggregations that the member who can query can
    # run given the epsilon and noise parameters.
    member max_count : ::Int32, "maxCount", required: true

    define_shape_methods
  end

  # The epsilon and noise parameters that you want to preview.
  class DifferentialPrivacyPreviewParametersInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The epsilon value that you want to preview.
    member epsilon : ::Int32, "epsilon", required: true

    # **Required.**
    # Noise added per query is measured in terms of the number of users
    # whose contributions you want to obscure. This value governs the rate
    # at which the privacy budget is depleted.
    member users_noise_per_query : ::Int32, "usersNoisePerQuery", required: true

    define_shape_methods
  end

  # Specifies the configured epsilon value and the utility in terms of total
  # aggregations, as well as the remaining aggregations available.
  class DifferentialPrivacyPrivacyBudget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This information includes the configured epsilon value and the utility
    # in terms of total aggregations, as well as the remaining aggregations.
    member aggregations : ::Array(AWS::CleanRooms::DifferentialPrivacyPrivacyBudgetAggregation), "aggregations", required: true

    # **Required.**
    # The epsilon value that you configured.
    member epsilon : ::Int32, "epsilon", required: true

    define_shape_methods
  end

  # Information about the total number of aggregations, as well as the
  # remaining aggregations.
  class DifferentialPrivacyPrivacyBudgetAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The different types of aggregation functions that you can perform.
    member type_ : (AWS::CleanRooms::DifferentialPrivacyAggregationType | ::String), "type", converter: AWS::CleanRooms::Converters::DifferentialPrivacyAggregationType, required: true

    # **Required.**
    # The maximum number of aggregation functions that you can perform with
    # the given privacy budget.
    member max_count : ::Int32, "maxCount", required: true

    # **Required.**
    # The remaining number of aggregation functions that can be run with the
    # available privacy budget.
    member remaining_count : ::Int32, "remainingCount", required: true

    define_shape_methods
  end

  # Information about the number of aggregation functions that the member
  # who can query can run given the epsilon and noise parameters.
  class DifferentialPrivacyPrivacyImpact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of aggregation functions that you can perform.
    member aggregations : ::Array(AWS::CleanRooms::DifferentialPrivacyPreviewAggregation), "aggregations", required: true

    define_shape_methods
  end

  # Provides the sensitivity parameters.
  class DifferentialPrivacySensitivityParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of aggregation function that was run.
    member aggregation_type : (AWS::CleanRooms::DifferentialPrivacyAggregationType | ::String), "aggregationType", converter: AWS::CleanRooms::Converters::DifferentialPrivacyAggregationType, required: true

    # **Required.**
    # The aggregation expression that was run.
    member aggregation_expression : ::String, "aggregationExpression", required: true

    # **Required.**
    # The maximum number of rows contributed by a user in a SQL query.
    member user_contribution_limit : ::Int32, "userContributionLimit", required: true

    # The lower bound of the aggregation expression.
    member min_column_value : ::Float32, "minColumnValue", converter: AWS::JSON::Float32Converter

    # The upper bound of the aggregation expression.
    member max_column_value : ::Float32, "maxColumnValue", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The epsilon and noise parameter values that you want to use for the
  # differential privacy template.
  class DifferentialPrivacyTemplateParametersInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The epsilon value that you want to use.
    member epsilon : ::Int32, "epsilon", required: true

    # **Required.**
    # Noise added per query is measured in terms of the number of users
    # whose contributions you want to obscure. This value governs the rate
    # at which the privacy budget is depleted.
    member users_noise_per_query : ::Int32, "usersNoisePerQuery", required: true

    define_shape_methods
  end

  # The epsilon and noise parameter values that were used for the
  # differential privacy template.
  class DifferentialPrivacyTemplateParametersOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The epsilon value that you specified.
    member epsilon : ::Int32, "epsilon", required: true

    # **Required.**
    # Noise added per query is measured in terms of the number of users
    # whose contributions you want to obscure. This value governs the rate
    # at which the privacy budget is depleted.
    member users_noise_per_query : ::Int32, "usersNoisePerQuery", required: true

    define_shape_methods
  end

  # The epsilon and noise parameter values that you want to update in the
  # differential privacy template.
  class DifferentialPrivacyTemplateUpdateParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated epsilon value that you want to use.
    member epsilon : ::Int32, "epsilon"

    # The updated value of noise added per query. It is measured in terms of
    # the number of users whose contributions you want to obscure. This
    # value governs the rate at which the privacy budget is depleted.
    member users_noise_per_query : ::Int32, "usersNoisePerQuery"

    define_shape_methods
  end

  # The direct analysis configuration details.
  class DirectAnalysisConfigurationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account IDs for the member who received the results of a protected
    # query.
    member receiver_account_ids : ::Array(::String), "receiverAccountIds"

    define_shape_methods
  end

  class DisallowIntermediateTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership that contains the intermediate
    # table to disallow.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The name of the intermediate table to disallow.
    member intermediate_table_name : ::String, "intermediateTableName", required: true

    # Specifies whether to cascade the disallow action to descendant
    # intermediate tables. Default is `true`.
    member include_descendants : ::Bool, "includeDescendants"

    define_shape_methods
  end

  class DisallowIntermediateTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A structure that defines the level of detail included in error messages
  # returned by PySpark jobs. This configuration allows you to control the
  # verbosity of error messages to help with troubleshooting PySpark jobs
  # while maintaining appropriate security controls.
  class ErrorMessageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The level of detail for error messages returned by the PySpark job.
    # When set to DETAILED, error messages include more information to help
    # troubleshoot issues with your PySpark job.
    #
    # Because this setting may expose sensitive data, it is recommended for
    # development and testing environments.
    member type_ : (AWS::CleanRooms::ErrorMessageType | ::String), "type", converter: AWS::CleanRooms::Converters::ErrorMessageType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ErrorMessageType, ErrorMessageType,
    {Detailed, "DETAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::FilterableMemberStatus, FilterableMemberStatus,
    {Invited, "INVITED", ""},
    {Active, "ACTIVE", ""},
  )

  class GetAnalysisLogExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the membership that the analysis log export
    # belongs to. Currently accepts the membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The unique identifier of the analysis log export to retrieve.
    member analysis_log_export_identifier : ::String, "analysisLogExportIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "analysisLogExportIdentifier"}

    define_shape_methods
  end

  class GetAnalysisLogExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The analysis log export processing metadata.
    member analysis_log_export : AWS::CleanRooms::AnalysisLogExport, "analysisLogExport", required: true

    define_shape_methods
  end

  class GetAnalysisTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for a membership resource.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The identifier for the analysis template resource.
    member analysis_template_identifier : ::String, "analysisTemplateIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "analysisTemplateIdentifier"}

    define_shape_methods
  end

  class GetAnalysisTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The analysis template.
    member analysis_template : AWS::CleanRooms::AnalysisTemplate, "analysisTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " analysis_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetCollaborationAnalysisTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the collaboration that the analysis templates
    # belong to. Currently accepts collaboration ID.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the analysis template
    # within a collaboration.
    member analysis_template_arn : ::String, "analysisTemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "analysisTemplateArn"}

    define_shape_methods
  end

  class GetCollaborationAnalysisTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The analysis template within a collaboration.
    member collaboration_analysis_template : AWS::CleanRooms::CollaborationAnalysisTemplate, "collaborationAnalysisTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " collaboration_analysis_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetCollaborationChangeRequestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the collaboration that the change request is made
    # against.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # A unique identifier for the change request to retrieve.
    member change_request_identifier : ::String, "changeRequestIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "changeRequestIdentifier"}

    define_shape_methods
  end

  class GetCollaborationChangeRequestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The collaboration change request that was requested.
    member collaboration_change_request : AWS::CleanRooms::CollaborationChangeRequest, "collaborationChangeRequest", required: true

    define_shape_methods
  end

  class GetCollaborationConfiguredAudienceModelAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the collaboration that the configured audience
    # model association belongs to. Accepts a collaboration ID.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # A unique identifier for the configured audience model association that
    # you want to retrieve.
    member configured_audience_model_association_identifier : ::String, "configuredAudienceModelAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredAudienceModelAssociationIdentifier"}

    define_shape_methods
  end

  class GetCollaborationConfiguredAudienceModelAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metadata of the configured audience model association.
    member collaboration_configured_audience_model_association : AWS::CleanRooms::CollaborationConfiguredAudienceModelAssociation, "collaborationConfiguredAudienceModelAssociation", required: true

    define_shape_methods
  end

  class GetCollaborationIdNamespaceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the collaboration that contains the ID
    # namespace association that you want to retrieve.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # The unique identifier of the ID namespace association that you want to
    # retrieve.
    member id_namespace_association_identifier : ::String, "idNamespaceAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "idNamespaceAssociationIdentifier"}

    define_shape_methods
  end

  class GetCollaborationIdNamespaceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID namespace association that you requested.
    member collaboration_id_namespace_association : AWS::CleanRooms::CollaborationIdNamespaceAssociation, "collaborationIdNamespaceAssociation", required: true

    define_shape_methods
  end

  class GetCollaborationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the collaboration.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    define_shape_methods
  end

  class GetCollaborationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The entire collaboration for this identifier.
    member collaboration : AWS::CleanRooms::Collaboration, "collaboration", required: true

    define_shape_methods
  end

  class GetCollaborationPrivacyBudgetTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for one of your collaborations.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # A unique identifier for one of your privacy budget templates.
    member privacy_budget_template_identifier : ::String, "privacyBudgetTemplateIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "privacyBudgetTemplateIdentifier"}

    define_shape_methods
  end

  class GetCollaborationPrivacyBudgetTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the details of the privacy budget template that you requested.
    member collaboration_privacy_budget_template : AWS::CleanRooms::CollaborationPrivacyBudgetTemplate, "collaborationPrivacyBudgetTemplate", required: true

    define_shape_methods
  end

  class GetConfiguredAudienceModelAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the configured audience model association that
    # you want to retrieve.
    member configured_audience_model_association_identifier : ::String, "configuredAudienceModelAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredAudienceModelAssociationIdentifier"}

    # **Required.**
    # A unique identifier for the membership that contains the configured
    # audience model association that you want to retrieve.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class GetConfiguredAudienceModelAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the configured audience model association that you
    # requested.
    member configured_audience_model_association : AWS::CleanRooms::ConfiguredAudienceModelAssociation, "configuredAudienceModelAssociation", required: true

    define_shape_methods
  end

  class GetConfiguredTableAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the configured table to retrieve. Currently
    # accepts the configured table ID.
    member configured_table_identifier : ::String, "configuredTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredTableIdentifier"}

    # **Required.**
    # The analysis rule to be retrieved. Configured table analysis rules are
    # uniquely identified by their configured table identifier and analysis
    # rule type.
    member analysis_rule_type : (AWS::CleanRooms::ConfiguredTableAnalysisRuleType | ::String), "analysisRuleType", converter: AWS::CleanRooms::Converters::ConfiguredTableAnalysisRuleType, ignore_serialize: true, required: true, http: {location: :label, wire: "analysisRuleType"}

    define_shape_methods
  end

  class GetConfiguredTableAnalysisRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The entire analysis rule output.
    member analysis_rule : AWS::CleanRooms::ConfiguredTableAnalysisRule, "analysisRule", required: true

    define_shape_methods
  end

  class GetConfiguredTableAssociationAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the membership that the configured table
    # association belongs to. Currently accepts the membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The identiﬁer for the conﬁgured table association that's related
    # to the analysis rule.
    member configured_table_association_identifier : ::String, "configuredTableAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredTableAssociationIdentifier"}

    # **Required.**
    # The type of analysis rule that you want to retrieve.
    member analysis_rule_type : (AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleType | ::String), "analysisRuleType", converter: AWS::CleanRooms::Converters::ConfiguredTableAssociationAnalysisRuleType, ignore_serialize: true, required: true, http: {location: :label, wire: "analysisRuleType"}

    define_shape_methods
  end

  class GetConfiguredTableAssociationAnalysisRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The analysis rule for the conﬁgured table association. In the
    # console, the `ConfiguredTableAssociationAnalysisRule` is referred to
    # as the *collaboration analysis rule*.
    member analysis_rule : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRule, "analysisRule", required: true

    define_shape_methods
  end

  class GetConfiguredTableAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for the configured table association to retrieve.
    # Currently accepts the configured table ID.
    member configured_table_association_identifier : ::String, "configuredTableAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredTableAssociationIdentifier"}

    # **Required.**
    # A unique identifier for the membership that the configured table
    # association belongs to. Currently accepts the membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class GetConfiguredTableAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The entire configured table association object.
    member configured_table_association : AWS::CleanRooms::ConfiguredTableAssociation, "configuredTableAssociation", required: true

    define_shape_methods
  end

  class GetConfiguredTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for the configured table to retrieve.
    member configured_table_identifier : ::String, "configuredTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredTableIdentifier"}

    define_shape_methods
  end

  class GetConfiguredTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The retrieved configured table.
    member configured_table : AWS::CleanRooms::ConfiguredTable, "configuredTable", required: true

    define_shape_methods
  end

  class GetIdMappingTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the ID mapping table identifier that you want
    # to retrieve.
    member id_mapping_table_identifier : ::String, "idMappingTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "idMappingTableIdentifier"}

    # **Required.**
    # The unique identifier of the membership that contains the ID mapping
    # table that you want to retrieve.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class GetIdMappingTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID mapping table that you requested.
    member id_mapping_table : AWS::CleanRooms::IdMappingTable, "idMappingTable", required: true

    define_shape_methods
  end

  class GetIdNamespaceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the ID namespace association that you want to
    # retrieve.
    member id_namespace_association_identifier : ::String, "idNamespaceAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "idNamespaceAssociationIdentifier"}

    # **Required.**
    # The unique identifier of the membership that contains the ID namespace
    # association that you want to retrieve.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class GetIdNamespaceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID namespace association that you requested.
    member id_namespace_association : AWS::CleanRooms::IdNamespaceAssociation, "idNamespaceAssociation", required: true

    define_shape_methods
  end

  class GetIntermediateTableAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership that contains the intermediate
    # table.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The unique identifier of the intermediate table for which to retrieve
    # the analysis rule.
    member intermediate_table_identifier : ::String, "intermediateTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "intermediateTableIdentifier"}

    # **Required.**
    # The type of analysis rule to retrieve. Currently, only `CUSTOM` is
    # supported.
    member analysis_rule_type : (AWS::CleanRooms::IntermediateTableAnalysisRuleType | ::String), "analysisRuleType", converter: AWS::CleanRooms::Converters::IntermediateTableAnalysisRuleType, ignore_serialize: true, required: true, http: {location: :label, wire: "analysisRuleType"}

    define_shape_methods
  end

  class GetIntermediateTableAnalysisRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The analysis rule for the intermediate table.
    member analysis_rule : AWS::CleanRooms::IntermediateTableAnalysisRule, "analysisRule", required: true

    define_shape_methods
  end

  class GetIntermediateTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the intermediate table to retrieve.
    member intermediate_table_identifier : ::String, "intermediateTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "intermediateTableIdentifier"}

    # **Required.**
    # The unique identifier of the membership that contains the intermediate
    # table.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class GetIntermediateTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The intermediate table retrieved.
    member intermediate_table : AWS::CleanRooms::IntermediateTable, "intermediateTable", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intermediate_table="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for a membership resource.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class GetMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The membership retrieved for the provided identifier.
    member membership : AWS::CleanRooms::Membership, "membership", required: true

    define_shape_methods
  end

  class GetPrivacyBudgetTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for one of your memberships for a collaboration.
    # The privacy budget template is retrieved from the collaboration that
    # this membership belongs to. Accepts a membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # A unique identifier for your privacy budget template.
    member privacy_budget_template_identifier : ::String, "privacyBudgetTemplateIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "privacyBudgetTemplateIdentifier"}

    define_shape_methods
  end

  class GetPrivacyBudgetTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the details of the privacy budget template that you requested.
    member privacy_budget_template : AWS::CleanRooms::PrivacyBudgetTemplate, "privacyBudgetTemplate", required: true

    define_shape_methods
  end

  class GetProtectedJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for a membership in a protected job instance.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The identifier for the protected job instance.
    member protected_job_identifier : ::String, "protectedJobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "protectedJobIdentifier"}

    define_shape_methods
  end

  class GetProtectedJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The protected job metadata.
    member protected_job : AWS::CleanRooms::ProtectedJob, "protectedJob", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " protected_job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetProtectedQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for a membership in a protected query instance.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The identifier for a protected query instance.
    member protected_query_identifier : ::String, "protectedQueryIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "protectedQueryIdentifier"}

    define_shape_methods
  end

  class GetProtectedQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The query processing metadata.
    member protected_query : AWS::CleanRooms::ProtectedQuery, "protectedQuery", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " protected_query="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSchemaAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the collaboration that the schema belongs to.
    # Currently accepts a collaboration ID.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # The name of the schema to retrieve the analysis rule for.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The type of the schema analysis rule to retrieve. Schema analysis
    # rules are uniquely identified by a combination of the collaboration,
    # the schema name, and their type.
    member type_ : (AWS::CleanRooms::AnalysisRuleType | ::String), "type", converter: AWS::CleanRooms::Converters::AnalysisRuleType, ignore_serialize: true, required: true, http: {location: :label, wire: "type"}

    define_shape_methods
  end

  class GetSchemaAnalysisRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A specification about how data from the configured table can be used.
    member analysis_rule : AWS::CleanRooms::AnalysisRule, "analysisRule", required: true

    define_shape_methods
  end

  class GetSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the collaboration that the schema belongs to.
    # Currently accepts a collaboration ID.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # The name of the relation to retrieve the schema for.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The entire schema object.
    member schema : AWS::CleanRooms::Schema, "schema", required: true

    define_shape_methods
  end

  # A reference to a table within an Glue data catalog.
  class GlueTableReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Glue table.
    member table_name : ::String, "tableName", required: true

    # **Required.**
    # The name of the database the Glue table belongs to.
    member database_name : ::String, "databaseName", required: true

    # The Amazon Web Services Region where the Glue table is located. This
    # parameter is required to uniquely identify and access tables across
    # different Regions.
    member region : (AWS::CleanRooms::CommercialRegion | ::String), "region", converter: AWS::CleanRooms::Converters::CommercialRegion

    define_shape_methods
  end

  # Hash
  class Hash
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SHA-256 hash value.
    member sha256 : ::String, "sha256"

    define_shape_methods
  end

  # The configuration settings for the ID mapping table.
  class IdMappingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An indicator as to whether you can use your column as a dimension
    # column in the ID mapping table (`TRUE`) or not (`FALSE`).
    #
    # Default is `FALSE`.
    member allow_use_as_dimension_column : ::Bool, "allowUseAsDimensionColumn", default: false, required: true

    define_shape_methods
  end

  # Describes information about the ID mapping table.
  class IdMappingTable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the ID mapping table.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ID mapping table.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The input reference configuration for the ID mapping table.
    member input_reference_config : AWS::CleanRooms::IdMappingTableInputReferenceConfig, "inputReferenceConfig", required: true

    # **Required.**
    # The unique identifier of the membership resource for the ID mapping
    # table.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the membership resource for the ID
    # mapping table.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The unique identifier of the collaboration that contains this ID
    # mapping table.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collaboration that contains this
    # ID mapping table.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The name of the ID mapping table.
    member name : ::String, "name", required: true

    # **Required.**
    # The time at which the ID mapping table was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which the ID mapping table was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The input reference properties for the ID mapping table.
    member input_reference_properties : AWS::CleanRooms::IdMappingTableInputReferenceProperties, "inputReferenceProperties", required: true

    # The description of the ID mapping table.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the Amazon Web Services KMS key.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The child resources that depend on this ID mapping table.
    member child_resources : ::Array(AWS::CleanRooms::ChildResource), "childResources"

    define_shape_methods
  end

  # Provides the input reference configuration for the ID mapping table.
  class IdMappingTableInputReferenceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the referenced resource in Entity
    # Resolution. Valid values are ID mapping workflow ARNs.
    member input_reference_arn : ::String, "inputReferenceArn", required: true

    # **Required.**
    # When `TRUE`, Clean Rooms manages permissions for the ID mapping table
    # resource.
    #
    # When `FALSE`, the resource owner manages permissions for the ID
    # mapping table resource.
    member manage_resource_policies : ::Bool, "manageResourcePolicies", required: true

    define_shape_methods
  end

  # The input reference properties for the ID mapping table.
  class IdMappingTableInputReferenceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input source of the ID mapping table.
    member id_mapping_table_input_source : ::Array(AWS::CleanRooms::IdMappingTableInputSource), "idMappingTableInputSource", required: true

    define_shape_methods
  end

  # The input source of the ID mapping table.
  class IdMappingTableInputSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the ID namespace association.
    member id_namespace_association_id : ::String, "idNamespaceAssociationId", required: true

    # **Required.**
    # The type of the input source of the ID mapping table.
    member type_ : (AWS::CleanRooms::IdNamespaceType | ::String), "type", converter: AWS::CleanRooms::Converters::IdNamespaceType, required: true

    define_shape_methods
  end

  # Additional properties that are specific to the type of the associated
  # schema.
  class IdMappingTableSchemaTypeProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Defines which ID namespace associations are used to create the ID
    # mapping table.
    member id_mapping_table_input_source : ::Array(AWS::CleanRooms::IdMappingTableInputSource), "idMappingTableInputSource", required: true

    # The unique identifier of the ID mapping table.
    member id_mapping_table_id : ::String, "idMappingTableId"

    define_shape_methods
  end

  # Detailed information about the ID mapping table.
  class IdMappingTableSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the collaboration that contains this
    # ID mapping table.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The unique identifier of the collaboration that contains this ID
    # mapping table.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The unique identifier of the membership resource for this ID mapping
    # table.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the membership resource for this ID
    # mapping table.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The time at which this ID mapping table was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which this ID mapping table was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unique identifier of this ID mapping table.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of this ID mapping table.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The input reference configuration for the ID mapping table.
    member input_reference_config : AWS::CleanRooms::IdMappingTableInputReferenceConfig, "inputReferenceConfig", required: true

    # **Required.**
    # The name of this ID mapping table.
    member name : ::String, "name", required: true

    # The description of this ID mapping table.
    member description : ::String, "description"

    define_shape_methods
  end

  # Provides information to create the ID namespace association.
  class IdNamespaceAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for this ID namespace association.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ID namespace association.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the membership resource for this ID namespace
    # association.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the membership resource for this ID
    # namespace association.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The unique identifier of the collaboration that contains this ID
    # namespace association.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collaboration that contains this
    # ID namespace association.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The name of this ID namespace association.
    member name : ::String, "name", required: true

    # **Required.**
    # The time at which the ID namespace association was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which the ID namespace association was
    # updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The input reference configuration for the ID namespace association.
    member input_reference_config : AWS::CleanRooms::IdNamespaceAssociationInputReferenceConfig, "inputReferenceConfig", required: true

    # **Required.**
    # The input reference properties for the ID namespace association.
    member input_reference_properties : AWS::CleanRooms::IdNamespaceAssociationInputReferenceProperties, "inputReferenceProperties", required: true

    # The description of the ID namespace association.
    member description : ::String, "description"

    # The configuration settings for the ID mapping table.
    member id_mapping_config : AWS::CleanRooms::IdMappingConfig, "idMappingConfig"

    define_shape_methods
  end

  # Provides the information for the ID namespace association input
  # reference configuration.
  class IdNamespaceAssociationInputReferenceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Entity Resolution resource that
    # is being associated to the collaboration. Valid resource ARNs are from
    # the ID namespaces that you own.
    member input_reference_arn : ::String, "inputReferenceArn", required: true

    # **Required.**
    # When `TRUE`, Clean Rooms manages permissions for the ID namespace
    # association resource.
    #
    # When `FALSE`, the resource owner manages permissions for the ID
    # namespace association resource.
    member manage_resource_policies : ::Bool, "manageResourcePolicies", required: true

    define_shape_methods
  end

  # Provides the information for the ID namespace association input
  # reference properties.
  class IdNamespaceAssociationInputReferenceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID namespace type for this ID namespace association.
    member id_namespace_type : (AWS::CleanRooms::IdNamespaceType | ::String), "idNamespaceType", converter: AWS::CleanRooms::Converters::IdNamespaceType, required: true

    # **Required.**
    # Defines how ID mapping workflows are supported for this ID namespace
    # association.
    member id_mapping_workflows_supported : ::Array(::AWS::Document), "idMappingWorkflowsSupported", required: true

    define_shape_methods
  end

  # Detailed information about the ID namespace association input reference
  # properties.
  class IdNamespaceAssociationInputReferencePropertiesSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID namespace type for this ID namespace association.
    member id_namespace_type : (AWS::CleanRooms::IdNamespaceType | ::String), "idNamespaceType", converter: AWS::CleanRooms::Converters::IdNamespaceType, required: true

    define_shape_methods
  end

  # Detailed information about the ID namespace association.
  class IdNamespaceAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the membership resource for this ID namespace
    # association.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the membership resource for this ID
    # namespace association.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collaboration that contains this
    # ID namespace association.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The unique identifier of the collaboration that contains this ID
    # namespace association.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The time at which this ID namespace association was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which this ID namespace association has been
    # updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unique identifier of this ID namespace association.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of this ID namespace association.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The input reference configuration details for this ID namespace
    # association.
    member input_reference_config : AWS::CleanRooms::IdNamespaceAssociationInputReferenceConfig, "inputReferenceConfig", required: true

    # **Required.**
    # The name of the ID namespace association.
    member name : ::String, "name", required: true

    # **Required.**
    # The input reference properties for this ID namespace association.
    member input_reference_properties : AWS::CleanRooms::IdNamespaceAssociationInputReferencePropertiesSummary, "inputReferenceProperties", required: true

    # The description of the ID namespace association.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::IdNamespaceType, IdNamespaceType,
    {Source, "SOURCE", ""},
    {Target, "TARGET", ""},
  )

  # Contains the inherited additional analyses constraint and its sources
  # from parent tables.
  class InheritedAdditionalAnalyses
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The effective additional analyses setting inherited from parent
    # tables.
    member value : (AWS::CleanRooms::AdditionalAnalyses | ::String), "value", converter: AWS::CleanRooms::Converters::AdditionalAnalyses, required: true

    # **Required.**
    # The list of parent tables that contribute to this inherited
    # constraint.
    member sources : ::Array(AWS::CleanRooms::InheritedAdditionalAnalysesSource), "sources", required: true

    define_shape_methods
  end

  # Contains information about a parent table that contributes an additional
  # analyses constraint.
  class InheritedAdditionalAnalysesSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parent table.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the parent table.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the parent table.
    member type_ : (AWS::CleanRooms::BaseTableDependencyType | ::String), "type", converter: AWS::CleanRooms::Converters::BaseTableDependencyType, required: true

    # **Required.**
    # The additional analyses setting defined on the parent table.
    member value : (AWS::CleanRooms::AdditionalAnalyses | ::String), "value", converter: AWS::CleanRooms::Converters::AdditionalAnalyses, required: true

    # **Required.**
    # The Amazon Web Services account ID of the member who owns the parent
    # table.
    member source_account_id : ::String, "sourceAccountId", required: true

    define_shape_methods
  end

  # Contains the inherited allowed additional analyses constraint and its
  # sources from parent tables.
  class InheritedAllowedAdditionalAnalyses
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The effective list of allowed additional analyses inherited from
    # parent tables.
    member value : ::Array(::String), "value", required: true

    # **Required.**
    # The list of parent tables that contribute to this inherited
    # constraint.
    member sources : ::Array(AWS::CleanRooms::InheritedAllowedAdditionalAnalysesSource), "sources", required: true

    define_shape_methods
  end

  # Contains information about a parent table that contributes an allowed
  # additional analyses constraint.
  class InheritedAllowedAdditionalAnalysesSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parent table.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the parent table.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the parent table.
    member type_ : (AWS::CleanRooms::BaseTableDependencyType | ::String), "type", converter: AWS::CleanRooms::Converters::BaseTableDependencyType, required: true

    # **Required.**
    # The allowed additional analyses defined on the parent table.
    member value : ::Array(::String), "value", required: true

    # **Required.**
    # The Amazon Web Services account ID of the member who owns the parent
    # table.
    member source_account_id : ::String, "sourceAccountId", required: true

    define_shape_methods
  end

  # Contains the inherited allowed result receivers constraint and its
  # sources from parent tables.
  class InheritedAllowedResultReceivers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The effective list of Amazon Web Services account IDs allowed to
    # receive results, inherited from parent tables.
    member value : ::Array(::String), "value", required: true

    # **Required.**
    # The list of parent tables that contribute to this inherited
    # constraint.
    member sources : ::Array(AWS::CleanRooms::InheritedAllowedResultReceiversSource), "sources", required: true

    define_shape_methods
  end

  # Contains information about a parent table that contributes an allowed
  # result receivers constraint.
  class InheritedAllowedResultReceiversSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parent table.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the parent table.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the parent table.
    member type_ : (AWS::CleanRooms::BaseTableDependencyType | ::String), "type", converter: AWS::CleanRooms::Converters::BaseTableDependencyType, required: true

    # **Required.**
    # The allowed result receiver account IDs defined on the parent table.
    member value : ::Array(::String), "value", required: true

    # **Required.**
    # The Amazon Web Services account ID of the member who owns the parent
    # table.
    member source_account_id : ::String, "sourceAccountId", required: true

    define_shape_methods
  end

  # Contains the inherited disallowed output columns constraint and the
  # column lineage tracing each column to its source.
  class InheritedDisallowedOutputColumns
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of column names that are disallowed from appearing in query
    # output, inherited from parent tables.
    member value : ::Array(::String), "value", required: true

    # **Required.**
    # The lineage information that traces each disallowed output column back
    # to its source in a parent table.
    member column_lineage : ::Array(AWS::CleanRooms::ColumnLineageEntry), "columnLineage", required: true

    define_shape_methods
  end

  # Contains the details of an intermediate table in Clean Rooms. An
  # intermediate table stores a query definition and its materialized
  # results within a collaboration.
  class IntermediateTable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the intermediate table.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the intermediate table.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the intermediate table.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the membership that contains the
    # intermediate table.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The unique identifier of the membership that contains the intermediate
    # table.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collaboration that contains the
    # intermediate table.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The unique identifier of the collaboration that contains the
    # intermediate table.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The time the intermediate table was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the intermediate table was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the intermediate table.
    member status : (AWS::CleanRooms::IntermediateTableStatus | ::String), "status", converter: AWS::CleanRooms::Converters::IntermediateTableStatus, required: true

    # **Required.**
    # The analysis configuration that defines the query used to populate the
    # intermediate table.
    member population_analysis_configuration : AWS::CleanRooms::PopulationAnalysisConfiguration::Type, "populationAnalysisConfiguration", converter: AWS::CleanRooms::PopulationAnalysisConfiguration, required: true

    # The description of the intermediate table.
    member description : ::String, "description"

    # The child resources that depend on this intermediate table.
    member child_resources : ::Array(AWS::CleanRooms::ChildResource), "childResources"

    # The reason for the current status of the intermediate table.
    member status_reason : ::String, "statusReason"

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # intermediate table data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The number of days that populated data is retained before expiring.
    member retention_in_days : ::Int32, "retentionInDays"

    # The list of base tables that this intermediate table depends on.
    member table_dependencies : ::Array(AWS::CleanRooms::IntermediateTableDependency), "tableDependencies"

    # The details of the currently active version of the intermediate table.
    member intermediate_table_version : AWS::CleanRooms::IntermediateTableActiveVersion, "intermediateTableVersion"

    # The types of analysis rules associated with the intermediate table.
    member analysis_rule_types : ::Array((AWS::CleanRooms::IntermediateTableAnalysisRuleType | ::String)), "analysisRuleTypes", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::IntermediateTableAnalysisRuleType)

    # The schema of the intermediate table, containing column definitions.
    # Available after the table has been successfully populated.
    member schema : AWS::CleanRooms::IntermediateTableSchema, "schema"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", membership_arn="
      @membership_arn.inspect(io)
      io << ", membership_id="
      @membership_id.inspect(io)
      io << ", collaboration_arn="
      @collaboration_arn.inspect(io)
      io << ", collaboration_id="
      @collaboration_id.inspect(io)
      io << ", create_time="
      @create_time.inspect(io)
      io << ", update_time="
      @update_time.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", population_analysis_configuration="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", child_resources="
      @child_resources.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", retention_in_days="
      @retention_in_days.inspect(io)
      io << ", table_dependencies="
      @table_dependencies.inspect(io)
      io << ", intermediate_table_version="
      io << "[REDACTED]"
      io << ", analysis_rule_types="
      @analysis_rule_types.inspect(io)
      io << ", schema="
      @schema.inspect(io)
      io << ">"
    end
  end

  # Contains the details of the currently active version of an intermediate
  # table.
  class IntermediateTableActiveVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the active version.
    member version_id : ::String, "versionId", required: true

    # **Required.**
    # The identifier of the protected query that created this version.
    member analysis_id : ::String, "analysisId", required: true

    # **Required.**
    # The type of analysis that created this version.
    member analysis_type : (AWS::CleanRooms::PopulateIntermediateTableAnalysisType | ::String), "analysisType", converter: AWS::CleanRooms::Converters::PopulateIntermediateTableAnalysisType, required: true

    # **Required.**
    # The privacy constraints inherited from parent tables at the time this
    # version was populated.
    member inherited_constraints : AWS::CleanRooms::IntermediateTableInheritedConstraints, "inheritedConstraints", required: true

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt this
    # version's data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The runtime parameters that were used when populating this version.
    member parameters : ::Hash(::String, ::String), "parameters"

    # The time when this version expires based on the retention period.
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " version_id="
      @version_id.inspect(io)
      io << ", analysis_id="
      @analysis_id.inspect(io)
      io << ", analysis_type="
      @analysis_type.inspect(io)
      io << ", inherited_constraints="
      @inherited_constraints.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", expiration_time="
      @expiration_time.inspect(io)
      io << ">"
    end
  end

  # Contains the details of an analysis rule for an intermediate table.
  class IntermediateTableAnalysisRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the intermediate table associated with this
    # analysis rule.
    member intermediate_table_identifier : ::String, "intermediateTableIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the intermediate table associated
    # with this analysis rule.
    member intermediate_table_arn : ::String, "intermediateTableArn", required: true

    # **Required.**
    # The policy of the analysis rule.
    member analysis_rule_policy : AWS::CleanRooms::IntermediateTableAnalysisRulePolicy::Type, "analysisRulePolicy", converter: AWS::CleanRooms::IntermediateTableAnalysisRulePolicy, required: true

    # **Required.**
    # The type of the analysis rule.
    member analysis_rule_type : (AWS::CleanRooms::IntermediateTableAnalysisRuleType | ::String), "analysisRuleType", converter: AWS::CleanRooms::Converters::IntermediateTableAnalysisRuleType, required: true

    # **Required.**
    # The time the analysis rule was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the analysis rule was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Contains the custom analysis rule configuration for an intermediate
  # table.
  class IntermediateTableAnalysisRuleCustom
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of allowed analyses that can be performed on the intermediate
    # table.
    member allowed_analyses : ::Array(::String), "allowedAnalyses"

    # The setting that controls whether additional analyses are allowed on
    # the intermediate table.
    member additional_analyses : (AWS::CleanRooms::AdditionalAnalyses | ::String), "additionalAnalyses", converter: AWS::CleanRooms::Converters::AdditionalAnalyses

    # The list of allowed additional analyses for the intermediate table.
    member allowed_additional_analyses : ::Array(::String), "allowedAdditionalAnalyses"

    # The list of Amazon Web Services account IDs for the allowed analysis
    # providers.
    member allowed_analysis_providers : ::Array(::String), "allowedAnalysisProviders"

    # The list of Amazon Web Services account IDs that are allowed to
    # receive results from queries run on the intermediate table.
    member allowed_result_receivers : ::Array(::String), "allowedResultReceivers"

    member differential_privacy : AWS::CleanRooms::DifferentialPrivacyConfiguration, "differentialPrivacy"

    # The list of columns that are not allowed in the query output.
    member disallowed_output_columns : ::Array(::String), "disallowedOutputColumns"

    # The aggregation thresholds that each query output group must satisfy.
    # Clean Rooms filters out any group that represents fewer than the
    # specified number of distinct identities. You can specify at most one
    # threshold. You can't use aggregation thresholds with differential
    # privacy, or when `allowedAnalyses` allows only jobs.
    member aggregation_thresholds : ::Array(AWS::CleanRooms::AggregationThreshold), "aggregationThresholds"

    # The controls that restrict how a query can compare the columns in the
    # intermediate table. You can't use comparison controls with
    # differential privacy, or when `allowedAnalyses` allows only jobs.
    member comparison_controls : AWS::CleanRooms::ComparisonControls, "comparisonControls"

    define_shape_methods
  end

  # Contains the policy for an intermediate table analysis rule.
  module IntermediateTableAnalysisRulePolicy
    module Readers
      define_variant_readers(
        {as_v1, Variants::V1, AWS::CleanRooms::IntermediateTableAnalysisRulePolicyV1::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The version 1 policy for the analysis rule.
      class V1
        getter value : AWS::CleanRooms::IntermediateTableAnalysisRulePolicyV1::Type

        def initialize(@value : AWS::CleanRooms::IntermediateTableAnalysisRulePolicyV1::Type)
        end

        include Readers
        override_variant_reader(as_v1, AWS::CleanRooms::IntermediateTableAnalysisRulePolicyV1::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::IntermediateTableAnalysisRulePolicyV1.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::CleanRooms::IntermediateTableAnalysisRulePolicyV1.to_json(value, json)
        end
      end
    end

    alias Type = Variants::V1 | Unknown

    define_variant_factories(
      {v1, V1, AWS::CleanRooms::IntermediateTableAnalysisRulePolicyV1::Type},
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
                 when "v1" then Variants::V1.new(pull)
                 else           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IntermediateTableAnalysisRulePolicy",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IntermediateTableAnalysisRulePolicy",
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
              in Variants::V1 then "v1"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::IntermediateTableAnalysisRulePolicy::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::IntermediateTableAnalysisRulePolicy.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::IntermediateTableAnalysisRulePolicy.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::IntermediateTableAnalysisRulePolicy.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::IntermediateTableAnalysisRulePolicy.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the version 1 policy for an intermediate table analysis rule.
  module IntermediateTableAnalysisRulePolicyV1
    module Readers
      define_variant_readers(
        {as_custom, Variants::Custom, AWS::CleanRooms::IntermediateTableAnalysisRuleCustom},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The custom analysis rule policy.
      class Custom
        getter value : AWS::CleanRooms::IntermediateTableAnalysisRuleCustom

        def initialize(@value : AWS::CleanRooms::IntermediateTableAnalysisRuleCustom)
        end

        include Readers
        override_variant_reader(as_custom, AWS::CleanRooms::IntermediateTableAnalysisRuleCustom)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::IntermediateTableAnalysisRuleCustom.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Custom | Unknown

    define_variant_factories(
      {custom, Custom, AWS::CleanRooms::IntermediateTableAnalysisRuleCustom},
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
                 when "custom" then Variants::Custom.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IntermediateTableAnalysisRulePolicyV1",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IntermediateTableAnalysisRulePolicyV1",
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
              in Variants::Custom then "custom"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::IntermediateTableAnalysisRulePolicyV1::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::IntermediateTableAnalysisRulePolicyV1.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::IntermediateTableAnalysisRulePolicyV1.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::IntermediateTableAnalysisRulePolicyV1.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::IntermediateTableAnalysisRulePolicyV1.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::IntermediateTableAnalysisRuleType, IntermediateTableAnalysisRuleType,
    {Custom, "CUSTOM", ""},
  )

  # Contains the name and type of a column in an intermediate table.
  class IntermediateTableColumn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the column.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the column.
    member type_ : ::String, "type", required: true

    define_shape_methods
  end

  # Contains the compute configuration for an intermediate table population
  # operation.
  module IntermediateTableComputeConfiguration
    module Readers
      define_variant_readers(
        {as_query_compute_configuration, Variants::QueryComputeConfiguration, AWS::CleanRooms::WorkerComputeConfiguration},
        {as_job_compute_configuration, Variants::JobComputeConfiguration, AWS::CleanRooms::ProtectedJobComputeConfiguration::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class QueryComputeConfiguration
        getter value : AWS::CleanRooms::WorkerComputeConfiguration

        def initialize(@value : AWS::CleanRooms::WorkerComputeConfiguration)
        end

        include Readers
        override_variant_reader(as_query_compute_configuration, AWS::CleanRooms::WorkerComputeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::WorkerComputeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies the compute configuration for the PySpark job that populates
      # the intermediate table.
      class JobComputeConfiguration
        getter value : AWS::CleanRooms::ProtectedJobComputeConfiguration::Type

        def initialize(@value : AWS::CleanRooms::ProtectedJobComputeConfiguration::Type)
        end

        include Readers
        override_variant_reader(as_job_compute_configuration, AWS::CleanRooms::ProtectedJobComputeConfiguration::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedJobComputeConfiguration.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::CleanRooms::ProtectedJobComputeConfiguration.to_json(value, json)
        end
      end
    end

    alias Type = Variants::QueryComputeConfiguration | Variants::JobComputeConfiguration | Unknown

    define_variant_factories(
      {query_compute_configuration, QueryComputeConfiguration, AWS::CleanRooms::WorkerComputeConfiguration},
      {job_compute_configuration, JobComputeConfiguration, AWS::CleanRooms::ProtectedJobComputeConfiguration::Type},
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
                 when "queryComputeConfiguration" then Variants::QueryComputeConfiguration.new(pull)
                 when "jobComputeConfiguration"   then Variants::JobComputeConfiguration.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IntermediateTableComputeConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IntermediateTableComputeConfiguration",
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
              in Variants::QueryComputeConfiguration then "queryComputeConfiguration"
              in Variants::JobComputeConfiguration   then "jobComputeConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::IntermediateTableComputeConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::IntermediateTableComputeConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::IntermediateTableComputeConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::IntermediateTableComputeConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::IntermediateTableComputeConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about a base table that an intermediate table
  # depends on.
  class IntermediateTableDependency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the dependency table.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the dependency table.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the dependency table.
    member type_ : (AWS::CleanRooms::BaseTableDependencyType | ::String), "type", converter: AWS::CleanRooms::Converters::BaseTableDependencyType, required: true

    # **Required.**
    # The type of dependency, either direct or indirect. A direct dependency
    # is a table explicitly referenced in the stored query. An indirect
    # dependency is a table referenced through another intermediate table.
    member parent_type : (AWS::CleanRooms::BaseTableParentType | ::String), "parentType", converter: AWS::CleanRooms::Converters::BaseTableParentType, required: true

    # **Required.**
    # The Amazon Web Services account ID of the member who owns the
    # dependency table.
    member creator_account_id : ::String, "creatorAccountId", required: true

    define_shape_methods
  end

  # Contains the privacy constraints inherited from parent tables for an
  # intermediate table version.
  class IntermediateTableInheritedConstraints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The inherited additional analyses constraint.
    member additional_analyses : AWS::CleanRooms::InheritedAdditionalAnalyses, "additionalAnalyses"

    # The inherited allowed additional analyses constraint.
    member allowed_additional_analyses : AWS::CleanRooms::InheritedAllowedAdditionalAnalyses, "allowedAdditionalAnalyses"

    # The inherited allowed result receivers constraint.
    member allowed_result_receivers : AWS::CleanRooms::InheritedAllowedResultReceivers, "allowedResultReceivers"

    # The inherited disallowed output columns constraint.
    member disallowed_output_columns : AWS::CleanRooms::InheritedDisallowedOutputColumns, "disallowedOutputColumns"

    define_shape_methods
  end

  # Contains the output configuration of an intermediate table when a
  # protected query populates it.
  class IntermediateTableOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the intermediate table.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the intermediate table.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the intermediate table.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Contains the schema definition of an intermediate table.
  class IntermediateTableSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of columns in the intermediate table schema.
    member columns : ::Array(AWS::CleanRooms::Column), "columns", required: true

    define_shape_methods
  end

  # Contains the schema type properties for an intermediate table.
  class IntermediateTableSchemaTypeProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the intermediate table.
    member intermediate_table_id : ::String, "intermediateTableId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::IntermediateTableStatus, IntermediateTableStatus,
    {Created, "CREATED", ""},
    {PopulateStarted, "POPULATE_STARTED", ""},
    {PopulateSuccess, "POPULATE_SUCCESS", ""},
    {PopulateFailed, "POPULATE_FAILED", ""},
    {DisallowedByDataProvider, "DISALLOWED_BY_DATA_PROVIDER", ""},
    {BaseTableRemoved, "BASE_TABLE_REMOVED", ""},
    {RetentionPeriodExpired, "RETENTION_PERIOD_EXPIRED", ""},
  )

  # Contains summary information about an intermediate table.
  class IntermediateTableSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the intermediate table.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the intermediate table.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the intermediate table.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the membership that contains the
    # intermediate table.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The unique identifier of the membership that contains the intermediate
    # table.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collaboration that contains the
    # intermediate table.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The unique identifier of the collaboration that contains the
    # intermediate table.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The time the intermediate table was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the intermediate table was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the intermediate table.
    member status : (AWS::CleanRooms::IntermediateTableStatus | ::String), "status", converter: AWS::CleanRooms::Converters::IntermediateTableStatus, required: true

    # The description of the intermediate table.
    member description : ::String, "description"

    # The number of days that populated data is retained before expiring.
    member retention_in_days : ::Int32, "retentionInDays"

    # The types of analysis rules associated with the intermediate table.
    member analysis_rule_types : ::Array((AWS::CleanRooms::IntermediateTableAnalysisRuleType | ::String)), "analysisRuleTypes", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::IntermediateTableAnalysisRuleType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::IntermediateTableVersionStatus, IntermediateTableVersionStatus,
    {PopulateStarted, "POPULATE_STARTED", ""},
    {PopulateSuccess, "POPULATE_SUCCESS", ""},
    {PopulateFailed, "POPULATE_FAILED", ""},
    {RetentionPeriodExpired, "RETENTION_PERIOD_EXPIRED", ""},
  )

  # Contains summary information about a version of an intermediate table.
  class IntermediateTableVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the version.
    member version_id : ::String, "versionId", required: true

    # **Required.**
    # The unique identifier of the intermediate table that this version
    # belongs to.
    member table_id : ::String, "tableId", required: true

    # **Required.**
    # The time the version was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The identifier of the protected query that created this version.
    member analysis_id : ::String, "analysisId", required: true

    # **Required.**
    # The status of the version.
    member status : (AWS::CleanRooms::IntermediateTableVersionStatus | ::String), "status", converter: AWS::CleanRooms::Converters::IntermediateTableVersionStatus, required: true

    # **Required.**
    # The type of analysis that created this version.
    member analysis_type : (AWS::CleanRooms::PopulateIntermediateTableAnalysisType | ::String), "analysisType", converter: AWS::CleanRooms::Converters::PopulateIntermediateTableAnalysisType, required: true

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt this
    # version's data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The time when this version expires based on the retention period.
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Unexpected error during processing of request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # An object representing the collaboration member's payment
  # responsibilities set by the collaboration creator for query and job
  # compute costs.
  class JobComputePaymentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the collaboration creator has configured the
    # collaboration member to pay for query and job compute costs (`TRUE`)
    # or has not configured the collaboration member to pay for query and
    # job compute costs (`FALSE`).
    #
    # One or more members can be configured as payer candidates for query
    # and job compute costs.
    #
    # An error is returned if the collaboration creator sets a `FALSE` value
    # for the member who can run queries and jobs.
    member is_responsible : ::Bool, "isResponsible", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::JobType, JobType,
    {Batch, "BATCH", ""},
    {Incremental, "INCREMENTAL", ""},
    {DeleteOnly, "DELETE_ONLY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::JoinOperator, JoinOperator,
    {Or, "OR", ""},
    {And, "AND", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::JoinRequiredOption, JoinRequiredOption,
    {QueryRunner, "QUERY_RUNNER", ""},
  )

  class ListAnalysisLogExportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the membership to list analysis log exports
    # for. Currently accepts the membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # A filter on the unique identifier of the protected query that the
    # analysis logs were exported for.
    member analysis_identifier : ::String, "analysisIdentifier", ignore_serialize: true, http: {location: :query, wire: "analysisIdentifier"}

    # A filter on the status of the analysis log export.
    member status : (AWS::CleanRooms::AnalysisLogExportStatus | ::String), "status", converter: AWS::CleanRooms::Converters::AnalysisLogExportStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAnalysisLogExportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of analysis log exports.
    member analysis_log_exports : ::Array(AWS::CleanRooms::AnalysisLogExportSummary), "analysisLogExports", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAnalysisTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for a membership resource.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAnalysisTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lists analysis template metadata.
    member analysis_template_summaries : ::Array(AWS::CleanRooms::AnalysisTemplateSummary), "analysisTemplateSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollaborationAnalysisTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the collaboration that the analysis templates
    # belong to. Currently accepts collaboration ID.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListCollaborationAnalysisTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metadata of the analysis template within a collaboration.
    member collaboration_analysis_template_summaries : ::Array(AWS::CleanRooms::CollaborationAnalysisTemplateSummary), "collaborationAnalysisTemplateSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollaborationChangeRequestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the collaboration that the change request is made
    # against.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # A filter to only return change requests with the specified status.
    member status : (AWS::CleanRooms::ChangeRequestStatus | ::String), "status", converter: AWS::CleanRooms::Converters::ChangeRequestStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListCollaborationChangeRequestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of collaboration change request summaries.
    member collaboration_change_request_summaries : ::Array(AWS::CleanRooms::CollaborationChangeRequestSummary), "collaborationChangeRequestSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollaborationConfiguredAudienceModelAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the collaboration that the configured audience
    # model association belongs to. Accepts a collaboration ID.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListCollaborationConfiguredAudienceModelAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metadata of the configured audience model association within a
    # collaboration.
    member collaboration_configured_audience_model_association_summaries : ::Array(AWS::CleanRooms::CollaborationConfiguredAudienceModelAssociationSummary), "collaborationConfiguredAudienceModelAssociationSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollaborationIdNamespaceAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the collaboration that contains the ID
    # namespace associations that you want to retrieve.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call. Service
    # chooses a default if it has not been set. Service may return a
    # nextToken even if the maximum results has not been met.>
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListCollaborationIdNamespaceAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary information of the collaboration ID namespace associations
    # that you requested.
    member collaboration_id_namespace_association_summaries : ::Array(AWS::CleanRooms::CollaborationIdNamespaceAssociationSummary), "collaborationIdNamespaceAssociationSummaries", required: true

    # The token value provided to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollaborationPrivacyBudgetTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for one of your collaborations.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListCollaborationPrivacyBudgetTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array that summarizes the collaboration privacy budget templates.
    # The summary includes collaboration information, creation information,
    # the privacy budget type.
    member collaboration_privacy_budget_template_summaries : ::Array(AWS::CleanRooms::CollaborationPrivacyBudgetTemplateSummary), "collaborationPrivacyBudgetTemplateSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollaborationPrivacyBudgetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for one of your collaborations.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # Specifies the type of the privacy budget.
    member privacy_budget_type : (AWS::CleanRooms::PrivacyBudgetType | ::String), "privacyBudgetType", converter: AWS::CleanRooms::Converters::PrivacyBudgetType, ignore_serialize: true, required: true, http: {location: :query, wire: "privacyBudgetType"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The Amazon Resource Name (ARN) of the Configured Table Association
    # (ConfiguredTableAssociation) used to filter privacy budgets.
    member access_budget_resource_arn : ::String, "accessBudgetResourceArn", ignore_serialize: true, http: {location: :query, wire: "accessBudgetResourceArn"}

    define_shape_methods
  end

  class ListCollaborationPrivacyBudgetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summaries of the collaboration privacy budgets.
    member collaboration_privacy_budget_summaries : ::Array(AWS::CleanRooms::CollaborationPrivacyBudgetSummary), "collaborationPrivacyBudgetSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollaborationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The caller's status in a collaboration.
    member member_status : (AWS::CleanRooms::FilterableMemberStatus | ::String), "memberStatus", converter: AWS::CleanRooms::Converters::FilterableMemberStatus, ignore_serialize: true, http: {location: :query, wire: "memberStatus"}

    define_shape_methods
  end

  class ListCollaborationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of collaborations.
    member collaboration_list : ::Array(AWS::CleanRooms::CollaborationSummary), "collaborationList", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConfiguredAudienceModelAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for a membership that contains the configured
    # audience model associations that you want to retrieve.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListConfiguredAudienceModelAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summaries of the configured audience model associations that you
    # requested.
    member configured_audience_model_association_summaries : ::Array(AWS::CleanRooms::ConfiguredAudienceModelAssociationSummary), "configuredAudienceModelAssociationSummaries", required: true

    # The token value provided to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConfiguredTableAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the membership to list configured table
    # associations for. Currently accepts the membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListConfiguredTableAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The retrieved list of configured table associations.
    member configured_table_association_summaries : ::Array(AWS::CleanRooms::ConfiguredTableAssociationSummary), "configuredTableAssociationSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConfiguredTablesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListConfiguredTablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configured tables listed by the request.
    member configured_table_summaries : ::Array(AWS::CleanRooms::ConfiguredTableSummary), "configuredTableSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIdMappingTablesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership that contains the ID mapping
    # tables that you want to view.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call. Service
    # chooses a default if it has not been set. Service may return a
    # nextToken even if the maximum results has not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListIdMappingTablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary information of the ID mapping tables that you requested.
    member id_mapping_table_summaries : ::Array(AWS::CleanRooms::IdMappingTableSummary), "idMappingTableSummaries", required: true

    # The token value provided to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIdNamespaceAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership that contains the ID namespace
    # association that you want to view.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call. Service
    # chooses a default if it has not been set. Service may return a
    # nextToken even if the maximum results has not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListIdNamespaceAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary information of the ID namespace associations that you
    # requested.
    member id_namespace_association_summaries : ::Array(AWS::CleanRooms::IdNamespaceAssociationSummary), "idNamespaceAssociationSummaries", required: true

    # The token value provided to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIntermediateTableVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership that contains the intermediate
    # table.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The unique identifier of the intermediate table for which to list
    # versions.
    member intermediate_table_identifier : ::String, "intermediateTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "intermediateTableIdentifier"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListIntermediateTableVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of intermediate table version summaries.
    member intermediate_table_version_summaries : ::Array(AWS::CleanRooms::IntermediateTableVersionSummary), "intermediateTableVersionSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIntermediateTablesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership for which to list intermediate
    # tables.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListIntermediateTablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of intermediate table summaries.
    member intermediate_table_summaries : ::Array(AWS::CleanRooms::IntermediateTableSummary), "intermediateTableSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the collaboration in which the members are listed.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of members returned by the ListMembers operation.
    member member_summaries : ::Array(AWS::CleanRooms::MemberSummary), "memberSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMembershipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A filter which will return only memberships in the specified status.
    member status : (AWS::CleanRooms::MembershipStatus | ::String), "status", converter: AWS::CleanRooms::Converters::MembershipStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListMembershipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of memberships returned from the ListMemberships operation.
    member membership_summaries : ::Array(AWS::CleanRooms::MembershipSummary), "membershipSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPrivacyBudgetTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for one of your memberships for a collaboration.
    # The privacy budget templates are retrieved from the collaboration that
    # this membership belongs to. Accepts a membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListPrivacyBudgetTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array that summarizes the privacy budget templates. The summary
    # includes collaboration information, creation information, and privacy
    # budget type.
    member privacy_budget_template_summaries : ::Array(AWS::CleanRooms::PrivacyBudgetTemplateSummary), "privacyBudgetTemplateSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPrivacyBudgetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for one of your memberships for a collaboration.
    # The privacy budget is retrieved from the collaboration that this
    # membership belongs to. Accepts a membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The privacy budget type.
    member privacy_budget_type : (AWS::CleanRooms::PrivacyBudgetType | ::String), "privacyBudgetType", converter: AWS::CleanRooms::Converters::PrivacyBudgetType, ignore_serialize: true, required: true, http: {location: :query, wire: "privacyBudgetType"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The Amazon Resource Name (ARN) of the access budget resource to filter
    # privacy budgets by.
    member access_budget_resource_arn : ::String, "accessBudgetResourceArn", ignore_serialize: true, http: {location: :query, wire: "accessBudgetResourceArn"}

    define_shape_methods
  end

  class ListPrivacyBudgetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array that summarizes the privacy budgets. The summary includes
    # collaboration information, membership information, privacy budget
    # template information, and privacy budget details.
    member privacy_budget_summaries : ::Array(AWS::CleanRooms::PrivacyBudgetSummary), "privacyBudgetSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProtectedJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the membership in the collaboration.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # A filter on the status of the protected job.
    member status : (AWS::CleanRooms::ProtectedJobStatus | ::String), "status", converter: AWS::CleanRooms::Converters::ProtectedJobStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListProtectedJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of protected job summaries.
    member protected_jobs : ::Array(AWS::CleanRooms::ProtectedJobSummary), "protectedJobs", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProtectedQueriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the membership in the collaboration.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # A filter on the status of the protected query.
    member status : (AWS::CleanRooms::ProtectedQueryStatus | ::String), "status", converter: AWS::CleanRooms::Converters::ProtectedQueryStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListProtectedQueriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of protected queries.
    member protected_queries : ::Array(AWS::CleanRooms::ProtectedQuerySummary), "protectedQueries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSchemasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the collaboration that the schema belongs to.
    # Currently accepts a collaboration ID.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # If present, filter schemas by schema type.
    member schema_type : (AWS::CleanRooms::SchemaType | ::String), "schemaType", converter: AWS::CleanRooms::Converters::SchemaType, ignore_serialize: true, http: {location: :query, wire: "schemaType"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned for an API request
    # call. The service chooses a default number if you don't set one. The
    # service might return a `nextToken` even if the `maxResults` value has
    # not been met.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSchemasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The retrieved list of schemas.
    member schema_summaries : ::Array(AWS::CleanRooms::SchemaSummary), "schemaSummaries", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource you want
    # to list tags on.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A map of objects specifying each key name and value.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::LogExportAnalysisType, LogExportAnalysisType,
    {ProtectedQuery, "PROTECTED_QUERY", ""},
  )

  # The ML member abilities for a collaboration member.
  class MLMemberAbilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The custom ML member abilities for a collaboration member.
    member custom_ml_member_abilities : ::Array((AWS::CleanRooms::CustomMLMemberAbility | ::String)), "customMLMemberAbilities", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::CustomMLMemberAbility), required: true

    define_shape_methods
  end

  # An object representing the collaboration member's machine learning
  # payment responsibilities set by the collaboration creator.
  class MLPaymentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The payment responsibilities accepted by the member for model
    # training.
    member model_training : AWS::CleanRooms::ModelTrainingPaymentConfig, "modelTraining"

    # The payment responsibilities accepted by the member for model
    # inference.
    member model_inference : AWS::CleanRooms::ModelInferencePaymentConfig, "modelInference"

    # The payment configuration for machine learning synthetic data
    # generation.
    member synthetic_data_generation : AWS::CleanRooms::SyntheticDataGenerationPaymentConfig, "syntheticDataGeneration"

    define_shape_methods
  end

  # Parameters that control the generation of synthetic data for machine
  # learning, including privacy settings and column classification details.
  class MLSyntheticDataParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The epsilon value for differential privacy when generating synthetic
    # data. Lower values provide stronger privacy guarantees but may reduce
    # data utility.
    member epsilon : ::Float64, "epsilon", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The maximum acceptable score for membership inference attack
    # vulnerability. Synthetic data generation fails if the score for the
    # resulting data exceeds this threshold.
    member max_membership_inference_attack_score : ::Float64, "maxMembershipInferenceAttackScore", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Classification details for data columns that specify how each column
    # should be treated during synthetic data generation.
    member column_classification : AWS::CleanRooms::ColumnClassificationDetails, "columnClassification", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::MemberAbility, MemberAbility,
    {CanQuery, "CAN_QUERY", ""},
    {CanReceiveResults, "CAN_RECEIVE_RESULTS", ""},
    {CanRunJob, "CAN_RUN_JOB", ""},
    {CanExportQueryAnalysisLog, "CAN_EXPORT_QUERY_ANALYSIS_LOG", ""},
  )

  # Specifies changes to collaboration membership, including adding new
  # members with their abilities and display names.
  class MemberChangeSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account ID of the member to add to the
    # collaboration.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The abilities granted to the collaboration member. These determine
    # what actions the member can perform within the collaboration.
    #
    # **Note:**
    #
    # The following values are currently not supported: `CAN_QUERY` and
    # `CAN_RUN_JOB`.
    #
    # Set the value of `memberAbilities` to `[]` to allow a member to
    # contribute data.
    #
    # Set the value of `memberAbilities` to `[CAN_RECEIVE_RESULTS]` to allow
    # a member to contribute data and receive results.
    #
    # Set the value of `memberAbilities` to
    # `[CAN_EXPORT_QUERY_ANALYSIS_LOG]` so that the member can export the
    # analysis logs for a protected query. Having this ability isn't
    # sufficient on its own: You can export logs only for queries that you
    # ran or paid for.
    member member_abilities : ::Array((AWS::CleanRooms::MemberAbility | ::String)), "memberAbilities", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::MemberAbility), required: true

    member ml_member_abilities : AWS::CleanRooms::MLMemberAbilities, "mlMemberAbilities"

    member payment_configuration : AWS::CleanRooms::PaymentConfiguration, "paymentConfiguration"

    # Specifies the display name that will be shown for this member in the
    # collaboration. While this field is required when inviting new members,
    # it becomes optional when modifying abilities of existing collaboration
    # members.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  # Basic metadata used to construct a new member.
  class MemberSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier used to reference members of the collaboration.
    # Currently only supports Amazon Web Services account ID.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The abilities granted to the collaboration member.
    member member_abilities : ::Array((AWS::CleanRooms::MemberAbility | ::String)), "memberAbilities", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::MemberAbility), required: true

    # **Required.**
    # The member's display name.
    member display_name : ::String, "displayName", required: true

    # The ML abilities granted to the collaboration member.
    member ml_member_abilities : AWS::CleanRooms::MLMemberAbilities, "mlMemberAbilities"

    # The collaboration member's payment responsibilities set by the
    # collaboration creator.
    #
    # If the collaboration creator hasn't speciﬁed anyone as the member
    # paying for query compute costs, then the member who can query is the
    # default payer.
    member payment_configuration : AWS::CleanRooms::PaymentConfiguration, "paymentConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::MemberStatus, MemberStatus,
    {Invited, "INVITED", ""},
    {Active, "ACTIVE", ""},
    {Left, "LEFT", ""},
    {Removed, "REMOVED", ""},
  )

  # The member object listed by the request.
  class MemberSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier used to reference members of the collaboration.
    # Currently only supports Amazon Web Services account ID.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The status of the member.
    member status : (AWS::CleanRooms::MemberStatus | ::String), "status", converter: AWS::CleanRooms::Converters::MemberStatus, required: true

    # **Required.**
    # The member's display name.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The abilities granted to the collaboration member.
    member abilities : ::Array((AWS::CleanRooms::MemberAbility | ::String)), "abilities", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::MemberAbility), required: true

    # **Required.**
    # The time when the member was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the member metadata was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The collaboration member's payment responsibilities set by the
    # collaboration creator.
    member payment_configuration : AWS::CleanRooms::PaymentConfiguration, "paymentConfiguration", required: true

    # Provides a summary of the ML abilities for the collaboration member.
    member ml_abilities : AWS::CleanRooms::MLMemberAbilities, "mlAbilities"

    # The unique ID for the member's associated membership, if present.
    member membership_id : ::String, "membershipId"

    # The unique ARN for the member's associated membership, if present.
    member membership_arn : ::String, "membershipArn"

    define_shape_methods
  end

  # The membership object.
  class Membership
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the membership.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique ARN for the membership.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique ARN for the membership's associated collaboration.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The unique ID for the membership's collaboration.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The identifier used to reference members of the collaboration.
    # Currently only supports Amazon Web Services account ID.
    member collaboration_creator_account_id : ::String, "collaborationCreatorAccountId", required: true

    # **Required.**
    # The display name of the collaboration creator.
    member collaboration_creator_display_name : ::String, "collaborationCreatorDisplayName", required: true

    # **Required.**
    # The name of the membership's collaboration.
    member collaboration_name : ::String, "collaborationName", required: true

    # **Required.**
    # The time when the membership was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the membership metadata was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the membership.
    member status : (AWS::CleanRooms::MembershipStatus | ::String), "status", converter: AWS::CleanRooms::Converters::MembershipStatus, required: true

    # **Required.**
    # The abilities granted to the collaboration member.
    member member_abilities : ::Array((AWS::CleanRooms::MemberAbility | ::String)), "memberAbilities", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::MemberAbility), required: true

    # **Required.**
    # An indicator as to whether query logging has been enabled or disabled
    # for the membership.
    #
    # When `ENABLED`, Clean Rooms logs details about queries run within this
    # collaboration and those logs can be viewed in Amazon CloudWatch Logs.
    # The default value is `DISABLED`.
    member query_log_status : (AWS::CleanRooms::MembershipQueryLogStatus | ::String), "queryLogStatus", converter: AWS::CleanRooms::Converters::MembershipQueryLogStatus, required: true

    # **Required.**
    # The payment responsibilities accepted by the collaboration member.
    member payment_configuration : AWS::CleanRooms::MembershipPaymentConfiguration, "paymentConfiguration", required: true

    # Specifies the ML member abilities that are granted to a collaboration
    # member.
    member ml_member_abilities : AWS::CleanRooms::MLMemberAbilities, "mlMemberAbilities"

    # An indicator as to whether job logging has been enabled or disabled
    # for the collaboration.
    #
    # When `ENABLED`, Clean Rooms logs details about jobs run within this
    # collaboration and those logs can be viewed in Amazon CloudWatch Logs.
    # The default value is `DISABLED`.
    member job_log_status : (AWS::CleanRooms::MembershipJobLogStatus | ::String), "jobLogStatus", converter: AWS::CleanRooms::Converters::MembershipJobLogStatus

    # The default protected query result configuration as specified by the
    # member who can receive results.
    member default_result_configuration : AWS::CleanRooms::MembershipProtectedQueryResultConfiguration, "defaultResultConfiguration"

    # The default job result configuration for the membership.
    member default_job_result_configuration : AWS::CleanRooms::MembershipProtectedJobResultConfiguration, "defaultJobResultConfiguration"

    # An indicator as to whether Amazon CloudWatch metrics are enabled for
    # the membership.
    #
    # When `true`, metrics about query execution are collected in Amazon
    # CloudWatch.
    member is_metrics_enabled : ::Bool, "isMetricsEnabled"

    define_shape_methods
  end

  # An object representing the payment responsibilities accepted by the
  # collaboration member for query and job compute costs.
  class MembershipJobComputePaymentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the collaboration member has accepted to pay for job
    # compute costs (`TRUE`) or has not accepted to pay for query and job
    # compute costs (`FALSE`).
    #
    # There can be one or more members who are designated as payer
    # candidates for queries and jobs.
    #
    # An error message is returned for the following reasons:
    #
    # - If you set the value to `FALSE` but you are responsible to pay for
    #   query and job compute costs.
    # - If you set the value to `TRUE` but you are not responsible to pay
    #   for query and job compute costs.
    member is_responsible : ::Bool, "isResponsible", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::MembershipJobLogStatus, MembershipJobLogStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # An object representing the collaboration member's machine learning
  # payment responsibilities set by the collaboration creator.
  class MembershipMLPaymentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The payment responsibilities accepted by the member for model
    # training.
    member model_training : AWS::CleanRooms::MembershipModelTrainingPaymentConfig, "modelTraining"

    # The payment responsibilities accepted by the member for model
    # inference.
    member model_inference : AWS::CleanRooms::MembershipModelInferencePaymentConfig, "modelInference"

    # The payment configuration for synthetic data generation for this
    # machine learning membership.
    member synthetic_data_generation : AWS::CleanRooms::MembershipSyntheticDataGenerationPaymentConfig, "syntheticDataGeneration"

    define_shape_methods
  end

  # An object representing the collaboration member's model inference
  # payment responsibilities set by the collaboration creator.
  class MembershipModelInferencePaymentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the collaboration member has accepted to pay for
    # model inference costs (`TRUE`) or has not accepted to pay for model
    # inference costs (`FALSE`).
    #
    # If the collaboration creator has not specified anyone to pay for model
    # inference costs, then the member who can query is the default payer.
    #
    # An error message is returned for the following reasons:
    #
    # - If you set the value to `FALSE` but you are responsible to pay for
    #   model inference costs.
    # - If you set the value to `TRUE` but you are not responsible to pay
    #   for model inference costs.
    member is_responsible : ::Bool, "isResponsible", required: true

    define_shape_methods
  end

  # An object representing the collaboration member's model training payment
  # responsibilities set by the collaboration creator.
  class MembershipModelTrainingPaymentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the collaboration member has accepted to pay for
    # model training costs (`TRUE`) or has not accepted to pay for model
    # training costs (`FALSE`).
    #
    # If the collaboration creator has not specified anyone to pay for model
    # training costs, then the member who can query is the default payer.
    #
    # An error message is returned for the following reasons:
    #
    # - If you set the value to `FALSE` but you are responsible to pay for
    #   model training costs.
    # - If you set the value to `TRUE` but you are not responsible to pay
    #   for model training costs.
    member is_responsible : ::Bool, "isResponsible", required: true

    define_shape_methods
  end

  # An object representing the payment responsibilities accepted by the
  # collaboration member.
  class MembershipPaymentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The payment responsibilities accepted by the collaboration member for
    # query compute costs.
    member query_compute : AWS::CleanRooms::MembershipQueryComputePaymentConfig, "queryCompute", required: true

    # The payment responsibilities accepted by the collaboration member for
    # machine learning costs.
    member machine_learning : AWS::CleanRooms::MembershipMLPaymentConfig, "machineLearning"

    # The payment responsibilities accepted by the collaboration member for
    # job compute costs.
    member job_compute : AWS::CleanRooms::MembershipJobComputePaymentConfig, "jobCompute"

    define_shape_methods
  end

  # Contains configurations for protected job results.
  module MembershipProtectedJobOutputConfiguration
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::CleanRooms::ProtectedJobS3OutputConfigurationInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains the configuration to write the job results to S3.
      class S3
        getter value : AWS::CleanRooms::ProtectedJobS3OutputConfigurationInput

        def initialize(@value : AWS::CleanRooms::ProtectedJobS3OutputConfigurationInput)
        end

        include Readers
        override_variant_reader(as_s3, AWS::CleanRooms::ProtectedJobS3OutputConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedJobS3OutputConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Unknown

    define_variant_factories(
      {s3, S3, AWS::CleanRooms::ProtectedJobS3OutputConfigurationInput},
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
                 when "s3" then Variants::S3.new(pull)
                 else           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MembershipProtectedJobOutputConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MembershipProtectedJobOutputConfiguration",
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
              in Variants::S3 then "s3"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::MembershipProtectedJobOutputConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::MembershipProtectedJobOutputConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::MembershipProtectedJobOutputConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::MembershipProtectedJobOutputConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::MembershipProtectedJobOutputConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains configurations for protected job results.
  class MembershipProtectedJobResultConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The output configuration for a protected job result.
    member output_configuration : AWS::CleanRooms::MembershipProtectedJobOutputConfiguration::Type, "outputConfiguration", converter: AWS::CleanRooms::MembershipProtectedJobOutputConfiguration, required: true

    # **Required.**
    # The unique ARN for an IAM role that is used by Clean Rooms to write
    # protected job results to the result location, given by the member who
    # can receive results.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # Contains configurations for protected query results.
  module MembershipProtectedQueryOutputConfiguration
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::CleanRooms::ProtectedQueryS3OutputConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class S3
        getter value : AWS::CleanRooms::ProtectedQueryS3OutputConfiguration

        def initialize(@value : AWS::CleanRooms::ProtectedQueryS3OutputConfiguration)
        end

        include Readers
        override_variant_reader(as_s3, AWS::CleanRooms::ProtectedQueryS3OutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedQueryS3OutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Unknown

    define_variant_factories(
      {s3, S3, AWS::CleanRooms::ProtectedQueryS3OutputConfiguration},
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
                 when "s3" then Variants::S3.new(pull)
                 else           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MembershipProtectedQueryOutputConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MembershipProtectedQueryOutputConfiguration",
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
              in Variants::S3 then "s3"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::MembershipProtectedQueryOutputConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::MembershipProtectedQueryOutputConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::MembershipProtectedQueryOutputConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::MembershipProtectedQueryOutputConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::MembershipProtectedQueryOutputConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains configurations for protected query results.
  class MembershipProtectedQueryResultConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration for protected query results.
    member output_configuration : AWS::CleanRooms::MembershipProtectedQueryOutputConfiguration::Type, "outputConfiguration", converter: AWS::CleanRooms::MembershipProtectedQueryOutputConfiguration, required: true

    # The unique ARN for an IAM role that is used by Clean Rooms to write
    # protected query results to the result location, given by the member
    # who can receive results.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  # An object representing the payment responsibilities accepted by the
  # collaboration member for query compute costs.
  class MembershipQueryComputePaymentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the collaboration member has accepted to pay for
    # query compute costs (`TRUE`) or has not accepted to pay for query
    # compute costs (`FALSE`).
    #
    # If the collaboration creator has not specified anyone to pay for query
    # compute costs, then the member who can query is the default payer.
    #
    # An error message is returned for the following reasons:
    #
    # - If you set the value to `FALSE` but you are responsible to pay for
    #   query compute costs.
    # - If you set the value to `TRUE` but you are not responsible to pay
    #   for query compute costs.
    member is_responsible : ::Bool, "isResponsible", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::MembershipQueryLogStatus, MembershipQueryLogStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::MembershipStatus, MembershipStatus,
    {Active, "ACTIVE", ""},
    {Removed, "REMOVED", ""},
    {CollaborationDeleted, "COLLABORATION_DELETED", ""},
  )

  # The membership object listed by the request.
  class MembershipSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID for the membership's collaboration.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique ARN for the membership.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique ARN for the membership's associated collaboration.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The unique ID for the membership's collaboration.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The identifier of the Amazon Web Services principal that created the
    # collaboration. Currently only supports Amazon Web Services account ID.
    member collaboration_creator_account_id : ::String, "collaborationCreatorAccountId", required: true

    # **Required.**
    # The display name of the collaboration creator.
    member collaboration_creator_display_name : ::String, "collaborationCreatorDisplayName", required: true

    # **Required.**
    # The name for the membership's collaboration.
    member collaboration_name : ::String, "collaborationName", required: true

    # **Required.**
    # The time when the membership was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the membership metadata was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the membership.
    member status : (AWS::CleanRooms::MembershipStatus | ::String), "status", converter: AWS::CleanRooms::Converters::MembershipStatus, required: true

    # **Required.**
    # The abilities granted to the collaboration member.
    member member_abilities : ::Array((AWS::CleanRooms::MemberAbility | ::String)), "memberAbilities", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::MemberAbility), required: true

    # **Required.**
    # The payment responsibilities accepted by the collaboration member.
    member payment_configuration : AWS::CleanRooms::MembershipPaymentConfiguration, "paymentConfiguration", required: true

    # Provides a summary of the ML abilities for the collaboration member.
    member ml_member_abilities : AWS::CleanRooms::MLMemberAbilities, "mlMemberAbilities"

    define_shape_methods
  end

  # Configuration for payment for synthetic data generation in a membership.
  class MembershipSyntheticDataGenerationPaymentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates if this membership is responsible for paying for synthetic
    # data generation.
    member is_responsible : ::Bool, "isResponsible", required: true

    define_shape_methods
  end

  # An object representing the collaboration member's model inference
  # payment responsibilities set by the collaboration creator.
  class ModelInferencePaymentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the collaboration creator has configured the
    # collaboration member to pay for model inference costs (`TRUE`) or has
    # not configured the collaboration member to pay for model inference
    # costs (`FALSE`).
    #
    # One or more members can be configured as payer candidates for model
    # inference costs.
    #
    # If the collaboration creator hasn't specified anyone as the member
    # paying for model inference costs, then the member who can query is the
    # default payer.
    member is_responsible : ::Bool, "isResponsible", required: true

    define_shape_methods
  end

  # An object representing the collaboration member's model training payment
  # responsibilities set by the collaboration creator.
  class ModelTrainingPaymentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the collaboration creator has configured the
    # collaboration member to pay for model training costs (`TRUE`) or has
    # not configured the collaboration member to pay for model training
    # costs (`FALSE`).
    #
    # One or more members can be configured as payer candidates for model
    # training costs.
    #
    # If the collaboration creator hasn't specified anyone as the member
    # paying for model training costs, then the member who can query is the
    # default payer.
    member is_responsible : ::Bool, "isResponsible", required: true

    define_shape_methods
  end

  # Specifies the minimum number of distinct identities for an individual
  # output column. This value overrides the table-wide
  # `minimumIdentityCount` that you set in `AggregationThreshold`.
  class OutputColumnThreshold
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the output column that the override applies to. You can
    # specify each column only once.
    member output_column_name : ::String, "outputColumnName", required: true

    # **Required.**
    # The minimum number of distinct identities that each query output group
    # must represent for this column. Specify 0 to exempt the column from
    # the threshold, or a value of 2 or greater to enforce a threshold.
    member minimum_identity_count : ::Int32, "minimumIdentityCount", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ParameterType, ParameterType,
    {Smallint, "SMALLINT", ""},
    {Integer, "INTEGER", ""},
    {Bigint, "BIGINT", ""},
    {Decimal, "DECIMAL", ""},
    {Real, "REAL", ""},
    {DoublePrecision, "DOUBLE_PRECISION", ""},
    {Boolean, "BOOLEAN", ""},
    {Char, "CHAR", ""},
    {Varchar, "VARCHAR", ""},
    {Date, "DATE", ""},
    {Timestamp, "TIMESTAMP", ""},
    {Timestamptz, "TIMESTAMPTZ", ""},
    {Time, "TIME", ""},
    {Timetz, "TIMETZ", ""},
    {Varbyte, "VARBYTE", ""},
    {Binary, "BINARY", ""},
    {Byte, "BYTE", ""},
    {Character, "CHARACTER", ""},
    {Double, "DOUBLE", ""},
    {Float, "FLOAT", ""},
    {Int, "INT", ""},
    {Long, "LONG", ""},
    {Numeric, "NUMERIC", ""},
    {Short, "SHORT", ""},
    {String, "STRING", ""},
    {TimestampLtz, "TIMESTAMP_LTZ", ""},
    {TimestampNtz, "TIMESTAMP_NTZ", ""},
    {Tinyint, "TINYINT", ""},
  )

  # An object representing the collaboration member's payment
  # responsibilities set by the collaboration creator.
  class PaymentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The collaboration member's payment responsibilities set by the
    # collaboration creator for query compute costs.
    member query_compute : AWS::CleanRooms::QueryComputePaymentConfig, "queryCompute", required: true

    # An object representing the collaboration member's machine learning
    # payment responsibilities set by the collaboration creator.
    member machine_learning : AWS::CleanRooms::MLPaymentConfig, "machineLearning"

    # The compute configuration for the job.
    member job_compute : AWS::CleanRooms::JobComputePaymentConfig, "jobCompute"

    define_shape_methods
  end

  class PopulateIdMappingTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the ID mapping table that you want to
    # populate.
    member id_mapping_table_identifier : ::String, "idMappingTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "idMappingTableIdentifier"}

    # **Required.**
    # The unique identifier of the membership that contains the ID mapping
    # table that you want to populate.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # The job type of the rule-based ID mapping job. Valid values include:
    #
    # `INCREMENTAL`: Processes only new or changed data since the last job
    # run. This is the default job type if the ID mapping workflow was
    # created in Entity Resolution with `incrementalRunConfig` specified.
    #
    # `BATCH`: Processes all data from the input source, regardless of
    # previous job runs. This is the default job type if the ID mapping
    # workflow was created in Entity Resolution but `incrementalRunConfig`
    # wasn't specified.
    #
    # `DELETE_ONLY`: Processes only deletion requests from
    # `BatchDeleteUniqueId`, which is set in Entity Resolution.
    #
    # For more information about `incrementalRunConfig` and
    # `BatchDeleteUniqueId`, see the [Entity Resolution API
    # Reference](https://docs.aws.amazon.com/entityresolution/latest/apireference/Welcome.html).
    member job_type : (AWS::CleanRooms::JobType | ::String), "jobType", converter: AWS::CleanRooms::Converters::JobType

    define_shape_methods
  end

  class PopulateIdMappingTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the mapping job that will populate the ID
    # mapping table.
    member id_mapping_job_id : ::String, "idMappingJobId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::PopulateIntermediateTableAnalysisType, PopulateIntermediateTableAnalysisType,
    {Query, "QUERY", ""},
    {Job, "JOB", ""},
  )

  class PopulateIntermediateTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the intermediate table to populate.
    member intermediate_table_identifier : ::String, "intermediateTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "intermediateTableIdentifier"}

    # **Required.**
    # The unique identifier of the membership that contains the intermediate
    # table.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # The runtime parameter values that override the defaults in the stored
    # query.
    member parameters : ::Hash(::String, ::String), "parameters"

    # The compute configuration for the population query execution.
    member compute_configuration : AWS::CleanRooms::IntermediateTableComputeConfiguration::Type, "computeConfiguration", converter: AWS::CleanRooms::IntermediateTableComputeConfiguration

    # The account ID of the member that pays for the analysis compute costs.
    member analysis_payer_account_id : ::String, "analysisPayerAccountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intermediate_table_identifier="
      @intermediate_table_identifier.inspect(io)
      io << ", membership_identifier="
      @membership_identifier.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", compute_configuration="
      @compute_configuration.inspect(io)
      io << ", analysis_payer_account_id="
      @analysis_payer_account_id.inspect(io)
      io << ">"
    end
  end

  class PopulateIntermediateTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the protected query execution that populated the
    # intermediate table.
    member analysis_id : ::String, "analysisId", required: true

    # **Required.**
    # The type of analysis performed to populate the intermediate table.
    member analysis_type : (AWS::CleanRooms::PopulateIntermediateTableAnalysisType | ::String), "analysisType", converter: AWS::CleanRooms::Converters::PopulateIntermediateTableAnalysisType, required: true

    # **Required.**
    # The unique identifier of the version created by this population
    # operation.
    member version_id : ::String, "versionId", required: true

    define_shape_methods
  end

  # Contains the configuration that defines the analysis used to populate an
  # intermediate table.
  module PopulationAnalysisConfiguration
    module Readers
      define_variant_readers(
        {as_sql_parameters, Variants::SqlParameters, AWS::CleanRooms::PopulationAnalysisSqlParameters},
        {as_job_parameters, Variants::JobParameters, AWS::CleanRooms::PopulationAnalysisJobParameters},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The SQL parameters for the population analysis, including the query
      # string or analysis template ARN.
      class SqlParameters
        getter value : AWS::CleanRooms::PopulationAnalysisSqlParameters

        def initialize(@value : AWS::CleanRooms::PopulationAnalysisSqlParameters)
        end

        include Readers
        override_variant_reader(as_sql_parameters, AWS::CleanRooms::PopulationAnalysisSqlParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::PopulationAnalysisSqlParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies the PySpark job parameters for the population analysis. Use
      # `jobParameters` instead of `sqlParameters` when you populate the
      # intermediate table with results from a PySpark job.
      class JobParameters
        getter value : AWS::CleanRooms::PopulationAnalysisJobParameters

        def initialize(@value : AWS::CleanRooms::PopulationAnalysisJobParameters)
        end

        include Readers
        override_variant_reader(as_job_parameters, AWS::CleanRooms::PopulationAnalysisJobParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::PopulationAnalysisJobParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SqlParameters | Variants::JobParameters | Unknown

    define_variant_factories(
      {sql_parameters, SqlParameters, AWS::CleanRooms::PopulationAnalysisSqlParameters},
      {job_parameters, JobParameters, AWS::CleanRooms::PopulationAnalysisJobParameters},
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
                 when "sqlParameters" then Variants::SqlParameters.new(pull)
                 when "jobParameters" then Variants::JobParameters.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PopulationAnalysisConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PopulationAnalysisConfiguration",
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
              in Variants::SqlParameters then "sqlParameters"
              in Variants::JobParameters then "jobParameters"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::PopulationAnalysisConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::PopulationAnalysisConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::PopulationAnalysisConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::PopulationAnalysisConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::PopulationAnalysisConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the PySpark job parameters used to populate an intermediate
  # table, including the ARN of the analysis template that defines the job.
  # Use these parameters instead of SQL parameters when the analysis you use
  # to populate the intermediate table is a PySpark analysis template.
  class PopulationAnalysisJobParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the ARN of the PySpark analysis template that populates the
    # intermediate table. Provide this ARN in `jobParameters` when you
    # populate the intermediate table with results from a PySpark job.
    member analysis_template_arn : ::String, "analysisTemplateArn", required: true

    define_shape_methods
  end

  # Contains the SQL parameters used to populate an intermediate table.
  class PopulationAnalysisSqlParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The SQL query string used to populate the intermediate table.
    member query_string : ::String, "queryString"

    # The Amazon Resource Name (ARN) of the analysis template to use for
    # populating the intermediate table.
    member analysis_template_arn : ::String, "analysisTemplateArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_string="
      io << "[REDACTED]"
      io << ", analysis_template_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PreviewPrivacyImpactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for one of your memberships for a collaboration.
    # Accepts a membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # Specifies the desired epsilon and noise parameters to preview.
    member parameters : AWS::CleanRooms::PreviewPrivacyImpactParametersInput::Type, "parameters", converter: AWS::CleanRooms::PreviewPrivacyImpactParametersInput, required: true

    define_shape_methods
  end

  class PreviewPrivacyImpactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An estimate of the number of aggregation functions that the member who
    # can query can run given the epsilon and noise parameters. This does
    # not change the privacy budget.
    member privacy_impact : AWS::CleanRooms::PrivacyImpact::Type, "privacyImpact", converter: AWS::CleanRooms::PrivacyImpact, required: true

    define_shape_methods
  end

  # Specifies the updated epsilon and noise parameters to preview. The preview
  # allows you to see how the maximum number of each type of aggregation
  # function would change with the new parameters.
  module PreviewPrivacyImpactParametersInput
    module Readers
      define_variant_readers(
        {as_differential_privacy, Variants::DifferentialPrivacy, AWS::CleanRooms::DifferentialPrivacyPreviewParametersInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An array that specifies the epsilon and noise parameters.
      class DifferentialPrivacy
        getter value : AWS::CleanRooms::DifferentialPrivacyPreviewParametersInput

        def initialize(@value : AWS::CleanRooms::DifferentialPrivacyPreviewParametersInput)
        end

        include Readers
        override_variant_reader(as_differential_privacy, AWS::CleanRooms::DifferentialPrivacyPreviewParametersInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::DifferentialPrivacyPreviewParametersInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DifferentialPrivacy | Unknown

    define_variant_factories(
      {differential_privacy, DifferentialPrivacy, AWS::CleanRooms::DifferentialPrivacyPreviewParametersInput},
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
                 when "differentialPrivacy" then Variants::DifferentialPrivacy.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PreviewPrivacyImpactParametersInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PreviewPrivacyImpactParametersInput",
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
              in Variants::DifferentialPrivacy then "differentialPrivacy"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::PreviewPrivacyImpactParametersInput::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::PreviewPrivacyImpactParametersInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::PreviewPrivacyImpactParametersInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::PreviewPrivacyImpactParametersInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::PreviewPrivacyImpactParametersInput.to_json(__v, json) } }
        end
      end
    end
  end

  # The epsilon parameter value and number of each aggregation function that
  # you can perform.
  module PrivacyBudget
    module Readers
      define_variant_readers(
        {as_differential_privacy, Variants::DifferentialPrivacy, AWS::CleanRooms::DifferentialPrivacyPrivacyBudget},
        {as_access_budget, Variants::AccessBudget, AWS::CleanRooms::AccessBudget},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object that specifies the epsilon parameter and the utility in
      # terms of total aggregations, as well as the remaining aggregations
      # available.
      class DifferentialPrivacy
        getter value : AWS::CleanRooms::DifferentialPrivacyPrivacyBudget

        def initialize(@value : AWS::CleanRooms::DifferentialPrivacyPrivacyBudget)
        end

        include Readers
        override_variant_reader(as_differential_privacy, AWS::CleanRooms::DifferentialPrivacyPrivacyBudget)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::DifferentialPrivacyPrivacyBudget.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Access budget information associated with this privacy budget.
      class AccessBudget
        getter value : AWS::CleanRooms::AccessBudget

        def initialize(@value : AWS::CleanRooms::AccessBudget)
        end

        include Readers
        override_variant_reader(as_access_budget, AWS::CleanRooms::AccessBudget)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AccessBudget.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DifferentialPrivacy | Variants::AccessBudget | Unknown

    define_variant_factories(
      {differential_privacy, DifferentialPrivacy, AWS::CleanRooms::DifferentialPrivacyPrivacyBudget},
      {access_budget, AccessBudget, AWS::CleanRooms::AccessBudget},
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
                 when "differentialPrivacy" then Variants::DifferentialPrivacy.new(pull)
                 when "accessBudget"        then Variants::AccessBudget.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrivacyBudget",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrivacyBudget",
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
              in Variants::DifferentialPrivacy then "differentialPrivacy"
              in Variants::AccessBudget        then "accessBudget"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::PrivacyBudget::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::PrivacyBudget.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::PrivacyBudget.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::PrivacyBudget.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::PrivacyBudget.to_json(__v, json) } }
        end
      end
    end
  end

  # An array that summaries the specified privacy budget. This summary
  # includes collaboration information, creation information, membership
  # information, and privacy budget information.
  class PrivacyBudgetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the privacy budget.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique identifier of the privacy budget template.
    member privacy_budget_template_id : ::String, "privacyBudgetTemplateId", required: true

    # **Required.**
    # The ARN of the privacy budget template.
    member privacy_budget_template_arn : ::String, "privacyBudgetTemplateArn", required: true

    # **Required.**
    # The identifier for a membership resource.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the member who created the privacy
    # budget summary.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The unique identifier of the collaboration that contains this privacy
    # budget.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The ARN of the collaboration that contains this privacy budget.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # Specifies the type of the privacy budget.
    member type_ : (AWS::CleanRooms::PrivacyBudgetType | ::String), "type", converter: AWS::CleanRooms::Converters::PrivacyBudgetType, required: true

    # **Required.**
    # The time at which the privacy budget was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which the privacy budget was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The provided privacy budget.
    member budget : AWS::CleanRooms::PrivacyBudget::Type, "budget", converter: AWS::CleanRooms::PrivacyBudget, required: true

    define_shape_methods
  end

  # An object that defines the privacy budget template.
  class PrivacyBudgetTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the privacy budget template.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the privacy budget template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The identifier for a membership resource.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the member who created the privacy
    # budget template.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The unique ID of the collaboration that contains this privacy budget
    # template.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The ARN of the collaboration that contains this privacy budget
    # template.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The time at which the privacy budget template was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which the privacy budget template was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Specifies the type of the privacy budget template.
    member privacy_budget_type : (AWS::CleanRooms::PrivacyBudgetType | ::String), "privacyBudgetType", converter: AWS::CleanRooms::Converters::PrivacyBudgetType, required: true

    # **Required.**
    # How often the privacy budget refreshes.
    #
    # **Important:**
    #
    # If you plan to regularly bring new data into the collaboration, use
    # `CALENDAR_MONTH` to automatically get a new privacy budget for the
    # collaboration every calendar month. Choosing this option allows
    # arbitrary amounts of information to be revealed about rows of the data
    # when repeatedly queried across refreshes. Avoid choosing this if the
    # same rows will be repeatedly queried between privacy budget refreshes.
    member auto_refresh : (AWS::CleanRooms::PrivacyBudgetTemplateAutoRefresh | ::String), "autoRefresh", converter: AWS::CleanRooms::Converters::PrivacyBudgetTemplateAutoRefresh, required: true

    # **Required.**
    # Specifies the epsilon and noise parameters for the privacy budget
    # template.
    member parameters : AWS::CleanRooms::PrivacyBudgetTemplateParametersOutput::Type, "parameters", converter: AWS::CleanRooms::PrivacyBudgetTemplateParametersOutput, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::PrivacyBudgetTemplateAutoRefresh, PrivacyBudgetTemplateAutoRefresh,
    {CalendarMonth, "CALENDAR_MONTH", ""},
    {None, "NONE", ""},
  )

  # The epsilon and noise parameters that you want to use for the privacy
  # budget template.
  module PrivacyBudgetTemplateParametersInput
    module Readers
      define_variant_readers(
        {as_differential_privacy, Variants::DifferentialPrivacy, AWS::CleanRooms::DifferentialPrivacyTemplateParametersInput},
        {as_access_budget, Variants::AccessBudget, AWS::CleanRooms::AccessBudgetsPrivacyTemplateParametersInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object that specifies the epsilon and noise parameters.
      class DifferentialPrivacy
        getter value : AWS::CleanRooms::DifferentialPrivacyTemplateParametersInput

        def initialize(@value : AWS::CleanRooms::DifferentialPrivacyTemplateParametersInput)
        end

        include Readers
        override_variant_reader(as_differential_privacy, AWS::CleanRooms::DifferentialPrivacyTemplateParametersInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::DifferentialPrivacyTemplateParametersInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Access budget configuration for the privacy budget template input,
      # enabling integration with access budget functionality.
      class AccessBudget
        getter value : AWS::CleanRooms::AccessBudgetsPrivacyTemplateParametersInput

        def initialize(@value : AWS::CleanRooms::AccessBudgetsPrivacyTemplateParametersInput)
        end

        include Readers
        override_variant_reader(as_access_budget, AWS::CleanRooms::AccessBudgetsPrivacyTemplateParametersInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AccessBudgetsPrivacyTemplateParametersInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DifferentialPrivacy | Variants::AccessBudget | Unknown

    define_variant_factories(
      {differential_privacy, DifferentialPrivacy, AWS::CleanRooms::DifferentialPrivacyTemplateParametersInput},
      {access_budget, AccessBudget, AWS::CleanRooms::AccessBudgetsPrivacyTemplateParametersInput},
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
                 when "differentialPrivacy" then Variants::DifferentialPrivacy.new(pull)
                 when "accessBudget"        then Variants::AccessBudget.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrivacyBudgetTemplateParametersInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrivacyBudgetTemplateParametersInput",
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
              in Variants::DifferentialPrivacy then "differentialPrivacy"
              in Variants::AccessBudget        then "accessBudget"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::PrivacyBudgetTemplateParametersInput::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::PrivacyBudgetTemplateParametersInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::PrivacyBudgetTemplateParametersInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::PrivacyBudgetTemplateParametersInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::PrivacyBudgetTemplateParametersInput.to_json(__v, json) } }
        end
      end
    end
  end

  # The epsilon and noise parameters that were used in the privacy budget
  # template.
  module PrivacyBudgetTemplateParametersOutput
    module Readers
      define_variant_readers(
        {as_differential_privacy, Variants::DifferentialPrivacy, AWS::CleanRooms::DifferentialPrivacyTemplateParametersOutput},
        {as_access_budget, Variants::AccessBudget, AWS::CleanRooms::AccessBudgetsPrivacyTemplateParametersOutput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The epsilon and noise parameters.
      class DifferentialPrivacy
        getter value : AWS::CleanRooms::DifferentialPrivacyTemplateParametersOutput

        def initialize(@value : AWS::CleanRooms::DifferentialPrivacyTemplateParametersOutput)
        end

        include Readers
        override_variant_reader(as_differential_privacy, AWS::CleanRooms::DifferentialPrivacyTemplateParametersOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::DifferentialPrivacyTemplateParametersOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Access budget configuration returned from the privacy budget template,
      # containing the configured access budget settings.
      class AccessBudget
        getter value : AWS::CleanRooms::AccessBudgetsPrivacyTemplateParametersOutput

        def initialize(@value : AWS::CleanRooms::AccessBudgetsPrivacyTemplateParametersOutput)
        end

        include Readers
        override_variant_reader(as_access_budget, AWS::CleanRooms::AccessBudgetsPrivacyTemplateParametersOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AccessBudgetsPrivacyTemplateParametersOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DifferentialPrivacy | Variants::AccessBudget | Unknown

    define_variant_factories(
      {differential_privacy, DifferentialPrivacy, AWS::CleanRooms::DifferentialPrivacyTemplateParametersOutput},
      {access_budget, AccessBudget, AWS::CleanRooms::AccessBudgetsPrivacyTemplateParametersOutput},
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
                 when "differentialPrivacy" then Variants::DifferentialPrivacy.new(pull)
                 when "accessBudget"        then Variants::AccessBudget.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrivacyBudgetTemplateParametersOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrivacyBudgetTemplateParametersOutput",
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
              in Variants::DifferentialPrivacy then "differentialPrivacy"
              in Variants::AccessBudget        then "accessBudget"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::PrivacyBudgetTemplateParametersOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::PrivacyBudgetTemplateParametersOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::PrivacyBudgetTemplateParametersOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::PrivacyBudgetTemplateParametersOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::PrivacyBudgetTemplateParametersOutput.to_json(__v, json) } }
        end
      end
    end
  end

  # A summary of the privacy budget template. The summary includes
  # membership information, collaboration information, and creation
  # information.
  class PrivacyBudgetTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the privacy budget template.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the privacy budget template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The identifier for a membership resource.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the member who created the privacy
    # budget template.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The unique ID of the collaboration that contains this privacy budget
    # template.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The ARN of the collaboration that contains this privacy budget
    # template.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The type of the privacy budget template.
    member privacy_budget_type : (AWS::CleanRooms::PrivacyBudgetType | ::String), "privacyBudgetType", converter: AWS::CleanRooms::Converters::PrivacyBudgetType, required: true

    # **Required.**
    # The time at which the privacy budget template was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which the privacy budget template was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The epsilon and noise parameters that you want to update in the privacy
  # budget template.
  module PrivacyBudgetTemplateUpdateParameters
    module Readers
      define_variant_readers(
        {as_differential_privacy, Variants::DifferentialPrivacy, AWS::CleanRooms::DifferentialPrivacyTemplateUpdateParameters},
        {as_access_budget, Variants::AccessBudget, AWS::CleanRooms::AccessBudgetsPrivacyTemplateUpdateParameters},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object that specifies the new values for the epsilon and noise
      # parameters.
      class DifferentialPrivacy
        getter value : AWS::CleanRooms::DifferentialPrivacyTemplateUpdateParameters

        def initialize(@value : AWS::CleanRooms::DifferentialPrivacyTemplateUpdateParameters)
        end

        include Readers
        override_variant_reader(as_differential_privacy, AWS::CleanRooms::DifferentialPrivacyTemplateUpdateParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::DifferentialPrivacyTemplateUpdateParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The new access budget configuration that completely replaces the
      # existing access budget settings in the privacy budget template.
      class AccessBudget
        getter value : AWS::CleanRooms::AccessBudgetsPrivacyTemplateUpdateParameters

        def initialize(@value : AWS::CleanRooms::AccessBudgetsPrivacyTemplateUpdateParameters)
        end

        include Readers
        override_variant_reader(as_access_budget, AWS::CleanRooms::AccessBudgetsPrivacyTemplateUpdateParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AccessBudgetsPrivacyTemplateUpdateParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DifferentialPrivacy | Variants::AccessBudget | Unknown

    define_variant_factories(
      {differential_privacy, DifferentialPrivacy, AWS::CleanRooms::DifferentialPrivacyTemplateUpdateParameters},
      {access_budget, AccessBudget, AWS::CleanRooms::AccessBudgetsPrivacyTemplateUpdateParameters},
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
                 when "differentialPrivacy" then Variants::DifferentialPrivacy.new(pull)
                 when "accessBudget"        then Variants::AccessBudget.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrivacyBudgetTemplateUpdateParameters",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrivacyBudgetTemplateUpdateParameters",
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
              in Variants::DifferentialPrivacy then "differentialPrivacy"
              in Variants::AccessBudget        then "accessBudget"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::PrivacyBudgetTemplateUpdateParameters::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::PrivacyBudgetTemplateUpdateParameters.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::PrivacyBudgetTemplateUpdateParameters.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::PrivacyBudgetTemplateUpdateParameters.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::PrivacyBudgetTemplateUpdateParameters.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::PrivacyBudgetType, PrivacyBudgetType,
    {DifferentialPrivacy, "DIFFERENTIAL_PRIVACY", ""},
    {AccessBudget, "ACCESS_BUDGET", ""},
  )

  # Provides an estimate of the number of aggregation functions that the
  # member who can query can run given the epsilon and noise parameters.
  module PrivacyImpact
    module Readers
      define_variant_readers(
        {as_differential_privacy, Variants::DifferentialPrivacy, AWS::CleanRooms::DifferentialPrivacyPrivacyImpact},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object that lists the number and type of aggregation functions you
      # can perform.
      class DifferentialPrivacy
        getter value : AWS::CleanRooms::DifferentialPrivacyPrivacyImpact

        def initialize(@value : AWS::CleanRooms::DifferentialPrivacyPrivacyImpact)
        end

        include Readers
        override_variant_reader(as_differential_privacy, AWS::CleanRooms::DifferentialPrivacyPrivacyImpact)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::DifferentialPrivacyPrivacyImpact.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DifferentialPrivacy | Unknown

    define_variant_factories(
      {differential_privacy, DifferentialPrivacy, AWS::CleanRooms::DifferentialPrivacyPrivacyImpact},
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
                 when "differentialPrivacy" then Variants::DifferentialPrivacy.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrivacyImpact",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrivacyImpact",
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
              in Variants::DifferentialPrivacy then "differentialPrivacy"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::PrivacyImpact::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::PrivacyImpact.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::PrivacyImpact.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::PrivacyImpact.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::PrivacyImpact.to_json(__v, json) } }
        end
      end
    end
  end

  # The parameters for an Clean Rooms protected job.
  class ProtectedJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for a protected job instance.
    member id : ::String, "id", required: true

    # **Required.**
    # he identifier for the membership.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The ARN of the membership.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The creation time of the protected job.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the protected job.
    member status : (AWS::CleanRooms::ProtectedJobStatus | ::String), "status", converter: AWS::CleanRooms::Converters::ProtectedJobStatus, required: true

    # The job parameters for the protected job.
    member job_parameters : AWS::CleanRooms::ProtectedJobParameters, "jobParameters"

    # Contains any details needed to write the job results.
    member result_configuration : AWS::CleanRooms::ProtectedJobResultConfigurationOutput, "resultConfiguration"

    # The statistics of the protected job.
    member statistics : AWS::CleanRooms::ProtectedJobStatistics, "statistics"

    # The result of the protected job.
    member result : AWS::CleanRooms::ProtectedJobResult, "result"

    # The error from the protected job.
    member error : AWS::CleanRooms::ProtectedJobError, "error"

    # The compute configuration for the protected job.
    member compute_configuration : AWS::CleanRooms::ProtectedJobComputeConfiguration::Type, "computeConfiguration", converter: AWS::CleanRooms::ProtectedJobComputeConfiguration

    # The account ID of the member that pays for the job compute costs.
    member job_compute_payer_account_id : ::String, "jobComputePayerAccountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", membership_id="
      @membership_id.inspect(io)
      io << ", membership_arn="
      @membership_arn.inspect(io)
      io << ", create_time="
      @create_time.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", job_parameters="
      io << "[REDACTED]"
      io << ", result_configuration="
      @result_configuration.inspect(io)
      io << ", statistics="
      @statistics.inspect(io)
      io << ", result="
      @result.inspect(io)
      io << ", error="
      @error.inspect(io)
      io << ", compute_configuration="
      @compute_configuration.inspect(io)
      io << ", job_compute_payer_account_id="
      @job_compute_payer_account_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ProtectedJobAnalysisType, ProtectedJobAnalysisType,
    {DirectAnalysis, "DIRECT_ANALYSIS", ""},
  )

  # The configuration of the compute resources for a PySpark job.
  module ProtectedJobComputeConfiguration
    module Readers
      define_variant_readers(
        {as_worker, Variants::Worker, AWS::CleanRooms::ProtectedJobWorkerComputeConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The worker configuration for the compute environment.
      class Worker
        getter value : AWS::CleanRooms::ProtectedJobWorkerComputeConfiguration

        def initialize(@value : AWS::CleanRooms::ProtectedJobWorkerComputeConfiguration)
        end

        include Readers
        override_variant_reader(as_worker, AWS::CleanRooms::ProtectedJobWorkerComputeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedJobWorkerComputeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Worker | Unknown

    define_variant_factories(
      {worker, Worker, AWS::CleanRooms::ProtectedJobWorkerComputeConfiguration},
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
                 when "worker" then Variants::Worker.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProtectedJobComputeConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProtectedJobComputeConfiguration",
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
              in Variants::Worker then "worker"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ProtectedJobComputeConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ProtectedJobComputeConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ProtectedJobComputeConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ProtectedJobComputeConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ProtectedJobComputeConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The protected job configuration details.
  module ProtectedJobConfigurationDetails
    module Readers
      define_variant_readers(
        {as_direct_analysis_configuration_details, Variants::DirectAnalysisConfigurationDetails, AWS::CleanRooms::ProtectedJobDirectAnalysisConfigurationDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The details needed to configure the direct analysis.
      class DirectAnalysisConfigurationDetails
        getter value : AWS::CleanRooms::ProtectedJobDirectAnalysisConfigurationDetails

        def initialize(@value : AWS::CleanRooms::ProtectedJobDirectAnalysisConfigurationDetails)
        end

        include Readers
        override_variant_reader(as_direct_analysis_configuration_details, AWS::CleanRooms::ProtectedJobDirectAnalysisConfigurationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedJobDirectAnalysisConfigurationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DirectAnalysisConfigurationDetails | Unknown

    define_variant_factories(
      {direct_analysis_configuration_details, DirectAnalysisConfigurationDetails, AWS::CleanRooms::ProtectedJobDirectAnalysisConfigurationDetails},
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
                 when "directAnalysisConfigurationDetails" then Variants::DirectAnalysisConfigurationDetails.new(pull)
                 else                                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProtectedJobConfigurationDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProtectedJobConfigurationDetails",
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
              in Variants::DirectAnalysisConfigurationDetails then "directAnalysisConfigurationDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ProtectedJobConfigurationDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ProtectedJobConfigurationDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ProtectedJobConfigurationDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ProtectedJobConfigurationDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ProtectedJobConfigurationDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # The protected job direct analysis configuration details.
  class ProtectedJobDirectAnalysisConfigurationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The receiver account IDs.
    member receiver_account_ids : ::Array(::String), "receiverAccountIds"

    define_shape_methods
  end

  # Details of the error that caused the protected job to fail.
  class ProtectedJobError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of why the protected job failed.
    member message : ::String, "message", required: true

    # **Required.**
    # A code that identifies the category of the failure. Valid values are:
    #
    # - `MALFORMED_SCRIPT` – The job script or its execution environment
    #   is not valid (code, imports, entry point, virtual environment, or
    #   dependencies).
    # - `RESOURCE_NOT_FOUND` – A referenced resource doesn't exist.
    # - `INVALID_RESOURCE` – A referenced resource exists, but you can't
    #   use it because its configuration, state, or data is not valid.
    # - `RESOURCE_ACCESS_DENIED` – A required permission is missing for a
    #   data source or resource.
    # - `INSUFFICIENT_COMPUTE` – The job exceeded the available compute
    #   (memory, disk, or time).
    # - `TRANSIENT_ERROR` – A temporary condition caused the failure, such
    #   as throttling or a network interruption.
    # - `INTERNAL_ERROR` – Clean Rooms encountered an unexpected error. If
    #   the error persists, contact AWS Support.
    # - `UNKNOWN_ERROR` – The failure couldn't be classified.
    #
    # For more information about error codes, see
    # [https://docs.aws.amazon.com/clean-rooms/latest/userguide/error-codes.html](https://docs.aws.amazon.com/clean-rooms/latest/userguide/error-codes.html)
    # in the Clean Rooms User Guide.
    member code : ::String, "code", required: true

    # Contains information about whether running the same protected job
    # again might succeed.
    member retry : AWS::CleanRooms::RetryInfo, "retry"

    define_shape_methods
  end

  # The protected job member output configuration input.
  class ProtectedJobMemberOutputConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The account ID.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  # The protected job member output configuration output.
  class ProtectedJobMemberOutputConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account ID.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  # Contains details about the protected job output.
  module ProtectedJobOutput
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::CleanRooms::ProtectedJobS3Output},
        {as_member_list, Variants::MemberList, ::Array(AWS::CleanRooms::ProtectedJobSingleMemberOutput)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # If present, the output for a protected job with an `S3` output type.
      class S3
        getter value : AWS::CleanRooms::ProtectedJobS3Output

        def initialize(@value : AWS::CleanRooms::ProtectedJobS3Output)
        end

        include Readers
        override_variant_reader(as_s3, AWS::CleanRooms::ProtectedJobS3Output)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedJobS3Output.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The list of member Amazon Web Services account(s) that received the
      # results of the job.
      class MemberList
        getter value : ::Array(AWS::CleanRooms::ProtectedJobSingleMemberOutput)

        def initialize(@value : ::Array(AWS::CleanRooms::ProtectedJobSingleMemberOutput))
        end

        include Readers
        override_variant_reader(as_member_list, ::Array(AWS::CleanRooms::ProtectedJobSingleMemberOutput))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::CleanRooms::ProtectedJobSingleMemberOutput
          pull.read_array { arr << AWS::CleanRooms::ProtectedJobSingleMemberOutput.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Variants::MemberList | Unknown

    define_variant_factories(
      {s3, S3, AWS::CleanRooms::ProtectedJobS3Output},
      {member_list, MemberList, ::Array(AWS::CleanRooms::ProtectedJobSingleMemberOutput)},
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
                 when "s3"         then Variants::S3.new(pull)
                 when "memberList" then Variants::MemberList.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProtectedJobOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProtectedJobOutput",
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
              in Variants::S3         then "s3"
              in Variants::MemberList then "memberList"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ProtectedJobOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ProtectedJobOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ProtectedJobOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ProtectedJobOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ProtectedJobOutput.to_json(__v, json) } }
        end
      end
    end
  end

  # The protected job output configuration input.
  module ProtectedJobOutputConfigurationInput
    module Readers
      define_variant_readers(
        {as_member, Variants::Member, AWS::CleanRooms::ProtectedJobMemberOutputConfigurationInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The member of the protected job output configuration input.
      class Member
        getter value : AWS::CleanRooms::ProtectedJobMemberOutputConfigurationInput

        def initialize(@value : AWS::CleanRooms::ProtectedJobMemberOutputConfigurationInput)
        end

        include Readers
        override_variant_reader(as_member, AWS::CleanRooms::ProtectedJobMemberOutputConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedJobMemberOutputConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Member | Unknown

    define_variant_factories(
      {member, Member, AWS::CleanRooms::ProtectedJobMemberOutputConfigurationInput},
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
                 when "member" then Variants::Member.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProtectedJobOutputConfigurationInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProtectedJobOutputConfigurationInput",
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
              in Variants::Member then "member"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ProtectedJobOutputConfigurationInput::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ProtectedJobOutputConfigurationInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ProtectedJobOutputConfigurationInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ProtectedJobOutputConfigurationInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ProtectedJobOutputConfigurationInput.to_json(__v, json) } }
        end
      end
    end
  end

  # The protected job output configuration output.
  module ProtectedJobOutputConfigurationOutput
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::CleanRooms::ProtectedJobS3OutputConfigurationOutput},
        {as_member, Variants::Member, AWS::CleanRooms::ProtectedJobMemberOutputConfigurationOutput},
        {as_intermediate_table, Variants::IntermediateTable, AWS::CleanRooms::IntermediateTableOutputConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # If present, the output for a protected job with an `S3` output type.
      class S3
        getter value : AWS::CleanRooms::ProtectedJobS3OutputConfigurationOutput

        def initialize(@value : AWS::CleanRooms::ProtectedJobS3OutputConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_s3, AWS::CleanRooms::ProtectedJobS3OutputConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedJobS3OutputConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The member output configuration for a protected job.
      class Member
        getter value : AWS::CleanRooms::ProtectedJobMemberOutputConfigurationOutput

        def initialize(@value : AWS::CleanRooms::ProtectedJobMemberOutputConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_member, AWS::CleanRooms::ProtectedJobMemberOutputConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedJobMemberOutputConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies the intermediate table that the protected job populated,
      # identified by its ID, Amazon Resource Name (ARN), and name. This field
      # is present when the protected job was triggered by a
      # `PopulateIntermediateTable` operation.
      class IntermediateTable
        getter value : AWS::CleanRooms::IntermediateTableOutputConfiguration

        def initialize(@value : AWS::CleanRooms::IntermediateTableOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_intermediate_table, AWS::CleanRooms::IntermediateTableOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::IntermediateTableOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Variants::Member | Variants::IntermediateTable | Unknown

    define_variant_factories(
      {s3, S3, AWS::CleanRooms::ProtectedJobS3OutputConfigurationOutput},
      {member, Member, AWS::CleanRooms::ProtectedJobMemberOutputConfigurationOutput},
      {intermediate_table, IntermediateTable, AWS::CleanRooms::IntermediateTableOutputConfiguration},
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
                 when "s3"                then Variants::S3.new(pull)
                 when "member"            then Variants::Member.new(pull)
                 when "intermediateTable" then Variants::IntermediateTable.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProtectedJobOutputConfigurationOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProtectedJobOutputConfigurationOutput",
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
              in Variants::S3                then "s3"
              in Variants::Member            then "member"
              in Variants::IntermediateTable then "intermediateTable"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ProtectedJobOutputConfigurationOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ProtectedJobOutputConfigurationOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ProtectedJobOutputConfigurationOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ProtectedJobOutputConfigurationOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ProtectedJobOutputConfigurationOutput.to_json(__v, json) } }
        end
      end
    end
  end

  # The parameters for the protected job.
  class ProtectedJobParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the analysis template.
    member analysis_template_arn : ::String, "analysisTemplateArn", required: true

    # Runtime configuration values passed to the PySpark analysis script.
    # Parameter names and types must match those defined in the analysis
    # template.
    member parameters : ::Hash(::String, ::String), "parameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " analysis_template_arn="
      @analysis_template_arn.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The protected job receiver configuration.
  class ProtectedJobReceiverConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The analysis type for the protected job receiver configuration.
    member analysis_type : (AWS::CleanRooms::ProtectedJobAnalysisType | ::String), "analysisType", converter: AWS::CleanRooms::Converters::ProtectedJobAnalysisType, required: true

    # The configuration details for the protected job receiver.
    member configuration_details : AWS::CleanRooms::ProtectedJobConfigurationDetails::Type, "configurationDetails", converter: AWS::CleanRooms::ProtectedJobConfigurationDetails

    define_shape_methods
  end

  # Details about the job results.
  class ProtectedJobResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output of the protected job.
    member output : AWS::CleanRooms::ProtectedJobOutput::Type, "output", converter: AWS::CleanRooms::ProtectedJobOutput, required: true

    define_shape_methods
  end

  # The protected job result configuration input.
  class ProtectedJobResultConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The output configuration for a protected job result.
    member output_configuration : AWS::CleanRooms::ProtectedJobOutputConfigurationInput::Type, "outputConfiguration", converter: AWS::CleanRooms::ProtectedJobOutputConfigurationInput, required: true

    define_shape_methods
  end

  # The output configuration for a protected job result.
  class ProtectedJobResultConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output configuration.
    member output_configuration : AWS::CleanRooms::ProtectedJobOutputConfigurationOutput::Type, "outputConfiguration", converter: AWS::CleanRooms::ProtectedJobOutputConfigurationOutput, required: true

    define_shape_methods
  end

  # Contains output information for protected jobs with an S3 output type.
  class ProtectedJobS3Output
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 location for the protected job output.
    member location : ::String, "location", required: true

    define_shape_methods
  end

  # Contains input information for protected jobs with an S3 output type.
  class ProtectedJobS3OutputConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 bucket for job output.
    member bucket : ::String, "bucket", required: true

    # The file format of the protected job results. If you don't specify a
    # format, results are written as CSV.
    member result_format : (AWS::CleanRooms::ResultFormat | ::String), "resultFormat", converter: AWS::CleanRooms::Converters::ResultFormat

    # The S3 prefix to unload the protected job results.
    member key_prefix : ::String, "keyPrefix"

    define_shape_methods
  end

  # The output configuration for a protected job's S3 output.
  class ProtectedJobS3OutputConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 bucket for job output.
    member bucket : ::String, "bucket", required: true

    # The S3 prefix to unload the protected job results.
    member key_prefix : ::String, "keyPrefix"

    define_shape_methods
  end

  # Details about the member who received the job result.
  class ProtectedJobSingleMemberOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID of the member in the collaboration
    # who can receive results from analyses.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  # Contains statistics about the execution of the protected job.
  class ProtectedJobStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The duration of the protected job, from creation until job completion,
    # in milliseconds.
    member total_duration_in_millis : ::Int64, "totalDurationInMillis"

    # The billed resource utilization for the protected job.
    member billed_resource_utilization : AWS::CleanRooms::BilledJobResourceUtilization, "billedResourceUtilization"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ProtectedJobStatus, ProtectedJobStatus,
    {Submitted, "SUBMITTED", ""},
    {Started, "STARTED", ""},
    {Cancelled, "CANCELLED", ""},
    {Cancelling, "CANCELLING", ""},
    {Failed, "FAILED", ""},
    {Success, "SUCCESS", ""},
  )

  # The protected job summary for the objects listed by the request.
  class ProtectedJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the protected job.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique ID for the membership that initiated the protected job.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The unique ARN for the membership that initiated the protected job.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The time the protected job was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the protected job.
    member status : (AWS::CleanRooms::ProtectedJobStatus | ::String), "status", converter: AWS::CleanRooms::Converters::ProtectedJobStatus, required: true

    # **Required.**
    # The receiver configurations for the protected job.
    member receiver_configurations : ::Array(AWS::CleanRooms::ProtectedJobReceiverConfiguration), "receiverConfigurations", default: ::Array(AWS::CleanRooms::ProtectedJobReceiverConfiguration).new, required: true

    # The account ID of the member that pays for the job compute costs.
    member job_compute_payer_account_id : ::String, "jobComputePayerAccountId"

    # The intermediate table that the protected job populated. This field is
    # present when the protected job was triggered by a
    # `PopulateIntermediateTable` operation.
    member intermediate_table_configuration : AWS::CleanRooms::IntermediateTableOutputConfiguration, "intermediateTableConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ProtectedJobType, ProtectedJobType,
    {Pyspark, "PYSPARK", ""},
  )

  # The configuration of the compute resources for a PySpark job.
  class ProtectedJobWorkerComputeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The worker compute configuration type.
    member type_ : (AWS::CleanRooms::ProtectedJobWorkerComputeType | ::String), "type", converter: AWS::CleanRooms::Converters::ProtectedJobWorkerComputeType, required: true

    # **Required.**
    # The number of workers for a PySpark job.
    member number : ::Int32, "number", required: true

    # The configuration properties for the worker compute environment. These
    # properties allow you to customize the compute settings for your Clean
    # Rooms workloads.
    member properties : AWS::CleanRooms::WorkerComputeConfigurationProperties::Type, "properties", converter: AWS::CleanRooms::WorkerComputeConfigurationProperties

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ProtectedJobWorkerComputeType, ProtectedJobWorkerComputeType,
    {Cr1X, "CR.1X", ""},
    {Cr4X, "CR.4X", ""},
    {Cr8X, "CR.8X", ""},
  )

  # The parameters for an Clean Rooms protected query.
  class ProtectedQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for a protected query instance.
    member id : ::String, "id", required: true

    # **Required.**
    # The identifier for the membership.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The ARN of the membership.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The time at which the protected query was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the query.
    member status : (AWS::CleanRooms::ProtectedQueryStatus | ::String), "status", converter: AWS::CleanRooms::Converters::ProtectedQueryStatus, required: true

    # The protected query SQL parameters.
    member sql_parameters : AWS::CleanRooms::ProtectedQuerySQLParameters, "sqlParameters"

    # Contains any details needed to write the query results.
    member result_configuration : AWS::CleanRooms::ProtectedQueryResultConfiguration, "resultConfiguration"

    # Statistics about protected query execution.
    member statistics : AWS::CleanRooms::ProtectedQueryStatistics, "statistics"

    # The result of the protected query.
    member result : AWS::CleanRooms::ProtectedQueryResult, "result"

    # An error thrown by the protected query.
    member error : AWS::CleanRooms::ProtectedQueryError, "error"

    # The sensitivity parameters of the differential privacy results of the
    # protected query.
    member differential_privacy : AWS::CleanRooms::DifferentialPrivacyParameters, "differentialPrivacy"

    # The compute configuration for the protected query.
    member compute_configuration : AWS::CleanRooms::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::CleanRooms::ComputeConfiguration

    # The account ID of the member that pays for the query compute costs.
    member query_compute_payer_account_id : ::String, "queryComputePayerAccountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", membership_id="
      @membership_id.inspect(io)
      io << ", membership_arn="
      @membership_arn.inspect(io)
      io << ", create_time="
      @create_time.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", sql_parameters="
      io << "[REDACTED]"
      io << ", result_configuration="
      @result_configuration.inspect(io)
      io << ", statistics="
      @statistics.inspect(io)
      io << ", result="
      @result.inspect(io)
      io << ", error="
      @error.inspect(io)
      io << ", differential_privacy="
      @differential_privacy.inspect(io)
      io << ", compute_configuration="
      @compute_configuration.inspect(io)
      io << ", query_compute_payer_account_id="
      @query_compute_payer_account_id.inspect(io)
      io << ">"
    end
  end

  # Contains the output information for a protected query with a distribute
  # output configuration.
  #
  # This output type allows query results to be distributed to multiple
  # receivers, including S3 and collaboration members. It is only available
  # for queries using the Spark analytics engine.
  class ProtectedQueryDistributeOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member s3 : AWS::CleanRooms::ProtectedQueryS3Output, "s3"

    # Contains the output results for each member location specified in the
    # distribute output configuration. Each entry provides details about the
    # result distribution to a specific collaboration member.
    member member_list : ::Array(AWS::CleanRooms::ProtectedQuerySingleMemberOutput), "memberList"

    define_shape_methods
  end

  # Specifies the configuration for distributing protected query results to
  # multiple receivers, including S3 and collaboration members.
  class ProtectedQueryDistributeOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of locations where you want to distribute the protected query
    # results. Each location must specify either an S3 destination or a
    # collaboration member destination.
    #
    # **Important:**
    #
    # You can't specify more than one S3 location.
    #
    # You can't specify the query runner's account as a member location.
    #
    # You must include either an S3 or member output configuration for each
    # location, but not both.
    member locations : ::Array(AWS::CleanRooms::ProtectedQueryDistributeOutputConfigurationLocation::Type), "locations", converter: AWS::CleanRooms::ProtectedQueryDistributeOutputConfigurationLocation::JSONArrayConverter, required: true

    define_shape_methods
  end

  # Specifies where you'll distribute the results of your protected query. You
  # must configure either an S3 destination or a collaboration member
  # destination.
  module ProtectedQueryDistributeOutputConfigurationLocation
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::CleanRooms::ProtectedQueryS3OutputConfiguration},
        {as_member, Variants::Member, AWS::CleanRooms::ProtectedQueryMemberOutputConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class S3
        getter value : AWS::CleanRooms::ProtectedQueryS3OutputConfiguration

        def initialize(@value : AWS::CleanRooms::ProtectedQueryS3OutputConfiguration)
        end

        include Readers
        override_variant_reader(as_s3, AWS::CleanRooms::ProtectedQueryS3OutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedQueryS3OutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Member
        getter value : AWS::CleanRooms::ProtectedQueryMemberOutputConfiguration

        def initialize(@value : AWS::CleanRooms::ProtectedQueryMemberOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_member, AWS::CleanRooms::ProtectedQueryMemberOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedQueryMemberOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Variants::Member | Unknown

    define_variant_factories(
      {s3, S3, AWS::CleanRooms::ProtectedQueryS3OutputConfiguration},
      {member, Member, AWS::CleanRooms::ProtectedQueryMemberOutputConfiguration},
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
                 when "s3"     then Variants::S3.new(pull)
                 when "member" then Variants::Member.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProtectedQueryDistributeOutputConfigurationLocation",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProtectedQueryDistributeOutputConfigurationLocation",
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
              in Variants::S3     then "s3"
              in Variants::Member then "member"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ProtectedQueryDistributeOutputConfigurationLocation::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ProtectedQueryDistributeOutputConfigurationLocation.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ProtectedQueryDistributeOutputConfigurationLocation.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ProtectedQueryDistributeOutputConfigurationLocation.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ProtectedQueryDistributeOutputConfigurationLocation.to_json(__v, json) } }
        end
      end
    end
  end

  # Details of the error that caused the protected query to fail.
  class ProtectedQueryError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of why the protected query failed.
    member message : ::String, "message", required: true

    # **Required.**
    # A code that identifies the category of the failure. Valid values are:
    #
    # - `MALFORMED_QUERY` – The query is not valid (syntax, semantics,
    #   columns, or an unsupported operation).
    # - `RESOURCE_NOT_FOUND` – A referenced resource doesn't exist.
    # - `INVALID_RESOURCE` – A referenced resource exists, but you can't
    #   use it because its configuration, state, or data is not valid.
    # - `RESOURCE_ACCESS_DENIED` – A required permission is missing for a
    #   data source or resource.
    # - `INSUFFICIENT_COMPUTE` – The query exceeded the available compute
    #   (memory, disk, or time).
    # - `TRANSIENT_ERROR` – A temporary condition caused the failure, such
    #   as throttling or a network interruption.
    # - `INTERNAL_ERROR` – Clean Rooms encountered an unexpected error. If
    #   the error persists, contact AWS Support.
    # - `UNKNOWN_ERROR` – The failure couldn't be classified.
    #
    # For more information about error codes, see
    # [https://docs.aws.amazon.com/clean-rooms/latest/userguide/error-codes.html](https://docs.aws.amazon.com/clean-rooms/latest/userguide/error-codes.html)
    # in the Clean Rooms User Guide.
    member code : ::String, "code", required: true

    # Contains information about whether running the same protected query
    # again might succeed.
    member retry : AWS::CleanRooms::RetryInfo, "retry"

    define_shape_methods
  end

  # Contains configuration details for the protected query member output.
  class ProtectedQueryMemberOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the account.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  # Contains details about the protected query output.
  module ProtectedQueryOutput
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::CleanRooms::ProtectedQueryS3Output},
        {as_member_list, Variants::MemberList, ::Array(AWS::CleanRooms::ProtectedQuerySingleMemberOutput)},
        {as_distribute, Variants::Distribute, AWS::CleanRooms::ProtectedQueryDistributeOutput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # If present, the output for a protected query with an `S3` output type.
      class S3
        getter value : AWS::CleanRooms::ProtectedQueryS3Output

        def initialize(@value : AWS::CleanRooms::ProtectedQueryS3Output)
        end

        include Readers
        override_variant_reader(as_s3, AWS::CleanRooms::ProtectedQueryS3Output)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedQueryS3Output.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The list of member Amazon Web Services account(s) that received the
      # results of the query.
      class MemberList
        getter value : ::Array(AWS::CleanRooms::ProtectedQuerySingleMemberOutput)

        def initialize(@value : ::Array(AWS::CleanRooms::ProtectedQuerySingleMemberOutput))
        end

        include Readers
        override_variant_reader(as_member_list, ::Array(AWS::CleanRooms::ProtectedQuerySingleMemberOutput))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::CleanRooms::ProtectedQuerySingleMemberOutput
          pull.read_array { arr << AWS::CleanRooms::ProtectedQuerySingleMemberOutput.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains output information for protected queries that use a
      # `distribute` output type. This output type lets you send query results
      # to multiple locations - either to S3 or to collaboration members.
      #
      # **Note:**
      #
      # You can only use the `distribute` output type with the Spark analytics
      # engine.
      class Distribute
        getter value : AWS::CleanRooms::ProtectedQueryDistributeOutput

        def initialize(@value : AWS::CleanRooms::ProtectedQueryDistributeOutput)
        end

        include Readers
        override_variant_reader(as_distribute, AWS::CleanRooms::ProtectedQueryDistributeOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedQueryDistributeOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Variants::MemberList | Variants::Distribute | Unknown

    define_variant_factories(
      {s3, S3, AWS::CleanRooms::ProtectedQueryS3Output},
      {member_list, MemberList, ::Array(AWS::CleanRooms::ProtectedQuerySingleMemberOutput)},
      {distribute, Distribute, AWS::CleanRooms::ProtectedQueryDistributeOutput},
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
                 when "s3"         then Variants::S3.new(pull)
                 when "memberList" then Variants::MemberList.new(pull)
                 when "distribute" then Variants::Distribute.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProtectedQueryOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProtectedQueryOutput",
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
              in Variants::S3         then "s3"
              in Variants::MemberList then "memberList"
              in Variants::Distribute then "distribute"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ProtectedQueryOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ProtectedQueryOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ProtectedQueryOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ProtectedQueryOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ProtectedQueryOutput.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains configuration details for protected query output.
  module ProtectedQueryOutputConfiguration
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::CleanRooms::ProtectedQueryS3OutputConfiguration},
        {as_member, Variants::Member, AWS::CleanRooms::ProtectedQueryMemberOutputConfiguration},
        {as_distribute, Variants::Distribute, AWS::CleanRooms::ProtectedQueryDistributeOutputConfiguration},
        {as_intermediate_table, Variants::IntermediateTable, AWS::CleanRooms::IntermediateTableOutputConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Required configuration for a protected query with an `s3` output type.
      class S3
        getter value : AWS::CleanRooms::ProtectedQueryS3OutputConfiguration

        def initialize(@value : AWS::CleanRooms::ProtectedQueryS3OutputConfiguration)
        end

        include Readers
        override_variant_reader(as_s3, AWS::CleanRooms::ProtectedQueryS3OutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedQueryS3OutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Required configuration for a protected query with a `member` output
      # type.
      class Member
        getter value : AWS::CleanRooms::ProtectedQueryMemberOutputConfiguration

        def initialize(@value : AWS::CleanRooms::ProtectedQueryMemberOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_member, AWS::CleanRooms::ProtectedQueryMemberOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedQueryMemberOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Required configuration for a protected query with a `distribute`
      # output type.
      class Distribute
        getter value : AWS::CleanRooms::ProtectedQueryDistributeOutputConfiguration

        def initialize(@value : AWS::CleanRooms::ProtectedQueryDistributeOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_distribute, AWS::CleanRooms::ProtectedQueryDistributeOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ProtectedQueryDistributeOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The intermediate table output configuration, present when the
      # protected query was triggered by a populate operation.
      class IntermediateTable
        getter value : AWS::CleanRooms::IntermediateTableOutputConfiguration

        def initialize(@value : AWS::CleanRooms::IntermediateTableOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_intermediate_table, AWS::CleanRooms::IntermediateTableOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::IntermediateTableOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Variants::Member | Variants::Distribute | Variants::IntermediateTable | Unknown

    define_variant_factories(
      {s3, S3, AWS::CleanRooms::ProtectedQueryS3OutputConfiguration},
      {member, Member, AWS::CleanRooms::ProtectedQueryMemberOutputConfiguration},
      {distribute, Distribute, AWS::CleanRooms::ProtectedQueryDistributeOutputConfiguration},
      {intermediate_table, IntermediateTable, AWS::CleanRooms::IntermediateTableOutputConfiguration},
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
                 when "s3"                then Variants::S3.new(pull)
                 when "member"            then Variants::Member.new(pull)
                 when "distribute"        then Variants::Distribute.new(pull)
                 when "intermediateTable" then Variants::IntermediateTable.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProtectedQueryOutputConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProtectedQueryOutputConfiguration",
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
              in Variants::S3                then "s3"
              in Variants::Member            then "member"
              in Variants::Distribute        then "distribute"
              in Variants::IntermediateTable then "intermediateTable"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::ProtectedQueryOutputConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::ProtectedQueryOutputConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::ProtectedQueryOutputConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::ProtectedQueryOutputConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::ProtectedQueryOutputConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Details about the query results.
  class ProtectedQueryResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output of the protected query.
    member output : AWS::CleanRooms::ProtectedQueryOutput::Type, "output", converter: AWS::CleanRooms::ProtectedQueryOutput, required: true

    define_shape_methods
  end

  # Contains configurations for protected query results.
  class ProtectedQueryResultConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration for protected query results.
    member output_configuration : AWS::CleanRooms::ProtectedQueryOutputConfiguration::Type, "outputConfiguration", converter: AWS::CleanRooms::ProtectedQueryOutputConfiguration, required: true

    define_shape_methods
  end

  # Contains output information for protected queries with an S3 output
  # type.
  class ProtectedQueryS3Output
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 location of the result.
    member location : ::String, "location", required: true

    define_shape_methods
  end

  # Contains the configuration to write the query results to S3.
  class ProtectedQueryS3OutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Intended file format of the result.
    member result_format : (AWS::CleanRooms::ResultFormat | ::String), "resultFormat", converter: AWS::CleanRooms::Converters::ResultFormat, required: true

    # **Required.**
    # The S3 bucket to unload the protected query results.
    member bucket : ::String, "bucket", required: true

    # The S3 prefix to unload the protected query results.
    member key_prefix : ::String, "keyPrefix"

    # Indicates whether files should be output as a single file (`TRUE`) or
    # output as multiple files (`FALSE`). This parameter is only supported
    # for analyses with the Spark analytics engine.
    member single_file_output : ::Bool, "singleFileOutput"

    define_shape_methods
  end

  # The parameters for the SQL type Protected Query.
  class ProtectedQuerySQLParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The query string to be submitted.
    member query_string : ::String, "queryString"

    # The Amazon Resource Name (ARN) associated with the analysis template
    # within a collaboration.
    member analysis_template_arn : ::String, "analysisTemplateArn"

    # The protected query SQL parameters.
    member parameters : ::Hash(::String, ::String), "parameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_string="
      io << "[REDACTED]"
      io << ", analysis_template_arn="
      io << "[REDACTED]"
      io << ", parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about the member who received the query result.
  class ProtectedQuerySingleMemberOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID of the member in the collaboration
    # who can receive results for the query.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  # Contains statistics about the execution of the protected query.
  class ProtectedQueryStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The duration of the protected query, from creation until query
    # completion, in milliseconds.
    member total_duration_in_millis : ::Int64, "totalDurationInMillis"

    # The billed resource utilization.
    member billed_resource_utilization : AWS::CleanRooms::BilledResourceUtilization, "billedResourceUtilization"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ProtectedQueryStatus, ProtectedQueryStatus,
    {Submitted, "SUBMITTED", ""},
    {Started, "STARTED", ""},
    {Cancelled, "CANCELLED", ""},
    {Cancelling, "CANCELLING", ""},
    {Failed, "FAILED", ""},
    {Success, "SUCCESS", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # The protected query summary for the objects listed by the request.
  class ProtectedQuerySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the protected query.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique ID for the membership that initiated the protected query.
    member membership_id : ::String, "membershipId", required: true

    # **Required.**
    # The unique ARN for the membership that initiated the protected query.
    member membership_arn : ::String, "membershipArn", required: true

    # **Required.**
    # The time the protected query was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the protected query.
    member status : (AWS::CleanRooms::ProtectedQueryStatus | ::String), "status", converter: AWS::CleanRooms::Converters::ProtectedQueryStatus, required: true

    # **Required.**
    # The receiver configuration.
    member receiver_configurations : ::Array(AWS::CleanRooms::ReceiverConfiguration), "receiverConfigurations", default: ::Array(AWS::CleanRooms::ReceiverConfiguration).new, required: true

    # The account ID of the member that pays for the query compute costs.
    member query_compute_payer_account_id : ::String, "queryComputePayerAccountId"

    # The intermediate table configuration, present when the protected query
    # was triggered by a populate operation.
    member intermediate_table_configuration : AWS::CleanRooms::IntermediateTableOutputConfiguration, "intermediateTableConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ProtectedQueryType, ProtectedQueryType,
    {Sql, "SQL", ""},
  )

  # An object representing the collaboration member's payment
  # responsibilities set by the collaboration creator for query compute
  # costs.
  class QueryComputePaymentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the collaboration creator has configured the
    # collaboration member to pay for query compute costs (`TRUE`) or has
    # not configured the collaboration member to pay for query compute costs
    # (`FALSE`).
    #
    # One or more members can be configured as payer candidates for query
    # compute costs.
    #
    # If the collaboration creator hasn't specified anyone as the member
    # paying for query compute costs, then the member who can query is the
    # default payer.
    member is_responsible : ::Bool, "isResponsible", required: true

    define_shape_methods
  end

  # Provides any necessary query constraint information.
  module QueryConstraint
    module Readers
      define_variant_readers(
        {as_require_overlap, Variants::RequireOverlap, AWS::CleanRooms::QueryConstraintRequireOverlap},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An array of column names that specifies which columns are required in
      # the JOIN statement.
      class RequireOverlap
        getter value : AWS::CleanRooms::QueryConstraintRequireOverlap

        def initialize(@value : AWS::CleanRooms::QueryConstraintRequireOverlap)
        end

        include Readers
        override_variant_reader(as_require_overlap, AWS::CleanRooms::QueryConstraintRequireOverlap)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::QueryConstraintRequireOverlap.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RequireOverlap | Unknown

    define_variant_factories(
      {require_overlap, RequireOverlap, AWS::CleanRooms::QueryConstraintRequireOverlap},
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
                 when "requireOverlap" then Variants::RequireOverlap.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "QueryConstraint",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "QueryConstraint",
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
              in Variants::RequireOverlap then "requireOverlap"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::QueryConstraint::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::QueryConstraint.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::QueryConstraint.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::QueryConstraint.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::QueryConstraint.to_json(__v, json) } }
        end
      end
    end
  end

  # Provides the name of the columns that are required to overlap.
  class QueryConstraintRequireOverlap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The columns that are required to overlap.
    member columns : ::Array(::String), "columns"

    define_shape_methods
  end

  # The receiver configuration for a protected query.
  class ReceiverConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of analysis for the protected query. The results of the query
    # can be analyzed directly (`DIRECT_ANALYSIS`) or used as input into
    # additional analyses (`ADDITIONAL_ANALYSIS`), such as a query that is a
    # seed for a lookalike ML model.
    member analysis_type : (AWS::CleanRooms::AnalysisType | ::String), "analysisType", converter: AWS::CleanRooms::Converters::AnalysisType, required: true

    # The configuration details of the receiver configuration.
    member configuration_details : AWS::CleanRooms::ConfigurationDetails::Type, "configurationDetails", converter: AWS::CleanRooms::ConfigurationDetails

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The Id of the missing resource.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the missing resource.
    member resource_type : (AWS::CleanRooms::ResourceType | ::String), "resourceType", converter: AWS::CleanRooms::Converters::ResourceType

    define_shape_methods
  end

  # Request references a resource which does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ResourceStatus, ResourceStatus,
    {Created, "CREATED", ""},
    {PopulateStarted, "POPULATE_STARTED", ""},
    {PopulateSuccess, "POPULATE_SUCCESS", ""},
    {PopulateFailed, "POPULATE_FAILED", ""},
    {DisallowedByDataProvider, "DISALLOWED_BY_DATA_PROVIDER", ""},
    {BaseTableRemoved, "BASE_TABLE_REMOVED", ""},
    {RetentionPeriodExpired, "RETENTION_PERIOD_EXPIRED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ResourceType, ResourceType,
    {ConfiguredTable, "CONFIGURED_TABLE", ""},
    {Collaboration, "COLLABORATION", ""},
    {Membership, "MEMBERSHIP", ""},
    {ConfiguredTableAssociation, "CONFIGURED_TABLE_ASSOCIATION", ""},
  )

  # File format of the returned data.
  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ResultFormat, ResultFormat,
    {Csv, "CSV", ""},
    {Parquet, "PARQUET", ""},
  )

  # Contains information about whether running a failed protected query or
  # protected job again might succeed.
  class RetryInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether running the same request again might succeed. `true`
    # means that the failure was transient. `false` means that running the
    # same request again is not expected to succeed.
    member retryable : ::Bool, "retryable"

    define_shape_methods
  end

  # The S3 location.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The bucket name.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # The object key.
    member key : ::String, "key", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ScalarFunctions, ScalarFunctions,
    {Abs, "ABS", ""},
    {Cast, "CAST", ""},
    {Ceiling, "CEILING", ""},
    {Coalesce, "COALESCE", ""},
    {Convert, "CONVERT", ""},
    {CurrentDate, "CURRENT_DATE", ""},
    {Dateadd, "DATEADD", ""},
    {Extract, "EXTRACT", ""},
    {Floor, "FLOOR", ""},
    {Getdate, "GETDATE", ""},
    {Ln, "LN", ""},
    {Log, "LOG", ""},
    {Lower, "LOWER", ""},
    {Round, "ROUND", ""},
    {Rtrim, "RTRIM", ""},
    {Sqrt, "SQRT", ""},
    {Substring, "SUBSTRING", ""},
    {ToChar, "TO_CHAR", ""},
    {ToDate, "TO_DATE", ""},
    {ToNumber, "TO_NUMBER", ""},
    {ToTimestamp, "TO_TIMESTAMP", ""},
    {Trim, "TRIM", ""},
    {Trunc, "TRUNC", ""},
    {Upper, "UPPER", ""},
  )

  # A schema is a relation within a collaboration.
  class Schema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The columns for the relation that this schema represents.
    member columns : ::Array(AWS::CleanRooms::Column), "columns", required: true

    # **Required.**
    # The partition keys for the dataset underlying this schema.
    member partition_keys : ::Array(AWS::CleanRooms::Column), "partitionKeys", required: true

    # **Required.**
    # The analysis rule types that are associated with the schema.
    # Currently, only one entry is present.
    member analysis_rule_types : ::Array((AWS::CleanRooms::AnalysisRuleType | ::String)), "analysisRuleTypes", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::AnalysisRuleType), required: true

    # **Required.**
    # The unique account ID for the Amazon Web Services account that owns
    # the schema.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # **Required.**
    # A name for the schema. The schema relation is referred to by this name
    # when queried by a protected query.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique ID for the collaboration that the schema belongs to.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The unique Amazon Resource Name (ARN) for the collaboration that the
    # schema belongs to.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # A description for the schema.
    member description : ::String, "description", required: true

    # **Required.**
    # The time at which the schema was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The most recent time at which the schema was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of schema.
    member type_ : (AWS::CleanRooms::SchemaType | ::String), "type", converter: AWS::CleanRooms::Converters::SchemaType, required: true

    # **Required.**
    # Details about the status of the schema. Currently, only one entry is
    # present.
    member schema_status_details : ::Array(AWS::CleanRooms::SchemaStatusDetail), "schemaStatusDetails", default: ::Array(AWS::CleanRooms::SchemaStatusDetail).new, required: true

    # The analysis method for the schema.
    #
    # `DIRECT_QUERY` allows SQL queries to be run directly on this table.
    #
    # `DIRECT_JOB` allows PySpark jobs to be run directly on this table.
    #
    # `MULTIPLE` allows both SQL queries and PySpark jobs to be run directly
    # on this table.
    member analysis_method : (AWS::CleanRooms::AnalysisMethod | ::String), "analysisMethod", converter: AWS::CleanRooms::Converters::AnalysisMethod

    # The selected analysis methods for the schema.
    member selected_analysis_methods : ::Array((AWS::CleanRooms::SelectedAnalysisMethod | ::String)), "selectedAnalysisMethods", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::SelectedAnalysisMethod)

    # The Amazon Resource Name (ARN) of the schema resource.
    member resource_arn : ::String, "resourceArn"

    # The schema type properties.
    member schema_type_properties : AWS::CleanRooms::SchemaTypeProperties::Type, "schemaTypeProperties", converter: AWS::CleanRooms::SchemaTypeProperties

    define_shape_methods
  end

  # Defines the information that's necessary to retrieve an analysis rule
  # schema. Schema analysis rules are uniquely identiﬁed by a combination
  # of the schema name and the analysis rule type for a given collaboration.
  class SchemaAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the analysis rule schema that you are requesting.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of analysis rule schema that you are requesting.
    member type_ : (AWS::CleanRooms::AnalysisRuleType | ::String), "type", converter: AWS::CleanRooms::Converters::AnalysisRuleType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::SchemaConfiguration, SchemaConfiguration,
    {DifferentialPrivacy, "DIFFERENTIAL_PRIVACY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::SchemaStatus, SchemaStatus,
    {Ready, "READY", ""},
    {NotReady, "NOT_READY", ""},
  )

  # Information about the schema status.
  #
  # A status of `READY` means that based on the schema analysis rule,
  # queries of the given analysis rule type are properly configured to run
  # queries on this schema.
  class SchemaStatusDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the schema, indicating if it is ready to query.
    member status : (AWS::CleanRooms::SchemaStatus | ::String), "status", converter: AWS::CleanRooms::Converters::SchemaStatus, required: true

    # **Required.**
    # The type of analysis that can be performed on the schema.
    #
    # A schema can have an `analysisType` of `DIRECT_ANALYSIS`,
    # `ADDITIONAL_ANALYSIS_FOR_AUDIENCE_GENERATION`, or both.
    member analysis_type : (AWS::CleanRooms::AnalysisType | ::String), "analysisType", converter: AWS::CleanRooms::Converters::AnalysisType, required: true

    # The reasons why the schema status is set to its current state.
    member reasons : ::Array(AWS::CleanRooms::SchemaStatusReason), "reasons"

    # The analysis rule type for which the schema status has been evaluated.
    member analysis_rule_type : (AWS::CleanRooms::AnalysisRuleType | ::String), "analysisRuleType", converter: AWS::CleanRooms::Converters::AnalysisRuleType

    # The configuration details of the schema analysis rule for the given
    # type.
    member configurations : ::Array((AWS::CleanRooms::SchemaConfiguration | ::String)), "configurations", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::SchemaConfiguration)

    define_shape_methods
  end

  # A reason why the schema status is set to its current value.
  class SchemaStatusReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The schema status reason code.
    member code : (AWS::CleanRooms::SchemaStatusReasonCode | ::String), "code", converter: AWS::CleanRooms::Converters::SchemaStatusReasonCode, required: true

    # **Required.**
    # An explanation of the schema status reason code.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::SchemaStatusReasonCode, SchemaStatusReasonCode,
    {AnalysisRuleMissing, "ANALYSIS_RULE_MISSING", ""},
    {AnalysisTemplatesNotConfigured, "ANALYSIS_TEMPLATES_NOT_CONFIGURED", ""},
    {AnalysisProvidersNotConfigured, "ANALYSIS_PROVIDERS_NOT_CONFIGURED", ""},
    {DifferentialPrivacyPolicyNotConfigured, "DIFFERENTIAL_PRIVACY_POLICY_NOT_CONFIGURED", ""},
    {IdMappingTableNotPopulated, "ID_MAPPING_TABLE_NOT_POPULATED", ""},
    {CollaborationAnalysisRuleNotConfigured, "COLLABORATION_ANALYSIS_RULE_NOT_CONFIGURED", ""},
    {AdditionalAnalysesNotConfigured, "ADDITIONAL_ANALYSES_NOT_CONFIGURED", ""},
    {ResultReceiversNotConfigured, "RESULT_RECEIVERS_NOT_CONFIGURED", ""},
    {AdditionalAnalysesNotAllowed, "ADDITIONAL_ANALYSES_NOT_ALLOWED", ""},
    {ResultReceiversNotAllowed, "RESULT_RECEIVERS_NOT_ALLOWED", ""},
    {AnalysisRuleTypesNotCompatible, "ANALYSIS_RULE_TYPES_NOT_COMPATIBLE", ""},
    {IntermediateTableNotPopulated, "INTERMEDIATE_TABLE_NOT_POPULATED", ""},
    {IntermediateTableAnalysisRuleMissing, "INTERMEDIATE_TABLE_ANALYSIS_RULE_MISSING", ""},
    {IntermediateTableBaseTableRemoved, "INTERMEDIATE_TABLE_BASE_TABLE_REMOVED", ""},
    {IntermediateTableInheritedConstraintsViolated, "INTERMEDIATE_TABLE_INHERITED_CONSTRAINTS_VIOLATED", ""},
    {IntermediateTableDisallowedByDataProvider, "INTERMEDIATE_TABLE_DISALLOWED_BY_DATA_PROVIDER", ""},
    {IntermediateTableRetentionPeriodExpired, "INTERMEDIATE_TABLE_RETENTION_PERIOD_EXPIRED", ""},
  )

  # The schema summary for the objects listed by the request.
  class SchemaSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the schema object.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of schema object.
    member type_ : (AWS::CleanRooms::SchemaType | ::String), "type", converter: AWS::CleanRooms::Converters::SchemaType, required: true

    # **Required.**
    # The unique account ID for the Amazon Web Services account that owns
    # the schema.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # **Required.**
    # The time the schema object was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the schema object was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unique ID for the collaboration that the schema belongs to.
    member collaboration_id : ::String, "collaborationId", required: true

    # **Required.**
    # The unique ARN for the collaboration that the schema belongs to.
    member collaboration_arn : ::String, "collaborationArn", required: true

    # **Required.**
    # The types of analysis rules that are associated with this schema
    # object.
    member analysis_rule_types : ::Array((AWS::CleanRooms::AnalysisRuleType | ::String)), "analysisRuleTypes", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::AnalysisRuleType), required: true

    # The analysis method for the associated schema.
    #
    # `DIRECT_QUERY` allows SQL queries to be run directly on this table.
    #
    # `DIRECT_JOB` allows PySpark jobs to be run directly on this table.
    #
    # `MULTIPLE` allows both SQL queries and PySpark jobs to be run directly
    # on this table.
    member analysis_method : (AWS::CleanRooms::AnalysisMethod | ::String), "analysisMethod", converter: AWS::CleanRooms::Converters::AnalysisMethod

    # The Amazon Resource Name (ARN) of the schema summary resource.
    member resource_arn : ::String, "resourceArn"

    # The selected analysis methods for the schema.
    member selected_analysis_methods : ::Array((AWS::CleanRooms::SelectedAnalysisMethod | ::String)), "selectedAnalysisMethods", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::SelectedAnalysisMethod)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::SchemaType, SchemaType,
    {Table, "TABLE", ""},
    {IdMappingTable, "ID_MAPPING_TABLE", ""},
    {IntermediateTable, "INTERMEDIATE_TABLE", ""},
  )

  # Information about the schema type properties.
  module SchemaTypeProperties
    module Readers
      define_variant_readers(
        {as_id_mapping_table, Variants::IdMappingTable, AWS::CleanRooms::IdMappingTableSchemaTypeProperties},
        {as_intermediate_table, Variants::IntermediateTable, AWS::CleanRooms::IntermediateTableSchemaTypeProperties},
        {as_configured_table_association, Variants::ConfiguredTableAssociation, AWS::CleanRooms::ConfiguredTableAssociationSchemaTypeProperties},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The ID mapping table for the schema type properties.
      class IdMappingTable
        getter value : AWS::CleanRooms::IdMappingTableSchemaTypeProperties

        def initialize(@value : AWS::CleanRooms::IdMappingTableSchemaTypeProperties)
        end

        include Readers
        override_variant_reader(as_id_mapping_table, AWS::CleanRooms::IdMappingTableSchemaTypeProperties)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::IdMappingTableSchemaTypeProperties.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The schema type properties for an intermediate table.
      class IntermediateTable
        getter value : AWS::CleanRooms::IntermediateTableSchemaTypeProperties

        def initialize(@value : AWS::CleanRooms::IntermediateTableSchemaTypeProperties)
        end

        include Readers
        override_variant_reader(as_intermediate_table, AWS::CleanRooms::IntermediateTableSchemaTypeProperties)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::IntermediateTableSchemaTypeProperties.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The schema type properties for a configured table association.
      class ConfiguredTableAssociation
        getter value : AWS::CleanRooms::ConfiguredTableAssociationSchemaTypeProperties

        def initialize(@value : AWS::CleanRooms::ConfiguredTableAssociationSchemaTypeProperties)
        end

        include Readers
        override_variant_reader(as_configured_table_association, AWS::CleanRooms::ConfiguredTableAssociationSchemaTypeProperties)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::ConfiguredTableAssociationSchemaTypeProperties.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IdMappingTable | Variants::IntermediateTable | Variants::ConfiguredTableAssociation | Unknown

    define_variant_factories(
      {id_mapping_table, IdMappingTable, AWS::CleanRooms::IdMappingTableSchemaTypeProperties},
      {intermediate_table, IntermediateTable, AWS::CleanRooms::IntermediateTableSchemaTypeProperties},
      {configured_table_association, ConfiguredTableAssociation, AWS::CleanRooms::ConfiguredTableAssociationSchemaTypeProperties},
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
                 when "idMappingTable"             then Variants::IdMappingTable.new(pull)
                 when "intermediateTable"          then Variants::IntermediateTable.new(pull)
                 when "configuredTableAssociation" then Variants::ConfiguredTableAssociation.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SchemaTypeProperties",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SchemaTypeProperties",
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
              in Variants::IdMappingTable             then "idMappingTable"
              in Variants::IntermediateTable          then "intermediateTable"
              in Variants::ConfiguredTableAssociation then "configuredTableAssociation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::SchemaTypeProperties::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::SchemaTypeProperties.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::SchemaTypeProperties.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::SchemaTypeProperties.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::SchemaTypeProperties.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::SelectedAnalysisMethod, SelectedAnalysisMethod,
    {DirectQuery, "DIRECT_QUERY", ""},
    {DirectJob, "DIRECT_JOB", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The name of the quota.
    member quota_name : ::String, "quotaName"

    # **Required.**
    # The value of the quota.
    member quota_value : ::Float64, "quotaValue", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Request denied because service quota has been exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # A reference to a table within Snowflake.
  class SnowflakeTableReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The secret ARN of the Snowflake table reference.
    member secret_arn : ::String, "secretArn", required: true

    # **Required.**
    # The account identifier for the Snowflake table reference.
    member account_identifier : ::String, "accountIdentifier", required: true

    # **Required.**
    # The name of the database the Snowflake table belongs to.
    member database_name : ::String, "databaseName", required: true

    # **Required.**
    # The name of the Snowflake table.
    member table_name : ::String, "tableName", required: true

    # **Required.**
    # The schema name of the Snowflake table reference.
    member schema_name : ::String, "schemaName", required: true

    # **Required.**
    # The schema of the Snowflake table.
    member table_schema : AWS::CleanRooms::SnowflakeTableSchema::Type, "tableSchema", converter: AWS::CleanRooms::SnowflakeTableSchema, required: true

    define_shape_methods
  end

  # The schema of a Snowflake table.
  module SnowflakeTableSchema
    module Readers
      define_variant_readers(
        {as_v1, Variants::V1, ::Array(AWS::CleanRooms::SnowflakeTableSchemaV1)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The schema of a Snowflake table.
      class V1
        getter value : ::Array(AWS::CleanRooms::SnowflakeTableSchemaV1)

        def initialize(@value : ::Array(AWS::CleanRooms::SnowflakeTableSchemaV1))
        end

        include Readers
        override_variant_reader(as_v1, ::Array(AWS::CleanRooms::SnowflakeTableSchemaV1))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::CleanRooms::SnowflakeTableSchemaV1
          pull.read_array { arr << AWS::CleanRooms::SnowflakeTableSchemaV1.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::V1 | Unknown

    define_variant_factories(
      {v1, V1, ::Array(AWS::CleanRooms::SnowflakeTableSchemaV1)},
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
                 when "v1" then Variants::V1.new(pull)
                 else           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SnowflakeTableSchema",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SnowflakeTableSchema",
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
              in Variants::V1 then "v1"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::SnowflakeTableSchema::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::SnowflakeTableSchema.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::SnowflakeTableSchema.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::SnowflakeTableSchema.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::SnowflakeTableSchema.to_json(__v, json) } }
        end
      end
    end
  end

  # The Snowflake table schema.
  class SnowflakeTableSchemaV1
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The column name.
    member column_name : ::String, "columnName", required: true

    # **Required.**
    # The column's data type. Supported data types: `ARRAY`, `BIGINT`,
    # `BOOLEAN`, `CHAR`, `DATE`, `DECIMAL`, `DOUBLE`, `DOUBLE PRECISION`,
    # `FLOAT`, `FLOAT4`, `INT`, `INTEGER`, `MAP`, `NUMERIC`, `NUMBER`,
    # `REAL`, `SMALLINT`, `STRING`, `TIMESTAMP`, `TIMESTAMP_LTZ`,
    # `TIMESTAMP_NTZ`, `DATETIME`, `TINYINT`, `VARCHAR`, `TEXT`,
    # `CHARACTER`.
    member column_type : ::String, "columnType", required: true

    define_shape_methods
  end

  class StartAnalysisLogExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the membership to export the analysis logs
    # for. Currently accepts a membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The unique identifier of the protected query that you want to export
    # the analysis logs for.
    member analysis_id : ::String, "analysisId", required: true

    # **Required.**
    # The type of analysis that the logs are exported for. Currently, only
    # `PROTECTED_QUERY` is supported.
    member analysis_type : (AWS::CleanRooms::LogExportAnalysisType | ::String), "analysisType", converter: AWS::CleanRooms::Converters::LogExportAnalysisType, required: true

    # **Required.**
    # The details needed to write the exported analysis logs.
    #
    # You don't need to create an IAM role for log export. Clean Rooms
    # writes the exported logs using your own identity, so Clean Rooms
    # writes the exported logs only where your existing permissions allow.
    member result_configuration : AWS::CleanRooms::AnalysisLogExportResultConfiguration, "resultConfiguration", required: true

    define_shape_methods
  end

  class StartAnalysisLogExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The analysis log export that was started. The `status` is
    # `IN_PROGRESS`.
    member analysis_log_export : AWS::CleanRooms::AnalysisLogExport, "analysisLogExport", required: true

    define_shape_methods
  end

  class StartProtectedJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of protected job to start.
    member type_ : (AWS::CleanRooms::ProtectedJobType | ::String), "type", converter: AWS::CleanRooms::Converters::ProtectedJobType, required: true

    # **Required.**
    # A unique identifier for the membership to run this job against.
    # Currently accepts a membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The job parameters.
    member job_parameters : AWS::CleanRooms::ProtectedJobParameters, "jobParameters", required: true

    # The details needed to write the job results.
    member result_configuration : AWS::CleanRooms::ProtectedJobResultConfigurationInput, "resultConfiguration"

    # The compute configuration for the protected job.
    member compute_configuration : AWS::CleanRooms::ProtectedJobComputeConfiguration::Type, "computeConfiguration", converter: AWS::CleanRooms::ProtectedJobComputeConfiguration

    # The account ID of the member that pays for the job compute costs.
    member job_compute_payer_account_id : ::String, "jobComputePayerAccountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", membership_identifier="
      @membership_identifier.inspect(io)
      io << ", job_parameters="
      io << "[REDACTED]"
      io << ", result_configuration="
      @result_configuration.inspect(io)
      io << ", compute_configuration="
      @compute_configuration.inspect(io)
      io << ", job_compute_payer_account_id="
      @job_compute_payer_account_id.inspect(io)
      io << ">"
    end
  end

  class StartProtectedJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The protected job.
    member protected_job : AWS::CleanRooms::ProtectedJob, "protectedJob", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " protected_job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartProtectedQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the protected query to be started.
    member type_ : (AWS::CleanRooms::ProtectedQueryType | ::String), "type", converter: AWS::CleanRooms::Converters::ProtectedQueryType, required: true

    # **Required.**
    # A unique identifier for the membership to run this query against.
    # Currently accepts a membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The protected SQL query parameters.
    member sql_parameters : AWS::CleanRooms::ProtectedQuerySQLParameters, "sqlParameters", required: true

    # The details needed to write the query results.
    member result_configuration : AWS::CleanRooms::ProtectedQueryResultConfiguration, "resultConfiguration"

    # The compute configuration for the protected query.
    member compute_configuration : AWS::CleanRooms::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::CleanRooms::ComputeConfiguration

    # The account ID of the member that pays for the query compute costs.
    member query_compute_payer_account_id : ::String, "queryComputePayerAccountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", membership_identifier="
      @membership_identifier.inspect(io)
      io << ", sql_parameters="
      io << "[REDACTED]"
      io << ", result_configuration="
      @result_configuration.inspect(io)
      io << ", compute_configuration="
      @compute_configuration.inspect(io)
      io << ", query_compute_payer_account_id="
      @query_compute_payer_account_id.inspect(io)
      io << ">"
    end
  end

  class StartProtectedQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The protected query.
    member protected_query : AWS::CleanRooms::ProtectedQuery, "protectedQuery", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " protected_query="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::SupportedS3Region, SupportedS3Region,
    {UsWest1, "us-west-1", ""},
    {UsWest2, "us-west-2", ""},
    {UsEast1, "us-east-1", ""},
    {UsEast2, "us-east-2", ""},
    {AfSouth1, "af-south-1", ""},
    {ApEast1, "ap-east-1", ""},
    {ApEast2, "ap-east-2", ""},
    {ApSouth2, "ap-south-2", ""},
    {ApSoutheast1, "ap-southeast-1", ""},
    {ApSoutheast2, "ap-southeast-2", ""},
    {ApSoutheast3, "ap-southeast-3", ""},
    {ApSoutheast5, "ap-southeast-5", ""},
    {ApSoutheast4, "ap-southeast-4", ""},
    {ApSoutheast7, "ap-southeast-7", ""},
    {ApSouth1, "ap-south-1", ""},
    {ApNortheast3, "ap-northeast-3", ""},
    {ApNortheast1, "ap-northeast-1", ""},
    {ApNortheast2, "ap-northeast-2", ""},
    {CaCentral1, "ca-central-1", ""},
    {CaWest1, "ca-west-1", ""},
    {EuSouth1, "eu-south-1", ""},
    {EuWest3, "eu-west-3", ""},
    {EuSouth2, "eu-south-2", ""},
    {EuCentral2, "eu-central-2", ""},
    {EuCentral1, "eu-central-1", ""},
    {EuNorth1, "eu-north-1", ""},
    {EuWest1, "eu-west-1", ""},
    {EuWest2, "eu-west-2", ""},
    {MeSouth1, "me-south-1", ""},
    {MeCentral1, "me-central-1", ""},
    {IlCentral1, "il-central-1", ""},
    {SaEast1, "sa-east-1", ""},
    {MxCentral1, "mx-central-1", ""},
  )

  # Properties that define how a specific data column should be handled
  # during synthetic data generation, including its name, type, and role in
  # predictive modeling.
  class SyntheticDataColumnProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the data column as it appears in the dataset.
    member column_name : ::String, "columnName", required: true

    # **Required.**
    # The data type of the column, which determines how the synthetic data
    # generation algorithm processes and synthesizes values for this column.
    member column_type : (AWS::CleanRooms::SyntheticDataColumnType | ::String), "columnType", converter: AWS::CleanRooms::Converters::SyntheticDataColumnType, required: true

    # **Required.**
    # Indicates if this column contains predictive values that should be
    # treated as target variables in machine learning models. This affects
    # how the synthetic data generation preserves statistical relationships.
    member is_predictive_value : ::Bool, "isPredictiveValue", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::SyntheticDataColumnType, SyntheticDataColumnType,
    {Categorical, "CATEGORICAL", ""},
    {Numerical, "NUMERICAL", ""},
  )

  # Payment configuration for synthetic data generation.
  class SyntheticDataGenerationPaymentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates who is responsible for paying for synthetic data generation.
    member is_responsible : ::Bool, "isResponsible", required: true

    define_shape_methods
  end

  # The parameters that control how synthetic data is generated, including
  # privacy settings, column classifications, and other configuration options
  # that affect the data synthesis process.
  module SyntheticDataParameters
    module Readers
      define_variant_readers(
        {as_ml_synthetic_data_parameters, Variants::MlSyntheticDataParameters, AWS::CleanRooms::MLSyntheticDataParameters},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The machine learning-specific parameters for synthetic data
      # generation.
      class MlSyntheticDataParameters
        getter value : AWS::CleanRooms::MLSyntheticDataParameters

        def initialize(@value : AWS::CleanRooms::MLSyntheticDataParameters)
        end

        include Readers
        override_variant_reader(as_ml_synthetic_data_parameters, AWS::CleanRooms::MLSyntheticDataParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::MLSyntheticDataParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MlSyntheticDataParameters | Unknown

    define_variant_factories(
      {ml_synthetic_data_parameters, MlSyntheticDataParameters, AWS::CleanRooms::MLSyntheticDataParameters},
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
                 when "mlSyntheticDataParameters" then Variants::MlSyntheticDataParameters.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SyntheticDataParameters",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SyntheticDataParameters",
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
              in Variants::MlSyntheticDataParameters then "mlSyntheticDataParameters"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::SyntheticDataParameters::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::SyntheticDataParameters.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::SyntheticDataParameters.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::SyntheticDataParameters.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::SyntheticDataParameters.to_json(__v, json) } }
        end
      end
    end
  end

  # A pointer to the dataset that underlies this table.
  module TableReference
    module Readers
      define_variant_readers(
        {as_glue, Variants::Glue, AWS::CleanRooms::GlueTableReference},
        {as_snowflake, Variants::Snowflake, AWS::CleanRooms::SnowflakeTableReference},
        {as_athena, Variants::Athena, AWS::CleanRooms::AthenaTableReference},
        {as_databricks, Variants::Databricks, AWS::CleanRooms::DatabricksTableReference},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # If present, a reference to the Glue table referred to by this table
      # reference.
      class Glue
        getter value : AWS::CleanRooms::GlueTableReference

        def initialize(@value : AWS::CleanRooms::GlueTableReference)
        end

        include Readers
        override_variant_reader(as_glue, AWS::CleanRooms::GlueTableReference)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::GlueTableReference.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # If present, a reference to the Snowflake table referred to by this
      # table reference.
      class Snowflake
        getter value : AWS::CleanRooms::SnowflakeTableReference

        def initialize(@value : AWS::CleanRooms::SnowflakeTableReference)
        end

        include Readers
        override_variant_reader(as_snowflake, AWS::CleanRooms::SnowflakeTableReference)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::SnowflakeTableReference.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # If present, a reference to the Athena table referred to by this table
      # reference.
      class Athena
        getter value : AWS::CleanRooms::AthenaTableReference

        def initialize(@value : AWS::CleanRooms::AthenaTableReference)
        end

        include Readers
        override_variant_reader(as_athena, AWS::CleanRooms::AthenaTableReference)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::AthenaTableReference.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # If present, a reference to the Databricks table referred to by this
      # table reference.
      class Databricks
        getter value : AWS::CleanRooms::DatabricksTableReference

        def initialize(@value : AWS::CleanRooms::DatabricksTableReference)
        end

        include Readers
        override_variant_reader(as_databricks, AWS::CleanRooms::DatabricksTableReference)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRooms::DatabricksTableReference.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Glue | Variants::Snowflake | Variants::Athena | Variants::Databricks | Unknown

    define_variant_factories(
      {glue, Glue, AWS::CleanRooms::GlueTableReference},
      {snowflake, Snowflake, AWS::CleanRooms::SnowflakeTableReference},
      {athena, Athena, AWS::CleanRooms::AthenaTableReference},
      {databricks, Databricks, AWS::CleanRooms::DatabricksTableReference},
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
                 when "glue"       then Variants::Glue.new(pull)
                 when "snowflake"  then Variants::Snowflake.new(pull)
                 when "athena"     then Variants::Athena.new(pull)
                 when "databricks" then Variants::Databricks.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TableReference",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TableReference",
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
              in Variants::Glue       then "glue"
              in Variants::Snowflake  then "snowflake"
              in Variants::Athena     then "athena"
              in Variants::Databricks then "databricks"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::TableReference::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::TableReference.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::TableReference.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::TableReference.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::TableReference.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::TableReferenceType, TableReferenceType,
    {Glue, "GLUE", ""},
    {Snowflake, "SNOWFLAKE", ""},
    {Athena, "ATHENA", ""},
    {Databricks, "DATABRICKS", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource you want
    # to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A map of objects specifying each key name and value.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::TargetProtectedJobStatus, TargetProtectedJobStatus,
    {Cancelled, "CANCELLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::TargetProtectedQueryStatus, TargetProtectedQueryStatus,
    {Cancelled, "CANCELLED", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource you want
    # to remove the tag from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of key names of tags to be removed.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAnalysisTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for a membership resource.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The identifier for the analysis template resource.
    member analysis_template_identifier : ::String, "analysisTemplateIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "analysisTemplateIdentifier"}

    # A new description for the analysis template.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateAnalysisTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The analysis template.
    member analysis_template : AWS::CleanRooms::AnalysisTemplate, "analysisTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " analysis_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateCollaborationChangeRequestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the collaboration that contains the change
    # request to be updated.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # The unique identifier of the specific change request to be updated
    # within the collaboration.
    member change_request_identifier : ::String, "changeRequestIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "changeRequestIdentifier"}

    # **Required.**
    # The action to perform on the change request. Valid values include
    # APPROVE (approve the change), DENY (reject the change), CANCEL (cancel
    # the request), and COMMIT (commit after the request is approved).
    #
    # For change requests without automatic approval, a member in the
    # collaboration can manually APPROVE or DENY a change request. The
    # collaboration owner can manually CANCEL or COMMIT a change request.
    member action : (AWS::CleanRooms::ChangeRequestAction | ::String), "action", converter: AWS::CleanRooms::Converters::ChangeRequestAction, required: true

    define_shape_methods
  end

  class UpdateCollaborationChangeRequestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member collaboration_change_request : AWS::CleanRooms::CollaborationChangeRequest, "collaborationChangeRequest", required: true

    define_shape_methods
  end

  class UpdateCollaborationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the collaboration.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # A human-readable identifier provided by the collaboration owner.
    # Display names are not unique.
    member name : ::String, "name"

    # A description of the collaboration.
    member description : ::String, "description"

    # The analytics engine.
    #
    # **Note:**
    #
    # After July 16, 2025, the `CLEAN_ROOMS_SQL` parameter will no longer be
    # available.
    member analytics_engine : (AWS::CleanRooms::AnalyticsEngine | ::String), "analyticsEngine", converter: AWS::CleanRooms::Converters::AnalyticsEngine

    define_shape_methods
  end

  class UpdateCollaborationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The entire collaboration that has been updated.
    member collaboration : AWS::CleanRooms::Collaboration, "collaboration", required: true

    define_shape_methods
  end

  class UpdateConfiguredAudienceModelAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the configured audience model association that
    # you want to update.
    member configured_audience_model_association_identifier : ::String, "configuredAudienceModelAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredAudienceModelAssociationIdentifier"}

    # **Required.**
    # A unique identifier of the membership that contains the configured
    # audience model association that you want to update.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # A new description for the configured audience model association.
    member description : ::String, "description"

    # A new name for the configured audience model association.
    member name : ::String, "name"

    define_shape_methods
  end

  class UpdateConfiguredAudienceModelAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the configured audience model association that you
    # updated.
    member configured_audience_model_association : AWS::CleanRooms::ConfiguredAudienceModelAssociation, "configuredAudienceModelAssociation", required: true

    define_shape_methods
  end

  class UpdateConfiguredTableAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the configured table that the analysis rule
    # applies to. Currently accepts the configured table ID.
    member configured_table_identifier : ::String, "configuredTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredTableIdentifier"}

    # **Required.**
    # The analysis rule type to be updated. Configured table analysis rules
    # are uniquely identified by their configured table identifier and
    # analysis rule type.
    member analysis_rule_type : (AWS::CleanRooms::ConfiguredTableAnalysisRuleType | ::String), "analysisRuleType", converter: AWS::CleanRooms::Converters::ConfiguredTableAnalysisRuleType, ignore_serialize: true, required: true, http: {location: :label, wire: "analysisRuleType"}

    # **Required.**
    # The new analysis rule policy for the configured table analysis rule.
    member analysis_rule_policy : AWS::CleanRooms::ConfiguredTableAnalysisRulePolicy::Type, "analysisRulePolicy", converter: AWS::CleanRooms::ConfiguredTableAnalysisRulePolicy, required: true

    define_shape_methods
  end

  class UpdateConfiguredTableAnalysisRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The entire updated analysis rule.
    member analysis_rule : AWS::CleanRooms::ConfiguredTableAnalysisRule, "analysisRule", required: true

    define_shape_methods
  end

  class UpdateConfiguredTableAssociationAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the membership that the configured table
    # association belongs to. Currently accepts the membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The identifier for the configured table association to update.
    member configured_table_association_identifier : ::String, "configuredTableAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredTableAssociationIdentifier"}

    # **Required.**
    # The analysis rule type that you want to update.
    member analysis_rule_type : (AWS::CleanRooms::ConfiguredTableAssociationAnalysisRuleType | ::String), "analysisRuleType", converter: AWS::CleanRooms::Converters::ConfiguredTableAssociationAnalysisRuleType, ignore_serialize: true, required: true, http: {location: :label, wire: "analysisRuleType"}

    # **Required.**
    # The updated analysis rule policy for the conﬁgured table
    # association.
    member analysis_rule_policy : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicy::Type, "analysisRulePolicy", converter: AWS::CleanRooms::ConfiguredTableAssociationAnalysisRulePolicy, required: true

    define_shape_methods
  end

  class UpdateConfiguredTableAssociationAnalysisRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated analysis rule for the conﬁgured table association. In
    # the console, the `ConfiguredTableAssociationAnalysisRule` is referred
    # to as the *collaboration analysis rule*.
    member analysis_rule : AWS::CleanRooms::ConfiguredTableAssociationAnalysisRule, "analysisRule", required: true

    define_shape_methods
  end

  class UpdateConfiguredTableAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the configured table association to update.
    # Currently accepts the configured table association ID.
    member configured_table_association_identifier : ::String, "configuredTableAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredTableAssociationIdentifier"}

    # **Required.**
    # The unique ID for the membership that the configured table association
    # belongs to.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # A new description for the configured table association.
    member description : ::String, "description"

    # The service will assume this role to access catalog metadata and query
    # the table.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  class UpdateConfiguredTableAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The entire updated configured table association.
    member configured_table_association : AWS::CleanRooms::ConfiguredTableAssociation, "configuredTableAssociation", required: true

    define_shape_methods
  end

  class UpdateConfiguredTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the configured table to update. Currently accepts
    # the configured table ID.
    member configured_table_identifier : ::String, "configuredTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredTableIdentifier"}

    # A new name for the configured table.
    member name : ::String, "name"

    # A new description for the configured table.
    member description : ::String, "description"

    member table_reference : AWS::CleanRooms::TableReference::Type, "tableReference", converter: AWS::CleanRooms::TableReference

    # The columns of the underlying table that can be used by collaborations
    # or analysis rules.
    member allowed_columns : ::Array(::String), "allowedColumns"

    # The analysis method for the configured table.
    #
    # `DIRECT_QUERY` allows SQL queries to be run directly on this table.
    #
    # `DIRECT_JOB` allows PySpark jobs to be run directly on this table.
    #
    # `MULTIPLE` allows both SQL queries and PySpark jobs to be run directly
    # on this table.
    member analysis_method : (AWS::CleanRooms::AnalysisMethod | ::String), "analysisMethod", converter: AWS::CleanRooms::Converters::AnalysisMethod

    # The selected analysis methods for the table configuration update.
    member selected_analysis_methods : ::Array((AWS::CleanRooms::SelectedAnalysisMethod | ::String)), "selectedAnalysisMethods", converter: ::JSON::ArrayConverter(AWS::CleanRooms::Converters::SelectedAnalysisMethod)

    define_shape_methods
  end

  class UpdateConfiguredTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated configured table.
    member configured_table : AWS::CleanRooms::ConfiguredTable, "configuredTable", required: true

    define_shape_methods
  end

  class UpdateIdMappingTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the ID mapping table that you want to update.
    member id_mapping_table_identifier : ::String, "idMappingTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "idMappingTableIdentifier"}

    # **Required.**
    # The unique identifier of the membership that contains the ID mapping
    # table that you want to update.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # A new description for the ID mapping table.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the Amazon Web Services KMS key.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class UpdateIdMappingTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated ID mapping table.
    member id_mapping_table : AWS::CleanRooms::IdMappingTable, "idMappingTable", required: true

    define_shape_methods
  end

  class UpdateIdNamespaceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the ID namespace association that you want to
    # update.
    member id_namespace_association_identifier : ::String, "idNamespaceAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "idNamespaceAssociationIdentifier"}

    # **Required.**
    # The unique identifier of the membership that contains the ID namespace
    # association that you want to update.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # A new name for the ID namespace association.
    member name : ::String, "name"

    # A new description for the ID namespace association.
    member description : ::String, "description"

    # The configuration settings for the ID mapping table.
    member id_mapping_config : AWS::CleanRooms::IdMappingConfig, "idMappingConfig"

    define_shape_methods
  end

  class UpdateIdNamespaceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated ID namespace association.
    member id_namespace_association : AWS::CleanRooms::IdNamespaceAssociation, "idNamespaceAssociation", required: true

    define_shape_methods
  end

  class UpdateIntermediateTableAnalysisRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership that contains the intermediate
    # table.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The unique identifier of the intermediate table for which to update
    # the analysis rule.
    member intermediate_table_identifier : ::String, "intermediateTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "intermediateTableIdentifier"}

    # **Required.**
    # The type of analysis rule to update. Currently, only `CUSTOM` is
    # supported.
    member analysis_rule_type : (AWS::CleanRooms::IntermediateTableAnalysisRuleType | ::String), "analysisRuleType", converter: AWS::CleanRooms::Converters::IntermediateTableAnalysisRuleType, ignore_serialize: true, required: true, http: {location: :label, wire: "analysisRuleType"}

    # **Required.**
    # The updated analysis rule policy for the intermediate table.
    member analysis_rule_policy : AWS::CleanRooms::IntermediateTableAnalysisRulePolicy::Type, "analysisRulePolicy", converter: AWS::CleanRooms::IntermediateTableAnalysisRulePolicy, required: true

    define_shape_methods
  end

  class UpdateIntermediateTableAnalysisRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated analysis rule for the intermediate table.
    member analysis_rule : AWS::CleanRooms::IntermediateTableAnalysisRule, "analysisRule", required: true

    define_shape_methods
  end

  class UpdateIntermediateTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the intermediate table to update.
    member intermediate_table_identifier : ::String, "intermediateTableIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "intermediateTableIdentifier"}

    # **Required.**
    # The unique identifier of the membership that contains the intermediate
    # table.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # A new description for the intermediate table.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the customer-managed KMS key to use
    # for encrypting future population data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The list of columns with updated type definitions. Only the type of
    # existing columns can be updated.
    member columns : ::Array(AWS::CleanRooms::IntermediateTableColumn), "columns"

    define_shape_methods
  end

  class UpdateIntermediateTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated intermediate table.
    member intermediate_table : AWS::CleanRooms::IntermediateTable, "intermediateTable", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intermediate_table="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # An indicator as to whether query logging has been enabled or disabled
    # for the membership.
    #
    # When `ENABLED`, Clean Rooms logs details about queries run within this
    # collaboration and those logs can be viewed in Amazon CloudWatch Logs.
    # The default value is `DISABLED`.
    member query_log_status : (AWS::CleanRooms::MembershipQueryLogStatus | ::String), "queryLogStatus", converter: AWS::CleanRooms::Converters::MembershipQueryLogStatus

    # An indicator as to whether job logging has been enabled or disabled
    # for the collaboration.
    #
    # When `ENABLED`, Clean Rooms logs details about jobs run within this
    # collaboration and those logs can be viewed in Amazon CloudWatch Logs.
    # The default value is `DISABLED`.
    member job_log_status : (AWS::CleanRooms::MembershipJobLogStatus | ::String), "jobLogStatus", converter: AWS::CleanRooms::Converters::MembershipJobLogStatus

    # The default protected query result configuration as specified by the
    # member who can receive results.
    member default_result_configuration : AWS::CleanRooms::MembershipProtectedQueryResultConfiguration, "defaultResultConfiguration"

    # The default job result configuration.
    member default_job_result_configuration : AWS::CleanRooms::MembershipProtectedJobResultConfiguration, "defaultJobResultConfiguration"

    # The payment configuration to update for the membership.
    member membership_payment_configuration : AWS::CleanRooms::UpdateMembershipPaymentConfiguration, "membershipPaymentConfiguration"

    define_shape_methods
  end

  class UpdateMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member membership : AWS::CleanRooms::Membership, "membership", required: true

    define_shape_methods
  end

  # An object representing the payment responsibilities to update for the
  # membership.
  class UpdateMembershipPaymentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member query_compute : AWS::CleanRooms::MembershipQueryComputePaymentConfig, "queryCompute"

    member machine_learning : AWS::CleanRooms::MembershipMLPaymentConfig, "machineLearning"

    member job_compute : AWS::CleanRooms::MembershipJobComputePaymentConfig, "jobCompute"

    define_shape_methods
  end

  class UpdatePrivacyBudgetTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for one of your memberships for a collaboration.
    # The privacy budget template is updated in the collaboration that this
    # membership belongs to. Accepts a membership ID.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # A unique identifier for your privacy budget template that you want to
    # update.
    member privacy_budget_template_identifier : ::String, "privacyBudgetTemplateIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "privacyBudgetTemplateIdentifier"}

    # **Required.**
    # Specifies the type of the privacy budget template.
    member privacy_budget_type : (AWS::CleanRooms::PrivacyBudgetType | ::String), "privacyBudgetType", converter: AWS::CleanRooms::Converters::PrivacyBudgetType, required: true

    # Specifies the epsilon and noise parameters for the privacy budget
    # template.
    member parameters : AWS::CleanRooms::PrivacyBudgetTemplateUpdateParameters::Type, "parameters", converter: AWS::CleanRooms::PrivacyBudgetTemplateUpdateParameters

    define_shape_methods
  end

  class UpdatePrivacyBudgetTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary of the privacy budget template.
    member privacy_budget_template : AWS::CleanRooms::PrivacyBudgetTemplate, "privacyBudgetTemplate", required: true

    define_shape_methods
  end

  class UpdateProtectedJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for a member of a protected job instance.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The identifier of the protected job to update.
    member protected_job_identifier : ::String, "protectedJobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "protectedJobIdentifier"}

    # **Required.**
    # The target status of a protected job. Used to update the execution
    # status of a currently running job.
    member target_status : (AWS::CleanRooms::TargetProtectedJobStatus | ::String), "targetStatus", converter: AWS::CleanRooms::Converters::TargetProtectedJobStatus, required: true

    define_shape_methods
  end

  class UpdateProtectedJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The protected job output.
    member protected_job : AWS::CleanRooms::ProtectedJob, "protectedJob", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " protected_job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateProtectedQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for a member of a protected query instance.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The identifier for a protected query instance.
    member protected_query_identifier : ::String, "protectedQueryIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "protectedQueryIdentifier"}

    # **Required.**
    # The target status of a query. Used to update the execution status of a
    # currently running query.
    member target_status : (AWS::CleanRooms::TargetProtectedQueryStatus | ::String), "targetStatus", converter: AWS::CleanRooms::Converters::TargetProtectedQueryStatus, required: true

    define_shape_methods
  end

  class UpdateProtectedQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The protected query output.
    member protected_query : AWS::CleanRooms::ProtectedQuery, "protectedQuery", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " protected_query="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # A reason code for the exception.
    member reason : (AWS::CleanRooms::ValidationExceptionReason | ::String), "reason", converter: AWS::CleanRooms::Converters::ValidationExceptionReason

    # Validation errors for specific input parameters.
    member field_list : ::Array(AWS::CleanRooms::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the specified constraints.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes validation errors for specific input parameters.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the input parameter.
    member name : ::String, "name", required: true

    # **Required.**
    # A message for the input validation error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::ValidationExceptionReason, ValidationExceptionReason,
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {InvalidConfiguration, "INVALID_CONFIGURATION", ""},
    {InvalidQuery, "INVALID_QUERY", ""},
    {IamSynchronizationDelay, "IAM_SYNCHRONIZATION_DELAY", ""},
  )

  # The configuration of the compute resources for workers running an
  # analysis with the Clean Rooms SQL analytics engine.
  class WorkerComputeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The worker compute configuration type.
    member type_ : (AWS::CleanRooms::WorkerComputeType | ::String), "type", converter: AWS::CleanRooms::Converters::WorkerComputeType

    # The number of workers.
    #
    # SQL queries support a minimum value of 2 and a maximum value of 400.
    #
    # PySpark jobs support a minimum value of 4 and a maximum value of 128.
    member number : ::Int32, "number"

    # The configuration properties for the worker compute environment. These
    # properties allow you to customize the compute settings for your Clean
    # Rooms workloads.
    member properties : AWS::CleanRooms::WorkerComputeConfigurationProperties::Type, "properties", converter: AWS::CleanRooms::WorkerComputeConfigurationProperties

    define_shape_methods
  end

  # The configuration properties that define the compute environment settings
  # for workers in Clean Rooms. These properties enable customization of the
  # underlying compute environment to optimize performance for your specific
  # workloads.
  module WorkerComputeConfigurationProperties
    module Readers
      define_variant_readers(
        {as_spark, Variants::Spark, ::Hash(::String, ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Spark configuration properties for SQL and PySpark workloads. This
      # map contains key-value pairs that configure Apache Spark settings to
      # optimize performance for your data processing jobs. You can specify up
      # to 50 Spark properties, with each key being 1-200 characters and each
      # value being 0-500 characters. These properties allow you to adjust
      # compute capacity for large datasets and complex workloads.
      class Spark
        getter value : ::Hash(::String, ::String)

        def initialize(@value : ::Hash(::String, ::String))
        end

        include Readers
        override_variant_reader(as_spark, ::Hash(::String, ::String))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => ::String
          pull.read_object do |__key|
            h[__key] = ::String.new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Spark | Unknown

    define_variant_factories(
      {spark, Spark, ::Hash(::String, ::String)},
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
                 when "spark" then Variants::Spark.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "WorkerComputeConfigurationProperties",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "WorkerComputeConfigurationProperties",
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
              in Variants::Spark then "spark"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRooms::WorkerComputeConfigurationProperties::Unknown"))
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
        pull.read_array { arr << ::AWS::CleanRooms::WorkerComputeConfigurationProperties.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRooms::WorkerComputeConfigurationProperties.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRooms::WorkerComputeConfigurationProperties.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRooms::WorkerComputeConfigurationProperties.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRooms::WorkerComputeType, WorkerComputeType,
    {Cr1X, "CR.1X", ""},
    {Cr4X, "CR.4X", ""},
    {Cr8X, "CR.8X", ""},
  )
end
