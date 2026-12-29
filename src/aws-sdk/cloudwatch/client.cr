require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::CloudWatch
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("GraniteServiceVersion20100801", "monitoring", config, query_compatible: true, sdk_id: "CloudWatch")
    end

    # Associates an Amazon Web Services Key Management Service (Amazon Web
    # Services KMS) customer managed key with the specified dataset. After
    # this operation completes, all data published to the dataset is
    # encrypted at rest using the specified KMS key. Callers must have
    # `kms:Decrypt` permission on the key to read the encrypted data.
    #
    # Only the `default` dataset is supported. The `default` dataset is
    # implicit for every account in every Region — you do not need to
    # create it before calling this operation.
    #
    # You can call `AssociateDatasetKmsKey` on a dataset that is already
    # associated with a KMS key to replace the existing key with a different
    # one. The caller must have `kms:Decrypt` permission on both the current
    # key and the new key.
    #
    # **Note:**
    #
    # If the currently associated key has been deleted, is scheduled for
    # deletion, is pending import, is unavailable, or has been disabled,
    # Amazon CloudWatch does not require `kms:Decrypt` permission on the
    # current key and the rotation proceeds. If the key was only disabled,
    # consider re-enabling it instead of rotating, because re-enabling
    # allows Amazon CloudWatch to resume decrypting your existing metric
    # data encrypted with that key.
    #
    # The KMS key that you specify must meet all of the following
    # requirements:
    #
    # - It must be a symmetric encryption KMS key (key spec
    #   `SYMMETRIC_DEFAULT`, key usage `ENCRYPT_DECRYPT`). Asymmetric keys,
    #   HMAC keys, and key material types other than `SYMMETRIC_DEFAULT` are
    #   not supported.
    # - It must be enabled and not pending deletion.
    # - Its key policy must grant the CloudWatch service principal
    #   (`cloudwatch.amazonaws.com`) these permissions: `kms:DescribeKey`,
    #   `kms:GenerateDataKey`, `kms:Encrypt`, `kms:Decrypt`, and
    #   `kms:ReEncrypt*`. Amazon CloudWatch requires these permissions to
    #   manage the data on your behalf.
    # - The calling principal must have `kms:Decrypt` permission on the key.
    # - It must be specified as a fully qualified key ARN. Key IDs, aliases,
    #   and alias ARNs are not accepted.
    # - It must be in the same Amazon Web Services Region as the dataset.
    #
    # Before completing the association, Amazon CloudWatch validates the key
    # by performing a series of dry-run KMS operations. Service-principal
    # checks run first to verify that the key policy grants the required
    # access to Amazon CloudWatch. These checks include `kms:DescribeKey`,
    # `kms:GenerateDataKey`, `kms:Encrypt`, `kms:Decrypt`, and
    # `kms:ReEncrypt*`. After those succeed, a `kms:Decrypt` dry-run is run
    # with the caller's credentials to verify that the calling principal can
    # use the new key. When you are replacing an existing key, the caller's
    # `kms:Decrypt` dry-run is also run on the current key.
    #
    # If any of these checks on the new key fails, the operation fails and
    # the existing key association (if any) remains unchanged. Common
    # failure causes include the new key being disabled, the key policy not
    # granting the required permissions to Amazon CloudWatch, or the caller
    # lacking `kms:Decrypt` permission on the new key.
    #
    # For more information about using customer managed keys with Amazon
    # CloudWatch, see [Encryption at rest with customer managed
    # keys](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cmk-encryption.html)
    # in the *Amazon CloudWatch User Guide*.
    cbor_operation associate_dataset_kms_key, "AssociateDatasetKmsKey", ::AWS::CloudWatch::AssociateDatasetKmsKeyRequest, ::AWS::CloudWatch::AssociateDatasetKmsKeyResponse,
      errors: [ConflictException, KmsAccessDeniedException, KmsKeyDisabledException, KmsKeyNotFoundException, ResourceNotFoundException]

    # Creates a resource metrics configuration for an Amazon Web Services
    # resource. After you create a configuration, Amazon CloudWatch collects
    # detailed metrics for that resource.
    #
    # Each Amazon Web Services resource can have only one resource metrics
    # configuration. If a configuration already exists for the specified
    # resource ARN, this operation returns a `ConflictException`. To modify
    # an existing configuration, use
    # [UpdateResourceMetricsConfiguration](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_UpdateResourceMetricsConfiguration.html).
    #
    # If the Amazon Web Services resource that you specify in `ResourceArn`
    # does not exist, this operation returns a `ResourceNotFoundException`.
    # Verify that the resource ARN is correct and that the resource exists
    # before you retry the request.
    #
    # To create a resource metrics configuration, you must have the
    # `cloudwatch:CreateResourceMetricsConfiguration` permission. For
    # information about scoping this permission to specific resources, see
    # [Condition keys for resource metrics configuration
    # access](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/iam-cw-condition-keys-resource-arn.html)
    # in the *Amazon CloudWatch User Guide*.
    cbor_operation create_resource_metrics_configuration, "CreateResourceMetricsConfiguration", ::AWS::CloudWatch::CreateResourceMetricsConfigurationRequest, ::AWS::CloudWatch::CreateResourceMetricsConfigurationResponse,
      errors: [ConflictException, ResourceNotFoundException]

    # Deletes a specific alarm mute rule.
    #
    # When you delete a mute rule, any alarms that are currently being muted
    # by that rule are immediately unmuted. If those alarms are in an ALARM
    # state, their configured actions will trigger.
    #
    # This operation is idempotent. If you delete a mute rule that does not
    # exist, the operation succeeds without returning an error.
    #
    # **Permissions**
    #
    # To delete a mute rule, you need the `cloudwatch:DeleteAlarmMuteRule`
    # permission on the alarm mute rule resource.
    cbor_operation delete_alarm_mute_rule, "DeleteAlarmMuteRule", ::AWS::CloudWatch::DeleteAlarmMuteRuleRequest, nil, return_type: Nil

    # Deletes the specified alarms. You can delete up to 100 alarms in one
    # operation. However, this total can include no more than one composite
    # alarm. For example, you could delete 99 metric alarms and one
    # composite alarms with one operation, but you can't delete two
    # composite alarms with one operation. Log alarms cannot be batch
    # deleted.
    #
    # If you specify any incorrect alarm names, the alarms you specify with
    # correct names are still deleted. Other syntax errors might result in
    # no alarms being deleted. To confirm that alarms were deleted
    # successfully, you can use the
    # [DescribeAlarms](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_DescribeAlarms.html)
    # operation after using `DeleteAlarms`.
    #
    # **Note:**
    #
    # It is possible to create a loop or cycle of composite alarms, where
    # composite alarm A depends on composite alarm B, and composite alarm B
    # also depends on composite alarm A. In this scenario, you can't delete
    # any composite alarm that is part of the cycle because there is always
    # still a composite alarm that depends on that alarm that you want to
    # delete.
    #
    # To get out of such a situation, you must break the cycle by changing
    # the rule of one of the composite alarms in the cycle to remove a
    # dependency that creates the cycle. The simplest change to make to
    # break a cycle is to change the `AlarmRule` of one of the alarms to
    # `false`.
    #
    # Additionally, the evaluation of composite alarms stops if CloudWatch
    # detects a cycle in the evaluation path.
    cbor_operation delete_alarms, "DeleteAlarms", ::AWS::CloudWatch::DeleteAlarmsRequest, nil, return_type: Nil,
      errors: [ResourceConflict, ResourceNotFound]

    # Deletes the specified anomaly detection model from your account. For
    # more information about how to delete an anomaly detection model, see
    # [Deleting an anomaly detection
    # model](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Create_Anomaly_Detection_Alarm.html#Delete_Anomaly_Detection_Model)
    # in the *CloudWatch User Guide*.
    cbor_operation delete_anomaly_detector, "DeleteAnomalyDetector", ::AWS::CloudWatch::DeleteAnomalyDetectorRequest, ::AWS::CloudWatch::DeleteAnomalyDetectorResponse,
      errors: [{InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}, ResourceNotFoundException]

    # Deletes all dashboards that you specify. You can specify up to 100
    # dashboards to delete. If there is an error during this call, the
    # operation attempts to delete as many dashboards as possible.
    cbor_operation delete_dashboards, "DeleteDashboards", ::AWS::CloudWatch::DeleteDashboardsRequest, ::AWS::CloudWatch::DeleteDashboardsResponse,
      errors: [ConflictException, {InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Permanently deletes the specified Contributor Insights rules.
    #
    # If you create a rule, delete it, and then re-create it with the same
    # name, historical data from the first time the rule was created might
    # not be available.
    cbor_operation delete_insight_rules, "DeleteInsightRules", ::AWS::CloudWatch::DeleteInsightRulesRequest, ::AWS::CloudWatch::DeleteInsightRulesResponse,
      errors: [{InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}]

    # Deletes a metric data query definition.
    #
    # This operation is idempotent. If the definition doesn't exist, the
    # operation succeeds without returning an error.
    #
    # **Permissions**
    #
    # To delete a definition, you need the
    # `cloudwatch:DeleteMetricDataQueryDefinition` permission on the metric
    # data query definition resource. You can use the
    # `aws:ResourceTag/${TagKey}` condition key to control access based on
    # the tags of the definition.
    cbor_operation delete_metric_data_query_definition, "DeleteMetricDataQueryDefinition", ::AWS::CloudWatch::DeleteMetricDataQueryDefinitionRequest, ::AWS::CloudWatch::DeleteMetricDataQueryDefinitionResponse

    # Permanently deletes the metric stream that you specify.
    cbor_operation delete_metric_stream, "DeleteMetricStream", ::AWS::CloudWatch::DeleteMetricStreamRequest, ::AWS::CloudWatch::DeleteMetricStreamResponse,
      errors: [{InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}]

    # Deletes the resource metrics configuration for an Amazon Web Services
    # resource. After you delete the configuration, Amazon CloudWatch stops
    # collecting detailed metrics for the resource. Metric data that Amazon
    # CloudWatch already collected for the resource is not deleted.
    #
    # This operation returns a `ResourceNotFoundException` if no resource
    # metrics configuration exists for the specified resource ARN. Verify
    # that the resource ARN is correct.
    #
    # To delete a resource metrics configuration, you must have the
    # `cloudwatch:DeleteResourceMetricsConfiguration` permission. For
    # information about scoping this permission to specific resources, see
    # [Condition keys for resource metrics configuration
    # access](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/iam-cw-condition-keys-resource-arn.html)
    # in the *Amazon CloudWatch User Guide*.
    cbor_operation delete_resource_metrics_configuration, "DeleteResourceMetricsConfiguration", ::AWS::CloudWatch::DeleteResourceMetricsConfigurationRequest, ::AWS::CloudWatch::DeleteResourceMetricsConfigurationResponse,
      errors: [ResourceNotFoundException]

    # Returns the information of the current alarm contributors that are in
    # `ALARM` state. This operation returns details about the individual
    # time series that contribute to the alarm's state.
    cbor_operation describe_alarm_contributors, "DescribeAlarmContributors", ::AWS::CloudWatch::DescribeAlarmContributorsRequest, ::AWS::CloudWatch::DescribeAlarmContributorsResponse,
      errors: [InvalidNextToken, ResourceNotFoundException]

    # Retrieves the history for the specified alarm. You can filter the
    # results by date range or item type. If an alarm name is not specified,
    # the histories for either all metric alarms or all composite alarms are
    # returned.
    #
    # CloudWatch retains the history of an alarm even if you delete the
    # alarm.
    #
    # To use this operation and return information about a composite alarm,
    # you must be signed on with the `cloudwatch:DescribeAlarmHistory`
    # permission that is scoped to `*`. You can't return information about
    # composite alarms if your `cloudwatch:DescribeAlarmHistory` permission
    # has a narrower scope.
    cbor_operation describe_alarm_history, "DescribeAlarmHistory", ::AWS::CloudWatch::DescribeAlarmHistoryRequest, ::AWS::CloudWatch::DescribeAlarmHistoryResponse,
      errors: [InvalidNextToken]

    # Retrieves the specified alarms. You can filter the results by
    # specifying a prefix for the alarm name, the alarm state, or a prefix
    # for any action.
    #
    # To use this operation and return information about composite alarms,
    # you must be signed on with the `cloudwatch:DescribeAlarms` permission
    # that is scoped to `*`. You can't return information about composite
    # alarms if your `cloudwatch:DescribeAlarms` permission has a narrower
    # scope.
    cbor_operation describe_alarms, "DescribeAlarms", ::AWS::CloudWatch::DescribeAlarmsRequest, ::AWS::CloudWatch::DescribeAlarmsResponse,
      errors: [InvalidNextToken]

    # Retrieves the alarms for the specified metric. To filter the results,
    # specify a statistic, period, or unit.
    #
    # This operation retrieves only standard alarms that are based on the
    # specified metric. It does not return alarms based on math expressions
    # that use the specified metric, or composite alarms that use the
    # specified metric.
    cbor_operation describe_alarms_for_metric, "DescribeAlarmsForMetric", ::AWS::CloudWatch::DescribeAlarmsForMetricRequest, ::AWS::CloudWatch::DescribeAlarmsForMetricResponse

    # Lists the anomaly detection models that you have created in your
    # account. For single metric anomaly detectors, you can list all of the
    # models in your account or filter the results to only the models that
    # are related to a certain namespace, metric name, or metric dimension.
    # For metric math anomaly detectors, you can list them by adding
    # `METRIC_MATH` to the `AnomalyDetectorTypes` array. This will return
    # all metric math anomaly detectors in your account.
    cbor_operation describe_anomaly_detectors, "DescribeAnomalyDetectors", ::AWS::CloudWatch::DescribeAnomalyDetectorsRequest, ::AWS::CloudWatch::DescribeAnomalyDetectorsResponse,
      errors: [{InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, InvalidNextToken, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Returns a list of all the Contributor Insights rules in your account.
    #
    # For more information about Contributor Insights, see [Using
    # Contributor Insights to Analyze High-Cardinality
    # Data](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/ContributorInsights.html).
    cbor_operation describe_insight_rules, "DescribeInsightRules", ::AWS::CloudWatch::DescribeInsightRulesRequest, ::AWS::CloudWatch::DescribeInsightRulesResponse,
      errors: [InvalidNextToken]

    # Disables the actions for the specified alarms. When an alarm's actions
    # are disabled, the alarm actions do not execute when the alarm state
    # changes.
    cbor_operation disable_alarm_actions, "DisableAlarmActions", ::AWS::CloudWatch::DisableAlarmActionsRequest, nil, return_type: Nil

    # Disables the specified Contributor Insights rules. When rules are
    # disabled, they do not analyze log groups and do not incur costs.
    cbor_operation disable_insight_rules, "DisableInsightRules", ::AWS::CloudWatch::DisableInsightRulesRequest, ::AWS::CloudWatch::DisableInsightRulesResponse,
      errors: [{InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}]

    # Removes the customer managed Amazon Web Services Key Management
    # Service (Amazon Web Services KMS) key association from the specified
    # dataset. After this operation completes, data that you publish to the
    # dataset is encrypted at rest using an Amazon Web Services owned key
    # managed by Amazon CloudWatch.
    #
    # Only the `default` dataset is supported. To call this operation, the
    # dataset must currently have a customer managed KMS key associated with
    # it. If the dataset has no associated KMS key, the operation fails with
    # `ResourceNotFoundException`.
    #
    # Amazon CloudWatch performs a dry-run `kms:Decrypt` call on the
    # currently associated key as part of this operation. The caller must
    # have `kms:Decrypt` permission on the currently associated key. If the
    # key is accessible but the caller lacks `kms:Decrypt` permission, the
    # operation fails with `AccessDeniedException`.
    #
    # **Note:**
    #
    # If the currently associated key has been deleted, is scheduled for
    # deletion, is pending import, is unavailable, or has been disabled,
    # Amazon CloudWatch does not require `kms:Decrypt` permission on that
    # key and the disassociation proceeds. If the key was only disabled,
    # consider re-enabling it instead of disassociating, because re-enabling
    # allows Amazon CloudWatch to resume decrypting your existing metric
    # data.
    #
    # **Important:**
    #
    # Disassociating a KMS key from a dataset does not immediately remove
    # the `kms:Decrypt` requirement on data plane operations. For up to
    # three hours after disassociation, callers must continue to have
    # `kms:Decrypt` permission on the previously associated key. Some data
    # might still be encrypted with that key during this window. After this
    # enforcement window elapses, the `kms:Decrypt` requirement is lifted.
    #
    # For more information about using customer managed keys with Amazon
    # CloudWatch, see [Encryption at rest with customer managed
    # keys](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cmk-encryption.html)
    # in the *Amazon CloudWatch User Guide*.
    cbor_operation disassociate_dataset_kms_key, "DisassociateDatasetKmsKey", ::AWS::CloudWatch::DisassociateDatasetKmsKeyRequest, ::AWS::CloudWatch::DisassociateDatasetKmsKeyResponse,
      errors: [ConflictException, ResourceNotFoundException]

    # Enables the actions for the specified alarms.
    cbor_operation enable_alarm_actions, "EnableAlarmActions", ::AWS::CloudWatch::EnableAlarmActionsRequest, nil, return_type: Nil

    # Enables the specified Contributor Insights rules. When rules are
    # enabled, they immediately begin analyzing log data.
    cbor_operation enable_insight_rules, "EnableInsightRules", ::AWS::CloudWatch::EnableInsightRulesRequest, ::AWS::CloudWatch::EnableInsightRulesResponse,
      errors: [{InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, LimitExceededException, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}]

    # Retrieves details for a specific alarm mute rule.
    #
    # This operation returns complete information about the mute rule,
    # including its configuration, status, targeted alarms, and metadata.
    #
    # The returned status indicates the current state of the mute rule:
    #
    # - **SCHEDULED**: The mute rule is configured and will become active in
    #   the future
    # - **ACTIVE**: The mute rule is currently muting alarm actions
    # - **EXPIRED**: The mute rule has passed its expiration date and will
    #   no longer become active
    #
    # **Permissions**
    #
    # To retrieve details for a mute rule, you need the
    # `cloudwatch:GetAlarmMuteRule` permission on the alarm mute rule
    # resource.
    cbor_operation get_alarm_mute_rule, "GetAlarmMuteRule", ::AWS::CloudWatch::GetAlarmMuteRuleRequest, ::AWS::CloudWatch::GetAlarmMuteRuleResponse,
      errors: [ResourceNotFoundException]

    # Displays the details of the dashboard that you specify.
    #
    # To copy an existing dashboard, use `GetDashboard`, and then use the
    # data returned within `DashboardBody` as the template for the new
    # dashboard when you call `PutDashboard` to create the copy.
    #
    # You might have recently enabled an [opt-in Region (Region that is
    # disabled by
    # default)](https://docs.aws.amazon.com/glossary/latest/reference/glos-chap.html#optinregion)
    # for your account. In that Region, `GetDashboard` can return an access
    # denied error for up to 24 hours after you enable the Region. This
    # delay occurs while dashboard data propagates. The error does not
    # indicate a problem with your permissions. Because dashboards are
    # global, you can call `GetDashboard` in any other enabled Region, or
    # retry after propagation completes.
    cbor_operation get_dashboard, "GetDashboard", ::AWS::CloudWatch::GetDashboardRequest, ::AWS::CloudWatch::GetDashboardResponse,
      errors: [{DashboardNotFoundError, "ResourceNotFound", "DashboardNotFoundError"}, {InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Returns information about the specified dataset. This includes its
    # identifier, Amazon Resource Name (ARN), and any customer managed
    # Amazon Web Services Key Management Service (Amazon Web Services KMS)
    # key that is currently associated with it.
    #
    # Only the `default` dataset is supported. The `default` dataset is
    # implicit for every account in every Region — you can call
    # `GetDataset` for it without first creating it. If no customer managed
    # KMS key has been associated with the dataset, the response omits the
    # `KmsKeyArn` field, indicating that data is encrypted at rest using an
    # Amazon Web Services owned key managed by Amazon CloudWatch.
    #
    # To associate a customer managed KMS key with a dataset, use
    # [AssociateDatasetKmsKey](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_AssociateDatasetKmsKey.html).
    # To remove the association, use
    # [DisassociateDatasetKmsKey](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_DisassociateDatasetKmsKey.html).
    cbor_operation get_dataset, "GetDataset", ::AWS::CloudWatch::GetDatasetRequest, ::AWS::CloudWatch::GetDatasetResponse,
      errors: [ResourceNotFoundException]

    # This operation returns the time series data collected by a Contributor
    # Insights rule. The data includes the identity and number of
    # contributors to the log group.
    #
    # You can also optionally return one or more statistics about each data
    # point in the time series. These statistics can include the following:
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
    cbor_operation get_insight_rule_report, "GetInsightRuleReport", ::AWS::CloudWatch::GetInsightRuleReportRequest, ::AWS::CloudWatch::GetInsightRuleReportResponse,
      errors: [{InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}, ResourceNotFoundException]

    # You can use the `GetMetricData` API to retrieve CloudWatch metric
    # values. The operation can also include a CloudWatch Metrics Insights
    # query, and one or more metric math functions.
    #
    # A `GetMetricData` operation that does not include a query can retrieve
    # as many as 500 different metrics in a single request, with a total of
    # as many as 100,800 data points. You can also optionally perform metric
    # math expressions on the values of the returned statistics, to create
    # new time series that represent new insights into your data. For
    # example, using Lambda metrics, you could divide the Errors metric by
    # the Invocations metric to get an error rate time series. For more
    # information about metric math expressions, see [Metric Math Syntax and
    # Functions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/using-metric-math.html#metric-math-syntax)
    # in the *Amazon CloudWatch User Guide*.
    #
    # If you include a Metrics Insights query, each `GetMetricData`
    # operation can include only one query. But the same `GetMetricData`
    # operation can also retrieve other metrics. Metrics Insights queries
    # can query the most recent two weeks of metric data. For alarm
    # condition evaluations, Metrics Insights queries can query only the
    # most recent three hours of metric data. For more information about
    # Metrics Insights, see [Query your metrics with CloudWatch Metrics
    # Insights](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/query_with_cloudwatch-metrics-insights.html).
    #
    # Calls to the `GetMetricData` API have a different pricing structure
    # than calls to `GetMetricStatistics`. For more information about
    # pricing, see [Amazon CloudWatch
    # Pricing](https://aws.amazon.com/cloudwatch/pricing/).
    #
    # Amazon CloudWatch retains metric data as follows:
    #
    # - Data points with a period of less than 60 seconds are available for
    #   3 hours. These data points are high-resolution metrics and are
    #   available only for custom metrics that have been defined with a
    #   `StorageResolution` of 1.
    # - Data points with a period of 60 seconds (1-minute) are available for
    #   15 days.
    # - Data points with a period of 300 seconds (5-minute) are available
    #   for 63 days.
    # - Data points with a period of 3600 seconds (1 hour) are available for
    #   455 days (15 months).
    #
    # Data points that are initially published with a shorter period are
    # aggregated together for long-term storage. For example, if you collect
    # data using a period of 1 minute, the data remains available for 15
    # days with 1-minute resolution. After 15 days, this data is still
    # available, but is aggregated and retrievable only with a resolution of
    # 5 minutes. After 63 days, the data is further aggregated and is
    # available with a resolution of 1 hour.
    #
    # If you omit `Unit` in your request, all data that was collected with
    # any unit is returned, along with the corresponding units that were
    # specified when the data was reported to CloudWatch. If you specify a
    # unit, the operation returns only data that was collected with that
    # unit specified. If you specify a unit that does not match the data
    # collected, the results of the operation are null. CloudWatch does not
    # perform unit conversions.
    #
    # **Using Metrics Insights queries with metric math**
    #
    # You can't mix a Metric Insights query and metric math syntax in the
    # same expression, but you can reference results from a Metrics Insights
    # query within other Metric math expressions. A Metrics Insights query
    # without a **GROUP BY** clause returns a single time-series (TS), and
    # can be used as input for a metric math expression that expects a
    # single time series. A Metrics Insights query with a **GROUP BY**
    # clause returns an array of time-series (TS[]), and can be used as
    # input for a metric math expression that expects an array of time
    # series.
    cbor_operation get_metric_data, "GetMetricData", ::AWS::CloudWatch::GetMetricDataRequest, ::AWS::CloudWatch::GetMetricDataResponse,
      errors: [InvalidNextToken]

    # Returns a metric data query definition, including its expression.
    #
    # **Permissions**
    #
    # To get a definition, you need the
    # `cloudwatch:GetMetricDataQueryDefinition` permission on the metric
    # data query definition resource. You can use the
    # `aws:ResourceTag/${TagKey}` condition key to control access based on
    # the tags of the definition.
    cbor_operation get_metric_data_query_definition, "GetMetricDataQueryDefinition", ::AWS::CloudWatch::GetMetricDataQueryDefinitionRequest, ::AWS::CloudWatch::GetMetricDataQueryDefinitionResponse,
      errors: [ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Gets statistics for the specified metric.
    #
    # The maximum number of data points returned from a single call is
    # 1,440. If you request more than 1,440 data points, CloudWatch returns
    # an error. To reduce the number of data points, you can narrow the
    # specified time range and make multiple requests across adjacent time
    # ranges, or you can increase the specified period. Data points are not
    # returned in chronological order.
    #
    # CloudWatch aggregates data points based on the length of the period
    # that you specify. For example, if you request statistics with a
    # one-hour period, CloudWatch aggregates all data points with time
    # stamps that fall within each one-hour period. Therefore, the number of
    # values aggregated by CloudWatch is larger than the number of data
    # points returned.
    #
    # CloudWatch needs raw data points to calculate percentile statistics.
    # If you publish data using a statistic set instead, you can only
    # retrieve percentile statistics for this data if one of the following
    # conditions is true:
    #
    # - The SampleCount value of the statistic set is 1.
    # - The Min and the Max values of the statistic set are equal.
    #
    # Percentile statistics are not available for metrics when any of the
    # metric values are negative numbers.
    #
    # Amazon CloudWatch retains metric data as follows:
    #
    # - Data points with a period of less than 60 seconds are available for
    #   3 hours. These data points are high-resolution metrics and are
    #   available only for custom metrics that have been defined with a
    #   `StorageResolution` of 1.
    # - Data points with a period of 60 seconds (1-minute) are available for
    #   15 days.
    # - Data points with a period of 300 seconds (5-minute) are available
    #   for 63 days.
    # - Data points with a period of 3600 seconds (1 hour) are available for
    #   455 days (15 months).
    #
    # Data points that are initially published with a shorter period are
    # aggregated together for long-term storage. For example, if you collect
    # data using a period of 1 minute, the data remains available for 15
    # days with 1-minute resolution. After 15 days, this data is still
    # available, but is aggregated and retrievable only with a resolution of
    # 5 minutes. After 63 days, the data is further aggregated and is
    # available with a resolution of 1 hour.
    #
    # CloudWatch started retaining 5-minute and 1-hour metric data as of
    # July 9, 2016.
    #
    # For information about metrics and dimensions supported by Amazon Web
    # Services services, see the [Amazon CloudWatch Metrics and Dimensions
    # Reference](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CW_Support_For_AWS.html)
    # in the *Amazon CloudWatch User Guide*.
    cbor_operation get_metric_statistics, "GetMetricStatistics", ::AWS::CloudWatch::GetMetricStatisticsRequest, ::AWS::CloudWatch::GetMetricStatisticsResponse,
      errors: [{InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}]

    # Returns information about the metric stream that you specify.
    cbor_operation get_metric_stream, "GetMetricStream", ::AWS::CloudWatch::GetMetricStreamRequest, ::AWS::CloudWatch::GetMetricStreamResponse,
      errors: [{InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}, ResourceNotFoundException]

    # You can use the `GetMetricWidgetImage` API to retrieve a snapshot
    # graph of one or more Amazon CloudWatch metrics as a bitmap image. You
    # can then embed this image into your services and products, such as
    # wiki pages, reports, and documents. You could also retrieve images
    # regularly, such as every minute, and create your own custom live
    # dashboard.
    #
    # **Note:**
    #
    # `GetMetricWidgetImage` is not available in the Amazon Web Services
    # GovCloud (US) Regions. In those Regions, calls to this operation fail.
    # For the list of Amazon CloudWatch features that are not available in
    # Amazon Web Services GovCloud (US), see [Amazon CloudWatch in Amazon
    # Web Services GovCloud
    # (US)](https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/govcloud-cw.html).
    #
    # The graph you retrieve can include all CloudWatch metric graph
    # features, including metric math and horizontal and vertical
    # annotations.
    #
    # There is a limit of 20 transactions per second for this API. Each
    # `GetMetricWidgetImage` action has the following limits:
    #
    # - As many as 100 metrics in the graph.
    # - Up to 100 KB uncompressed payload.
    cbor_operation get_metric_widget_image, "GetMetricWidgetImage", ::AWS::CloudWatch::GetMetricWidgetImageRequest, ::AWS::CloudWatch::GetMetricWidgetImageResponse

    # Returns the current status of vended metric enrichment for the
    # account, including whether CloudWatch vended metrics are enriched with
    # resource ARN and resource tag labels and queryable using PromQL. For
    # the list of supported resources, see [Supported Amazon Web Services
    # infrastructure
    # metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/UsingResourceTagsForTelemetry.html).
    cbor_operation get_o_tel_enrichment, "GetOTelEnrichment", ::AWS::CloudWatch::GetOTelEnrichmentRequest, ::AWS::CloudWatch::GetOTelEnrichmentResponse

    # Retrieves the current resource metrics configuration for an Amazon Web
    # Services resource. The response includes the resource ARN, any metric
    # selections, and the times at which the configuration was created and
    # last updated.
    #
    # This operation returns a `ResourceNotFoundException` if no resource
    # metrics configuration exists for the specified resource ARN. To create
    # a configuration, use
    # [CreateResourceMetricsConfiguration](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_CreateResourceMetricsConfiguration.html).
    #
    # To retrieve a resource metrics configuration, you must have the
    # `cloudwatch:GetResourceMetricsConfiguration` permission. For
    # information about scoping this permission to specific resources, see
    # [Condition keys for resource metrics configuration
    # access](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/iam-cw-condition-keys-resource-arn.html)
    # in the *Amazon CloudWatch User Guide*.
    cbor_operation get_resource_metrics_configuration, "GetResourceMetricsConfiguration", ::AWS::CloudWatch::GetResourceMetricsConfigurationRequest, ::AWS::CloudWatch::GetResourceMetricsConfigurationResponse,
      errors: [ResourceNotFoundException]

    # Lists alarm mute rules in your Amazon Web Services account and region.
    #
    # You can filter the results by alarm name to find all mute rules
    # targeting a specific alarm, or by status to find rules that are
    # scheduled, active, or expired.
    #
    # This operation supports pagination for accounts with many mute rules.
    # Use the `MaxRecords` and `NextToken` parameters to retrieve results in
    # multiple calls.
    #
    # **Permissions**
    #
    # To list mute rules, you need the `cloudwatch:ListAlarmMuteRules`
    # permission.
    cbor_operation list_alarm_mute_rules, "ListAlarmMuteRules", ::AWS::CloudWatch::ListAlarmMuteRulesRequest, ::AWS::CloudWatch::ListAlarmMuteRulesResponse,
      errors: [InvalidNextToken, ResourceNotFoundException]

    # Returns a list of the dashboards for your account. If you include
    # `DashboardNamePrefix`, only those dashboards with names starting with
    # the prefix are listed. Otherwise, all dashboards in your account are
    # listed.
    #
    # `ListDashboards` returns up to 1000 results on one page. If there are
    # more than 1000 dashboards, you can call `ListDashboards` again and
    # include the value you received for `NextToken` in the first call, to
    # receive the next 1000 results.
    #
    # You might have recently enabled an [opt-in Region (Region that is
    # disabled by
    # default)](https://docs.aws.amazon.com/glossary/latest/reference/glos-chap.html#optinregion)
    # for your account. In that Region, `ListDashboards` can return an
    # access denied error for up to 24 hours after you enable the Region.
    # This delay occurs while dashboard data propagates. The error does not
    # indicate a problem with your permissions. Because dashboards are
    # global, you can call `ListDashboards` in any other enabled Region, or
    # retry after propagation completes.
    cbor_operation list_dashboards, "ListDashboards", ::AWS::CloudWatch::ListDashboardsRequest, ::AWS::CloudWatch::ListDashboardsResponse,
      errors: [{InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Returns a list that contains the number of managed Contributor
    # Insights rules in your account.
    cbor_operation list_managed_insight_rules, "ListManagedInsightRules", ::AWS::CloudWatch::ListManagedInsightRulesRequest, ::AWS::CloudWatch::ListManagedInsightRulesResponse,
      errors: [InvalidNextToken, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}]

    # Lists the metric data query definitions in your account and Region.
    #
    # The results are summaries that don't include the expression. To get
    # the full definition, call `GetMetricDataQueryDefinition` with its ID.
    #
    # This operation supports pagination. Use the `MaxResults` and
    # `NextToken` parameters to retrieve results in multiple calls.
    #
    # **Permissions**
    #
    # To list definitions, you need the
    # `cloudwatch:ListMetricDataQueryDefinitions` permission. This
    # permission applies to all definitions in the account and Region. The
    # results aren't filtered by tags.
    cbor_operation list_metric_data_query_definitions, "ListMetricDataQueryDefinitions", ::AWS::CloudWatch::ListMetricDataQueryDefinitionsRequest, ::AWS::CloudWatch::ListMetricDataQueryDefinitionsResponse

    # List the specified metrics. You can use the returned metrics with
    # [GetMetricData](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricData.html)
    # or
    # [GetMetricStatistics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricStatistics.html)
    # to get statistical data.
    #
    # Up to 500 results are returned for any one call. To retrieve
    # additional results, use the returned token with subsequent calls.
    #
    # After you create a metric, allow up to 15 minutes for the metric to
    # appear. To see metric statistics sooner, use
    # [GetMetricData](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricData.html)
    # or
    # [GetMetricStatistics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricStatistics.html).
    #
    # If you are using CloudWatch cross-account observability, you can use
    # this operation in a monitoring account and view metrics from the
    # linked source accounts. For more information, see [CloudWatch
    # cross-account
    # observability](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Unified-Cross-Account.html).
    #
    # `ListMetrics` doesn't return information about metrics if those
    # metrics haven't reported data in the past two weeks. To retrieve those
    # metrics, use
    # [GetMetricData](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricData.html)
    # or
    # [GetMetricStatistics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricStatistics.html).
    cbor_operation list_metrics, "ListMetrics", ::AWS::CloudWatch::ListMetricsRequest, ::AWS::CloudWatch::ListMetricsResponse,
      errors: [{InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Returns a list of metric streams in this account.
    cbor_operation list_metric_streams, "ListMetricStreams", ::AWS::CloudWatch::ListMetricStreamsRequest, ::AWS::CloudWatch::ListMetricStreamsResponse,
      errors: [{InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, InvalidNextToken, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}]

    # Displays the tags associated with a CloudWatch resource. Currently,
    # alarms, dashboards, metric streams and Contributor Insights rules
    # support tagging.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CloudWatch::ListTagsForResourceRequest, ::AWS::CloudWatch::ListTagsForResourceResponse,
      errors: [{InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, ResourceNotFoundException]

    # Creates or updates an alarm mute rule.
    #
    # Alarm mute rules automatically mute alarm actions during predefined
    # time windows. When a mute rule is active, targeted alarms continue to
    # evaluate metrics and transition between states, but their configured
    # actions (such as Amazon SNS notifications or Auto Scaling actions) are
    # muted.
    #
    # You can create mute rules with recurring schedules using `cron`
    # expressions or one-time mute windows using `at` expressions. Each mute
    # rule can target up to 100 specific alarms by name.
    #
    # If you specify a rule name that already exists, this operation updates
    # the existing rule with the new configuration.
    #
    # **Permissions**
    #
    # To create or update a mute rule, you must have the
    # `cloudwatch:PutAlarmMuteRule` permission on two types of resources:
    # the alarm mute rule resource itself, and each alarm that the rule
    # targets.
    #
    # For example, If you want to allow a user to create mute rules that
    # target only specific alarms named "WebServerCPUAlarm" and
    # "DatabaseConnectionAlarm", you would create an IAM policy with one
    # statement granting `cloudwatch:PutAlarmMuteRule` on the alarm mute
    # rule resource
    # (`arn:aws:cloudwatch:[REGION]:123456789012:alarm-mute-rule:*`), and
    # another statement granting `cloudwatch:PutAlarmMuteRule` on the
    # targeted alarm resources
    # (`arn:aws:cloudwatch:[REGION]:123456789012:alarm:WebServerCPUAlarm`
    # and
    # `arn:aws:cloudwatch:[REGION]:123456789012:alarm:DatabaseConnectionAlarm`).
    #
    # You can also use IAM policy conditions to allow targeting alarms based
    # on resource tags. For example, you can restrict users to create/update
    # mute rules to only target alarms that have a specific tag key-value
    # pair, such as `Team=TeamA`.
    cbor_operation put_alarm_mute_rule, "PutAlarmMuteRule", ::AWS::CloudWatch::PutAlarmMuteRuleRequest, nil, return_type: Nil,
      errors: [{LimitExceededFault, "LimitExceeded", "LimitExceededFault"}]

    # Creates an anomaly detection model for a CloudWatch metric. You can
    # use the model to display a band of expected normal values when the
    # metric is graphed.
    #
    # If you have enabled unified cross-account observability, and this
    # account is a monitoring account, the metric can be in the same account
    # or a source account. You can specify the account ID in the object you
    # specify in the `SingleMetricAnomalyDetector` parameter.
    #
    # For more information, see [CloudWatch Anomaly
    # Detection](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Anomaly_Detection.html).
    cbor_operation put_anomaly_detector, "PutAnomalyDetector", ::AWS::CloudWatch::PutAnomalyDetectorRequest, ::AWS::CloudWatch::PutAnomalyDetectorResponse,
      errors: [{InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, LimitExceededException, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}]

    # Creates or updates a *composite alarm*. When you create a composite
    # alarm, you specify a rule expression for the alarm that takes into
    # account the alarm states of other alarms that you have created. The
    # composite alarm goes into ALARM state only if all conditions of the
    # rule are met.
    #
    # The alarms specified in a composite alarm's rule expression can
    # include metric alarms and other composite alarms. The rule expression
    # of a composite alarm can include as many as 100 underlying alarms. Any
    # single alarm can be included in the rule expressions of as many as 150
    # composite alarms.
    #
    # Using composite alarms can reduce alarm noise. You can create multiple
    # metric alarms, and also create a composite alarm and set up alerts
    # only for the composite alarm. For example, you could create a
    # composite alarm that goes into ALARM state only when more than one of
    # the underlying metric alarms are in ALARM state.
    #
    # Composite alarms can take the following actions:
    #
    # - Notify Amazon SNS topics.
    # - Invoke Lambda functions.
    # - Create OpsItems in Systems Manager Ops Center.
    # - Create incidents in Systems Manager Incident Manager.
    #
    # **Note:**
    #
    # It is possible to create a loop or cycle of composite alarms, where
    # composite alarm A depends on composite alarm B, and composite alarm B
    # also depends on composite alarm A. In this scenario, you can't delete
    # any composite alarm that is part of the cycle because there is always
    # still a composite alarm that depends on that alarm that you want to
    # delete.
    #
    # To get out of such a situation, you must break the cycle by changing
    # the rule of one of the composite alarms in the cycle to remove a
    # dependency that creates the cycle. The simplest change to make to
    # break a cycle is to change the `AlarmRule` of one of the alarms to
    # `false`.
    #
    # Additionally, the evaluation of composite alarms stops if CloudWatch
    # detects a cycle in the evaluation path.
    #
    # When this operation creates an alarm, the alarm state is immediately
    # set to `INSUFFICIENT_DATA`. The alarm is then evaluated and its state
    # is set appropriately. Any actions associated with the new state are
    # then executed. For a composite alarm, this initial time after creation
    # is the only time that the alarm can be in `INSUFFICIENT_DATA` state.
    #
    # When you update an existing alarm, its state is left unchanged, but
    # the update completely overwrites the previous configuration of the
    # alarm.
    #
    # To use this operation, you must be signed on with the
    # `cloudwatch:PutCompositeAlarm` permission that is scoped to `*`. You
    # can't create a composite alarms if your `cloudwatch:PutCompositeAlarm`
    # permission has a narrower scope.
    #
    # If you are an IAM user, you must have `iam:CreateServiceLinkedRole` to
    # create a composite alarm that has Systems Manager OpsItem actions.
    cbor_operation put_composite_alarm, "PutCompositeAlarm", ::AWS::CloudWatch::PutCompositeAlarmRequest, nil, return_type: Nil,
      errors: [{LimitExceededFault, "LimitExceeded", "LimitExceededFault"}]

    # Creates a dashboard if it does not already exist, or updates an
    # existing dashboard. If you update a dashboard, the entire contents are
    # replaced with what you specify here.
    #
    # All dashboards in your account are global, not region-specific.
    #
    # A simple way to create a dashboard using `PutDashboard` is to copy an
    # existing dashboard. To copy an existing dashboard using the console,
    # you can load the dashboard and then use the View/edit source command
    # in the Actions menu to display the JSON block for that dashboard.
    # Another way to copy a dashboard is to use `GetDashboard`, and then use
    # the data returned within `DashboardBody` as the template for the new
    # dashboard when you call `PutDashboard`.
    #
    # When you create a dashboard with `PutDashboard`, a good practice is to
    # add a text widget at the top of the dashboard with a message that the
    # dashboard was created by script and should not be changed in the
    # console. This message could also point console users to the location
    # of the `DashboardBody` script or the CloudFormation template used to
    # create the dashboard.
    cbor_operation put_dashboard, "PutDashboard", ::AWS::CloudWatch::PutDashboardRequest, ::AWS::CloudWatch::PutDashboardResponse,
      errors: [ConflictException, {DashboardInvalidInputError, "InvalidParameterInput", "DashboardInvalidInputError"}, {InternalServiceFault, "InternalServiceError", "InternalServiceFault"}]

    # Creates a Contributor Insights rule. Rules evaluate log events in a
    # CloudWatch Logs log group, enabling you to find contributor data for
    # the log events in that log group. For more information, see [Using
    # Contributor Insights to Analyze High-Cardinality
    # Data](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/ContributorInsights.html).
    #
    # If you create a rule, delete it, and then re-create it with the same
    # name, historical data from the first time the rule was created might
    # not be available.
    cbor_operation put_insight_rule, "PutInsightRule", ::AWS::CloudWatch::PutInsightRuleRequest, ::AWS::CloudWatch::PutInsightRuleResponse,
      errors: [{InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, LimitExceededException, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}]

    # Creates or updates a log alarm. A log alarm evaluates the results of a
    # CloudWatch Logs scheduled query against the configured threshold and
    # comparison operator to determine its state.
    #
    # When you create a log alarm, the operation creates a service-managed
    # CloudWatch Logs scheduled query that runs the query string you provide
    # on the schedule you configure. Each scheduled query execution returns
    # one or more aggregated values determined by the
    # `AggregationExpression`, and each aggregated value is compared against
    # the alarm `Threshold` to determine the alarm state. The alarm uses
    # M-out-of-N evaluation: if `QueryResultsToAlarm` out of the most recent
    # `QueryResultsToEvaluate` query results breach the threshold, the alarm
    # transitions to `ALARM`.
    #
    # Log alarms support the alarm states (`OK`, `ALARM`,
    # `INSUFFICIENT_DATA`). Configure transition actions using `OKActions`,
    # `AlarmActions`, and `InsufficientDataActions`.
    #
    # If you call this operation with the name of an existing log alarm, the
    # operation replaces the previous configuration of that alarm.
    #
    # **Permissions**
    #
    # To create or update a log alarm, you must have the
    # `cloudwatch:PutLogAlarm` permission. The IAM role specified in
    # `ScheduledQueryRoleARN` must grant the CloudWatch Alarms service
    # permission to execute scheduled queries on the specified log groups.
    # If you set `ActionLogLineCount`, the role specified in
    # `ActionLogLineRoleArn` must grant permission to retrieve log events
    # for inclusion in alarm notifications.
    cbor_operation put_log_alarm, "PutLogAlarm", ::AWS::CloudWatch::PutLogAlarmRequest, nil, return_type: Nil,
      errors: [{LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, ResourceConflict]

    # Creates a managed Contributor Insights rule for a specified Amazon Web
    # Services resource. When you enable a managed rule, you create a
    # Contributor Insights rule that collects data from Amazon Web Services
    # services. You cannot edit these rules with `PutInsightRule`. The rules
    # can be enabled, disabled, and deleted using `EnableInsightRules`,
    # `DisableInsightRules`, and `DeleteInsightRules`. If a previously
    # created managed rule is currently disabled, a subsequent call to this
    # API will re-enable it. Use `ListManagedInsightRules` to describe all
    # available rules.
    cbor_operation put_managed_insight_rules, "PutManagedInsightRules", ::AWS::CloudWatch::PutManagedInsightRulesRequest, ::AWS::CloudWatch::PutManagedInsightRulesResponse,
      errors: [{InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}]

    # Creates or updates an alarm and associates it with the specified
    # metric, metric math expression, anomaly detection model, Metrics
    # Insights query, or PromQL query. For more information about using a
    # Metrics Insights query for an alarm, see [Create alarms on Metrics
    # Insights
    # queries](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Create_Metrics_Insights_Alarm.html).
    #
    # Alarms based on anomaly detection models cannot have Auto Scaling
    # actions.
    #
    # When this operation creates an alarm, the alarm state is immediately
    # set to `INSUFFICIENT_DATA`. For PromQL alarms, the alarm state is
    # instead immediately set to `OK`. The alarm is then evaluated and its
    # state is set appropriately. Any actions associated with the new state
    # are then executed.
    #
    # When you update an existing alarm, its state is left unchanged, but
    # the update completely overwrites the previous configuration of the
    # alarm.
    #
    # If you are an IAM user, you must have Amazon EC2 permissions for some
    # alarm operations:
    #
    # - The `iam:CreateServiceLinkedRole` permission for all alarms with EC2
    #   actions
    # - The `iam:CreateServiceLinkedRole` permissions to create an alarm
    #   with Systems Manager OpsItem or response plan actions.
    #
    # The first time you create an alarm in the Amazon Web Services
    # Management Console, the CLI, or by using the PutMetricAlarm API,
    # CloudWatch creates the necessary service-linked role for you. The
    # service-linked roles are called `AWSServiceRoleForCloudWatchEvents`
    # and `AWSServiceRoleForCloudWatchAlarms_ActionSSM`. For more
    # information, see [Amazon Web Services service-linked
    # role](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_terms-and-concepts.html#iam-term-service-linked-role).
    #
    # Each `PutMetricAlarm` action has a maximum uncompressed payload of 120
    # KB.
    #
    # **Cross-account alarms**
    #
    # You can set an alarm on metrics in the current account, or in another
    # account. To create a cross-account alarm that watches a metric in a
    # different account, you must have completed the following
    # pre-requisites:
    #
    # - The account where the metrics are located (the *sharing account*)
    #   must already have a sharing role named
    #   **CloudWatch-CrossAccountSharingRole**. If it does not already have
    #   this role, you must create it using the instructions in **Set up a
    #   sharing account** in [Cross-account cross-Region CloudWatch
    #   console](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Cross-Account-Cross-Region.html#enable-cross-account-cross-Region).
    #   The policy for that role must grant access to the ID of the account
    #   where you are creating the alarm.
    # - The account where you are creating the alarm (the *monitoring
    #   account*) must already have a service-linked role named
    #   **AWSServiceRoleForCloudWatchCrossAccount** to allow CloudWatch to
    #   assume the sharing role in the sharing account. If it does not, you
    #   must create it following the directions in **Set up a monitoring
    #   account** in [Cross-account cross-Region CloudWatch
    #   console](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Cross-Account-Cross-Region.html#enable-cross-account-cross-Region).
    cbor_operation put_metric_alarm, "PutMetricAlarm", ::AWS::CloudWatch::PutMetricAlarmRequest, nil, return_type: Nil,
      errors: [{LimitExceededFault, "LimitExceeded", "LimitExceededFault"}]

    # Publishes metric data to Amazon CloudWatch. CloudWatch associates the
    # data with the specified metric. If the specified metric does not
    # exist, CloudWatch creates the metric. When CloudWatch creates a
    # metric, it can take up to fifteen minutes for the metric to appear in
    # calls to
    # [ListMetrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_ListMetrics.html).
    #
    # You can publish metrics with associated entity data (so that related
    # telemetry can be found and viewed together), or publish metric data by
    # itself. To send entity data with your metrics, use the
    # `EntityMetricData` parameter. To send metrics without entity data, use
    # the `MetricData` parameter. The `EntityMetricData` structure includes
    # `MetricData` structures for the metric data.
    #
    # You can publish either individual values in the `Value` field, or
    # arrays of values and the number of times each value occurred during
    # the period by using the `Values` and `Counts` fields in the
    # `MetricData` structure. Using the `Values` and `Counts` method enables
    # you to publish up to 150 values per metric with one `PutMetricData`
    # request, and supports retrieving percentile statistics on this data.
    #
    # Each `PutMetricData` request is limited to 1 MB in size for HTTP POST
    # requests. You can send a payload compressed by gzip. Each request is
    # also limited to no more than 1000 different metrics (across both the
    # `MetricData` and `EntityMetricData` properties).
    #
    # Although the `Value` parameter accepts numbers of type `Double`,
    # CloudWatch rejects values that are either too small or too large.
    # Values must be in the range of -2^360 to 2^360. In addition, special
    # values (for example, NaN, +Infinity, -Infinity) are not supported.
    #
    # You can use up to 30 dimensions per metric to further clarify what
    # data the metric collects. Each dimension consists of a Name and Value
    # pair. For more information about specifying dimensions, see
    # [Publishing
    # Metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/publishingMetrics.html)
    # in the *Amazon CloudWatch User Guide*.
    #
    # You specify the time stamp to be associated with each data point. You
    # can specify time stamps that are as much as two weeks before the
    # current date, and as much as 2 hours after the current day and time.
    #
    # Data points with time stamps from 24 hours ago or longer can take at
    # least 48 hours to become available for
    # [GetMetricData](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricData.html)
    # or
    # [GetMetricStatistics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricStatistics.html)
    # from the time they are submitted. Data points with time stamps between
    # 3 and 24 hours ago can take as much as 2 hours to become available for
    # [GetMetricData](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricData.html)
    # or
    # [GetMetricStatistics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricStatistics.html).
    #
    # CloudWatch needs raw data points to calculate percentile statistics.
    # If you publish data using a statistic set instead, you can only
    # retrieve percentile statistics for this data if one of the following
    # conditions is true:
    #
    # - The `SampleCount` value of the statistic set is 1 and `Min`, `Max`,
    #   and `Sum` are all equal.
    # - The `Min` and `Max` are equal, and `Sum` is equal to `Min`
    #   multiplied by `SampleCount`.
    cbor_operation put_metric_data, "PutMetricData", ::AWS::CloudWatch::PutMetricDataRequest, nil, return_type: Nil,
      errors: [{InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}],
      traits: {compress: true}

    # Creates or updates a metric data query definition.
    #
    # A metric data query definition saves a metric query so that you can
    # reuse it later. It includes the query expression, the query language,
    # and a path that names the definition and can organize it into folders.
    # When you save a definition, CloudWatch doesn't validate or run its
    # expression.
    #
    # To create a definition, omit `Id`. CloudWatch generates the ID and
    # returns it. To update a definition, specify its `Id`. An update
    # replaces the path, expression, and type, and keeps the creation time.
    #
    # The path must be unique in your account and Region. If another
    # definition already uses the path, the request fails with a
    # `ConflictException`.
    #
    # You can have up to 1,000 metric data query definitions in each Region
    # of your account. A request that would create more fails with a
    # `LimitExceededException`.
    #
    # **Permissions**
    #
    # To create or update a definition, you need the
    # `cloudwatch:PutMetricDataQueryDefinition` permission on the metric
    # data query definition resource. The resource ARN has the format
    # `arn:aws:cloudwatch:Region:account-id:metric-query-definition/Id`.
    #
    # To add tags when you create a definition, you also need the
    # `cloudwatch:TagResource` permission. You can use the
    # `aws:RequestTag/${TagKey}` and `aws:TagKeys` condition keys to control
    # which tags can be added.
    cbor_operation put_metric_data_query_definition, "PutMetricDataQueryDefinition", ::AWS::CloudWatch::PutMetricDataQueryDefinitionRequest, ::AWS::CloudWatch::PutMetricDataQueryDefinitionResponse,
      errors: [ConflictException, LimitExceededException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Creates or updates a metric stream. Metric streams can automatically
    # stream CloudWatch metrics to Amazon Web Services destinations,
    # including Amazon S3, and to many third-party solutions.
    #
    # For more information, see [Using Metric
    # Streams](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Metric-Streams.html).
    #
    # To create a metric stream, you must be signed in to an account that
    # has the `iam:PassRole` permission and either the
    # `CloudWatchFullAccess` policy or the `cloudwatch:PutMetricStream`
    # permission.
    #
    # When you create or update a metric stream, you choose one of the
    # following:
    #
    # - Stream metrics from all metric namespaces in the account.
    # - Stream metrics from all metric namespaces in the account, except for
    #   the namespaces that you list in `ExcludeFilters`.
    # - Stream metrics from only the metric namespaces that you list in
    #   `IncludeFilters`.
    #
    # By default, a metric stream always sends the `MAX`, `MIN`, `SUM`, and
    # `SAMPLECOUNT` statistics for each metric that is streamed. You can use
    # the `StatisticsConfigurations` parameter to have the metric stream
    # send additional statistics in the stream. Streaming additional
    # statistics incurs additional costs. For more information, see [Amazon
    # CloudWatch Pricing](https://aws.amazon.com/cloudwatch/pricing/).
    #
    # When you use `PutMetricStream` to create a new metric stream, the
    # stream is created in the `running` state. If you use it to update an
    # existing stream, the state of the stream is not changed.
    #
    # If you are using CloudWatch cross-account observability and you create
    # a metric stream in a monitoring account, you can choose whether to
    # include metrics from source accounts in the stream. For more
    # information, see [CloudWatch cross-account
    # observability](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Unified-Cross-Account.html).
    cbor_operation put_metric_stream, "PutMetricStream", ::AWS::CloudWatch::PutMetricStreamRequest, ::AWS::CloudWatch::PutMetricStreamResponse,
      errors: [ConcurrentModificationException, {InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}]

    # Temporarily sets the state of an alarm for testing purposes. When the
    # updated state differs from the previous value, the action configured
    # for the appropriate state is invoked. For example, if your alarm is
    # configured to send an Amazon SNS message when an alarm is triggered,
    # temporarily changing the alarm state to `ALARM` sends an SNS message.
    #
    # Metric alarms returns to their actual state quickly, often within
    # seconds. Because the metric alarm state change happens quickly, it is
    # typically only visible in the alarm's **History** tab in the Amazon
    # CloudWatch console or through
    # [DescribeAlarmHistory](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_DescribeAlarmHistory.html).
    #
    # If you use `SetAlarmState` on a composite alarm, the composite alarm
    # is not guaranteed to return to its actual state. It returns to its
    # actual state only once any of its children alarms change state. It is
    # also reevaluated if you update its configuration.
    #
    # If an alarm triggers EC2 Auto Scaling policies or application Auto
    # Scaling policies, you must include information in the
    # `StateReasonData` parameter to enable the policy to take the correct
    # action.
    cbor_operation set_alarm_state, "SetAlarmState", ::AWS::CloudWatch::SetAlarmStateRequest, nil, return_type: Nil,
      errors: [{InvalidFormatFault, "InvalidFormat", "InvalidFormatFault"}, ResourceNotFound]

    # Starts the streaming of metrics for one or more of your metric
    # streams.
    cbor_operation start_metric_streams, "StartMetricStreams", ::AWS::CloudWatch::StartMetricStreamsRequest, ::AWS::CloudWatch::StartMetricStreamsResponse,
      errors: [{InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}]

    # Enables enrichment and PromQL access for CloudWatch vended metrics for
    # [supported Amazon Web Services
    # resources](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/UsingResourceTagsForTelemetry.html)
    # in the account. Once enabled, metrics that contain a resource
    # identifier dimension (for example, EC2 `CPUUtilization` with an
    # `InstanceId` dimension) are enriched with resource ARN labels and,
    # optionally, resource tag labels, and become queryable using PromQL.
    #
    # To include resource tag labels, you must also enable resource tags on
    # telemetry for the account. For more information, see [Enable resource
    # tags on
    # telemetry](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/EnableResourceTagsOnTelemetry.html).
    # If `EnableTagEnrichment` is `false`, enrichment reads no resource
    # tags, so it does not require resource tags on telemetry.
    #
    # Optionally, `IncludeFilters` and `ExcludeFilters` limit enrichment to
    # a subset of the account's metrics, and `EnableTagEnrichment` controls
    # whether enriched metrics include resource tag labels. These settings
    # are stored only when this operation starts enrichment. Calling
    # `StartOTelEnrichment` for an account where enrichment is already
    # running has no effect and does not modify the filters or the tag
    # enrichment setting that are applied. To change them, use
    # [UpdateOTelEnrichment](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_UpdateOTelEnrichment.html).
    cbor_operation start_o_tel_enrichment, "StartOTelEnrichment", ::AWS::CloudWatch::StartOTelEnrichmentRequest, ::AWS::CloudWatch::StartOTelEnrichmentResponse,
      errors: [{ValidationException, "ValidationError", "ValidationException"}]

    # Stops the streaming of metrics for one or more of your metric streams.
    cbor_operation stop_metric_streams, "StopMetricStreams", ::AWS::CloudWatch::StopMetricStreamsRequest, ::AWS::CloudWatch::StopMetricStreamsResponse,
      errors: [{InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {MissingRequiredParameterException, "MissingParameter", "MissingRequiredParameterException"}]

    # Disables enrichment and PromQL access for CloudWatch vended metrics
    # for [supported Amazon Web Services
    # resources](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/UsingResourceTagsForTelemetry.html)
    # in the account. After disabling, these metrics are no longer enriched
    # with resource ARN and resource tag labels, and cannot be queried using
    # PromQL.
    cbor_operation stop_o_tel_enrichment, "StopOTelEnrichment", ::AWS::CloudWatch::StopOTelEnrichmentRequest, ::AWS::CloudWatch::StopOTelEnrichmentResponse

    # Assigns one or more tags (key-value pairs) to the specified CloudWatch
    # resource. Currently, the only CloudWatch resources that can be tagged
    # are alarms, dashboards, metric streams and Contributor Insights rules.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions by granting a user permission to
    # access or change only resources with certain tag values.
    #
    # Tags don't have any semantic meaning to Amazon Web Services and are
    # interpreted strictly as strings of characters.
    #
    # You can use the `TagResource` action with an alarm that already has
    # tags. If you specify a new tag key for the alarm, this tag is appended
    # to the list of tags associated with the alarm. If you specify a tag
    # key that is already associated with the alarm, the new tag value that
    # you specify replaces the previous value for that tag.
    #
    # You can associate as many as 50 tags with a CloudWatch resource.
    cbor_operation tag_resource, "TagResource", ::AWS::CloudWatch::TagResourceRequest, ::AWS::CloudWatch::TagResourceResponse,
      errors: [ConcurrentModificationException, ConflictException, {InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, ResourceNotFoundException]

    # Removes one or more tags from the specified resource. Currently,
    # alarms, dashboards, metric streams and Contributor Insights rules
    # support tagging.
    cbor_operation untag_resource, "UntagResource", ::AWS::CloudWatch::UntagResourceRequest, ::AWS::CloudWatch::UntagResourceResponse,
      errors: [ConcurrentModificationException, ConflictException, {InternalServiceFault, "InternalServiceError", "InternalServiceFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, ResourceNotFoundException]

    # Replaces the filters that determine which CloudWatch vended metrics
    # are enriched with resource ARN and resource tag labels for the
    # account. Enrichment must already be running for the account. If it is
    # not, this operation returns a `ResourceNotFoundException`. To start
    # enrichment, use
    # [StartOTelEnrichment](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_StartOTelEnrichment.html).
    #
    # The filters in the request completely replace the stored filters; they
    # are not merged with them. `IncludeFilters` and `ExcludeFilters` are
    # replaced as a pair, so a request that specifies only `IncludeFilters`
    # also clears the stored `ExcludeFilters`, and a request that specifies
    # neither clears both.
    cbor_operation update_o_tel_enrichment, "UpdateOTelEnrichment", ::AWS::CloudWatch::UpdateOTelEnrichmentRequest, ::AWS::CloudWatch::UpdateOTelEnrichmentResponse,
      errors: [ResourceNotFoundException, {ValidationException, "ValidationError", "ValidationException"}]

    # Updates the resource metrics configuration for an Amazon Web Services
    # resource. The `MetricSelections` value that you provide replaces any
    # existing metric selections for the resource; it is not merged with
    # them.
    #
    # If you omit `MetricSelections`, Amazon CloudWatch removes any existing
    # metric selection filter and collects all available detailed metrics
    # for the resource.
    #
    # This operation returns a `ResourceNotFoundException` if no resource
    # metrics configuration exists for the specified resource ARN. To create
    # a configuration, use
    # [CreateResourceMetricsConfiguration](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_CreateResourceMetricsConfiguration.html).
    #
    # To update a resource metrics configuration, you must have the
    # `cloudwatch:UpdateResourceMetricsConfiguration` permission. For
    # information about scoping this permission to specific resources, see
    # [Condition keys for resource metrics configuration
    # access](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/iam-cw-condition-keys-resource-arn.html)
    # in the *Amazon CloudWatch User Guide*.
    cbor_operation update_resource_metrics_configuration, "UpdateResourceMetricsConfiguration", ::AWS::CloudWatch::UpdateResourceMetricsConfigurationRequest, ::AWS::CloudWatch::UpdateResourceMetricsConfigurationResponse,
      errors: [ResourceNotFoundException]

    def describe_alarm_history_pages(input : DescribeAlarmHistoryRequest) : ::Iterator(DescribeAlarmHistoryResponse)
      Paginators::DescribeAlarmHistory.new(self, input)
    end

    define_kwargs_overload(:describe_alarm_history_pages, DescribeAlarmHistoryRequest, ::Iterator(DescribeAlarmHistoryResponse))

    def describe_alarm_history_each_item(input : DescribeAlarmHistoryRequest) : ::Iterator(AlarmHistoryItem)
      describe_alarm_history_pages(input).flat_map do |page|
        page.alarm_history_items || ::Array(AlarmHistoryItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_alarm_history_each_item, DescribeAlarmHistoryRequest, ::Iterator(AlarmHistoryItem))

    def describe_alarms_pages(input : DescribeAlarmsRequest) : ::Iterator(DescribeAlarmsResponse)
      Paginators::DescribeAlarms.new(self, input)
    end

    define_kwargs_overload(:describe_alarms_pages, DescribeAlarmsRequest, ::Iterator(DescribeAlarmsResponse))

    def describe_anomaly_detectors_pages(input : DescribeAnomalyDetectorsRequest) : ::Iterator(DescribeAnomalyDetectorsResponse)
      Paginators::DescribeAnomalyDetectors.new(self, input)
    end

    define_kwargs_overload(:describe_anomaly_detectors_pages, DescribeAnomalyDetectorsRequest, ::Iterator(DescribeAnomalyDetectorsResponse))

    def describe_anomaly_detectors_each_item(input : DescribeAnomalyDetectorsRequest) : ::Iterator(AnomalyDetector)
      describe_anomaly_detectors_pages(input).flat_map do |page|
        page.anomaly_detectors || ::Array(AnomalyDetector?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_anomaly_detectors_each_item, DescribeAnomalyDetectorsRequest, ::Iterator(AnomalyDetector))

    def describe_insight_rules_pages(input : DescribeInsightRulesRequest) : ::Iterator(DescribeInsightRulesResponse)
      Paginators::DescribeInsightRules.new(self, input)
    end

    define_kwargs_overload(:describe_insight_rules_pages, DescribeInsightRulesRequest, ::Iterator(DescribeInsightRulesResponse))

    def describe_insight_rules_each_item(input : DescribeInsightRulesRequest) : ::Iterator(InsightRule)
      describe_insight_rules_pages(input).flat_map do |page|
        page.insight_rules || ::Array(InsightRule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_insight_rules_each_item, DescribeInsightRulesRequest, ::Iterator(InsightRule))

    def get_metric_data_pages(input : GetMetricDataRequest) : ::Iterator(GetMetricDataResponse)
      Paginators::GetMetricData.new(self, input)
    end

    define_kwargs_overload(:get_metric_data_pages, GetMetricDataRequest, ::Iterator(GetMetricDataResponse))

    def list_alarm_mute_rules_pages(input : ListAlarmMuteRulesRequest) : ::Iterator(ListAlarmMuteRulesResponse)
      Paginators::ListAlarmMuteRules.new(self, input)
    end

    define_kwargs_overload(:list_alarm_mute_rules_pages, ListAlarmMuteRulesRequest, ::Iterator(ListAlarmMuteRulesResponse))

    def list_alarm_mute_rules_each_item(input : ListAlarmMuteRulesRequest) : ::Iterator(AlarmMuteRuleSummary)
      list_alarm_mute_rules_pages(input).flat_map do |page|
        page.alarm_mute_rule_summaries || ::Array(AlarmMuteRuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_alarm_mute_rules_each_item, ListAlarmMuteRulesRequest, ::Iterator(AlarmMuteRuleSummary))

    def list_dashboards_pages(input : ListDashboardsRequest) : ::Iterator(ListDashboardsResponse)
      Paginators::ListDashboards.new(self, input)
    end

    define_kwargs_overload(:list_dashboards_pages, ListDashboardsRequest, ::Iterator(ListDashboardsResponse))

    def list_dashboards_each_item(input : ListDashboardsRequest) : ::Iterator(DashboardEntry)
      list_dashboards_pages(input).flat_map do |page|
        page.dashboard_entries || ::Array(DashboardEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dashboards_each_item, ListDashboardsRequest, ::Iterator(DashboardEntry))

    def list_managed_insight_rules_pages(input : ListManagedInsightRulesRequest) : ::Iterator(ListManagedInsightRulesResponse)
      Paginators::ListManagedInsightRules.new(self, input)
    end

    define_kwargs_overload(:list_managed_insight_rules_pages, ListManagedInsightRulesRequest, ::Iterator(ListManagedInsightRulesResponse))

    def list_managed_insight_rules_each_item(input : ListManagedInsightRulesRequest) : ::Iterator(ManagedRuleDescription)
      list_managed_insight_rules_pages(input).flat_map do |page|
        page.managed_rules || ::Array(ManagedRuleDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_insight_rules_each_item, ListManagedInsightRulesRequest, ::Iterator(ManagedRuleDescription))

    def list_metric_data_query_definitions_pages(input : ListMetricDataQueryDefinitionsRequest) : ::Iterator(ListMetricDataQueryDefinitionsResponse)
      Paginators::ListMetricDataQueryDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_metric_data_query_definitions_pages, ListMetricDataQueryDefinitionsRequest, ::Iterator(ListMetricDataQueryDefinitionsResponse))

    def list_metric_data_query_definitions_each_item(input : ListMetricDataQueryDefinitionsRequest) : ::Iterator(MetricDataQueryDefinitionSummary)
      list_metric_data_query_definitions_pages(input).flat_map do |page|
        page.items || ::Array(MetricDataQueryDefinitionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_metric_data_query_definitions_each_item, ListMetricDataQueryDefinitionsRequest, ::Iterator(MetricDataQueryDefinitionSummary))

    def list_metrics_pages(input : ListMetricsRequest) : ::Iterator(ListMetricsResponse)
      Paginators::ListMetrics.new(self, input)
    end

    define_kwargs_overload(:list_metrics_pages, ListMetricsRequest, ::Iterator(ListMetricsResponse))

    def list_metric_streams_pages(input : ListMetricStreamsRequest) : ::Iterator(ListMetricStreamsResponse)
      Paginators::ListMetricStreams.new(self, input)
    end

    define_kwargs_overload(:list_metric_streams_pages, ListMetricStreamsRequest, ::Iterator(ListMetricStreamsResponse))

    def list_metric_streams_each_item(input : ListMetricStreamsRequest) : ::Iterator(MetricStreamEntry)
      list_metric_streams_pages(input).flat_map do |page|
        page.entries || ::Array(MetricStreamEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_metric_streams_each_item, ListMetricStreamsRequest, ::Iterator(MetricStreamEntry))

    def wait_until_alarm_exists(input : DescribeAlarmsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeAlarmsResponse
      AWS::Waiters.poll(
        waiter_name: "AlarmExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeAlarmsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_alarms(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.metric_alarms)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) == true))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeAlarmsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_alarm_exists, DescribeAlarmsRequest, DescribeAlarmsResponse)

    def wait_until_composite_alarm_exists(input : DescribeAlarmsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeAlarmsResponse
      AWS::Waiters.poll(
        waiter_name: "CompositeAlarmExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeAlarmsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_alarms(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.composite_alarms)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) == true))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeAlarmsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_composite_alarm_exists, DescribeAlarmsRequest, DescribeAlarmsResponse)

    def wait_until_log_alarm_exists(input : DescribeAlarmsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeAlarmsResponse
      AWS::Waiters.poll(
        waiter_name: "LogAlarmExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeAlarmsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_alarms(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.log_alarms)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) == true))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeAlarmsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_log_alarm_exists, DescribeAlarmsRequest, DescribeAlarmsResponse)

    def wait_until_alarm_mute_rule_exists(input : GetAlarmMuteRuleRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetAlarmMuteRuleResponse
      AWS::Waiters.poll(
        waiter_name: "AlarmMuteRuleExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetAlarmMuteRuleResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_alarm_mute_rule(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && (__succeeded)
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetAlarmMuteRuleResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_alarm_mute_rule_exists, GetAlarmMuteRuleRequest, GetAlarmMuteRuleResponse)
    OPERATIONS = {
      {name: :associate_dataset_kms_key, input: AssociateDatasetKmsKeyRequest, output: AssociateDatasetKmsKeyResponse, kind: :request},
      {name: :create_resource_metrics_configuration, input: CreateResourceMetricsConfigurationRequest, output: CreateResourceMetricsConfigurationResponse, kind: :request},
      {name: :delete_alarm_mute_rule, input: DeleteAlarmMuteRuleRequest, output: Nil, kind: :request},
      {name: :delete_alarms, input: DeleteAlarmsRequest, output: Nil, kind: :request},
      {name: :delete_anomaly_detector, input: DeleteAnomalyDetectorRequest, output: DeleteAnomalyDetectorResponse, kind: :request},
      {name: :delete_dashboards, input: DeleteDashboardsRequest, output: DeleteDashboardsResponse, kind: :request},
      {name: :delete_insight_rules, input: DeleteInsightRulesRequest, output: DeleteInsightRulesResponse, kind: :request},
      {name: :delete_metric_data_query_definition, input: DeleteMetricDataQueryDefinitionRequest, output: DeleteMetricDataQueryDefinitionResponse, kind: :request},
      {name: :delete_metric_stream, input: DeleteMetricStreamRequest, output: DeleteMetricStreamResponse, kind: :request},
      {name: :delete_resource_metrics_configuration, input: DeleteResourceMetricsConfigurationRequest, output: DeleteResourceMetricsConfigurationResponse, kind: :request},
      {name: :describe_alarm_contributors, input: DescribeAlarmContributorsRequest, output: DescribeAlarmContributorsResponse, kind: :request},
      {name: :describe_alarm_history, input: DescribeAlarmHistoryRequest, output: DescribeAlarmHistoryResponse, kind: :request},
      {name: :describe_alarms, input: DescribeAlarmsRequest, output: DescribeAlarmsResponse, kind: :request},
      {name: :describe_alarms_for_metric, input: DescribeAlarmsForMetricRequest, output: DescribeAlarmsForMetricResponse, kind: :request},
      {name: :describe_anomaly_detectors, input: DescribeAnomalyDetectorsRequest, output: DescribeAnomalyDetectorsResponse, kind: :request},
      {name: :describe_insight_rules, input: DescribeInsightRulesRequest, output: DescribeInsightRulesResponse, kind: :request},
      {name: :disable_alarm_actions, input: DisableAlarmActionsRequest, output: Nil, kind: :request},
      {name: :disable_insight_rules, input: DisableInsightRulesRequest, output: DisableInsightRulesResponse, kind: :request},
      {name: :disassociate_dataset_kms_key, input: DisassociateDatasetKmsKeyRequest, output: DisassociateDatasetKmsKeyResponse, kind: :request},
      {name: :enable_alarm_actions, input: EnableAlarmActionsRequest, output: Nil, kind: :request},
      {name: :enable_insight_rules, input: EnableInsightRulesRequest, output: EnableInsightRulesResponse, kind: :request},
      {name: :get_alarm_mute_rule, input: GetAlarmMuteRuleRequest, output: GetAlarmMuteRuleResponse, kind: :request},
      {name: :get_dashboard, input: GetDashboardRequest, output: GetDashboardResponse, kind: :request},
      {name: :get_dataset, input: GetDatasetRequest, output: GetDatasetResponse, kind: :request},
      {name: :get_insight_rule_report, input: GetInsightRuleReportRequest, output: GetInsightRuleReportResponse, kind: :request},
      {name: :get_metric_data, input: GetMetricDataRequest, output: GetMetricDataResponse, kind: :request},
      {name: :get_metric_data_query_definition, input: GetMetricDataQueryDefinitionRequest, output: GetMetricDataQueryDefinitionResponse, kind: :request},
      {name: :get_metric_statistics, input: GetMetricStatisticsRequest, output: GetMetricStatisticsResponse, kind: :request},
      {name: :get_metric_stream, input: GetMetricStreamRequest, output: GetMetricStreamResponse, kind: :request},
      {name: :get_metric_widget_image, input: GetMetricWidgetImageRequest, output: GetMetricWidgetImageResponse, kind: :request},
      {name: :get_o_tel_enrichment, input: GetOTelEnrichmentRequest, output: GetOTelEnrichmentResponse, kind: :request},
      {name: :get_resource_metrics_configuration, input: GetResourceMetricsConfigurationRequest, output: GetResourceMetricsConfigurationResponse, kind: :request},
      {name: :list_alarm_mute_rules, input: ListAlarmMuteRulesRequest, output: ListAlarmMuteRulesResponse, kind: :request},
      {name: :list_dashboards, input: ListDashboardsRequest, output: ListDashboardsResponse, kind: :request},
      {name: :list_managed_insight_rules, input: ListManagedInsightRulesRequest, output: ListManagedInsightRulesResponse, kind: :request},
      {name: :list_metric_data_query_definitions, input: ListMetricDataQueryDefinitionsRequest, output: ListMetricDataQueryDefinitionsResponse, kind: :request},
      {name: :list_metrics, input: ListMetricsRequest, output: ListMetricsResponse, kind: :request},
      {name: :list_metric_streams, input: ListMetricStreamsRequest, output: ListMetricStreamsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_alarm_mute_rule, input: PutAlarmMuteRuleRequest, output: Nil, kind: :request},
      {name: :put_anomaly_detector, input: PutAnomalyDetectorRequest, output: PutAnomalyDetectorResponse, kind: :request},
      {name: :put_composite_alarm, input: PutCompositeAlarmRequest, output: Nil, kind: :request},
      {name: :put_dashboard, input: PutDashboardRequest, output: PutDashboardResponse, kind: :request},
      {name: :put_insight_rule, input: PutInsightRuleRequest, output: PutInsightRuleResponse, kind: :request},
      {name: :put_log_alarm, input: PutLogAlarmRequest, output: Nil, kind: :request},
      {name: :put_managed_insight_rules, input: PutManagedInsightRulesRequest, output: PutManagedInsightRulesResponse, kind: :request},
      {name: :put_metric_alarm, input: PutMetricAlarmRequest, output: Nil, kind: :request},
      {name: :put_metric_data, input: PutMetricDataRequest, output: Nil, kind: :request},
      {name: :put_metric_data_query_definition, input: PutMetricDataQueryDefinitionRequest, output: PutMetricDataQueryDefinitionResponse, kind: :request},
      {name: :put_metric_stream, input: PutMetricStreamRequest, output: PutMetricStreamResponse, kind: :request},
      {name: :set_alarm_state, input: SetAlarmStateRequest, output: Nil, kind: :request},
      {name: :start_metric_streams, input: StartMetricStreamsRequest, output: StartMetricStreamsResponse, kind: :request},
      {name: :start_o_tel_enrichment, input: StartOTelEnrichmentRequest, output: StartOTelEnrichmentResponse, kind: :request},
      {name: :stop_metric_streams, input: StopMetricStreamsRequest, output: StopMetricStreamsResponse, kind: :request},
      {name: :stop_o_tel_enrichment, input: StopOTelEnrichmentRequest, output: StopOTelEnrichmentResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_o_tel_enrichment, input: UpdateOTelEnrichmentRequest, output: UpdateOTelEnrichmentResponse, kind: :request},
      {name: :update_resource_metrics_configuration, input: UpdateResourceMetricsConfigurationRequest, output: UpdateResourceMetricsConfigurationResponse, kind: :request},
    }
  end
end
