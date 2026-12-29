require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudWatch
  # Settings that change the content of the notifications and events that an
  # alarm sends when its state changes. These settings apply to the alarm's
  # actions, whichever state triggers them.
  class ActionConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Settings for including the alarm's tags in its action notifications
    # and state-change events.
    member alarm_tags_propagation : AWS::CloudWatch::AlarmTagsPropagation, "AlarmTagsPropagation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::ActionsSuppressedBy, ActionsSuppressedBy,
    {WaitPeriod, "WaitPeriod", ""},
    {ExtensionPeriod, "ExtensionPeriod", ""},
    {Alarm, "Alarm", ""},
  )

  # Represents an individual contributor to a multi-timeseries alarm,
  # containing information about a specific time series and its contribution
  # to the alarm's state.
  class AlarmContributor
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for this alarm contributor.
    member contributor_id : ::String, "ContributorId", required: true

    # **Required.**
    # A map of attributes that describe the contributor, such as metric
    # dimensions and other identifying characteristics.
    member contributor_attributes : ::Hash(::String, ::String), "ContributorAttributes", required: true

    # **Required.**
    # An explanation for the contributor's current state, providing context
    # about why it is in its current condition.
    member state_reason : ::String, "StateReason", required: true

    # The timestamp when the contributor last transitioned to its current
    # state.
    member state_transitioned_timestamp : ::Time, "StateTransitionedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents the history of a specific alarm.
  class AlarmHistoryItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name for the alarm.
    member alarm_name : ::String, "AlarmName"

    # The unique identifier of the alarm contributor associated with this
    # history item, if applicable.
    member alarm_contributor_id : ::String, "AlarmContributorId"

    # The type of alarm, either metric alarm or composite alarm.
    member alarm_type : (AWS::CloudWatch::AlarmType | ::String), "AlarmType", converter: AWS::CloudWatch::Converters::AlarmType

    # The time stamp for the alarm history item.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The type of alarm history item.
    member history_item_type : (AWS::CloudWatch::HistoryItemType | ::String), "HistoryItemType", converter: AWS::CloudWatch::Converters::HistoryItemType

    # A summary of the alarm history, in text format.
    member history_summary : ::String, "HistorySummary"

    # Data about the alarm, in JSON format.
    member history_data : ::String, "HistoryData"

    # A map of attributes that describe the alarm contributor associated
    # with this history item, providing context about the contributor's
    # characteristics at the time of the event.
    member alarm_contributor_attributes : ::Hash(::String, ::String), "AlarmContributorAttributes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::AlarmMuteRuleStatus, AlarmMuteRuleStatus,
    {Scheduled, "SCHEDULED", ""},
    {Active, "ACTIVE", ""},
    {Expired, "EXPIRED", ""},
  )

  # Summary information about an alarm mute rule, including its name,
  # status, and configuration details.
  class AlarmMuteRuleSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the alarm mute rule.
    member alarm_mute_rule_arn : ::String, "AlarmMuteRuleArn"

    # The date and time when the mute rule expires and is no longer
    # evaluated. This field is only present if an expiration date was
    # configured.
    member expire_date : ::Time, "ExpireDate", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the alarm mute rule. Valid values are
    # `SCHEDULED`, `ACTIVE`, or `EXPIRED`.
    member status : (AWS::CloudWatch::AlarmMuteRuleStatus | ::String), "Status", converter: AWS::CloudWatch::Converters::AlarmMuteRuleStatus

    # Indicates whether the mute rule is one-time or recurring. Valid values
    # are `ONE_TIME` or `RECURRING`.
    member mute_type : ::String, "MuteType"

    # The date and time when the mute rule was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains the configuration that determines how a PromQL alarm evaluates
  # its contributors, including the query to run and the durations that
  # define when contributors transition between states.
  class AlarmPromQLCriteria
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The PromQL query that the alarm evaluates. The query must return a
    # result of vector type. Each entry in the vector result represents an
    # alarm contributor.
    member query : ::String, "Query", required: true

    # The duration, in seconds, that a contributor must be continuously
    # breaching before it transitions to the `ALARM` state.
    member pending_period : ::Int32, "PendingPeriod"

    # The duration, in seconds, that a contributor must continuously not be
    # breaching before it transitions back to the `OK` state.
    member recovery_period : ::Int32, "RecoveryPeriod"

    define_shape_methods
  end

  # Includes the alarm's tags in the notifications that the alarm sends to
  # Amazon SNS topics and Lambda functions. The tags are also included in
  # the alarm's state-change events in Amazon EventBridge. Other types of
  # alarm actions don't receive the tags.
  #
  # By default, the alarm's tags aren't included.
  #
  # Use this to route or filter notifications and events by tag, such as by
  # team or environment. You can also use it to read the alarm's tags
  # without looking them up separately.
  #
  # To limit which tags are included, specify either `IncludedTagKeys` or
  # `ExcludedTagKeys`. You can't specify both. If you specify neither, all
  # of the alarm's tags are included. This includes tags that you add to the
  # alarm later.
  class AlarmTagsPropagation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Set to `true` to include the alarm's tags. Set to `false` to stop
    # including them.
    #
    # When this is `true`, you must have the
    # `cloudwatch:ListTagsForResource` permission on the alarm to create or
    # update it.
    member enabled : ::Bool, "Enabled", required: true

    # The tag keys to include. Only the alarm's tags with these keys are
    # included.
    #
    # You can specify 1 to 50 tag keys. Each tag key must be 1 to 128
    # characters long.
    #
    # You can't specify both `IncludedTagKeys` and `ExcludedTagKeys`.
    member included_tag_keys : ::Array(::String), "IncludedTagKeys"

    # The tag keys to exclude. All of the alarm's tags except those with
    # these keys are included.
    #
    # You can specify 1 to 50 tag keys. Each tag key must be 1 to 128
    # characters long.
    #
    # You can't specify both `IncludedTagKeys` and `ExcludedTagKeys`.
    member excluded_tag_keys : ::Array(::String), "ExcludedTagKeys"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::AlarmType, AlarmType,
    {CompositeAlarm, "CompositeAlarm", ""},
    {MetricAlarm, "MetricAlarm", ""},
    {LogAlarm, "LogAlarm", ""},
  )

  # An anomaly detection model associated with a particular CloudWatch
  # metric, statistic, or metric math expression. You can use the model to
  # display a band of expected, normal values when the metric is graphed.
  #
  # If you have enabled unified cross-account observability, and this
  # account is a monitoring account, the metric can be in the same account
  # or a source account.
  class AnomalyDetector
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the anomaly detector.
    #
    # **Note:**
    #
    # The identifier does not restrict access to a specific anomaly detector
    # in an IAM policy. Permissions for anomaly detector operations apply to
    # all anomaly detectors in the account.
    member anomaly_detector_id : ::String, "AnomalyDetectorId"

    # **Deprecated.** Use SingleMetricAnomalyDetector.Namespace property.
    #
    # The namespace of the metric associated with the anomaly detection
    # model.
    member namespace : ::String, "Namespace"

    # **Deprecated.** Use SingleMetricAnomalyDetector.MetricName property.
    #
    # The name of the metric associated with the anomaly detection model.
    member metric_name : ::String, "MetricName"

    # **Deprecated.** Use SingleMetricAnomalyDetector.Dimensions property.
    #
    # The metric dimensions associated with the anomaly detection model.
    member dimensions : ::Array(AWS::CloudWatch::Dimension), "Dimensions"

    # **Deprecated.** Use SingleMetricAnomalyDetector.Stat property.
    #
    # The statistic associated with the anomaly detection model.
    member stat : ::String, "Stat"

    # The configuration specifies details about how the anomaly detection
    # model is to be trained, including time ranges to exclude from use for
    # training the model, and the time zone to use for the metric.
    member configuration : AWS::CloudWatch::AnomalyDetectorConfiguration, "Configuration"

    # The current status of the anomaly detector's training.
    member state_value : (AWS::CloudWatch::AnomalyDetectorStateValue | ::String), "StateValue", converter: AWS::CloudWatch::Converters::AnomalyDetectorStateValue

    # This object includes parameters that you can use to provide
    # information about your metric to CloudWatch to help it build more
    # accurate anomaly detection models. Currently, it includes the
    # `PeriodicSpikes` parameter.
    member metric_characteristics : AWS::CloudWatch::MetricCharacteristics, "MetricCharacteristics"

    # The CloudWatch metric and statistic for this anomaly detector.
    member single_metric_anomaly_detector : AWS::CloudWatch::SingleMetricAnomalyDetector, "SingleMetricAnomalyDetector"

    # The CloudWatch metric math expression for this anomaly detector.
    member metric_math_anomaly_detector : AWS::CloudWatch::MetricMathAnomalyDetector, "MetricMathAnomalyDetector"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::AnomalyDetectorAdaptationSpeed, AnomalyDetectorAdaptationSpeed,
    {Fast, "FAST", ""},
    {Normal, "NORMAL", ""},
    {Slow, "SLOW", ""},
  )

  # The configuration specifies details about how the anomaly detection
  # model is to be trained, including time ranges to exclude from use for
  # training the model and the time zone to use for the metric.
  class AnomalyDetectorConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of time ranges to exclude from use when the anomaly detection
    # model is trained. Use this to make sure that events that could cause
    # unusual values for the metric, such as deployments, aren't used when
    # CloudWatch creates the model.
    member excluded_time_ranges : ::Array(AWS::CloudWatch::Range), "ExcludedTimeRanges"

    # The time zone to use for the metric. This is useful to enable the
    # model to automatically account for daylight savings time changes if
    # the metric is sensitive to such time changes.
    #
    # To specify a time zone, use the name of the time zone as specified in
    # the standard tz database. For more information, see [tz
    # database](https://en.wikipedia.org/wiki/Tz_database).
    member metric_timezone : ::String, "MetricTimezone"

    # The speed at which the anomaly detection model adapts to sustained
    # changes in the metric's baseline. Faster adaptation lets the model
    # track shifting workloads sooner, but increases the chance that the
    # model treats a real, lasting change as normal.
    #
    # Valid values:
    #
    # - `FAST` - The model adapts quickly to sustained changes in the
    #   baseline.
    # - `NORMAL` - The model adapts at a moderate pace. This is the default
    #   value.
    # - `SLOW` - The model adapts slowly, reducing the risk of treating a
    #   real change as normal.
    member adaptation_speed : (AWS::CloudWatch::AnomalyDetectorAdaptationSpeed | ::String), "AdaptationSpeed", converter: AWS::CloudWatch::Converters::AnomalyDetectorAdaptationSpeed

    # The aggressiveness with which CloudWatch filters outliers from the
    # metric data that the anomaly detection model uses. Stronger filtering
    # excludes more extreme values, which can produce a tighter band of
    # expected values but may also suppress legitimate spikes.
    #
    # Valid values:
    #
    # - `MINIMAL` - Excludes only the most extreme outliers.
    # - `MODERATE` - Excludes a moderate range of outliers. This is the
    #   default value.
    # - `STRICT` - Excludes a wider range of outliers, which can suppress
    #   legitimate spikes.
    member outlier_filtering_strength : (AWS::CloudWatch::AnomalyDetectorOutlierFilteringStrength | ::String), "OutlierFilteringStrength", converter: AWS::CloudWatch::Converters::AnomalyDetectorOutlierFilteringStrength

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::AnomalyDetectorOutlierFilteringStrength, AnomalyDetectorOutlierFilteringStrength,
    {Minimal, "MINIMAL", ""},
    {Moderate, "MODERATE", ""},
    {Strict, "STRICT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::AnomalyDetectorStateValue, AnomalyDetectorStateValue,
    {PendingTraining, "PENDING_TRAINING", ""},
    {TrainedInsufficientData, "TRAINED_INSUFFICIENT_DATA", ""},
    {Trained, "TRAINED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::AnomalyDetectorType, AnomalyDetectorType,
    {SingleMetric, "SINGLE_METRIC", ""},
    {MetricMath, "METRIC_MATH", ""},
  )

  class AssociateDatasetKmsKeyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the identifier of the dataset that you want to associate the
    # KMS key with. For the `default` dataset, you can specify either
    # `default` or the full dataset Amazon Resource Name (ARN) in the format
    # `arn:aws:cloudwatch:Region:account-id:dataset/default`.
    member dataset_identifier : ::String, "DatasetIdentifier", required: true

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the customer managed KMS
    # key to associate with the dataset. The key must be a symmetric
    # encryption KMS key (`SYMMETRIC_DEFAULT`) in the same Amazon Web
    # Services Region as the dataset.
    #
    # The ARN must be in the format
    # `arn:aws:kms:Region:account-id:key/key-id`. Key IDs, aliases, and
    # alias ARNs are not accepted.
    #
    # For more information about KMS key ARNs, see [Key
    # ARN](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN)
    # in the *Amazon Web Services Key Management Service Developer Guide*.
    member kms_key_arn : ::String, "KmsKeyArn", required: true

    define_shape_methods
  end

  class AssociateDatasetKmsKeyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::ComparisonOperator, ComparisonOperator,
    {GreaterThanOrEqualToThreshold, "GreaterThanOrEqualToThreshold", ""},
    {GreaterThanThreshold, "GreaterThanThreshold", ""},
    {LessThanThreshold, "LessThanThreshold", ""},
    {LessThanOrEqualToThreshold, "LessThanOrEqualToThreshold", ""},
    {LessThanLowerOrGreaterThanUpperThreshold, "LessThanLowerOrGreaterThanUpperThreshold", ""},
    {LessThanLowerThreshold, "LessThanLowerThreshold", ""},
    {GreaterThanUpperThreshold, "GreaterThanUpperThreshold", ""},
  )

  # The details about a composite alarm.
  class CompositeAlarm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether actions should be executed during any changes to the
    # alarm state.
    member actions_enabled : ::Bool, "ActionsEnabled"

    # The actions to execute when this alarm transitions to the ALARM state
    # from any other state. Each action is specified as an Amazon Resource
    # Name (ARN).
    member alarm_actions : ::Array(::String), "AlarmActions"

    # The Amazon Resource Name (ARN) of the alarm.
    member alarm_arn : ::String, "AlarmArn"

    # The time stamp of the last update to the alarm configuration.
    member alarm_configuration_updated_timestamp : ::Time, "AlarmConfigurationUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The description of the alarm.
    member alarm_description : ::String, "AlarmDescription"

    # The name of the alarm.
    member alarm_name : ::String, "AlarmName"

    # The rule that this alarm uses to evaluate its alarm state.
    member alarm_rule : ::String, "AlarmRule"

    # The actions to execute when this alarm transitions to the
    # INSUFFICIENT_DATA state from any other state. Each action is specified
    # as an Amazon Resource Name (ARN).
    member insufficient_data_actions : ::Array(::String), "InsufficientDataActions"

    # The actions to execute when this alarm transitions to the OK state
    # from any other state. Each action is specified as an Amazon Resource
    # Name (ARN).
    member ok_actions : ::Array(::String), "OKActions"

    # An explanation for the alarm state, in text format.
    member state_reason : ::String, "StateReason"

    # An explanation for the alarm state, in JSON format.
    member state_reason_data : ::String, "StateReasonData"

    # Tracks the timestamp of any state update, even if `StateValue` doesn't
    # change.
    member state_updated_timestamp : ::Time, "StateUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The state value for the alarm.
    member state_value : (AWS::CloudWatch::StateValue | ::String), "StateValue", converter: AWS::CloudWatch::Converters::StateValue

    # The timestamp of the last change to the alarm's `StateValue`.
    member state_transitioned_timestamp : ::Time, "StateTransitionedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # When the value is `ALARM`, it means that the actions are suppressed
    # because the suppressor alarm is in `ALARM` When the value is
    # `WaitPeriod`, it means that the actions are suppressed because the
    # composite alarm is waiting for the suppressor alarm to go into into
    # the `ALARM` state. The maximum waiting time is as specified in
    # `ActionsSuppressorWaitPeriod`. After this time, the composite alarm
    # performs its actions. When the value is `ExtensionPeriod`, it means
    # that the actions are suppressed because the composite alarm is waiting
    # after the suppressor alarm went out of the `ALARM` state. The maximum
    # waiting time is as specified in `ActionsSuppressorExtensionPeriod`.
    # After this time, the composite alarm performs its actions.
    member actions_suppressed_by : (AWS::CloudWatch::ActionsSuppressedBy | ::String), "ActionsSuppressedBy", converter: AWS::CloudWatch::Converters::ActionsSuppressedBy

    # Captures the reason for action suppression.
    member actions_suppressed_reason : ::String, "ActionsSuppressedReason"

    # Actions will be suppressed if the suppressor alarm is in the `ALARM`
    # state. `ActionsSuppressor` can be an AlarmName or an Amazon Resource
    # Name (ARN) from an existing alarm.
    member actions_suppressor : ::String, "ActionsSuppressor"

    # The maximum time in seconds that the composite alarm waits for the
    # suppressor alarm to go into the `ALARM` state. After this time, the
    # composite alarm performs its actions.
    #
    # **Important:**
    #
    # `WaitPeriod` is required only when `ActionsSuppressor` is specified.
    member actions_suppressor_wait_period : ::Int32, "ActionsSuppressorWaitPeriod"

    # The maximum time in seconds that the composite alarm waits after
    # suppressor alarm goes out of the `ALARM` state. After this time, the
    # composite alarm performs its actions.
    #
    # **Important:**
    #
    # `ExtensionPeriod` is required only when `ActionsSuppressor` is
    # specified.
    member actions_suppressor_extension_period : ::Int32, "ActionsSuppressorExtensionPeriod"

    # Settings that change the content of the notifications and events that
    # the alarm sends when its state changes. These settings apply to the
    # alarm's actions, whichever state triggers them.
    member action_configuration : AWS::CloudWatch::ActionConfiguration, "ActionConfiguration"

    define_shape_methods
  end

  struct ConcurrentModificationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # More than one process tried to modify a resource at the same time.
  class ConcurrentModificationException < ServiceError
    cbor_error ConcurrentModificationExceptionPayload, message: message
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # This operation attempted to create a resource that already exists.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  # Specifies the resource ARN and optional metric selections for a
  # `CreateResourceMetricsConfiguration` request.
  class CreateResourceMetricsConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services resource to
    # enable detailed monitoring for.
    member resource_arn : ::String, "ResourceArn", required: true

    # Specifies which metrics Amazon CloudWatch collects for the resource.
    # If you omit this parameter, Amazon CloudWatch collects all available
    # detailed metrics for the resource.
    member metric_selections : ::Array(AWS::CloudWatch::ResourceMetricSelection), "MetricSelections"

    define_shape_methods
  end

  # Returns the newly created resource metrics configuration.
  class CreateResourceMetricsConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource metrics configuration that was created by this operation.
    member resource_metrics_configuration : AWS::CloudWatch::ResourceMetricsConfiguration, "ResourceMetricsConfiguration", required: true

    define_shape_methods
  end

  # Represents a specific dashboard.
  class DashboardEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the dashboard.
    member dashboard_name : ::String, "DashboardName"

    # The Amazon Resource Name (ARN) of the dashboard.
    member dashboard_arn : ::String, "DashboardArn"

    # The time stamp of when the dashboard was last modified, either by an
    # API call or through the console. This number is expressed as the
    # number of milliseconds since Jan 1, 1970 00:00:00 UTC.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::EpochSecondsConverter

    # The size of the dashboard, in bytes.
    member size : ::Int64, "Size"

    define_shape_methods
  end

  struct DashboardInvalidInputErrorPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    member dashboard_validation_messages : ::Array(AWS::CloudWatch::DashboardValidationMessage), "dashboardValidationMessages"

    define_shape_methods
  end

  # Some part of the dashboard data is invalid.
  class DashboardInvalidInputError < ServiceError
    cbor_error DashboardInvalidInputErrorPayload, message: message
  end

  struct DashboardNotFoundErrorPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified dashboard does not exist.
  class DashboardNotFoundError < ServiceError
    cbor_error DashboardNotFoundErrorPayload, message: message
  end

  # An error or warning for the operation.
  class DashboardValidationMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The data path related to the message.
    member data_path : ::String, "DataPath"

    # A message describing the error or warning.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Encapsulates the statistical data that CloudWatch computes from metric
  # data.
  class Datapoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The time stamp used for the data point.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The number of metric values that contributed to the aggregate value of
    # this data point.
    member sample_count : ::Float64, "SampleCount", converter: AWS::JSON::Float64Converter

    # The average of the metric values that correspond to the data point.
    member average : ::Float64, "Average", converter: AWS::JSON::Float64Converter

    # The sum of the metric values for the data point.
    member sum : ::Float64, "Sum", converter: AWS::JSON::Float64Converter

    # The minimum metric value for the data point.
    member minimum : ::Float64, "Minimum", converter: AWS::JSON::Float64Converter

    # The maximum metric value for the data point.
    member maximum : ::Float64, "Maximum", converter: AWS::JSON::Float64Converter

    # The standard unit for the data point.
    member unit : (AWS::CloudWatch::StandardUnit | ::String), "Unit", converter: AWS::CloudWatch::Converters::StandardUnit

    # The percentile statistic for the data point.
    member extended_statistics : ::Hash(::String, ::Float64), "ExtendedStatistics", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    define_shape_methods
  end

  class DeleteAlarmMuteRuleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the alarm mute rule to delete.
    member alarm_mute_rule_name : ::String, "AlarmMuteRuleName", required: true

    define_shape_methods
  end

  class DeleteAlarmsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The alarms to be deleted. Do not enclose the alarm names in quote
    # marks.
    member alarm_names : ::Array(::String), "AlarmNames", required: true

    define_shape_methods
  end

  class DeleteAnomalyDetectorRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the unique identifier of the anomaly detector to delete. If
    # you specify this parameter, you do not need to specify a metric to
    # identify the detector.
    member anomaly_detector_id : ::String, "AnomalyDetectorId"

    # **Deprecated.** Use SingleMetricAnomalyDetector.
    #
    # The namespace associated with the anomaly detection model to delete.
    member namespace : ::String, "Namespace"

    # **Deprecated.** Use SingleMetricAnomalyDetector.
    #
    # The metric name associated with the anomaly detection model to delete.
    member metric_name : ::String, "MetricName"

    # **Deprecated.** Use SingleMetricAnomalyDetector.
    #
    # The metric dimensions associated with the anomaly detection model to
    # delete.
    member dimensions : ::Array(AWS::CloudWatch::Dimension), "Dimensions"

    # **Deprecated.** Use SingleMetricAnomalyDetector.
    #
    # The statistic associated with the anomaly detection model to delete.
    member stat : ::String, "Stat"

    # A single metric anomaly detector to be deleted.
    #
    # When using `SingleMetricAnomalyDetector`, you cannot include the
    # following parameters in the same operation:
    #
    # - `Dimensions`,
    # - `MetricName`
    # - `Namespace`
    # - `Stat`
    # - the `MetricMathAnomalyDetector` parameters of
    #   `DeleteAnomalyDetectorInput`
    #
    # Instead, specify the single metric anomaly detector attributes as part
    # of the `SingleMetricAnomalyDetector` property.
    member single_metric_anomaly_detector : AWS::CloudWatch::SingleMetricAnomalyDetector, "SingleMetricAnomalyDetector"

    # The metric math anomaly detector to be deleted.
    #
    # When using `MetricMathAnomalyDetector`, you cannot include following
    # parameters in the same operation:
    #
    # - `Dimensions`,
    # - `MetricName`
    # - `Namespace`
    # - `Stat`
    # - the `SingleMetricAnomalyDetector` parameters of
    #   `DeleteAnomalyDetectorInput`
    #
    # Instead, specify the metric math anomaly detector attributes as part
    # of the `MetricMathAnomalyDetector` property.
    member metric_math_anomaly_detector : AWS::CloudWatch::MetricMathAnomalyDetector, "MetricMathAnomalyDetector"

    define_shape_methods
  end

  class DeleteAnomalyDetectorResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteDashboardsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The dashboards to be deleted. This parameter is required.
    member dashboard_names : ::Array(::String), "DashboardNames", required: true

    define_shape_methods
  end

  class DeleteDashboardsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteInsightRulesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array of the rule names to delete. If you need to find out the
    # names of your rules, use
    # [DescribeInsightRules](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_DescribeInsightRules.html).
    member rule_names : ::Array(::String), "RuleNames", required: true

    define_shape_methods
  end

  class DeleteInsightRulesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array listing the rules that could not be deleted. You cannot
    # delete built-in rules.
    member failures : ::Array(AWS::CloudWatch::PartialFailure), "Failures"

    define_shape_methods
  end

  class DeleteMetricDataQueryDefinitionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the metric data query definition to delete.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DeleteMetricDataQueryDefinitionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteMetricStreamRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the metric stream to delete.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteMetricStreamResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Specifies the resource ARN for a `DeleteResourceMetricsConfiguration`
  # request.
  class DeleteResourceMetricsConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services resource to
    # delete the resource metrics configuration for.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  # No data is returned.
  class DeleteResourceMetricsConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeAlarmContributorsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the alarm for which to retrieve contributor information.
    member alarm_name : ::String, "AlarmName", required: true

    # The token returned by a previous call to indicate that there is more
    # data available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAlarmContributorsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of alarm contributors that provide details about the individual
    # time series contributing to the alarm's state.
    member alarm_contributors : ::Array(AWS::CloudWatch::AlarmContributor), "AlarmContributors", required: true

    # The token that marks the start of the next batch of returned results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAlarmHistoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the alarm.
    member alarm_name : ::String, "AlarmName"

    # The unique identifier of a specific alarm contributor to filter the
    # alarm history results.
    member alarm_contributor_id : ::String, "AlarmContributorId"

    # Use this parameter to specify whether you want the operation to return
    # metric alarms, composite alarms, or log alarms. If you omit this
    # parameter, only metric alarms are returned.
    member alarm_types : ::Array((AWS::CloudWatch::AlarmType | ::String)), "AlarmTypes", converter: ::JSON::ArrayConverter(AWS::CloudWatch::Converters::AlarmType)

    # The type of alarm histories to retrieve.
    member history_item_type : (AWS::CloudWatch::HistoryItemType | ::String), "HistoryItemType", converter: AWS::CloudWatch::Converters::HistoryItemType

    # The starting date to retrieve alarm history.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter

    # The ending date to retrieve alarm history.
    member end_date : ::Time, "EndDate", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of alarm history records to retrieve.
    member max_records : ::Int32, "MaxRecords"

    # The token returned by a previous call to indicate that there is more
    # data available.
    member next_token : ::String, "NextToken"

    # Specified whether to return the newest or oldest alarm history first.
    # Specify `TimestampDescending` to have the newest event history
    # returned first, and specify `TimestampAscending` to have the oldest
    # history returned first.
    member scan_by : (AWS::CloudWatch::ScanBy | ::String), "ScanBy", converter: AWS::CloudWatch::Converters::ScanBy

    define_shape_methods
  end

  class DescribeAlarmHistoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The alarm histories, in JSON format.
    member alarm_history_items : ::Array(AWS::CloudWatch::AlarmHistoryItem), "AlarmHistoryItems"

    # The token that marks the start of the next batch of returned results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAlarmsForMetricRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the metric.
    member metric_name : ::String, "MetricName", required: true

    # **Required.**
    # The namespace of the metric.
    member namespace : ::String, "Namespace", required: true

    # The statistic for the metric, other than percentiles. For percentile
    # statistics, use `ExtendedStatistics`.
    member statistic : (AWS::CloudWatch::Statistic | ::String), "Statistic", converter: AWS::CloudWatch::Converters::Statistic

    # The percentile statistic for the metric. Specify a value between p0.0
    # and p100.
    member extended_statistic : ::String, "ExtendedStatistic"

    # The dimensions associated with the metric. If the metric has any
    # associated dimensions, you must specify them in order for the call to
    # succeed.
    member dimensions : ::Array(AWS::CloudWatch::Dimension), "Dimensions"

    # The period, in seconds, over which the statistic is applied.
    member period : ::Int32, "Period"

    # The unit for the metric.
    member unit : (AWS::CloudWatch::StandardUnit | ::String), "Unit", converter: AWS::CloudWatch::Converters::StandardUnit

    define_shape_methods
  end

  class DescribeAlarmsForMetricResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The information for each alarm with the specified metric.
    member metric_alarms : ::Array(AWS::CloudWatch::MetricAlarm), "MetricAlarms"

    define_shape_methods
  end

  class DescribeAlarmsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The names of the alarms to retrieve information about.
    member alarm_names : ::Array(::String), "AlarmNames"

    # An alarm name prefix. If you specify this parameter, you receive
    # information about all alarms that have names that start with this
    # prefix.
    #
    # If this parameter is specified, you cannot specify `AlarmNames`.
    member alarm_name_prefix : ::String, "AlarmNamePrefix"

    # Use this parameter to specify whether you want the operation to return
    # metric alarms, composite alarms, or log alarms. If you omit this
    # parameter, only metric alarms are returned, even if composite alarms
    # or log alarms exist in the account.
    #
    # For example, if you omit this parameter or specify `MetricAlarms`, the
    # operation returns only a list of metric alarms. It does not return any
    # composite alarms or log alarms, even if they exist in the account.
    #
    # If you specify `CompositeAlarms`, the operation returns only a list of
    # composite alarms, and does not return any metric alarms or log alarms.
    #
    # If you specify `LogAlarms`, the operation returns only a list of log
    # alarms, and does not return any metric alarms or composite alarms.
    member alarm_types : ::Array((AWS::CloudWatch::AlarmType | ::String)), "AlarmTypes", converter: ::JSON::ArrayConverter(AWS::CloudWatch::Converters::AlarmType)

    # If you use this parameter and specify the name of a composite alarm,
    # the operation returns information about the "children" alarms of the
    # alarm you specify. These are the metric alarms and composite alarms
    # referenced in the `AlarmRule` field of the composite alarm that you
    # specify in `ChildrenOfAlarmName`. Information about the composite
    # alarm that you name in `ChildrenOfAlarmName` is not returned.
    #
    # If you specify `ChildrenOfAlarmName`, you cannot specify any other
    # parameters in the request except for `MaxRecords` and `NextToken`. If
    # you do so, you receive a validation error.
    #
    # **Note:**
    #
    # Only the `Alarm Name`, `ARN`, `StateValue`
    # (OK/ALARM/INSUFFICIENT_DATA), and `StateUpdatedTimestamp` information
    # are returned by this operation when you use this parameter. To get
    # complete information about these alarms, perform another
    # `DescribeAlarms` operation and specify the parent alarm names in the
    # `AlarmNames` parameter.
    member children_of_alarm_name : ::String, "ChildrenOfAlarmName"

    # If you use this parameter and specify the name of a metric or
    # composite alarm, the operation returns information about the "parent"
    # alarms of the alarm you specify. These are the composite alarms that
    # have `AlarmRule` parameters that reference the alarm named in
    # `ParentsOfAlarmName`. Information about the alarm that you specify in
    # `ParentsOfAlarmName` is not returned.
    #
    # If you specify `ParentsOfAlarmName`, you cannot specify any other
    # parameters in the request except for `MaxRecords` and `NextToken`. If
    # you do so, you receive a validation error.
    #
    # **Note:**
    #
    # Only the Alarm Name and ARN are returned by this operation when you
    # use this parameter. To get complete information about these alarms,
    # perform another `DescribeAlarms` operation and specify the parent
    # alarm names in the `AlarmNames` parameter.
    member parents_of_alarm_name : ::String, "ParentsOfAlarmName"

    # Specify this parameter to receive information only about alarms that
    # are currently in the state that you specify.
    member state_value : (AWS::CloudWatch::StateValue | ::String), "StateValue", converter: AWS::CloudWatch::Converters::StateValue

    # Use this parameter to filter the results of the operation to only
    # those alarms that use a certain alarm action. For example, you could
    # specify the ARN of an SNS topic to find all alarms that send
    # notifications to that topic.
    member action_prefix : ::String, "ActionPrefix"

    # The maximum number of alarm descriptions to retrieve.
    member max_records : ::Int32, "MaxRecords"

    # The token returned by a previous call to indicate that there is more
    # data available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAlarmsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The information about any composite alarms returned by the operation.
    member composite_alarms : ::Array(AWS::CloudWatch::CompositeAlarm), "CompositeAlarms"

    # The information about any metric alarms returned by the operation.
    member metric_alarms : ::Array(AWS::CloudWatch::MetricAlarm), "MetricAlarms"

    # The information about any log alarms returned by the operation.
    member log_alarms : ::Array(AWS::CloudWatch::LogAlarm), "LogAlarms"

    # The token that marks the start of the next batch of returned results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAnomalyDetectorsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the unique identifiers of the anomaly detectors to describe.
    # You can specify up to 50 identifiers. If you specify this parameter,
    # you cannot also specify the `Namespace`, `MetricName`, `Dimensions`,
    # or `AnomalyDetectorTypes` metric filters.
    member anomaly_detector_ids : ::Array(::String), "AnomalyDetectorIds"

    # Use the token returned by the previous operation to request the next
    # page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in one operation. The maximum
    # value that you can specify is 100.
    #
    # To retrieve the remaining results, make another call with the returned
    # `NextToken` value.
    member max_results : ::Int32, "MaxResults"

    # Limits the results to only the anomaly detection models that are
    # associated with the specified namespace.
    member namespace : ::String, "Namespace"

    # Limits the results to only the anomaly detection models that are
    # associated with the specified metric name. If there are multiple
    # metrics with this name in different namespaces that have anomaly
    # detection models, they're all returned.
    member metric_name : ::String, "MetricName"

    # Limits the results to only the anomaly detection models that are
    # associated with the specified metric dimensions. If there are multiple
    # metrics that have these dimensions and have anomaly detection models
    # associated, they're all returned.
    member dimensions : ::Array(AWS::CloudWatch::Dimension), "Dimensions"

    # The anomaly detector types to request when using
    # `DescribeAnomalyDetectorsInput`. If empty, defaults to
    # `SINGLE_METRIC`.
    member anomaly_detector_types : ::Array((AWS::CloudWatch::AnomalyDetectorType | ::String)), "AnomalyDetectorTypes", converter: ::JSON::ArrayConverter(AWS::CloudWatch::Converters::AnomalyDetectorType)

    define_shape_methods
  end

  class DescribeAnomalyDetectorsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of anomaly detection models returned by the operation.
    member anomaly_detectors : ::Array(AWS::CloudWatch::AnomalyDetector), "AnomalyDetectors"

    # A token that you can use in a subsequent operation to retrieve the
    # next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeInsightRulesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Include this value, if it was returned by the previous operation, to
    # get the next set of rules.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in one operation. If you omit
    # this parameter, the default of 500 is used.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeInsightRulesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If this parameter is present, it is a token that marks the start of
    # the next batch of returned results.
    member next_token : ::String, "NextToken"

    # The rules returned by the operation.
    member insight_rules : ::Array(AWS::CloudWatch::InsightRule), "InsightRules"

    define_shape_methods
  end

  # A dimension is a name/value pair that is part of the identity of a
  # metric. Because dimensions are part of the unique identifier for a
  # metric, whenever you add a unique name/value pair to one of your
  # metrics, you are creating a new variation of that metric. For example,
  # many Amazon EC2 metrics publish `InstanceId` as a dimension name, and
  # the actual instance ID as the value for that dimension.
  #
  # You can assign up to 30 dimensions to a metric.
  class Dimension
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the dimension. Dimension names must contain only ASCII
    # characters, must include at least one non-whitespace character, and
    # cannot start with a colon (`:`). ASCII control characters are not
    # supported as part of dimension names.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value of the dimension. Dimension values must contain only ASCII
    # characters and must include at least one non-whitespace character.
    # ASCII control characters are not supported as part of dimension
    # values.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Represents filters for a dimension.
  class DimensionFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The dimension name to be matched.
    member name : ::String, "Name", required: true

    # The value of the dimension to be matched.
    member value : ::String, "Value"

    define_shape_methods
  end

  class DisableAlarmActionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The names of the alarms.
    member alarm_names : ::Array(::String), "AlarmNames", required: true

    define_shape_methods
  end

  class DisableInsightRulesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array of the rule names to disable. If you need to find out the
    # names of your rules, use
    # [DescribeInsightRules](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_DescribeInsightRules.html).
    member rule_names : ::Array(::String), "RuleNames", required: true

    define_shape_methods
  end

  class DisableInsightRulesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array listing the rules that could not be disabled. You cannot
    # disable built-in rules.
    member failures : ::Array(AWS::CloudWatch::PartialFailure), "Failures"

    define_shape_methods
  end

  class DisassociateDatasetKmsKeyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the identifier of the dataset from which to remove the KMS
    # key association. For the `default` dataset, you can specify either
    # `default` or the full dataset Amazon Resource Name (ARN) in the format
    # `arn:aws:cloudwatch:Region:account-id:dataset/default`.
    member dataset_identifier : ::String, "DatasetIdentifier", required: true

    define_shape_methods
  end

  class DisassociateDatasetKmsKeyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class EnableAlarmActionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The names of the alarms.
    member alarm_names : ::Array(::String), "AlarmNames", required: true

    define_shape_methods
  end

  class EnableInsightRulesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array of the rule names to enable. If you need to find out the
    # names of your rules, use
    # [DescribeInsightRules](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_DescribeInsightRules.html).
    member rule_names : ::Array(::String), "RuleNames", required: true

    define_shape_methods
  end

  class EnableInsightRulesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array listing the rules that could not be enabled. You cannot
    # disable or enable built-in rules.
    member failures : ::Array(AWS::CloudWatch::PartialFailure), "Failures"

    define_shape_methods
  end

  # An entity associated with metrics, to allow for finding related
  # telemetry. An entity is typically a resource or service within your
  # system. For example, metrics from an Amazon EC2 instance could be
  # associated with that instance as the entity. Similarly, metrics from a
  # service that you own could be associated with that service as the
  # entity.
  class Entity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The attributes of the entity which identify the specific entity, as a
    # list of key-value pairs. Entities with the same `KeyAttributes` are
    # considered to be the same entity. For an entity to be valid, the
    # `KeyAttributes` must exist and be formatted correctly.
    #
    # There are five allowed attributes (key names): `Type`, `ResourceType`,
    # `Identifier`, `Name`, and `Environment`.
    #
    # For details about how to use the key attributes to specify an entity,
    # see [How to add related information to
    # telemetry](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/adding-your-own-related-telemetry.html)
    # in the *CloudWatch User Guide*.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes"

    # Additional attributes of the entity that are not used to specify the
    # identity of the entity. A list of key-value pairs.
    #
    # For details about how to use the attributes, see [How to add related
    # information to
    # telemetry](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/adding-your-own-related-telemetry.html)
    # in the *CloudWatch User Guide*.
    member attributes : ::Hash(::String, ::String), "Attributes"

    define_shape_methods
  end

  # A set of metrics that are associated with an entity, such as a specific
  # service or resource. Contains the entity and the list of metric data
  # associated with it.
  class EntityMetricData
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The entity associated with the metrics.
    member entity : AWS::CloudWatch::Entity, "Entity"

    # The metric data.
    member metric_data : ::Array(AWS::CloudWatch::MetricDatum), "MetricData"

    define_shape_methods
  end

  # The evaluation criteria for an alarm. This is a union type that currently
  # supports `PromQLCriteria`.
  module EvaluationCriteria
    module Readers
      define_variant_readers(
        {as_prom_ql_criteria, Variants::PromQLCriteria, AWS::CloudWatch::AlarmPromQLCriteria},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The PromQL criteria for the alarm evaluation.
      class PromQLCriteria
        getter value : AWS::CloudWatch::AlarmPromQLCriteria

        def initialize(@value : AWS::CloudWatch::AlarmPromQLCriteria)
        end

        include Readers
        override_variant_reader(as_prom_ql_criteria, AWS::CloudWatch::AlarmPromQLCriteria)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("PromQLCriteria")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::PromQLCriteria | Unknown

    define_variant_factories(
      {prom_ql_criteria, PromQLCriteria, AWS::CloudWatch::AlarmPromQLCriteria},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "PromQLCriteria" then Variants::PromQLCriteria.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatch::AlarmPromQLCriteria))
                 else                       (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("EvaluationCriteria", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("EvaluationCriteria", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::EvaluationState, EvaluationState,
    {PartialData, "PARTIAL_DATA", ""},
    {EvaluationFailure, "EVALUATION_FAILURE", ""},
    {EvaluationError, "EVALUATION_ERROR", ""},
  )

  # The evaluation window that an alarm uses to select the range of metric
  # data that it evaluates each time it runs. This is a union type. Set
  # exactly one of its members, `SlidingWindow` or `WallClockWindow`. If you
  # don't set `EvaluationWindow`, the alarm uses a `SlidingWindow` by default.
  #
  # For more information, see [Alarm evaluation
  # windows](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/alarm-evaluation-window.html)
  # in the *CloudWatch User Guide*.
  module EvaluationWindow
    module Readers
      define_variant_readers(
        {as_wall_clock_window, Variants::WallClockWindow, AWS::CloudWatch::WallClockWindow},
        {as_sliding_window, Variants::SlidingWindow, AWS::CloudWatch::SlidingWindow},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A wall clock window, which aligns the evaluated range to fixed clock
      # boundaries that match the alarm's period, such as the top of the hour,
      # midnight, or the start of the calendar week.
      class WallClockWindow
        getter value : AWS::CloudWatch::WallClockWindow

        def initialize(@value : AWS::CloudWatch::WallClockWindow)
        end

        include Readers
        override_variant_reader(as_wall_clock_window, AWS::CloudWatch::WallClockWindow)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("WallClockWindow")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A sliding window, which advances each time the alarm is evaluated,
      # forming a rolling time window. This is the default evaluation window.
      class SlidingWindow
        getter value : AWS::CloudWatch::SlidingWindow

        def initialize(@value : AWS::CloudWatch::SlidingWindow)
        end

        include Readers
        override_variant_reader(as_sliding_window, AWS::CloudWatch::SlidingWindow)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("SlidingWindow")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::WallClockWindow | Variants::SlidingWindow | Unknown

    define_variant_factories(
      {wall_clock_window, WallClockWindow, AWS::CloudWatch::WallClockWindow},
      {sliding_window, SlidingWindow, AWS::CloudWatch::SlidingWindow},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "WallClockWindow" then Variants::WallClockWindow.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatch::WallClockWindow))
                 when "SlidingWindow"   then Variants::SlidingWindow.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatch::SlidingWindow))
                 else                        (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("EvaluationWindow", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("EvaluationWindow", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  class GetAlarmMuteRuleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the alarm mute rule to retrieve.
    member alarm_mute_rule_name : ::String, "AlarmMuteRuleName", required: true

    define_shape_methods
  end

  class GetAlarmMuteRuleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the alarm mute rule.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the alarm mute rule.
    member alarm_mute_rule_arn : ::String, "AlarmMuteRuleArn"

    # The description of the alarm mute rule.
    member description : ::String, "Description"

    # The configuration that defines when and how long alarms are muted.
    member rule : AWS::CloudWatch::Rule, "Rule"

    # Specifies which alarms this rule applies to.
    member mute_targets : AWS::CloudWatch::MuteTargets, "MuteTargets"

    # The date and time when the mute rule becomes active. If not set, the
    # rule is active immediately.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the mute rule expires and is no longer
    # evaluated.
    member expire_date : ::Time, "ExpireDate", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the alarm mute rule. Valid values are
    # `SCHEDULED`, `ACTIVE`, or `EXPIRED`.
    member status : (AWS::CloudWatch::AlarmMuteRuleStatus | ::String), "Status", converter: AWS::CloudWatch::Converters::AlarmMuteRuleStatus

    # The date and time when the mute rule was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the mute rule is one-time or recurring. Valid values
    # are `ONE_TIME` or `RECURRING`.
    member mute_type : ::String, "MuteType"

    define_shape_methods
  end

  class GetDashboardRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the dashboard to be described.
    member dashboard_name : ::String, "DashboardName", required: true

    define_shape_methods
  end

  class GetDashboardResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the dashboard.
    member dashboard_arn : ::String, "DashboardArn"

    # The detailed information about the dashboard, including what widgets
    # are included and their location on the dashboard. For more information
    # about the `DashboardBody` syntax, see [Dashboard Body Structure and
    # Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Dashboard-Body-Structure.html).
    member dashboard_body : ::String, "DashboardBody"

    # The name of the dashboard.
    member dashboard_name : ::String, "DashboardName"

    define_shape_methods
  end

  class GetDatasetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the identifier of the dataset to retrieve. For the `default`
    # dataset, you can specify either `default` or the full dataset Amazon
    # Resource Name (ARN) in the format
    # `arn:aws:cloudwatch:Region:account-id:dataset/default`.
    member dataset_identifier : ::String, "DatasetIdentifier", required: true

    define_shape_methods
  end

  class GetDatasetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Returns the identifier of the dataset.
    member dataset_id : ::String, "DatasetId", required: true

    # **Required.**
    # Returns the Amazon Resource Name (ARN) of the dataset, in the format
    # `arn:aws:cloudwatch:Region:account-id:dataset/dataset-id`.
    member arn : ::String, "Arn", required: true

    # Returns the Amazon Resource Name (ARN) of the customer managed Amazon
    # Web Services KMS key that is currently associated with the dataset, if
    # any. If the dataset is not associated with a customer managed KMS key,
    # this field is not included in the response and the dataset is
    # encrypted at rest using an Amazon Web Services owned key.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  class GetInsightRuleReportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the rule that you want to see data from.
    member rule_name : ::String, "RuleName", required: true

    # **Required.**
    # The start time of the data to use in the report. When used in a raw
    # HTTP Query API, it is formatted as `yyyy-MM-dd'T'HH:mm:ss`. For
    # example, `2019-07-01T23:59:59`.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end time of the data to use in the report. When used in a raw HTTP
    # Query API, it is formatted as `yyyy-MM-dd'T'HH:mm:ss`. For example,
    # `2019-07-01T23:59:59`.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The period, in seconds, to use for the statistics in the
    # `InsightRuleMetricDatapoint` results.
    member period : ::Int32, "Period", required: true

    # The maximum number of contributors to include in the report. The range
    # is 1 to 100. If you omit this, the default of 10 is used.
    member max_contributor_count : ::Int32, "MaxContributorCount"

    # Specifies which metrics to use for aggregation of contributor values
    # for the report. You can specify one or more of the following metrics:
    #
    # - `UniqueContributors` -- the number of unique contributors for each
    #   data point.
    # - `MaxContributorValue` -- the value of the top contributor for each
    #   data point. The identity of the contributor might change for each
    #   data point in the graph. If this rule aggregates by COUNT, the top
    #   contributor for each data point is the contributor with the most
    #   occurrences in that period. If the rule aggregates by SUM, the top
    #   contributor is the contributor with the highest sum in the log field
    #   specified by the rule's `Value`, during that period.
    # - `SampleCount` -- the number of data points matched by the rule.
    # - `Sum` -- the sum of the values from all contributors during the time
    #   period represented by that data point.
    # - `Minimum` -- the minimum value from a single observation during the
    #   time period represented by that data point.
    # - `Maximum` -- the maximum value from a single observation during the
    #   time period represented by that data point.
    # - `Average` -- the average value from all contributors during the time
    #   period represented by that data point.
    member metrics : ::Array(::String), "Metrics"

    # Determines what statistic to use to rank the contributors. Valid
    # values are `Sum` and `Maximum`.
    member order_by : ::String, "OrderBy"

    define_shape_methods
  end

  class GetInsightRuleReportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of the strings used as the keys for this rule. The keys are
    # the dimensions used to classify contributors. If the rule contains
    # more than one key, then each unique combination of values for the keys
    # is counted as a unique contributor.
    member key_labels : ::Array(::String), "KeyLabels"

    # Specifies whether this rule aggregates contributor data by COUNT or
    # SUM.
    member aggregation_statistic : ::String, "AggregationStatistic"

    # The sum of the values from all individual contributors that match the
    # rule.
    member aggregate_value : ::Float64, "AggregateValue", converter: AWS::JSON::Float64Converter

    # An approximate count of the unique contributors found by this rule in
    # this time period.
    member approximate_unique_count : ::Int64, "ApproximateUniqueCount"

    # An array of the unique contributors found by this rule in this time
    # period. If the rule contains multiple keys, each combination of values
    # for the keys counts as a unique contributor.
    member contributors : ::Array(AWS::CloudWatch::InsightRuleContributor), "Contributors"

    # A time series of metric data points that matches the time period in
    # the rule request.
    member metric_datapoints : ::Array(AWS::CloudWatch::InsightRuleMetricDatapoint), "MetricDatapoints"

    define_shape_methods
  end

  class GetMetricDataRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The metric queries to be returned. A single `GetMetricData` call can
    # include as many as 500 `MetricDataQuery` structures. Each of these
    # structures can specify either a metric to retrieve, a Metrics Insights
    # query, or a math expression to perform on retrieved data.
    member metric_data_queries : ::Array(AWS::CloudWatch::MetricDataQuery), "MetricDataQueries", required: true

    # **Required.**
    # The time stamp indicating the earliest data to be returned.
    #
    # The value specified is inclusive; results include data points with the
    # specified time stamp.
    #
    # CloudWatch rounds the specified time stamp as follows:
    #
    # - Start time less than 15 days ago - Round down to the nearest whole
    #   minute. For example, 12:32:34 is rounded down to 12:32:00.
    # - Start time between 15 and 63 days ago - Round down to the nearest
    #   5-minute clock interval. For example, 12:32:34 is rounded down to
    #   12:30:00.
    # - Start time greater than 63 days ago - Round down to the nearest
    #   1-hour clock interval. For example, 12:32:34 is rounded down to
    #   12:00:00.
    #
    # If you set `Period` to 5, 10, 20, or 30, the start time of your
    # request is rounded down to the nearest time that corresponds to even
    # 5-, 10-, 20-, or 30-second divisions of a minute. For example, if you
    # make a query at (HH:mm:ss) 01:05:23 for the previous 10-second period,
    # the start time of your request is rounded down and you receive data
    # from 01:05:10 to 01:05:20. If you make a query at 15:07:17 for the
    # previous 5 minutes of data, using a period of 5 seconds, you receive
    # data timestamped between 15:02:15 and 15:07:15.
    #
    # For better performance, specify `StartTime` and `EndTime` values that
    # align with the value of the metric's `Period` and sync up with the
    # beginning and end of an hour. For example, if the `Period` of a metric
    # is 5 minutes, specifying 12:05 or 12:30 as `StartTime` can get a
    # faster response from CloudWatch than setting 12:07 or 12:29 as the
    # `StartTime`.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time stamp indicating the latest data to be returned.
    #
    # The value specified is exclusive; results include data points up to
    # the specified time stamp.
    #
    # For better performance, specify `StartTime` and `EndTime` values that
    # align with the value of the metric's `Period` and sync up with the
    # beginning and end of an hour. For example, if the `Period` of a metric
    # is 5 minutes, specifying 12:05 or 12:30 as `EndTime` can get a faster
    # response from CloudWatch than setting 12:07 or 12:29 as the `EndTime`.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Include this value, if it was returned by the previous `GetMetricData`
    # operation, to get the next set of data points.
    member next_token : ::String, "NextToken"

    # The order in which data points should be returned.
    # `TimestampDescending` returns the newest data first and paginates when
    # the `MaxDatapoints` limit is reached. `TimestampAscending` returns the
    # oldest data first and paginates when the `MaxDatapoints` limit is
    # reached.
    #
    # If you omit this parameter, the default of `TimestampDescending` is
    # used.
    member scan_by : (AWS::CloudWatch::ScanBy | ::String), "ScanBy", converter: AWS::CloudWatch::Converters::ScanBy

    # The maximum number of data points the request should return before
    # paginating. If you omit this, the default of 100,800 is used.
    member max_datapoints : ::Int32, "MaxDatapoints"

    # This structure includes the `Timezone` parameter, which you can use to
    # specify your time zone so that the labels of returned data display the
    # correct time for your time zone.
    member label_options : AWS::CloudWatch::LabelOptions, "LabelOptions"

    define_shape_methods
  end

  class GetMetricDataResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The metrics that are returned, including the metric name, namespace,
    # and dimensions.
    member metric_data_results : ::Array(AWS::CloudWatch::MetricDataResult), "MetricDataResults"

    # A token that marks the next batch of returned results.
    member next_token : ::String, "NextToken"

    # Contains a message about this `GetMetricData` operation, if the
    # operation results in such a message. An example of a message that
    # might be returned is `Maximum number of allowed metrics exceeded`. If
    # there is a message, as much of the operation as possible is still
    # executed.
    #
    # A message appears here only if it is related to the global
    # `GetMetricData` operation. Any message about a specific metric
    # returned by the operation appears in the `MetricDataResult` object
    # returned for that metric.
    member messages : ::Array(AWS::CloudWatch::MessageData), "Messages"

    define_shape_methods
  end

  class GetMetricDataQueryDefinitionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the metric data query definition to retrieve.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class GetMetricDataQueryDefinitionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the metric data query definition.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the metric data query definition.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The path of the metric data query definition.
    member path : ::String, "Path", required: true

    # **Required.**
    # The query expression.
    member expression : ::String, "Expression", required: true

    # **Required.**
    # The language of the expression. Valid values are the following:
    #
    # - `PROMQL` – A PromQL query.
    # - `SQL` – A CloudWatch Metrics Insights query.
    # - `METRIC_MATH` – A metric math expression.
    member type_ : (AWS::CloudWatch::QueryType | ::String), "Type", converter: AWS::CloudWatch::Converters::QueryType, required: true

    # **Required.**
    # The date and time when you created the metric data query definition.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when you last updated the metric data query
    # definition.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", path="
      @path.inspect(io)
      io << ", expression="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class GetMetricStatisticsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The namespace of the metric, with or without spaces.
    member namespace : ::String, "Namespace", required: true

    # **Required.**
    # The name of the metric, with or without spaces.
    member metric_name : ::String, "MetricName", required: true

    # The dimensions. If the metric contains multiple dimensions, you must
    # include a value for each dimension. CloudWatch treats each unique
    # combination of dimensions as a separate metric. If a specific
    # combination of dimensions was not published, you can't retrieve
    # statistics for it. You must specify the same dimensions that were used
    # when the metrics were created. For an example, see [Dimension
    # Combinations](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html#dimension-combinations)
    # in the *Amazon CloudWatch User Guide*. For more information about
    # specifying dimensions, see [Publishing
    # Metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/publishingMetrics.html)
    # in the *Amazon CloudWatch User Guide*.
    member dimensions : ::Array(AWS::CloudWatch::Dimension), "Dimensions"

    # **Required.**
    # The time stamp that determines the first data point to return. Start
    # times are evaluated relative to the time that CloudWatch receives the
    # request.
    #
    # The value specified is inclusive; results include data points with the
    # specified time stamp. In a raw HTTP query, the time stamp must be in
    # ISO 8601 UTC format (for example, 2016-10-03T23:00:00Z).
    #
    # CloudWatch rounds the specified time stamp as follows:
    #
    # - Start time less than 15 days ago - Round down to the nearest whole
    #   minute. For example, 12:32:34 is rounded down to 12:32:00.
    # - Start time between 15 and 63 days ago - Round down to the nearest
    #   5-minute clock interval. For example, 12:32:34 is rounded down to
    #   12:30:00.
    # - Start time greater than 63 days ago - Round down to the nearest
    #   1-hour clock interval. For example, 12:32:34 is rounded down to
    #   12:00:00.
    #
    # If you set `Period` to 5, 10, 20, or 30, the start time of your
    # request is rounded down to the nearest time that corresponds to even
    # 5-, 10-, 20-, or 30-second divisions of a minute. For example, if you
    # make a query at (HH:mm:ss) 01:05:23 for the previous 10-second period,
    # the start time of your request is rounded down and you receive data
    # from 01:05:10 to 01:05:20. If you make a query at 15:07:17 for the
    # previous 5 minutes of data, using a period of 5 seconds, you receive
    # data timestamped between 15:02:15 and 15:07:15.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time stamp that determines the last data point to return.
    #
    # The value specified is exclusive; results include data points up to
    # the specified time stamp. In a raw HTTP query, the time stamp must be
    # in ISO 8601 UTC format (for example, 2016-10-10T23:00:00Z).
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The granularity, in seconds, of the returned data points. For metrics
    # with regular resolution, a period can be as short as one minute (60
    # seconds) and must be a multiple of 60. For high-resolution metrics
    # that are collected at intervals of less than one minute, the period
    # can be 1, 5, 10, 20, 30, 60, or any multiple of 60. High-resolution
    # metrics are those metrics stored by a `PutMetricData` call that
    # includes a `StorageResolution` of 1 second.
    #
    # If the `StartTime` parameter specifies a time stamp that is greater
    # than 3 hours ago, you must specify the period as follows or no data
    # points in that time range is returned:
    #
    # - Start time between 3 hours and 15 days ago - Use a multiple of 60
    #   seconds (1 minute).
    # - Start time between 15 and 63 days ago - Use a multiple of 300
    #   seconds (5 minutes).
    # - Start time greater than 63 days ago - Use a multiple of 3600 seconds
    #   (1 hour).
    member period : ::Int32, "Period", required: true

    # The metric statistics, other than percentile. For percentile
    # statistics, use `ExtendedStatistics`. When calling
    # `GetMetricStatistics`, you must specify either `Statistics` or
    # `ExtendedStatistics`, but not both.
    member statistics : ::Array((AWS::CloudWatch::Statistic | ::String)), "Statistics", converter: ::JSON::ArrayConverter(AWS::CloudWatch::Converters::Statistic)

    # The percentile statistics. Specify values between p0.0 and p100. When
    # calling `GetMetricStatistics`, you must specify either `Statistics` or
    # `ExtendedStatistics`, but not both. Percentile statistics are not
    # available for metrics when any of the metric values are negative
    # numbers.
    member extended_statistics : ::Array(::String), "ExtendedStatistics"

    # The unit for a given metric. If you omit `Unit`, all data that was
    # collected with any unit is returned, along with the corresponding
    # units that were specified when the data was reported to CloudWatch. If
    # you specify a unit, the operation returns only data that was collected
    # with that unit specified. If you specify a unit that does not match
    # the data collected, the results of the operation are null. CloudWatch
    # does not perform unit conversions.
    member unit : (AWS::CloudWatch::StandardUnit | ::String), "Unit", converter: AWS::CloudWatch::Converters::StandardUnit

    define_shape_methods
  end

  class GetMetricStatisticsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A label for the specified metric.
    member label : ::String, "Label"

    # The data points for the specified metric.
    member datapoints : ::Array(AWS::CloudWatch::Datapoint), "Datapoints"

    define_shape_methods
  end

  class GetMetricStreamRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the metric stream to retrieve information about.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class GetMetricStreamResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the metric stream.
    member arn : ::String, "Arn"

    # The name of the metric stream.
    member name : ::String, "Name"

    # If this array of metric namespaces is present, then these namespaces
    # are the only metric namespaces that are streamed by this metric
    # stream.
    member include_filters : ::Array(AWS::CloudWatch::MetricStreamFilter), "IncludeFilters"

    # If this array of metric namespaces is present, then these namespaces
    # are the only metric namespaces that are not streamed by this metric
    # stream. In this case, all other metric namespaces in the account are
    # streamed by this metric stream.
    member exclude_filters : ::Array(AWS::CloudWatch::MetricStreamFilter), "ExcludeFilters"

    # The ARN of the Amazon Kinesis Data Firehose delivery stream that is
    # used by this metric stream.
    member firehose_arn : ::String, "FirehoseArn"

    # The ARN of the IAM role that is used by this metric stream.
    member role_arn : ::String, "RoleArn"

    # The state of the metric stream. The possible values are `running` and
    # `stopped`.
    member state : ::String, "State"

    # The date that the metric stream was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date of the most recent update to the metric stream's
    # configuration.
    member last_update_date : ::Time, "LastUpdateDate", converter: AWS::JSON::EpochSecondsConverter

    # The output format for the stream. Valid values are `json`,
    # `opentelemetry1.0`, and `opentelemetry0.7`. For more information about
    # metric stream output formats, see [Metric streams output
    # formats](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-metric-streams-formats.html).
    member output_format : (AWS::CloudWatch::MetricStreamOutputFormat | ::String), "OutputFormat", converter: AWS::CloudWatch::Converters::MetricStreamOutputFormat

    # Each entry in this array displays information about one or more
    # metrics that include additional statistics in the metric stream. For
    # more information about the additional statistics, see [CloudWatch
    # statistics
    # definitions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Statistics-definitions.html).
    member statistics_configurations : ::Array(AWS::CloudWatch::MetricStreamStatisticsConfiguration), "StatisticsConfigurations"

    # If this is `true` and this metric stream is in a monitoring account,
    # then the stream includes metrics from source accounts that the
    # monitoring account is linked to.
    member include_linked_accounts_metrics : ::Bool, "IncludeLinkedAccountsMetrics"

    define_shape_methods
  end

  class GetMetricWidgetImageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A JSON string that defines the bitmap graph to be retrieved. The
    # string includes the metrics to include in the graph, statistics,
    # annotations, title, axis limits, and so on. You can include only one
    # `MetricWidget` parameter in each `GetMetricWidgetImage` call.
    #
    # For more information about the syntax of `MetricWidget` see
    # [GetMetricWidgetImage: Metric Widget Structure and
    # Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Metric-Widget-Structure.html).
    #
    # If any metric on the graph could not load all the requested data
    # points, an orange triangle with an exclamation point appears next to
    # the graph legend.
    member metric_widget : ::String, "MetricWidget", required: true

    # The format of the resulting image. Only PNG images are supported.
    #
    # The default is `png`. If you specify `png`, the API returns an HTTP
    # response with the content-type set to `text/xml`. The image data is in
    # a `MetricWidgetImage` field. For example:
    #
    # `>`
    #
    # `iVBORw0KGgoAAAANSUhEUgAAAlgAAAGQEAYAAAAip...`
    #
    # `6f0d4192-4d42-11e8-82c1-f539a07e0e3b`
    #
    # The `image/png` setting is intended only for custom HTTP requests. For
    # most use cases, and all actions using an Amazon Web Services SDK, you
    # should use `png`. If you specify `image/png`, the HTTP response has a
    # content-type set to `image/png`, and the body of the response is a PNG
    # image.
    member output_format : ::String, "OutputFormat"

    define_shape_methods
  end

  class GetMetricWidgetImageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The image of the graph, in the output format specified. The output is
    # base64-encoded.
    member metric_widget_image : ::Bytes, "MetricWidgetImage", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  class GetOTelEnrichmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class GetOTelEnrichmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The status of OTel enrichment for the account. Valid values are
    # `Running` (enrichment is enabled) and `Stopped` (enrichment is
    # disabled).
    member status : (AWS::CloudWatch::OTelEnrichmentStatus | ::String), "Status", converter: AWS::CloudWatch::Converters::OTelEnrichmentStatus, required: true

    # The metric namespaces, and the metric names, that are enriched. This
    # parameter is omitted when enrichment is stopped, and when enrichment
    # is running with no include filters, which means that every supported
    # namespace is in scope.
    member include_filters : ::Array(AWS::CloudWatch::OTelEnrichmentMetricSelector), "IncludeFilters"

    # The metric namespaces, and the metric names, that are left unenriched.
    # This parameter is omitted when enrichment is stopped, and when
    # enrichment is running with no exclude filters, which means that
    # nothing is excluded.
    member exclude_filters : ::Array(AWS::CloudWatch::OTelEnrichmentMetricSelector), "ExcludeFilters"

    # The date and time that enrichment started for the account. This
    # parameter is omitted when enrichment is stopped.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the enrichment configuration for the account
    # was last stored.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether enriched metrics include resource tag labels for the
    # account. This parameter is omitted when enrichment is stopped.
    member enable_tag_enrichment : ::Bool, "EnableTagEnrichment"

    define_shape_methods
  end

  # Specifies the resource ARN for a `GetResourceMetricsConfiguration`
  # request.
  class GetResourceMetricsConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services resource to
    # retrieve the resource metrics configuration for.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  # Returns the current resource metrics configuration for the specified
  # resource.
  class GetResourceMetricsConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource metrics configuration for the specified resource.
    member resource_metrics_configuration : AWS::CloudWatch::ResourceMetricsConfiguration, "ResourceMetricsConfiguration", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::HistoryItemType, HistoryItemType,
    {ConfigurationUpdate, "ConfigurationUpdate", ""},
    {StateUpdate, "StateUpdate", ""},
    {Action, "Action", ""},
    {AlarmContributorStateUpdate, "AlarmContributorStateUpdate", ""},
    {AlarmContributorAction, "AlarmContributorAction", ""},
  )

  # This structure contains the definition for a Contributor Insights rule.
  # For more information about this rule, see[Using Constributor Insights to
  # analyze high-cardinality
  # data](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/ContributorInsights.html)
  # in the *Amazon CloudWatch User Guide*.
  class InsightRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the rule.
    member name : ::String, "Name", required: true

    # **Required.**
    # Indicates whether the rule is enabled or disabled.
    member state : ::String, "State", required: true

    # **Required.**
    # For rules that you create, this is always `{"Name":
    # "CloudWatchLogRule", "Version": 1}`. For managed rules, this is
    # `{"Name": "ServiceLogRule", "Version": 1}`
    member schema : ::String, "Schema", required: true

    # **Required.**
    # The definition of the rule, as a JSON object. The definition contains
    # the keywords used to define contributors, the value to aggregate on if
    # this rule returns a sum instead of a count, and the filters. For
    # details on the valid syntax, see [Contributor Insights Rule
    # Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/ContributorInsights-RuleSyntax.html).
    member definition : ::String, "Definition", required: true

    # An optional built-in rule that Amazon Web Services manages.
    member managed_rule : ::Bool, "ManagedRule"

    # Displays whether the rule is evaluated on the transformed versions of
    # logs, for log groups that have [Log
    # transformation](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation.html)
    # enabled. If this is `false`, log events are evaluated before they are
    # transformed.
    member apply_on_transformed_logs : ::Bool, "ApplyOnTransformedLogs"

    define_shape_methods
  end

  # One of the unique contributors found by a Contributor Insights rule. If
  # the rule contains multiple keys, then a unique contributor is a unique
  # combination of values from all the keys in the rule.
  #
  # If the rule contains a single key, then each unique contributor is each
  # unique value for this key.
  #
  # For more information, see
  # [GetInsightRuleReport](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetInsightRuleReport.html).
  class InsightRuleContributor
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # One of the log entry field keywords that is used to define
    # contributors for this rule.
    member keys : ::Array(::String), "Keys", required: true

    # **Required.**
    # An approximation of the aggregate value that comes from this
    # contributor.
    member approximate_aggregate_value : ::Float64, "ApproximateAggregateValue", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # An array of the data points where this contributor is present. Only
    # the data points when this contributor appeared are included in the
    # array.
    member datapoints : ::Array(AWS::CloudWatch::InsightRuleContributorDatapoint), "Datapoints", required: true

    define_shape_methods
  end

  # One data point related to one contributor.
  #
  # For more information, see
  # [GetInsightRuleReport](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetInsightRuleReport.html)
  # and
  # [InsightRuleContributor](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_InsightRuleContributor.html).
  class InsightRuleContributorDatapoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The timestamp of the data point.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The approximate value that this contributor added during this
    # timestamp.
    member approximate_value : ::Float64, "ApproximateValue", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # One data point from the metric time series returned in a Contributor
  # Insights rule report.
  #
  # For more information, see
  # [GetInsightRuleReport](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetInsightRuleReport.html).
  class InsightRuleMetricDatapoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The timestamp of the data point.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The number of unique contributors who published data during this
    # timestamp.
    #
    # This statistic is returned only if you included it in the `Metrics`
    # array in your request.
    member unique_contributors : ::Float64, "UniqueContributors", converter: AWS::JSON::Float64Converter

    # The maximum value provided by one contributor during this timestamp.
    # Each timestamp is evaluated separately, so the identity of the max
    # contributor could be different for each timestamp.
    #
    # This statistic is returned only if you included it in the `Metrics`
    # array in your request.
    member max_contributor_value : ::Float64, "MaxContributorValue", converter: AWS::JSON::Float64Converter

    # The number of occurrences that matched the rule during this data
    # point.
    #
    # This statistic is returned only if you included it in the `Metrics`
    # array in your request.
    member sample_count : ::Float64, "SampleCount", converter: AWS::JSON::Float64Converter

    # The average value from all contributors during the time period
    # represented by that data point.
    #
    # This statistic is returned only if you included it in the `Metrics`
    # array in your request.
    member average : ::Float64, "Average", converter: AWS::JSON::Float64Converter

    # The sum of the values from all contributors during the time period
    # represented by that data point.
    #
    # This statistic is returned only if you included it in the `Metrics`
    # array in your request.
    member sum : ::Float64, "Sum", converter: AWS::JSON::Float64Converter

    # The minimum value from a single contributor during the time period
    # represented by that data point.
    #
    # This statistic is returned only if you included it in the `Metrics`
    # array in your request.
    member minimum : ::Float64, "Minimum", converter: AWS::JSON::Float64Converter

    # The maximum value from a single occurence from a single contributor
    # during the time period represented by that data point.
    #
    # This statistic is returned only if you included it in the `Metrics`
    # array in your request.
    member maximum : ::Float64, "Maximum", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  struct InternalServiceFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Request processing has failed due to some unknown error, exception, or
  # failure.
  class InternalServiceFault < ServiceError
    cbor_error InternalServiceFaultPayload, message: message
  end

  struct InvalidFormatFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Data was not syntactically valid JSON.
  class InvalidFormatFault < ServiceError
    cbor_error InvalidFormatFaultPayload, message: message
  end

  struct InvalidNextTokenPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The next token specified is invalid.
  class InvalidNextToken < ServiceError
    cbor_error InvalidNextTokenPayload, message: message
  end

  struct InvalidParameterCombinationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Parameters were used together that cannot be used together.
  class InvalidParameterCombinationException < ServiceError
    cbor_error InvalidParameterCombinationExceptionPayload, message: message
  end

  struct InvalidParameterValueExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The value of an input parameter is bad or out-of-range.
  class InvalidParameterValueException < ServiceError
    cbor_error InvalidParameterValueExceptionPayload, message: message
  end

  struct KmsAccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation was denied because either the calling principal lacks the
  # required Amazon Web Services Key Management Service (Amazon Web Services
  # KMS) permission on the key, or the key policy does not grant Amazon
  # CloudWatch the permissions it needs to use the key. Verify that the
  # caller has `kms:Decrypt` permission on the key, and that the key policy
  # grants the CloudWatch service principal the `kms:DescribeKey`,
  # `kms:GenerateDataKey`, `kms:Encrypt`, `kms:Decrypt`, and
  # `kms:ReEncrypt*` permissions described in
  # [AssociateDatasetKmsKey](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_AssociateDatasetKmsKey.html).
  class KmsAccessDeniedException < ServiceError
    cbor_error KmsAccessDeniedExceptionPayload, message: message
  end

  struct KmsKeyDisabledExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified Amazon Web Services Key Management Service (Amazon Web
  # Services KMS) key is disabled or pending deletion. Re-enable the key (or
  # restore it, if it is pending deletion) and retry the operation.
  class KmsKeyDisabledException < ServiceError
    cbor_error KmsKeyDisabledExceptionPayload, message: message
  end

  struct KmsKeyNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified Amazon Web Services Key Management Service (Amazon Web
  # Services KMS) key could not be found. Verify that the key Amazon
  # Resource Name (ARN) is correct, that the key exists, and that it is in
  # the same Amazon Web Services Region as the resource.
  class KmsKeyNotFoundException < ServiceError
    cbor_error KmsKeyNotFoundExceptionPayload, message: message
  end

  # This structure includes the `Timezone` parameter, which you can use to
  # specify your time zone so that the labels that are associated with
  # returned metrics display the correct time for your time zone.
  #
  # The `Timezone` value affects a label only if you have a time-based
  # dynamic expression in the label. For more information about dynamic
  # expressions in labels, see [Using Dynamic
  # Labels](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/graph-dynamic-labels.html).
  class LabelOptions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The time zone to use for metric data return in this operation. The
    # format is `+` or `-` followed by four digits. The first two digits
    # indicate the number of hours ahead or behind of UTC, and the final two
    # digits are the number of minutes. For example, +0130 indicates a time
    # zone that is 1 hour and 30 minutes ahead of UTC. The default is +0000.
    member timezone : ::String, "Timezone"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation exceeded one or more limits.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  struct LimitExceededFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The quota for alarms for this customer has already been reached.
  class LimitExceededFault < ServiceError
    cbor_error LimitExceededFaultPayload, message: message
  end

  class ListAlarmMuteRulesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filter results to show only mute rules that target the specified alarm
    # name.
    member alarm_name : ::String, "AlarmName"

    # Filter results to show only mute rules with the specified statuses.
    # Valid values are `SCHEDULED`, `ACTIVE`, or `EXPIRED`.
    member statuses : ::Array((AWS::CloudWatch::AlarmMuteRuleStatus | ::String)), "Statuses", converter: ::JSON::ArrayConverter(AWS::CloudWatch::Converters::AlarmMuteRuleStatus)

    # The maximum number of mute rules to return in one call. The default is
    # 50.
    member max_records : ::Int32, "MaxRecords"

    # The token returned from a previous call to indicate where to continue
    # retrieving results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAlarmMuteRulesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of alarm mute rule summaries.
    member alarm_mute_rule_summaries : ::Array(AWS::CloudWatch::AlarmMuteRuleSummary), "AlarmMuteRuleSummaries"

    # The token to use when requesting the next set of results. If this
    # field is absent, there are no more results to retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDashboardsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If you specify this parameter, only the dashboards with names starting
    # with the specified string are listed. The maximum length is 255, and
    # valid characters are A-Z, a-z, 0-9, ".", "-", and "_".
    member dashboard_name_prefix : ::String, "DashboardNamePrefix"

    # The token returned by a previous call to indicate that there is more
    # data available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDashboardsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of matching dashboards.
    member dashboard_entries : ::Array(AWS::CloudWatch::DashboardEntry), "DashboardEntries"

    # The token that marks the start of the next batch of returned results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListManagedInsightRulesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of an Amazon Web Services resource that has managed
    # Contributor Insights rules.
    member resource_arn : ::String, "ResourceARN", required: true

    # Include this value to get the next set of rules if the value was
    # returned by the previous operation.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in one operation. If you omit
    # this parameter, the default number is used. The default number is
    # `100`.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListManagedInsightRulesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The managed rules that are available for the specified Amazon Web
    # Services resource.
    member managed_rules : ::Array(AWS::CloudWatch::ManagedRuleDescription), "ManagedRules"

    # Include this value to get the next set of rules if the value was
    # returned by the previous operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMetricDataQueryDefinitionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of metric data query definitions to return in one
    # call. The default is 100.
    member max_results : ::Int32, "MaxResults"

    # The token returned by a previous call to indicate where to continue
    # retrieving results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMetricDataQueryDefinitionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of metric data query definition summaries.
    member items : ::Array(AWS::CloudWatch::MetricDataQueryDefinitionSummary), "Items", required: true

    # The token to use when requesting the next set of results. If this
    # field is absent, there are no more results to retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMetricStreamsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Include this value, if it was returned by the previous call, to get
    # the next set of metric streams.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in one operation.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListMetricStreamsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token that marks the start of the next batch of returned results.
    # You can use this token in a subsequent operation to get the next batch
    # of results.
    member next_token : ::String, "NextToken"

    # The array of metric stream information.
    member entries : ::Array(AWS::CloudWatch::MetricStreamEntry), "Entries"

    define_shape_methods
  end

  class ListMetricsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The metric namespace to filter against. Only the namespace that
    # matches exactly will be returned.
    member namespace : ::String, "Namespace"

    # The name of the metric to filter against. Only the metrics with names
    # that match exactly will be returned.
    member metric_name : ::String, "MetricName"

    # The dimensions to filter against. Only the dimension with names that
    # match exactly will be returned. If you specify one dimension name and
    # a metric has that dimension and also other dimensions, it will be
    # returned.
    member dimensions : ::Array(AWS::CloudWatch::DimensionFilter), "Dimensions"

    # The token returned by a previous call to indicate that there is more
    # data available.
    member next_token : ::String, "NextToken"

    # To filter the results to show only metrics that have had data points
    # published in the past three hours, specify this parameter with a value
    # of `PT3H`. This is the only valid value for this parameter.
    #
    # The results that are returned are an approximation of the value you
    # specify. There is a low probability that the returned results include
    # metrics with last published data as much as 50 minutes more than the
    # specified time interval.
    #
    # A namespace can contain many metrics that published data in the past
    # two weeks but not in the past three hours. In this case, a page of
    # results can contain few or no metrics and still include a `NextToken`.
    # You need to continue making calls with the returned `NextToken` until
    # no token is returned. If you need a continuous feed of active metrics
    # across namespaces, use metric streams. For more information, see [Use
    # metric
    # streams](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Metric-Streams.html).
    member recently_active : (AWS::CloudWatch::RecentlyActive | ::String), "RecentlyActive", converter: AWS::CloudWatch::Converters::RecentlyActive

    # If you are using this operation in a monitoring account, specify
    # `true` to include metrics from source accounts in the returned data.
    #
    # The default is `false`.
    member include_linked_accounts : ::Bool, "IncludeLinkedAccounts"

    # When you use this operation in a monitoring account, use this field to
    # return metrics only from one source account. To do so, specify that
    # source account ID in this field, and also specify `true` for
    # `IncludeLinkedAccounts`.
    member owning_account : ::String, "OwningAccount"

    define_shape_methods
  end

  class ListMetricsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The metrics that match your request.
    member metrics : ::Array(AWS::CloudWatch::Metric), "Metrics"

    # The token that marks the start of the next batch of returned results.
    member next_token : ::String, "NextToken"

    # If you are using this operation in a monitoring account, this array
    # contains the account IDs of the source accounts where the metrics in
    # the returned data are from.
    #
    # This field is a 1:1 mapping between each metric that is returned and
    # the ID of the owning account.
    member owning_accounts : ::Array(::String), "OwningAccounts"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the CloudWatch resource that you want to view tags for.
    #
    # The ARN format of an alarm is
    # `arn:aws:cloudwatch:Region:account-id:alarm:alarm-name`
    #
    # The ARN format of a Contributor Insights rule is
    # `arn:aws:cloudwatch:Region:account-id:insight-rule/insight-rule-name`
    #
    # The ARN format of a dashboard is
    # `arn:aws:cloudwatch::account-id:dashboard/dashboard-name`
    #
    # The ARN format of a metric stream is
    # `arn:aws:cloudwatch:Region:account-id:metric-stream/metric-stream-name`
    #
    # For more information about ARN format, see [Resource Types Defined by
    # Amazon
    # CloudWatch](https://docs.aws.amazon.com/IAM/latest/UserGuide/list_amazoncloudwatch.html#amazoncloudwatch-resources-for-iam-policies)
    # in the *Amazon Web Services General Reference*.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of tag keys and values associated with the resource you
    # specified.
    member tags : ::Array(AWS::CloudWatch::Tag), "Tags"

    define_shape_methods
  end

  # The details about a log alarm.
  class LogAlarm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the alarm.
    member alarm_name : ::String, "AlarmName"

    # The Amazon Resource Name (ARN) of the alarm.
    member alarm_arn : ::String, "AlarmArn"

    # The description of the alarm.
    member alarm_description : ::String, "AlarmDescription"

    # The time stamp of the last update to the alarm configuration.
    member alarm_configuration_updated_timestamp : ::Time, "AlarmConfigurationUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether actions should be executed during any changes to the
    # alarm state.
    member actions_enabled : ::Bool, "ActionsEnabled"

    # The actions to execute when this alarm transitions to the `OK` state
    # from any other state. Each action is specified as an Amazon Resource
    # Name (ARN).
    member ok_actions : ::Array(::String), "OKActions"

    # The actions to execute when this alarm transitions to the `ALARM`
    # state from any other state. Each action is specified as an Amazon
    # Resource Name (ARN).
    member alarm_actions : ::Array(::String), "AlarmActions"

    # The actions to execute when this alarm transitions to the
    # `INSUFFICIENT_DATA` state from any other state. Each action is
    # specified as an Amazon Resource Name (ARN).
    member insufficient_data_actions : ::Array(::String), "InsufficientDataActions"

    # The state value for the alarm.
    member state_value : (AWS::CloudWatch::StateValue | ::String), "StateValue", converter: AWS::CloudWatch::Converters::StateValue

    # An explanation for the alarm state, in text format.
    member state_reason : ::String, "StateReason"

    # An explanation for the alarm state, in JSON format.
    member state_reason_data : ::String, "StateReasonData"

    # The time stamp of the last update to the value of either the
    # `StateValue` or `EvaluationState` parameters.
    member state_updated_timestamp : ::Time, "StateUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The configuration of the underlying CloudWatch Logs scheduled query,
    # including the query string, log groups, schedule, aggregation
    # expression, and the ARN of the managed scheduled query.
    member scheduled_query_configuration : AWS::CloudWatch::ScheduledQueryConfiguration, "ScheduledQueryConfiguration"

    # The number of most recent scheduled query results that the alarm
    # evaluates against the threshold (the N in M-of-N evaluation).
    member query_results_to_evaluate : ::Int32, "QueryResultsToEvaluate"

    # The number of query results, out of the most recent
    # `QueryResultsToEvaluate` results, that must breach the threshold to
    # trigger the alarm to transition to `ALARM` (the M in M-of-N
    # evaluation).
    member query_results_to_alarm : ::Int32, "QueryResultsToAlarm"

    # The value to compare with the aggregated query result.
    member threshold : ::Float64, "Threshold", converter: AWS::JSON::Float64Converter

    # The arithmetic operation to use when comparing the aggregated query
    # result and the threshold. The aggregated query result is used as the
    # first operand.
    member comparison_operator : (AWS::CloudWatch::ComparisonOperator | ::String), "ComparisonOperator", converter: AWS::CloudWatch::Converters::ComparisonOperator

    # How this alarm handles missing data points. Valid values are
    # `breaching`, `notBreaching`, `ignore`, and `missing`.
    member treat_missing_data : ::String, "TreatMissingData"

    # The date and time that the alarm's `StateValue` most recently changed.
    member state_transitioned_timestamp : ::Time, "StateTransitionedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # If the value of this field is `EVALUATION_ERROR`, it indicates
    # configuration errors in the alarm setup that require review and
    # correction. Refer to the `StateReason` field of the alarm for more
    # details.
    #
    # If the value of this field is `EVALUATION_FAILURE`, it indicates
    # temporary CloudWatch issues. We recommend manual monitoring until the
    # issue is resolved.
    #
    # If the value of this field is `PARTIAL_DATA`, it indicates that the
    # query returned the maximum 500 contributor groups but more matched.
    # The alarm evaluates the available contributors, but results might be
    # incomplete.
    member evaluation_state : (AWS::CloudWatch::EvaluationState | ::String), "EvaluationState", converter: AWS::CloudWatch::Converters::EvaluationState

    # The number of log lines from the most recent scheduled query execution
    # that are included in alarm action notifications. Valid range is 0
    # through 50. A value of 0 means no log lines are included.
    member action_log_line_count : ::Int32, "ActionLogLineCount"

    # The Amazon Resource Name (ARN) of the IAM role that CloudWatch assumes
    # to retrieve log events for inclusion in alarm action notifications.
    # Set when `ActionLogLineCount` is greater than 0.
    member action_log_line_role_arn : ::String, "ActionLogLineRoleArn"

    # The warm-up configuration for the alarm. A warm-up period delays alarm
    # evaluation after you create or update the alarm. During the warm-up
    # period, the alarm stays in `INSUFFICIENT_DATA` and does not perform
    # alarm actions.
    #
    # For more information, see [Alarm warm-up
    # periods](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/alarm-warm-up.html)
    # in the *Amazon CloudWatch User Guide*.
    member warm_up_configuration : AWS::CloudWatch::WarmUpConfiguration, "WarmUpConfiguration"

    # Settings that change the content of the notifications and events that
    # the alarm sends when its state changes. These settings apply to the
    # alarm's actions, whichever state triggers them.
    member action_configuration : AWS::CloudWatch::ActionConfiguration, "ActionConfiguration"

    define_shape_methods
  end

  # Contains the information that's required to enable a managed Contributor
  # Insights rule for an Amazon Web Services resource.
  class ManagedRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The template name for the managed Contributor Insights rule, as
    # returned by `ListManagedInsightRules`.
    member template_name : ::String, "TemplateName", required: true

    # **Required.**
    # The ARN of an Amazon Web Services resource that has managed
    # Contributor Insights rules.
    member resource_arn : ::String, "ResourceARN", required: true

    # A list of key-value pairs that you can associate with a managed
    # Contributor Insights rule. You can associate as many as 50 tags with a
    # rule. Tags can help you organize and categorize your resources. You
    # also can use them to scope user permissions by granting a user
    # permission to access or change only the resources that have certain
    # tag values. To associate tags with a rule, you must have the
    # `cloudwatch:TagResource` permission in addition to the
    # `cloudwatch:PutInsightRule` permission. If you are using this
    # operation to update an existing Contributor Insights rule, any tags
    # that you specify in this parameter are ignored. To change the tags of
    # an existing rule, use `TagResource`.
    member tags : ::Array(AWS::CloudWatch::Tag), "Tags"

    define_shape_methods
  end

  # Contains information about managed Contributor Insights rules, as
  # returned by `ListManagedInsightRules`.
  class ManagedRuleDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The template name for the managed rule. Used to enable managed rules
    # using `PutManagedInsightRules`.
    member template_name : ::String, "TemplateName"

    # If a managed rule is enabled, this is the ARN for the related Amazon
    # Web Services resource.
    member resource_arn : ::String, "ResourceARN"

    # Describes the state of a managed rule. If present, it contains
    # information about the Contributor Insights rule that contains
    # information about the related Amazon Web Services resource.
    member rule_state : AWS::CloudWatch::ManagedRuleState, "RuleState"

    define_shape_methods
  end

  # The status of a managed Contributor Insights rule.
  class ManagedRuleState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Contributor Insights rule that contains data for the
    # specified Amazon Web Services resource.
    member rule_name : ::String, "RuleName", required: true

    # **Required.**
    # Indicates whether the rule is enabled or disabled.
    member state : ::String, "State", required: true

    define_shape_methods
  end

  # A message returned by the `GetMetricData`API, including a code and a
  # description.
  #
  # If a cross-Region `GetMetricData` operation fails with a code of
  # `Forbidden` and a value of `Authentication too complex to retrieve cross
  # region data`, you can correct the problem by running the `GetMetricData`
  # operation in the same Region where the metric data is.
  class MessageData
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The error code or status code associated with the message.
    member code : ::String, "Code"

    # The message text.
    member value : ::String, "Value"

    define_shape_methods
  end

  # Represents a specific metric.
  class Metric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The namespace of the metric.
    member namespace : ::String, "Namespace"

    # The name of the metric. This is a required field.
    member metric_name : ::String, "MetricName"

    # The dimensions for the metric.
    member dimensions : ::Array(AWS::CloudWatch::Dimension), "Dimensions"

    define_shape_methods
  end

  # The details about a metric alarm.
  class MetricAlarm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the alarm.
    member alarm_name : ::String, "AlarmName"

    # The Amazon Resource Name (ARN) of the alarm.
    member alarm_arn : ::String, "AlarmArn"

    # The description of the alarm.
    member alarm_description : ::String, "AlarmDescription"

    # The time stamp of the last update to the alarm configuration.
    member alarm_configuration_updated_timestamp : ::Time, "AlarmConfigurationUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether actions should be executed during any changes to the
    # alarm state.
    member actions_enabled : ::Bool, "ActionsEnabled"

    # The actions to execute when this alarm transitions to the `OK` state
    # from any other state. Each action is specified as an Amazon Resource
    # Name (ARN).
    member ok_actions : ::Array(::String), "OKActions"

    # The actions to execute when this alarm transitions to the `ALARM`
    # state from any other state. Each action is specified as an Amazon
    # Resource Name (ARN).
    member alarm_actions : ::Array(::String), "AlarmActions"

    # The actions to execute when this alarm transitions to the
    # `INSUFFICIENT_DATA` state from any other state. Each action is
    # specified as an Amazon Resource Name (ARN).
    member insufficient_data_actions : ::Array(::String), "InsufficientDataActions"

    # The state value for the alarm.
    member state_value : (AWS::CloudWatch::StateValue | ::String), "StateValue", converter: AWS::CloudWatch::Converters::StateValue

    # An explanation for the alarm state, in text format.
    member state_reason : ::String, "StateReason"

    # An explanation for the alarm state, in JSON format.
    member state_reason_data : ::String, "StateReasonData"

    # The time stamp of the last update to the value of either the
    # `StateValue` or `EvaluationState` parameters.
    member state_updated_timestamp : ::Time, "StateUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The name of the metric associated with the alarm, if this is an alarm
    # based on a single metric.
    member metric_name : ::String, "MetricName"

    # The namespace of the metric associated with the alarm.
    member namespace : ::String, "Namespace"

    # The statistic for the metric associated with the alarm, other than
    # percentile. For percentile statistics, use `ExtendedStatistic`.
    member statistic : (AWS::CloudWatch::Statistic | ::String), "Statistic", converter: AWS::CloudWatch::Converters::Statistic

    # The percentile statistic for the metric associated with the alarm.
    # Specify a value between p0.0 and p100.
    member extended_statistic : ::String, "ExtendedStatistic"

    # The dimensions for the metric associated with the alarm.
    member dimensions : ::Array(AWS::CloudWatch::Dimension), "Dimensions"

    # The period, in seconds, over which the statistic is applied.
    member period : ::Int32, "Period"

    # The unit of the metric associated with the alarm.
    member unit : (AWS::CloudWatch::StandardUnit | ::String), "Unit", converter: AWS::CloudWatch::Converters::StandardUnit

    # The number of periods over which data is compared to the specified
    # threshold.
    member evaluation_periods : ::Int32, "EvaluationPeriods"

    # The number of data points that must be breaching to trigger the alarm.
    member datapoints_to_alarm : ::Int32, "DatapointsToAlarm"

    # The value to compare with the specified statistic.
    member threshold : ::Float64, "Threshold", converter: AWS::JSON::Float64Converter

    # The arithmetic operation to use when comparing the specified statistic
    # and threshold. The specified statistic value is used as the first
    # operand.
    member comparison_operator : (AWS::CloudWatch::ComparisonOperator | ::String), "ComparisonOperator", converter: AWS::CloudWatch::Converters::ComparisonOperator

    # Sets how this alarm is to handle missing data points. The valid values
    # are `breaching`, `notBreaching`, `ignore`, and `missing`. For more
    # information, see [Configuring how CloudWatch alarms treat missing
    # data](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/AlarmThatSendsEmail.html#alarms-and-missing-data).
    #
    # If this parameter is omitted, the default behavior of `missing` is
    # used.
    #
    # **Note:**
    #
    # This parameter is not applicable to PromQL alarms.
    member treat_missing_data : ::String, "TreatMissingData"

    # Used only for alarms based on percentiles. If `ignore`, the alarm
    # state does not change during periods with too few data points to be
    # statistically significant. If `evaluate` or this parameter is not
    # used, the alarm is always evaluated and possibly changes state no
    # matter how many data points are available.
    member evaluate_low_sample_count_percentile : ::String, "EvaluateLowSampleCountPercentile"

    # An array of MetricDataQuery structures, used in an alarm based on a
    # metric math expression. Each structure either retrieves a metric or
    # performs a math expression. One item in the Metrics array is the math
    # expression that the alarm watches. This expression by designated by
    # having `ReturnData` set to true.
    member metrics : ::Array(AWS::CloudWatch::MetricDataQuery), "Metrics"

    # In an alarm based on an anomaly detection model, this is the ID of the
    # `ANOMALY_DETECTION_BAND` function used as the threshold for the alarm.
    member threshold_metric_id : ::String, "ThresholdMetricId"

    # If the value of this field is `PARTIAL_DATA`, it indicates that not
    # all the available data was able to be retrieved due to quota
    # limitations. For more information, see [Create alarms on Metrics
    # Insights
    # queries](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Create_Metrics_Insights_Alarm.html).
    #
    # If the value of this field is `EVALUATION_ERROR`, it indicates
    # configuration errors in alarm setup that require review and
    # correction. Refer to StateReason field of the alarm for more details.
    #
    # If the value of this field is `EVALUATION_FAILURE`, it indicates
    # temporary CloudWatch issues. We recommend manual monitoring until the
    # issue is resolved
    member evaluation_state : (AWS::CloudWatch::EvaluationState | ::String), "EvaluationState", converter: AWS::CloudWatch::Converters::EvaluationState

    # The date and time that the alarm's `StateValue` most recently changed.
    member state_transitioned_timestamp : ::Time, "StateTransitionedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The evaluation window that the alarm uses to select the range of
    # metric data that it evaluates. This is either a sliding window or a
    # wall clock window. For more information, see [Alarm evaluation
    # windows](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/alarm-evaluation-window.html)
    # in the *CloudWatch User Guide*.
    member evaluation_window : AWS::CloudWatch::EvaluationWindow::Type, "EvaluationWindow", converter: AWS::CloudWatch::EvaluationWindow

    # The warm-up configuration for the alarm. A warm-up period delays alarm
    # evaluation after you create or update the alarm. During the warm-up
    # period, the alarm stays in `INSUFFICIENT_DATA` and does not perform
    # alarm actions.
    #
    # For more information, see [Alarm warm-up
    # periods](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/alarm-warm-up.html)
    # in the *Amazon CloudWatch User Guide*.
    member warm_up_configuration : AWS::CloudWatch::WarmUpConfiguration, "WarmUpConfiguration"

    # The evaluation criteria for the alarm.
    member evaluation_criteria : AWS::CloudWatch::EvaluationCriteria::Type, "EvaluationCriteria", converter: AWS::CloudWatch::EvaluationCriteria

    # The frequency, in seconds, at which the alarm is evaluated.
    member evaluation_interval : ::Int32, "EvaluationInterval"

    # Settings that change the content of the notifications and events that
    # the alarm sends when its state changes. These settings apply to the
    # alarm's actions, whichever state triggers them.
    member action_configuration : AWS::CloudWatch::ActionConfiguration, "ActionConfiguration"

    define_shape_methods
  end

  # This object includes parameters that you can use to provide information
  # to CloudWatch to help it build more accurate anomaly detection models.
  class MetricCharacteristics
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Set this parameter to `true` if values for this metric consistently
    # include spikes that should not be considered to be anomalies. With
    # this set to `true`, CloudWatch will expect to see spikes that occurred
    # consistently during the model training period, and won't flag future
    # similar spikes as anomalies.
    member periodic_spikes : ::Bool, "PeriodicSpikes"

    define_shape_methods
  end

  # This structure is used in both `GetMetricData` and `PutMetricAlarm`. The
  # supported use of this structure is different for those two operations.
  #
  # When used in `GetMetricData`, it indicates the metric data to return,
  # and whether this call is just retrieving a batch set of data for one
  # metric, or is performing a Metrics Insights query or a math expression.
  # A single `GetMetricData` call can include up to 500 `MetricDataQuery`
  # structures.
  #
  # When used in `PutMetricAlarm`, it enables you to create an alarm based
  # on a metric math expression. Each `MetricDataQuery` in the array
  # specifies either a metric to retrieve, or a math expression to be
  # performed on retrieved metrics. A single `PutMetricAlarm` call can
  # include up to 20 `MetricDataQuery` structures in the array. The 20
  # structures can include as many as 10 structures that contain a
  # `MetricStat` parameter to retrieve a metric, and as many as 10
  # structures that contain the `Expression` parameter to perform a math
  # expression. Of those `Expression` structures, one must have `true` as
  # the value for `ReturnData`. The result of this expression is the value
  # the alarm watches.
  #
  # Any expression used in a `PutMetricAlarm` operation must return a single
  # time series. For more information, see [Metric Math Syntax and
  # Functions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/using-metric-math.html#metric-math-syntax)
  # in the *Amazon CloudWatch User Guide*.
  #
  # Some of the parameters of this structure also have different uses
  # whether you are using this structure in a `GetMetricData` operation or a
  # `PutMetricAlarm` operation. These differences are explained in the
  # following parameter list.
  class MetricDataQuery
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A short name used to tie this object to the results in the response.
    # This name must be unique within a single call to `GetMetricData`. If
    # you are performing math expressions on this set of data, this name
    # represents that data and can serve as a variable in the mathematical
    # expression. The valid characters are letters, numbers, and underscore.
    # The first character must be a lowercase letter.
    member id : ::String, "Id", required: true

    # The metric to be returned, along with statistics, period, and units.
    # Use this parameter only if this object is retrieving a metric and not
    # performing a math expression on returned data.
    #
    # Within one MetricDataQuery object, you must specify either
    # `Expression` or `MetricStat` but not both.
    member metric_stat : AWS::CloudWatch::MetricStat, "MetricStat"

    # This field can contain either a Metrics Insights query, or a metric
    # math expression to be performed on the returned data. For more
    # information about Metrics Insights queries, see [Metrics Insights
    # query components and
    # syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch-metrics-insights-querylanguage)
    # in the *Amazon CloudWatch User Guide*.
    #
    # A math expression can use the `Id` of the other metrics or queries to
    # refer to those metrics, and can also use the `Id` of other expressions
    # to use the result of those expressions. For more information about
    # metric math expressions, see [Metric Math Syntax and
    # Functions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/using-metric-math.html#metric-math-syntax)
    # in the *Amazon CloudWatch User Guide*.
    #
    # Within each MetricDataQuery object, you must specify either
    # `Expression` or `MetricStat` but not both.
    member expression : ::String, "Expression"

    # A human-readable label for this metric or expression. This is
    # especially useful if this is an expression, so that you know what the
    # value represents. If the metric or expression is shown in a CloudWatch
    # dashboard widget, the label is shown. If Label is omitted, CloudWatch
    # generates a default.
    #
    # You can put dynamic expressions into a label, so that it is more
    # descriptive. For more information, see [Using Dynamic
    # Labels](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/graph-dynamic-labels.html).
    member label : ::String, "Label"

    # When used in `GetMetricData`, this option indicates whether to return
    # the timestamps and raw data values of this metric. If you are
    # performing this call just to do math expressions and do not also need
    # the raw data returned, you can specify `false`. If you omit this, the
    # default of `true` is used.
    #
    # When used in `PutMetricAlarm`, specify `true` for the one expression
    # result to use as the alarm. For all other metrics and expressions in
    # the same `PutMetricAlarm` operation, specify `ReturnData` as False.
    member return_data : ::Bool, "ReturnData"

    # The granularity, in seconds, of the returned data points. For metrics
    # with regular resolution, a period can be as short as one minute (60
    # seconds) and must be a multiple of 60. For high-resolution metrics
    # that are collected at intervals of less than one minute, the period
    # can be 1, 5, 10, 20, 30, 60, or any multiple of 60. High-resolution
    # metrics are those metrics stored by a `PutMetricData` operation that
    # includes a `StorageResolution of 1 second`.
    member period : ::Int32, "Period"

    # The ID of the account where the metrics are located.
    #
    # If you are performing a `GetMetricData` operation in a monitoring
    # account, use this to specify which account to retrieve this metric
    # from.
    #
    # If you are performing a `PutMetricAlarm` operation, use this to
    # specify which account contains the metric that the alarm is watching.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  # Summary information about a metric data query definition. To get the
  # expression, call `GetMetricDataQueryDefinition`.
  class MetricDataQueryDefinitionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the metric data query definition.
    member id : ::String, "Id", required: true

    # **Required.**
    # The path of the metric data query definition.
    member path : ::String, "Path", required: true

    # **Required.**
    # The language of the expression. Valid values are the following:
    #
    # - `PROMQL` – A PromQL query.
    # - `SQL` – A CloudWatch Metrics Insights query.
    # - `METRIC_MATH` – A metric math expression.
    member type_ : (AWS::CloudWatch::QueryType | ::String), "Type", converter: AWS::CloudWatch::Converters::QueryType, required: true

    # The date and time when you last updated the metric data query
    # definition.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A `GetMetricData` call returns an array of `MetricDataResult`
  # structures. Each of these structures includes the data points for that
  # metric, along with the timestamps of those data points and other
  # identifying information.
  class MetricDataResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The short name you specified to represent this metric.
    member id : ::String, "Id"

    # The human-readable label associated with the data.
    member label : ::String, "Label"

    # The timestamps for the data points, formatted in Unix timestamp
    # format. The number of timestamps always matches the number of values
    # and the value for Timestamps[x] is Values[x].
    member timestamps : ::Array(::Time), "Timestamps", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter)

    # The data points for the metric corresponding to `Timestamps`. The
    # number of values always matches the number of timestamps and the
    # timestamp for Values[x] is Timestamps[x].
    member values : ::Array(::Float64), "Values", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The status of the returned data. `Complete` indicates that all data
    # points in the requested time range were returned. `PartialData` means
    # that an incomplete set of data points were returned. You can use the
    # `NextToken` value that was returned and repeat your request to get
    # more data points. `NextToken` is not returned if you are performing a
    # math expression. `InternalError` indicates that an error occurred.
    # Retry your request using `NextToken`, if present.
    member status_code : (AWS::CloudWatch::StatusCode | ::String), "StatusCode", converter: AWS::CloudWatch::Converters::StatusCode

    # A list of messages with additional information about the data
    # returned.
    member messages : ::Array(AWS::CloudWatch::MessageData), "Messages"

    define_shape_methods
  end

  # Encapsulates the information sent to either create a metric or add new
  # values to be aggregated into an existing metric.
  class MetricDatum
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the metric.
    member metric_name : ::String, "MetricName", required: true

    # The dimensions associated with the metric.
    member dimensions : ::Array(AWS::CloudWatch::Dimension), "Dimensions"

    # The time the metric data was received, expressed as the number of
    # milliseconds since Jan 1, 1970 00:00:00 UTC.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The value for the metric.
    #
    # Although the parameter accepts numbers of type Double, CloudWatch
    # rejects values that are either too small or too large. Values must be
    # in the range of -2^360 to 2^360. In addition, special values (for
    # example, NaN, +Infinity, -Infinity) are not supported.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter

    # The statistical values for the metric.
    member statistic_values : AWS::CloudWatch::StatisticSet, "StatisticValues"

    # Array of numbers representing the values for the metric during the
    # period. Each unique value is listed just once in this array, and the
    # corresponding number in the `Counts` array specifies the number of
    # times that value occurred during the period. You can include up to 150
    # unique values in each `PutMetricData` action that specifies a `Values`
    # array.
    #
    # Although the `Values` array accepts numbers of type `Double`,
    # CloudWatch rejects values that are either too small or too large.
    # Values must be in the range of -2^360 to 2^360. In addition, special
    # values (for example, NaN, +Infinity, -Infinity) are not supported.
    member values : ::Array(::Float64), "Values", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Array of numbers that is used along with the `Values` array. Each
    # number in the `Count` array is the number of times the corresponding
    # value in the `Values` array occurred during the period.
    #
    # If you omit the `Counts` array, the default of 1 is used as the value
    # for each count. If you include a `Counts` array, it must include the
    # same amount of values as the `Values` array.
    member counts : ::Array(::Float64), "Counts", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # When you are using a `Put` operation, this defines what unit you want
    # to use when storing the metric.
    #
    # In a `Get` operation, this displays the unit that is used for the
    # metric.
    member unit : (AWS::CloudWatch::StandardUnit | ::String), "Unit", converter: AWS::CloudWatch::Converters::StandardUnit

    # Valid values are 1 and 60. Setting this to 1 specifies this metric as
    # a high-resolution metric, so that CloudWatch stores the metric with
    # sub-minute resolution down to one second. Setting this to 60 specifies
    # this metric as a regular-resolution metric, which CloudWatch stores at
    # 1-minute resolution. Currently, high resolution is available only for
    # custom metrics. For more information about high-resolution metrics,
    # see [High-Resolution
    # Metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/publishingMetrics.html#high-resolution-metrics)
    # in the *Amazon CloudWatch User Guide*.
    #
    # This field is optional, if you do not specify it the default of 60 is
    # used.
    member storage_resolution : ::Int32, "StorageResolution"

    define_shape_methods
  end

  # Indicates the CloudWatch math expression that provides the time series
  # the anomaly detector uses as input. The designated math expression must
  # return a single time series.
  class MetricMathAnomalyDetector
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of metric data query structures that enables you to create an
    # anomaly detector based on the result of a metric math expression. Each
    # item in `MetricDataQueries` gets a metric or performs a math
    # expression. One item in `MetricDataQueries` is the expression that
    # provides the time series that the anomaly detector uses as input.
    # Designate the expression by setting `ReturnData` to `true` for this
    # object in the array. For all other expressions and metrics, set
    # `ReturnData` to `false`. The designated expression must return a
    # single time series.
    member metric_data_queries : ::Array(AWS::CloudWatch::MetricDataQuery), "MetricDataQueries"

    define_shape_methods
  end

  # This structure defines the metric to be returned, along with the
  # statistics, period, and units.
  class MetricStat
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The metric to return, including the metric name, namespace, and
    # dimensions.
    member metric : AWS::CloudWatch::Metric, "Metric", required: true

    # **Required.**
    # The granularity, in seconds, of the returned data points. For metrics
    # with regular resolution, a period can be as short as one minute (60
    # seconds) and must be a multiple of 60. For high-resolution metrics
    # that are collected at intervals of less than one minute, the period
    # can be 1, 5, 10, 20, 30, 60, or any multiple of 60. High-resolution
    # metrics are those metrics stored by a `PutMetricData` call that
    # includes a `StorageResolution` of 1 second.
    #
    # If the `StartTime` parameter specifies a time stamp that is greater
    # than 3 hours ago, you must specify the period as follows or no data
    # points in that time range is returned:
    #
    # - Start time between 3 hours and 15 days ago - Use a multiple of 60
    #   seconds (1 minute).
    # - Start time between 15 and 63 days ago - Use a multiple of 300
    #   seconds (5 minutes).
    # - Start time greater than 63 days ago - Use a multiple of 3600 seconds
    #   (1 hour).
    member period : ::Int32, "Period", required: true

    # **Required.**
    # The statistic to return. It can include any CloudWatch statistic or
    # extended statistic.
    member stat : ::String, "Stat", required: true

    # When you are using a `Put` operation, this defines what unit you want
    # to use when storing the metric.
    #
    # In a `Get` operation, if you omit `Unit` then all data that was
    # collected with any unit is returned, along with the corresponding
    # units that were specified when the data was reported to CloudWatch. If
    # you specify a unit, the operation returns only data that was collected
    # with that unit specified. If you specify a unit that does not match
    # the data collected, the results of the operation are null. CloudWatch
    # does not perform unit conversions.
    member unit : (AWS::CloudWatch::StandardUnit | ::String), "Unit", converter: AWS::CloudWatch::Converters::StandardUnit

    define_shape_methods
  end

  # This structure contains the configuration information about one metric
  # stream.
  class MetricStreamEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the metric stream.
    member arn : ::String, "Arn"

    # The date that the metric stream was originally created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the configuration of this metric stream was most
    # recently updated.
    member last_update_date : ::Time, "LastUpdateDate", converter: AWS::JSON::EpochSecondsConverter

    # The name of the metric stream.
    member name : ::String, "Name"

    # The ARN of the Kinesis Firehose devlivery stream that is used for this
    # metric stream.
    member firehose_arn : ::String, "FirehoseArn"

    # The current state of this stream. Valid values are `running` and
    # `stopped`.
    member state : ::String, "State"

    # The output format of this metric stream. Valid values are `json`,
    # `opentelemetry1.0`, and `opentelemetry0.7`.
    member output_format : (AWS::CloudWatch::MetricStreamOutputFormat | ::String), "OutputFormat", converter: AWS::CloudWatch::Converters::MetricStreamOutputFormat

    define_shape_methods
  end

  # This structure contains a metric namespace and optionally, a list of
  # metric names, to either include in a metric stream or exclude from a
  # metric stream.
  #
  # A metric stream's filters can include up to 1000 total names. This limit
  # applies to the sum of namespace names and metric names in the filters.
  # For example, this could include 10 metric namespace filters with 99
  # metrics each, or 20 namespace filters with 49 metrics specified in each
  # filter.
  class MetricStreamFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the metric namespace for this filter.
    #
    # The namespace can contain only ASCII printable characters (ASCII range
    # 32 through 126). It must contain at least one non-whitespace
    # character.
    member namespace : ::String, "Namespace"

    # The names of the metrics to either include or exclude from the metric
    # stream.
    #
    # If you omit this parameter, all metrics in the namespace are included
    # or excluded, depending on whether this filter is specified as an
    # exclude filter or an include filter.
    #
    # Each metric name can contain only ASCII printable characters (ASCII
    # range 32 through 126). Each metric name must contain at least one
    # non-whitespace character.
    member metric_names : ::Array(::String), "MetricNames"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::MetricStreamOutputFormat, MetricStreamOutputFormat,
    {Json, "json", ""},
    {OpenTelemetry07, "opentelemetry0.7", ""},
    {OpenTelemetry10, "opentelemetry1.0", ""},
  )

  # By default, a metric stream always sends the `MAX`, `MIN`, `SUM`, and
  # `SAMPLECOUNT` statistics for each metric that is streamed. This
  # structure contains information for one metric that includes additional
  # statistics in the stream. For more information about statistics, see
  # CloudWatch, listed in [CloudWatch statistics
  # definitions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Statistics-definitions.html).
  class MetricStreamStatisticsConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array of metric name and namespace pairs that stream the additional
    # statistics listed in the value of the `AdditionalStatistics`
    # parameter. There can be as many as 100 pairs in the array.
    #
    # All metrics that match the combination of metric name and namespace
    # will be streamed with the additional statistics, no matter their
    # dimensions.
    member include_metrics : ::Array(AWS::CloudWatch::MetricStreamStatisticsMetric), "IncludeMetrics", required: true

    # **Required.**
    # The list of additional statistics that are to be streamed for the
    # metrics listed in the `IncludeMetrics` array in this structure. This
    # list can include as many as 20 statistics.
    #
    # If the `OutputFormat` for the stream is `opentelemetry1.0` or
    # `opentelemetry0.7`, the only valid values are `p??` percentile
    # statistics such as `p90`, `p99` and so on.
    #
    # If the `OutputFormat` for the stream is `json`, the valid values
    # include the abbreviations for all of the statistics listed in
    # [CloudWatch statistics
    # definitions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Statistics-definitions.html).
    # For example, this includes `tm98,` `wm90`, `PR(:300)`, and so on.
    member additional_statistics : ::Array(::String), "AdditionalStatistics", required: true

    define_shape_methods
  end

  # This object contains the information for one metric that is to be
  # streamed with additional statistics.
  class MetricStreamStatisticsMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The namespace of the metric.
    member namespace : ::String, "Namespace", required: true

    # **Required.**
    # The name of the metric.
    member metric_name : ::String, "MetricName", required: true

    define_shape_methods
  end

  struct MissingRequiredParameterExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # An input parameter that is required is missing.
  class MissingRequiredParameterException < ServiceError
    cbor_error MissingRequiredParameterExceptionPayload, message: message
  end

  # Specifies which alarms an alarm mute rule applies to.
  #
  # You can target up to 100 specific alarms by name. When a mute rule is
  # active, the targeted alarms continue to evaluate metrics and transition
  # between states, but their configured actions are muted.
  class MuteTargets
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of alarm names that this mute rule targets. You can specify
    # up to 100 alarm names.
    #
    # Each alarm name must be between 1 and 255 characters in length. The
    # alarm names must match existing alarms in your Amazon Web Services
    # account and region.
    member alarm_names : ::Array(::String), "AlarmNames", required: true

    define_shape_methods
  end

  # Selects the metrics in one namespace, for use in the `IncludeFilters` or
  # `ExcludeFilters` parameter of
  # [StartOTelEnrichment](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_StartOTelEnrichment.html)
  # or
  # [UpdateOTelEnrichment](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_UpdateOTelEnrichment.html).
  #
  # A maximum of 100 selectors is allowed across `IncludeFilters` and
  # `ExcludeFilters` combined.
  class OTelEnrichmentMetricSelector
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The namespace of the metrics to select. Namespaces are matched exactly
    # and are case-sensitive.
    member namespace : ::String, "Namespace", required: true

    # The names of the metrics to select within the namespace. Metric names
    # are matched exactly and are case-sensitive. If this parameter is
    # omitted, every metric in the namespace is selected.
    #
    # A maximum of 100 metric names is allowed for each selector.
    member metric_names : ::Array(::String), "MetricNames"

    define_shape_methods
  end

  # The status of OTel enrichment for the account.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::OTelEnrichmentStatus, OTelEnrichmentStatus,
    {Running, "Running", ""},
    {Stopped, "Stopped", ""},
  )

  # This array is empty if the API operation was successful for all the
  # rules specified in the request. If the operation could not process one
  # of the rules, the following data is returned for each of those rules.
  class PartialFailure
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The specified rule that could not be deleted.
    member failure_resource : ::String, "FailureResource"

    # The type of error.
    member exception_type : ::String, "ExceptionType"

    # The code of the error.
    member failure_code : ::String, "FailureCode"

    # A description of the error.
    member failure_description : ::String, "FailureDescription"

    define_shape_methods
  end

  class PutAlarmMuteRuleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the alarm mute rule. This name must be unique within your
    # Amazon Web Services account and region.
    member name : ::String, "Name", required: true

    # A description of the alarm mute rule that helps you identify its
    # purpose.
    member description : ::String, "Description"

    # **Required.**
    # The configuration that defines when and how long alarms should be
    # muted.
    member rule : AWS::CloudWatch::Rule, "Rule", required: true

    # Specifies which alarms this rule applies to.
    member mute_targets : AWS::CloudWatch::MuteTargets, "MuteTargets"

    # A list of key-value pairs to associate with the alarm mute rule. You
    # can use tags to categorize and manage your mute rules.
    member tags : ::Array(AWS::CloudWatch::Tag), "Tags"

    # The date and time after which the mute rule takes effect, specified as
    # a timestamp in ISO 8601 format (for example, `2026-04-15T08:00:00Z`).
    # If not specified, the mute rule takes effect immediately upon creation
    # and the mutes are applied as per the schedule expression.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the mute rule expires and is no longer
    # evaluated, specified as a timestamp in ISO 8601 format (for example,
    # `2026-12-31T23:59:59Z`). After this time, the rule status becomes
    # EXPIRED and will no longer mute the targeted alarms.
    member expire_date : ::Time, "ExpireDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class PutAnomalyDetectorRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Deprecated.** Use SingleMetricAnomalyDetector.
    #
    # The namespace of the metric to create the anomaly detection model for.
    member namespace : ::String, "Namespace"

    # **Deprecated.** Use SingleMetricAnomalyDetector.
    #
    # The name of the metric to create the anomaly detection model for.
    member metric_name : ::String, "MetricName"

    # **Deprecated.** Use SingleMetricAnomalyDetector.
    #
    # The metric dimensions to create the anomaly detection model for.
    member dimensions : ::Array(AWS::CloudWatch::Dimension), "Dimensions"

    # **Deprecated.** Use SingleMetricAnomalyDetector.
    #
    # The statistic to use for the metric and the anomaly detection model.
    member stat : ::String, "Stat"

    # The configuration specifies details about how the anomaly detection
    # model is to be trained, including time ranges to exclude when training
    # and updating the model. You can specify as many as 10 time ranges.
    #
    # The configuration can also include the time zone to use for the
    # metric.
    member configuration : AWS::CloudWatch::AnomalyDetectorConfiguration, "Configuration"

    # Use this object to include parameters to provide information about
    # your metric to CloudWatch to help it build more accurate anomaly
    # detection models. Currently, it includes the `PeriodicSpikes`
    # parameter.
    member metric_characteristics : AWS::CloudWatch::MetricCharacteristics, "MetricCharacteristics"

    # A single metric anomaly detector to be created.
    #
    # When using `SingleMetricAnomalyDetector`, you cannot include the
    # following parameters in the same operation:
    #
    # - `Dimensions`
    # - `MetricName`
    # - `Namespace`
    # - `Stat`
    # - the `MetricMathAnomalyDetector` parameters of
    #   `PutAnomalyDetectorInput`
    #
    # Instead, specify the single metric anomaly detector attributes as part
    # of the property `SingleMetricAnomalyDetector`.
    member single_metric_anomaly_detector : AWS::CloudWatch::SingleMetricAnomalyDetector, "SingleMetricAnomalyDetector"

    # The metric math anomaly detector to be created.
    #
    # When using `MetricMathAnomalyDetector`, you cannot include the
    # following parameters in the same operation:
    #
    # - `Dimensions`
    # - `MetricName`
    # - `Namespace`
    # - `Stat`
    # - the `SingleMetricAnomalyDetector` parameters of
    #   `PutAnomalyDetectorInput`
    #
    # Instead, specify the metric math anomaly detector attributes as part
    # of the property `MetricMathAnomalyDetector`.
    member metric_math_anomaly_detector : AWS::CloudWatch::MetricMathAnomalyDetector, "MetricMathAnomalyDetector"

    define_shape_methods
  end

  class PutAnomalyDetectorResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the anomaly detector that you created or
    # updated.
    member anomaly_detector_id : ::String, "AnomalyDetectorId"

    define_shape_methods
  end

  class PutCompositeAlarmRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether actions should be executed during any changes to the
    # alarm state of the composite alarm. The default is `TRUE`.
    member actions_enabled : ::Bool, "ActionsEnabled"

    # The actions to execute when this alarm transitions to the `ALARM`
    # state from any other state. Each action is specified as an Amazon
    # Resource Name (ARN).
    #
    # Valid Values: ]
    #
    # **Amazon SNS actions:**
    #
    # `arn:aws:sns:region:account-id:sns-topic-name`
    #
    # **Lambda actions:**
    #
    # - Invoke the latest version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name`
    # - Invoke a specific version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:version-number`
    # - Invoke a function by using an alias Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:alias-name`
    #
    # **Systems Manager actions:**
    #
    # `arn:aws:ssm:region:account-id:opsitem:severity`
    #
    # **Start a Amazon Q Developer operational investigation**
    #
    # `arn:aws:aiops:region:account-id:investigation-group:investigation-group-id`
    member alarm_actions : ::Array(::String), "AlarmActions"

    # The description for the composite alarm.
    member alarm_description : ::String, "AlarmDescription"

    # **Required.**
    # The name for the composite alarm. This name must be unique within the
    # Region.
    member alarm_name : ::String, "AlarmName", required: true

    # **Required.**
    # An expression that specifies which other alarms are to be evaluated to
    # determine this composite alarm's state. For each alarm that you
    # reference, you designate a function that specifies whether that alarm
    # needs to be in ALARM state, OK state, or INSUFFICIENT_DATA state. You
    # can use operators (AND, OR and NOT) to combine multiple functions in a
    # single expression. You can use parenthesis to logically group the
    # functions in your expression.
    #
    # You can use either alarm names or ARNs to reference the other alarms
    # that are to be evaluated.
    #
    # Functions can include the following:
    #
    # - `ALARM("alarm-name or alarm-ARN")` is TRUE if the named alarm is in
    #   ALARM state.
    # - `OK("alarm-name or alarm-ARN")` is TRUE if the named alarm is in OK
    #   state.
    # - `INSUFFICIENT_DATA("alarm-name or alarm-ARN")` is TRUE if the named
    #   alarm is in INSUFFICIENT_DATA state.
    # - `TRUE` always evaluates to TRUE.
    # - `FALSE` always evaluates to FALSE.
    #
    # TRUE and FALSE are useful for testing a complex `AlarmRule` structure,
    # and for testing your alarm actions.
    #
    # Alarm names specified in `AlarmRule` can be surrounded with
    # double-quotes ("), but do not have to be.
    #
    # The following are some examples of `AlarmRule`:
    #
    # - `ALARM(CPUUtilizationTooHigh) AND ALARM(DiskReadOpsTooHigh)`
    #   specifies that the composite alarm goes into ALARM state only if
    #   both CPUUtilizationTooHigh and DiskReadOpsTooHigh alarms are in
    #   ALARM state.
    # - `ALARM(CPUUtilizationTooHigh) AND NOT ALARM(DeploymentInProgress)`
    #   specifies that the alarm goes to ALARM state if
    #   CPUUtilizationTooHigh is in ALARM state and DeploymentInProgress is
    #   not in ALARM state. This example reduces alarm noise during a known
    #   deployment window.
    # - `(ALARM(CPUUtilizationTooHigh) OR ALARM(DiskReadOpsTooHigh)) AND
    #   OK(NetworkOutTooHigh)` goes into ALARM state if
    #   CPUUtilizationTooHigh OR DiskReadOpsTooHigh is in ALARM state, and
    #   if NetworkOutTooHigh is in OK state. This provides another example
    #   of using a composite alarm to prevent noise. This rule ensures that
    #   you are not notified with an alarm action on high CPU or disk usage
    #   if a known network problem is also occurring.
    #
    # The `AlarmRule` can specify as many as 100 "children" alarms. The
    # `AlarmRule` expression can have as many as 500 elements. Elements are
    # child alarms, TRUE or FALSE statements, and parentheses.
    member alarm_rule : ::String, "AlarmRule", required: true

    # The actions to execute when this alarm transitions to the
    # `INSUFFICIENT_DATA` state from any other state. Each action is
    # specified as an Amazon Resource Name (ARN).
    #
    # Valid Values: ]
    #
    # **Amazon SNS actions:**
    #
    # `arn:aws:sns:region:account-id:sns-topic-name`
    #
    # **Lambda actions:**
    #
    # - Invoke the latest version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name`
    # - Invoke a specific version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:version-number`
    # - Invoke a function by using an alias Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:alias-name`
    member insufficient_data_actions : ::Array(::String), "InsufficientDataActions"

    # The actions to execute when this alarm transitions to an `OK` state
    # from any other state. Each action is specified as an Amazon Resource
    # Name (ARN).
    #
    # Valid Values: ]
    #
    # **Amazon SNS actions:**
    #
    # `arn:aws:sns:region:account-id:sns-topic-name`
    #
    # **Lambda actions:**
    #
    # - Invoke the latest version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name`
    # - Invoke a specific version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:version-number`
    # - Invoke a function by using an alias Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:alias-name`
    member ok_actions : ::Array(::String), "OKActions"

    # A list of key-value pairs to associate with the alarm. You can
    # associate as many as 50 tags with an alarm. To be able to associate
    # tags with the alarm when you create the alarm, you must have the
    # `cloudwatch:TagResource` permission.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions by granting a user permission to
    # access or change only resources with certain tag values.
    #
    # If you are using this operation to update an existing alarm, any tags
    # you specify in this parameter are ignored. To change the tags of an
    # existing alarm, use
    # [TagResource](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_TagResource.html)
    # or
    # [UntagResource](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_UntagResource.html).
    member tags : ::Array(AWS::CloudWatch::Tag), "Tags"

    # Actions will be suppressed if the suppressor alarm is in the `ALARM`
    # state. `ActionsSuppressor` can be an AlarmName or an Amazon Resource
    # Name (ARN) from an existing alarm.
    member actions_suppressor : ::String, "ActionsSuppressor"

    # The maximum time in seconds that the composite alarm waits for the
    # suppressor alarm to go into the `ALARM` state. After this time, the
    # composite alarm performs its actions.
    #
    # **Important:**
    #
    # `WaitPeriod` is required only when `ActionsSuppressor` is specified.
    member actions_suppressor_wait_period : ::Int32, "ActionsSuppressorWaitPeriod"

    # The maximum time in seconds that the composite alarm waits after
    # suppressor alarm goes out of the `ALARM` state. After this time, the
    # composite alarm performs its actions.
    #
    # **Important:**
    #
    # `ExtensionPeriod` is required only when `ActionsSuppressor` is
    # specified.
    member actions_suppressor_extension_period : ::Int32, "ActionsSuppressorExtensionPeriod"

    # Settings that change the content of the notifications and events that
    # the alarm sends when its state changes. These settings apply to the
    # alarm's actions, whichever state triggers them.
    member action_configuration : AWS::CloudWatch::ActionConfiguration, "ActionConfiguration"

    define_shape_methods
  end

  class PutDashboardRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the dashboard. If a dashboard with this name already
    # exists, this call modifies that dashboard, replacing its current
    # contents. Otherwise, a new dashboard is created. The maximum length is
    # 255, and valid characters are A-Z, a-z, 0-9, "-", and "_". This
    # parameter is required.
    member dashboard_name : ::String, "DashboardName", required: true

    # **Required.**
    # The detailed information about the dashboard in JSON format, including
    # the widgets to include and their location on the dashboard. This
    # parameter is required.
    #
    # For more information about the syntax, see [Dashboard Body Structure
    # and
    # Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Dashboard-Body-Structure.html).
    member dashboard_body : ::String, "DashboardBody", required: true

    # A list of key-value pairs to associate with the dashboard. You can
    # associate as many as 50 tags with a dashboard.
    #
    # Tags can help you organize and categorize your dashboards. You can
    # also use them to scope user permissions by granting a user permission
    # to access or change only dashboards with certain tag values.
    #
    # You can use this parameter only when creating a new dashboard. If you
    # specify `Tags` when updating an existing dashboard, the tag updates
    # are ignored. To add or update tags on an existing dashboard, use
    # [TagResource](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_TagResource.html).
    # To remove tags, use
    # [UntagResource](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_UntagResource.html).
    member tags : ::Array(AWS::CloudWatch::Tag), "Tags"

    define_shape_methods
  end

  class PutDashboardResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If the input for `PutDashboard` was correct and the dashboard was
    # successfully created or modified, this result is empty.
    #
    # If this result includes only warning messages, then the input was
    # valid enough for the dashboard to be created or modified, but some
    # elements of the dashboard might not render.
    #
    # If this result includes error messages, the input was not valid and
    # the operation failed.
    member dashboard_validation_messages : ::Array(AWS::CloudWatch::DashboardValidationMessage), "DashboardValidationMessages"

    define_shape_methods
  end

  class PutInsightRuleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique name for the rule.
    member rule_name : ::String, "RuleName", required: true

    # The state of the rule. Valid values are ENABLED and DISABLED.
    member rule_state : ::String, "RuleState"

    # **Required.**
    # The definition of the rule, as a JSON object. For details on the valid
    # syntax, see [Contributor Insights Rule
    # Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/ContributorInsights-RuleSyntax.html).
    member rule_definition : ::String, "RuleDefinition", required: true

    # A list of key-value pairs to associate with the Contributor Insights
    # rule. You can associate as many as 50 tags with a rule.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions, by granting a user permission to
    # access or change only the resources that have certain tag values.
    #
    # To be able to associate tags with a rule, you must have the
    # `cloudwatch:TagResource` permission in addition to the
    # `cloudwatch:PutInsightRule` permission.
    #
    # If you are using this operation to update an existing Contributor
    # Insights rule, any tags you specify in this parameter are ignored. To
    # change the tags of an existing rule, use
    # [TagResource](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_TagResource.html).
    member tags : ::Array(AWS::CloudWatch::Tag), "Tags"

    # Specify `true` to have this rule evaluate log events after they have
    # been transformed by [Log
    # transformation](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation.html).
    # If you specify `true`, then the log events in log groups that have
    # transformers will be evaluated by Contributor Insights after being
    # transformed. Log groups that don't have transformers will still have
    # their original log events evaluated by Contributor Insights.
    #
    # The default is `false`
    #
    # **Note:**
    #
    # If a log group has a transformer, and transformation fails for some
    # log events, those log events won't be evaluated by Contributor
    # Insights. For information about investigating log transformation
    # failures, see [Transformation metrics and
    # errors](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/Transformation-Errors-Metrics.html).
    member apply_on_transformed_logs : ::Bool, "ApplyOnTransformedLogs"

    define_shape_methods
  end

  class PutInsightRuleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class PutLogAlarmRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name for the alarm. This name must be unique within the Amazon Web
    # Services account and Region.
    member alarm_name : ::String, "AlarmName", required: true

    # The description for the alarm.
    member alarm_description : ::String, "AlarmDescription"

    # **Required.**
    # The configuration of the underlying CloudWatch Logs scheduled query
    # that this alarm evaluates, including the query string, log groups,
    # schedule, and aggregation expression.
    member scheduled_query_configuration : AWS::CloudWatch::ScheduledQueryConfiguration, "ScheduledQueryConfiguration", required: true

    # The number of log lines from the most recent scheduled query execution
    # to include in alarm action notifications. Valid range is 0 through 50.
    # The default is 0, which means no log lines are included.
    member action_log_line_count : ::Int32, "ActionLogLineCount"

    # The Amazon Resource Name (ARN) of an IAM role that CloudWatch assumes
    # to retrieve log events for inclusion in alarm action notifications.
    # Required when `ActionLogLineCount` is greater than 0.
    member action_log_line_role_arn : ::String, "ActionLogLineRoleArn"

    # Indicates whether actions should be executed during any changes to the
    # alarm state. The default is `true`.
    member actions_enabled : ::Bool, "ActionsEnabled"

    # The actions to execute when this alarm transitions to the `OK` state
    # from any other state. Each action is specified as an Amazon Resource
    # Name (ARN).
    #
    # Valid Values:
    #
    # **Amazon SNS actions:**
    #
    # `arn:aws:sns:region:account-id:sns-topic-name`
    #
    # **Lambda actions:**
    #
    # - Invoke the latest version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name`
    # - Invoke a specific version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:version-number`
    # - Invoke a function by using an alias Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:alias-name`
    member ok_actions : ::Array(::String), "OKActions"

    # The actions to execute when this alarm transitions to the `ALARM`
    # state from any other state. Each action is specified as an Amazon
    # Resource Name (ARN).
    #
    # Valid Values:
    #
    # **Amazon SNS actions:**
    #
    # `arn:aws:sns:region:account-id:sns-topic-name`
    #
    # **Lambda actions:**
    #
    # - Invoke the latest version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name`
    # - Invoke a specific version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:version-number`
    # - Invoke a function by using an alias Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:alias-name`
    #
    # **Systems Manager actions:**
    #
    # `arn:aws:ssm:region:account-id:opsitem:severity`
    member alarm_actions : ::Array(::String), "AlarmActions"

    # The actions to execute when this alarm transitions to the
    # `INSUFFICIENT_DATA` state from any other state. Each action is
    # specified as an Amazon Resource Name (ARN).
    #
    # Valid Values:
    #
    # **Amazon SNS actions:**
    #
    # `arn:aws:sns:region:account-id:sns-topic-name`
    #
    # **Lambda actions:**
    #
    # - Invoke the latest version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name`
    # - Invoke a specific version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:version-number`
    # - Invoke a function by using an alias Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:alias-name`
    member insufficient_data_actions : ::Array(::String), "InsufficientDataActions"

    # **Required.**
    # The number of most recent scheduled query results to evaluate against
    # the threshold (the N in M-of-N evaluation). Valid range is 1 through
    # 100.
    member query_results_to_evaluate : ::Int32, "QueryResultsToEvaluate", required: true

    # **Required.**
    # The number of query results, out of the most recent
    # `QueryResultsToEvaluate` results, that must breach the threshold to
    # trigger the alarm to transition to `ALARM` (the M in M-of-N
    # evaluation). Must be less than or equal to `QueryResultsToEvaluate`.
    member query_results_to_alarm : ::Int32, "QueryResultsToAlarm", required: true

    # **Required.**
    # The value to compare with the aggregated query result.
    member threshold : ::Float64, "Threshold", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The arithmetic operation to use when comparing the aggregated query
    # result and the threshold. The aggregated query result is used as the
    # first operand. Valid values are `GreaterThanThreshold`,
    # `GreaterThanOrEqualToThreshold`, `LessThanThreshold`, and
    # `LessThanOrEqualToThreshold`.
    member comparison_operator : (AWS::CloudWatch::ComparisonOperator | ::String), "ComparisonOperator", converter: AWS::CloudWatch::Converters::ComparisonOperator, required: true

    # Sets how this alarm is to handle missing data points. Valid values are
    # `breaching`, `notBreaching`, `ignore`, and `missing`. If this
    # parameter is omitted, the default behavior of `missing` is used.
    member treat_missing_data : ::String, "TreatMissingData"

    # A list of key-value pairs to associate with the alarm. You can use
    # tags to categorize and manage your alarms.
    member tags : ::Array(AWS::CloudWatch::Tag), "Tags"

    # The warm-up configuration for the alarm. A warm-up period delays alarm
    # evaluation after you create or update the alarm. The warm-up period
    # reduces alarm noise from missing data while a new resource or service
    # starts publishing data.
    #
    # For more information, see [Alarm warm-up
    # periods](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/alarm-warm-up.html)
    # in the *Amazon CloudWatch User Guide*.
    member warm_up_configuration : AWS::CloudWatch::WarmUpConfiguration, "WarmUpConfiguration"

    # Settings that change the content of the notifications and events that
    # the alarm sends when its state changes. These settings apply to the
    # alarm's actions, whichever state triggers them.
    member action_configuration : AWS::CloudWatch::ActionConfiguration, "ActionConfiguration"

    define_shape_methods
  end

  class PutManagedInsightRulesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of `ManagedRules` to enable.
    member managed_rules : ::Array(AWS::CloudWatch::ManagedRule), "ManagedRules", required: true

    define_shape_methods
  end

  class PutManagedInsightRulesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array that lists the rules that could not be enabled.
    member failures : ::Array(AWS::CloudWatch::PartialFailure), "Failures"

    define_shape_methods
  end

  class PutMetricAlarmRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name for the alarm. This name must be unique within the Region.
    #
    # The name must contain only UTF-8 characters, and can't contain ASCII
    # control characters
    member alarm_name : ::String, "AlarmName", required: true

    # The description for the alarm.
    member alarm_description : ::String, "AlarmDescription"

    # Indicates whether actions should be executed during any changes to the
    # alarm state. The default is `TRUE`.
    member actions_enabled : ::Bool, "ActionsEnabled"

    # The actions to execute when this alarm transitions to an `OK` state
    # from any other state. Each action is specified as an Amazon Resource
    # Name (ARN). Valid values:
    #
    # **EC2 actions:**
    #
    # - `arn:aws:automate:region:ec2:stop`
    # - `arn:aws:automate:region:ec2:terminate`
    # - `arn:aws:automate:region:ec2:reboot`
    # - `arn:aws:automate:region:ec2:recover`
    # - `arn:aws:swf:region:account-id:action/actions/AWS_EC2.InstanceId.Stop/1.0`
    # - `arn:aws:swf:region:account-id:action/actions/AWS_EC2.InstanceId.Terminate/1.0`
    # - `arn:aws:swf:region:account-id:action/actions/AWS_EC2.InstanceId.Reboot/1.0`
    # - `arn:aws:swf:region:account-id:action/actions/AWS_EC2.InstanceId.Recover/1.0`
    #
    # **Autoscaling action:**
    #
    # - `arn:aws:autoscaling:region:account-id:scalingPolicy:policy-id:autoScalingGroupName/group-friendly-name:policyName/policy-friendly-name`
    #
    # **Lambda actions:**
    #
    # - Invoke the latest version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name`
    # - Invoke a specific version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:version-number`
    # - Invoke a function by using an alias Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:alias-name`
    #
    # **SNS notification action:**
    #
    # - `arn:aws:sns:region:account-id:sns-topic-name`
    #
    # **SSM integration actions:**
    #
    # - `arn:aws:ssm:region:account-id:opsitem:severity#CATEGORY=category-name`
    # - `arn:aws:ssm-incidents::account-id:responseplan/response-plan-name`
    member ok_actions : ::Array(::String), "OKActions"

    # The actions to execute when this alarm transitions to the `ALARM`
    # state from any other state. Each action is specified as an Amazon
    # Resource Name (ARN). Valid values:
    #
    # **EC2 actions:**
    #
    # - `arn:aws:automate:region:ec2:stop`
    # - `arn:aws:automate:region:ec2:terminate`
    # - `arn:aws:automate:region:ec2:reboot`
    # - `arn:aws:automate:region:ec2:recover`
    # - `arn:aws:swf:region:account-id:action/actions/AWS_EC2.InstanceId.Stop/1.0`
    # - `arn:aws:swf:region:account-id:action/actions/AWS_EC2.InstanceId.Terminate/1.0`
    # - `arn:aws:swf:region:account-id:action/actions/AWS_EC2.InstanceId.Reboot/1.0`
    # - `arn:aws:swf:region:account-id:action/actions/AWS_EC2.InstanceId.Recover/1.0`
    #
    # **Autoscaling action:**
    #
    # - `arn:aws:autoscaling:region:account-id:scalingPolicy:policy-id:autoScalingGroupName/group-friendly-name:policyName/policy-friendly-name`
    #
    # **Lambda actions:**
    #
    # - Invoke the latest version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name`
    # - Invoke a specific version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:version-number`
    # - Invoke a function by using an alias Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:alias-name`
    #
    # **SNS notification action:**
    #
    # - `arn:aws:sns:region:account-id:sns-topic-name`
    #
    # **SSM integration actions:**
    #
    # - `arn:aws:ssm:region:account-id:opsitem:severity#CATEGORY=category-name`
    # - `arn:aws:ssm-incidents::account-id:responseplan/response-plan-name`
    #
    # **Start a Amazon Q Developer operational investigation**
    #
    # `arn:aws:aiops:region:account-id:investigation-group:investigation-group-id`
    member alarm_actions : ::Array(::String), "AlarmActions"

    # The actions to execute when this alarm transitions to the
    # `INSUFFICIENT_DATA` state from any other state. Each action is
    # specified as an Amazon Resource Name (ARN). Valid values:
    #
    # **EC2 actions:**
    #
    # - `arn:aws:automate:region:ec2:stop`
    # - `arn:aws:automate:region:ec2:terminate`
    # - `arn:aws:automate:region:ec2:reboot`
    # - `arn:aws:automate:region:ec2:recover`
    # - `arn:aws:swf:region:account-id:action/actions/AWS_EC2.InstanceId.Stop/1.0`
    # - `arn:aws:swf:region:account-id:action/actions/AWS_EC2.InstanceId.Terminate/1.0`
    # - `arn:aws:swf:region:account-id:action/actions/AWS_EC2.InstanceId.Reboot/1.0`
    # - `arn:aws:swf:region:account-id:action/actions/AWS_EC2.InstanceId.Recover/1.0`
    #
    # **Autoscaling action:**
    #
    # - `arn:aws:autoscaling:region:account-id:scalingPolicy:policy-id:autoScalingGroupName/group-friendly-name:policyName/policy-friendly-name`
    #
    # **Lambda actions:**
    #
    # - Invoke the latest version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name`
    # - Invoke a specific version of a Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:version-number`
    # - Invoke a function by using an alias Lambda function:
    #   `arn:aws:lambda:region:account-id:function:function-name:alias-name`
    #
    # **SNS notification action:**
    #
    # - `arn:aws:sns:region:account-id:sns-topic-name`
    #
    # **SSM integration actions:**
    #
    # - `arn:aws:ssm:region:account-id:opsitem:severity#CATEGORY=category-name`
    # - `arn:aws:ssm-incidents::account-id:responseplan/response-plan-name`
    member insufficient_data_actions : ::Array(::String), "InsufficientDataActions"

    # The name for the metric associated with the alarm. For each
    # `PutMetricAlarm` operation, you must specify either `MetricName`, a
    # `Metrics` array, or an `EvaluationCriteria`.
    #
    # If you are creating an alarm based on a math expression, you cannot
    # specify this parameter, or any of the `Namespace`, `Dimensions`,
    # `Period`, `Unit`, `Statistic`, or `ExtendedStatistic` parameters.
    # Instead, you specify all this information in the `Metrics` array.
    member metric_name : ::String, "MetricName"

    # The namespace for the metric associated specified in `MetricName`.
    member namespace : ::String, "Namespace"

    # The statistic for the metric specified in `MetricName`, other than
    # percentile. For percentile statistics, use `ExtendedStatistic`. When
    # you call `PutMetricAlarm` and specify a `MetricName`, you must specify
    # either `Statistic` or `ExtendedStatistic,` but not both.
    member statistic : (AWS::CloudWatch::Statistic | ::String), "Statistic", converter: AWS::CloudWatch::Converters::Statistic

    # The extended statistic for the metric specified in `MetricName`. When
    # you call `PutMetricAlarm` and specify a `MetricName`, you must specify
    # either `Statistic` or `ExtendedStatistic` but not both.
    #
    # If you specify `ExtendedStatistic`, the following are valid values:
    #
    # - `p90`
    # - `tm90`
    # - `tc90`
    # - `ts90`
    # - `wm90`
    # - `IQM`
    # - `PR(n:m)` where n and m are values of the metric
    # - `TC(X%:X%)` where X is between 10 and 90 inclusive.
    # - `TM(X%:X%)` where X is between 10 and 90 inclusive.
    # - `TS(X%:X%)` where X is between 10 and 90 inclusive.
    # - `WM(X%:X%)` where X is between 10 and 90 inclusive.
    #
    # For more information about these extended statistics, see [CloudWatch
    # statistics
    # definitions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Statistics-definitions.html).
    member extended_statistic : ::String, "ExtendedStatistic"

    # The dimensions for the metric specified in `MetricName`.
    member dimensions : ::Array(AWS::CloudWatch::Dimension), "Dimensions"

    # The length, in seconds, used each time the metric specified in
    # `MetricName` is evaluated. Valid values are 10, 20, 30, and any
    # multiple of 60.
    #
    # `Period` is required for alarms based on static thresholds. If you are
    # creating an alarm based on a metric math expression, you specify the
    # period for each metric within the objects in the `Metrics` array.
    #
    # Be sure to specify 10, 20, or 30 only for metrics that are stored by a
    # `PutMetricData` call with a `StorageResolution` of 1. If you specify a
    # period of 10, 20, or 30 for a metric that does not have sub-minute
    # resolution, the alarm still attempts to gather data at the period rate
    # that you specify. In this case, it does not receive data for the
    # attempts that do not correspond to a one-minute data resolution, and
    # the alarm might often lapse into INSUFFICENT_DATA status. Specifying
    # 10, 20, or 30 also sets this alarm as a high-resolution alarm, which
    # has a higher charge than other alarms. For more information about
    # pricing, see [Amazon CloudWatch
    # Pricing](https://aws.amazon.com/cloudwatch/pricing/).
    #
    # An alarm's total current evaluation period can be no longer than seven
    # days, so `Period` multiplied by `EvaluationPeriods` can't be more than
    # 604,800 seconds. For alarms with a period of less than one hour (3,600
    # seconds), the total evaluation period can't be longer than one day
    # (86,400 seconds).
    member period : ::Int32, "Period"

    # The unit of measure for the statistic. For example, the units for the
    # Amazon EC2 NetworkIn metric are Bytes because NetworkIn tracks the
    # number of bytes that an instance receives on all network interfaces.
    # You can also specify a unit when you create a custom metric. Units
    # help provide conceptual meaning to your data. Metric data points that
    # specify a unit of measure, such as Percent, are aggregated separately.
    # If you are creating an alarm based on a metric math expression, you
    # can specify the unit for each metric (if needed) within the objects in
    # the `Metrics` array.
    #
    # If you don't specify `Unit`, CloudWatch retrieves all unit types that
    # have been published for the metric and attempts to evaluate the alarm.
    # Usually, metrics are published with only one unit, so the alarm works
    # as intended.
    #
    # However, if the metric is published with multiple types of units and
    # you don't specify a unit, the alarm's behavior is not defined and it
    # behaves unpredictably.
    #
    # We recommend omitting `Unit` so that you don't inadvertently specify
    # an incorrect unit that is not published for this metric. Doing so
    # causes the alarm to be stuck in the `INSUFFICIENT DATA` state.
    member unit : (AWS::CloudWatch::StandardUnit | ::String), "Unit", converter: AWS::CloudWatch::Converters::StandardUnit

    # The number of periods over which data is compared to the specified
    # threshold. If you are setting an alarm that requires that a number of
    # consecutive data points be breaching to trigger the alarm, this value
    # specifies that number. If you are setting an "M out of N" alarm, this
    # value is the N.
    member evaluation_periods : ::Int32, "EvaluationPeriods"

    # The number of data points that must be breaching to trigger the alarm.
    # This is used only if you are setting an "M out of N" alarm. In that
    # case, this value is the M. For more information, see [Evaluating an
    # Alarm](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/AlarmThatSendsEmail.html#alarm-evaluation)
    # in the *Amazon CloudWatch User Guide*.
    member datapoints_to_alarm : ::Int32, "DatapointsToAlarm"

    # The value against which the specified statistic is compared.
    #
    # This parameter is required for alarms based on static thresholds, but
    # should not be used for alarms based on anomaly detection models.
    member threshold : ::Float64, "Threshold", converter: AWS::JSON::Float64Converter

    # The arithmetic operation to use when comparing the specified statistic
    # and threshold. The specified statistic value is used as the first
    # operand.
    #
    # The values `LessThanLowerOrGreaterThanUpperThreshold`,
    # `LessThanLowerThreshold`, and `GreaterThanUpperThreshold` are used
    # only for alarms based on anomaly detection models.
    member comparison_operator : (AWS::CloudWatch::ComparisonOperator | ::String), "ComparisonOperator", converter: AWS::CloudWatch::Converters::ComparisonOperator

    # Sets how this alarm is to handle missing data points. If
    # `TreatMissingData` is omitted, the default behavior of `missing` is
    # used. For more information, see [Configuring How CloudWatch Alarms
    # Treats Missing
    # Data](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/AlarmThatSendsEmail.html#alarms-and-missing-data).
    #
    # Valid Values: `breaching | notBreaching | ignore | missing`
    #
    # **Note:**
    #
    # Alarms that evaluate metrics in the `AWS/DynamoDB` namespace always
    # `ignore` missing data even if you choose a different option for
    # `TreatMissingData`. When an `AWS/DynamoDB` metric has missing data,
    # alarms that evaluate that metric remain in their current state.
    #
    # **Note:**
    #
    # This parameter is not applicable to PromQL alarms.
    member treat_missing_data : ::String, "TreatMissingData"

    # Used only for alarms based on percentiles. If you specify `ignore`,
    # the alarm state does not change during periods with too few data
    # points to be statistically significant. If you specify `evaluate` or
    # omit this parameter, the alarm is always evaluated and possibly
    # changes state no matter how many data points are available. For more
    # information, see [Percentile-Based CloudWatch Alarms and Low Data
    # Samples](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/AlarmThatSendsEmail.html#percentiles-with-low-samples).
    #
    # Valid Values: `evaluate | ignore`
    member evaluate_low_sample_count_percentile : ::String, "EvaluateLowSampleCountPercentile"

    # An array of `MetricDataQuery` structures that enable you to create an
    # alarm based on the result of a metric math expression. For each
    # `PutMetricAlarm` operation, you must specify either `MetricName`, a
    # `Metrics` array, or an `EvaluationCriteria`.
    #
    # Each item in the `Metrics` array either retrieves a metric or performs
    # a math expression.
    #
    # One item in the `Metrics` array is the expression that the alarm
    # watches. You designate this expression by setting `ReturnData` to true
    # for this object in the array. For more information, see
    # [MetricDataQuery](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_MetricDataQuery.html).
    #
    # If you use the `Metrics` parameter, you cannot include the
    # `Namespace`, `MetricName`, `Dimensions`, `Period`, `Unit`,
    # `Statistic`, or `ExtendedStatistic` parameters of `PutMetricAlarm` in
    # the same operation. Instead, you retrieve the metrics you are using in
    # your math expression as part of the `Metrics` array.
    member metrics : ::Array(AWS::CloudWatch::MetricDataQuery), "Metrics"

    # A list of key-value pairs to associate with the alarm. You can
    # associate as many as 50 tags with an alarm. To be able to associate
    # tags with the alarm when you create the alarm, you must have the
    # `cloudwatch:TagResource` permission.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions by granting a user permission to
    # access or change only resources with certain tag values.
    #
    # If you are using this operation to update an existing alarm, any tags
    # you specify in this parameter are ignored. To change the tags of an
    # existing alarm, use
    # [TagResource](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_TagResource.html)
    # or
    # [UntagResource](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_UntagResource.html).
    #
    # To use this field to set tags for an alarm when you create it, you
    # must be signed on with both the `cloudwatch:PutMetricAlarm` and
    # `cloudwatch:TagResource` permissions.
    member tags : ::Array(AWS::CloudWatch::Tag), "Tags"

    # If this is an alarm based on an anomaly detection model, make this
    # value match the ID of the `ANOMALY_DETECTION_BAND` function.
    #
    # For an example of how to use this parameter, see the **Anomaly
    # Detection Model Alarm** example on this page.
    #
    # If your alarm uses this parameter, it cannot have Auto Scaling
    # actions.
    member threshold_metric_id : ::String, "ThresholdMetricId"

    # The evaluation window that the alarm uses to select the range of
    # metric data that it evaluates. Specify either a sliding window or a
    # wall clock window. If you omit this parameter, the alarm uses a
    # sliding window.
    #
    # A sliding window advances each time the alarm is evaluated, forming a
    # rolling time window. A wall clock window aligns the evaluated range to
    # fixed clock boundaries, such as the top of the hour or the start of
    # the day.
    #
    # You can use `EvaluationWindow` with any type of metric alarm except
    # alarms that are based on a PromQL query.
    #
    # For more information, see [Alarm evaluation
    # windows](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/alarm-evaluation-window.html)
    # in the *CloudWatch User Guide*.
    member evaluation_window : AWS::CloudWatch::EvaluationWindow::Type, "EvaluationWindow", converter: AWS::CloudWatch::EvaluationWindow

    # The warm-up configuration for the alarm. A warm-up period delays alarm
    # evaluation after you create or update the alarm. The warm-up period
    # reduces alarm noise from missing data while a new resource or service
    # starts publishing metrics.
    #
    # For more information, see [Alarm warm-up
    # periods](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/alarm-warm-up.html)
    # in the *Amazon CloudWatch User Guide*.
    member warm_up_configuration : AWS::CloudWatch::WarmUpConfiguration, "WarmUpConfiguration"

    # The evaluation criteria for the alarm. For each `PutMetricAlarm`
    # operation, you must specify either `MetricName`, a `Metrics` array, or
    # an `EvaluationCriteria`.
    #
    # If you use the `EvaluationCriteria` parameter, you cannot include the
    # `Namespace`, `MetricName`, `Dimensions`, `Period`, `Unit`,
    # `Statistic`, `ExtendedStatistic`, `Metrics`, `Threshold`,
    # `ComparisonOperator`, `ThresholdMetricId`, `EvaluationPeriods`, or
    # `DatapointsToAlarm` parameters of `PutMetricAlarm` in the same
    # operation. Instead, all evaluation parameters are defined within this
    # structure.
    #
    # For an example of how to use this parameter, see the **PromQL alarm**
    # example on this page.
    member evaluation_criteria : AWS::CloudWatch::EvaluationCriteria::Type, "EvaluationCriteria", converter: AWS::CloudWatch::EvaluationCriteria

    # The frequency, in seconds, at which the alarm is evaluated. Valid
    # values are 10, 20, 30, and any multiple of 60.
    #
    # This parameter is required for alarms that use `EvaluationCriteria`,
    # and cannot be specified for alarms configured with `MetricName` or
    # `Metrics`.
    member evaluation_interval : ::Int32, "EvaluationInterval"

    # Settings that change the content of the notifications and events that
    # the alarm sends when its state changes. These settings apply to the
    # alarm's actions, whichever state triggers them.
    member action_configuration : AWS::CloudWatch::ActionConfiguration, "ActionConfiguration"

    define_shape_methods
  end

  class PutMetricDataRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The namespace for the metric data. You can use ASCII characters for
    # the namespace, except for control characters which are not supported.
    #
    # To avoid conflicts with Amazon Web Services service namespaces, you
    # should not specify a namespace that begins with `AWS/`
    member namespace : ::String, "Namespace", required: true

    # The data for the metrics. Use this parameter if your metrics do not
    # contain associated entities. The array can include no more than 1000
    # metrics per call.
    #
    # The limit of metrics allowed, 1000, is the sum of both
    # `EntityMetricData` and `MetricData` metrics.
    member metric_data : ::Array(AWS::CloudWatch::MetricDatum), "MetricData"

    # Data for metrics that contain associated entity information. You can
    # include up to two `EntityMetricData` objects, each of which can
    # contain a single `Entity` and associated metrics.
    #
    # The limit of metrics allowed, 1000, is the sum of both
    # `EntityMetricData` and `MetricData` metrics.
    member entity_metric_data : ::Array(AWS::CloudWatch::EntityMetricData), "EntityMetricData"

    # Whether to accept valid metric data when an invalid entity is sent.
    #
    # - When set to `true`: Any validation error (for entity or metric data)
    #   will fail the entire request, and no data will be ingested. The
    #   failed operation will return a 400 result with the error.
    # - When set to `false`: Validation errors in the entity will not
    #   associate the metric with the entity, but the metric data will still
    #   be accepted and ingested. Validation errors in the metric data will
    #   fail the entire request, and no data will be ingested. In the case
    #   of an invalid entity, the operation will return a `200` status, but
    #   an additional response header will contain information about the
    #   validation errors. The new header, `X-Amzn-Failure-Message` is an
    #   enumeration of the following values: `InvalidEntity` - The provided
    #   entity is invalid.
    # - `InvalidKeyAttributes` - The provided `KeyAttributes` of an entity
    #   is invalid.
    # - `InvalidAttributes` - The provided `Attributes` of an entity is
    #   invalid.
    # - `InvalidTypeValue` - The provided `Type` in the `KeyAttributes` of
    #   an entity is invalid.
    # - `EntitySizeTooLarge` - The number of `EntityMetricData` objects
    #   allowed is 2.
    # - `MissingRequiredFields` - There are missing required fields in the
    #   `KeyAttributes` for the provided `Type`.
    #
    # For details of the requirements for specifying an entity, see [How to
    # add related information to
    # telemetry](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/adding-your-own-related-telemetry.html)
    # in the *CloudWatch User Guide*.
    #
    # This parameter is *required* when `EntityMetricData` is included.
    member strict_entity_validation : ::Bool, "StrictEntityValidation"

    define_shape_methods
  end

  class PutMetricDataQueryDefinitionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the metric data query definition to update. Omit this
    # parameter to create a definition. CloudWatch then generates the ID and
    # returns it in the response.
    member id : ::String, "Id"

    # **Required.**
    # The name of the metric data query definition. Use slashes (`/`) to
    # organize definitions into folders, for example `team/web/latency`. The
    # path must meet the following requirements:
    #
    # - It must be unique in your account and Region.
    # - It can't start or end with a slash.
    # - It can't contain an empty folder name (`//`).
    # - It can be at most 1,015 bytes when encoded as UTF-8.
    member path : ::String, "Path", required: true

    # **Required.**
    # The query expression, in the language that `Type` specifies.
    # CloudWatch doesn't validate or run the expression when you save it.
    member expression : ::String, "Expression", required: true

    # **Required.**
    # The language of the expression. Valid values are the following:
    #
    # - `PROMQL` – A PromQL query.
    # - `SQL` – A CloudWatch Metrics Insights query.
    # - `METRIC_MATH` – A metric math expression.
    member type_ : (AWS::CloudWatch::QueryType | ::String), "Type", converter: AWS::CloudWatch::Converters::QueryType, required: true

    # A list of key-value pairs to associate with the metric data query
    # definition. You can use tags to categorize definitions and to control
    # access to them. Tags are applied only when the request creates a
    # definition, that is, when you omit `Id`. To change the tags of an
    # existing definition, use `TagResource` and `UntagResource`.
    member tags : ::Array(AWS::CloudWatch::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", path="
      @path.inspect(io)
      io << ", expression="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class PutMetricDataQueryDefinitionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the metric data query definition.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the metric data query definition.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The path of the metric data query definition.
    member path : ::String, "Path", required: true

    # **Required.**
    # The query expression.
    member expression : ::String, "Expression", required: true

    # **Required.**
    # The language of the expression.
    member type_ : (AWS::CloudWatch::QueryType | ::String), "Type", converter: AWS::CloudWatch::Converters::QueryType, required: true

    # **Required.**
    # The date and time when you created the metric data query definition.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when you last updated the metric data query
    # definition.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", path="
      @path.inspect(io)
      io << ", expression="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class PutMetricStreamRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # If you are creating a new metric stream, this is the name for the new
    # stream. The name must be different than the names of other metric
    # streams in this account and Region.
    #
    # If you are updating a metric stream, specify the name of that stream
    # here.
    #
    # Valid characters are A-Z, a-z, 0-9, "-" and "_".
    member name : ::String, "Name", required: true

    # If you specify this parameter, the stream sends only the metrics from
    # the metric namespaces that you specify here.
    #
    # You cannot include `IncludeFilters` and `ExcludeFilters` in the same
    # operation.
    member include_filters : ::Array(AWS::CloudWatch::MetricStreamFilter), "IncludeFilters"

    # If you specify this parameter, the stream sends metrics from all
    # metric namespaces except for the namespaces that you specify here.
    #
    # You cannot include `ExcludeFilters` and `IncludeFilters` in the same
    # operation.
    member exclude_filters : ::Array(AWS::CloudWatch::MetricStreamFilter), "ExcludeFilters"

    # **Required.**
    # The ARN of the Amazon Kinesis Data Firehose delivery stream to use for
    # this metric stream. This Amazon Kinesis Data Firehose delivery stream
    # must already exist and must be in the same account as the metric
    # stream.
    member firehose_arn : ::String, "FirehoseArn", required: true

    # **Required.**
    # The ARN of an IAM role that this metric stream will use to access
    # Amazon Kinesis Data Firehose resources. This IAM role must already
    # exist and must be in the same account as the metric stream. This IAM
    # role must include the following permissions:
    #
    # - firehose:PutRecord
    # - firehose:PutRecordBatch
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The output format for the stream. Valid values are `json`,
    # `opentelemetry1.0`, and `opentelemetry0.7`. For more information about
    # metric stream output formats, see [Metric streams output
    # formats](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-metric-streams-formats.html).
    member output_format : (AWS::CloudWatch::MetricStreamOutputFormat | ::String), "OutputFormat", converter: AWS::CloudWatch::Converters::MetricStreamOutputFormat, required: true

    # A list of key-value pairs to associate with the metric stream. You can
    # associate as many as 50 tags with a metric stream.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions by granting a user permission to
    # access or change only resources with certain tag values.
    #
    # You can use this parameter only when you are creating a new metric
    # stream. If you are using this operation to update an existing metric
    # stream, any tags you specify in this parameter are ignored. To change
    # the tags of an existing metric stream, use
    # [TagResource](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_TagResource.html)
    # or
    # [UntagResource](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_UntagResource.html).
    member tags : ::Array(AWS::CloudWatch::Tag), "Tags"

    # By default, a metric stream always sends the `MAX`, `MIN`, `SUM`, and
    # `SAMPLECOUNT` statistics for each metric that is streamed. You can use
    # this parameter to have the metric stream also send additional
    # statistics in the stream. This array can have up to 100 members.
    #
    # For each entry in this array, you specify one or more metrics and the
    # list of additional statistics to stream for those metrics. The
    # additional statistics that you can stream depend on the stream's
    # `OutputFormat`. If the `OutputFormat` is `json`, you can stream any
    # additional statistic that is supported by CloudWatch, listed in
    # [CloudWatch statistics
    # definitions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Statistics-definitions.html).
    # If the `OutputFormat` is `opentelemetry1.0` or `opentelemetry0.7`, you
    # can stream percentile statistics such as p95, p99.9, and so on.
    member statistics_configurations : ::Array(AWS::CloudWatch::MetricStreamStatisticsConfiguration), "StatisticsConfigurations"

    # If you are creating a metric stream in a monitoring account, specify
    # `true` to include metrics from source accounts in the metric stream.
    member include_linked_accounts_metrics : ::Bool, "IncludeLinkedAccountsMetrics"

    define_shape_methods
  end

  class PutMetricStreamResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the metric stream.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::QueryType, QueryType,
    {Promql, "PROMQL", ""},
    {Sql, "SQL", ""},
    {MetricMath, "METRIC_MATH", ""},
  )

  # Specifies one range of days or times to exclude from use for training an
  # anomaly detection model.
  class Range
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The start time of the range to exclude. The format is
    # `yyyy-MM-dd'T'HH:mm:ss`. For example, `2019-07-01T23:59:59`.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end time of the range to exclude. The format is
    # `yyyy-MM-dd'T'HH:mm:ss`. For example, `2019-07-01T23:59:59`.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::RecentlyActive, RecentlyActive,
    {Pt3H, "PT3H", ""},
  )

  struct ResourceConflictPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation could not be completed because the request conflicts with
  # the current state of the alarm or its underlying scheduled query
  # resource.
  class ResourceConflict < ServiceError
    cbor_error ResourceConflictPayload, message: message
  end

  # Specifies which metrics Amazon CloudWatch collects for a resource
  # metrics configuration. Include this in a
  # [CreateResourceMetricsConfiguration](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_CreateResourceMetricsConfiguration.html)
  # or
  # [UpdateResourceMetricsConfiguration](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_UpdateResourceMetricsConfiguration.html)
  # request to limit collection to a specific set of metrics. If you omit
  # metric selections, Amazon CloudWatch collects all available detailed
  # metrics for the resource.
  class ResourceMetricSelection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The names of the metrics to collect for the resource. Amazon
    # CloudWatch collects only the metrics that you list here.
    member include_metrics : ::Array(::String), "IncludeMetrics", required: true

    define_shape_methods
  end

  # Represents a resource metrics configuration for an Amazon Web Services
  # resource. A resource metrics configuration enables detailed metric
  # collection for the resource that is identified by its Amazon Resource
  # Name (ARN). Each Amazon Web Services resource can have only one resource
  # metrics configuration.
  #
  # This structure is returned by the
  # [CreateResourceMetricsConfiguration](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_CreateResourceMetricsConfiguration.html),
  # [UpdateResourceMetricsConfiguration](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_UpdateResourceMetricsConfiguration.html),
  # and
  # [GetResourceMetricsConfiguration](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetResourceMetricsConfiguration.html)
  # operations.
  class ResourceMetricsConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services resource
    # that this configuration applies to.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The date and time that the resource metrics configuration was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the resource metrics configuration was last
    # updated. When the configuration is first created, this value is the
    # same as `CreatedAt`.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The metrics that Amazon CloudWatch collects for the resource. If this
    # field is not present, Amazon CloudWatch collects all available
    # detailed metrics for the resource.
    member metric_selections : ::Array(AWS::CloudWatch::ResourceMetricSelection), "MetricSelections"

    define_shape_methods
  end

  struct ResourceNotFoundPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The named resource does not exist.
  class ResourceNotFound < ServiceError
    cbor_error ResourceNotFoundPayload, message: message
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member resource_type : ::String, "ResourceType"

    member resource_id : ::String, "ResourceId"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The named resource does not exist.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # Defines the schedule configuration for an alarm mute rule.
  #
  # The rule contains a schedule that specifies when and how long alarms
  # should be muted. The schedule can be a recurring pattern using cron
  # expressions or a one-time mute window using at expressions.
  class Rule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The schedule configuration that defines when the mute rule activates
    # and how long it remains active.
    member schedule : AWS::CloudWatch::Schedule, "Schedule", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::ScanBy, ScanBy,
    {TimestampDescending, "TimestampDescending", ""},
    {TimestampAscending, "TimestampAscending", ""},
  )

  # Specifies when and how long an alarm mute rule is active.
  #
  # The schedule uses either a cron expression for recurring mute windows or
  # an at expression for one-time mute windows. When the schedule activates,
  # the mute rule mutes alarm actions for the specified duration.
  class Schedule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The schedule expression that defines when the mute rule activates. The
    # expression must be between 1 and 256 characters in length.
    #
    # You can use one of two expression formats:
    #
    # - **Cron expressions** - For recurring mute windows. Format:
    #   `cron(Minutes Hours Day-of-month Month Day-of-week)` Examples:
    #   `cron(0 2 * * *)` - Activates daily at 2:00 AM
    # - `cron(0 2 * * SUN)` - Activates every Sunday at 2:00 AM for weekly
    #   system maintenance
    # - `cron(0 1 1 * *)` - Activates on the first day of each month at 1:00
    #   AM for monthly database maintenance
    # - `cron(0 18 * * FRI)` - Activates every Friday at 6:00 PM
    # - `cron(0 23 * * *)` - Activates every day at 11:00 PM during nightly
    #   backup operations
    #
    # The characters `*`, `-`, and `,` are supported in all fields. English
    # names can be used for the month (JAN-DEC) and day of week (SUN-SAT)
    # fields.
    #
    # **At expressions** - For one-time mute windows. Format:
    # `at(yyyy-MM-ddThh:mm)`
    #
    # Examples:
    #
    # - `at(2024-05-10T14:00)` - Activates once on May 10, 2024 at 2:00 PM
    #   during an active incident response session
    # - `at(2024-12-23T00:00)` - Activates once on December 23, 2024 at
    #   midnight during annual company shutdown
    member expression : ::String, "Expression", required: true

    # **Required.**
    # The length of time that alarms remain muted when the schedule
    # activates. The duration must be between 1 and 50 characters in length.
    #
    # Specify the duration using ISO 8601 duration format with a minimum of
    # 1 minute (`PT1M`) and maximum of 15 days (`P15D`).
    #
    # Examples:
    #
    # - `PT4H` - 4 hours for weekly system maintenance
    # - `P2DT12H` - 2 days and 12 hours for weekend muting from Friday 6:00
    #   PM to Monday 6:00 AM
    # - `PT6H` - 6 hours for monthly database maintenance
    # - `PT2H` - 2 hours for nightly backup operations
    # - `P7D` - 7 days for annual company shutdown
    #
    # The duration begins when the schedule expression time is reached. For
    # recurring schedules, the duration applies to each occurrence.
    member duration : ::String, "Duration", required: true

    # The time zone to use when evaluating the schedule expression. The time
    # zone must be between 1 and 50 characters in length.
    #
    # Specify the time zone using standard timezone identifiers (for
    # example, `America/New_York`, `Europe/London`, or `Asia/Tokyo`).
    #
    # If you don't specify a time zone, UTC is used by default. The time
    # zone affects how cron and at expressions are interpreted, as well as
    # start and expire dates you specify
    #
    # Examples:
    #
    # - `America/New_York` - Eastern Time (US)
    # - `America/Los_Angeles` - Pacific Time (US)
    # - `Europe/London` - British Time
    # - `Asia/Tokyo` - Japan Standard Time
    # - `UTC` - Coordinated Universal Time
    member timezone : ::String, "Timezone"

    define_shape_methods
  end

  # Contains the schedule expression and time-range offsets that define when
  # a scheduled query runs and what time range each execution covers.
  class ScheduleConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The schedule expression that defines how often the underlying
    # CloudWatch Logs scheduled query runs. Specify a `rate()` expression,
    # for example `rate(5 minutes)`.
    member schedule_expression : ::String, "ScheduleExpression", required: true

    # **Required.**
    # The offset, in seconds, before the scheduled execution time at which
    # the query time range begins. For example, an offset of 360 (6 minutes)
    # on a query running at 12:05:00 starts the query time range at
    # 11:59:00.
    member start_time_offset : ::Int64, "StartTimeOffset", required: true

    # The offset, in seconds, before the scheduled execution time at which
    # the query time range ends. Must be non-negative and less than
    # `StartTimeOffset`. The default is 0.
    member end_time_offset : ::Int64, "EndTimeOffset"

    define_shape_methods
  end

  # The configuration of the CloudWatch Logs scheduled query that backs a
  # log alarm.
  class ScheduledQueryConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The CloudWatch Logs query to execute on each scheduled run. Length
    # constraints: maximum of 10,000 characters.
    member query_string : ::String, "QueryString", required: true

    # The log groups to query. Each entry can be a log group name or ARN.
    # Use the ARN form when querying log groups in a different account (for
    # example, when running cross-account queries from a monitoring
    # account). The list must contain between 1 and 50 entries.
    member log_group_identifiers : ::Array(::String), "LogGroupIdentifiers"

    # The Amazon Resource Name (ARN) of the CloudWatch Logs scheduled query
    # that the alarm uses. This field is populated in `DescribeAlarms`
    # responses.
    member query_arn : ::String, "QueryARN"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that CloudWatch assumes
    # when executing the scheduled query against the configured log groups.
    member scheduled_query_role_arn : ::String, "ScheduledQueryRoleARN", required: true

    # **Required.**
    # The schedule and time-range offset configuration for the underlying
    # scheduled query.
    member schedule_configuration : AWS::CloudWatch::ScheduleConfiguration, "ScheduleConfiguration", required: true

    # **Required.**
    # The expression that defines how to aggregate query results into one or
    # more scalar values for alarm evaluation. For example, `count(*)` or
    # `avg(latency) by host | sort desc`. Length constraints: minimum 1
    # character, maximum 2048 characters.
    member aggregation_expression : ::String, "AggregationExpression", required: true

    # A list of key-value pairs to associate with the underlying scheduled
    # query resource.
    member tags : ::Array(AWS::CloudWatch::Tag), "Tags"

    define_shape_methods
  end

  class SetAlarmStateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the alarm.
    member alarm_name : ::String, "AlarmName", required: true

    # **Required.**
    # The value of the state.
    member state_value : (AWS::CloudWatch::StateValue | ::String), "StateValue", converter: AWS::CloudWatch::Converters::StateValue, required: true

    # **Required.**
    # The reason that this alarm is set to this specific state, in text
    # format.
    member state_reason : ::String, "StateReason", required: true

    # The reason that this alarm is set to this specific state, in JSON
    # format.
    #
    # For SNS or EC2 alarm actions, this is just informational. But for EC2
    # Auto Scaling or application Auto Scaling alarm actions, the Auto
    # Scaling policy uses the information in this field to take the correct
    # action.
    member state_reason_data : ::String, "StateReasonData"

    define_shape_methods
  end

  # Designates the CloudWatch metric and statistic that provides the time
  # series the anomaly detector uses as input. If you have enabled unified
  # cross-account observability, and this account is a monitoring account,
  # the metric can be in the same account or a source account.
  class SingleMetricAnomalyDetector
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If the CloudWatch metric that provides the time series that the
    # anomaly detector uses as input is in another account, specify that
    # account ID here. If you omit this parameter, the current account is
    # used.
    member account_id : ::String, "AccountId"

    # The namespace of the metric to create the anomaly detection model for.
    member namespace : ::String, "Namespace"

    # The name of the metric to create the anomaly detection model for.
    member metric_name : ::String, "MetricName"

    # The metric dimensions to create the anomaly detection model for.
    member dimensions : ::Array(AWS::CloudWatch::Dimension), "Dimensions"

    # The statistic to use for the metric and anomaly detection model.
    member stat : ::String, "Stat"

    define_shape_methods
  end

  # An evaluation window that advances each time the alarm is evaluated,
  # forming a rolling time window. This is the default evaluation window. A
  # sliding window has no additional configuration options.
  #
  # Choose a sliding window when you need the fastest detection and the
  # calendar boundaries of the data don't matter, such as for continuous
  # performance, latency, or resource-exhaustion monitoring.
  class SlidingWindow
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::StandardUnit, StandardUnit,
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

  class StartMetricStreamsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The array of the names of metric streams to start streaming.
    #
    # This is an "all or nothing" operation. If you do not have permission
    # to access all of the metric streams that you list here, then none of
    # the streams that you list in the operation will start streaming.
    member names : ::Array(::String), "Names", required: true

    define_shape_methods
  end

  class StartMetricStreamsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class StartOTelEnrichmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The metric namespaces, and the metric names, to enrich. If this
    # parameter is omitted, every namespace that Amazon CloudWatch supports
    # for enrichment is in scope.
    #
    # A maximum of 100 filters is allowed across `IncludeFilters` and
    # `ExcludeFilters` combined.
    member include_filters : ::Array(AWS::CloudWatch::OTelEnrichmentMetricSelector), "IncludeFilters"

    # The metric namespaces, and the metric names, to leave unenriched. If
    # this parameter is omitted, nothing is excluded.
    #
    # Amazon CloudWatch applies `ExcludeFilters` after `IncludeFilters`, so
    # a metric that both parameters match is not enriched.
    #
    # A maximum of 100 filters is allowed across `IncludeFilters` and
    # `ExcludeFilters` combined.
    member exclude_filters : ::Array(AWS::CloudWatch::OTelEnrichmentMetricSelector), "ExcludeFilters"

    # Specifies whether enriched metrics include resource tag labels. If
    # `true`, enriched metrics include resource tag labels. If `false`, they
    # include resource ARN labels but no resource tag labels. If you omit
    # this parameter, the default is `true`.
    #
    # When `EnableTagEnrichment` is `true`, enriched metrics that carry
    # resource tag labels are charged at the OTel enrichment rate. For more
    # information, see [Amazon CloudWatch
    # Pricing](https://aws.amazon.com/cloudwatch/pricing/).
    member enable_tag_enrichment : ::Bool, "EnableTagEnrichment"

    define_shape_methods
  end

  class StartOTelEnrichmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The include filters that are stored for the account.
    member include_filters : ::Array(AWS::CloudWatch::OTelEnrichmentMetricSelector), "IncludeFilters"

    # The exclude filters that are stored for the account.
    member exclude_filters : ::Array(AWS::CloudWatch::OTelEnrichmentMetricSelector), "ExcludeFilters"

    # The date and time that enrichment started for the account.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the enrichment configuration for the account
    # was last stored.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether enriched metrics include resource tag labels for the
    # account.
    member enable_tag_enrichment : ::Bool, "EnableTagEnrichment"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::StateValue, StateValue,
    {Ok, "OK", ""},
    {Alarm, "ALARM", ""},
    {InsufficientData, "INSUFFICIENT_DATA", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::Statistic, Statistic,
    {SampleCount, "SampleCount", ""},
    {Average, "Average", ""},
    {Sum, "Sum", ""},
    {Minimum, "Minimum", ""},
    {Maximum, "Maximum", ""},
  )

  # Represents a set of statistics that describes a specific metric.
  class StatisticSet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The number of samples used for the statistic set.
    member sample_count : ::Float64, "SampleCount", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The sum of values for the sample set.
    member sum : ::Float64, "Sum", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The minimum value of the sample set.
    member minimum : ::Float64, "Minimum", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The maximum value of the sample set.
    member maximum : ::Float64, "Maximum", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatch::StatusCode, StatusCode,
    {Complete, "Complete", ""},
    {InternalError, "InternalError", ""},
    {PartialData, "PartialData", ""},
    {Forbidden, "Forbidden", ""},
  )

  class StopMetricStreamsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The array of the names of metric streams to stop streaming.
    #
    # This is an "all or nothing" operation. If you do not have permission
    # to access all of the metric streams that you list here, then none of
    # the streams that you list in the operation will stop streaming.
    member names : ::Array(::String), "Names", required: true

    define_shape_methods
  end

  class StopMetricStreamsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class StopOTelEnrichmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class StopOTelEnrichmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # A key-value pair associated with a CloudWatch resource.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A string that you can use to assign a value. The combination of tag
    # keys and values can help you organize and categorize your resources.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value for the specified tag key.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the CloudWatch resource that you're adding tags to.
    #
    # The ARN format of an alarm is
    # `arn:aws:cloudwatch:Region:account-id:alarm:alarm-name`
    #
    # The ARN format of a Contributor Insights rule is
    # `arn:aws:cloudwatch:Region:account-id:insight-rule/insight-rule-name`
    #
    # The ARN format of a dashboard is
    # `arn:aws:cloudwatch::account-id:dashboard/dashboard-name`
    #
    # The ARN format of a metric stream is
    # `arn:aws:cloudwatch:Region:account-id:metric-stream/metric-stream-name`
    #
    # For more information about ARN format, see [Resource Types Defined by
    # Amazon
    # CloudWatch](https://docs.aws.amazon.com/IAM/latest/UserGuide/list_amazoncloudwatch.html#amazoncloudwatch-resources-for-iam-policies)
    # in the *Amazon Web Services General Reference*.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The list of key-value pairs to associate with the alarm.
    member tags : ::Array(AWS::CloudWatch::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the CloudWatch resource that you're removing tags from.
    #
    # The ARN format of an alarm is
    # `arn:aws:cloudwatch:Region:account-id:alarm:alarm-name`
    #
    # The ARN format of a Contributor Insights rule is
    # `arn:aws:cloudwatch:Region:account-id:insight-rule/insight-rule-name`
    #
    # The ARN format of a dashboard is
    # `arn:aws:cloudwatch::account-id:dashboard/dashboard-name`
    #
    # The ARN format of a metric stream is
    # `arn:aws:cloudwatch:Region:account-id:metric-stream/metric-stream-name`
    #
    # For more information about ARN format, see [Resource Types Defined by
    # Amazon
    # CloudWatch](https://docs.aws.amazon.com/IAM/latest/UserGuide/list_amazoncloudwatch.html#amazoncloudwatch-resources-for-iam-policies)
    # in the *Amazon Web Services General Reference*.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateOTelEnrichmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The metric namespaces, and the metric names, to enrich. If this
    # parameter is omitted, every namespace that Amazon CloudWatch supports
    # for enrichment is in scope.
    #
    # A maximum of 100 filters is allowed across `IncludeFilters` and
    # `ExcludeFilters` combined.
    member include_filters : ::Array(AWS::CloudWatch::OTelEnrichmentMetricSelector), "IncludeFilters"

    # The metric namespaces, and the metric names, to leave unenriched. If
    # this parameter is omitted, nothing is excluded.
    #
    # Amazon CloudWatch applies `ExcludeFilters` after `IncludeFilters`, so
    # a metric that both parameters match is not enriched.
    #
    # A maximum of 100 filters is allowed across `IncludeFilters` and
    # `ExcludeFilters` combined.
    member exclude_filters : ::Array(AWS::CloudWatch::OTelEnrichmentMetricSelector), "ExcludeFilters"

    # Specifies whether enriched metrics include resource tag labels. If
    # `true`, enriched metrics include resource tag labels. If `false`, they
    # include resource ARN labels but no resource tag labels. If you omit
    # this parameter, the stored value is not changed. The operation also
    # replaces the stored filters, so to change only this setting, specify
    # the current `IncludeFilters` and `ExcludeFilters` in the same request.
    #
    # When `EnableTagEnrichment` is `true`, enriched metrics that carry
    # resource tag labels are charged at the OTel enrichment rate. For more
    # information, see [Amazon CloudWatch
    # Pricing](https://aws.amazon.com/cloudwatch/pricing/).
    member enable_tag_enrichment : ::Bool, "EnableTagEnrichment"

    define_shape_methods
  end

  class UpdateOTelEnrichmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The include filters that are stored for the account after the
    # replacement. This parameter is omitted when the request cleared the
    # include filters, which means that every supported namespace is in
    # scope.
    member include_filters : ::Array(AWS::CloudWatch::OTelEnrichmentMetricSelector), "IncludeFilters"

    # The exclude filters that are stored for the account after the
    # replacement. This parameter is omitted when the request cleared the
    # exclude filters, which means that nothing is excluded.
    member exclude_filters : ::Array(AWS::CloudWatch::OTelEnrichmentMetricSelector), "ExcludeFilters"

    # The date and time that enrichment started for the account.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the enrichment configuration for the account
    # was last stored.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether enriched metrics include resource tag labels for the
    # account after the update. If the request omits `EnableTagEnrichment`,
    # this is the value that was already stored.
    member enable_tag_enrichment : ::Bool, "EnableTagEnrichment"

    define_shape_methods
  end

  # Specifies the resource ARN and optional replacement metric selections
  # for an `UpdateResourceMetricsConfiguration` request.
  class UpdateResourceMetricsConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services resource to
    # update the resource metrics configuration for.
    member resource_arn : ::String, "ResourceArn", required: true

    # Specifies which metrics Amazon CloudWatch collects for the resource.
    # The selections that you provide completely replace any existing metric
    # selections.
    #
    # If you omit this parameter, Amazon CloudWatch removes any existing
    # metric selection filter and collects all available detailed metrics
    # for the resource.
    member metric_selections : ::Array(AWS::CloudWatch::ResourceMetricSelection), "MetricSelections"

    define_shape_methods
  end

  # Returns the updated resource metrics configuration.
  class UpdateResourceMetricsConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource metrics configuration after the update was applied.
    member resource_metrics_configuration : AWS::CloudWatch::ResourceMetricsConfiguration, "ResourceMetricsConfiguration", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed validation. One or more input parameters do not
  # satisfy the constraints that the operation requires.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  # An evaluation window that aligns the evaluated range to fixed clock
  # boundaries that match the alarm's period, such as the top of the hour,
  # midnight, or the start of the calendar week, optionally in a specific
  # time zone.
  #
  # When you use a wall clock window, the alarm's period must be 1 minute
  # (60 seconds), 5 minutes (300 seconds), 1 hour (3,600 seconds), 1 day
  # (86,400 seconds), or 1 week (604,800 seconds). Other period values
  # aren't supported with a wall clock window.
  #
  # Choose a wall clock window when your monitoring is tied to a business or
  # calendar period, such as daily reports, batch jobs, or backups, or when
  # you want alarm evaluations to match the periods shown on a metric
  # dashboard.
  class WallClockWindow
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The time zone to use when the alarm aligns the evaluation window to
    # clock boundaries. You can specify an IANA time zone name (for example,
    # `America/New_York`), a fixed UTC offset (for example, `+05:30`), or an
    # offset-prefixed identifier (for example, `UTC+05:30`). The offset must
    # be aligned to a multiple of 5 minutes. If you don't specify a time
    # zone, CloudWatch uses `UTC`.
    #
    # The time zone affects window alignment for all periods, including
    # periods of one hour or shorter.
    member timezone : ::String, "Timezone"

    define_shape_methods
  end

  # The configuration settings that define the warm-up behavior for an
  # alarm. Use these settings to delay alarm evaluation after you create or
  # update the alarm, which reduces alarm noise while a new resource or
  # service starts publishing data.
  #
  # During the warm-up period, the alarm stays in `INSUFFICIENT_DATA` and
  # does not perform alarm actions.
  class WarmUpConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The length of the warm-up period, in minutes. After you create or
    # update the alarm, the alarm stays in `INSUFFICIENT_DATA` for this
    # duration. During this time, the alarm does not perform alarm actions.
    #
    # You can change this value at any time, including after the warm-up
    # period ends. If you change it after the warm-up period ends, the new
    # value does not restart the warm-up period.
    member warm_up_period_duration_in_minutes : ::Int32, "WarmUpPeriodDurationInMinutes", required: true

    # Specifies whether the alarm waits for the full warm-up period before
    # it starts to evaluate. The default is `false`. If `true`, the alarm
    # waits the entire `WarmUpPeriodDurationInMinutes` before it starts to
    # evaluate, even if metric data arrives earlier. If `false`, the alarm
    # ends the warm-up period early. Evaluation begins as soon as the alarm
    # has enough metric data to fill its evaluation window.
    member only_start_evaluating_after_warm_up_period_ends : ::Bool, "OnlyStartEvaluatingAfterWarmUpPeriodEnds"

    define_shape_methods
  end
end
