require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudWatchLogs
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient permissions to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # A structure that contains information about one CloudWatch Logs account
  # policy.
  class AccountPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the account policy.
    member policy_name : ::String, "policyName"

    # The policy document for this account policy.
    #
    # The JSON specified in `policyDocument` can be up to 30,720 characters.
    member policy_document : ::String, "policyDocument"

    # The date and time that this policy was most recently updated.
    member last_updated_time : ::Int64, "lastUpdatedTime"

    # The type of policy for this account policy.
    member policy_type : (AWS::CloudWatchLogs::PolicyType | ::String), "policyType", converter: AWS::CloudWatchLogs::Converters::PolicyType

    # The scope of the account policy.
    member scope : (AWS::CloudWatchLogs::Scope | ::String), "scope", converter: AWS::CloudWatchLogs::Converters::Scope

    # The log group selection criteria that is used for this policy.
    member selection_criteria : ::String, "selectionCriteria"

    # The Amazon Web Services account ID that the policy applies to.
    member account_id : ::String, "accountId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::ActionStatus, ActionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {ClientError, "CLIENT_ERROR", ""},
    {Failed, "FAILED", ""},
    {Complete, "COMPLETE", ""},
  )

  # This object defines one key that will be added with the
  # [addKeys](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-addKeys)
  # processor.
  class AddKeyEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the new entry to be added to the log event
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the new entry to be added to the log event
    member value : ::String, "value", required: true

    # Specifies whether to overwrite the value if the key already exists in
    # the log event. If you omit this, the default is `false`.
    member overwrite_if_exists : ::Bool, "overwriteIfExists", default: false

    define_shape_methods
  end

  # This processor adds new key-value pairs to the log event.
  #
  # For more information about this processor including examples, see
  # [addKeys](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-addKeys)
  # in the *CloudWatch Logs User Guide*.
  class AddKeys
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of objects, where each object contains the information about
    # one key to add to the log event.
    member entries : ::Array(AWS::CloudWatchLogs::AddKeyEntry), "entries", required: true

    define_shape_methods
  end

  # Contains an aggregate summary of log groups grouped by data source
  # characteristics, including the count of log groups and their grouping
  # identifiers.
  class AggregateLogGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of log groups in this aggregate summary group.
    member log_group_count : ::Int32, "logGroupCount"

    # An array of key-value pairs that identify the data source
    # characteristics used to group the log groups.
    #
    # The size and content of this array depends on the `groupBy` parameter
    # specified in the request.
    member grouping_identifiers : ::Array(AWS::CloudWatchLogs::GroupingIdentifier), "groupingIdentifiers"

    define_shape_methods
  end

  # This structure represents one anomaly that has been found by a logs
  # anomaly detector.
  #
  # For more information about patterns and anomalies, see
  # [CreateLogAnomalyDetector](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_CreateLogAnomalyDetector.html).
  class Anomaly
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID that CloudWatch Logs assigned to this anomaly.
    member anomaly_id : ::String, "anomalyId", required: true

    # **Required.**
    # The ID of the pattern used to help identify this anomaly.
    member pattern_id : ::String, "patternId", required: true

    # **Required.**
    # The ARN of the anomaly detector that identified this anomaly.
    member anomaly_detector_arn : ::String, "anomalyDetectorArn", required: true

    # **Required.**
    # The pattern used to help identify this anomaly, in string format.
    member pattern_string : ::String, "patternString", required: true

    # **Required.**
    # The date and time when the anomaly detector first saw this anomaly. It
    # is specified as epoch time, which is the number of seconds since
    # `January 1, 1970, 00:00:00 UTC`.
    member first_seen : ::Int64, "firstSeen", default: 0_i64, required: true

    # **Required.**
    # The date and time when the anomaly detector most recently saw this
    # anomaly. It is specified as epoch time, which is the number of seconds
    # since `January 1, 1970, 00:00:00 UTC`.
    member last_seen : ::Int64, "lastSeen", default: 0_i64, required: true

    # **Required.**
    # A human-readable description of the anomaly. This description is
    # generated by CloudWatch Logs.
    member description : ::String, "description", required: true

    # **Required.**
    # Specifies whether this anomaly is still ongoing.
    member active : ::Bool, "active", required: true

    # **Required.**
    # Indicates the current state of this anomaly. If it is still being
    # treated as an anomaly, the value is `Active`. If you have suppressed
    # this anomaly by using the
    # [UpdateAnomaly](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_UpdateAnomaly.html)
    # operation, the value is `Suppressed`. If this behavior is now
    # considered to be normal, the value is `Baseline`.
    member state : (AWS::CloudWatchLogs::State | ::String), "state", converter: AWS::CloudWatchLogs::Converters::State, required: true

    # **Required.**
    # A map showing times when the anomaly detector ran, and the number of
    # occurrences of this anomaly that were detected at each of those runs.
    # The times are specified in epoch time, which is the number of seconds
    # since `January 1, 1970, 00:00:00 UTC`.
    member histogram : ::Hash(::String, ::Int64), "histogram", required: true

    # **Required.**
    # An array of sample log event messages that are considered to be part
    # of this anomaly.
    member log_samples : ::Array(AWS::CloudWatchLogs::LogEvent), "logSamples", required: true

    # **Required.**
    # An array of structures where each structure contains information about
    # one token that makes up the pattern.
    member pattern_tokens : ::Array(AWS::CloudWatchLogs::PatternToken), "patternTokens", required: true

    # **Required.**
    # An array of ARNS of the log groups that contained log events
    # considered to be part of this anomaly.
    member log_group_arn_list : ::Array(::String), "logGroupArnList", required: true

    # The pattern used to help identify this anomaly, in regular expression
    # format.
    member pattern_regex : ::String, "patternRegex"

    # The priority level of this anomaly, as determined by CloudWatch Logs.
    # Priority is computed based on log severity labels such as `FATAL` and
    # `ERROR` and the amount of deviation from the baseline. Possible values
    # are `HIGH`, `MEDIUM`, and `LOW`.
    member priority : ::String, "priority"

    # Indicates whether this anomaly is currently suppressed. To suppress an
    # anomaly, use
    # [UpdateAnomaly](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_UpdateAnomaly.html).
    member suppressed : ::Bool, "suppressed"

    # If the anomaly is suppressed, this indicates when it was suppressed.
    member suppressed_date : ::Int64, "suppressedDate", default: 0_i64

    # If the anomaly is suppressed, this indicates when the suppression will
    # end. If this value is `0`, the anomaly was suppressed with no
    # expiration, with the `INFINITE` value.
    member suppressed_until : ::Int64, "suppressedUntil", default: 0_i64

    # If this anomaly is suppressed, this field is `true` if the suppression
    # is because the pattern is suppressed. If `false`, then only this
    # particular anomaly is suppressed.
    member is_pattern_level_suppression : ::Bool, "isPatternLevelSuppression"

    define_shape_methods
  end

  # Contains information about one anomaly detector in the account.
  class AnomalyDetector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the anomaly detector.
    member anomaly_detector_arn : ::String, "anomalyDetectorArn"

    # The name of the anomaly detector.
    member detector_name : ::String, "detectorName"

    # A list of the ARNs of the log groups that this anomaly detector
    # watches.
    member log_group_arn_list : ::Array(::String), "logGroupArnList"

    # Specifies how often the anomaly detector runs and look for anomalies.
    member evaluation_frequency : (AWS::CloudWatchLogs::EvaluationFrequency | ::String), "evaluationFrequency", converter: AWS::CloudWatchLogs::Converters::EvaluationFrequency

    member filter_pattern : ::String, "filterPattern"

    # Specifies the current status of the anomaly detector. To pause an
    # anomaly detector, use the `enabled` parameter in the
    # [UpdateLogAnomalyDetector](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_UpdateLogAnomalyDetector.html)
    # operation.
    member anomaly_detector_status : (AWS::CloudWatchLogs::AnomalyDetectorStatus | ::String), "anomalyDetectorStatus", converter: AWS::CloudWatchLogs::Converters::AnomalyDetectorStatus

    # The ARN of the KMS key assigned to this anomaly detector, if any.
    member kms_key_id : ::String, "kmsKeyId"

    # The date and time when this anomaly detector was created.
    member creation_time_stamp : ::Int64, "creationTimeStamp", default: 0_i64

    # The date and time when this anomaly detector was most recently
    # modified.
    member last_modified_time_stamp : ::Int64, "lastModifiedTimeStamp", default: 0_i64

    # The number of days used as the life cycle of anomalies. After this
    # time, anomalies are automatically baselined and the anomaly detector
    # model will treat new occurrences of similar event as normal.
    member anomaly_visibility_time : ::Int64, "anomalyVisibilityTime"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::AnomalyDetectorStatus, AnomalyDetectorStatus,
    {Initializing, "INITIALIZING", ""},
    {Training, "TRAINING", ""},
    {Analyzing, "ANALYZING", ""},
    {Failed, "FAILED", ""},
    {Deleted, "DELETED", ""},
    {Paused, "PAUSED", ""},
  )

  # Sends the secret value in the header named by `headerName`, for example
  # `x-api-key: secret-value`.
  class ApiKeyAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the HTTP header that carries the API key. The name can't
    # start with `x-amz-` or `proxy-`.
    member header_name : ::String, "headerName", required: true

    # **Required.**
    # The ARN of the Secrets Manager secret whose value is the API key,
    # exactly as the endpoint expects it.
    member secret_arn : ::String, "secretArn", required: true

    define_shape_methods
  end

  class AssociateKmsKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log group.
    #
    # In your `AssociateKmsKey` operation, you must specify either the
    # `resourceIdentifier` parameter or the `logGroup` parameter, but you
    # can't specify both.
    member log_group_name : ::String, "logGroupName"

    # **Required.**
    # The Amazon Resource Name (ARN) of the KMS key to use when encrypting
    # log data. This must be a symmetric KMS key. For more information, see
    # [Amazon Resource
    # Names](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-kms)
    # and [Using Symmetric and Asymmetric
    # Keys](https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html).
    member kms_key_id : ::String, "kmsKeyId", required: true

    # Specifies the target for this operation. You must specify one of the
    # following:
    #
    # - Specify the following ARN to have future
    #   [GetQueryResults](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_GetQueryResults.html)
    #   operations in this account encrypt the results with the specified
    #   KMS key. Replace *REGION* and *ACCOUNT_ID* with your Region and
    #   account ID. `arn:aws:logs:REGION:ACCOUNT_ID:query-result:*`
    # - Specify the ARN of a log group to have CloudWatch Logs use the KMS
    #   key to encrypt log events that are ingested and stored by that log
    #   group. The log group ARN must be in the following format. Replace
    #   *REGION* and *ACCOUNT_ID* with your Region and account ID.
    #   `arn:aws:logs:REGION:ACCOUNT_ID:log-group:LOG_GROUP_NAME`
    #
    # In your `AssociateKmsKey` operation, you must specify either the
    # `resourceIdentifier` parameter or the `logGroup` parameter, but you
    # can't specify both.
    member resource_identifier : ::String, "resourceIdentifier"

    define_shape_methods
  end

  class AssociateSourceToS3TableIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 Table Integration to
    # associate the data source with.
    member integration_arn : ::String, "integrationArn", required: true

    # **Required.**
    # The data source to associate with the S3 Table Integration. Contains
    # the name and type of the data source.
    member data_source : AWS::CloudWatchLogs::DataSource, "dataSource", required: true

    define_shape_methods
  end

  class AssociateSourceToS3TableIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the association between the data source and
    # S3 Table Integration.
    member identifier : ::String, "identifier"

    define_shape_methods
  end

  # Sends `Authorization: Bearer secret-value`.
  class BearerTokenAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Secrets Manager secret whose value is the bearer token.
    member secret_arn : ::String, "secretArn", required: true

    define_shape_methods
  end

  # The `CSV` processor parses comma-separated values (CSV) from the log
  # events into columns.
  #
  # For more information about this processor including examples, see
  # [csv](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-Configurable.html#CloudWatch-Logs-Transformation-csv)
  # in the *CloudWatch Logs User Guide*.
  class CSV
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The character used used as a text qualifier for a single column of
    # data. If you omit this, the double quotation mark `"` character is
    # used.
    member quote_character : ::String, "quoteCharacter"

    # The character used to separate each column in the original
    # comma-separated value log event. If you omit this, the processor looks
    # for the comma `,` character as the delimiter.
    member delimiter : ::String, "delimiter"

    # An array of names to use for the columns in the transformed log event.
    #
    # If you omit this, default column names (`[column_1, column_2 ...]`)
    # are used.
    member columns : ::Array(::String), "columns"

    # The path to the field in the log event that has the comma separated
    # values to be parsed. If you omit this value, the whole log message is
    # processed.
    member source : ::String, "source"

    # The path to the parent field to put transformed key value pairs under.
    # If you omit this value, the key value pairs will be placed under the
    # root node.
    member destination : ::String, "destination"

    define_shape_methods
  end

  class CancelExportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the export task.
    member task_id : ::String, "taskId", required: true

    define_shape_methods
  end

  class CancelImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the import task to cancel.
    member import_id : ::String, "importId", required: true

    define_shape_methods
  end

  class CancelImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the cancelled import task.
    member import_id : ::String, "importId"

    # Statistics about the import progress at the time of cancellation.
    member import_statistics : AWS::CloudWatchLogs::ImportStatistics, "importStatistics"

    # The final status of the import task. This will be set to CANCELLED.
    member import_status : (AWS::CloudWatchLogs::ImportStatus | ::String), "importStatus", converter: AWS::CloudWatchLogs::Converters::ImportStatus

    # The timestamp when the import task was created, expressed as the
    # number of milliseconds after Jan 1, 1970 00:00:00 UTC.
    member creation_time : ::Int64, "creationTime"

    # The timestamp when the import task was cancelled, expressed as the
    # number of milliseconds after Jan 1, 1970 00:00:00 UTC.
    member last_updated_time : ::Int64, "lastUpdatedTime"

    define_shape_methods
  end

  # A structure containing information about the deafult settings and
  # available settings that you can use to configure a
  # [delivery](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_Delivery.html)
  # or a [delivery
  # destination](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_DeliveryDestination.html).
  class ConfigurationTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string specifying which service this configuration template applies
    # to. For more information about supported services see [Enable logging
    # from Amazon Web Services
    # services.](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/AWS-logs-and-resource-policy.html).
    member service : ::String, "service"

    # A string specifying which log type this configuration template applies
    # to.
    member log_type : ::String, "logType"

    # A string specifying which resource type this configuration template
    # applies to.
    member resource_type : ::String, "resourceType"

    # A string specifying which destination type this configuration template
    # applies to.
    member delivery_destination_type : (AWS::CloudWatchLogs::DeliveryDestinationType | ::String), "deliveryDestinationType", converter: AWS::CloudWatchLogs::Converters::DeliveryDestinationType

    # A mapping that displays the default value of each property within a
    # delivery's configuration, if it is not specified in the request.
    member default_delivery_config_values : AWS::CloudWatchLogs::ConfigurationTemplateDeliveryConfigValues, "defaultDeliveryConfigValues"

    # The allowed fields that a caller can use in the `recordFields`
    # parameter of a
    # [CreateDelivery](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_CreateDelivery.html)
    # or
    # [UpdateDeliveryConfiguration](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_UpdateDeliveryConfiguration.html)
    # operation.
    member allowed_fields : ::Array(AWS::CloudWatchLogs::RecordField), "allowedFields"

    # The list of delivery destination output formats that are supported by
    # this log source.
    member allowed_output_formats : ::Array((AWS::CloudWatchLogs::OutputFormat | ::String)), "allowedOutputFormats", converter: ::JSON::ArrayConverter(AWS::CloudWatchLogs::Converters::OutputFormat)

    # The action permissions that a caller needs to have to be able to
    # successfully create a delivery source on the desired resource type
    # when calling
    # [PutDeliverySource](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutDeliverySource.html).
    member allowed_action_for_allow_vended_logs_delivery_for_resource : ::String, "allowedActionForAllowVendedLogsDeliveryForResource"

    # The valid values that a caller can use as field delimiters when
    # calling
    # [CreateDelivery](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_CreateDelivery.html)
    # or
    # [UpdateDeliveryConfiguration](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_UpdateDeliveryConfiguration.html)
    # on a delivery that delivers in `Plain`, `W3C`, or `Raw` format.
    member allowed_field_delimiters : ::Array(::String), "allowedFieldDelimiters"

    # The list of variable fields that can be used in the suffix path of a
    # delivery that delivers to an S3 bucket.
    member allowed_suffix_path_fields : ::Array(::String), "allowedSuffixPathFields"

    # The schema of the delivery source configuration that is available for
    # this log type. Each element describes a configuration that can be set
    # when calling
    # [PutDeliverySource](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutDeliverySource.html),
    # including the configuration name, type, and default value.
    member delivery_source_configuration : ::Array(AWS::CloudWatchLogs::DeliverySourceConfigurationSchema), "deliverySourceConfiguration"

    # The S3 Tables integration configuration for this configuration
    # template, including the datasource name and type.
    member s3_tables_integration : AWS::CloudWatchLogs::S3TablesIntegration, "s3TablesIntegration"

    define_shape_methods
  end

  # This structure contains the default values that are used for each
  # configuration parameter when you use
  # [CreateDelivery](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_CreateDelivery.html)
  # to create a deliver under the current service type, resource type, and
  # log type.
  class ConfigurationTemplateDeliveryConfigValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default record fields that will be delivered when a list of record
    # fields is not provided in a
    # [CreateDelivery](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_CreateDelivery.html)
    # operation.
    member record_fields : ::Array(::String), "recordFields"

    # The default field delimiter that is used in a
    # [CreateDelivery](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_CreateDelivery.html)
    # operation when the field delimiter is not specified in that operation.
    # The field delimiter is used only when the final output delivery is in
    # `Plain`, `W3C`, or `Raw` format.
    member field_delimiter : ::String, "fieldDelimiter"

    # The delivery parameters that are used when you create a delivery to a
    # delivery destination that is an S3 Bucket.
    member s3_delivery_configuration : AWS::CloudWatchLogs::S3DeliveryConfiguration, "s3DeliveryConfiguration"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This operation attempted to create a resource that already exists.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # This processor copies values within a log event. You can also use this
  # processor to add metadata to log events by copying the values of the
  # following metadata keys into the log events: `@logGroupName`,
  # `@logGroupStream`, `@accountId`, `@regionName`.
  #
  # For more information about this processor including examples, see
  # [copyValue](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-copyValue)
  # in the *CloudWatch Logs User Guide*.
  class CopyValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of `CopyValueEntry` objects, where each object contains the
    # information about one field value to copy.
    member entries : ::Array(AWS::CloudWatchLogs::CopyValueEntry), "entries", required: true

    define_shape_methods
  end

  # This object defines one value to be copied with the
  # [copyValue](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-copyValue)
  # processor.
  class CopyValueEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key to copy.
    member source : ::String, "source", required: true

    # **Required.**
    # The key of the field to copy the value to.
    member target : ::String, "target", required: true

    # Specifies whether to overwrite the value if the destination key
    # already exists. If you omit this, the default is `false`.
    member overwrite_if_exists : ::Bool, "overwriteIfExists", default: false

    define_shape_methods
  end

  class CreateDeliveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the delivery source to use for this delivery.
    member delivery_source_name : ::String, "deliverySourceName", required: true

    # **Required.**
    # The ARN of the delivery destination to use for this delivery.
    member delivery_destination_arn : ::String, "deliveryDestinationArn", required: true

    # The list of record fields to be delivered to the destination, in
    # order. If the delivery's log source has mandatory fields, they must be
    # included in this list.
    member record_fields : ::Array(::String), "recordFields"

    # The field delimiter to use between record fields when the final output
    # format of a delivery is in `Plain`, `W3C`, or `Raw` format.
    member field_delimiter : ::String, "fieldDelimiter"

    # This structure contains parameters that are valid only when the
    # delivery's delivery destination is an S3 bucket.
    member s3_delivery_configuration : AWS::CloudWatchLogs::S3DeliveryConfiguration, "s3DeliveryConfiguration"

    # An optional list of key-value pairs to associate with the resource.
    #
    # For more information about tagging, see [Tagging Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateDeliveryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains information about the delivery that you just
    # created.
    member delivery : AWS::CloudWatchLogs::Delivery, "delivery"

    define_shape_methods
  end

  class CreateExportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the export task.
    member task_name : ::String, "taskName"

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    # Export only log streams that match the provided prefix. If you don't
    # specify a value, no prefix filter is applied.
    member log_stream_name_prefix : ::String, "logStreamNamePrefix"

    # **Required.**
    # The start time of the range for the request, expressed as the number
    # of milliseconds after `Jan 1, 1970 00:00:00 UTC`. Events with a
    # timestamp earlier than this time are not exported.
    member from : ::Int64, "from", required: true

    # **Required.**
    # The end time of the range for the request, expressed as the number of
    # milliseconds after `Jan 1, 1970 00:00:00 UTC`. Events with a timestamp
    # later than this time are not exported.
    #
    # You must specify a time that is not earlier than when this log group
    # was created.
    member to : ::Int64, "to", required: true

    # **Required.**
    # The name of S3 bucket for the exported log data. The bucket must be in
    # the same Amazon Web Services Region.
    member destination : ::String, "destination", required: true

    # The prefix used as the start of the key for every object exported. If
    # you don't specify a value, the default is `exportedlogs`.
    #
    # The length of this parameter must comply with the S3 object key name
    # length limits. The object key name is a sequence of Unicode characters
    # with UTF-8 encoding, and can be up to 1,024 bytes.
    member destination_prefix : ::String, "destinationPrefix"

    define_shape_methods
  end

  class CreateExportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the export task.
    member task_id : ::String, "taskId"

    define_shape_methods
  end

  class CreateImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the source to import from.
    member import_source_arn : ::String, "importSourceArn", required: true

    # **Required.**
    # The ARN of the IAM role that grants CloudWatch Logs permission to
    # import from the CloudTrail Lake Event Data Store.
    member import_role_arn : ::String, "importRoleArn", required: true

    # Optional filters to constrain the import by CloudTrail event time.
    # Times are specified in Unix timestamp milliseconds. The range of data
    # being imported must be within the specified source's retention period.
    member import_filter : AWS::CloudWatchLogs::ImportFilter, "importFilter"

    define_shape_methods
  end

  class CreateImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the import task.
    member import_id : ::String, "importId"

    # The ARN of the CloudWatch Logs log group created as the destination
    # for the imported events.
    member import_destination_arn : ::String, "importDestinationArn"

    # The timestamp when the import task was created, expressed as the
    # number of milliseconds after Jan 1, 1970 00:00:00 UTC.
    member creation_time : ::Int64, "creationTime"

    define_shape_methods
  end

  class CreateLogAnomalyDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array containing the ARN of the log group that this anomaly
    # detector will watch. You can specify only one log group ARN.
    member log_group_arn_list : ::Array(::String), "logGroupArnList", required: true

    # A name for this anomaly detector.
    member detector_name : ::String, "detectorName"

    # Specifies how often the anomaly detector is to run and look for
    # anomalies. Set this value according to the frequency that the log
    # group receives new logs. For example, if the log group receives new
    # log events every 10 minutes, then 15 minutes might be a good setting
    # for `evaluationFrequency` .
    member evaluation_frequency : (AWS::CloudWatchLogs::EvaluationFrequency | ::String), "evaluationFrequency", converter: AWS::CloudWatchLogs::Converters::EvaluationFrequency

    # You can use this parameter to limit the anomaly detection model to
    # examine only log events that match the pattern you specify here. For
    # more information, see [Filter and Pattern
    # Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/FilterAndPatternSyntax.html).
    member filter_pattern : ::String, "filterPattern"

    # Optionally assigns a KMS key to secure this anomaly detector and its
    # findings. If a key is assigned, the anomalies found and the model used
    # by this detector are encrypted at rest with the key. If a key is
    # assigned to an anomaly detector, a user must have permissions for both
    # this key and for the anomaly detector to retrieve information about
    # the anomalies that it finds.
    #
    # Make sure the value provided is a valid KMS key ARN. For more
    # information about using a KMS key and to see the required IAM policy,
    # see [Use a KMS key with an anomaly
    # detector](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/LogsAnomalyDetection-KMS.html).
    member kms_key_id : ::String, "kmsKeyId"

    # The number of days to have visibility on an anomaly. After this time
    # period has elapsed for an anomaly, it will be automatically baselined
    # and the anomaly detector will treat new occurrences of a similar
    # anomaly as normal. Therefore, if you do not correct the cause of an
    # anomaly during the time period specified in `anomalyVisibilityTime`,
    # it will be considered normal going forward and will not be detected as
    # an anomaly.
    member anomaly_visibility_time : ::Int64, "anomalyVisibilityTime"

    # An optional list of key-value pairs to associate with the resource.
    #
    # For more information about tagging, see [Tagging Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateLogAnomalyDetectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the log anomaly detector that you just created.
    member anomaly_detector_arn : ::String, "anomalyDetectorArn"

    define_shape_methods
  end

  class CreateLogGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the log group.
    member log_group_name : ::String, "logGroupName", required: true

    # The Amazon Resource Name (ARN) of the KMS key to use when encrypting
    # log data. For more information, see [Amazon Resource
    # Names](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-kms).
    member kms_key_id : ::String, "kmsKeyId"

    # The key-value pairs to use for the tags.
    #
    # You can grant users access to certain log groups while preventing them
    # from accessing other log groups. To do so, tag your groups and use IAM
    # policies that refer to those tags. To assign tags when you create a
    # log group, you must have either the `logs:TagResource` or
    # `logs:TagLogGroup` permission. For more information about tagging, see
    # [Tagging Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html).
    # For more information about using tags to control access, see
    # [Controlling access to Amazon Web Services resources using
    # tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_tags.html).
    member tags : ::Hash(::String, ::String), "tags"

    # Use this parameter to specify the log group class for this log group.
    # There are four classes:
    #
    # - The `Standard` log class supports all CloudWatch Logs features.
    # - The `Infrequent Access` log class supports a subset of CloudWatch
    #   Logs features and incurs lower costs.
    # - The `Essentials` log class supports a subset of CloudWatch Logs
    #   features and incurs lower costs.
    # - Use the `Delivery` log class only for delivering Lambda logs to
    #   store in Amazon S3 or Amazon Data Firehose. Log events in log groups
    #   in the Delivery class are kept in CloudWatch Logs for only one day.
    #   This log class doesn't offer rich CloudWatch Logs capabilities such
    #   as CloudWatch Logs Insights queries.
    #
    # If you omit this parameter, the default of `STANDARD` is used.
    #
    # **Important:**
    #
    # The value of `logGroupClass` can't be changed after a log group is
    # created.
    #
    # For details about the features supported by each class, see [Log
    # classes](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch_Logs_Log_Classes.html)
    member log_group_class : (AWS::CloudWatchLogs::LogGroupClass | ::String), "logGroupClass", converter: AWS::CloudWatchLogs::Converters::LogGroupClass

    # Use this parameter to enable deletion protection for the new log
    # group. When enabled on a log group, deletion protection blocks all
    # deletion operations until it is explicitly disabled. By default log
    # groups are created without deletion protection enabled.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled"

    define_shape_methods
  end

  class CreateLogStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    # **Required.**
    # The name of the log stream.
    member log_stream_name : ::String, "logStreamName", required: true

    define_shape_methods
  end

  class CreateLookupTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the lookup table. The name must be unique within your
    # account and Region. The name can contain only alphanumeric characters
    # and underscores, and can be up to 256 characters long.
    member lookup_table_name : ::String, "lookupTableName", required: true

    # A description of the lookup table. The description can be up to 1024
    # characters long.
    member description : ::String, "description"

    # The CSV content of the lookup table. The first row must be a header
    # row with column names. The content must use UTF-8 encoding and not
    # exceed 10 MB.
    #
    # You must specify either `tableBody` or `queryId`, but not both.
    member table_body : ::String, "tableBody"

    # The ID of a completed or cancelled CloudWatch Logs query whose results
    # populate the lookup table. A cancelled query populates the table with
    # the partial results that were available when the query was stopped.
    #
    # You must specify either `tableBody` or `queryId`, but not both.
    member query_id : ::String, "queryId"

    # The ARN of the KMS key to use to encrypt the lookup table data. If you
    # don't specify a key, the data is encrypted with an Amazon Web
    # Services-owned key.
    member kms_key_id : ::String, "kmsKeyId"

    # A list of key-value pairs to associate with the lookup table. You can
    # associate as many as 50 tags with a lookup table. Tags can help you
    # organize and categorize your resources.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateLookupTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the lookup table that was created.
    member lookup_table_arn : ::String, "lookupTableArn"

    # The time when the lookup table was created, expressed as the number of
    # milliseconds after `Jan 1, 1970 00:00:00 UTC`.
    member created_at : ::Int64, "createdAt"

    define_shape_methods
  end

  class CreateScheduledQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scheduled query. The name must be unique within your
    # account and region. Length must be between 1 and 300 characters.
    member name : ::String, "name", required: true

    # An optional description for the scheduled query to help identify its
    # purpose and functionality.
    member description : ::String, "description"

    # **Required.**
    # The query language to use for the scheduled query. Valid values are
    # `CWLI`, `PPL`, and `SQL`.
    member query_language : (AWS::CloudWatchLogs::QueryLanguage | ::String), "queryLanguage", converter: AWS::CloudWatchLogs::Converters::QueryLanguage, required: true

    # **Required.**
    # The query string to execute. This is the same query syntax used in
    # CloudWatch Logs Insights. Maximum length is 10,000 characters.
    member query_string : ::String, "queryString", required: true

    # An array of log group names or ARNs to query. You can specify between
    # 1 and 50 log groups. Log groups can be identified by name or full ARN.
    member log_group_identifiers : ::Array(::String), "logGroupIdentifiers"

    # **Required.**
    # A cron expression that defines when the scheduled query runs. The
    # expression uses standard cron syntax and supports minute-level
    # precision. Maximum length is 256 characters.
    member schedule_expression : ::String, "scheduleExpression", required: true

    # The timezone for evaluating the schedule expression. This determines
    # when the scheduled query executes relative to the specified timezone.
    member timezone : ::String, "timezone"

    # The time offset in seconds that defines the lookback period for the
    # query. This determines how far back in time the query searches from
    # the execution time.
    member start_time_offset : ::Int64, "startTimeOffset"

    # The time offset in seconds that defines the end of the lookback period
    # for the query. Together with `startTimeOffset`, this determines the
    # time window relative to the execution time over which the query runs.
    member end_time_offset : ::Int64, "endTimeOffset"

    # Configuration for where to deliver query results. Supports Amazon S3
    # destinations for storing query output and lookup table destinations
    # for automatically refreshing lookup tables with query results. You can
    # configure one or both destination types.
    member destination_configuration : AWS::CloudWatchLogs::DestinationConfiguration, "destinationConfiguration"

    # The start time for the scheduled query in Unix epoch format. The query
    # will not execute before this time.
    member schedule_start_time : ::Int64, "scheduleStartTime"

    # The end time for the scheduled query in Unix epoch format. The query
    # will stop executing after this time.
    member schedule_end_time : ::Int64, "scheduleEndTime"

    # **Required.**
    # The ARN of the IAM role that grants permissions to execute the query
    # and deliver results to the specified destination. The role must have
    # permissions to read from the specified log groups and write to the
    # destination.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # The initial state of the scheduled query. Valid values are `ENABLED`
    # and `DISABLED`. Default is `ENABLED`.
    member state : (AWS::CloudWatchLogs::ScheduledQueryState | ::String), "state", converter: AWS::CloudWatchLogs::Converters::ScheduledQueryState

    # Key-value pairs to associate with the scheduled query for resource
    # management and cost allocation.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateScheduledQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the created scheduled query.
    member scheduled_query_arn : ::String, "scheduledQueryArn"

    # The current state of the scheduled query.
    member state : (AWS::CloudWatchLogs::ScheduledQueryState | ::String), "state", converter: AWS::CloudWatchLogs::Converters::ScheduledQueryState

    define_shape_methods
  end

  struct DataAlreadyAcceptedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member expected_sequence_token : ::String, "expectedSequenceToken"

    member message : ::String, "message"

    define_shape_methods
  end

  # The event was already logged.
  #
  # **Important:**
  #
  # `PutLogEvents` actions are now always accepted and never return
  # `DataAlreadyAcceptedException` regardless of whether a given batch of
  # log events has already been accepted.
  class DataAlreadyAcceptedException < ServiceError
    json_error DataAlreadyAcceptedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::DataProtectionStatus, DataProtectionStatus,
    {Activated, "ACTIVATED", ""},
    {Deleted, "DELETED", ""},
    {Archived, "ARCHIVED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Represents a data source that categorizes logs by originating service
  # and log type, providing service-based organization complementing
  # traditional log groups.
  class DataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the data source.
    member name : ::String, "name", required: true

    # The type of the data source.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # Filter criteria for data sources, used to specify which data sources to
  # include in operations based on name and type.
  class DataSourceFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name pattern to filter data sources by.
    member name : ::String, "name", required: true

    # The type pattern to filter data sources by.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # This processor converts a datetime string into a format that you
  # specify.
  #
  # For more information about this processor including examples, see
  # [datetimeConverter](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-Datatype.html#CloudWatch-Logs-Transformation-datetimeConverter)
  # in the *CloudWatch Logs User Guide*.
  class DateTimeConverter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key to apply the date conversion to.
    member source : ::String, "source", required: true

    # **Required.**
    # The JSON field to store the result in.
    member target : ::String, "target", required: true

    # **Required.**
    # A list of patterns to match against the `source` field.
    member match_patterns : ::Array(::String), "matchPatterns", required: true

    # The datetime format to use for the converted data in the target field.
    #
    # If you omit this, the default of `yyyy-MM-dd'T'HH:mm:ss.SSS'Z` is
    # used.
    member target_format : ::String, "targetFormat"

    # The time zone of the source field. If you omit this, the default used
    # is the UTC zone.
    member source_timezone : ::String, "sourceTimezone"

    # The time zone of the target field. If you omit this, the default used
    # is the UTC zone.
    member target_timezone : ::String, "targetTimezone"

    # The locale of the source field. If you omit this, the default of
    # `locale.ROOT` is used.
    member locale : ::String, "locale"

    define_shape_methods
  end

  class DeleteAccountPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the policy to delete.
    member policy_name : ::String, "policyName", required: true

    # **Required.**
    # The type of policy to delete.
    member policy_type : (AWS::CloudWatchLogs::PolicyType | ::String), "policyType", converter: AWS::CloudWatchLogs::Converters::PolicyType, required: true

    # Specifies whether to preview the impact of deleting the policy without
    # deleting it. If you specify `true`, CloudWatch Logs does not delete
    # the policy and returns the estimated impact in `dryRunResult`. The
    # default is `false`.
    #
    # Specifying `dryRun` is valid only when you specify `RETENTION_POLICY`
    # for `policyType`. Only one dry run can be in progress for an account
    # at a time.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  class DeleteAccountPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The estimated impact of deleting the policy. This field is returned
    # only when the request specifies `dryRun` as `true`.
    member dry_run_result : AWS::CloudWatchLogs::DryRunResult, "dryRunResult"

    define_shape_methods
  end

  class DeleteDataProtectionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ARN of the log group that you want to delete the data
    # protection policy for.
    member log_group_identifier : ::String, "logGroupIdentifier", required: true

    define_shape_methods
  end

  class DeleteDeliveryDestinationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the delivery destination that you want to delete the
    # policy for.
    member delivery_destination_name : ::String, "deliveryDestinationName", required: true

    define_shape_methods
  end

  class DeleteDeliveryDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the delivery destination that you want to delete. You can
    # find a list of delivery destination names by using the
    # [DescribeDeliveryDestinations](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_DescribeDeliveryDestinations.html)
    # operation.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteDeliveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the delivery to delete. You can find the ID of a
    # delivery with the
    # [DescribeDeliveries](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_DescribeDeliveries.html)
    # operation.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class DeleteDeliverySourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the delivery source that you want to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the destination.
    member destination_name : ::String, "destinationName", required: true

    define_shape_methods
  end

  class DeleteIndexPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The log group to delete the index policy for. You can specify either
    # the name or the ARN of the log group.
    member log_group_identifier : ::String, "logGroupIdentifier", required: true

    define_shape_methods
  end

  class DeleteIndexPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the integration to delete. To find the name of your
    # integration, use
    # [ListIntegrations](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_ListIntegrations.html).
    member integration_name : ::String, "integrationName", required: true

    # Specify `true` to force the deletion of the integration even if vended
    # logs dashboards currently exist.
    #
    # The default is `false`.
    member force : ::Bool, "force"

    define_shape_methods
  end

  class DeleteIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # This processor deletes entries from a log event. These entries are
  # key-value pairs.
  #
  # For more information about this processor including examples, see
  # [deleteKeys](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-deleteKeys)
  # in the *CloudWatch Logs User Guide*.
  class DeleteKeys
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of keys to delete.
    member with_keys : ::Array(::String), "withKeys", required: true

    define_shape_methods
  end

  class DeleteLogAnomalyDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the anomaly detector to delete. You can find the ARNs of
    # log anomaly detectors in your account by using the
    # [ListLogAnomalyDetectors](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_ListLogAnomalyDetectors.html)
    # operation.
    member anomaly_detector_arn : ::String, "anomalyDetectorArn", required: true

    define_shape_methods
  end

  class DeleteLogGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    define_shape_methods
  end

  class DeleteLogStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    # **Required.**
    # The name of the log stream.
    member log_stream_name : ::String, "logStreamName", required: true

    define_shape_methods
  end

  class DeleteLookupTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the lookup table to delete.
    member lookup_table_arn : ::String, "lookupTableArn", required: true

    define_shape_methods
  end

  class DeleteMetricFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    # **Required.**
    # The name of the metric filter.
    member filter_name : ::String, "filterName", required: true

    define_shape_methods
  end

  class DeleteQueryDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the query definition that you want to delete. You can use
    # [DescribeQueryDefinitions](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_DescribeQueryDefinitions.html)
    # to retrieve the IDs of your saved query definitions.
    member query_definition_id : ::String, "queryDefinitionId", required: true

    define_shape_methods
  end

  class DeleteQueryDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A value of TRUE indicates that the operation succeeded. FALSE
    # indicates that the operation failed.
    member success : ::Bool, "success", default: false

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the policy to be revoked. This parameter is required.
    member policy_name : ::String, "policyName"

    # The ARN of the CloudWatch Logs resource for which the resource policy
    # needs to be deleted
    member resource_arn : ::String, "resourceArn"

    # The expected revision ID of the resource policy. Required when
    # deleting a resource-scoped policy to prevent concurrent modifications.
    member expected_revision_id : ::String, "expectedRevisionId"

    define_shape_methods
  end

  class DeleteRetentionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    define_shape_methods
  end

  class DeleteScheduledQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the scheduled query to delete.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class DeleteScheduledQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSubscriptionFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    # **Required.**
    # The name of the subscription filter.
    member filter_name : ::String, "filterName", required: true

    define_shape_methods
  end

  class DeleteSyslogConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ARN of the log group to remove the syslog configuration
    # from.
    member log_group_identifier : ::String, "logGroupIdentifier", required: true

    # The ID of the VPC endpoint associated with the syslog configuration to
    # delete.
    member vpc_endpoint_id : ::String, "vpcEndpointId"

    define_shape_methods
  end

  class DeleteTransformerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify either the name or ARN of the log group to delete the
    # transformer for. If the log group is in a source account and you are
    # using a monitoring account, you must use the log group ARN.
    member log_group_identifier : ::String, "logGroupIdentifier", required: true

    define_shape_methods
  end

  # This structure contains information about one *delivery* in your
  # account.
  #
  # A delivery is a connection between a logical *delivery source* and a
  # logical *delivery destination*.
  #
  # For more information, see
  # [CreateDelivery](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_CreateDelivery.html).
  #
  # To update an existing delivery configuration, use
  # [UpdateDeliveryConfiguration](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_UpdateDeliveryConfiguration.html).
  class Delivery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID that identifies this delivery in your account.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) that uniquely identifies this delivery.
    member arn : ::String, "arn"

    # The name of the delivery source that is associated with this delivery.
    member delivery_source_name : ::String, "deliverySourceName"

    # The ARN of the delivery destination that is associated with this
    # delivery.
    member delivery_destination_arn : ::String, "deliveryDestinationArn"

    # Displays whether the delivery destination associated with this
    # delivery is CloudWatch Logs, Amazon S3, Firehose, or X-Ray.
    member delivery_destination_type : (AWS::CloudWatchLogs::DeliveryDestinationType | ::String), "deliveryDestinationType", converter: AWS::CloudWatchLogs::Converters::DeliveryDestinationType

    # The record fields used in this delivery.
    member record_fields : ::Array(::String), "recordFields"

    # The field delimiter that is used between record fields when the final
    # output format of a delivery is in `Plain`, `W3C`, or `Raw` format.
    member field_delimiter : ::String, "fieldDelimiter"

    # This structure contains delivery configurations that apply only when
    # the delivery destination resource is an S3 bucket.
    member s3_delivery_configuration : AWS::CloudWatchLogs::S3DeliveryConfiguration, "s3DeliveryConfiguration"

    # The tags that have been assigned to this delivery.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # This structure contains information about one *delivery destination* in
  # your account. A delivery destination is an Amazon Web Services resource
  # that represents an Amazon Web Services service that logs can be sent to.
  # CloudWatch Logs, Amazon S3, Firehose, and X-Ray are supported as
  # delivery destinations.
  #
  # To configure logs delivery between a supported Amazon Web Services
  # service and a destination, you must do the following:
  #
  # - Create a delivery source, which is a logical object that represents
  #   the resource that is actually sending the logs. For more information,
  #   see
  #   [PutDeliverySource](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutDeliverySource.html).
  # - Create a *delivery destination*, which is a logical object that
  #   represents the actual delivery destination.
  # - If you are delivering logs cross-account, you must use
  #   [PutDeliveryDestinationPolicy](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutDeliveryDestinationPolicy.html)
  #   in the destination account to assign an IAM policy to the destination.
  #   This policy allows delivery to that destination.
  # - Create a *delivery* by pairing exactly one delivery source and one
  #   delivery destination. For more information, see
  #   [CreateDelivery](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_CreateDelivery.html).
  #
  # You can configure a single delivery source to send logs to multiple
  # destinations by creating multiple deliveries. You can also create
  # multiple deliveries to configure multiple delivery sources to send logs
  # to the same delivery destination.
  class DeliveryDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of this delivery destination.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) that uniquely identifies this delivery
    # destination.
    member arn : ::String, "arn"

    # Displays whether this delivery destination is CloudWatch Logs, Amazon
    # S3, Firehose, or X-Ray.
    member delivery_destination_type : (AWS::CloudWatchLogs::DeliveryDestinationType | ::String), "deliveryDestinationType", converter: AWS::CloudWatchLogs::Converters::DeliveryDestinationType

    # The format of the logs that are sent to this delivery destination.
    member output_format : (AWS::CloudWatchLogs::OutputFormat | ::String), "outputFormat", converter: AWS::CloudWatchLogs::Converters::OutputFormat

    # A structure that contains the ARN of the Amazon Web Services resource
    # that will receive the logs.
    member delivery_destination_configuration : AWS::CloudWatchLogs::DeliveryDestinationConfiguration, "deliveryDestinationConfiguration"

    # The ARN of the IAM role that CloudWatch Logs assumes to deliver to
    # this delivery destination. This field is present only for X-Ray trace
    # delivery destinations that were created with a role.
    member role_arn : ::String, "roleArn"

    # The tags that have been assigned to this delivery destination.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A structure that contains information about one logs delivery
  # destination.
  class DeliveryDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Amazon Web Services destination that this delivery
    # destination represents. That Amazon Web Services destination can be a
    # log group in CloudWatch Logs, an Amazon S3 bucket, or a delivery
    # stream in Firehose.
    member destination_resource_arn : ::String, "destinationResourceArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::DeliveryDestinationType, DeliveryDestinationType,
    {S3, "S3", ""},
    {Cwl, "CWL", ""},
    {Fh, "FH", ""},
    {Xray, "XRAY", ""},
  )

  # This structure contains information about one *delivery source* in your
  # account. A delivery source is an Amazon Web Services resource that sends
  # logs to an Amazon Web Services destination. The destination can be
  # CloudWatch Logs, Amazon S3, or Firehose.
  #
  # Only some Amazon Web Services services support being configured as a
  # delivery source. These services are listed as **Supported [V2
  # Permissions]** in the table at [Enabling logging from Amazon Web
  # Services
  # services.](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/AWS-logs-and-resource-policy.html)
  #
  # To configure logs delivery between a supported Amazon Web Services
  # service and a destination, you must do the following:
  #
  # - Create a delivery source, which is a logical object that represents
  #   the resource that is actually sending the logs. For more information,
  #   see
  #   [PutDeliverySource](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutDeliverySource.html).
  # - Create a *delivery destination*, which is a logical object that
  #   represents the actual delivery destination. For more information, see
  #   [PutDeliveryDestination](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutDeliveryDestination.html).
  # - If you are delivering logs cross-account, you must use
  #   [PutDeliveryDestinationPolicy](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutDeliveryDestinationPolicy.html)
  #   in the destination account to assign an IAM policy to the destination.
  #   This policy allows delivery to that destination.
  # - Create a *delivery* by pairing exactly one delivery source and one
  #   delivery destination. For more information, see
  #   [CreateDelivery](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_CreateDelivery.html).
  #
  # You can configure a single delivery source to send logs to multiple
  # destinations by creating multiple deliveries. You can also create
  # multiple deliveries to configure multiple delivery sources to send logs
  # to the same delivery destination.
  class DeliverySource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the delivery source.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) that uniquely identifies this delivery
    # source.
    member arn : ::String, "arn"

    # This array contains the ARN of the Amazon Web Services resource that
    # sends logs and is represented by this delivery source. Currently, only
    # one ARN can be in the array.
    member resource_arns : ::Array(::String), "resourceArns"

    # The Amazon Web Services service that is sending logs.
    member service : ::String, "service"

    # The type of log that the source is sending. For valid values for this
    # parameter, see the documentation for the source service.
    member log_type : ::String, "logType"

    # The tags that have been assigned to this delivery source.
    member tags : ::Hash(::String, ::String), "tags"

    # The map of key-value pairs that configure the delivery source.
    member delivery_source_configuration : ::Hash(::String, ::String), "deliverySourceConfiguration"

    # The status of the delivery source. A delivery source can have the
    # status `ACTIVE` or `INACTIVE`. Note: This value is defined for
    # selective log types.
    member status : (AWS::CloudWatchLogs::DeliverySourceStatus | ::String), "status", converter: AWS::CloudWatchLogs::Converters::DeliverySourceStatus

    # The reason for the status of the delivery source. A status reason of
    # `RESOURCE_DELETED` indicates that the resource associated with the
    # delivery source has been deleted. Note: This value is defined for
    # selective log types.
    member status_reason : (AWS::CloudWatchLogs::DeliverySourceStatusReason | ::String), "statusReason", converter: AWS::CloudWatchLogs::Converters::DeliverySourceStatusReason

    define_shape_methods
  end

  # A structure that describes a single configuration for a log type,
  # including its name, value type, default value, and the range of
  # supported values.
  class DeliverySourceConfigurationSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration.
    member key_name : ::String, "keyName", required: true

    # **Required.**
    # The data type of the configuration value. Valid values are `string`,
    # `boolean`, `int`, `double`, and `long`.
    member value_type : (AWS::CloudWatchLogs::DeliverySourceConfigurationSchemaValueType | ::String), "valueType", converter: AWS::CloudWatchLogs::Converters::DeliverySourceConfigurationSchemaValueType, required: true

    # **Required.**
    # The default value of the configuration that is used when a value is
    # not specified in a
    # [PutDeliverySource](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutDeliverySource.html)
    # request.
    member default_value : ::String, "defaultValue", required: true

    # The list of allowed values for the configuration. Empty for free-form
    # configuration.
    member supported_values : ::Array(::String), "supportedValues"

    # The minimum numeric value allowed for the configuration. This applies
    # only when the `valueType` is a numeric type.
    member min_value : ::Float64, "minValue", converter: AWS::JSON::Float64Converter

    # The maximum numeric value allowed for the configuration. This applies
    # only when the `valueType` is a numeric type.
    member max_value : ::Float64, "maxValue", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::DeliverySourceConfigurationSchemaValueType, DeliverySourceConfigurationSchemaValueType,
    {String, "string", ""},
    {Boolean, "boolean", ""},
    {Int, "int", ""},
    {Double, "double", ""},
    {Long, "long", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::DeliverySourceStatus, DeliverySourceStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::DeliverySourceStatusReason, DeliverySourceStatusReason,
    {ResourceDeleted, "RESOURCE_DELETED", ""},
  )

  class DescribeAccountPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Use this parameter to limit the returned policies to only the policies
    # that match the policy type that you specify.
    member policy_type : (AWS::CloudWatchLogs::PolicyType | ::String), "policyType", converter: AWS::CloudWatchLogs::Converters::PolicyType, required: true

    # Use this parameter to limit the returned policies to only the policy
    # with the name that you specify.
    member policy_name : ::String, "policyName"

    # If you are using an account that is set up as a monitoring account for
    # CloudWatch unified cross-account observability, you can use this to
    # specify the account ID of a source account. If you do, the operation
    # returns the account policy for the specified account. Currently, you
    # can specify only one account ID in this parameter.
    #
    # If you omit this parameter, only the policy in the current account is
    # returned.
    member account_identifiers : ::Array(::String), "accountIdentifiers"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeAccountPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures that contain information about the CloudWatch
    # Logs account policies that match the specified filters.
    member account_policies : ::Array(AWS::CloudWatchLogs::AccountPolicy), "accountPolicies"

    # The token to use when requesting the next set of items. The token
    # expires after 24 hours.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeConfigurationTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Use this parameter to filter the response to include only the
    # configuration templates that apply to the Amazon Web Services service
    # that you specify here.
    member service : ::String, "service"

    # Use this parameter to filter the response to include only the
    # configuration templates that apply to the log types that you specify
    # here.
    member log_types : ::Array(::String), "logTypes"

    # Use this parameter to filter the response to include only the
    # configuration templates that apply to the resource types that you
    # specify here.
    member resource_types : ::Array(::String), "resourceTypes"

    # Use this parameter to filter the response to include only the
    # configuration templates that apply to the delivery destination types
    # that you specify here.
    member delivery_destination_types : ::Array((AWS::CloudWatchLogs::DeliveryDestinationType | ::String)), "deliveryDestinationTypes", converter: ::JSON::ArrayConverter(AWS::CloudWatchLogs::Converters::DeliveryDestinationType)

    member next_token : ::String, "nextToken"

    # Use this parameter to limit the number of configuration templates that
    # are returned in the response.
    member limit : ::Int32, "limit"

    define_shape_methods
  end

  class DescribeConfigurationTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, where each object describes one configuration
    # template that matches the filters that you specified in the request.
    member configuration_templates : ::Array(AWS::CloudWatchLogs::ConfigurationTemplate), "configurationTemplates"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeDeliveriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "nextToken"

    # Optionally specify the maximum number of deliveries to return in the
    # response.
    member limit : ::Int32, "limit"

    # An array of delivery source names that filters the results to
    # deliveries associated with any specified delivery source.
    member delivery_source_names : ::Array(::String), "deliverySourceNames"

    define_shape_methods
  end

  class DescribeDeliveriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures. Each structure contains information about one
    # delivery in the account.
    member deliveries : ::Array(AWS::CloudWatchLogs::Delivery), "deliveries"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeDeliveryDestinationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "nextToken"

    # Optionally specify the maximum number of delivery destinations to
    # return in the response.
    member limit : ::Int32, "limit"

    # An array of delivery destination names that filters the results to
    # delivery destinations with any specified name.
    member names : ::Array(::String), "names"

    define_shape_methods
  end

  class DescribeDeliveryDestinationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures. Each structure contains information about one
    # delivery destination in the account.
    member delivery_destinations : ::Array(AWS::CloudWatchLogs::DeliveryDestination), "deliveryDestinations"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeDeliverySourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "nextToken"

    # Optionally specify the maximum number of delivery sources to return in
    # the response.
    member limit : ::Int32, "limit"

    # An array of Amazon Resource Names (ARNs) that filters the results to
    # delivery sources associated with any specified ARN.
    member resource_arns : ::Array(::String), "resourceArns"

    define_shape_methods
  end

  class DescribeDeliverySourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures. Each structure contains information about one
    # delivery source in the account.
    member delivery_sources : ::Array(AWS::CloudWatchLogs::DeliverySource), "deliverySources"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeDestinationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The prefix to match. If you don't specify a value, no prefix filter is
    # applied.
    member destination_name_prefix : ::String, "DestinationNamePrefix"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "nextToken"

    # The maximum number of items returned. If you don't specify a value,
    # the default maximum value of 50 items is used.
    member limit : ::Int32, "limit"

    define_shape_methods
  end

  class DescribeDestinationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The destinations.
    member destinations : ::Array(AWS::CloudWatchLogs::Destination), "destinations"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeExportTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the export task. Specifying a task ID filters the results to
    # one or zero export tasks.
    member task_id : ::String, "taskId"

    # The status code of the export task. Specifying a status code filters
    # the results to zero or more export tasks.
    member status_code : (AWS::CloudWatchLogs::ExportTaskStatusCode | ::String), "statusCode", converter: AWS::CloudWatchLogs::Converters::ExportTaskStatusCode

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "nextToken"

    # The maximum number of items returned. If you don't specify a value,
    # the default is up to 50 items.
    member limit : ::Int32, "limit"

    define_shape_methods
  end

  class DescribeExportTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The export tasks.
    member export_tasks : ::Array(AWS::CloudWatchLogs::ExportTask), "exportTasks"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeFieldIndexesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array containing the names or ARNs of the log groups that you want
    # to retrieve field indexes for.
    member log_group_identifiers : ::Array(::String), "logGroupIdentifiers", required: true

    # The index categories to return. The following values are supported:
    #
    # - `DEFAULT`: Fields that CloudWatch Logs indexes by default. Examples
    #   include `@logStream` and `@data_format`.
    # - `CUSTOM`: Fields that you added manually to the field index policy.
    #   CloudWatch Logs always indexes these fields. These fields count
    #   toward the quota of 20 fields for each log group.
    # - `AUTO`: Fields that CloudWatch Logs indexes automatically based on
    #   your query patterns and usage. These fields do not count toward the
    #   field index quota. CloudWatch Logs might update these fields based
    #   on changes in your query patterns. To keep a field indexed
    #   permanently, add it to an account-level or log-group level field
    #   index policy.
    # - `INACTIVE`: Fields that CloudWatch Logs indexed before but does not
    #   index now. This happens if you remove a field from the field index
    #   policy or if CloudWatch Logs automatically selects a different field
    #   based on your queries.
    #
    # If you omit this parameter, the response includes the `DEFAULT`,
    # `CUSTOM`, and `INACTIVE` categories.
    #
    # For more information about automatically indexed fields and using the
    # `AUTO` category, see [Automatically indexed
    # fields](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatchLogs-Field-Indexing-Automatic.html).
    member index_categories : ::Array((AWS::CloudWatchLogs::IndexCategory | ::String)), "indexCategories", converter: ::JSON::ArrayConverter(AWS::CloudWatchLogs::Converters::IndexCategory)

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeFieldIndexesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array containing the field index information.
    member field_indexes : ::Array(AWS::CloudWatchLogs::FieldIndex), "fieldIndexes"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeImportTaskBatchesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the import task to get batch information for.
    member import_id : ::String, "importId", required: true

    # Optional filter to list import batches by their status. Accepts
    # multiple status values: IN_PROGRESS, CANCELLED, COMPLETED and FAILED.
    member batch_import_status : ::Array((AWS::CloudWatchLogs::ImportStatus | ::String)), "batchImportStatus", converter: ::JSON::ArrayConverter(AWS::CloudWatchLogs::Converters::ImportStatus)

    # The maximum number of import batches to return in the response.
    # Default: 10
    member limit : ::Int32, "limit"

    # The pagination token for the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeImportTaskBatchesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the source being imported from.
    member import_source_arn : ::String, "importSourceArn"

    # The ID of the import task.
    member import_id : ::String, "importId"

    # The list of import batches that match the request filters.
    member import_batches : ::Array(AWS::CloudWatchLogs::ImportBatch), "importBatches"

    # The token to use when requesting the next set of results. Not present
    # if there are no additional results to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeImportTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Optional filter to describe a specific import task by its ID.
    member import_id : ::String, "importId"

    # Optional filter to list imports by their status. Valid values are
    # IN_PROGRESS, CANCELLED, COMPLETED and FAILED.
    member import_status : (AWS::CloudWatchLogs::ImportStatus | ::String), "importStatus", converter: AWS::CloudWatchLogs::Converters::ImportStatus

    # Optional filter to list imports from a specific source
    member import_source_arn : ::String, "importSourceArn"

    # The maximum number of import tasks to return in the response. Default:
    # 50
    member limit : ::Int32, "limit"

    # The pagination token for the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeImportTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of import tasks that match the request filters.
    member imports : ::Array(AWS::CloudWatchLogs::Import), "imports"

    # The token to use when requesting the next set of results. Not present
    # if there are no additional results to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeIndexPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array containing the name or ARN of the log group that you want to
    # retrieve field index policies for.
    member log_group_identifiers : ::Array(::String), "logGroupIdentifiers", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeIndexPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array containing the field index policies.
    member index_policies : ::Array(AWS::CloudWatchLogs::IndexPolicy), "indexPolicies"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeLogGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When `includeLinkedAccounts` is set to `true`, use this parameter to
    # specify the list of accounts to search. You can specify as many as 20
    # account IDs in the array.
    member account_identifiers : ::Array(::String), "accountIdentifiers"

    # The prefix to match.
    #
    # **Note:**
    #
    # `logGroupNamePrefix` and `logGroupNamePattern` are mutually exclusive.
    # Only one of these parameters can be passed.
    member log_group_name_prefix : ::String, "logGroupNamePrefix"

    # If you specify a string for this parameter, the operation returns only
    # log groups that have names that match the string based on a
    # case-sensitive substring search. For example, if you specify
    # `DataLogs`, log groups named `DataLogs`, `aws/DataLogs`, and
    # `GroupDataLogs` would match, but `datalogs`, `Data/log/s` and
    # `Groupdata` would not match.
    #
    # If you specify `logGroupNamePattern` in your request, then only `arn`,
    # `creationTime`, and `logGroupName` are included in the response.
    #
    # **Note:**
    #
    # `logGroupNamePattern` and `logGroupNamePrefix` are mutually exclusive.
    # Only one of these parameters can be passed.
    member log_group_name_pattern : ::String, "logGroupNamePattern"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "nextToken"

    # The maximum number of items returned. If you don't specify a value,
    # the default is up to 50 items.
    member limit : ::Int32, "limit"

    # If you are using a monitoring account, set this to `true` to have the
    # operation return log groups in the accounts listed in
    # `accountIdentifiers`.
    #
    # If this parameter is set to `true` and `accountIdentifiers` contains a
    # null value, the operation returns all log groups in the monitoring
    # account and all log groups in all source accounts that are linked to
    # the monitoring account.
    #
    # The default for this parameter is `false`.
    member include_linked_accounts : ::Bool, "includeLinkedAccounts"

    # Use this parameter to limit the results to only those log groups in
    # the specified log group class. If you omit this parameter, log groups
    # of all classes can be returned.
    #
    # If you specify either `INFREQUENT_ACCESS` or `ESSENTIALS`, the results
    # include log groups in both the Infrequent Access and Essentials log
    # classes.
    #
    # Specifies the log group class for this log group. There are four
    # classes:
    #
    # - The `Standard` log class supports all CloudWatch Logs features.
    # - The `Infrequent Access` log class supports a subset of CloudWatch
    #   Logs features and incurs lower costs.
    # - The `Essentials` log class supports a subset of CloudWatch Logs
    #   features and incurs lower costs.
    # - Use the `Delivery` log class only for delivering Lambda logs to
    #   store in Amazon S3 or Amazon Data Firehose. Log events in log groups
    #   in the Delivery class are kept in CloudWatch Logs for only one day.
    #   This log class doesn't offer rich CloudWatch Logs capabilities such
    #   as CloudWatch Logs Insights queries.
    #
    # For details about the features supported by each class, see [Log
    # classes](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch_Logs_Log_Classes.html)
    member log_group_class : (AWS::CloudWatchLogs::LogGroupClass | ::String), "logGroupClass", converter: AWS::CloudWatchLogs::Converters::LogGroupClass

    # Use this array to filter the list of log groups returned. If you
    # specify this parameter, the only other filter that you can choose to
    # specify is `includeLinkedAccounts`.
    #
    # If you are using this operation in a monitoring account, you can
    # specify the ARNs of log groups in source accounts and in the
    # monitoring account itself. If you are using this operation in an
    # account that is not a cross-account monitoring account, you can
    # specify only log group names in the same account as the operation.
    member log_group_identifiers : ::Array(::String), "logGroupIdentifiers"

    define_shape_methods
  end

  class DescribeLogGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures, where each structure contains the information
    # about one log group.
    member log_groups : ::Array(AWS::CloudWatchLogs::LogGroup), "logGroups"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeLogStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log group.
    #
    # **Note:**
    #
    # You must include either `logGroupIdentifier` or `logGroupName`, but
    # not both.
    member log_group_name : ::String, "logGroupName"

    # Specify either the name or ARN of the log group to view. If the log
    # group is in a source account and you are using a monitoring account,
    # you must use the log group ARN.
    #
    # **Note:**
    #
    # You must include either `logGroupIdentifier` or `logGroupName`, but
    # not both.
    member log_group_identifier : ::String, "logGroupIdentifier"

    # The prefix to match.
    #
    # If `orderBy` is `LastEventTime`, you cannot specify this parameter.
    member log_stream_name_prefix : ::String, "logStreamNamePrefix"

    # If the value is `LogStreamName`, the results are ordered by log stream
    # name. If the value is `LastEventTime`, the results are ordered by the
    # event time. The default value is `LogStreamName`.
    #
    # If you order the results by event time, you cannot specify the
    # `logStreamNamePrefix` parameter.
    #
    # `lastEventTimestamp` represents the time of the most recent log event
    # in the log stream in CloudWatch Logs. This number is expressed as the
    # number of milliseconds after `Jan 1, 1970 00:00:00 UTC`.
    # `lastEventTimestamp` updates on an eventual consistency basis. It
    # typically updates in less than an hour from ingestion, but in rare
    # situations might take longer.
    member order_by : (AWS::CloudWatchLogs::OrderBy | ::String), "orderBy", converter: AWS::CloudWatchLogs::Converters::OrderBy

    # If the value is true, results are returned in descending order. If the
    # value is to false, results are returned in ascending order. The
    # default value is false.
    member descending : ::Bool, "descending"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "nextToken"

    # The maximum number of items returned. If you don't specify a value,
    # the default is up to 50 items.
    member limit : ::Int32, "limit"

    define_shape_methods
  end

  class DescribeLogStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The log streams.
    member log_streams : ::Array(AWS::CloudWatchLogs::LogStream), "logStreams"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeLookupTablesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A prefix to filter lookup tables by name. Only tables whose names
    # start with this prefix are returned. If you don't specify a prefix,
    # all tables in the account and Region are returned.
    member lookup_table_name_prefix : ::String, "lookupTableNamePrefix"

    # The maximum number of lookup tables to return in the response. The
    # default value is 50 and the maximum value is 100.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeLookupTablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures, where each structure contains metadata about
    # one lookup table.
    member lookup_tables : ::Array(AWS::CloudWatchLogs::LookupTable), "lookupTables"

    # The token to use when requesting the next set of items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeMetricFiltersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log group.
    member log_group_name : ::String, "logGroupName"

    # The prefix to match. CloudWatch Logs uses the value that you set here
    # only if you also include the `logGroupName` parameter in your request.
    member filter_name_prefix : ::String, "filterNamePrefix"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "nextToken"

    # The maximum number of items returned. If you don't specify a value,
    # the default is up to 50 items.
    member limit : ::Int32, "limit"

    # Filters results to include only those with the specified metric name.
    # If you include this parameter in your request, you must also include
    # the `metricNamespace` parameter.
    member metric_name : ::String, "metricName"

    # Filters results to include only those in the specified namespace. If
    # you include this parameter in your request, you must also include the
    # `metricName` parameter.
    member metric_namespace : ::String, "metricNamespace"

    define_shape_methods
  end

  class DescribeMetricFiltersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metric filters.
    member metric_filters : ::Array(AWS::CloudWatchLogs::MetricFilter), "metricFilters"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeQueriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Limits the returned queries to only those for the specified log group.
    member log_group_name : ::String, "logGroupName"

    # Limits the returned queries to only those that have the specified
    # status. Valid values are `Cancelled`, `Complete`, `Failed`, `Running`,
    # and `Scheduled`.
    member status : (AWS::CloudWatchLogs::QueryStatus | ::String), "status", converter: AWS::CloudWatchLogs::Converters::QueryStatus

    # Limits the number of returned queries to the specified number.
    member max_results : ::Int32, "maxResults"

    member next_token : ::String, "nextToken"

    # Limits the returned queries to only the queries that use the specified
    # query language.
    member query_language : (AWS::CloudWatchLogs::QueryLanguage | ::String), "queryLanguage", converter: AWS::CloudWatchLogs::Converters::QueryLanguage

    define_shape_methods
  end

  class DescribeQueriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of queries that match the request.
    member queries : ::Array(AWS::CloudWatchLogs::QueryInfo), "queries"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeQueryDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The query language used for this query. For more information about the
    # query languages that CloudWatch Logs supports, see [Supported query
    # languages](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL_AnalyzeLogData_Languages.html).
    member query_language : (AWS::CloudWatchLogs::QueryLanguage | ::String), "queryLanguage", converter: AWS::CloudWatchLogs::Converters::QueryLanguage

    # Use this parameter to filter your results to only the query
    # definitions that have names that start with the prefix you specify.
    member query_definition_name_prefix : ::String, "queryDefinitionNamePrefix"

    # Limits the number of returned query definitions to the specified
    # number.
    member max_results : ::Int32, "maxResults"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeQueryDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of query definitions that match your request.
    member query_definitions : ::Array(AWS::CloudWatchLogs::QueryDefinition), "queryDefinitions"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeResourcePoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "nextToken"

    # The maximum number of resource policies to be displayed with one call
    # of this API.
    member limit : ::Int32, "limit"

    # The ARN of the CloudWatch Logs resource for which to query the
    # resource policy.
    member resource_arn : ::String, "resourceArn"

    # Specifies the scope of the resource policy. Valid values are `ACCOUNT`
    # or `RESOURCE`. When not specified, defaults to `ACCOUNT`.
    member policy_scope : (AWS::CloudWatchLogs::PolicyScope | ::String), "policyScope", converter: AWS::CloudWatchLogs::Converters::PolicyScope

    define_shape_methods
  end

  class DescribeResourcePoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource policies that exist in this account.
    member resource_policies : ::Array(AWS::CloudWatchLogs::ResourcePolicy), "resourcePolicies"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeSubscriptionFiltersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    # The prefix to match. If you don't specify a value, no prefix filter is
    # applied.
    member filter_name_prefix : ::String, "filterNamePrefix"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "nextToken"

    # The maximum number of items returned. If you don't specify a value,
    # the default is up to 50 items.
    member limit : ::Int32, "limit"

    define_shape_methods
  end

  class DescribeSubscriptionFiltersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subscription filters.
    member subscription_filters : ::Array(AWS::CloudWatchLogs::SubscriptionFilter), "subscriptionFilters"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents a cross-account destination that receives subscription log
  # events.
  class Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the destination.
    member destination_name : ::String, "destinationName"

    # The Amazon Resource Name (ARN) of the physical target where the log
    # events are delivered (for example, a Kinesis stream).
    member target_arn : ::String, "targetArn"

    # A role for impersonation, used when delivering log events to the
    # target.
    member role_arn : ::String, "roleArn"

    # An IAM policy document that governs which Amazon Web Services accounts
    # can create subscription filters against this destination.
    member access_policy : ::String, "accessPolicy"

    # The ARN of this destination.
    member arn : ::String, "arn"

    # The creation time of the destination, expressed as the number of
    # milliseconds after Jan 1, 1970 00:00:00 UTC.
    member creation_time : ::Int64, "creationTime"

    define_shape_methods
  end

  # Configuration for where to deliver scheduled query results. Specifies
  # the destination type and associated settings for result delivery.
  class DestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration for delivering query results to Amazon S3.
    member s3_configuration : AWS::CloudWatchLogs::S3Configuration, "s3Configuration"

    # Configuration for delivering query results to a lookup table. The
    # query results automatically populate or refresh the specified lookup
    # table on each scheduled execution.
    member lookup_table_configuration : AWS::CloudWatchLogs::LookupTableConfiguration, "lookupTableConfiguration"

    define_shape_methods
  end

  class DisassociateKmsKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log group.
    #
    # In your `DisassociateKmsKey` operation, you must specify either the
    # `resourceIdentifier` parameter or the `logGroup` parameter, but you
    # can't specify both.
    member log_group_name : ::String, "logGroupName"

    # Specifies the target for this operation. You must specify one of the
    # following:
    #
    # - Specify the ARN of a log group to stop having CloudWatch Logs use
    #   the KMS key to encrypt log events that are ingested and stored by
    #   that log group. After you run this operation, CloudWatch Logs
    #   encrypts ingested log events with the default CloudWatch Logs
    #   method. The log group ARN must be in the following format. Replace
    #   *REGION* and *ACCOUNT_ID* with your Region and account ID.
    #   `arn:aws:logs:REGION:ACCOUNT_ID:log-group:LOG_GROUP_NAME`
    # - Specify the following ARN to stop using this key to encrypt the
    #   results of future
    #   [StartQuery](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_StartQuery.html)
    #   operations in this account. Replace *REGION* and *ACCOUNT_ID* with
    #   your Region and account ID.
    #   `arn:aws:logs:REGION:ACCOUNT_ID:query-result:*`
    #
    # In your `DisssociateKmsKey` operation, you must specify either the
    # `resourceIdentifier` parameter or the `logGroup` parameter, but you
    # can't specify both.
    member resource_identifier : ::String, "resourceIdentifier"

    define_shape_methods
  end

  class DisassociateSourceFromS3TableIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the association to remove between the data
    # source and S3 Table Integration.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class DisassociateSourceFromS3TableIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the association that was removed.
    member identifier : ::String, "identifier"

    define_shape_methods
  end

  # The method used to distribute log data to the destination, which can be
  # either random or grouped by log stream.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::Distribution, Distribution,
    {Random, "Random", ""},
    {ByLogStream, "ByLogStream", ""},
  )

  # Contains the estimated impact of creating, updating, or deleting an
  # account-level retention policy. The analysis compares the effective
  # retention period of each log group, which accounts for all account-level
  # retention policies that apply to it, before and after the change. Log
  # groups in the Delivery class are not included.
  class DryRunResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of log groups in the scope of the policy that were
    # analyzed. This value is the sum of `increasedRetentionLogGroupCount`,
    # `decreasedRetentionLogGroupCount`, and
    # `unchangedRetentionLogGroupCount`, and does not include log groups
    # that could not be analyzed.
    member total_matched_log_groups : ::Int32, "totalMatchedLogGroups", default: 0

    # The number of log groups whose effective retention period would become
    # longer.
    member increased_retention_log_group_count : ::Int32, "increasedRetentionLogGroupCount", default: 0

    # The number of log groups whose effective retention period would become
    # shorter.
    member decreased_retention_log_group_count : ::Int32, "decreasedRetentionLogGroupCount", default: 0

    # The number of log groups whose effective retention period would not
    # change.
    member unchanged_retention_log_group_count : ::Int32, "unchangedRetentionLogGroupCount", default: 0

    # The number of log groups in the scope of the policy that could not be
    # analyzed. These log groups are not included in
    # `totalMatchedLogGroups`.
    member failed_analysis_count : ::Int32, "failedAnalysisCount", default: 0

    # Up to 20 log groups in the scope of the policy, sorted by stored bytes
    # in descending order. This list can include log groups whose effective
    # retention period would not change.
    member top_log_groups_impacted : ::Array(AWS::CloudWatchLogs::LogGroupImpact), "topLogGroupsImpacted"

    define_shape_methods
  end

  # The entity associated with the log events in a `PutLogEvents` call.
  class Entity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attributes of the entity which identify the specific entity, as a
    # list of key-value pairs. Entities with the same `keyAttributes` are
    # considered to be the same entity.
    #
    # There are five allowed attributes (key names): `Type`, `ResourceType`,
    # `Identifier` `Name`, and `Environment`.
    #
    # For details about how to use the key attributes, see [How to add
    # related information to
    # telemetry](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/adding-your-own-related-telemetry.html)
    # in the *CloudWatch User Guide*.
    member key_attributes : ::Hash(::String, ::String), "keyAttributes"

    # Additional attributes of the entity that are not used to specify the
    # identity of the entity. A list of key-value pairs.
    #
    # For details about how to use the attributes, see [How to add related
    # information to
    # telemetry](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/adding-your-own-related-telemetry.html)
    # in the *CloudWatch User Guide*.
    member attributes : ::Hash(::String, ::String), "attributes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::EntityRejectionErrorType, EntityRejectionErrorType,
    {InvalidEntity, "InvalidEntity", ""},
    {InvalidTypeValue, "InvalidTypeValue", ""},
    {InvalidKeyAttribute, "InvalidKeyAttributes", ""},
    {InvalidAttributes, "InvalidAttributes", ""},
    {EntitySizeTooLarge, "EntitySizeTooLarge", ""},
    {UnsupportedLogGroupType, "UnsupportedLogGroupType", ""},
    {MissingRequiredFields, "MissingRequiredFields", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::EvaluationFrequency, EvaluationFrequency,
    {OneMin, "ONE_MIN", ""},
    {FiveMin, "FIVE_MIN", ""},
    {TenMin, "TEN_MIN", ""},
    {FifteenMin, "FIFTEEN_MIN", ""},
    {ThirtyMin, "THIRTY_MIN", ""},
    {OneHour, "ONE_HOUR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::EventSource, EventSource,
    {CloudTrail, "CloudTrail", ""},
    {Route53Resolver, "Route53Resolver", ""},
    {VpcFlow, "VPCFlow", ""},
    {EksAudit, "EKSAudit", ""},
    {Awswaf, "AWSWAF", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::ExecutionStatus, ExecutionStatus,
    {Running, "Running", ""},
    {InvalidQuery, "InvalidQuery", ""},
    {Complete, "Complete", ""},
    {Failed, "Failed", ""},
    {Timeout, "Timeout", ""},
  )

  # Represents an export task.
  class ExportTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the export task.
    member task_id : ::String, "taskId"

    # The name of the export task.
    member task_name : ::String, "taskName"

    # The name of the log group from which logs data was exported.
    member log_group_name : ::String, "logGroupName"

    # The start time, expressed as the number of milliseconds after `Jan 1,
    # 1970 00:00:00 UTC`. Events with a timestamp before this time are not
    # exported.
    member from : ::Int64, "from"

    # The end time, expressed as the number of milliseconds after `Jan 1,
    # 1970 00:00:00 UTC`. Events with a timestamp later than this time are
    # not exported.
    member to : ::Int64, "to"

    # The name of the S3 bucket to which the log data was exported.
    member destination : ::String, "destination"

    # The prefix that was used as the start of Amazon S3 key for every
    # object exported.
    member destination_prefix : ::String, "destinationPrefix"

    # The status of the export task.
    member status : AWS::CloudWatchLogs::ExportTaskStatus, "status"

    # Execution information about the export task.
    member execution_info : AWS::CloudWatchLogs::ExportTaskExecutionInfo, "executionInfo"

    define_shape_methods
  end

  # Represents the status of an export task.
  class ExportTaskExecutionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The creation time of the export task, expressed as the number of
    # milliseconds after `Jan 1, 1970 00:00:00 UTC`.
    member creation_time : ::Int64, "creationTime"

    # The completion time of the export task, expressed as the number of
    # milliseconds after `Jan 1, 1970 00:00:00 UTC`.
    member completion_time : ::Int64, "completionTime"

    define_shape_methods
  end

  # Represents the status of an export task.
  class ExportTaskStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status code of the export task.
    member code : (AWS::CloudWatchLogs::ExportTaskStatusCode | ::String), "code", converter: AWS::CloudWatchLogs::Converters::ExportTaskStatusCode

    # The status message related to the status code.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::ExportTaskStatusCode, ExportTaskStatusCode,
    {Cancelled, "CANCELLED", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Pending, "PENDING", ""},
    {PendingCancel, "PENDING_CANCEL", ""},
    {Running, "RUNNING", ""},
  )

  # This structure describes one log event field that is used as an index in
  # at least one index policy in this account.
  class FieldIndex
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If this field index appears in an index policy that applies only to a
    # single log group, the ARN of that log group is displayed here.
    member log_group_identifier : ::String, "logGroupIdentifier"

    # The string that this field index matches.
    member field_index_name : ::String, "fieldIndexName"

    # The most recent time that CloudWatch Logs scanned ingested log events
    # to search for this field index to improve the speed of future
    # CloudWatch Logs Insights queries that search for this field index.
    member last_scan_time : ::Int64, "lastScanTime"

    # The time and date of the earliest log event that matches this field
    # index, after the index policy that contains it was created.
    member first_event_time : ::Int64, "firstEventTime"

    # The time and date of the most recent log event that matches this field
    # index.
    member last_event_time : ::Int64, "lastEventTime"

    # The type of index. Specify `FACET` for facet-based indexing or
    # `FIELD_INDEX` for field-based indexing. This determines how the field
    # is indexed and can be queried.
    member type_ : (AWS::CloudWatchLogs::IndexType | ::String), "type", converter: AWS::CloudWatchLogs::Converters::IndexType

    # The category of the field index:
    #
    # - `DEFAULT`: Fields that CloudWatch Logs indexes by default. Examples
    #   include `@logStream` and `@data_format`.
    # - `CUSTOM`: Fields that you added manually to the field index policy.
    #   CloudWatch Logs always indexes these fields. These fields count
    #   toward the quota of 20 fields for each log group.
    # - `AUTO`: Fields that CloudWatch Logs indexes automatically based on
    #   your query patterns and usage. These fields do not count toward the
    #   field index quota. CloudWatch Logs might update these fields based
    #   on changes in your query patterns. To keep a field indexed
    #   permanently, add it to an account-level or log-group level field
    #   index policy.
    # - `INACTIVE`: Fields that CloudWatch Logs indexed before but does not
    #   index now. This happens if you remove a field from the field index
    #   policy or if CloudWatch Logs automatically selects a different field
    #   based on your queries.
    #
    # For more information about automatically indexed fields, see
    # [Automatically indexed
    # fields](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatchLogs-Field-Indexing-Automatic.html).
    member index_category : (AWS::CloudWatchLogs::IndexCategory | ::String), "indexCategory", converter: AWS::CloudWatchLogs::Converters::IndexCategory

    define_shape_methods
  end

  # A structure containing the extracted fields from a log event. These
  # fields are extracted based on the log format and can be used for
  # structured querying and analysis.
  class FieldsData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The actual log data content returned in the streaming response. This
    # contains the fields and values of the log event in a structured format
    # that can be parsed and processed by the client.
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  class FilterLogEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log group to search.
    #
    # **Note:**
    #
    # You must include either `logGroupIdentifier` or `logGroupName`, but
    # not both.
    member log_group_name : ::String, "logGroupName"

    # Specify either the name or ARN of the log group to view log events
    # from. If the log group is in a source account and you are using a
    # monitoring account, you must use the log group ARN.
    #
    # **Note:**
    #
    # You must include either `logGroupIdentifier` or `logGroupName`, but
    # not both.
    member log_group_identifier : ::String, "logGroupIdentifier"

    # Filters the results to only logs from the log streams in this list.
    #
    # If you specify a value for both `logStreamNames` and
    # `logStreamNamePrefix`, the action returns an
    # `InvalidParameterException` error.
    member log_stream_names : ::Array(::String), "logStreamNames"

    # Filters the results to include only events from log streams that have
    # names starting with this prefix.
    #
    # If you specify a value for both `logStreamNamePrefix` and
    # `logStreamNames`, the action returns an `InvalidParameterException`
    # error.
    member log_stream_name_prefix : ::String, "logStreamNamePrefix"

    # The start of the time range, expressed as the number of milliseconds
    # after `Jan 1, 1970 00:00:00 UTC`. Events with a timestamp before this
    # time are not returned.
    #
    # **Note:**
    #
    # Set `startTime` explicitly to reduce the chances of empty pages in the
    # response.
    member start_time : ::Int64, "startTime"

    # The end of the time range, expressed as the number of milliseconds
    # after `Jan 1, 1970 00:00:00 UTC`. Events with a timestamp later than
    # this time are not returned.
    member end_time : ::Int64, "endTime"

    # The filter pattern to use. For more information, see [Filter and
    # Pattern
    # Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/FilterAndPatternSyntax.html).
    #
    # If not provided, all the events are matched.
    member filter_pattern : ::String, "filterPattern"

    # The token for the next set of events to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "nextToken"

    # The maximum number of events to return. The default is 10,000 events.
    member limit : ::Int32, "limit"

    # If the value is true, the earliest log events are returned first. If
    # the value is false, the latest log events are returned first. The
    # default value is true.
    #
    # The `startFromHead` parameter sets the sort direction on the first
    # request. On subsequent requests, the `nextToken` determines the sort
    # direction. To continue paginating in the same direction, provide the
    # returned `nextToken`. If you provide both `nextToken` and
    # `startFromHead`, the direction of the `nextToken` is used.
    #
    # **Note:**
    #
    # Setting `startFromHead` to `false` is supported only when `startTime`
    # is on or after `Jan 1, 2024 00:00:00 UTC`. A request with
    # `startFromHead` set to `false` and a `startTime` before this date
    # returns an `InvalidParameterException`.
    member start_from_head : ::Bool, "startFromHead"

    # **Deprecated.** Starting on June 17, 2019, this parameter will be
    # ignored and the value will be assumed to be true. The response from
    # this operation will always interleave events from multiple log streams
    # within a log group.
    #
    # If the value is true, the operation attempts to provide responses that
    # contain events from multiple log streams within the log group,
    # interleaved in a single response. If the value is false, all the
    # matched log events in the first log stream are searched first, then
    # those in the next log stream, and so on.
    #
    # **Important** As of June 17, 2019, this parameter is ignored and the
    # value is assumed to be true. The response from this operation always
    # interleaves events from multiple log streams within a log group.
    member interleaved : ::Bool, "interleaved"

    # Specify `true` to display the log event fields with all sensitive data
    # unmasked and visible. The default is `false`.
    #
    # To use this operation with this parameter, you must be signed into an
    # account with the `logs:Unmask` permission.
    member unmask : ::Bool, "unmask"

    define_shape_methods
  end

  class FilterLogEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The matched events.
    member events : ::Array(AWS::CloudWatchLogs::FilteredLogEvent), "events"

    # **Important** As of May 15, 2020, this parameter is no longer
    # supported. This parameter returns an empty list.
    #
    # Indicates which log streams have been searched and whether each has
    # been searched completely.
    member searched_log_streams : ::Array(AWS::CloudWatchLogs::SearchedLogStream), "searchedLogStreams"

    # The token for the next set of items in the sorting direction specified
    # by the `startFromHead` parameter in the first request. The token
    # expires after 24 hours.
    #
    # If the results don't include a `nextToken`, then pagination is
    # finished.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents a matched event.
  class FilteredLogEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log stream to which this event belongs.
    member log_stream_name : ::String, "logStreamName"

    # The time the event occurred, expressed as the number of milliseconds
    # after `Jan 1, 1970 00:00:00 UTC`.
    member timestamp : ::Int64, "timestamp"

    # The data contained in the log event.
    member message : ::String, "message"

    # The time the event was ingested, expressed as the number of
    # milliseconds after `Jan 1, 1970 00:00:00 UTC`.
    member ingestion_time : ::Int64, "ingestionTime"

    # The ID of the event.
    member event_id : ::String, "eventId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::FlattenedElement, FlattenedElement,
    {First, "first", ""},
    {Last, "last", ""},
  )

  class GetDataProtectionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ARN of the log group that contains the data protection
    # policy that you want to see.
    member log_group_identifier : ::String, "logGroupIdentifier", required: true

    define_shape_methods
  end

  class GetDataProtectionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The log group name or ARN that you specified in your request.
    member log_group_identifier : ::String, "logGroupIdentifier"

    # The data protection policy document for this log group.
    member policy_document : ::String, "policyDocument"

    # The date and time that this policy was most recently updated.
    member last_updated_time : ::Int64, "lastUpdatedTime"

    define_shape_methods
  end

  class GetDeliveryDestinationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the delivery destination that you want to retrieve the
    # policy of.
    member delivery_destination_name : ::String, "deliveryDestinationName", required: true

    define_shape_methods
  end

  class GetDeliveryDestinationPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IAM policy for this delivery destination.
    member policy : AWS::CloudWatchLogs::Policy, "policy"

    define_shape_methods
  end

  class GetDeliveryDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the delivery destination that you want to retrieve.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetDeliveryDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure containing information about the delivery destination.
    member delivery_destination : AWS::CloudWatchLogs::DeliveryDestination, "deliveryDestination"

    define_shape_methods
  end

  class GetDeliveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the delivery that you want to retrieve.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class GetDeliveryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains information about the delivery.
    member delivery : AWS::CloudWatchLogs::Delivery, "delivery"

    define_shape_methods
  end

  class GetDeliverySourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the delivery source that you want to retrieve.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetDeliverySourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure containing information about the delivery source.
    member delivery_source : AWS::CloudWatchLogs::DeliverySource, "deliverySource"

    define_shape_methods
  end

  class GetIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the integration that you want to find information about.
    # To find the name of your integration, use
    # [ListIntegrations](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_ListIntegrations.html)
    member integration_name : ::String, "integrationName", required: true

    define_shape_methods
  end

  class GetIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the integration.
    member integration_name : ::String, "integrationName"

    # The type of integration. Integrations with OpenSearch Service have the
    # type `OPENSEARCH`.
    member integration_type : (AWS::CloudWatchLogs::IntegrationType | ::String), "integrationType", converter: AWS::CloudWatchLogs::Converters::IntegrationType

    # The current status of this integration.
    member integration_status : (AWS::CloudWatchLogs::IntegrationStatus | ::String), "integrationStatus", converter: AWS::CloudWatchLogs::Converters::IntegrationStatus

    # A structure that contains information about the integration
    # configuration. For an integration with OpenSearch Service, this
    # includes information about OpenSearch Service resources such as the
    # collection, the workspace, and policies.
    member integration_details : AWS::CloudWatchLogs::IntegrationDetails::Type, "integrationDetails", converter: AWS::CloudWatchLogs::IntegrationDetails

    define_shape_methods
  end

  class GetLogAnomalyDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the anomaly detector to retrieve information about. You can
    # find the ARNs of log anomaly detectors in your account by using the
    # [ListLogAnomalyDetectors](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_ListLogAnomalyDetectors.html)
    # operation.
    member anomaly_detector_arn : ::String, "anomalyDetectorArn", required: true

    define_shape_methods
  end

  class GetLogAnomalyDetectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log anomaly detector
    member detector_name : ::String, "detectorName"

    # An array of structures, where each structure contains the ARN of a log
    # group associated with this anomaly detector.
    member log_group_arn_list : ::Array(::String), "logGroupArnList"

    # Specifies how often the anomaly detector runs and look for anomalies.
    # Set this value according to the frequency that the log group receives
    # new logs. For example, if the log group receives new log events every
    # 10 minutes, then setting `evaluationFrequency` to `FIFTEEN_MIN` might
    # be appropriate.
    member evaluation_frequency : (AWS::CloudWatchLogs::EvaluationFrequency | ::String), "evaluationFrequency", converter: AWS::CloudWatchLogs::Converters::EvaluationFrequency

    member filter_pattern : ::String, "filterPattern"

    # Specifies whether the anomaly detector is currently active. To change
    # its status, use the `enabled` parameter in the
    # [UpdateLogAnomalyDetector](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_UpdateLogAnomalyDetector.html)
    # operation.
    member anomaly_detector_status : (AWS::CloudWatchLogs::AnomalyDetectorStatus | ::String), "anomalyDetectorStatus", converter: AWS::CloudWatchLogs::Converters::AnomalyDetectorStatus

    # The ARN of the KMS key assigned to this anomaly detector, if any.
    member kms_key_id : ::String, "kmsKeyId"

    # The date and time when this anomaly detector was created.
    member creation_time_stamp : ::Int64, "creationTimeStamp", default: 0_i64

    # The date and time when this anomaly detector was most recently
    # modified.
    member last_modified_time_stamp : ::Int64, "lastModifiedTimeStamp", default: 0_i64

    # The number of days used as the life cycle of anomalies. After this
    # time, anomalies are automatically baselined and the anomaly detector
    # model will treat new occurrences of similar event as normal.
    member anomaly_visibility_time : ::Int64, "anomalyVisibilityTime"

    define_shape_methods
  end

  class GetLogEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log group.
    #
    # **Note:**
    #
    # You must include either `logGroupIdentifier` or `logGroupName`, but
    # not both.
    member log_group_name : ::String, "logGroupName"

    # Specify either the name or ARN of the log group to view events from.
    # If the log group is in a source account and you are using a monitoring
    # account, you must use the log group ARN.
    #
    # **Note:**
    #
    # You must include either `logGroupIdentifier` or `logGroupName`, but
    # not both.
    member log_group_identifier : ::String, "logGroupIdentifier"

    # **Required.**
    # The name of the log stream.
    member log_stream_name : ::String, "logStreamName", required: true

    # The start of the time range, expressed as the number of milliseconds
    # after `Jan 1, 1970 00:00:00 UTC`. Events with a timestamp equal to
    # this time or later than this time are included. Events with a
    # timestamp earlier than this time are not included.
    #
    # **Note:**
    #
    # Set `startTime` explicitly to reduce the chances of empty pages in the
    # response.
    member start_time : ::Int64, "startTime"

    # The end of the time range, expressed as the number of milliseconds
    # after `Jan 1, 1970 00:00:00 UTC`. Events with a timestamp equal to or
    # later than this time are not included.
    member end_time : ::Int64, "endTime"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "nextToken"

    # The maximum number of log events returned. If you don't specify a
    # limit, the default is as many log events as can fit in a response size
    # of 1 MB (up to 10,000 log events).
    member limit : ::Int32, "limit"

    # If the value is true, the earliest log events are returned first. If
    # the value is false, the latest log events are returned first. The
    # default value is false.
    #
    # If you are using a previous `nextForwardToken` value as the
    # `nextToken` in this operation, you must specify `true` for
    # `startFromHead`.
    member start_from_head : ::Bool, "startFromHead"

    # Specify `true` to display the log event fields with all sensitive data
    # unmasked and visible. The default is `false`.
    #
    # To use this operation with this parameter, you must be signed into an
    # account with the `logs:Unmask` permission.
    member unmask : ::Bool, "unmask"

    define_shape_methods
  end

  class GetLogEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The events.
    member events : ::Array(AWS::CloudWatchLogs::OutputLogEvent), "events"

    # The token for the next set of items in the forward direction. The
    # token expires after 24 hours. If you have reached the end of the
    # stream, it returns the same token you passed in.
    member next_forward_token : ::String, "nextForwardToken"

    # The token for the next set of items in the backward direction. The
    # token expires after 24 hours. This token is not null. If you have
    # reached the end of the stream, it returns the same token you passed
    # in.
    member next_backward_token : ::String, "nextBackwardToken"

    define_shape_methods
  end

  class GetLogFieldsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the data source to retrieve log fields for.
    member data_source_name : ::String, "dataSourceName", required: true

    # **Required.**
    # The type of the data source to retrieve log fields for.
    member data_source_type : ::String, "dataSourceType", required: true

    define_shape_methods
  end

  class GetLogFieldsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of log fields for the specified data source, including field
    # names and their data types.
    member log_fields : ::Array(AWS::CloudWatchLogs::LogFieldsListItem), "logFields"

    define_shape_methods
  end

  class GetLogGroupFieldsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log group to search.
    #
    # **Note:**
    #
    # You must include either `logGroupIdentifier` or `logGroupName`, but
    # not both.
    member log_group_name : ::String, "logGroupName"

    # The time to set as the center of the query. If you specify `time`, the
    # 8 minutes before and 8 minutes after this time are searched. If you
    # omit `time`, the most recent 15 minutes up to the current time are
    # searched.
    #
    # The `time` value is specified as epoch time, which is the number of
    # seconds since `January 1, 1970, 00:00:00 UTC`.
    member time : ::Int64, "time"

    # Specify either the name or ARN of the log group to view. If the log
    # group is in a source account and you are using a monitoring account,
    # you must specify the ARN.
    #
    # **Note:**
    #
    # You must include either `logGroupIdentifier` or `logGroupName`, but
    # not both.
    member log_group_identifier : ::String, "logGroupIdentifier"

    define_shape_methods
  end

  class GetLogGroupFieldsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The array of fields found in the query. Each object in the array
    # contains the name of the field, along with the percentage of time it
    # appeared in the log events that were queried.
    member log_group_fields : ::Array(AWS::CloudWatchLogs::LogGroupField), "logGroupFields"

    define_shape_methods
  end

  # The parameters for the GetLogObject operation.
  class GetLogObjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A boolean flag that indicates whether to unmask sensitive log data.
    # When set to true, any masked or redacted data in the log object will
    # be displayed in its original form. Default is false.
    member unmask : ::Bool, "unmask"

    # **Required.**
    # A pointer to the specific log object to retrieve. This is a required
    # parameter that uniquely identifies the log object within CloudWatch
    # Logs. The pointer is typically obtained from a previous query or
    # filter operation.
    member log_object_pointer : ::String, "logObjectPointer", required: true

    define_shape_methods
  end

  # The response from the GetLogObject operation.
  class GetLogObjectResponse
    include ::JSON::Serializable

    # A stream of structured log data returned by the GetLogObject
    # operation. This stream contains log events with their associated
    # metadata and extracted fields.
    @[::JSON::Field(key: "fieldStream", ignore: true)]
    @field_stream : ::AWS::Core::EventStream::EventStream(AWS::CloudWatchLogs::GetLogObjectResponseStream::Type)? = nil
    define_field_accessors(field_stream, ::AWS::Core::EventStream::EventStream(AWS::CloudWatchLogs::GetLogObjectResponseStream::Type))

    def initialize(
      @field_stream : ::AWS::Core::EventStream::EventStream(AWS::CloudWatchLogs::GetLogObjectResponseStream::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_awsjson_event_stream_response(response : ::HTTP::Client::Response, initial_payload : ::Bytes, event_stream : ::AWS::Core::EventStream::EventStream(AWS::CloudWatchLogs::GetLogObjectResponseStream::Type)) : self
      result = initial_payload.empty? ? new : from_json(::String.new(initial_payload))
      result.field_stream = event_stream
      result
    end
  end

  # A stream of structured log data returned by the GetLogObject operation.
  # This stream contains log events with their associated metadata and
  # extracted fields.
  module GetLogObjectResponseStream
    module Readers
      define_variant_readers(
        {as_fields, Variants::Fields, AWS::CloudWatchLogs::FieldsData},
        {as_internal_streaming_exception, Variants::InternalStreamingException, AWS::CloudWatchLogs::InternalStreamingException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Fields
        getter value : AWS::CloudWatchLogs::FieldsData

        def initialize(@value : AWS::CloudWatchLogs::FieldsData)
        end

        include Readers
        override_variant_reader(as_fields, AWS::CloudWatchLogs::FieldsData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudWatchLogs::FieldsData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An internal error occurred during the streaming of log data. This
      # exception is thrown when there's an issue with the internal streaming
      # mechanism used by the GetLogObject operation.
      class InternalStreamingException
        getter value : AWS::CloudWatchLogs::InternalStreamingException

        def initialize(@value : AWS::CloudWatchLogs::InternalStreamingException)
        end

        include Readers
        override_variant_reader(as_internal_streaming_exception, AWS::CloudWatchLogs::InternalStreamingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudWatchLogs::InternalStreamingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Fields | Variants::InternalStreamingException | Unknown

    define_variant_factories(
      {fields, Fields, AWS::CloudWatchLogs::FieldsData},
      {internal_streaming_exception, InternalStreamingException, AWS::CloudWatchLogs::InternalStreamingException},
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
                 when "fields"                     then Variants::Fields.new(pull)
                 when "InternalStreamingException" then Variants::InternalStreamingException.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GetLogObjectResponseStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GetLogObjectResponseStream",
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
              in Variants::Fields                     then "fields"
              in Variants::InternalStreamingException then "InternalStreamingException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CloudWatchLogs::GetLogObjectResponseStream::Unknown"))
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
        pull.read_array { arr << ::AWS::CloudWatchLogs::GetLogObjectResponseStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CloudWatchLogs::GetLogObjectResponseStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CloudWatchLogs::GetLogObjectResponseStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CloudWatchLogs::GetLogObjectResponseStream.to_json(__v, json) } }
        end
      end
    end
  end

  class GetLogRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The pointer corresponding to the log event record you want to
    # retrieve. You get this from the response of a `GetQueryResults`
    # operation. In that response, the value of the `@ptr` field for a log
    # event is the value to use as `logRecordPointer` to retrieve that
    # complete log event record.
    member log_record_pointer : ::String, "logRecordPointer", required: true

    # Specify `true` to display the log event fields with all sensitive data
    # unmasked and visible. The default is `false`.
    #
    # To use this operation with this parameter, you must be signed into an
    # account with the `logs:Unmask` permission.
    member unmask : ::Bool, "unmask"

    define_shape_methods
  end

  class GetLogRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The requested log event, as a JSON string.
    member log_record : ::Hash(::String, ::String), "logRecord"

    define_shape_methods
  end

  class GetLookupTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the lookup table to retrieve.
    member lookup_table_arn : ::String, "lookupTableArn", required: true

    define_shape_methods
  end

  class GetLookupTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the lookup table.
    member lookup_table_arn : ::String, "lookupTableArn"

    # The name of the lookup table.
    member lookup_table_name : ::String, "lookupTableName"

    # The description of the lookup table.
    member description : ::String, "description"

    # The full CSV content of the lookup table.
    member table_body : ::String, "tableBody"

    # The size of the lookup table in bytes.
    member size_bytes : ::Int64, "sizeBytes"

    # The time when the lookup table was last updated, expressed as the
    # number of milliseconds after `Jan 1, 1970 00:00:00 UTC`.
    member last_updated_time : ::Int64, "lastUpdatedTime"

    # The ARN of the KMS key used to encrypt the lookup table data, if
    # applicable.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  class GetQueryResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID number of the query.
    member query_id : ::String, "queryId", required: true

    # The token for the next set of items to return. The token expires after
    # 1 hour.
    member next_token : ::String, "nextToken"

    # The maximum number of log events to return in the response. The
    # maximum is 10,000 log events per request. You can retrieve up to
    # 100,000 log event results from a query by paginating with the
    # `nextToken`.
    member max_items : ::Int32, "maxItems"

    define_shape_methods
  end

  class GetQueryResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The query language used for this query. For more information about the
    # query languages that CloudWatch Logs supports, see [Supported query
    # languages](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL_AnalyzeLogData_Languages.html).
    member query_language : (AWS::CloudWatchLogs::QueryLanguage | ::String), "queryLanguage", converter: AWS::CloudWatchLogs::Converters::QueryLanguage

    # The log events that matched the query criteria during the most recent
    # time it ran.
    #
    # The `results` value is an array of arrays. Each log event is one
    # object in the top-level array. Each of these log event objects is an
    # array of `field`/`value` pairs.
    member results : ::Array(::Array(AWS::CloudWatchLogs::ResultField)), "results"

    # Includes the number of log events scanned by the query, the number of
    # log events that matched the query criteria, and the total number of
    # bytes in the scanned log events. These values reflect the full raw
    # results of the query.
    member statistics : AWS::CloudWatchLogs::QueryStatistics, "statistics"

    # The status of the most recent running of the query. Possible values
    # are `Cancelled`, `Complete`, `Failed`, `Running`, `Scheduled`,
    # `Timeout`, and `Unknown`.
    #
    # Queries time out after 60 minutes of runtime. To avoid having your
    # queries time out, reduce the time range being searched or partition
    # your query into a number of queries.
    member status : (AWS::CloudWatchLogs::QueryStatus | ::String), "status", converter: AWS::CloudWatchLogs::Converters::QueryStatus

    # If you associated an KMS key with the CloudWatch Logs Insights query
    # results in this account, this field displays the ARN of the key that's
    # used to encrypt the query results when
    # [StartQuery](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_StartQuery.html)
    # stores them.
    member encryption_key : ::String, "encryptionKey"

    # If there are more log events remaining in the results, the response
    # includes a `nextToken`. You can use this token in a subsequent
    # `GetQueryResults` request to get the next set of results. You can
    # retrieve up to 100,000 log event results from a query by paginating
    # with this token. This is only supported for Logs Insights QL and is
    # currently not supported for PPL and SQL query languages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetScheduledQueryHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the scheduled query to retrieve history for.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # The start time for the history query in Unix epoch format.
    member start_time : ::Int64, "startTime", required: true

    # **Required.**
    # The end time for the history query in Unix epoch format.
    member end_time : ::Int64, "endTime", required: true

    # An array of execution statuses to filter the history results. Only
    # executions with the specified statuses are returned.
    member execution_statuses : ::Array((AWS::CloudWatchLogs::ExecutionStatus | ::String)), "executionStatuses", converter: ::JSON::ArrayConverter(AWS::CloudWatchLogs::Converters::ExecutionStatus)

    # The maximum number of history records to return. Valid range is 1 to
    # 1000.
    member max_results : ::Int32, "maxResults"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetScheduledQueryHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the scheduled query.
    member name : ::String, "name"

    # The ARN of the scheduled query.
    member scheduled_query_arn : ::String, "scheduledQueryArn"

    # An array of execution history records for the scheduled query.
    member trigger_history : ::Array(AWS::CloudWatchLogs::TriggerHistoryRecord), "triggerHistory"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetScheduledQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the scheduled query to retrieve.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetScheduledQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the scheduled query.
    member scheduled_query_arn : ::String, "scheduledQueryArn"

    # The name of the scheduled query.
    member name : ::String, "name"

    # The description of the scheduled query.
    member description : ::String, "description"

    # The query language used by the scheduled query.
    member query_language : (AWS::CloudWatchLogs::QueryLanguage | ::String), "queryLanguage", converter: AWS::CloudWatchLogs::Converters::QueryLanguage

    # The query string executed by the scheduled query.
    member query_string : ::String, "queryString"

    # The log groups queried by the scheduled query.
    member log_group_identifiers : ::Array(::String), "logGroupIdentifiers"

    # The cron expression that defines when the scheduled query runs.
    member schedule_expression : ::String, "scheduleExpression"

    # The timezone used for evaluating the schedule expression.
    member timezone : ::String, "timezone"

    # The time offset in seconds that defines the lookback period for the
    # query.
    member start_time_offset : ::Int64, "startTimeOffset"

    # The time offset in seconds that defines the end of the lookback period
    # for the query.
    member end_time_offset : ::Int64, "endTimeOffset"

    # Configuration for where query results are delivered.
    member destination_configuration : AWS::CloudWatchLogs::DestinationConfiguration, "destinationConfiguration"

    # The current state of the scheduled query.
    member state : (AWS::CloudWatchLogs::ScheduledQueryState | ::String), "state", converter: AWS::CloudWatchLogs::Converters::ScheduledQueryState

    # The schedule type of the scheduled query. Valid values are
    # `CUSTOMER_MANAGED` and `AWS_MANAGED`.
    member schedule_type : (AWS::CloudWatchLogs::ScheduleType | ::String), "scheduleType", converter: AWS::CloudWatchLogs::Converters::ScheduleType

    # The timestamp when the scheduled query was last executed.
    member last_triggered_time : ::Int64, "lastTriggeredTime"

    # The status of the most recent execution of the scheduled query.
    member last_execution_status : (AWS::CloudWatchLogs::ExecutionStatus | ::String), "lastExecutionStatus", converter: AWS::CloudWatchLogs::Converters::ExecutionStatus

    # The start time for the scheduled query in Unix epoch format.
    member schedule_start_time : ::Int64, "scheduleStartTime"

    # The end time for the scheduled query in Unix epoch format.
    member schedule_end_time : ::Int64, "scheduleEndTime"

    # The ARN of the IAM role used to execute the query and deliver results.
    member execution_role_arn : ::String, "executionRoleArn"

    # The timestamp when the scheduled query was created.
    member creation_time : ::Int64, "creationTime"

    # The timestamp when the scheduled query was last updated.
    member last_updated_time : ::Int64, "lastUpdatedTime"

    define_shape_methods
  end

  class GetStorageTierPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetStorageTierPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current storage tier for the account.
    member storage_tier : (AWS::CloudWatchLogs::StorageTier | ::String), "storageTier", converter: AWS::CloudWatchLogs::Converters::StorageTier

    # The time when the storage tier policy was last updated, expressed as
    # the number of milliseconds after `January 1, 1970 00:00:00 UTC`.
    member last_updated_time : ::Int64, "lastUpdatedTime"

    define_shape_methods
  end

  class GetTransformerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify either the name or ARN of the log group to return transformer
    # information for. If the log group is in a source account and you are
    # using a monitoring account, you must use the log group ARN.
    member log_group_identifier : ::String, "logGroupIdentifier", required: true

    define_shape_methods
  end

  class GetTransformerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the log group that you specified in your request.
    member log_group_identifier : ::String, "logGroupIdentifier"

    # The creation time of the transformer, expressed as the number of
    # milliseconds after Jan 1, 1970 00:00:00 UTC.
    member creation_time : ::Int64, "creationTime"

    # The date and time when this transformer was most recently modified,
    # expressed as the number of milliseconds after Jan 1, 1970 00:00:00
    # UTC.
    member last_modified_time : ::Int64, "lastModifiedTime"

    # This sructure contains the configuration of the requested transformer.
    member transformer_config : ::Array(AWS::CloudWatchLogs::Processor), "transformerConfig"

    define_shape_methods
  end

  # This processor uses pattern matching to parse and structure unstructured
  # data. This processor can also extract fields from log messages.
  #
  # For more information about this processor including examples, see
  # [grok](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-Configurable.html#CloudWatch-Logs-Transformation-Grok)
  # in the *CloudWatch Logs User Guide*.
  class Grok
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The grok pattern to match against the log event. For a list of
    # supported grok patterns, see [Supported grok
    # patterns](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-Configurable.html#Grok-Patterns).
    member match : ::String, "match", required: true

    # The path to the field in the log event that you want to parse. If you
    # omit this value, the whole log message is parsed.
    member source : ::String, "source"

    define_shape_methods
  end

  # A key-value pair that identifies how log groups are grouped in aggregate
  # summaries.
  class GroupingIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key that identifies the grouping characteristic. The format of the
    # key uses dot notation. Examples are, `dataSource.Name`,
    # `dataSource.Type`, and `dataSource.Format`.
    member key : ::String, "key"

    # The value associated with the grouping characteristic. Examples are
    # `amazon_vpc`, `flow`, and `OCSF`.
    member value : ::String, "value"

    define_shape_methods
  end

  # The credential that CloudWatch Logs sends to an OTLP endpoint. Specify
  # exactly one of `apiKey`, `bearerToken`, and `httpBasic`.
  #
  # Each method references a secret in Secrets Manager in the same account and
  # Region as the subscription filter. The entire secret string is sent as the
  # credential, so store it as plain text, not as a JSON key-value pair.
  #
  # You must have `secretsmanager:GetSecretValue` permission on the secret and
  # `kms:Decrypt` permission on its key. The secret's resource policy must
  # allow the `logs.amazonaws.com` service principal to call
  # `secretsmanager:GetSecretValue`. The key policy of the customer managed
  # KMS key that encrypts the secret must allow the same principal to call
  # `kms:Decrypt`. You can't use the Amazon Web Services managed key
  # `aws/secretsmanager`. When you update the secret value, CloudWatch Logs
  # uses the new value without any change to the subscription filter.
  module HttpAuthentication
    module Readers
      define_variant_readers(
        {as_api_key, Variants::ApiKey, AWS::CloudWatchLogs::ApiKeyAuthentication},
        {as_bearer_token, Variants::BearerToken, AWS::CloudWatchLogs::BearerTokenAuthentication},
        {as_http_basic, Variants::HttpBasic, AWS::CloudWatchLogs::HttpBasicAuthentication},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Sends the secret value in a header that you name.
      class ApiKey
        getter value : AWS::CloudWatchLogs::ApiKeyAuthentication

        def initialize(@value : AWS::CloudWatchLogs::ApiKeyAuthentication)
        end

        include Readers
        override_variant_reader(as_api_key, AWS::CloudWatchLogs::ApiKeyAuthentication)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudWatchLogs::ApiKeyAuthentication.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Sends the secret value as a bearer token in the `Authorization`
      # header.
      class BearerToken
        getter value : AWS::CloudWatchLogs::BearerTokenAuthentication

        def initialize(@value : AWS::CloudWatchLogs::BearerTokenAuthentication)
        end

        include Readers
        override_variant_reader(as_bearer_token, AWS::CloudWatchLogs::BearerTokenAuthentication)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudWatchLogs::BearerTokenAuthentication.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Sends HTTP Basic authentication, with a user name that you specify and
      # the secret value as the password.
      class HttpBasic
        getter value : AWS::CloudWatchLogs::HttpBasicAuthentication

        def initialize(@value : AWS::CloudWatchLogs::HttpBasicAuthentication)
        end

        include Readers
        override_variant_reader(as_http_basic, AWS::CloudWatchLogs::HttpBasicAuthentication)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudWatchLogs::HttpBasicAuthentication.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ApiKey | Variants::BearerToken | Variants::HttpBasic | Unknown

    define_variant_factories(
      {api_key, ApiKey, AWS::CloudWatchLogs::ApiKeyAuthentication},
      {bearer_token, BearerToken, AWS::CloudWatchLogs::BearerTokenAuthentication},
      {http_basic, HttpBasic, AWS::CloudWatchLogs::HttpBasicAuthentication},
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
                 when "apiKey"      then Variants::ApiKey.new(pull)
                 when "bearerToken" then Variants::BearerToken.new(pull)
                 when "httpBasic"   then Variants::HttpBasic.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "HttpAuthentication",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HttpAuthentication",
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
              in Variants::ApiKey      then "apiKey"
              in Variants::BearerToken then "bearerToken"
              in Variants::HttpBasic   then "httpBasic"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CloudWatchLogs::HttpAuthentication::Unknown"))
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
        pull.read_array { arr << ::AWS::CloudWatchLogs::HttpAuthentication.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CloudWatchLogs::HttpAuthentication.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CloudWatchLogs::HttpAuthentication.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CloudWatchLogs::HttpAuthentication.to_json(__v, json) } }
        end
      end
    end
  end

  # Sends `Authorization: Basic` followed by the Base64 encoding of
  # `username:secret-value`.
  class HttpBasicAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user name for HTTP basic authentication. The user name can't
    # contain a colon (`:`).
    member username : ::String, "username", required: true

    # **Required.**
    # The ARN of the Secrets Manager secret whose value is the password.
    member secret_arn : ::String, "secretArn", required: true

    define_shape_methods
  end

  # An import job to move data from CloudTrail Event Data Store to
  # CloudWatch.
  class Import
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the import task.
    member import_id : ::String, "importId"

    # The ARN of the CloudTrail Lake Event Data Store being imported from.
    member import_source_arn : ::String, "importSourceArn"

    # The current status of the import task. Valid values are IN_PROGRESS,
    # CANCELLED, COMPLETED and FAILED.
    member import_status : (AWS::CloudWatchLogs::ImportStatus | ::String), "importStatus", converter: AWS::CloudWatchLogs::Converters::ImportStatus

    # The ARN of the managed CloudWatch Logs log group where the events are
    # being imported to.
    member import_destination_arn : ::String, "importDestinationArn"

    # Statistics about the import progress
    member import_statistics : AWS::CloudWatchLogs::ImportStatistics, "importStatistics"

    # The filter criteria used for this import task.
    member import_filter : AWS::CloudWatchLogs::ImportFilter, "importFilter"

    # The timestamp when the import task was created, expressed as the
    # number of milliseconds after Jan 1, 1970 00:00:00 UTC.
    member creation_time : ::Int64, "creationTime"

    # The timestamp when the import task was last updated, expressed as the
    # number of milliseconds after Jan 1, 1970 00:00:00 UTC.
    member last_updated_time : ::Int64, "lastUpdatedTime"

    # Error message related to any failed imports
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # A collection of events being imported to CloudWatch
  class ImportBatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the import batch.
    member batch_id : ::String, "batchId", required: true

    # **Required.**
    # The current status of the import batch. Valid values are IN_PROGRESS,
    # CANCELLED, COMPLETED and FAILED.
    member status : (AWS::CloudWatchLogs::ImportStatus | ::String), "status", converter: AWS::CloudWatchLogs::Converters::ImportStatus, required: true

    # The error message if the batch failed to import. Only present when
    # status is FAILED.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # The filter criteria used for import tasks
  class ImportFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start of the time range for events to import, expressed as the
    # number of milliseconds after Jan 1, 1970 00:00:00 UTC.
    member start_event_time : ::Int64, "startEventTime"

    # The end of the time range for events to import, expressed as the
    # number of milliseconds after Jan 1, 1970 00:00:00 UTC.
    member end_event_time : ::Int64, "endEventTime"

    define_shape_methods
  end

  # Statistics about the import progress
  class ImportStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of bytes that have been imported to the managed log
    # group.
    member bytes_imported : ::Int64, "bytesImported"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::ImportStatus, ImportStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Cancelled, "CANCELLED", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::IndexCategory, IndexCategory,
    {Default, "DEFAULT", ""},
    {Custom, "CUSTOM", ""},
    {Auto, "AUTO", ""},
    {Inactive, "INACTIVE", ""},
  )

  # This structure contains information about one field index policy in this
  # account.
  class IndexPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the log group that this index policy applies to.
    member log_group_identifier : ::String, "logGroupIdentifier"

    # The date and time that this index policy was most recently updated.
    member last_update_time : ::Int64, "lastUpdateTime"

    # The policy document for this index policy, in JSON format.
    member policy_document : ::String, "policyDocument"

    # The name of this policy. Responses about log group-level field index
    # policies don't have this field, because those policies don't have
    # names.
    member policy_name : ::String, "policyName"

    # This field indicates whether this is an account-level index policy or
    # an index policy that applies only to a single log group.
    member source : (AWS::CloudWatchLogs::IndexSource | ::String), "source", converter: AWS::CloudWatchLogs::Converters::IndexSource

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::IndexSource, IndexSource,
    {Account, "ACCOUNT", ""},
    {LogGroup, "LOG_GROUP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::IndexType, IndexType,
    {Facet, "FACET", ""},
    {FieldIndex, "FIELD_INDEX", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::InheritedProperty, InheritedProperty,
    {AccountDataProtection, "ACCOUNT_DATA_PROTECTION", ""},
  )

  # Represents a log event, which is a record of activity that was recorded
  # by the application or resource being monitored.
  class InputLogEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time the event occurred, expressed as the number of milliseconds
    # after `Jan 1, 1970 00:00:00 UTC`.
    member timestamp : ::Int64, "timestamp", required: true

    # **Required.**
    # The raw event message. Each log event can be no larger than 1 MB.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # This structure contains information about the integration configuration.
  # For an integration with OpenSearch Service, this includes information
  # about OpenSearch Service resources such as the collection, the workspace,
  # and policies.
  #
  # This structure is returned by a
  # [GetIntegration](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_GetIntegration.html)
  # operation.
  module IntegrationDetails
    module Readers
      define_variant_readers(
        {as_open_search_integration_details, Variants::OpenSearchIntegrationDetails, AWS::CloudWatchLogs::OpenSearchIntegrationDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # This structure contains complete information about one integration
      # between CloudWatch Logs and OpenSearch Service.
      class OpenSearchIntegrationDetails
        getter value : AWS::CloudWatchLogs::OpenSearchIntegrationDetails

        def initialize(@value : AWS::CloudWatchLogs::OpenSearchIntegrationDetails)
        end

        include Readers
        override_variant_reader(as_open_search_integration_details, AWS::CloudWatchLogs::OpenSearchIntegrationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudWatchLogs::OpenSearchIntegrationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OpenSearchIntegrationDetails | Unknown

    define_variant_factories(
      {open_search_integration_details, OpenSearchIntegrationDetails, AWS::CloudWatchLogs::OpenSearchIntegrationDetails},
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
                 when "openSearchIntegrationDetails" then Variants::OpenSearchIntegrationDetails.new(pull)
                 else                                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IntegrationDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IntegrationDetails",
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
              in Variants::OpenSearchIntegrationDetails then "openSearchIntegrationDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CloudWatchLogs::IntegrationDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::CloudWatchLogs::IntegrationDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CloudWatchLogs::IntegrationDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CloudWatchLogs::IntegrationDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CloudWatchLogs::IntegrationDetails.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::IntegrationStatus, IntegrationStatus,
    {Provisioning, "PROVISIONING", ""},
    {Active, "ACTIVE", ""},
    {Failed, "FAILED", ""},
  )

  # This structure contains information about one CloudWatch Logs
  # integration. This structure is returned by a
  # [ListIntegrations](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_ListIntegrations.html)
  # operation.
  class IntegrationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of this integration.
    member integration_name : ::String, "integrationName"

    # The type of integration. Integrations with OpenSearch Service have the
    # type `OPENSEARCH`.
    member integration_type : (AWS::CloudWatchLogs::IntegrationType | ::String), "integrationType", converter: AWS::CloudWatchLogs::Converters::IntegrationType

    # The current status of this integration.
    member integration_status : (AWS::CloudWatchLogs::IntegrationStatus | ::String), "integrationStatus", converter: AWS::CloudWatchLogs::Converters::IntegrationStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::IntegrationType, IntegrationType,
    {Opensearch, "OPENSEARCH", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal server error occurred while processing the request. This
  # exception is returned when the service encounters an unexpected
  # condition that prevents it from fulfilling the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct InternalStreamingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal error occurred during the streaming of log data. This
  # exception is thrown when there's an issue with the internal streaming
  # mechanism used by the GetLogObject operation.
  class InternalStreamingException < ServiceError
    json_error InternalStreamingExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation is not valid on the specified resource.
  class InvalidOperationException < ServiceError
    json_error InvalidOperationExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A parameter is specified incorrectly.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidSequenceTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member expected_sequence_token : ::String, "expectedSequenceToken"

    member message : ::String, "message"

    define_shape_methods
  end

  # The sequence token is not valid. You can get the correct sequence token
  # in the `expectedSequenceToken` field in the
  # `InvalidSequenceTokenException` message.
  #
  # **Important:**
  #
  # `PutLogEvents` actions are now always accepted and never return
  # `InvalidSequenceTokenException` regardless of receiving an invalid
  # sequence token.
  class InvalidSequenceTokenException < ServiceError
    json_error InvalidSequenceTokenExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have reached the maximum number of resources that can be created.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::ListAggregateLogGroupSummariesGroupBy, ListAggregateLogGroupSummariesGroupBy,
    {DataSourceNameTypeAndFormat, "DATA_SOURCE_NAME_TYPE_AND_FORMAT", ""},
    {DataSourceNameAndType, "DATA_SOURCE_NAME_AND_TYPE", ""},
  )

  class ListAggregateLogGroupSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When `includeLinkedAccounts` is set to `true`, use this parameter to
    # specify the list of accounts to search. You can specify as many as 20
    # account IDs in the array.
    member account_identifiers : ::Array(::String), "accountIdentifiers"

    # If you are using a monitoring account, set this to `true` to have the
    # operation return log groups in the accounts listed in
    # `accountIdentifiers`.
    #
    # If this parameter is set to `true` and `accountIdentifiers` contains a
    # null value, the operation returns all log groups in the monitoring
    # account and all log groups in all source accounts that are linked to
    # the monitoring account.
    #
    # The default for this parameter is `false`.
    member include_linked_accounts : ::Bool, "includeLinkedAccounts"

    # Filters the results by log group class to include only log groups of
    # the specified class.
    member log_group_class : (AWS::CloudWatchLogs::LogGroupClass | ::String), "logGroupClass", converter: AWS::CloudWatchLogs::Converters::LogGroupClass

    # Use this parameter to limit the returned log groups to only those with
    # names that match the pattern that you specify. This parameter is a
    # regular expression that can match prefixes and substrings, and
    # supports wildcard matching and matching multiple patterns, as in the
    # following examples.
    #
    # - Use `^` to match log group names by prefix.
    # - For a substring match, specify the string to match. All matches are
    #   case sensitive
    # - To match multiple patterns, separate them with a `|` as in the
    #   example `^/aws/lambda|discovery`
    #
    # You can specify as many as five different regular expression patterns
    # in this field, each of which must be between 3 and 24 characters. You
    # can include the `^` symbol as many as five times, and include the `|`
    # symbol as many as four times.
    member log_group_name_pattern : ::String, "logGroupNamePattern"

    # Filters the results by data source characteristics to include only log
    # groups associated with the specified data sources.
    member data_sources : ::Array(AWS::CloudWatchLogs::DataSourceFilter), "dataSources"

    # **Required.**
    # Specifies how to group the log groups in the summary.
    member group_by : (AWS::CloudWatchLogs::ListAggregateLogGroupSummariesGroupBy | ::String), "groupBy", converter: AWS::CloudWatchLogs::Converters::ListAggregateLogGroupSummariesGroupBy, required: true

    member next_token : ::String, "nextToken"

    # The maximum number of aggregated summaries to return. If you omit this
    # parameter, the default is up to 50 aggregated summaries.
    member limit : ::Int32, "limit"

    define_shape_methods
  end

  class ListAggregateLogGroupSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of aggregate log group summaries grouped by the specified
    # data source characteristics.
    member aggregate_log_group_summaries : ::Array(AWS::CloudWatchLogs::AggregateLogGroupSummary), "aggregateLogGroupSummaries"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAnomaliesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Use this to optionally limit the results to only the anomalies found
    # by a certain anomaly detector.
    member anomaly_detector_arn : ::String, "anomalyDetectorArn"

    # You can specify this parameter if you want to the operation to return
    # only anomalies that are currently either suppressed or unsuppressed.
    member suppression_state : (AWS::CloudWatchLogs::SuppressionState | ::String), "suppressionState", converter: AWS::CloudWatchLogs::Converters::SuppressionState

    # The maximum number of items to return. If you don't specify a value,
    # the default maximum value of 50 items is used.
    member limit : ::Int32, "limit"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAnomaliesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures, where each structure contains information
    # about one anomaly that a log anomaly detector has found.
    member anomalies : ::Array(AWS::CloudWatchLogs::Anomaly), "anomalies"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIntegrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # To limit the results to integrations that start with a certain name
    # prefix, specify that name prefix here.
    member integration_name_prefix : ::String, "integrationNamePrefix"

    # To limit the results to integrations of a certain type, specify that
    # type here.
    member integration_type : (AWS::CloudWatchLogs::IntegrationType | ::String), "integrationType", converter: AWS::CloudWatchLogs::Converters::IntegrationType

    # To limit the results to integrations with a certain status, specify
    # that status here.
    member integration_status : (AWS::CloudWatchLogs::IntegrationStatus | ::String), "integrationStatus", converter: AWS::CloudWatchLogs::Converters::IntegrationStatus

    define_shape_methods
  end

  class ListIntegrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array, where each object in the array contains information about
    # one CloudWatch Logs integration in this account.
    member integration_summaries : ::Array(AWS::CloudWatchLogs::IntegrationSummary), "integrationSummaries"

    define_shape_methods
  end

  class ListLogAnomalyDetectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Use this to optionally filter the results to only include anomaly
    # detectors that are associated with the specified log group.
    member filter_log_group_arn : ::String, "filterLogGroupArn"

    # The maximum number of items to return. If you don't specify a value,
    # the default maximum value of 50 items is used.
    member limit : ::Int32, "limit"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLogAnomalyDetectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures, where each structure in the array contains
    # information about one anomaly detector.
    member anomaly_detectors : ::Array(AWS::CloudWatchLogs::AnomalyDetector), "anomalyDetectors"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLogGroupsForQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the query to use. This query ID is from the response to your
    # [StartQuery](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_StartQuery.html)
    # operation.
    member query_id : ::String, "queryId", required: true

    member next_token : ::String, "nextToken"

    # Limits the number of returned log groups to the specified number.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListLogGroupsForQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of the names and ARNs of the log groups that were processed
    # in the query.
    member log_group_identifiers : ::Array(::String), "logGroupIdentifiers"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLogGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Use this parameter to limit the returned log groups to only those with
    # names that match the pattern that you specify. This parameter is a
    # regular expression that can match prefixes and substrings, and
    # supports wildcard matching and matching multiple patterns, as in the
    # following examples.
    #
    # - Use `^` to match log group names by prefix.
    # - For a substring match, specify the string to match. All matches are
    #   case sensitive
    # - To match multiple patterns, separate them with a `|` as in the
    #   example `^/aws/lambda|discovery`
    #
    # You can specify as many as five different regular expression patterns
    # in this field, each of which must be between 3 and 24 characters. You
    # can include the `^` symbol as many as five times, and include the `|`
    # symbol as many as four times.
    member log_group_name_pattern : ::String, "logGroupNamePattern"

    # Use this parameter to limit the results to only those log groups in
    # the specified log group class. If you omit this parameter, log groups
    # of all classes can be returned.
    member log_group_class : (AWS::CloudWatchLogs::LogGroupClass | ::String), "logGroupClass", converter: AWS::CloudWatchLogs::Converters::LogGroupClass

    # If you are using a monitoring account, set this to `true` to have the
    # operation return log groups in the accounts listed in
    # `accountIdentifiers`.
    #
    # If this parameter is set to `true` and `accountIdentifiers` contains a
    # null value, the operation returns all log groups in the monitoring
    # account and all log groups in all source accounts that are linked to
    # the monitoring account.
    #
    # The default for this parameter is `false`.
    member include_linked_accounts : ::Bool, "includeLinkedAccounts"

    # When `includeLinkedAccounts` is set to `true`, use this parameter to
    # specify the list of accounts to search. You can specify as many as 20
    # account IDs in the array.
    member account_identifiers : ::Array(::String), "accountIdentifiers"

    member next_token : ::String, "nextToken"

    # The maximum number of log groups to return. If you omit this
    # parameter, the default is up to 50 log groups.
    member limit : ::Int32, "limit"

    # An array of data source filters to filter log groups by their
    # associated data sources. You can filter by data source name, type, or
    # both. Multiple filters within the same dimension are combined with OR
    # logic, while filters across different dimensions are combined with AND
    # logic.
    member data_sources : ::Array(AWS::CloudWatchLogs::DataSourceFilter), "dataSources"

    # An array of field index names to filter log groups that have specific
    # field indexes. Only log groups containing all specified field indexes
    # are returned. You can specify 1 to 20 field index names, each with 1
    # to 512 characters.
    member field_index_names : ::Array(::String), "fieldIndexNames"

    # An array of tag filters to return only log groups that have specific
    # tags. Multiple filters are combined with AND logic.
    member log_group_tags : ::Array(AWS::CloudWatchLogs::TagFilter), "logGroupTags"

    define_shape_methods
  end

  class ListLogGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures, where each structure contains the information
    # about one log group.
    member log_groups : ::Array(AWS::CloudWatchLogs::LogGroupSummary), "logGroups"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListScheduledQueriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of scheduled queries to return. Valid range is 1 to
    # 1000.
    member max_results : ::Int32, "maxResults"

    member next_token : ::String, "nextToken"

    # Filter scheduled queries by state. Valid values are `ENABLED` and
    # `DISABLED`. If not specified, all scheduled queries are returned.
    member state : (AWS::CloudWatchLogs::ScheduledQueryState | ::String), "state", converter: AWS::CloudWatchLogs::Converters::ScheduledQueryState

    # Filter scheduled queries by schedule type. Valid values are
    # `CUSTOMER_MANAGED` and `AWS_MANAGED`. If not specified, scheduled
    # queries of all schedule types are returned.
    member schedule_type : (AWS::CloudWatchLogs::ScheduleType | ::String), "scheduleType", converter: AWS::CloudWatchLogs::Converters::ScheduleType

    define_shape_methods
  end

  class ListScheduledQueriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "nextToken"

    # An array of scheduled query summary information.
    member scheduled_queries : ::Array(AWS::CloudWatchLogs::ScheduledQuerySummary), "scheduledQueries"

    define_shape_methods
  end

  class ListSourcesForS3TableIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 Table Integration to list
    # associations for.
    member integration_arn : ::String, "integrationArn", required: true

    # The maximum number of associations to return in a single call. Valid
    # range is 1 to 100.
    member max_results : ::Int32, "maxResults"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSourcesForS3TableIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of data source associations for the specified S3 Table
    # Integration.
    member sources : ::Array(AWS::CloudWatchLogs::S3TableIntegrationSource), "sources"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSyslogConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name or ARN of the log group to filter syslog configurations for.
    member log_group_identifier : ::String, "logGroupIdentifier"

    # The ID of the VPC endpoint to filter syslog configurations for.
    member vpc_endpoint_id : ::String, "vpcEndpointId"

    # The token for the next set of items to return. You received this token
    # from a previous call.
    member next_token : ::String, "nextToken"

    # The maximum number of syslog configurations to return in the response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListSyslogConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of syslog configurations.
    member syslog_configurations : ::Array(AWS::CloudWatchLogs::SyslogConfiguration), "syslogConfigurations"

    # The token for the next set of items to return. The token expires after
    # 24 hours.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource that you want to view tags for.
    #
    # The ARN format of a log group is
    # `arn:aws:logs:Region:account-id:log-group:log-group-name`
    #
    # The ARN format of a destination is
    # `arn:aws:logs:Region:account-id:destination:destination-name`
    #
    # For more information about ARN format, see [CloudWatch Logs resources
    # and
    # operations](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/iam-access-control-overview-cwl.html).
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags associated with the requested resource.>
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # **Deprecated.** Please use the generic tagging API model
  # ListTagsForResourceRequest and ListTagsForResourceResponse
  class ListTagsLogGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    define_shape_methods
  end

  # **Deprecated.** Please use the generic tagging API model
  # ListTagsForResourceRequest and ListTagsForResourceResponse
  class ListTagsLogGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the log group.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # This processor takes a list of objects that contain key fields, and
  # converts them into a map of target keys.
  #
  # For more information about this processor including examples, see
  # [listToMap](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-listToMap)
  # in the *CloudWatch Logs User Guide*.
  class ListToMap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key in the log event that has a list of objects that will be
    # converted to a map.
    member source : ::String, "source", required: true

    # **Required.**
    # The key of the field to be extracted as keys in the generated map
    member key : ::String, "key", required: true

    # If this is specified, the values that you specify in this parameter
    # will be extracted from the `source` objects and put into the values of
    # the generated map. Otherwise, original objects in the source list will
    # be put into the values of the generated map.
    member value_key : ::String, "valueKey"

    # The key of the field that will hold the generated map
    member target : ::String, "target"

    # A Boolean value to indicate whether the list will be flattened into
    # single items. Specify `true` to flatten the list. The default is
    # `false`
    member flatten : ::Bool, "flatten", default: false

    # If you set `flatten` to `true`, use `flattenedElement` to specify
    # which element, `first` or `last`, to keep.
    #
    # You must specify this parameter if `flatten` is `true`
    member flattened_element : (AWS::CloudWatchLogs::FlattenedElement | ::String), "flattenedElement", converter: AWS::CloudWatchLogs::Converters::FlattenedElement

    define_shape_methods
  end

  # This object contains the information for one log event returned in a
  # Live Tail stream.
  class LiveTailSessionLogEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log stream that ingested this log event.
    member log_stream_name : ::String, "logStreamName"

    # The name or ARN of the log group that ingested this log event.
    member log_group_identifier : ::String, "logGroupIdentifier"

    # The log event message text.
    member message : ::String, "message"

    # The timestamp specifying when this log event was created.
    member timestamp : ::Int64, "timestamp"

    # The timestamp specifying when this log event was ingested into the log
    # group.
    member ingestion_time : ::Int64, "ingestionTime"

    define_shape_methods
  end

  # This object contains the metadata for one `LiveTailSessionUpdate`
  # structure. It indicates whether that update includes only a sample of
  # 500 log events out of a larger number of ingested log events, or if it
  # contains all of the matching log events ingested during that second of
  # time.
  class LiveTailSessionMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If this is `true`, then more than 500 log events matched the request
    # for this update, and the `sessionResults` includes a sample of 500 of
    # those events.
    #
    # If this is `false`, then 500 or fewer log events matched the request
    # for this update, so no sampling was necessary. In this case, the
    # `sessionResults` array includes all log events that matched your
    # request during this time.
    member sampled : ::Bool, "sampled", default: false

    define_shape_methods
  end

  # This object contains information about this Live Tail session, including
  # the log groups included and the log stream filters, if any.
  class LiveTailSessionStart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID generated by CloudWatch Logs to identify this Live Tail
    # session request.
    member request_id : ::String, "requestId"

    # The unique ID generated by CloudWatch Logs to identify this Live Tail
    # session.
    member session_id : ::String, "sessionId"

    # An array of the names and ARNs of the log groups included in this Live
    # Tail session.
    member log_group_identifiers : ::Array(::String), "logGroupIdentifiers"

    # If your StartLiveTail operation request included a `logStreamNames`
    # parameter that filtered the session to only include certain log
    # streams, these streams are listed here.
    member log_stream_names : ::Array(::String), "logStreamNames"

    # If your StartLiveTail operation request included a
    # `logStreamNamePrefixes` parameter that filtered the session to only
    # include log streams that have names that start with certain prefixes,
    # these prefixes are listed here.
    member log_stream_name_prefixes : ::Array(::String), "logStreamNamePrefixes"

    # An optional pattern to filter the results to include only log events
    # that match the pattern. For example, a filter pattern of `error 404`
    # displays only log events that include both `error` and `404`.
    #
    # For more information about filter pattern syntax, see [Filter and
    # Pattern
    # Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/FilterAndPatternSyntax.html).
    member log_event_filter_pattern : ::String, "logEventFilterPattern"

    define_shape_methods
  end

  # This object contains the log events and metadata for a Live Tail
  # session.
  class LiveTailSessionUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This object contains the session metadata for a Live Tail session.
    member session_metadata : AWS::CloudWatchLogs::LiveTailSessionMetadata, "sessionMetadata"

    # An array, where each member of the array includes the information for
    # one log event in the Live Tail session.
    #
    # A `sessionResults` array can include as many as 500 log events. If the
    # number of log events matching the request exceeds 500 per second, the
    # log events are sampled down to 500 log events to be included in each
    # `sessionUpdate` structure.
    member session_results : ::Array(AWS::CloudWatchLogs::LiveTailSessionLogEvent), "sessionResults"

    define_shape_methods
  end

  # This structure contains the information for one sample log event that is
  # associated with an anomaly found by a log anomaly detector.
  class LogEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time stamp of the log event.
    member timestamp : ::Int64, "timestamp"

    # The message content of the log event.
    member message : ::String, "message"

    define_shape_methods
  end

  # Defines the data type structure for a log field, including the type,
  # element information, and nested fields for complex types.
  class LogFieldType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data type of the log field.
    member type_ : ::String, "type"

    # For array or collection types, specifies the element type information.
    member element : AWS::CloudWatchLogs::LogFieldType, "element"

    # For complex types, contains the nested field definitions.
    member fields : ::Array(AWS::CloudWatchLogs::LogFieldsListItem), "fields"

    define_shape_methods
  end

  # Represents a log field with its name and data type information for a
  # specific data source.
  class LogFieldsListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log field.
    member log_field_name : ::String, "logFieldName"

    # The data type information for the log field.
    member log_field_type : AWS::CloudWatchLogs::LogFieldType, "logFieldType"

    define_shape_methods
  end

  # Represents a log group.
  class LogGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log group.
    member log_group_name : ::String, "logGroupName"

    # The creation time of the log group, expressed as the number of
    # milliseconds after Jan 1, 1970 00:00:00 UTC.
    member creation_time : ::Int64, "creationTime"

    member retention_in_days : ::Int32, "retentionInDays"

    # The number of metric filters.
    member metric_filter_count : ::Int32, "metricFilterCount"

    # The Amazon Resource Name (ARN) of the log group. This version of the
    # ARN includes a trailing `:*` after the log group name.
    #
    # Use this version to refer to the ARN in IAM policies when specifying
    # permissions for most API actions. The exception is when specifying
    # permissions for
    # [TagResource](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_TagResource.html),
    # [UntagResource](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_UntagResource.html),
    # and
    # [ListTagsForResource](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_ListTagsForResource.html).
    # The permissions for those three actions require the ARN version that
    # doesn't include a trailing `:*`.
    member arn : ::String, "arn"

    # The number of bytes stored.
    member stored_bytes : ::Int64, "storedBytes"

    # The Amazon Resource Name (ARN) of the KMS key to use when encrypting
    # log data.
    member kms_key_id : ::String, "kmsKeyId"

    # Displays whether this log group has a protection policy, or whether it
    # had one in the past. For more information, see
    # [PutDataProtectionPolicy](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutDataProtectionPolicy.html).
    member data_protection_status : (AWS::CloudWatchLogs::DataProtectionStatus | ::String), "dataProtectionStatus", converter: AWS::CloudWatchLogs::Converters::DataProtectionStatus

    # Displays all the properties that this log group has inherited from
    # account-level settings.
    member inherited_properties : ::Array((AWS::CloudWatchLogs::InheritedProperty | ::String)), "inheritedProperties", converter: ::JSON::ArrayConverter(AWS::CloudWatchLogs::Converters::InheritedProperty)

    # This specifies the log group class for this log group. There are four
    # classes:
    #
    # - The `Standard` log class supports all CloudWatch Logs features.
    # - The `Infrequent Access` log class supports a subset of CloudWatch
    #   Logs features and incurs lower costs.
    # - The `Essentials` log class supports a subset of CloudWatch Logs
    #   features and incurs lower costs.
    # - Use the `Delivery` log class only for delivering Lambda logs to
    #   store in Amazon S3 or Amazon Data Firehose. Log events in log groups
    #   in the Delivery class are kept in CloudWatch Logs for only one day.
    #   This log class doesn't offer rich CloudWatch Logs capabilities such
    #   as CloudWatch Logs Insights queries.
    #
    # For details about the features supported by the Standard, Infrequent
    # Access, and Essentials classes, see [Log
    # classes](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch_Logs_Log_Classes.html)
    member log_group_class : (AWS::CloudWatchLogs::LogGroupClass | ::String), "logGroupClass", converter: AWS::CloudWatchLogs::Converters::LogGroupClass

    # The Amazon Resource Name (ARN) of the log group. This version of the
    # ARN doesn't include a trailing `:*` after the log group name.
    #
    # Use this version to refer to the ARN in the following situations:
    #
    # - In the `logGroupIdentifier` input field in many CloudWatch Logs
    #   APIs.
    # - In the `resourceArn` field in tagging APIs
    # - In IAM policies, when specifying permissions for
    #   [TagResource](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_TagResource.html),
    #   [UntagResource](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_UntagResource.html),
    #   and
    #   [ListTagsForResource](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_ListTagsForResource.html).
    member log_group_arn : ::String, "logGroupArn"

    # Indicates whether deletion protection is enabled for this log group.
    # When enabled, deletion protection blocks all deletion operations until
    # it is explicitly disabled.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled"

    # Indicates whether bearer token authentication is enabled for this log
    # group. When enabled, bearer token authentication is allowed on
    # operations until it is explicitly disabled.
    member bearer_token_authentication_enabled : ::Bool, "bearerTokenAuthenticationEnabled"

    # The name of the account-level retention policy that determines the
    # retention period of this log group. This field is returned only when
    # an account-level retention policy applies to the log group. When it is
    # returned, `retentionInDays` shows the retention period from that
    # policy instead of the retention period set on the log group. If the
    # policy specifies that log events never expire, `retentionInDays` is
    # not returned.
    member retention_policy_name : ::String, "retentionPolicyName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::LogGroupClass, LogGroupClass,
    {Standard, "STANDARD", ""},
    {InfrequentAccess, "INFREQUENT_ACCESS", ""},
    {Delivery, "DELIVERY", ""},
    {Essentials, "ESSENTIALS", ""},
  )

  # The fields contained in log events found by a `GetLogGroupFields`
  # operation, along with the percentage of queried log events in which each
  # field appears.
  class LogGroupField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a log field.
    member name : ::String, "name"

    # The percentage of log events queried that contained the field.
    member percent : ::Int32, "percent", default: 0

    define_shape_methods
  end

  # Describes the estimated effect of an account-level retention policy
  # change on one log group.
  class LogGroupImpact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log group.
    member log_group_name : ::String, "logGroupName"

    # The current effective retention period of the log group, in days. A
    # value of `NEVER_EXPIRE` indicates that log events in the log group
    # never expire.
    member current_retention : ::String, "currentRetention"

    # The effective retention period of the log group, in days, after the
    # change. A value of `NEVER_EXPIRE` indicates that log events in the log
    # group would never expire.
    member proposed_retention : ::String, "proposedRetention"

    # The number of bytes stored in the log group.
    member stored_bytes : ::Int64, "storedBytes"

    define_shape_methods
  end

  # This structure contains information about one log group in your account.
  class LogGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log group.
    member log_group_name : ::String, "logGroupName"

    # The Amazon Resource Name (ARN) of the log group.
    member log_group_arn : ::String, "logGroupArn"

    # The log group class for this log group. For details about the features
    # supported by each log group class, see [Log
    # classes](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch_Logs_Log_Classes.html)
    member log_group_class : (AWS::CloudWatchLogs::LogGroupClass | ::String), "logGroupClass", converter: AWS::CloudWatchLogs::Converters::LogGroupClass

    define_shape_methods
  end

  # Represents a log stream, which is a sequence of log events from a single
  # emitter of logs.
  class LogStream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log stream.
    member log_stream_name : ::String, "logStreamName"

    # The creation time of the stream, expressed as the number of
    # milliseconds after `Jan 1, 1970 00:00:00 UTC`.
    member creation_time : ::Int64, "creationTime"

    # The time of the first event, expressed as the number of milliseconds
    # after `Jan 1, 1970 00:00:00 UTC`.
    member first_event_timestamp : ::Int64, "firstEventTimestamp"

    # The time of the most recent log event in the log stream in CloudWatch
    # Logs. This number is expressed as the number of milliseconds after
    # `Jan 1, 1970 00:00:00 UTC`. The `lastEventTime` value updates on an
    # eventual consistency basis. It typically updates in less than an hour
    # from ingestion, but in rare situations might take longer.
    member last_event_timestamp : ::Int64, "lastEventTimestamp"

    # The ingestion time, expressed as the number of milliseconds after `Jan
    # 1, 1970 00:00:00 UTC` The `lastIngestionTime` value updates on an
    # eventual consistency basis. It typically updates in less than an hour
    # after ingestion, but in rare situations might take longer.
    member last_ingestion_time : ::Int64, "lastIngestionTime"

    # The sequence token.
    #
    # **Important:**
    #
    # The sequence token is now ignored in `PutLogEvents` actions.
    # `PutLogEvents` actions are always accepted regardless of receiving an
    # invalid sequence token. You don't need to obtain `uploadSequenceToken`
    # to use a `PutLogEvents` action.
    member upload_sequence_token : ::String, "uploadSequenceToken"

    # The Amazon Resource Name (ARN) of the log stream.
    member arn : ::String, "arn"

    # **Deprecated.** Starting on June 17, 2019, this parameter will be
    # deprecated for log streams, and will be reported as zero. This change
    # applies only to log streams. The storedBytes parameter for log groups
    # is not affected.
    #
    # The number of bytes stored.
    #
    # **Important:** As of June 17, 2019, this parameter is no longer
    # supported for log streams, and is always reported as zero. This change
    # applies only to log streams. The `storedBytes` parameter for log
    # groups is not affected.
    member stored_bytes : ::Int64, "storedBytes"

    define_shape_methods
  end

  # Contains metadata about a lookup table returned by
  # `DescribeLookupTables`.
  class LookupTable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the lookup table.
    member lookup_table_arn : ::String, "lookupTableArn"

    # The name of the lookup table.
    member lookup_table_name : ::String, "lookupTableName"

    # The description of the lookup table.
    member description : ::String, "description"

    # The column headers from the first row of the CSV file.
    member table_fields : ::Array(::String), "tableFields"

    # The number of data rows in the lookup table, excluding the header row.
    member records_count : ::Int64, "recordsCount"

    # The size of the lookup table in bytes.
    member size_bytes : ::Int64, "sizeBytes"

    # The time when the lookup table was last updated, expressed as the
    # number of milliseconds after `Jan 1, 1970 00:00:00 UTC`.
    member last_updated_time : ::Int64, "lastUpdatedTime"

    # The ARN of the KMS key used to encrypt the lookup table data, if
    # applicable.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  # Configuration for a lookup table destination. Use it to automatically
  # refresh a lookup table with query results on a schedule.
  class LookupTableConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the lookup table to create or update with query results.
    # The name can contain only alphanumeric characters and underscores.
    member table_name : ::String, "tableName", required: true

    # **Required.**
    # The ARN of the IAM role that grants permissions to create or update
    # the lookup table with query results.
    member role_arn : ::String, "roleArn", required: true

    # A description of the lookup table.
    member description : ::String, "description"

    # The ARN of the KMS key to use to encrypt the lookup table data. If you
    # don't specify a key, the data is encrypted with an Amazon Web
    # Services-owned key.
    member kms_key_id : ::String, "kmsKeyId"

    # Key-value pairs to associate with the lookup table for resource
    # management and cost allocation. The service applies tags only during
    # initial table creation.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # This processor converts a string to lowercase.
  #
  # For more information about this processor including examples, see
  # [lowerCaseString](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-StringMutate.html#CloudWatch-Logs-Transformation-lowerCaseString)
  # in the *CloudWatch Logs User Guide*.
  class LowerCaseString
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The array caontaining the keys of the fields to convert to lowercase.
    member with_keys : ::Array(::String), "withKeys", required: true

    define_shape_methods
  end

  struct MalformedQueryExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member query_compile_error : AWS::CloudWatchLogs::QueryCompileError, "queryCompileError"

    member message : ::String, "message"

    define_shape_methods
  end

  # The query string is not valid. Details about this error are displayed in
  # a `QueryCompileError` object. For more information, see
  # [QueryCompileError](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_QueryCompileError.html).
  #
  # For more information about valid query syntax, see [CloudWatch Logs
  # Insights Query
  # Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL_QuerySyntax.html).
  class MalformedQueryException < ServiceError
    json_error MalformedQueryExceptionPayload, message: message, message_key: "message"
  end

  # Metric filters express how CloudWatch Logs would extract metric
  # observations from ingested log events and transform them into metric
  # data in a CloudWatch metric.
  class MetricFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the metric filter.
    member filter_name : ::String, "filterName"

    member filter_pattern : ::String, "filterPattern"

    # The metric transformations.
    member metric_transformations : ::Array(AWS::CloudWatchLogs::MetricTransformation), "metricTransformations"

    # The creation time of the metric filter, expressed as the number of
    # milliseconds after `Jan 1, 1970 00:00:00 UTC`.
    member creation_time : ::Int64, "creationTime"

    # The name of the log group.
    member log_group_name : ::String, "logGroupName"

    # This parameter is valid only for log groups that have an active log
    # transformer. For more information about log transformers, see
    # [PutTransformer](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutTransformer.html).
    #
    # If this value is `true`, the metric filter is applied on the
    # transformed version of the log events instead of the original ingested
    # log events.
    member apply_on_transformed_logs : ::Bool, "applyOnTransformedLogs", default: false

    # The filter expression that specifies which log events are processed by
    # this metric filter based on system fields. Returns the
    # `fieldSelectionCriteria` value if it was specified when the metric
    # filter was created.
    member field_selection_criteria : ::String, "fieldSelectionCriteria"

    # The list of system fields that are emitted as additional dimensions in
    # the generated metrics. Returns the `emitSystemFieldDimensions` value
    # if it was specified when the metric filter was created.
    member emit_system_field_dimensions : ::Array(::String), "emitSystemFieldDimensions"

    define_shape_methods
  end

  # Represents a matched event.
  class MetricFilterMatchRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event number.
    member event_number : ::Int64, "eventNumber", default: 0_i64

    # The raw event data.
    member event_message : ::String, "eventMessage"

    # The values extracted from the event data by the filter.
    member extracted_values : ::Hash(::String, ::String), "extractedValues"

    define_shape_methods
  end

  # Indicates how to transform ingested log events to metric data in a
  # CloudWatch metric.
  class MetricTransformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the CloudWatch metric.
    member metric_name : ::String, "metricName", required: true

    # **Required.**
    # A custom namespace to contain your metric in CloudWatch. Use
    # namespaces to group together metrics that are similar. For more
    # information, see
    # [Namespaces](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html#Namespace).
    member metric_namespace : ::String, "metricNamespace", required: true

    # **Required.**
    # The value to publish to the CloudWatch metric when a filter pattern
    # matches a log event.
    member metric_value : ::String, "metricValue", required: true

    # (Optional) The value to emit when a filter pattern does not match a
    # log event. This value can be null.
    member default_value : ::Float64, "defaultValue", converter: AWS::JSON::Float64Converter

    # The fields to use as dimensions for the metric. One metric filter can
    # include as many as three dimensions.
    #
    # **Important:**
    #
    # Metrics extracted from log events are charged as custom metrics. To
    # prevent unexpected high charges, do not specify high-cardinality
    # fields such as `IPAddress` or `requestID` as dimensions. Each
    # different value found for a dimension is treated as a separate metric
    # and accrues charges as a separate custom metric.
    #
    # CloudWatch Logs disables a metric filter if it generates 1000
    # different name/value pairs for your specified dimensions within a
    # certain amount of time. This helps to prevent accidental high charges.
    #
    # You can also set up a billing alarm to alert you if your charges are
    # higher than expected. For more information, see [Creating a Billing
    # Alarm to Monitor Your Estimated Amazon Web Services
    # Charges](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/monitor_estimated_charges_with_cloudwatch.html).
    member dimensions : ::Hash(::String, ::String), "dimensions"

    # The unit to assign to the metric. If you omit this, the unit is set as
    # `None`.
    member unit : (AWS::CloudWatchLogs::StandardUnit | ::String), "unit", converter: AWS::CloudWatchLogs::Converters::StandardUnit

    define_shape_methods
  end

  # This object defines one key that will be moved with the
  # [moveKey](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-moveKeys)
  # processor.
  class MoveKeyEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key to move.
    member source : ::String, "source", required: true

    # **Required.**
    # The key to move to.
    member target : ::String, "target", required: true

    # Specifies whether to overwrite the value if the destination key
    # already exists. If you omit this, the default is `false`.
    member overwrite_if_exists : ::Bool, "overwriteIfExists", default: false

    define_shape_methods
  end

  # This processor moves a key from one field to another. The original key
  # is deleted.
  #
  # For more information about this processor including examples, see
  # [moveKeys](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-moveKeys)
  # in the *CloudWatch Logs User Guide*.
  class MoveKeys
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of objects, where each object contains the information about
    # one key to move.
    member entries : ::Array(AWS::CloudWatchLogs::MoveKeyEntry), "entries", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::OCSFVersion, OCSFVersion,
    {V11, "V1.1", ""},
    {V15, "V1.5", ""},
  )

  # This structure contains information about the OpenSearch Service
  # application used for this integration. An OpenSearch Service application
  # is the web application created by the integration with CloudWatch Logs.
  # It hosts the vended logs dashboards.
  class OpenSearchApplication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint of the application.
    member application_endpoint : ::String, "applicationEndpoint"

    # The Amazon Resource Name (ARN) of the application.
    member application_arn : ::String, "applicationArn"

    # The ID of the application.
    member application_id : ::String, "applicationId"

    # This structure contains information about the status of this
    # OpenSearch Service resource.
    member status : AWS::CloudWatchLogs::OpenSearchResourceStatus, "status"

    define_shape_methods
  end

  # This structure contains information about the OpenSearch Service
  # collection used for this integration. An OpenSearch Service collection
  # is a logical grouping of one or more indexes that represent an analytics
  # workload. For more information, see [Creating and managing OpenSearch
  # Service Serverless
  # collections](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-collections.html).
  class OpenSearchCollection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint of the collection.
    member collection_endpoint : ::String, "collectionEndpoint"

    # The ARN of the collection.
    member collection_arn : ::String, "collectionArn"

    # This structure contains information about the status of this
    # OpenSearch Service resource.
    member status : AWS::CloudWatchLogs::OpenSearchResourceStatus, "status"

    define_shape_methods
  end

  # This structure contains information about the OpenSearch Service data
  # access policy used for this integration. The access policy defines the
  # access controls for the collection. This data access policy was
  # automatically created as part of the integration setup. For more
  # information about OpenSearch Service data access policies, see [Data
  # access control for Amazon OpenSearch
  # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-data-access.html)
  # in the OpenSearch Service Developer Guide.
  class OpenSearchDataAccessPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the data access policy.
    member policy_name : ::String, "policyName"

    # This structure contains information about the status of this
    # OpenSearch Service resource.
    member status : AWS::CloudWatchLogs::OpenSearchResourceStatus, "status"

    define_shape_methods
  end

  # This structure contains information about the OpenSearch Service data
  # source used for this integration. This data source was created as part
  # of the integration setup. An OpenSearch Service data source defines the
  # source and destination for OpenSearch Service queries. It includes the
  # role required to execute queries and write to collections.
  #
  # For more information about OpenSearch Service data sources , see
  # [Creating OpenSearch Service data source integrations with Amazon
  # S3.](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/direct-query-s3-creating.html)
  class OpenSearchDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the OpenSearch Service data source.
    member data_source_name : ::String, "dataSourceName"

    # This structure contains information about the status of this
    # OpenSearch Service resource.
    member status : AWS::CloudWatchLogs::OpenSearchResourceStatus, "status"

    define_shape_methods
  end

  # This structure contains information about the OpenSearch Service
  # encryption policy used for this integration. The encryption policy was
  # created automatically when you created the integration. For more
  # information, see [Encryption
  # policies](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-encryption.html#serverless-encryption-policies)
  # in the OpenSearch Service Developer Guide.
  class OpenSearchEncryptionPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the encryption policy.
    member policy_name : ::String, "policyName"

    # This structure contains information about the status of this
    # OpenSearch Service resource.
    member status : AWS::CloudWatchLogs::OpenSearchResourceStatus, "status"

    define_shape_methods
  end

  # This structure contains complete information about one CloudWatch Logs
  # integration. This structure is returned by a
  # [GetIntegration](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_GetIntegration.html)
  # operation.
  class OpenSearchIntegrationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This structure contains information about the OpenSearch Service data
    # source used for this integration. This data source was created as part
    # of the integration setup. An OpenSearch Service data source defines
    # the source and destination for OpenSearch Service queries. It includes
    # the role required to execute queries and write to collections.
    #
    # For more information about OpenSearch Service data sources , see
    # [Creating OpenSearch Service data source integrations with Amazon
    # S3.](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/direct-query-s3-creating.html)
    member data_source : AWS::CloudWatchLogs::OpenSearchDataSource, "dataSource"

    # This structure contains information about the OpenSearch Service
    # application used for this integration. An OpenSearch Service
    # application is the web application that was created by the integration
    # with CloudWatch Logs. It hosts the vended logs dashboards.
    member application : AWS::CloudWatchLogs::OpenSearchApplication, "application"

    # This structure contains information about the OpenSearch Service
    # collection used for this integration. This collection was created as
    # part of the integration setup. An OpenSearch Service collection is a
    # logical grouping of one or more indexes that represent an analytics
    # workload. For more information, see [Creating and managing OpenSearch
    # Service Serverless
    # collections](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-collections.html).
    member collection : AWS::CloudWatchLogs::OpenSearchCollection, "collection"

    # This structure contains information about the OpenSearch Service
    # workspace used for this integration. An OpenSearch Service workspace
    # is the collection of dashboards along with other OpenSearch Service
    # tools. This workspace was created automatically as part of the
    # integration setup. For more information, see [Centralized OpenSearch
    # user interface (Dashboards) with OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/application.html).
    member workspace : AWS::CloudWatchLogs::OpenSearchWorkspace, "workspace"

    # This structure contains information about the OpenSearch Service
    # encryption policy used for this integration. The encryption policy was
    # created automatically when you created the integration. For more
    # information, see [Encryption
    # policies](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-encryption.html#serverless-encryption-policies)
    # in the OpenSearch Service Developer Guide.
    member encryption_policy : AWS::CloudWatchLogs::OpenSearchEncryptionPolicy, "encryptionPolicy"

    # This structure contains information about the OpenSearch Service
    # network policy used for this integration. The network policy assigns
    # network access settings to collections. For more information, see
    # [Network
    # policies](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-network.html#serverless-network-policies)
    # in the OpenSearch Service Developer Guide.
    member network_policy : AWS::CloudWatchLogs::OpenSearchNetworkPolicy, "networkPolicy"

    # This structure contains information about the OpenSearch Service data
    # access policy used for this integration. The access policy defines the
    # access controls for the collection. This data access policy was
    # automatically created as part of the integration setup. For more
    # information about OpenSearch Service data access policies, see [Data
    # access control for Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-data-access.html)
    # in the OpenSearch Service Developer Guide.
    member access_policy : AWS::CloudWatchLogs::OpenSearchDataAccessPolicy, "accessPolicy"

    # This structure contains information about the OpenSearch Service data
    # lifecycle policy used for this integration. The lifecycle policy
    # determines the lifespan of the data in the collection. It was
    # automatically created as part of the integration setup.
    #
    # For more information, see [Using data lifecycle policies with
    # OpenSearch Service
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-lifecycle.html)
    # in the OpenSearch Service Developer Guide.
    member lifecycle_policy : AWS::CloudWatchLogs::OpenSearchLifecyclePolicy, "lifecyclePolicy"

    define_shape_methods
  end

  # This structure contains information about the OpenSearch Service data
  # lifecycle policy used for this integration. The lifecycle policy
  # determines the lifespan of the data in the collection. It was
  # automatically created as part of the integration setup.
  #
  # For more information, see [Using data lifecycle policies with OpenSearch
  # Service
  # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-lifecycle.html)
  # in the OpenSearch Service Developer Guide.
  class OpenSearchLifecyclePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the lifecycle policy.
    member policy_name : ::String, "policyName"

    # This structure contains information about the status of this
    # OpenSearch Service resource.
    member status : AWS::CloudWatchLogs::OpenSearchResourceStatus, "status"

    define_shape_methods
  end

  # This structure contains information about the OpenSearch Service network
  # policy used for this integration. The network policy assigns network
  # access settings to collections. For more information, see [Network
  # policies](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-network.html#serverless-network-policies)
  # in the OpenSearch Service Developer Guide.
  class OpenSearchNetworkPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the network policy.
    member policy_name : ::String, "policyName"

    # This structure contains information about the status of this
    # OpenSearch Service resource.
    member status : AWS::CloudWatchLogs::OpenSearchResourceStatus, "status"

    define_shape_methods
  end

  # This structure contains configuration details about an integration
  # between CloudWatch Logs and OpenSearch Service.
  class OpenSearchResourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify the ARN of an IAM role that CloudWatch Logs will use to create
    # the integration. This role must have the permissions necessary to
    # access the OpenSearch Service collection to be able to create the
    # dashboards. For more information about the permissions needed, see
    # [Permissions that the integration
    # needs](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/OpenSearch-Dashboards-CreateRole.html)
    # in the CloudWatch Logs User Guide.
    member data_source_role_arn : ::String, "dataSourceRoleArn", required: true

    # **Required.**
    # Specify the ARNs of IAM roles and IAM users who you want to grant
    # permission to for viewing the dashboards.
    #
    # **Important:**
    #
    # In addition to specifying these users here, you must also grant them
    # the **CloudWatchOpenSearchDashboardAccess** IAM policy. For more
    # information, see [IAM policies for
    # users](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/OpenSearch-Dashboards-UserRoles.html).
    member dashboard_viewer_principals : ::Array(::String), "dashboardViewerPrincipals", required: true

    # **Required.**
    # Specify how many days that you want the data derived by OpenSearch
    # Service to be retained in the index that the dashboard refers to. This
    # also sets the maximum time period that you can choose when viewing
    # data in the dashboard. Choosing a longer time frame will incur
    # additional costs.
    member retention_days : ::Int32, "retentionDays", required: true

    # To have the vended dashboard data encrypted with KMS instead of the
    # CloudWatch Logs default encryption method, specify the ARN of the KMS
    # key that you want to use.
    member kms_key_arn : ::String, "kmsKeyArn"

    # If you want to use an existing OpenSearch Service application for your
    # integration with OpenSearch Service, specify it here. If you omit
    # this, a new application will be created.
    member application_arn : ::String, "applicationArn"

    define_shape_methods
  end

  # This structure contains information about the status of an OpenSearch
  # Service resource.
  class OpenSearchResourceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of this resource.
    member status : (AWS::CloudWatchLogs::OpenSearchResourceStatusType | ::String), "status", converter: AWS::CloudWatchLogs::Converters::OpenSearchResourceStatusType

    # A message with additional information about the status of this
    # resource.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::OpenSearchResourceStatusType, OpenSearchResourceStatusType,
    {Active, "ACTIVE", ""},
    {NotFound, "NOT_FOUND", ""},
    {Error, "ERROR", ""},
  )

  # This structure contains information about the OpenSearch Service
  # workspace used for this integration. An OpenSearch Service workspace is
  # the collection of dashboards along with other OpenSearch Service tools.
  # This workspace was created automatically as part of the integration
  # setup. For more information, see [Centralized OpenSearch user interface
  # (Dashboards) with OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/application.html).
  class OpenSearchWorkspace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of this workspace.
    member workspace_id : ::String, "workspaceId"

    # This structure contains information about the status of an OpenSearch
    # Service resource.
    member status : AWS::CloudWatchLogs::OpenSearchResourceStatus, "status"

    define_shape_methods
  end

  struct OperationAbortedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Multiple concurrent requests to update the same resource were in
  # conflict.
  class OperationAbortedException < ServiceError
    json_error OperationAbortedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::OrderBy, OrderBy,
    {LogStreamName, "LogStreamName", ""},
    {LastEventTime, "LastEventTime", ""},
  )

  # The configuration for delivering log events to an HTTPS endpoint that
  # accepts OpenTelemetry Protocol (OTLP) data over HTTP. CloudWatch Logs
  # sends gzip-compressed protobuf payloads.
  #
  # Each signal that the subscription filter delivers needs a URL. Spans,
  # which are log events whose `@data_format` is `AWS-OTEL-TRACE-V1`, go to
  # `tracesEndpoint`, or to `endpoint` with `/v1/traces` appended. All other
  # log events go to `logsEndpoint`, or to `endpoint` with `/v1/logs`
  # appended. Unless `fieldSelectionCriteria` limits `@data_format`, the
  # filter delivers both signals, so specify `endpoint` or both
  # `logsEndpoint` and `tracesEndpoint`.
  #
  # Each URL must use HTTPS on port 443 or 4318, and must name a DNS host
  # that resolves only to public IP addresses. A URL can't be an IP address,
  # and can't contain user information, a query string, or a fragment. URLs
  # can't point to CloudWatch Logs or X-Ray endpoints. CloudWatch Logs
  # doesn't follow HTTP redirects.
  class OtlpDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # How CloudWatch Logs authenticates to the endpoint. The credential is
    # stored in Secrets Manager, and the subscription filter stores only the
    # ARN of the secret.
    member authentication : AWS::CloudWatchLogs::HttpAuthentication::Type, "authentication", converter: AWS::CloudWatchLogs::HttpAuthentication, required: true

    # The base HTTPS URL of the OTLP endpoint. CloudWatch Logs appends
    # `/v1/logs` for logs and `/v1/traces` for traces. If you also specify
    # `logsEndpoint` or `tracesEndpoint`, that URL is used for its signal
    # instead.
    member endpoint : ::String, "endpoint"

    # The full HTTPS URL to send logs to. CloudWatch Logs uses this URL
    # exactly as given. If you specify both `endpoint` and `logsEndpoint`,
    # logs are sent to `logsEndpoint`.
    member logs_endpoint : ::String, "logsEndpoint"

    # The full HTTPS URL to send traces to. CloudWatch Logs uses this URL
    # exactly as given. If you specify both `endpoint` and `tracesEndpoint`,
    # traces are sent to `tracesEndpoint`.
    member traces_endpoint : ::String, "tracesEndpoint"

    # The maximum uncompressed size, in bytes, of the body of one request to
    # the endpoint. Valid values are from 65,536 to 4,194,304. The default
    # is 1,048,576.
    member max_payload_size_in_bytes : ::Int32, "maxPayloadSizeInBytes"

    # Up to 20 additional HTTP headers to send with every request, for
    # example vendor-specific settings. Header names can't be standard HTTP
    # header names, can't start with `x-amz-` or `proxy-`, and can't be the
    # header that `authentication` sets. Don't use headers for credentials.
    # Use `authentication` instead.
    member headers : ::Hash(::String, ::String), "headers"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::OutputFormat, OutputFormat,
    {Json, "json", ""},
    {Plain, "plain", ""},
    {W3C, "w3c", ""},
    {Raw, "raw", ""},
    {Parquet, "parquet", ""},
  )

  # Represents a log event.
  class OutputLogEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time the event occurred, expressed as the number of milliseconds
    # after `Jan 1, 1970 00:00:00 UTC`.
    member timestamp : ::Int64, "timestamp"

    # The data contained in the log event.
    member message : ::String, "message"

    # The time the event was ingested, expressed as the number of
    # milliseconds after `Jan 1, 1970 00:00:00 UTC`.
    member ingestion_time : ::Int64, "ingestionTime"

    define_shape_methods
  end

  # This processor parses CloudFront vended logs, extract fields, and
  # convert them into JSON format. Encoded field values are decoded. Values
  # that are integers and doubles are treated as such. For more information
  # about this processor including examples, see
  # [parseCloudfront](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-BuiltIn.html#CloudWatch-Logs-Transformation-parseCloudFront)
  #
  # For more information about CloudFront log format, see [Configure and use
  # standard logs (access
  # logs)](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/AccessLogs.html).
  #
  # If you use this processor, it must be the first processor in your
  # transformer.
  class ParseCloudfront
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Omit this parameter and the whole log message will be processed by
    # this processor. No other value than `@message` is allowed for
    # `source`.
    member source : ::String, "source"

    define_shape_methods
  end

  # This processor parses log events that are in JSON format. It can extract
  # JSON key-value pairs and place them under a destination that you
  # specify.
  #
  # Additionally, because you must have at least one parse-type processor in
  # a transformer, you can use `ParseJSON` as that processor for JSON-format
  # logs, so that you can also apply other processors, such as mutate
  # processors, to these logs.
  #
  # For more information about this processor including examples, see
  # [parseJSON](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-Configurable.html#CloudWatch-Logs-Transformation-parseJSON)
  # in the *CloudWatch Logs User Guide*.
  class ParseJSON
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Path to the field in the log event that will be parsed. Use dot
    # notation to access child fields. For example, `store.book`
    member source : ::String, "source"

    # The location to put the parsed key value pair into. If you omit this
    # parameter, it is placed under the root node.
    member destination : ::String, "destination"

    define_shape_methods
  end

  # This processor parses a specified field in the original log event into
  # key-value pairs.
  #
  # For more information about this processor including examples, see
  # [parseKeyValue](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-Configurable.html#CloudWatch-Logs-Transformation-parseKeyValue)
  # in the *CloudWatch Logs User Guide*.
  class ParseKeyValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Path to the field in the log event that will be parsed. Use dot
    # notation to access child fields. For example, `store.book`
    member source : ::String, "source"

    # The destination field to put the extracted key-value pairs into
    member destination : ::String, "destination"

    # The field delimiter string that is used between key-value pairs in the
    # original log events. If you omit this, the ampersand `&` character is
    # used.
    member field_delimiter : ::String, "fieldDelimiter"

    # The delimiter string to use between the key and value in each pair in
    # the transformed log event.
    #
    # If you omit this, the equal `=` character is used.
    member key_value_delimiter : ::String, "keyValueDelimiter"

    # If you want to add a prefix to all transformed keys, specify it here.
    member key_prefix : ::String, "keyPrefix"

    # A value to insert into the value field in the result, when a key-value
    # pair is not successfully split.
    member non_match_value : ::String, "nonMatchValue"

    # Specifies whether to overwrite the value if the destination key
    # already exists. If you omit this, the default is `false`.
    member overwrite_if_exists : ::Bool, "overwriteIfExists", default: false

    define_shape_methods
  end

  # Use this processor to parse RDS for PostgreSQL vended logs, extract
  # fields, and and convert them into a JSON format. This processor always
  # processes the entire log event message. For more information about this
  # processor including examples, see
  # [parsePostGres](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-BuiltIn.html#CloudWatch-Logs-Transformation-parsePostGres).
  #
  # For more information about RDS for PostgreSQL log format, see [RDS for
  # PostgreSQL database log filesTCP flag
  # sequence](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.Concepts.PostgreSQL.html#USER_LogAccess.Concepts.PostgreSQL.Log_Format.log-line-prefix).
  #
  # **Important:**
  #
  # If you use this processor, it must be the first processor in your
  # transformer.
  class ParsePostgres
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Omit this parameter and the whole log message will be processed by
    # this processor. No other value than `@message` is allowed for
    # `source`.
    member source : ::String, "source"

    define_shape_methods
  end

  # Use this processor to parse Route 53 vended logs, extract fields, and
  # and convert them into a JSON format. This processor always processes the
  # entire log event message. For more information about this processor
  # including examples, see
  # [parseRoute53](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-BuiltIn.html#CloudWatch-Logs-Transformation-parseRoute53).
  #
  # **Important:**
  #
  # If you use this processor, it must be the first processor in your
  # transformer.
  class ParseRoute53
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Omit this parameter and the whole log message will be processed by
    # this processor. No other value than `@message` is allowed for
    # `source`.
    member source : ::String, "source"

    define_shape_methods
  end

  # This processor converts logs into [Open Cybersecurity Schema Framework
  # (OCSF)](https://ocsf.io) events.
  #
  # For more information about this processor including examples, see
  # [parseToOCSF](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-parseToOCSF.html)
  # in the *CloudWatch Logs User Guide*.
  class ParseToOCSF
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify the service or process that produces the log events that will
    # be converted with this processor.
    member event_source : (AWS::CloudWatchLogs::EventSource | ::String), "eventSource", converter: AWS::CloudWatchLogs::Converters::EventSource, required: true

    # **Required.**
    # Specify which version of the OCSF schema to use for the transformed
    # log events.
    member ocsf_version : (AWS::CloudWatchLogs::OCSFVersion | ::String), "ocsfVersion", converter: AWS::CloudWatchLogs::Converters::OCSFVersion, required: true

    # The path to the field in the log event that you want to parse. If you
    # omit this value, the whole log message is parsed.
    member source : ::String, "source"

    # The version of the OCSF mapping to use for parsing log data.
    member mapping_version : ::String, "mappingVersion"

    define_shape_methods
  end

  # Use this processor to parse Amazon VPC vended logs, extract fields, and
  # and convert them into a JSON format. This processor always processes the
  # entire log event message.
  #
  # This processor doesn't support custom log formats, such as NAT gateway
  # logs. For more information about custom log formats in Amazon VPC, see
  # [parseVPC](https://docs.aws.amazon.com/vpc/latest/userguide/flow-logs-records-examples.html#flow-log-example-tcp-flag)
  # For more information about this processor including examples, see
  # [parseVPC](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-BuiltIn.html#CloudWatch-Logs-Transformation-parseVPC).
  #
  # **Important:**
  #
  # If you use this processor, it must be the first processor in your
  # transformer.
  class ParseVPC
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Omit this parameter and the whole log message will be processed by
    # this processor. No other value than `@message` is allowed for
    # `source`.
    member source : ::String, "source"

    define_shape_methods
  end

  # Use this processor to parse WAF vended logs, extract fields, and and
  # convert them into a JSON format. This processor always processes the
  # entire log event message. For more information about this processor
  # including examples, see
  # [parseWAF](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-BuiltIn.html#CloudWatch-Logs-Transformation-parseWAF).
  #
  # For more information about WAF log format, see [Log examples for web ACL
  # traffic](https://docs.aws.amazon.com/waf/latest/developerguide/logging-examples.html).
  #
  # **Important:**
  #
  # If you use this processor, it must be the first processor in your
  # transformer.
  class ParseWAF
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Omit this parameter and the whole log message will be processed by
    # this processor. No other value than `@message` is allowed for
    # `source`.
    member source : ::String, "source"

    define_shape_methods
  end

  # A structure that contains information about one pattern token related to
  # an anomaly.
  #
  # For more information about patterns and tokens, see
  # [CreateLogAnomalyDetector](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_CreateLogAnomalyDetector.html).
  class PatternToken
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # For a dynamic token, this indicates where in the pattern that this
    # token appears, related to other dynamic tokens. The dynamic token that
    # appears first has a value of `1`, the one that appears second is `2`,
    # and so on.
    member dynamic_token_position : ::Int32, "dynamicTokenPosition", default: 0

    # Specifies whether this is a dynamic token.
    member is_dynamic : ::Bool, "isDynamic"

    # The string represented by this token. If this is a dynamic token, the
    # value will be
    member token_string : ::String, "tokenString"

    # Contains the values found for a dynamic token, and the number of times
    # each value was found.
    member enumerations : ::Hash(::String, ::Int64), "enumerations"

    # A name that CloudWatch Logs assigned to this dynamic token to make the
    # pattern more readable. The string part of the `inferredTokenName`
    # gives you a clearer idea of the content of this token. The number part
    # of the `inferredTokenName` shows where in the pattern this token
    # appears, compared to other dynamic tokens. CloudWatch Logs assigns the
    # string part of the name based on analyzing the content of the log
    # events that contain it.
    #
    # For example, an inferred token name of `IPAddress-3` means that the
    # token represents an IP address, and this token is the third dynamic
    # token in the pattern.
    member inferred_token_name : ::String, "inferredTokenName"

    define_shape_methods
  end

  # A structure that contains information about one delivery destination
  # policy.
  class Policy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The contents of the delivery destination policy.
    member delivery_destination_policy : ::String, "deliveryDestinationPolicy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::PolicyScope, PolicyScope,
    {Account, "ACCOUNT", ""},
    {Resource, "RESOURCE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::PolicyType, PolicyType,
    {DataProtectionPolicy, "DATA_PROTECTION_POLICY", ""},
    {SubscriptionFilterPolicy, "SUBSCRIPTION_FILTER_POLICY", ""},
    {FieldIndexPolicy, "FIELD_INDEX_POLICY", ""},
    {TransformerPolicy, "TRANSFORMER_POLICY", ""},
    {MetricExtractionPolicy, "METRIC_EXTRACTION_POLICY", ""},
    {RetentionPolicy, "RETENTION_POLICY", ""},
  )

  # This structure contains the information about one processor in a log
  # transformer.
  class Processor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Use this parameter to include the
    # [addKeys](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-addKeys)
    # processor in your transformer.
    member add_keys : AWS::CloudWatchLogs::AddKeys, "addKeys"

    # Use this parameter to include the
    # [copyValue](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-copyValue)
    # processor in your transformer.
    member copy_value : AWS::CloudWatchLogs::CopyValue, "copyValue"

    # Use this parameter to include the
    # [CSV](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-Configurable.html#CloudWatch-Logs-Transformation-csv)
    # processor in your transformer.
    member csv : AWS::CloudWatchLogs::CSV, "csv"

    # Use this parameter to include the
    # [datetimeConverter](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-Datatype.html#CloudWatch-Logs-Transformation-datetimeConverter)
    # processor in your transformer.
    member date_time_converter : AWS::CloudWatchLogs::DateTimeConverter, "dateTimeConverter"

    # Use this parameter to include the
    # [deleteKeys](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-deleteKeys)
    # processor in your transformer.
    member delete_keys : AWS::CloudWatchLogs::DeleteKeys, "deleteKeys"

    # Use this parameter to include the
    # [grok](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-Configurable.html#CloudWatch-Logs-Transformation-Grok)
    # processor in your transformer.
    member grok : AWS::CloudWatchLogs::Grok, "grok"

    # Use this parameter to include the
    # [listToMap](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-listToMap)
    # processor in your transformer.
    member list_to_map : AWS::CloudWatchLogs::ListToMap, "listToMap"

    # Use this parameter to include the
    # [lowerCaseString](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-StringMutate.html#CloudWatch-Logs-Transformation-lowerCaseString)
    # processor in your transformer.
    member lower_case_string : AWS::CloudWatchLogs::LowerCaseString, "lowerCaseString"

    # Use this parameter to include the
    # [moveKeys](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-moveKeys)
    # processor in your transformer.
    member move_keys : AWS::CloudWatchLogs::MoveKeys, "moveKeys"

    # Use this parameter to include the
    # [parseCloudfront](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-BuiltIn.html#CloudWatch-Logs-Transformation-parseCloudFront)
    # processor in your transformer.
    #
    # If you use this processor, it must be the first processor in your
    # transformer.
    member parse_cloudfront : AWS::CloudWatchLogs::ParseCloudfront, "parseCloudfront"

    # Use this parameter to include the
    # [parseJSON](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-Configurable.html#CloudWatch-Logs-Transformation-parseJSON)
    # processor in your transformer.
    member parse_json : AWS::CloudWatchLogs::ParseJSON, "parseJSON"

    # Use this parameter to include the
    # [parseKeyValue](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-Configurable.html#CloudWatch-Logs-Transformation-parseKeyValue)
    # processor in your transformer.
    member parse_key_value : AWS::CloudWatchLogs::ParseKeyValue, "parseKeyValue"

    # Use this parameter to include the
    # [parseRoute53](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-BuiltIn.html#CloudWatch-Logs-Transformation-parseRoute53)
    # processor in your transformer.
    #
    # If you use this processor, it must be the first processor in your
    # transformer.
    member parse_route53 : AWS::CloudWatchLogs::ParseRoute53, "parseRoute53"

    # Use this parameter to convert logs into Open Cybersecurity Schema
    # (OCSF) format.
    member parse_to_ocsf : AWS::CloudWatchLogs::ParseToOCSF, "parseToOCSF"

    # Use this parameter to include the
    # [parsePostGres](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-BuiltIn.html#CloudWatch-Logs-Transformation-parsePostGres)
    # processor in your transformer.
    #
    # If you use this processor, it must be the first processor in your
    # transformer.
    member parse_postgres : AWS::CloudWatchLogs::ParsePostgres, "parsePostgres"

    # Use this parameter to include the
    # [parseVPC](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-BuiltIn.html#CloudWatch-Logs-Transformation-parseVPC)
    # processor in your transformer.
    #
    # If you use this processor, it must be the first processor in your
    # transformer.
    member parse_vpc : AWS::CloudWatchLogs::ParseVPC, "parseVPC"

    # Use this parameter to include the
    # [parseWAF](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-BuiltIn.html#CloudWatch-Logs-Transformation-parseWAF)
    # processor in your transformer.
    #
    # If you use this processor, it must be the first processor in your
    # transformer.
    member parse_waf : AWS::CloudWatchLogs::ParseWAF, "parseWAF"

    # Use this parameter to include the
    # [renameKeys](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-renameKeys)
    # processor in your transformer.
    member rename_keys : AWS::CloudWatchLogs::RenameKeys, "renameKeys"

    # Use this parameter to include the
    # [splitString](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-StringMutate.html#CloudWatch-Logs-Transformation-splitString)
    # processor in your transformer.
    member split_string : AWS::CloudWatchLogs::SplitString, "splitString"

    # Use this parameter to include the
    # [substituteString](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-StringMutate.html#CloudWatch-Logs-Transformation-substituteString)
    # processor in your transformer.
    member substitute_string : AWS::CloudWatchLogs::SubstituteString, "substituteString"

    # Use this parameter to include the
    # [trimString](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-StringMutate.html#CloudWatch-Logs-Transformation-trimString)
    # processor in your transformer.
    member trim_string : AWS::CloudWatchLogs::TrimString, "trimString"

    # Use this parameter to include the
    # [typeConverter](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-Datatype.html#CloudWatch-Logs-Transformation-typeConverter)
    # processor in your transformer.
    member type_converter : AWS::CloudWatchLogs::TypeConverter, "typeConverter"

    # Use this parameter to include the
    # [upperCaseString](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-StringMutate.html#CloudWatch-Logs-Transformation-upperCaseString)
    # processor in your transformer.
    member upper_case_string : AWS::CloudWatchLogs::UpperCaseString, "upperCaseString"

    define_shape_methods
  end

  class PutAccountPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the policy. This must be unique within the account and
    # cannot start with `aws/`.
    member policy_name : ::String, "policyName", required: true

    # **Required.**
    # Specify the policy, in JSON.
    #
    # **Data protection policy**
    #
    # A data protection policy must include two JSON blocks:
    #
    # - The first block must include both a `DataIdentifer` array and an
    #   `Operation` property with an `Audit` action. The `DataIdentifer`
    #   array lists the types of sensitive data that you want to mask. For
    #   more information about the available options, see [Types of data
    #   that you can
    #   mask](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/mask-sensitive-log-data-types.html).
    #   The `Operation` property with an `Audit` action is required to find
    #   the sensitive data terms. This `Audit` action must contain a
    #   `FindingsDestination` object. You can optionally use that
    #   `FindingsDestination` object to list one or more destinations to
    #   send audit findings to. If you specify destinations such as log
    #   groups, Firehose streams, and S3 buckets, they must already exist.
    # - The second block must include both a `DataIdentifer` array and an
    #   `Operation` property with an `Deidentify` action. The
    #   `DataIdentifer` array must exactly match the `DataIdentifer` array
    #   in the first block of the policy. The `Operation` property with the
    #   `Deidentify` action is what actually masks the data, and it must
    #   contain the `"MaskConfig": {}` object. The `"MaskConfig": {}` object
    #   must be empty.
    #
    # For an example data protection policy, see the **Examples** section on
    # this page.
    #
    # **Important:**
    #
    # The contents of the two `DataIdentifer` arrays must match exactly.
    #
    # In addition to the two JSON blocks, the `policyDocument` can also
    # include `Name`, `Description`, and `Version` fields. The `Name` is
    # different than the operation's `policyName` parameter, and is used as
    # a dimension when CloudWatch Logs reports audit findings metrics to
    # CloudWatch.
    #
    # The JSON specified in `policyDocument` can be up to 30,720 characters
    # long.
    #
    # **Subscription filter policy**
    #
    # A subscription filter policy can include the following attributes in a
    # JSON block:
    #
    # - **DestinationArn** The ARN of the destination to deliver log events
    #   to. Specify either `DestinationArn` or `OtlpDestination`, not both.
    #   Supported destinations are: An Kinesis Data Streams data stream in
    #   the same account as the subscription policy, for same-account
    #   delivery.
    # - An Firehose data stream in the same account as the subscription
    #   policy, for same-account delivery.
    # - A Lambda function in the same account as the subscription policy,
    #   for same-account delivery.
    # - A logical destination in a different account created with
    #   [PutDestination](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutDestination.html),
    #   for cross-account delivery. Kinesis Data Streams and Firehose are
    #   supported as logical destinations.
    #
    # **RoleArn** The ARN of an IAM role that grants CloudWatch Logs
    # permissions to deliver ingested log events to the destination stream.
    # You don't need to provide the ARN when you are working with a logical
    # destination for cross-account delivery. Don't specify `RoleArn` with
    # `OtlpDestination`.
    #
    # **OtlpDestination** The OTLP endpoint to deliver log events to,
    # instead of `DestinationArn`. It takes the same fields as
    # [OtlpDestinationConfiguration](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_OtlpDestinationConfiguration.html),
    # with names that start with an uppercase letter:
    #
    # - `Endpoint`, `LogsEndpoint`, and `TracesEndpoint`.
    # - `MaxPayloadSizeInBytes`.
    # - `Headers`. The keys are header names, which you specify as you want
    #   them sent.
    # - `Authentication`, with exactly one of `ApiKey` (with `HeaderName`
    #   and `SecretArn`), `BearerToken` (with `SecretArn`), or `HttpBasic`
    #   (with `Username` and `SecretArn`).
    #
    # The same rules apply as for `otlpDestination` in
    # [PutSubscriptionFilter](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutSubscriptionFilter.html).
    # The secret and its key must allow CloudWatch Logs to read them, as
    # described in
    # [HttpAuthentication](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_HttpAuthentication.html).
    # Before it creates the policy, CloudWatch Logs validates the
    # configuration, checks that both you and CloudWatch Logs can read the
    # secret, and sends a test request to each endpoint. The policy is
    # created only if all checks succeed.
    #
    # **FilterPattern** A filter pattern for subscribing to a filtered
    # stream of log events.
    #
    # **Distribution** The method used to distribute log data to the
    # destination. By default, log data is grouped by log stream, but the
    # grouping can be set to `Random` for a more even distribution. This
    # property is only applicable when the destination is an Kinesis Data
    # Streams data stream.
    #
    # **FieldSelectionCriteria** To send only some signals to an OTLP
    # endpoint, test `@data_format` in this field. For example,
    # `@data_format = "AWS-OTEL-TRACE-V1"` sends only spans. If you specify
    # only a `LogsEndpoint` or only a `TracesEndpoint`, this field is
    # required and must exclude the signal that has no endpoint.
    # `EmitSystemFields` can't be used with `OtlpDestination`.
    #
    # **Transformer policy**
    #
    # A transformer policy must include one JSON block with the array of
    # processors and their configurations. For more information about
    # available processors, see [Processors that you can
    # use](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation.html).
    #
    # **Field index policy**
    #
    # A field index filter policy can include the following attribute in a
    # JSON block:
    #
    # - **Fields** The array of field indexes to create.
    # - **FieldsV2** The object of field indexes to create along with it's
    #   type.
    #
    # It must contain at least one field index.
    #
    # The following is an example of an index policy document that creates
    # indexes with different types.
    #
    # `"policyDocument": "{ \"Fields\": [ \"TransactionId\" ], \"FieldsV2\":
    # {\"RequestId\": {\"type\": \"FIELD_INDEX\"}, \"APIName\": {\"type\":
    # \"FACET\"}, \"StatusCode\": {\"type\": \"FACET\"}}}"`
    #
    # You can use `FieldsV2` to specify the type for each field. Supported
    # types are `FIELD_INDEX` and `FACET`. Field names within `Fields` and
    # `FieldsV2` must be mutually exclusive.
    #
    # **Retention policy**
    #
    # A retention policy must include the following attributes in a JSON
    # block:
    #
    # retentionInDays
    #
    # The number of days to retain log events. Valid values are 30, 60, 90,
    # 120, 150, 180, 365, 400, 545, 731, 1096, 1827, 2192, 2557, 2922, 3288,
    # and 3653. To retain log events indefinitely, specify the string
    # `NEVER_EXPIRE`.
    #
    # enforcementMode
    #
    # Specifies which log groups the policy applies to. Valid values are
    # `NEW_ONLY` and `RETROACTIVE`.
    #
    # `RETROACTIVE` applies the policy to every log group that matches the
    # selection criteria, including log groups that existed before you
    # created the policy.
    #
    # `NEW_ONLY` applies the policy only to log groups that are created
    # after you create the policy. Log groups that already existed when you
    # created the policy keep their own retention period.
    #
    # The following is an example of a retention policy document.
    #
    # `"policyDocument": "{\"retentionInDays\": 90, \"enforcementMode\":
    # \"RETROACTIVE\"}"`
    member policy_document : ::String, "policyDocument", required: true

    # **Required.**
    # The type of policy that you're creating or updating.
    member policy_type : (AWS::CloudWatchLogs::PolicyType | ::String), "policyType", converter: AWS::CloudWatchLogs::Converters::PolicyType, required: true

    # Currently the only valid value for this parameter is `ALL`, which
    # specifies that the data protection policy applies to all log groups in
    # the account. If you omit this parameter, the default of `ALL` is used.
    member scope : (AWS::CloudWatchLogs::Scope | ::String), "scope", converter: AWS::CloudWatchLogs::Converters::Scope

    # Use this parameter to apply the new policy to a subset of log groups
    # in the account or a data source name and type combination.
    #
    # Specifying `selectionCriteria` is valid only when you specify
    # `SUBSCRIPTION_FILTER_POLICY`, `FIELD_INDEX_POLICY`,
    # `TRANSFORMER_POLICY`, or `RETENTION_POLICY` for `policyType`.
    #
    # - If `policyType` is `SUBSCRIPTION_FILTER_POLICY`, the only supported
    #   `selectionCriteria` filter is `LogGroupName NOT IN []`
    # - If `policyType` is `TRANSFORMER_POLICY`, the only supported
    #   `selectionCriteria` filter is `LogGroupNamePrefix`
    # - If `policyType` is `FIELD_INDEX_POLICY`, the supported
    #   `selectionCriteria` filters are: `LogGroupNamePrefix`
    # - `DataSourceName` AND `DataSourceType`
    #
    # When you specify `selectionCriteria` for a field index policy you can
    # use either `LogGroupNamePrefix` by itself or `DataSourceName` and
    # `DataSourceType` together.
    #
    # If `policyType` is `RETENTION_POLICY`, the only supported
    # `selectionCriteria` filter is `LogGroupNamePrefix`. If you omit
    # `selectionCriteria`, the retention policy applies to all log groups in
    # the account.
    #
    # The `selectionCriteria` string can be up to 25KB in length. The length
    # is determined by using its UTF-8 bytes.
    #
    # Using the `selectionCriteria` parameter with
    # `SUBSCRIPTION_FILTER_POLICY` is useful to help prevent infinite loops.
    # For more information, see [Log recursion
    # prevention](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/Subscriptions-recursion-prevention.html).
    member selection_criteria : ::String, "selectionCriteria"

    # Specifies whether to preview the impact of the policy without creating
    # or updating it. If you specify `true`, CloudWatch Logs validates the
    # request, does not save the policy, and returns the estimated impact in
    # `dryRunResult` instead of `accountPolicy`. The default is `false`.
    #
    # Specifying `dryRun` is valid only when you specify `RETENTION_POLICY`
    # for `policyType`. Only one dry run can be in progress for an account
    # at a time.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  class PutAccountPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account policy that you created.
    member account_policy : AWS::CloudWatchLogs::AccountPolicy, "accountPolicy"

    # The estimated impact of the policy on log groups in the account. This
    # field is returned only when the request specifies `dryRun` as `true`.
    member dry_run_result : AWS::CloudWatchLogs::DryRunResult, "dryRunResult"

    define_shape_methods
  end

  class PutBearerTokenAuthenticationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ARN of the log group.
    #
    # Type: String
    #
    # Length Constraints: Minimum length of 1. Maximum length of 512.
    #
    # Pattern: `[\.\-_/#A-Za-z0-9]+`
    #
    # Required: Yes
    member log_group_identifier : ::String, "logGroupIdentifier", required: true

    # **Required.**
    # Whether to enable bearer token authentication.
    #
    # Type: Boolean
    #
    # Required: Yes
    member bearer_token_authentication_enabled : ::Bool, "bearerTokenAuthenticationEnabled", required: true

    define_shape_methods
  end

  class PutDataProtectionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify either the log group name or log group ARN.
    member log_group_identifier : ::String, "logGroupIdentifier", required: true

    # **Required.**
    # Specify the data protection policy, in JSON.
    #
    # This policy must include two JSON blocks:
    #
    # - The first block must include both a `DataIdentifer` array and an
    #   `Operation` property with an `Audit` action. The `DataIdentifer`
    #   array lists the types of sensitive data that you want to mask. For
    #   more information about the available options, see [Types of data
    #   that you can
    #   mask](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/mask-sensitive-log-data-types.html).
    #   The `Operation` property with an `Audit` action is required to find
    #   the sensitive data terms. This `Audit` action must contain a
    #   `FindingsDestination` object. You can optionally use that
    #   `FindingsDestination` object to list one or more destinations to
    #   send audit findings to. If you specify destinations such as log
    #   groups, Firehose streams, and S3 buckets, they must already exist.
    # - The second block must include both a `DataIdentifer` array and an
    #   `Operation` property with an `Deidentify` action. The
    #   `DataIdentifer` array must exactly match the `DataIdentifer` array
    #   in the first block of the policy. The `Operation` property with the
    #   `Deidentify` action is what actually masks the data, and it must
    #   contain the `"MaskConfig": {}` object. The `"MaskConfig": {}` object
    #   must be empty.
    #
    # For an example data protection policy, see the **Examples** section on
    # this page.
    #
    # **Important:**
    #
    # The contents of the two `DataIdentifer` arrays must match exactly.
    #
    # In addition to the two JSON blocks, the `policyDocument` can also
    # include `Name`, `Description`, and `Version` fields. The `Name` is
    # used as a dimension when CloudWatch Logs reports audit findings
    # metrics to CloudWatch.
    #
    # The JSON specified in `policyDocument` can be up to 30,720 characters.
    member policy_document : ::String, "policyDocument", required: true

    define_shape_methods
  end

  class PutDataProtectionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The log group name or ARN that you specified in your request.
    member log_group_identifier : ::String, "logGroupIdentifier"

    # The data protection policy used for this log group.
    member policy_document : ::String, "policyDocument"

    # The date and time that this policy was most recently updated.
    member last_updated_time : ::Int64, "lastUpdatedTime"

    define_shape_methods
  end

  class PutDeliveryDestinationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the delivery destination to assign this policy to.
    member delivery_destination_name : ::String, "deliveryDestinationName", required: true

    # **Required.**
    # The contents of the policy.
    member delivery_destination_policy : ::String, "deliveryDestinationPolicy", required: true

    define_shape_methods
  end

  class PutDeliveryDestinationPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The contents of the policy that you just created.
    member policy : AWS::CloudWatchLogs::Policy, "policy"

    define_shape_methods
  end

  class PutDeliveryDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for this delivery destination. This name must be unique for all
    # delivery destinations in your account.
    member name : ::String, "name", required: true

    # The format for the logs that this delivery destination will receive.
    member output_format : (AWS::CloudWatchLogs::OutputFormat | ::String), "outputFormat", converter: AWS::CloudWatchLogs::Converters::OutputFormat

    # A structure that contains the ARN of the Amazon Web Services resource
    # that will receive the logs.
    #
    # **Note:**
    #
    # `deliveryDestinationConfiguration` is required for CloudWatch Logs,
    # Amazon S3, Firehose log delivery destinations and not required for
    # X-Ray trace delivery destinations. `deliveryDestinationType` is needed
    # for X-Ray trace delivery destinations but not required for other logs
    # delivery destinations.
    member delivery_destination_configuration : AWS::CloudWatchLogs::DeliveryDestinationConfiguration, "deliveryDestinationConfiguration"

    # The type of delivery destination. This parameter specifies the target
    # service where log data will be delivered. Valid values include:
    #
    # - `S3` - Amazon S3 for long-term storage and analytics
    # - `CWL` - CloudWatch Logs for centralized log management
    # - `FH` - Amazon Kinesis Data Firehose for real-time data streaming
    # - `XRAY` - Amazon Web Services X-Ray for distributed tracing and
    #   application monitoring
    #
    # The delivery destination type determines the format and configuration
    # options available for log delivery.
    member delivery_destination_type : (AWS::CloudWatchLogs::DeliveryDestinationType | ::String), "deliveryDestinationType", converter: AWS::CloudWatchLogs::Converters::DeliveryDestinationType

    # The ARN of an IAM role in your account that CloudWatch Logs assumes to
    # deliver to this delivery destination. The trust policy of the role
    # must allow CloudWatch Logs to assume it. This parameter is supported
    # only for X-Ray trace delivery destinations.
    member role_arn : ::String, "roleArn"

    # An optional list of key-value pairs to associate with the resource.
    #
    # For more information about tagging, see [Tagging Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class PutDeliveryDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure containing information about the delivery destination that
    # you just created or updated.
    member delivery_destination : AWS::CloudWatchLogs::DeliveryDestination, "deliveryDestination"

    define_shape_methods
  end

  class PutDeliverySourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for this delivery source. This name must be unique for all
    # delivery sources in your account.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the Amazon Web Services resource that is generating and
    # sending logs. For example,
    # `arn:aws:workmail:us-east-1:123456789012:organization/m-1234EXAMPLEabcd1234abcd1234abcd1234`
    #
    # For the `SECURITY_FINDING_LOGS` logType, use a wildcard ARN for the
    # hub resource. For Amazon Web Services Security Hub CSPM, use
    # `arn:aws:securityhub:us-east-1:111122223333:hub/*` and for Amazon Web
    # Services Security Hub, use
    # `arn:aws:securityhub:us-east-1:111122223333:hubv2/*`
    #
    # For the `INSIGHTS_QUERY_LOGS` log type, use a wildcard log group ARN,
    # such as `arn:aws:logs:us-east-1:111122223333:log-group:*`. Amazon Web
    # Services does not support a specific log group ARN for this log type.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # Defines the type of log that the source is sending.
    #
    # - For Amazon Web Services Amplify, the valid values are `ACCESS_LOGS`
    #   and `WAF_LOGS`.
    # - For Application Load Balancer, the valid values are
    #   `ALB_ACCESS_LOGS`, `ALB_CONNECTION_LOGS`, and
    #   `ALB_HEALTH_CHECK_LOGS`.
    # - For Amazon Bedrock AgentCore Gateway, the valid values are
    #   `APPLICATION_LOGS` and `TRACES`.
    # - For Amazon Bedrock AgentCore Identity, the valid values are
    #   `APPLICATION_LOGS` and `TRACES`.
    # - For Amazon Bedrock AgentCore Memory, the valid values are
    #   `APPLICATION_LOGS` and `TRACES`.
    # - For Amazon Bedrock AgentCore Payments, the valid values are
    #   `APPLICATION_LOGS` and `TRACES`.
    # - For Amazon Bedrock AgentCore Runtime, the valid values are
    #   `APPLICATION_LOGS`, `USAGE_LOGS`, and `TRACES`.
    # - For Amazon Bedrock AgentCore Tools, the valid values are
    #   `APPLICATION_LOGS`, `USAGE_LOGS`, and `TRACES`.
    # - For Amazon Bedrock Agents, the valid values are `APPLICATION_LOGS`
    #   and `EVENT_LOGS`.
    # - For Amazon Bedrock Knowledge Bases, the valid values are
    #   `APPLICATION_LOGS` and `TRACES`.
    # - For Claude Managed Agents for Amazon Bedrock, the valid value is
    #   `TRACES`.
    # - For CloudFront, the valid value is `ACCESS_LOGS`.
    # - For query execution logs from CloudWatch Logs Insights, the valid
    #   value is `INSIGHTS_QUERY_LOGS`.
    # - For Amazon CodeWhisperer, the valid value is `EVENT_LOGS`.
    # - For Config, the valid value is `AWS_CONFIG_CONFIGURATION_ITEM_LOGS`.
    # - For DevOps Agent, the valid value is `APPLICATION_LOGS`.
    # - For Amazon EKS Auto Mode, the valid values are
    #   `AUTO_MODE_BLOCK_STORAGE_LOGS`, `AUTO_MODE_COMPUTE_LOGS`,
    #   `AUTO_MODE_IPAM_LOGS`, and `AUTO_MODE_LOAD_BALANCING_LOGS`.
    # - For Amazon EKS Capability Logs, the valid values are
    #   `EKS_CAPABILITY_ACK_LOGS`, `EKS_CAPABILITY_ARGOCD_APPLICATION_LOGS`,
    #   `EKS_CAPABILITY_ARGOCD_APPLICATIONSET_LOGS`,
    #   `EKS_CAPABILITY_ARGOCD_COMMITSERVER_LOGS`,
    #   `EKS_CAPABILITY_ARGOCD_REPOSERVER_LOGS`,
    #   `EKS_CAPABILITY_ARGOCD_SERVER_LOGS`, and `EKS_CAPABILITY_KRO_LOGS`.
    # - For Amazon Web Services Elemental Inference, the valid value is
    #   `APPLICATION_LOGS`.
    # - For Elemental MediaPackage, the valid values are
    #   `EGRESS_ACCESS_LOGS` and `INGRESS_ACCESS_LOGS`.
    # - For Elemental MediaTailor, the valid values are
    #   `AD_DECISION_SERVER_LOGS`, `MANIFEST_SERVICE_LOGS`, and
    #   `TRANSCODE_LOGS`.
    # - For Amazon ECS, the valid value is `ACTION_LOGS`.
    # - For Entity Resolution, the valid value is `WORKFLOW_LOGS`.
    # - For Amazon EventBridge Event Bus (Custom), the valid values are
    #   `INFO_LOGS` and `ERROR_LOGS`.
    # - For Amazon GameLift Servers, the valid value is
    #   `QUEUE_PLACEMENT_LOGS`.
    # - For IAM Identity Center, the valid value is `ERROR_LOGS`.
    # - For Network Firewall Proxy, the valid values are `ALERT_LOGS`,
    #   `ALLOW_LOGS`, and `DENY_LOGS`.
    # - For Network Load Balancer, the valid value is `NLB_ACCESS_LOGS`.
    # - For PCS, the valid values are `PCS_SCHEDULER_LOGS`,
    #   `PCS_JOBCOMP_LOGS`, `PCS_SCHEDULER_AUDIT_LOGS`, and
    #   `PCS_SCALING_LOGS`.
    # - For Amazon Q, the valid values are `EVENT_LOGS` and `SYNC_JOB_LOGS`.
    # - For Amazon Q in Connect AI agents, the valid value is `EVENT_LOGS`.
    # - For Quick, the valid values are `AGENT_HOURS_LOGS`,
    #   `AGENT_METADATA_LOGS`, `APPS_LOGS`, `CHAT_LOGS`, `DLP_LOGS`,
    #   `FEEDBACK_LOGS`, `INDEX_USAGE_LOGS`, and `KB_FILE_SYNC_LOGS`.
    # - For Route 53 Global Resolver, the valid value is
    #   `GLOBAL_RESOLVER_LOGS`.
    # - For Amazon Web Services RTB Fabric, the valid value is
    #   `APPLICATION_LOGS`.
    # - For Amazon S3, the valid value is `S3_SERVER_ACCESS_LOGS`.
    # - For Amazon Web Services Security Hub, the valid value is
    #   `SECURITY_FINDING_LOGS`.
    # - For Amazon Web Services Security Hub CSPM, the valid value is
    #   `SECURITY_FINDING_LOGS`.
    # - For Amazon SES mail manager, the valid values are `APPLICATION_LOGS`
    #   and `TRAFFIC_POLICY_DEBUG_LOGS`.
    # - For Amazon Web Services Shield Advanced, the valid value is
    #   `FLOW_LOGS`.
    # - For Amazon VPC Route Server, the valid value is `EVENT_LOGS`.
    # - For Amazon WorkMail, the valid values are `ACCESS_CONTROL_LOGS`,
    #   `AUTHENTICATION_LOGS`, `WORKMAIL_AVAILABILITY_PROVIDER_LOGS`,
    #   `WORKMAIL_MAILBOX_ACCESS_LOGS`, and
    #   `WORKMAIL_PERSONAL_ACCESS_TOKEN_LOGS`.
    # - For Amazon WorkSpaces, the valid value is `AGENTIC_WS_USAGE_LOGS`.
    member log_type : ::String, "logType", required: true

    # An optional list of key-value pairs to associate with the resource.
    #
    # For more information about tagging, see [Tagging Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    member tags : ::Hash(::String, ::String), "tags"

    # A map of key-value pairs to configure the delivery source. Both keys
    # and values must be between 1 and 255 characters in length. For
    # example, `{"samplingRate": "50"}`.
    member delivery_source_configuration : ::Hash(::String, ::String), "deliverySourceConfiguration"

    define_shape_methods
  end

  class PutDeliverySourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure containing information about the delivery source that was
    # just created or updated.
    member delivery_source : AWS::CloudWatchLogs::DeliverySource, "deliverySource"

    define_shape_methods
  end

  class PutDestinationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for an existing destination.
    member destination_name : ::String, "destinationName", required: true

    # **Required.**
    # An IAM policy document that authorizes cross-account users to deliver
    # their log events to the associated destination. This can be up to 5120
    # bytes.
    member access_policy : ::String, "accessPolicy", required: true

    # Specify true if you are updating an existing destination policy to
    # grant permission to an organization ID instead of granting permission
    # to individual Amazon Web Services accounts. Before you update a
    # destination policy this way, you must first update the subscription
    # filters in the accounts that send logs to this destination. If you do
    # not, the subscription filters might stop working. By specifying `true`
    # for `forceUpdate`, you are affirming that you have already updated the
    # subscription filters. For more information, see [Updating an existing
    # cross-account
    # subscription](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/Cross-Account-Log_Subscription-Update.html)
    #
    # If you omit this parameter, the default of `false` is used.
    member force_update : ::Bool, "forceUpdate"

    define_shape_methods
  end

  class PutDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the destination.
    member destination_name : ::String, "destinationName", required: true

    # **Required.**
    # The ARN of an Amazon Kinesis stream to which to deliver matching log
    # events.
    member target_arn : ::String, "targetArn", required: true

    # **Required.**
    # The ARN of an IAM role that grants CloudWatch Logs permissions to call
    # the Amazon Kinesis `PutRecord` operation on the destination stream.
    member role_arn : ::String, "roleArn", required: true

    # An optional list of key-value pairs to associate with the resource.
    #
    # For more information about tagging, see [Tagging Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class PutDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The destination.
    member destination : AWS::CloudWatchLogs::Destination, "destination"

    define_shape_methods
  end

  class PutIndexPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify either the log group name or log group ARN to apply this field
    # index policy to. If you specify an ARN, use the format
    # arn:aws:logs:*region*:*account-id*:log-group:*log_group_name* Don't
    # include an * at the end.
    member log_group_identifier : ::String, "logGroupIdentifier", required: true

    # **Required.**
    # The index policy document, in JSON format. The following is an example
    # of an index policy document that creates indexes with different types.
    #
    # `"policyDocument": "{"Fields": [ "TransactionId" ], "FieldsV2":
    # {"RequestId": {"type": "FIELD_INDEX"}, "APIName": {"type": "FACET"},
    # "StatusCode": {"type": "FACET"}}}"`
    #
    # You can use `FieldsV2` to specify the type for each field. Supported
    # types are `FIELD_INDEX` and `FACET`. Field names within `Fields` and
    # `FieldsV2` must be mutually exclusive.
    #
    # The policy document must include at least one field index. For more
    # information about the fields that can be included and other
    # restrictions, see [Field index syntax and
    # quotas](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatchLogs-Field-Indexing-Syntax.html).
    member policy_document : ::String, "policyDocument", required: true

    define_shape_methods
  end

  class PutIndexPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The index policy that you just created or updated.
    member index_policy : AWS::CloudWatchLogs::IndexPolicy, "indexPolicy"

    define_shape_methods
  end

  class PutIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the integration.
    member integration_name : ::String, "integrationName", required: true

    # **Required.**
    # A structure that contains configuration information for the
    # integration that you are creating.
    member resource_config : AWS::CloudWatchLogs::ResourceConfig::Type, "resourceConfig", converter: AWS::CloudWatchLogs::ResourceConfig, required: true

    # **Required.**
    # The type of integration. Currently, the only supported type is
    # `OPENSEARCH`.
    member integration_type : (AWS::CloudWatchLogs::IntegrationType | ::String), "integrationType", converter: AWS::CloudWatchLogs::Converters::IntegrationType, required: true

    define_shape_methods
  end

  class PutIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the integration that you just created.
    member integration_name : ::String, "integrationName"

    # The status of the integration that you just created.
    #
    # After you create an integration, it takes a few minutes to complete.
    # During this time, you'll see the status as `PROVISIONING`.
    member integration_status : (AWS::CloudWatchLogs::IntegrationStatus | ::String), "integrationStatus", converter: AWS::CloudWatchLogs::Converters::IntegrationStatus

    define_shape_methods
  end

  class PutLogEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    # **Required.**
    # The name of the log stream.
    member log_stream_name : ::String, "logStreamName", required: true

    # **Required.**
    # The log events.
    member log_events : ::Array(AWS::CloudWatchLogs::InputLogEvent), "logEvents", required: true

    # The sequence token obtained from the response of the previous
    # `PutLogEvents` call.
    #
    # **Important:**
    #
    # The `sequenceToken` parameter is now ignored in `PutLogEvents`
    # actions. `PutLogEvents` actions are now accepted and never return
    # `InvalidSequenceTokenException` or `DataAlreadyAcceptedException` even
    # if the sequence token is not valid.
    member sequence_token : ::String, "sequenceToken"

    # The entity associated with the log events.
    member entity : AWS::CloudWatchLogs::Entity, "entity"

    define_shape_methods
  end

  class PutLogEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The next sequence token.
    #
    # **Important:**
    #
    # This field has been deprecated.
    #
    # The sequence token is now ignored in `PutLogEvents` actions.
    # `PutLogEvents` actions are always accepted even if the sequence token
    # is not valid. You can use parallel `PutLogEvents` actions on the same
    # log stream and you do not need to wait for the response of a previous
    # `PutLogEvents` action to obtain the `nextSequenceToken` value.
    member next_sequence_token : ::String, "nextSequenceToken"

    # The rejected events.
    member rejected_log_events_info : AWS::CloudWatchLogs::RejectedLogEventsInfo, "rejectedLogEventsInfo"

    # Information about why the entity is rejected when calling
    # `PutLogEvents`. Only returned when the entity is rejected.
    #
    # **Note:**
    #
    # When the entity is rejected, the events may still be accepted.
    member rejected_entity_info : AWS::CloudWatchLogs::RejectedEntityInfo, "rejectedEntityInfo"

    define_shape_methods
  end

  class PutLogGroupDeletionProtectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ARN of the log group.
    #
    # Type: String
    #
    # Length Constraints: Minimum length of 1. Maximum length of 512.
    #
    # Pattern: `[\.\-_/#A-Za-z0-9]+`
    #
    # Required: Yes
    member log_group_identifier : ::String, "logGroupIdentifier", required: true

    # **Required.**
    # Whether to enable deletion protection.
    #
    # Type: Boolean
    #
    # Required: Yes
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled", required: true

    define_shape_methods
  end

  class PutMetricFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    # **Required.**
    # A name for the metric filter.
    member filter_name : ::String, "filterName", required: true

    # **Required.**
    # A filter pattern for extracting metric data out of ingested log
    # events.
    member filter_pattern : ::String, "filterPattern", required: true

    # **Required.**
    # A collection of information that defines how metric data gets emitted.
    member metric_transformations : ::Array(AWS::CloudWatchLogs::MetricTransformation), "metricTransformations", required: true

    # This parameter is valid only for log groups that have an active log
    # transformer. For more information about log transformers, see
    # [PutTransformer](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutTransformer.html).
    #
    # If the log group uses either a log-group level or account-level
    # transformer, and you specify `true`, the metric filter will be applied
    # on the transformed version of the log events instead of the original
    # ingested log events.
    member apply_on_transformed_logs : ::Bool, "applyOnTransformedLogs"

    # A filter expression that specifies which log events should be
    # processed by this metric filter based on system fields such as source
    # account and source region. Uses selection criteria syntax with
    # operators like `=`, `!=`, `AND`, `OR`, `IN`, `NOT IN`. Example:
    # `@aws.region = "us-east-1"` or `@aws.account IN ["123456789012",
    # "987654321098"]`. Maximum length: 2000 characters.
    member field_selection_criteria : ::String, "fieldSelectionCriteria"

    # A list of system fields to emit as additional dimensions in the
    # generated metrics. Valid values are `@aws.account` and `@aws.region`.
    # These dimensions help identify the source of centralized log data and
    # count toward the total dimension limit for metric filters.
    member emit_system_field_dimensions : ::Array(::String), "emitSystemFieldDimensions"

    define_shape_methods
  end

  class PutQueryDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify the query language to use for this query. The options are Logs
    # Insights QL, OpenSearch PPL, and OpenSearch SQL. For more information
    # about the query languages that CloudWatch Logs supports, see
    # [Supported query
    # languages](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL_AnalyzeLogData_Languages.html).
    member query_language : (AWS::CloudWatchLogs::QueryLanguage | ::String), "queryLanguage", converter: AWS::CloudWatchLogs::Converters::QueryLanguage

    # **Required.**
    # A name for the query definition. If you are saving numerous query
    # definitions, we recommend that you name them. This way, you can find
    # the ones you want by using the first part of the name as a filter in
    # the `queryDefinitionNamePrefix` parameter of
    # [DescribeQueryDefinitions](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_DescribeQueryDefinitions.html).
    member name : ::String, "name", required: true

    # If you are updating a query definition, use this parameter to specify
    # the ID of the query definition that you want to update. You can use
    # [DescribeQueryDefinitions](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_DescribeQueryDefinitions.html)
    # to retrieve the IDs of your saved query definitions.
    #
    # If you are creating a query definition, do not specify this parameter.
    # CloudWatch generates a unique ID for the new query definition and
    # include it in the response to this operation.
    member query_definition_id : ::String, "queryDefinitionId"

    # Use this parameter to include specific log groups as part of your
    # query definition. If your query uses the OpenSearch Service query
    # language, you specify the log group names inside the `querystring`
    # instead of here.
    #
    # If you are updating an existing query definition for the Logs Insights
    # QL or OpenSearch Service PPL and you omit this parameter, then the
    # updated definition will contain no log groups.
    member log_group_names : ::Array(::String), "logGroupNames"

    # **Required.**
    # The query string to use for this definition. For more information, see
    # [CloudWatch Logs Insights Query
    # Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL_QuerySyntax.html).
    member query_string : ::String, "queryString", required: true

    # Used as an idempotency token, to avoid returning an exception if the
    # service receives the same request twice because of a network error.
    member client_token : ::String, "clientToken"

    # Use this parameter to include specific query parameters as part of
    # your query definition. Query parameters are supported only for Logs
    # Insights QL queries. Query parameters allow you to use placeholder
    # variables in your query string that are substituted with values at
    # execution time. Use the `{{parameterName}}` syntax in your query
    # string to reference a parameter.
    member parameters : ::Array(AWS::CloudWatchLogs::QueryParameter), "parameters"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PutQueryDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the query definition.
    member query_definition_id : ::String, "queryDefinitionId"

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the new policy. This parameter is required.
    member policy_name : ::String, "policyName"

    # Details of the new policy, including the identity of the principal
    # that is enabled to put logs to this account. This is formatted as a
    # JSON string. This parameter is required.
    #
    # The following example creates a resource policy enabling the Route 53
    # service to put DNS query logs in to the specified log group. Replace
    # `"logArn"` with the ARN of your CloudWatch Logs resource, such as a
    # log group or log stream.
    #
    # CloudWatch Logs also supports
    # [aws:SourceArn](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_condition-keys.html#condition-keys-sourcearn)
    # and
    # [aws:SourceAccount](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_condition-keys.html#condition-keys-sourceaccount)
    # condition context keys.
    #
    # In the example resource policy, you would replace the value of
    # `SourceArn` with the resource making the call from Route 53 to
    # CloudWatch Logs. You would also replace the value of `SourceAccount`
    # with the Amazon Web Services account ID making that call.
    #
    # `{ "Version": "2012-10-17",		 	 	 "Statement": [ { "Sid":
    # "Route53LogsToCloudWatchLogs", "Effect": "Allow", "Principal": {
    # "Service": [ "route53.amazonaws.com" ] }, "Action":
    # "logs:PutLogEvents", "Resource": "logArn", "Condition": { "ArnLike": {
    # "aws:SourceArn": "myRoute53ResourceArn" }, "StringEquals": {
    # "aws:SourceAccount": "myAwsAccountId" } } } ] }`
    member policy_document : ::String, "policyDocument"

    # The ARN of the CloudWatch Logs resource to which the resource policy
    # needs to be added or attached. Currently only supports LogGroup ARN.
    member resource_arn : ::String, "resourceArn"

    # The expected revision ID of the resource policy. Required when
    # `resourceArn` is provided to prevent concurrent modifications. Use
    # `null` when creating a resource policy for the first time.
    member expected_revision_id : ::String, "expectedRevisionId"

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new policy.
    member resource_policy : AWS::CloudWatchLogs::ResourcePolicy, "resourcePolicy"

    # The revision ID of the created or updated resource policy. Only
    # returned for resource-scoped policies.
    member revision_id : ::String, "revisionId"

    define_shape_methods
  end

  class PutRetentionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    # **Required.**
    member retention_in_days : ::Int32, "retentionInDays", required: true

    define_shape_methods
  end

  class PutStorageTierPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The storage tier to set for the account. Use `INTELLIGENT_TIERING` to
    # automatically optimize storage costs by moving log data to the
    # appropriate tier based on access frequency.
    member storage_tier : (AWS::CloudWatchLogs::StorageTier | ::String), "storageTier", converter: AWS::CloudWatchLogs::Converters::StorageTier, required: true

    define_shape_methods
  end

  class PutStorageTierPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The storage tier for the account.
    member storage_tier : (AWS::CloudWatchLogs::StorageTier | ::String), "storageTier", converter: AWS::CloudWatchLogs::Converters::StorageTier

    # The time when the storage tier policy was last updated, expressed as
    # the number of milliseconds after `January 1, 1970 00:00:00 UTC`.
    member last_updated_time : ::Int64, "lastUpdatedTime"

    define_shape_methods
  end

  class PutSubscriptionFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    # **Required.**
    # A name for the subscription filter. If you are updating an existing
    # filter, you must specify the correct name in `filterName`. To find the
    # name of the filter currently associated with a log group, use
    # [DescribeSubscriptionFilters](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_DescribeSubscriptionFilters.html).
    member filter_name : ::String, "filterName", required: true

    # **Required.**
    # A filter pattern for subscribing to a filtered stream of log events.
    member filter_pattern : ::String, "filterPattern", required: true

    # The ARN of the destination to deliver matching log events to. You must
    # specify exactly one of `destinationArn` and `otlpDestination`. The
    # supported destinations for `destinationArn` are:
    #
    # - An Amazon Kinesis stream belonging to the same account as the
    #   subscription filter, for same-account delivery.
    # - A logical destination (specified using an ARN) belonging to a
    #   different account, for cross-account delivery. If you're setting up
    #   a cross-account subscription, the destination must have an IAM
    #   policy associated with it. The IAM policy must allow the sender to
    #   send logs to the destination. For more information, see
    #   [PutDestinationPolicy](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutDestinationPolicy.html).
    # - A Kinesis Data Firehose delivery stream belonging to the same
    #   account as the subscription filter, for same-account delivery.
    # - A Lambda function belonging to the same account as the subscription
    #   filter, for same-account delivery.
    member destination_arn : ::String, "destinationArn"

    # The ARN of an IAM role that grants CloudWatch Logs permissions to
    # deliver ingested log events to the destination stream. You don't need
    # to provide the ARN when you are working with a logical destination for
    # cross-account delivery. Don't specify `roleArn` with
    # `otlpDestination`.
    member role_arn : ::String, "roleArn"

    # The method used to distribute log data to the destination. By default,
    # log data is grouped by log stream, but the grouping can be set to
    # random for a more even distribution. This property is only applicable
    # when the destination is an Amazon Kinesis data stream. It is ignored
    # with `otlpDestination`.
    member distribution : (AWS::CloudWatchLogs::Distribution | ::String), "distribution", converter: AWS::CloudWatchLogs::Converters::Distribution

    # This parameter is valid only for log groups that have an active log
    # transformer. For more information about log transformers, see
    # [PutTransformer](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutTransformer.html).
    #
    # If the log group uses either a log-group level or account-level
    # transformer, and you specify `true`, the subscription filter will be
    # applied on the transformed version of the log events instead of the
    # original ingested log events.
    member apply_on_transformed_logs : ::Bool, "applyOnTransformedLogs"

    # A filter expression that specifies which log events should be
    # processed by this subscription filter based on system fields such as
    # source account and source region. Uses selection criteria syntax with
    # operators like `=`, `!=`, `AND`, `OR`, `IN`, `NOT IN`. Example:
    # `@aws.region NOT IN ["cn-north-1"]` or `@aws.account = "123456789012"
    # AND @aws.region = "us-east-1"`. Maximum length: 2000 characters.
    #
    # With `otlpDestination`, you can also select on `@data_format`. For
    # example, `@data_format = "AWS-OTEL-TRACE-V1"` delivers only spans, and
    # `@data_format != "AWS-OTEL-TRACE-V1"` delivers only log events. You
    # can't use `@data_format` with `destinationArn`.
    member field_selection_criteria : ::String, "fieldSelectionCriteria"

    # A list of system fields to include in the log events sent to the
    # subscription destination. Valid values are `@aws.account`,
    # `@aws.region`, and `@source.log`. These fields provide source
    # information for centralized log data in the forwarded payload. Don't
    # specify `emitSystemFields` with `otlpDestination`.
    member emit_system_fields : ::Array(::String), "emitSystemFields"

    # The configuration for delivering matching log events to an HTTPS
    # endpoint that accepts OpenTelemetry Protocol (OTLP) data, such as a
    # third-party observability platform. You must specify exactly one of
    # `destinationArn` and `otlpDestination`.
    #
    # When you specify `otlpDestination`, don't specify `roleArn` or
    # `emitSystemFields`. The request fails if you do. `distribution`
    # doesn't apply.
    #
    # Each time you create or update the subscription filter, CloudWatch
    # Logs validates the configuration. It checks that both you and
    # CloudWatch Logs can read the secret referenced in `authentication`. It
    # then sends a small test record to the URL of each signal that the
    # filter delivers. Each URL must respond with a 2xx status. The request
    # succeeds only if all of these checks succeed. The test record might
    # appear in your observability platform.
    member otlp_destination : AWS::CloudWatchLogs::OtlpDestinationConfiguration, "otlpDestination"

    define_shape_methods
  end

  class PutSyslogConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ARN of the log group to associate with the syslog
    # configuration.
    member log_group_identifier : ::String, "logGroupIdentifier", required: true

    # The ID of the VPC endpoint to use for syslog ingestion.
    member vpc_endpoint_id : ::String, "vpcEndpointId"

    define_shape_methods
  end

  class PutTransformerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify either the name or ARN of the log group to create the
    # transformer for.
    member log_group_identifier : ::String, "logGroupIdentifier", required: true

    # **Required.**
    # This structure contains the configuration of this log transformer. A
    # log transformer is an array of processors, where each processor
    # applies one type of transformation to the log events that are
    # ingested.
    member transformer_config : ::Array(AWS::CloudWatchLogs::Processor), "transformerConfig", required: true

    define_shape_methods
  end

  # Reserved.
  class QueryCompileError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Reserved.
    member location : AWS::CloudWatchLogs::QueryCompileErrorLocation, "location"

    # Reserved.
    member message : ::String, "message"

    define_shape_methods
  end

  # Reserved.
  class QueryCompileErrorLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Reserved.
    member start_char_offset : ::Int32, "startCharOffset"

    # Reserved.
    member end_char_offset : ::Int32, "endCharOffset"

    define_shape_methods
  end

  # This structure contains details about a saved CloudWatch Logs Insights
  # query definition.
  class QueryDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The query language used for this query. For more information about the
    # query languages that CloudWatch Logs supports, see [Supported query
    # languages](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL_AnalyzeLogData_Languages.html).
    member query_language : (AWS::CloudWatchLogs::QueryLanguage | ::String), "queryLanguage", converter: AWS::CloudWatchLogs::Converters::QueryLanguage

    # The unique ID of the query definition.
    member query_definition_id : ::String, "queryDefinitionId"

    # The name of the query definition.
    member name : ::String, "name"

    # The query string to use for this definition. For more information, see
    # [CloudWatch Logs Insights Query
    # Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL_QuerySyntax.html).
    member query_string : ::String, "queryString"

    # The date that the query definition was most recently modified.
    member last_modified : ::Int64, "lastModified"

    # If this query definition contains a list of log groups that it is
    # limited to, that list appears here.
    member log_group_names : ::Array(::String), "logGroupNames"

    # If this query definition contains a list of query parameters that
    # define placeholder variables for the query string, that list appears
    # here.
    member parameters : ::Array(AWS::CloudWatchLogs::QueryParameter), "parameters"

    define_shape_methods
  end

  # Information about one CloudWatch Logs Insights query that matches the
  # request in a `DescribeQueries` operation.
  class QueryInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The query language used for this query. For more information about the
    # query languages that CloudWatch Logs supports, see [Supported query
    # languages](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL_AnalyzeLogData_Languages.html).
    member query_language : (AWS::CloudWatchLogs::QueryLanguage | ::String), "queryLanguage", converter: AWS::CloudWatchLogs::Converters::QueryLanguage

    # The unique ID number of this query.
    member query_id : ::String, "queryId"

    # The query string used in this query.
    member query_string : ::String, "queryString"

    # The status of this query. Possible values are `Cancelled`, `Complete`,
    # `Failed`, `Running`, `Scheduled`, and `Unknown`.
    member status : (AWS::CloudWatchLogs::QueryStatus | ::String), "status", converter: AWS::CloudWatchLogs::Converters::QueryStatus

    # The date and time that this query was created.
    member create_time : ::Int64, "createTime"

    # The name of the log group scanned by this query.
    member log_group_name : ::String, "logGroupName"

    # The duration in milliseconds that the query took to execute.
    member query_duration : ::Int64, "queryDuration"

    # The total number of bytes scanned by the query. This indicates the
    # cost associated with the query.
    member bytes_scanned : ::Float64, "bytesScanned", converter: AWS::JSON::Float64Converter

    # The ARN of the user who ran the query.
    member user_identity : ::String, "userIdentity"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::QueryLanguage, QueryLanguage,
    {Cwli, "CWLI", ""},
    {Sql, "SQL", ""},
    {Ppl, "PPL", ""},
  )

  # This structure defines a query parameter for a saved CloudWatch Logs
  # Insights query definition. Query parameters are supported only for Logs
  # Insights QL queries. They are placeholder variables that you can
  # reference in a query string using the `{{parameterName}}` syntax. Each
  # parameter can include a default value and a description.
  class QueryParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the query parameter. A query parameter name must start
    # with a letter or underscore, and contain only letters, digits, and
    # underscores.
    member name : ::String, "name", required: true

    # The default value to use for this query parameter if no value is
    # supplied at execution time.
    member default_value : ::String, "defaultValue"

    # A description of the query parameter that explains its purpose or
    # expected values.
    member description : ::String, "description"

    define_shape_methods
  end

  # Contains the number of log events scanned by the query, the number of
  # log events that matched the query criteria, and the total number of
  # bytes in the log events that were scanned.
  #
  # If the query involved log groups that have field index policies, the
  # estimated number of skipped log events and the total bytes of those
  # skipped log events are included. Using field indexes to skip log events
  # in queries reduces scan volume and improves performance. For more
  # information, see [Create field indexes to improve query performance and
  # reduce scan
  # volume](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatchLogs-Field-Indexing.html).
  class QueryStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of log events that matched the query string.
    member records_matched : ::Float64, "recordsMatched", default: 0.0, converter: AWS::JSON::Float64Converter

    # The total number of log events scanned during the query.
    member records_scanned : ::Float64, "recordsScanned", default: 0.0, converter: AWS::JSON::Float64Converter

    # An estimate of the number of log events that were skipped when
    # processing this query, because the query contained an indexed field.
    # Skipping these entries lowers query costs and improves the query
    # performance time. For more information about field indexes, see
    # [PutIndexPolicy](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutIndexPolicy.html).
    member estimated_records_skipped : ::Float64, "estimatedRecordsSkipped", default: 0.0, converter: AWS::JSON::Float64Converter

    # The total number of bytes in the log events scanned during the query.
    member bytes_scanned : ::Float64, "bytesScanned", default: 0.0, converter: AWS::JSON::Float64Converter

    # An estimate of the number of bytes in the log events that were skipped
    # when processing this query, because the query contained an indexed
    # field. Skipping these entries lowers query costs and improves the
    # query performance time. For more information about field indexes, see
    # [PutIndexPolicy](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutIndexPolicy.html).
    member estimated_bytes_skipped : ::Float64, "estimatedBytesSkipped", default: 0.0, converter: AWS::JSON::Float64Converter

    # The number of log groups that were scanned by this query.
    member log_groups_scanned : ::Float64, "logGroupsScanned", default: 0.0, converter: AWS::JSON::Float64Converter

    # The number of rows in the final query result set. This value
    # represents the total number of output rows across all pages. For
    # queries that include post-aggregation filters (such as `stats count(*)
    # by field | filter count > threshold`), this value might be less than
    # `recordsMatched`. It reflects only the rows that survived all
    # operations in the query.
    member result_count : ::Float64, "resultCount", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::QueryStatus, QueryStatus,
    {Scheduled, "Scheduled", ""},
    {Running, "Running", ""},
    {Complete, "Complete", ""},
    {Failed, "Failed", ""},
    {Cancelled, "Cancelled", ""},
    {Timeout, "Timeout", ""},
    {Unknown, "Unknown", ""},
  )

  # A structure that represents a valid record field header and whether it
  # is mandatory.
  class RecordField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name to use when specifying this record field in a
    # [CreateDelivery](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_CreateDelivery.html)
    # or
    # [UpdateDeliveryConfiguration](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_UpdateDeliveryConfiguration.html)
    # operation.
    member name : ::String, "name"

    # If this is `true`, the record field must be present in the
    # `recordFields` parameter provided to a
    # [CreateDelivery](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_CreateDelivery.html)
    # or
    # [UpdateDeliveryConfiguration](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_UpdateDeliveryConfiguration.html)
    # operation.
    member mandatory : ::Bool, "mandatory"

    define_shape_methods
  end

  # If an entity is rejected when a `PutLogEvents` request was made, this
  # includes details about the reason for the rejection.
  class RejectedEntityInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of error that caused the rejection of the entity when calling
    # `PutLogEvents`.
    member error_type : (AWS::CloudWatchLogs::EntityRejectionErrorType | ::String), "errorType", converter: AWS::CloudWatchLogs::Converters::EntityRejectionErrorType, required: true

    define_shape_methods
  end

  # Represents the rejected events.
  class RejectedLogEventsInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The index of the first log event that is too new. This field is
    # inclusive.
    member too_new_log_event_start_index : ::Int32, "tooNewLogEventStartIndex"

    # The index of the last log event that is too old. This field is
    # exclusive.
    member too_old_log_event_end_index : ::Int32, "tooOldLogEventEndIndex"

    # The expired log events.
    member expired_log_event_end_index : ::Int32, "expiredLogEventEndIndex"

    define_shape_methods
  end

  # This object defines one key that will be renamed with the
  # [renameKey](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-renameKeys)
  # processor.
  class RenameKeyEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key to rename
    member key : ::String, "key", required: true

    # **Required.**
    # The string to use for the new key name
    member rename_to : ::String, "renameTo", required: true

    # Specifies whether to overwrite the existing value if the destination
    # key already exists. The default is `false`
    member overwrite_if_exists : ::Bool, "overwriteIfExists", default: false

    define_shape_methods
  end

  # Use this processor to rename keys in a log event.
  #
  # For more information about this processor including examples, see
  # [renameKeys](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-JSONMutate.html#CloudWatch-Logs-Transformation-renameKeys)
  # in the *CloudWatch Logs User Guide*.
  class RenameKeys
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of `RenameKeyEntry` objects, where each object contains the
    # information about a single key to rename.
    member entries : ::Array(AWS::CloudWatchLogs::RenameKeyEntry), "entries", required: true

    define_shape_methods
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource already exists.
  class ResourceAlreadyExistsException < ServiceError
    json_error ResourceAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  # This structure contains configuration details about an integration between
  # CloudWatch Logs and another entity.
  module ResourceConfig
    module Readers
      define_variant_readers(
        {as_open_search_resource_config, Variants::OpenSearchResourceConfig, AWS::CloudWatchLogs::OpenSearchResourceConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # This structure contains configuration details about an integration
      # between CloudWatch Logs and OpenSearch Service.
      class OpenSearchResourceConfig
        getter value : AWS::CloudWatchLogs::OpenSearchResourceConfig

        def initialize(@value : AWS::CloudWatchLogs::OpenSearchResourceConfig)
        end

        include Readers
        override_variant_reader(as_open_search_resource_config, AWS::CloudWatchLogs::OpenSearchResourceConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudWatchLogs::OpenSearchResourceConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OpenSearchResourceConfig | Unknown

    define_variant_factories(
      {open_search_resource_config, OpenSearchResourceConfig, AWS::CloudWatchLogs::OpenSearchResourceConfig},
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
                 when "openSearchResourceConfig" then Variants::OpenSearchResourceConfig.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceConfig",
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
              in Variants::OpenSearchResourceConfig then "openSearchResourceConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CloudWatchLogs::ResourceConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::CloudWatchLogs::ResourceConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CloudWatchLogs::ResourceConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CloudWatchLogs::ResourceConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CloudWatchLogs::ResourceConfig.to_json(__v, json) } }
        end
      end
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A policy enabling one or more entities to put logs to a log group in
  # this account.
  class ResourcePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource policy.
    member policy_name : ::String, "policyName"

    # The details of the policy.
    member policy_document : ::String, "policyDocument"

    # Timestamp showing when this policy was last updated, expressed as the
    # number of milliseconds after `Jan 1, 1970 00:00:00 UTC`.
    member last_updated_time : ::Int64, "lastUpdatedTime"

    # Specifies scope of the resource policy. Valid values are ACCOUNT or
    # RESOURCE.
    member policy_scope : (AWS::CloudWatchLogs::PolicyScope | ::String), "policyScope", converter: AWS::CloudWatchLogs::Converters::PolicyScope

    # The ARN of the CloudWatch Logs resource to which the resource policy
    # is attached. Only populated for resource-scoped policies.
    member resource_arn : ::String, "resourceArn"

    # The revision ID of the resource policy. Only populated for
    # resource-scoped policies.
    member revision_id : ::String, "revisionId"

    define_shape_methods
  end

  # Contains one field from one log event returned by a CloudWatch Logs
  # Insights query, along with the value of that field.
  #
  # For more information about the fields that are generated by CloudWatch
  # logs, see [Supported Logs and Discovered
  # Fields](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL_AnalyzeLogData-discoverable-fields.html).
  class ResultField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The log event field.
    member field : ::String, "field"

    # The value of this field.
    member value : ::String, "value"

    define_shape_methods
  end

  # Configuration for Amazon S3 destination where scheduled query results
  # are delivered.
  class S3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon S3 URI where query results are delivered. Must be a valid
    # S3 URI format.
    member destination_identifier : ::String, "destinationIdentifier", required: true

    # **Required.**
    # The ARN of the IAM role that grants permissions to write query results
    # to the specified Amazon S3 destination.
    member role_arn : ::String, "roleArn", required: true

    # The Amazon Web Services accountId for the bucket owning account.
    member owner_account_id : ::String, "ownerAccountId"

    # The Amazon Resource Name (ARN) of the KMS encryption key. Must belong
    # to the same Amazon Web Services Region as the destination Amazon S3
    # bucket.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  # This structure contains delivery configurations that apply only when the
  # delivery destination resource is an S3 bucket.
  class S3DeliveryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This string allows re-configuring the S3 object prefix to contain
    # either static or variable sections. The valid variables to use in the
    # suffix path vary by log type. To find the values supported for the
    # suffix path for each log type, use the
    # [DescribeConfigurationTemplates](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_DescribeConfigurationTemplates.html)
    # operation and check the `allowedSuffixPathFields` field in the
    # response. For more information about how the destination prefix,
    # suffix path, and Hive-compatible setting determine the Amazon S3
    # object key, see [Amazon S3 object key for V2
    # deliveries](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/AWS-logs-infrastructure-V2-S3.html#AWS-logs-infrastructure-V2-S3-object-key).
    member suffix_path : ::String, "suffixPath"

    # This parameter causes the S3 objects that contain delivered logs to
    # use a prefix structure that allows for integration with Apache Hive.
    member enable_hive_compatible_path : ::Bool, "enableHiveCompatiblePath"

    define_shape_methods
  end

  # Represents a data source association with an S3 Table Integration,
  # including its status and metadata.
  class S3TableIntegrationSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for this data source association.
    member identifier : ::String, "identifier"

    # The data source associated with the S3 Table Integration.
    member data_source : AWS::CloudWatchLogs::DataSource, "dataSource"

    # The current status of the data source association.
    member status : (AWS::CloudWatchLogs::S3TableIntegrationSourceStatus | ::String), "status", converter: AWS::CloudWatchLogs::Converters::S3TableIntegrationSourceStatus

    # Additional information about the status of the data source
    # association.
    member status_reason : ::String, "statusReason"

    # The timestamp when the data source association was created.
    member created_time_stamp : ::Int64, "createdTimeStamp"

    # The identifier of the parent data source for this association.
    member parent_source_identifier : ::String, "parentSourceIdentifier"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::S3TableIntegrationSourceStatus, S3TableIntegrationSourceStatus,
    {Active, "ACTIVE", ""},
    {Unhealthy, "UNHEALTHY", ""},
    {Failed, "FAILED", ""},
    {DataSourceDeleteInProgress, "DATA_SOURCE_DELETE_IN_PROGRESS", ""},
  )

  # Contains information about the S3 Tables integration configuration for a
  # configuration template.
  class S3TablesIntegration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the S3 Tables datasource.
    member datasource_name : ::String, "datasourceName"

    # The type of the S3 Tables datasource.
    member datasource_type : ::String, "datasourceType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::ScheduleType, ScheduleType,
    {CustomerManaged, "CUSTOMER_MANAGED", ""},
    {AwsManaged, "AWS_MANAGED", ""},
  )

  # Information about a destination where scheduled query results are
  # processed, including processing status and any error messages.
  class ScheduledQueryDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of destination for query results.
    member destination_type : (AWS::CloudWatchLogs::ScheduledQueryDestinationType | ::String), "destinationType", converter: AWS::CloudWatchLogs::Converters::ScheduledQueryDestinationType

    # The identifier for the destination where results are delivered.
    member destination_identifier : ::String, "destinationIdentifier"

    # The processing status of the destination delivery.
    member status : (AWS::CloudWatchLogs::ActionStatus | ::String), "status", converter: AWS::CloudWatchLogs::Converters::ActionStatus

    # The identifier of the processed result at the destination.
    member processed_identifier : ::String, "processedIdentifier"

    # Error message if destination processing failed.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::ScheduledQueryDestinationType, ScheduledQueryDestinationType,
    {S3, "S3", ""},
    {LookupTable, "LOOKUP_TABLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::ScheduledQueryState, ScheduledQueryState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Summary information about a scheduled query, including basic
  # configuration and execution status.
  class ScheduledQuerySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the scheduled query.
    member scheduled_query_arn : ::String, "scheduledQueryArn"

    # The name of the scheduled query.
    member name : ::String, "name"

    # The current state of the scheduled query.
    member state : (AWS::CloudWatchLogs::ScheduledQueryState | ::String), "state", converter: AWS::CloudWatchLogs::Converters::ScheduledQueryState

    # The schedule type of the scheduled query. Valid values are
    # `CUSTOMER_MANAGED` and `AWS_MANAGED`.
    member schedule_type : (AWS::CloudWatchLogs::ScheduleType | ::String), "scheduleType", converter: AWS::CloudWatchLogs::Converters::ScheduleType

    # The timestamp when the scheduled query was last executed.
    member last_triggered_time : ::Int64, "lastTriggeredTime"

    # The status of the most recent execution.
    member last_execution_status : (AWS::CloudWatchLogs::ExecutionStatus | ::String), "lastExecutionStatus", converter: AWS::CloudWatchLogs::Converters::ExecutionStatus

    # The cron expression that defines when the scheduled query runs.
    member schedule_expression : ::String, "scheduleExpression"

    # The timezone used for evaluating the schedule expression.
    member timezone : ::String, "timezone"

    # Configuration for where query results are delivered.
    member destination_configuration : AWS::CloudWatchLogs::DestinationConfiguration, "destinationConfiguration"

    # The timestamp when the scheduled query was created.
    member creation_time : ::Int64, "creationTime"

    # The timestamp when the scheduled query was last updated.
    member last_updated_time : ::Int64, "lastUpdatedTime"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::Scope, Scope,
    {All, "ALL", ""},
  )

  # Represents the search status of a log stream.
  class SearchedLogStream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the log stream.
    member log_stream_name : ::String, "logStreamName"

    # Indicates whether all the events in this log stream were searched.
    member searched_completely : ::Bool, "searchedCompletely"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This request exceeds a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The service cannot complete the request.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  struct SessionStreamingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is returned if an unknown error occurs during a Live Tail
  # session.
  class SessionStreamingException < ServiceError
    json_error SessionStreamingExceptionPayload, message: message, message_key: "message"
  end

  struct SessionTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is returned in a Live Tail stream when the Live Tail
  # session times out. Live Tail sessions time out after three hours.
  class SessionTimeoutException < ServiceError
    json_error SessionTimeoutExceptionPayload, message: message, message_key: "message"
  end

  # Use this processor to split a field into an array of strings using a
  # delimiting character.
  #
  # For more information about this processor including examples, see
  # [splitString](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-StringMutate.html#CloudWatch-Logs-Transformation-splitString)
  # in the *CloudWatch Logs User Guide*.
  class SplitString
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of `SplitStringEntry` objects, where each object contains the
    # information about one field to split.
    member entries : ::Array(AWS::CloudWatchLogs::SplitStringEntry), "entries", required: true

    define_shape_methods
  end

  # This object defines one log field that will be split with the
  # [splitString](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-StringMutate.html#CloudWatch-Logs-Transformation-splitString)
  # processor.
  class SplitStringEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the field to split.
    member source : ::String, "source", required: true

    # **Required.**
    # The separator characters to split the string entry on.
    member delimiter : ::String, "delimiter", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::StandardUnit, StandardUnit,
    {Seconds, "Seconds", ""},
    {Microseconds, "Microseconds", ""},
    {Milliseconds, "Milliseconds", ""},
    {Bytes, "Bytes", ""},
    {Kilobytes, "Kilobytes", ""},
    {Megabytes, "Megabytes", ""},
    {Gigabytes, "Gigabytes", ""},
    {Terabytes, "Terabytes", ""},
    {Bits, "Bits", ""},
    {Kilobits, "Kilobits", ""},
    {Megabits, "Megabits", ""},
    {Gigabits, "Gigabits", ""},
    {Terabits, "Terabits", ""},
    {Percent, "Percent", ""},
    {Count, "Count", ""},
    {BytesSecond, "Bytes/Second", ""},
    {KilobytesSecond, "Kilobytes/Second", ""},
    {MegabytesSecond, "Megabytes/Second", ""},
    {GigabytesSecond, "Gigabytes/Second", ""},
    {TerabytesSecond, "Terabytes/Second", ""},
    {BitsSecond, "Bits/Second", ""},
    {KilobitsSecond, "Kilobits/Second", ""},
    {MegabitsSecond, "Megabits/Second", ""},
    {GigabitsSecond, "Gigabits/Second", ""},
    {TerabitsSecond, "Terabits/Second", ""},
    {CountSecond, "Count/Second", ""},
    {None, "None", ""},
  )

  class StartLiveTailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array where each item in the array is a log group to include in the
    # Live Tail session.
    #
    # Specify each log group by its ARN.
    #
    # If you specify an ARN, the ARN can't end with an asterisk (*).
    #
    # **Note:**
    #
    # You can include up to 10 log groups.
    member log_group_identifiers : ::Array(::String), "logGroupIdentifiers", required: true

    # If you specify this parameter, then only log events in the log streams
    # that you specify here are included in the Live Tail session.
    #
    # If you specify this field, you can't also specify the
    # `logStreamNamePrefixes` field.
    #
    # **Note:**
    #
    # You can specify this parameter only if you specify only one log group
    # in `logGroupIdentifiers`.
    member log_stream_names : ::Array(::String), "logStreamNames"

    # If you specify this parameter, then only log events in the log streams
    # that have names that start with the prefixes that you specify here are
    # included in the Live Tail session.
    #
    # If you specify this field, you can't also specify the `logStreamNames`
    # field.
    #
    # **Note:**
    #
    # You can specify this parameter only if you specify only one log group
    # in `logGroupIdentifiers`.
    member log_stream_name_prefixes : ::Array(::String), "logStreamNamePrefixes"

    # An optional pattern to use to filter the results to include only log
    # events that match the pattern. For example, a filter pattern of `error
    # 404` causes only log events that include both `error` and `404` to be
    # included in the Live Tail stream.
    #
    # Regular expression filter patterns are supported.
    #
    # For more information about filter pattern syntax, see [Filter and
    # Pattern
    # Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/FilterAndPatternSyntax.html).
    member log_event_filter_pattern : ::String, "logEventFilterPattern"

    define_shape_methods
  end

  class StartLiveTailResponse
    include ::JSON::Serializable

    # An object that includes the stream returned by your request. It can
    # include both log events and exceptions.
    @[::JSON::Field(key: "responseStream", ignore: true)]
    @response_stream : ::AWS::Core::EventStream::EventStream(AWS::CloudWatchLogs::StartLiveTailResponseStream::Type)? = nil
    define_field_accessors(response_stream, ::AWS::Core::EventStream::EventStream(AWS::CloudWatchLogs::StartLiveTailResponseStream::Type))

    def initialize(
      @response_stream : ::AWS::Core::EventStream::EventStream(AWS::CloudWatchLogs::StartLiveTailResponseStream::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_awsjson_event_stream_response(response : ::HTTP::Client::Response, initial_payload : ::Bytes, event_stream : ::AWS::Core::EventStream::EventStream(AWS::CloudWatchLogs::StartLiveTailResponseStream::Type)) : self
      result = initial_payload.empty? ? new : from_json(::String.new(initial_payload))
      result.response_stream = event_stream
      result
    end
  end

  # This object includes the stream returned by your
  # [StartLiveTail](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_StartLiveTail.html)
  # request.
  module StartLiveTailResponseStream
    module Readers
      define_variant_readers(
        {as_session_start, Variants::SessionStart, AWS::CloudWatchLogs::LiveTailSessionStart},
        {as_session_update, Variants::SessionUpdate, AWS::CloudWatchLogs::LiveTailSessionUpdate},
        {as_session_timeout_exception, Variants::SessionTimeoutException, AWS::CloudWatchLogs::SessionTimeoutException},
        {as_session_streaming_exception, Variants::SessionStreamingException, AWS::CloudWatchLogs::SessionStreamingException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # This object contains information about this Live Tail session,
      # including the log groups included and the log stream filters, if any.
      class SessionStart
        getter value : AWS::CloudWatchLogs::LiveTailSessionStart

        def initialize(@value : AWS::CloudWatchLogs::LiveTailSessionStart)
        end

        include Readers
        override_variant_reader(as_session_start, AWS::CloudWatchLogs::LiveTailSessionStart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudWatchLogs::LiveTailSessionStart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # This object contains the log events and session metadata.
      class SessionUpdate
        getter value : AWS::CloudWatchLogs::LiveTailSessionUpdate

        def initialize(@value : AWS::CloudWatchLogs::LiveTailSessionUpdate)
        end

        include Readers
        override_variant_reader(as_session_update, AWS::CloudWatchLogs::LiveTailSessionUpdate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudWatchLogs::LiveTailSessionUpdate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # This exception is returned in the stream when the Live Tail session
      # times out. Live Tail sessions time out after three hours.
      class SessionTimeoutException
        getter value : AWS::CloudWatchLogs::SessionTimeoutException

        def initialize(@value : AWS::CloudWatchLogs::SessionTimeoutException)
        end

        include Readers
        override_variant_reader(as_session_timeout_exception, AWS::CloudWatchLogs::SessionTimeoutException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudWatchLogs::SessionTimeoutException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # This exception is returned if an unknown error occurs.
      class SessionStreamingException
        getter value : AWS::CloudWatchLogs::SessionStreamingException

        def initialize(@value : AWS::CloudWatchLogs::SessionStreamingException)
        end

        include Readers
        override_variant_reader(as_session_streaming_exception, AWS::CloudWatchLogs::SessionStreamingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CloudWatchLogs::SessionStreamingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SessionStart | Variants::SessionUpdate | Variants::SessionTimeoutException | Variants::SessionStreamingException | Unknown

    define_variant_factories(
      {session_start, SessionStart, AWS::CloudWatchLogs::LiveTailSessionStart},
      {session_update, SessionUpdate, AWS::CloudWatchLogs::LiveTailSessionUpdate},
      {session_timeout_exception, SessionTimeoutException, AWS::CloudWatchLogs::SessionTimeoutException},
      {session_streaming_exception, SessionStreamingException, AWS::CloudWatchLogs::SessionStreamingException},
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
                 when "sessionStart"              then Variants::SessionStart.new(pull)
                 when "sessionUpdate"             then Variants::SessionUpdate.new(pull)
                 when "SessionTimeoutException"   then Variants::SessionTimeoutException.new(pull)
                 when "SessionStreamingException" then Variants::SessionStreamingException.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StartLiveTailResponseStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StartLiveTailResponseStream",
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
              in Variants::SessionStart              then "sessionStart"
              in Variants::SessionUpdate             then "sessionUpdate"
              in Variants::SessionTimeoutException   then "SessionTimeoutException"
              in Variants::SessionStreamingException then "SessionStreamingException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CloudWatchLogs::StartLiveTailResponseStream::Unknown"))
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
        pull.read_array { arr << ::AWS::CloudWatchLogs::StartLiveTailResponseStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CloudWatchLogs::StartLiveTailResponseStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CloudWatchLogs::StartLiveTailResponseStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CloudWatchLogs::StartLiveTailResponseStream.to_json(__v, json) } }
        end
      end
    end
  end

  class StartQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify the query language to use for this query. The options are Logs
    # Insights QL, OpenSearch PPL, and OpenSearch SQL. For more information
    # about the query languages that CloudWatch Logs supports, see
    # [Supported query
    # languages](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL_AnalyzeLogData_Languages.html).
    member query_language : (AWS::CloudWatchLogs::QueryLanguage | ::String), "queryLanguage", converter: AWS::CloudWatchLogs::Converters::QueryLanguage

    # The log group on which to perform the query.
    #
    # **Note:**
    #
    # A `StartQuery` operation must include exactly one of the following
    # parameters: `logGroupName`, `logGroupNames`, or `logGroupIdentifiers`.
    # The exception is queries using the OpenSearch Service SQL query
    # language, where you specify the log group names inside the
    # `querystring` instead of here.
    member log_group_name : ::String, "logGroupName"

    # The list of log groups to be queried. You can include up to 50 log
    # groups.
    #
    # **Note:**
    #
    # A `StartQuery` operation must include exactly one of the following
    # parameters: `logGroupName`, `logGroupNames`, or `logGroupIdentifiers`.
    # The exception is queries using the OpenSearch Service SQL query
    # language, where you specify the log group names inside the
    # `querystring` instead of here.
    member log_group_names : ::Array(::String), "logGroupNames"

    # The list of log groups to query. You can include up to 50 log groups.
    #
    # You can specify them by the log group name or ARN. If a log group that
    # you're querying is in a source account and you're using a monitoring
    # account, you must specify the ARN of the log group here. The query
    # definition must also be defined in the monitoring account.
    #
    # If you specify an ARN, use the format
    # arn:aws:logs:*region*:*account-id*:log-group:*log_group_name* Don't
    # include an * at the end.
    #
    # A `StartQuery` operation must include exactly one of the following
    # parameters: `logGroupName`, `logGroupNames`, or `logGroupIdentifiers`.
    # The exception is queries using the OpenSearch Service SQL query
    # language, where you specify the log group names inside the
    # `querystring` instead of here.
    member log_group_identifiers : ::Array(::String), "logGroupIdentifiers"

    # **Required.**
    # The beginning of the time range to query. The range is inclusive, so
    # the specified start time is included in the query. Specified as epoch
    # time, the number of seconds since `January 1, 1970, 00:00:00 UTC`.
    member start_time : ::Int64, "startTime", required: true

    # **Required.**
    # The end of the time range to query. The range is inclusive, so the
    # specified end time is included in the query. Specified as epoch time,
    # the number of seconds since `January 1, 1970, 00:00:00 UTC`.
    member end_time : ::Int64, "endTime", required: true

    # **Required.**
    # The query string to use. For more information, see [CloudWatch Logs
    # Insights Query
    # Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL_QuerySyntax.html).
    member query_string : ::String, "queryString", required: true

    # The maximum number of log events to return from the query. The maximum
    # limit is 100,000. The maximum events returned in a single
    # GetQueryResults API call is 10,000 log events per request. You can
    # retrieve up to 100,000 log event results from a query by paginating
    # with the `nextToken`. 100,000 limit is only supported for Logs
    # Insights QL and is currently not supported for PPL and SQL query
    # languages.
    member limit : ::Int32, "limit"

    define_shape_methods
  end

  class StartQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the query.
    member query_id : ::String, "queryId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::State, State,
    {Active, "Active", ""},
    {Suppressed, "Suppressed", ""},
    {Baseline, "Baseline", ""},
  )

  class StopQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID number of the query to stop. To find this ID number, use
    # `DescribeQueries`.
    member query_id : ::String, "queryId", required: true

    define_shape_methods
  end

  class StopQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This is true if the query was stopped by the `StopQuery` operation.
    member success : ::Bool, "success", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::StorageTier, StorageTier,
    {Standard, "STANDARD", ""},
    {IntelligentTiering, "INTELLIGENT_TIERING", ""},
  )

  # Represents a subscription filter.
  class SubscriptionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the subscription filter.
    member filter_name : ::String, "filterName"

    # The name of the log group.
    member log_group_name : ::String, "logGroupName"

    member filter_pattern : ::String, "filterPattern"

    # The Amazon Resource Name (ARN) of the destination. This is absent for
    # subscription filters that deliver to an OTLP endpoint. For those, see
    # `otlpDestination`.
    member destination_arn : ::String, "destinationArn"

    member role_arn : ::String, "roleArn"

    member distribution : (AWS::CloudWatchLogs::Distribution | ::String), "distribution", converter: AWS::CloudWatchLogs::Converters::Distribution

    # This parameter is valid only for log groups that have an active log
    # transformer. For more information about log transformers, see
    # [PutTransformer](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutTransformer.html).
    #
    # If this value is `true`, the subscription filter is applied on the
    # transformed version of the log events instead of the original ingested
    # log events.
    member apply_on_transformed_logs : ::Bool, "applyOnTransformedLogs", default: false

    # The creation time of the subscription filter, expressed as the number
    # of milliseconds after `Jan 1, 1970 00:00:00 UTC`.
    member creation_time : ::Int64, "creationTime"

    # The filter expression that specifies which log events are processed by
    # this subscription filter based on system fields. Returns the
    # `fieldSelectionCriteria` value if it was specified when the
    # subscription filter was created.
    member field_selection_criteria : ::String, "fieldSelectionCriteria"

    # The list of system fields that are included in the log events sent to
    # the subscription destination. Returns the `emitSystemFields` value if
    # it was specified when the subscription filter was created.
    member emit_system_fields : ::Array(::String), "emitSystemFields"

    # The configuration of the OTLP endpoint that this subscription filter
    # delivers log events to. This is present only for subscription filters
    # created with `otlpDestination`. For these filters, `destinationArn`,
    # `roleArn`, and `distribution` are absent. Secret values are never
    # returned, only the ARNs of the secrets.
    member otlp_destination : AWS::CloudWatchLogs::OtlpDestinationConfiguration, "otlpDestination"

    define_shape_methods
  end

  # This processor matches a key’s value against a regular expression and
  # replaces all matches with a replacement string.
  #
  # For more information about this processor including examples, see
  # [substituteString](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-StringMutate.html#CloudWatch-Logs-Transformation-substituteString)
  # in the *CloudWatch Logs User Guide*.
  class SubstituteString
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of objects, where each object contains the information about
    # one key to match and replace.
    member entries : ::Array(AWS::CloudWatchLogs::SubstituteStringEntry), "entries", required: true

    define_shape_methods
  end

  # This object defines one log field key that will be replaced using the
  # [substituteString](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-StringMutate.html#CloudWatch-Logs-Transformation-substituteString)
  # processor.
  class SubstituteStringEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key to modify
    member source : ::String, "source", required: true

    # **Required.**
    # The regular expression string to be replaced. Special regex characters
    # such as [ and ] must be escaped using \\ when using double quotes and
    # with \ when using single quotes. For more information, see [Class
    # Pattern](https://docs.oracle.com/en/java/javase/17/docs/api/java.base/java/util/regex/Pattern.html)
    # on the Oracle web site.
    member from : ::String, "from", required: true

    # **Required.**
    # The string to be substituted for each match of `from`
    member to : ::String, "to", required: true

    define_shape_methods
  end

  # If you are suppressing an anomaly temporariliy, this structure defines
  # how long the suppression period is to be.
  class SuppressionPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the number of seconds, minutes or hours to suppress this
    # anomaly. There is no maximum.
    member value : ::Int32, "value", default: 0

    # Specifies whether the value of `value` is in seconds, minutes, or
    # hours.
    member suppression_unit : (AWS::CloudWatchLogs::SuppressionUnit | ::String), "suppressionUnit", converter: AWS::CloudWatchLogs::Converters::SuppressionUnit

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::SuppressionState, SuppressionState,
    {Suppressed, "SUPPRESSED", ""},
    {Unsuppressed, "UNSUPPRESSED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::SuppressionType, SuppressionType,
    {Limited, "LIMITED", ""},
    {Infinite, "INFINITE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::SuppressionUnit, SuppressionUnit,
    {Seconds, "SECONDS", ""},
    {Minutes, "MINUTES", ""},
    {Hours, "HOURS", ""},
  )

  # Contains information about a syslog configuration associated with a log
  # group.
  class SyslogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the log group associated with this syslog configuration.
    member log_group_arn : ::String, "logGroupArn"

    # The source type for the syslog configuration.
    member source_type : (AWS::CloudWatchLogs::SyslogSourceType | ::String), "sourceType", converter: AWS::CloudWatchLogs::Converters::SyslogSourceType

    # The ID of the VPC endpoint used for syslog ingestion.
    member vpc_endpoint_id : ::String, "vpcEndpointId"

    # The time when the syslog configuration was created, expressed as the
    # number of milliseconds after `Jan 1, 1970 00:00:00 UTC`.
    member created_at : ::Int64, "createdAt"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::SyslogSourceType, SyslogSourceType,
    {Vpce, "VPCE", ""},
  )

  # A tag filter that specifies a tag key and optional tag values for
  # filtering log groups by tags.
  class TagFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tag key to filter on.
    member key : ::String, "key", required: true

    # An optional list of tag values to filter on.
    #
    # - If you specify a filter that contains more than one value for a key,
    #   the response returns log groups that match any of the specified
    #   values for that key.
    # - If you don't specify values, the response returns all log groups
    #   that are tagged with that key, with any or no value.
    # - Use `*` for wildcard matching. For example, `prod*` matches values
    #   that start with `prod`.
    # - Use `!` as a prefix for negation. For example, `!prod` matches
    #   values that are not `prod`.
    # - Exact matching and negation are case-sensitive. Wildcard matching is
    #   case-insensitive.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # **Deprecated.** Please use the generic tagging API model
  # TagResourceRequest
  class TagLogGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    # **Required.**
    # The key-value pairs to use for the tags.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource that you're adding tags to.
    #
    # The ARN format of a log group is
    # `arn:aws:logs:Region:account-id:log-group:log-group-name`
    #
    # The ARN format of a destination is
    # `arn:aws:logs:Region:account-id:destination:destination-name`
    #
    # For more information about ARN format, see [CloudWatch Logs resources
    # and
    # operations](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/iam-access-control-overview-cwl.html).
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The list of key-value pairs to associate with the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TestMetricFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member filter_pattern : ::String, "filterPattern", required: true

    # **Required.**
    # The log event messages to test.
    member log_event_messages : ::Array(::String), "logEventMessages", required: true

    define_shape_methods
  end

  class TestMetricFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The matched events.
    member matches : ::Array(AWS::CloudWatchLogs::MetricFilterMatchRecord), "matches"

    define_shape_methods
  end

  class TestTransformerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This structure contains the configuration of this log transformer that
    # you want to test. A log transformer is an array of processors, where
    # each processor applies one type of transformation to the log events
    # that are ingested.
    member transformer_config : ::Array(AWS::CloudWatchLogs::Processor), "transformerConfig", required: true

    # **Required.**
    # An array of the raw log events that you want to use to test this
    # transformer.
    member log_event_messages : ::Array(::String), "logEventMessages", required: true

    define_shape_methods
  end

  class TestTransformerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array where each member of the array includes both the original
    # version and the transformed version of one of the log events that you
    # input.
    member transformed_logs : ::Array(AWS::CloudWatchLogs::TransformedLogRecord), "transformedLogs"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was throttled because of quota limits.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The name of the resource.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # A resource can have no more than 50 tags.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  # This structure contains information for one log event that has been
  # processed by a log transformer.
  class TransformedLogRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event number.
    member event_number : ::Int64, "eventNumber", default: 0_i64

    # The original log event message before it was transformed.
    member event_message : ::String, "eventMessage"

    # The log event message after being transformed.
    member transformed_event_message : ::String, "transformedEventMessage"

    define_shape_methods
  end

  # A record of a scheduled query execution, including execution status,
  # timestamp, and destination processing results.
  class TriggerHistoryRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for this query execution.
    member query_id : ::String, "queryId"

    # The execution status of the scheduled query run.
    member execution_status : (AWS::CloudWatchLogs::ExecutionStatus | ::String), "executionStatus", converter: AWS::CloudWatchLogs::Converters::ExecutionStatus

    # The timestamp when the scheduled query execution was triggered.
    member triggered_timestamp : ::Int64, "triggeredTimestamp"

    # Error message if the query execution failed.
    member error_message : ::String, "errorMessage"

    # Information about destination processing for this query execution.
    member destinations : ::Array(AWS::CloudWatchLogs::ScheduledQueryDestination), "destinations"

    define_shape_methods
  end

  # Use this processor to remove leading and trailing whitespace.
  #
  # For more information about this processor including examples, see
  # [trimString](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-StringMutate.html#CloudWatch-Logs-Transformation-trimString)
  # in the *CloudWatch Logs User Guide*.
  class TrimString
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The array containing the keys of the fields to trim.
    member with_keys : ::Array(::String), "withKeys", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchLogs::Type, Type,
    {Boolean, "boolean", ""},
    {Integer, "integer", ""},
    {Double, "double", ""},
    {String, "string", ""},
  )

  # Use this processor to convert a value type associated with the specified
  # key to the specified type. It's a casting processor that changes the
  # types of the specified fields. Values can be converted into one of the
  # following datatypes: `integer`, `double`, `string` and `boolean`.
  #
  # For more information about this processor including examples, see
  # [typeConverter](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-Datatype.html#CloudWatch-Logs-Transformation-typeConverter)
  # in the *CloudWatch Logs User Guide*.
  class TypeConverter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of `TypeConverterEntry` objects, where each object contains
    # the information about one field to change the type of.
    member entries : ::Array(AWS::CloudWatchLogs::TypeConverterEntry), "entries", required: true

    define_shape_methods
  end

  # This object defines one value type that will be converted using the
  # [typeConverter](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-Datatype.html#CloudWatch-Logs-Transformation-typeConverter)
  # processor.
  class TypeConverterEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key with the value that is to be converted to a different type.
    member key : ::String, "key", required: true

    # **Required.**
    # The type to convert the field value to. Valid values are `integer`,
    # `double`, `string` and `boolean`.
    member type_ : (AWS::CloudWatchLogs::Type | ::String), "type", converter: AWS::CloudWatchLogs::Converters::Type, required: true

    define_shape_methods
  end

  struct UnrecognizedClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The most likely cause is an Amazon Web Services access key ID or secret
  # key that's not valid.
  class UnrecognizedClientException < ServiceError
    json_error UnrecognizedClientExceptionPayload, message: message, message_key: "message"
  end

  # **Deprecated.** Please use the generic tagging API model
  # UntagResourceRequest
  class UntagLogGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    # **Required.**
    # The tag keys. The corresponding tags are removed from the log group.
    member tags : ::Array(::String), "tags", required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the CloudWatch Logs resource that you're removing tags
    # from.
    #
    # The ARN format of a log group is
    # `arn:aws:logs:Region:account-id:log-group:log-group-name`
    #
    # The ARN format of a destination is
    # `arn:aws:logs:Region:account-id:destination:destination-name`
    #
    # For more information about ARN format, see [CloudWatch Logs resources
    # and
    # operations](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/iam-access-control-overview-cwl.html).
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UpdateAnomalyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you are suppressing or unsuppressing an anomaly, specify its unique
    # ID here. You can find anomaly IDs by using the
    # [ListAnomalies](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_ListAnomalies.html)
    # operation.
    member anomaly_id : ::String, "anomalyId"

    # If you are suppressing or unsuppressing an pattern, specify its unique
    # ID here. You can find pattern IDs by using the
    # [ListAnomalies](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_ListAnomalies.html)
    # operation.
    member pattern_id : ::String, "patternId"

    # **Required.**
    # The ARN of the anomaly detector that this operation is to act on.
    member anomaly_detector_arn : ::String, "anomalyDetectorArn", required: true

    # Use this to specify whether the suppression to be temporary or
    # infinite. If you specify `LIMITED`, you must also specify a
    # `suppressionPeriod`. If you specify `INFINITE`, any value for
    # `suppressionPeriod` is ignored.
    member suppression_type : (AWS::CloudWatchLogs::SuppressionType | ::String), "suppressionType", converter: AWS::CloudWatchLogs::Converters::SuppressionType

    # If you are temporarily suppressing an anomaly or pattern, use this
    # structure to specify how long the suppression is to last.
    member suppression_period : AWS::CloudWatchLogs::SuppressionPeriod, "suppressionPeriod"

    # Set this to `true` to prevent CloudWatch Logs from displaying this
    # behavior as an anomaly in the future. The behavior is then treated as
    # baseline behavior. However, if similar but more severe occurrences of
    # this behavior occur in the future, those will still be reported as
    # anomalies.
    #
    # The default is `false`
    member baseline : ::Bool, "baseline"

    define_shape_methods
  end

  class UpdateDeliveryConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the delivery to be updated by this request.
    member id : ::String, "id", required: true

    # The list of record fields to be delivered to the destination, in
    # order. If the delivery's log source has mandatory fields, they must be
    # included in this list.
    member record_fields : ::Array(::String), "recordFields"

    # The field delimiter to use between record fields when the final output
    # format of a delivery is in `Plain`, `W3C`, or `Raw` format.
    member field_delimiter : ::String, "fieldDelimiter"

    # This structure contains parameters that are valid only when the
    # delivery's delivery destination is an S3 bucket.
    member s3_delivery_configuration : AWS::CloudWatchLogs::S3DeliveryConfiguration, "s3DeliveryConfiguration"

    define_shape_methods
  end

  class UpdateDeliveryConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLogAnomalyDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the anomaly detector that you want to update.
    member anomaly_detector_arn : ::String, "anomalyDetectorArn", required: true

    # Specifies how often the anomaly detector runs and look for anomalies.
    # Set this value according to the frequency that the log group receives
    # new logs. For example, if the log group receives new log events every
    # 10 minutes, then setting `evaluationFrequency` to `FIFTEEN_MIN` might
    # be appropriate.
    member evaluation_frequency : (AWS::CloudWatchLogs::EvaluationFrequency | ::String), "evaluationFrequency", converter: AWS::CloudWatchLogs::Converters::EvaluationFrequency

    member filter_pattern : ::String, "filterPattern"

    # The number of days to use as the life cycle of anomalies. After this
    # time, anomalies are automatically baselined and the anomaly detector
    # model will treat new occurrences of similar event as normal.
    # Therefore, if you do not correct the cause of an anomaly during this
    # time, it will be considered normal going forward and will not be
    # detected.
    member anomaly_visibility_time : ::Int64, "anomalyVisibilityTime"

    # **Required.**
    # Use this parameter to pause or restart the anomaly detector.
    member enabled : ::Bool, "enabled", required: true

    define_shape_methods
  end

  class UpdateLookupTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the lookup table to update.
    member lookup_table_arn : ::String, "lookupTableArn", required: true

    # An updated description of the lookup table.
    member description : ::String, "description"

    # The new CSV content to replace the existing data. The first row must
    # be a header row with column names. The content must use UTF-8 encoding
    # and not exceed 10 MB.
    #
    # You must specify either `tableBody` or `queryId`, but not both.
    member table_body : ::String, "tableBody"

    # The ID of a completed or cancelled CloudWatch Logs query whose results
    # replace the lookup table content. A cancelled query replaces the
    # content with the partial results that were available when the query
    # was stopped.
    #
    # You must specify either `tableBody` or `queryId`, but not both.
    member query_id : ::String, "queryId"

    # The ARN of the KMS key to use to encrypt the lookup table data. You
    # can use this parameter to add, update, or remove the KMS key. To
    # remove the KMS key and use an Amazon Web Services-owned key instead,
    # specify an empty string.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  class UpdateLookupTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the lookup table that was updated.
    member lookup_table_arn : ::String, "lookupTableArn"

    # The time when the lookup table was last updated, expressed as the
    # number of milliseconds after `Jan 1, 1970 00:00:00 UTC`.
    member last_updated_time : ::Int64, "lastUpdatedTime"

    define_shape_methods
  end

  class UpdateScheduledQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the scheduled query to update.
    member identifier : ::String, "identifier", required: true

    # An updated description for the scheduled query.
    member description : ::String, "description"

    # **Required.**
    # The updated query language for the scheduled query.
    member query_language : (AWS::CloudWatchLogs::QueryLanguage | ::String), "queryLanguage", converter: AWS::CloudWatchLogs::Converters::QueryLanguage, required: true

    # **Required.**
    # The updated query string to execute.
    member query_string : ::String, "queryString", required: true

    # The updated array of log group names or ARNs to query.
    member log_group_identifiers : ::Array(::String), "logGroupIdentifiers"

    # **Required.**
    # The updated cron expression that defines when the scheduled query
    # runs.
    member schedule_expression : ::String, "scheduleExpression", required: true

    # The updated timezone for evaluating the schedule expression.
    member timezone : ::String, "timezone"

    # The updated time offset in seconds that defines the lookback period
    # for the query.
    member start_time_offset : ::Int64, "startTimeOffset"

    # The updated time offset in seconds that defines the end of the
    # lookback period for the query.
    member end_time_offset : ::Int64, "endTimeOffset"

    # The updated configuration for where to deliver query results.
    member destination_configuration : AWS::CloudWatchLogs::DestinationConfiguration, "destinationConfiguration"

    # The updated start time for the scheduled query in Unix epoch format.
    member schedule_start_time : ::Int64, "scheduleStartTime"

    # The updated end time for the scheduled query in Unix epoch format.
    member schedule_end_time : ::Int64, "scheduleEndTime"

    # **Required.**
    # The updated ARN of the IAM role that grants permissions to execute the
    # query and deliver results.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # The updated state of the scheduled query.
    member state : (AWS::CloudWatchLogs::ScheduledQueryState | ::String), "state", converter: AWS::CloudWatchLogs::Converters::ScheduledQueryState

    define_shape_methods
  end

  class UpdateScheduledQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the updated scheduled query.
    member scheduled_query_arn : ::String, "scheduledQueryArn"

    # The name of the updated scheduled query.
    member name : ::String, "name"

    # The description of the updated scheduled query.
    member description : ::String, "description"

    # The query language of the updated scheduled query.
    member query_language : (AWS::CloudWatchLogs::QueryLanguage | ::String), "queryLanguage", converter: AWS::CloudWatchLogs::Converters::QueryLanguage

    # The query string of the updated scheduled query.
    member query_string : ::String, "queryString"

    # The log groups queried by the updated scheduled query.
    member log_group_identifiers : ::Array(::String), "logGroupIdentifiers"

    # The cron expression of the updated scheduled query.
    member schedule_expression : ::String, "scheduleExpression"

    # The timezone of the updated scheduled query.
    member timezone : ::String, "timezone"

    # The time offset of the updated scheduled query.
    member start_time_offset : ::Int64, "startTimeOffset"

    # The end time offset in seconds of the updated scheduled query.
    member end_time_offset : ::Int64, "endTimeOffset"

    # The destination configuration of the updated scheduled query.
    member destination_configuration : AWS::CloudWatchLogs::DestinationConfiguration, "destinationConfiguration"

    # The state of the updated scheduled query.
    member state : (AWS::CloudWatchLogs::ScheduledQueryState | ::String), "state", converter: AWS::CloudWatchLogs::Converters::ScheduledQueryState

    # The schedule type of the updated scheduled query.
    member schedule_type : (AWS::CloudWatchLogs::ScheduleType | ::String), "scheduleType", converter: AWS::CloudWatchLogs::Converters::ScheduleType

    # The timestamp when the updated scheduled query was last executed.
    member last_triggered_time : ::Int64, "lastTriggeredTime"

    # The status of the most recent execution of the updated scheduled
    # query.
    member last_execution_status : (AWS::CloudWatchLogs::ExecutionStatus | ::String), "lastExecutionStatus", converter: AWS::CloudWatchLogs::Converters::ExecutionStatus

    # The start time of the updated scheduled query.
    member schedule_start_time : ::Int64, "scheduleStartTime"

    # The end time of the updated scheduled query.
    member schedule_end_time : ::Int64, "scheduleEndTime"

    # The execution role ARN of the updated scheduled query.
    member execution_role_arn : ::String, "executionRoleArn"

    # The timestamp when the scheduled query was originally created.
    member creation_time : ::Int64, "creationTime"

    # The timestamp when the scheduled query was last updated.
    member last_updated_time : ::Int64, "lastUpdatedTime"

    define_shape_methods
  end

  # This processor converts a string field to uppercase.
  #
  # For more information about this processor including examples, see
  # [upperCaseString](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-StringMutate.html#CloudWatch-Logs-Transformation-upperCaseString)
  # in the *CloudWatch Logs User Guide*.
  class UpperCaseString
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The array of containing the keys of the field to convert to uppercase.
    member with_keys : ::Array(::String), "withKeys", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # One of the parameters for the request is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
