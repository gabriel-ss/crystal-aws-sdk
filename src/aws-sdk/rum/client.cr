require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::RUM
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "rum", sdk_id: "RUM")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_PUTRUMEVENTS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTRUMEVENTS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETAPPMONITOR                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPPMONITOR                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAPPMONITOR                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEAPPMONITOR                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAPPMONITOR                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEAPPMONITOR                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAPPMONITORS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAPPMONITORS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHCREATERUMMETRICDEFINITIONS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHCREATERUMMETRICDEFINITIONS = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHDELETERUMMETRICDEFINITIONS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHDELETERUMMETRICDEFINITIONS = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETRUMMETRICDEFINITIONS     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEAPPMONITOR                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEAPPMONITOR                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERESOURCEPOLICY             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERESOURCEPOLICY            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERUMMETRICSDESTINATION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERUMMETRICSDESTINATION     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPPMONITORDATA                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPPMONITORDATA               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESOURCEPOLICY                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRESOURCEPOLICY               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRUMMETRICSDESTINATIONS       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_PUTRESOURCEPOLICY                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTRESOURCEPOLICY               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTRUMMETRICSDESTINATION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTRUMMETRICSDESTINATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERUMMETRICDEFINITION        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATERUMMETRICDEFINITION       = ::Set(::String){"ThrottlingException"}
    # Displays the tags associated with a CloudWatch RUM resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::RUM::ListTagsForResourceRequest, ::AWS::RUM::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Sends telemetry events about your application performance and user
    # behavior to CloudWatch RUM. The code snippet that RUM generates for
    # you to add to your application includes `PutRumEvents` operations to
    # send this data to RUM.
    #
    # Each `PutRumEvents` operation can send a batch of events from one user
    # session.
    rest_operation put_rum_events, "PutRumEvents", ::AWS::RUM::PutRumEventsRequest, ::AWS::RUM::PutRumEventsResponse, "POST", "/appmonitors/{Id}/", path_shape: "PutRumEventsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTRUMEVENTS, throttling_error_codes: THROTTLING_ERRORS_PUTRUMEVENTS},
      host_prefix: "dataplane."

    # Assigns one or more tags (key-value pairs) to the specified CloudWatch
    # RUM resource. Currently, the only resources that can be tagged app
    # monitors.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions by granting a user permission to
    # access or change only resources with certain tag values.
    #
    # Tags don't have any semantic meaning to Amazon Web Services and are
    # interpreted strictly as strings of characters.
    #
    # You can use the `TagResource` action with a resource that already has
    # tags. If you specify a new tag key for the resource, this tag is
    # appended to the list of tags associated with the alarm. If you specify
    # a tag key that is already associated with the resource, the new tag
    # value that you specify replaces the previous value for that tag.
    #
    # You can associate as many as 50 tags with a resource.
    #
    # For more information, see [Tagging Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html).
    rest_operation tag_resource, "TagResource", ::AWS::RUM::TagResourceRequest, ::AWS::RUM::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes one or more tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::RUM::UntagResourceRequest, ::AWS::RUM::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Retrieves the complete configuration information for one app monitor.
    rest_operation get_app_monitor, "GetAppMonitor", ::AWS::RUM::GetAppMonitorRequest, ::AWS::RUM::GetAppMonitorResponse, "GET", "/appmonitor/{Name}", path_shape: "GetAppMonitorRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPPMONITOR, throttling_error_codes: THROTTLING_ERRORS_GETAPPMONITOR}

    # Updates the configuration of an existing app monitor. When you use
    # this operation, only the parts of the app monitor configuration that
    # you specify in this operation are changed. For any parameters that you
    # omit, the existing values are kept.
    #
    # You can't use this operation to change the tags of an existing app
    # monitor. To change the tags of an existing app monitor, use
    # [TagResource](https://docs.aws.amazon.com/cloudwatchrum/latest/APIReference/API_TagResource.html).
    #
    # To create a new app monitor, use
    # [CreateAppMonitor](https://docs.aws.amazon.com/cloudwatchrum/latest/APIReference/API_CreateAppMonitor.html).
    #
    # After you update an app monitor, sign in to the CloudWatch RUM console
    # to get the updated JavaScript code snippet to add to your web
    # application. For more information, see [How do I find a code snippet
    # that I've already
    # generated?](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-find-code-snippet.html)
    rest_operation update_app_monitor, "UpdateAppMonitor", ::AWS::RUM::UpdateAppMonitorRequest, ::AWS::RUM::UpdateAppMonitorResponse, "PATCH", "/appmonitor/{Name}", path_shape: "UpdateAppMonitorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEAPPMONITOR, throttling_error_codes: THROTTLING_ERRORS_UPDATEAPPMONITOR}

    # Deletes an existing app monitor. This immediately stops the collection
    # of data.
    rest_operation delete_app_monitor, "DeleteAppMonitor", ::AWS::RUM::DeleteAppMonitorRequest, ::AWS::RUM::DeleteAppMonitorResponse, "DELETE", "/appmonitor/{Name}", path_shape: "DeleteAppMonitorRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAPPMONITOR, throttling_error_codes: THROTTLING_ERRORS_DELETEAPPMONITOR}

    # Returns a list of the Amazon CloudWatch RUM app monitors in the
    # account.
    rest_operation list_app_monitors, "ListAppMonitors", ::AWS::RUM::ListAppMonitorsRequest, ::AWS::RUM::ListAppMonitorsResponse, "POST", "/appmonitors",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAPPMONITORS, throttling_error_codes: THROTTLING_ERRORS_LISTAPPMONITORS}

    # Specifies the extended metrics and custom metrics that you want a
    # CloudWatch RUM app monitor to send to a destination. Valid
    # destinations include CloudWatch and Evidently.
    #
    # By default, RUM app monitors send some metrics to CloudWatch. These
    # default metrics are listed in [CloudWatch metrics that you can collect
    # with CloudWatch
    # RUM](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-metrics.html).
    #
    # In addition to these default metrics, you can choose to send extended
    # metrics, custom metrics, or both.
    #
    # - Extended metrics let you send metrics with additional dimensions
    #   that aren't included in the default metrics. You can also send
    #   extended metrics to both Evidently and CloudWatch. The valid
    #   dimension names for the additional dimensions for extended metrics
    #   are `BrowserName`, `CountryCode`, `DeviceType`, `FileType`,
    #   `OSName`, and `PageId`. For more information, see [Extended metrics
    #   that you can send to CloudWatch and CloudWatch
    #   Evidently](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-vended-metrics.html).
    # - Custom metrics are metrics that you define. You can send custom
    #   metrics to CloudWatch. CloudWatch Evidently, or both. With custom
    #   metrics, you can use any metric name and namespace. To derive the
    #   metrics, you can use any custom events, built-in events, custom
    #   attributes, or default attributes. You can't send custom metrics to
    #   the `AWS/RUM` namespace. You must send custom metrics to a custom
    #   namespace that you define. The namespace that you use can't start
    #   with `AWS/`. CloudWatch RUM prepends `RUM/CustomMetrics/` to the
    #   custom namespace that you define, so the final namespace for your
    #   metrics in CloudWatch is `RUM/CustomMetrics/your-custom-namespace`.
    #
    # The maximum number of metric definitions that you can specify in one
    # `BatchCreateRumMetricDefinitions` operation is 200.
    #
    # The maximum number of metric definitions that one destination can
    # contain is 2000.
    #
    # Extended metrics sent to CloudWatch and RUM custom metrics are charged
    # as CloudWatch custom metrics. Each combination of additional dimension
    # name and dimension value counts as a custom metric. For more
    # information, see [Amazon CloudWatch
    # Pricing](https://aws.amazon.com/cloudwatch/pricing/).
    #
    # You must have already created a destination for the metrics before you
    # send them. For more information, see
    # [PutRumMetricsDestination](https://docs.aws.amazon.com/cloudwatchrum/latest/APIReference/API_PutRumMetricsDestination.html).
    #
    # If some metric definitions specified in a
    # `BatchCreateRumMetricDefinitions` operations are not valid, those
    # metric definitions fail and return errors, but all valid metric
    # definitions in the same operation still succeed.
    rest_operation batch_create_rum_metric_definitions, "BatchCreateRumMetricDefinitions", ::AWS::RUM::BatchCreateRumMetricDefinitionsRequest, ::AWS::RUM::BatchCreateRumMetricDefinitionsResponse, "POST", "/rummetrics/{AppMonitorName}/metrics", path_shape: "BatchCreateRumMetricDefinitionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHCREATERUMMETRICDEFINITIONS, throttling_error_codes: THROTTLING_ERRORS_BATCHCREATERUMMETRICDEFINITIONS}

    # Removes the specified metrics from being sent to an extended metrics
    # destination.
    #
    # If some metric definition IDs specified in a
    # `BatchDeleteRumMetricDefinitions` operations are not valid, those
    # metric definitions fail and return errors, but all valid metric
    # definition IDs in the same operation are still deleted.
    #
    # The maximum number of metric definitions that you can specify in one
    # `BatchDeleteRumMetricDefinitions` operation is 200.
    rest_operation batch_delete_rum_metric_definitions, "BatchDeleteRumMetricDefinitions", ::AWS::RUM::BatchDeleteRumMetricDefinitionsRequest, ::AWS::RUM::BatchDeleteRumMetricDefinitionsResponse, "DELETE", "/rummetrics/{AppMonitorName}/metrics", path_shape: "BatchDeleteRumMetricDefinitionsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHDELETERUMMETRICDEFINITIONS, throttling_error_codes: THROTTLING_ERRORS_BATCHDELETERUMMETRICDEFINITIONS}

    # Retrieves the list of metrics and dimensions that a RUM app monitor is
    # sending to a single destination.
    rest_operation batch_get_rum_metric_definitions, "BatchGetRumMetricDefinitions", ::AWS::RUM::BatchGetRumMetricDefinitionsRequest, ::AWS::RUM::BatchGetRumMetricDefinitionsResponse, "GET", "/rummetrics/{AppMonitorName}/metrics", path_shape: "BatchGetRumMetricDefinitionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETRUMMETRICDEFINITIONS}

    # Creates a Amazon CloudWatch RUM app monitor, which collects telemetry
    # data from your application and sends that data to RUM. The data
    # includes performance and reliability information such as page load
    # time, client-side errors, and user behavior.
    #
    # You use this operation only to create a new app monitor. To update an
    # existing app monitor, use
    # [UpdateAppMonitor](https://docs.aws.amazon.com/cloudwatchrum/latest/APIReference/API_UpdateAppMonitor.html)
    # instead.
    #
    # After you create an app monitor, sign in to the CloudWatch RUM console
    # to get the JavaScript code snippet to add to your web application. For
    # more information, see [How do I find a code snippet that I've already
    # generated?](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-find-code-snippet.html)
    rest_operation create_app_monitor, "CreateAppMonitor", ::AWS::RUM::CreateAppMonitorRequest, ::AWS::RUM::CreateAppMonitorResponse, "POST", "/appmonitor",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEAPPMONITOR, throttling_error_codes: THROTTLING_ERRORS_CREATEAPPMONITOR}

    # Removes the association of a resource-based policy from an app
    # monitor.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::RUM::DeleteResourcePolicyRequest, ::AWS::RUM::DeleteResourcePolicyResponse, "DELETE", "/appmonitor/{Name}/policy", path_shape: "DeleteResourcePolicyRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidPolicyRevisionIdException, PolicyNotFoundException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_DELETERESOURCEPOLICY}

    # Deletes a destination for CloudWatch RUM extended metrics, so that the
    # specified app monitor stops sending extended metrics to that
    # destination.
    rest_operation delete_rum_metrics_destination, "DeleteRumMetricsDestination", ::AWS::RUM::DeleteRumMetricsDestinationRequest, ::AWS::RUM::DeleteRumMetricsDestinationResponse, "DELETE", "/rummetrics/{AppMonitorName}/metricsdestination", path_shape: "DeleteRumMetricsDestinationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERUMMETRICSDESTINATION, throttling_error_codes: THROTTLING_ERRORS_DELETERUMMETRICSDESTINATION}

    # Retrieves the raw performance events that RUM has collected from your
    # web application, so that you can do your own processing or analysis of
    # this data.
    rest_operation get_app_monitor_data, "GetAppMonitorData", ::AWS::RUM::GetAppMonitorDataRequest, ::AWS::RUM::GetAppMonitorDataResponse, "POST", "/appmonitor/{Name}/data", path_shape: "GetAppMonitorDataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPPMONITORDATA, throttling_error_codes: THROTTLING_ERRORS_GETAPPMONITORDATA}

    # Use this operation to retrieve information about a resource-based
    # policy that is attached to an app monitor.
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::RUM::GetResourcePolicyRequest, ::AWS::RUM::GetResourcePolicyResponse, "GET", "/appmonitor/{Name}/policy", path_shape: "GetResourcePolicyRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, PolicyNotFoundException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETRESOURCEPOLICY}

    # Returns a list of destinations that you have created to receive RUM
    # extended metrics, for the specified app monitor.
    #
    # For more information about extended metrics, see
    # [AddRumMetrics](https://docs.aws.amazon.com/cloudwatchrum/latest/APIReference/API_AddRumMetrcs.html).
    rest_operation list_rum_metrics_destinations, "ListRumMetricsDestinations", ::AWS::RUM::ListRumMetricsDestinationsRequest, ::AWS::RUM::ListRumMetricsDestinationsResponse, "GET", "/rummetrics/{AppMonitorName}/metricsdestination", path_shape: "ListRumMetricsDestinationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRUMMETRICSDESTINATIONS}

    # Use this operation to assign a resource-based policy to a CloudWatch
    # RUM app monitor to control access to it. Each app monitor can have one
    # resource-based policy. The maximum size of the policy is 4 KB. To
    # learn more about using resource policies with RUM, see [Using
    # resource-based policies with CloudWatch
    # RUM](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-resource-policies.html).
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::RUM::PutResourcePolicyRequest, ::AWS::RUM::PutResourcePolicyResponse, "PUT", "/appmonitor/{Name}/policy", path_shape: "PutResourcePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidPolicyRevisionIdException, MalformedPolicyDocumentException, PolicySizeLimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTRESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_PUTRESOURCEPOLICY}

    # Creates or updates a destination to receive extended metrics from
    # CloudWatch RUM. You can send extended metrics to CloudWatch or to a
    # CloudWatch Evidently experiment.
    #
    # For more information about extended metrics, see
    # [BatchCreateRumMetricDefinitions](https://docs.aws.amazon.com/cloudwatchrum/latest/APIReference/API_BatchCreateRumMetricDefinitions.html).
    rest_operation put_rum_metrics_destination, "PutRumMetricsDestination", ::AWS::RUM::PutRumMetricsDestinationRequest, ::AWS::RUM::PutRumMetricsDestinationResponse, "POST", "/rummetrics/{AppMonitorName}/metricsdestination", path_shape: "PutRumMetricsDestinationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTRUMMETRICSDESTINATION, throttling_error_codes: THROTTLING_ERRORS_PUTRUMMETRICSDESTINATION}

    # Modifies one existing metric definition for CloudWatch RUM extended
    # metrics. For more information about extended metrics, see
    # [BatchCreateRumMetricsDefinitions](https://docs.aws.amazon.com/cloudwatchrum/latest/APIReference/API_BatchCreateRumMetricsDefinitions.html).
    rest_operation update_rum_metric_definition, "UpdateRumMetricDefinition", ::AWS::RUM::UpdateRumMetricDefinitionRequest, ::AWS::RUM::UpdateRumMetricDefinitionResponse, "PATCH", "/rummetrics/{AppMonitorName}/metrics", path_shape: "UpdateRumMetricDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERUMMETRICDEFINITION, throttling_error_codes: THROTTLING_ERRORS_UPDATERUMMETRICDEFINITION}

    def list_app_monitors_pages(input : ListAppMonitorsRequest) : ::Iterator(ListAppMonitorsResponse)
      Paginators::ListAppMonitors.new(self, input)
    end

    define_kwargs_overload(:list_app_monitors_pages, ListAppMonitorsRequest, ::Iterator(ListAppMonitorsResponse))

    def list_app_monitors_each_item(input : ListAppMonitorsRequest) : ::Iterator(AppMonitorSummary)
      list_app_monitors_pages(input).flat_map do |page|
        page.app_monitor_summaries || ::Array(AppMonitorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_monitors_each_item, ListAppMonitorsRequest, ::Iterator(AppMonitorSummary))

    def batch_get_rum_metric_definitions_pages(input : BatchGetRumMetricDefinitionsRequest) : ::Iterator(BatchGetRumMetricDefinitionsResponse)
      Paginators::BatchGetRumMetricDefinitions.new(self, input)
    end

    define_kwargs_overload(:batch_get_rum_metric_definitions_pages, BatchGetRumMetricDefinitionsRequest, ::Iterator(BatchGetRumMetricDefinitionsResponse))

    def batch_get_rum_metric_definitions_each_item(input : BatchGetRumMetricDefinitionsRequest) : ::Iterator(MetricDefinition)
      batch_get_rum_metric_definitions_pages(input).flat_map do |page|
        page.metric_definitions || ::Array(MetricDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:batch_get_rum_metric_definitions_each_item, BatchGetRumMetricDefinitionsRequest, ::Iterator(MetricDefinition))

    def get_app_monitor_data_pages(input : GetAppMonitorDataRequest) : ::Iterator(GetAppMonitorDataResponse)
      Paginators::GetAppMonitorData.new(self, input)
    end

    define_kwargs_overload(:get_app_monitor_data_pages, GetAppMonitorDataRequest, ::Iterator(GetAppMonitorDataResponse))

    def get_app_monitor_data_each_item(input : GetAppMonitorDataRequest) : ::Iterator(::String)
      get_app_monitor_data_pages(input).flat_map do |page|
        page.events || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_app_monitor_data_each_item, GetAppMonitorDataRequest, ::Iterator(::String))

    def list_rum_metrics_destinations_pages(input : ListRumMetricsDestinationsRequest) : ::Iterator(ListRumMetricsDestinationsResponse)
      Paginators::ListRumMetricsDestinations.new(self, input)
    end

    define_kwargs_overload(:list_rum_metrics_destinations_pages, ListRumMetricsDestinationsRequest, ::Iterator(ListRumMetricsDestinationsResponse))

    def list_rum_metrics_destinations_each_item(input : ListRumMetricsDestinationsRequest) : ::Iterator(MetricDestinationSummary)
      list_rum_metrics_destinations_pages(input).flat_map do |page|
        page.destinations || ::Array(MetricDestinationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rum_metrics_destinations_each_item, ListRumMetricsDestinationsRequest, ::Iterator(MetricDestinationSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_rum_events, input: PutRumEventsRequest, output: PutRumEventsResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :get_app_monitor, input: GetAppMonitorRequest, output: GetAppMonitorResponse, kind: :request},
      {name: :update_app_monitor, input: UpdateAppMonitorRequest, output: UpdateAppMonitorResponse, kind: :request},
      {name: :delete_app_monitor, input: DeleteAppMonitorRequest, output: DeleteAppMonitorResponse, kind: :request},
      {name: :list_app_monitors, input: ListAppMonitorsRequest, output: ListAppMonitorsResponse, kind: :request},
      {name: :batch_create_rum_metric_definitions, input: BatchCreateRumMetricDefinitionsRequest, output: BatchCreateRumMetricDefinitionsResponse, kind: :request},
      {name: :batch_delete_rum_metric_definitions, input: BatchDeleteRumMetricDefinitionsRequest, output: BatchDeleteRumMetricDefinitionsResponse, kind: :request},
      {name: :batch_get_rum_metric_definitions, input: BatchGetRumMetricDefinitionsRequest, output: BatchGetRumMetricDefinitionsResponse, kind: :request},
      {name: :create_app_monitor, input: CreateAppMonitorRequest, output: CreateAppMonitorResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_rum_metrics_destination, input: DeleteRumMetricsDestinationRequest, output: DeleteRumMetricsDestinationResponse, kind: :request},
      {name: :get_app_monitor_data, input: GetAppMonitorDataRequest, output: GetAppMonitorDataResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :list_rum_metrics_destinations, input: ListRumMetricsDestinationsRequest, output: ListRumMetricsDestinationsResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :put_rum_metrics_destination, input: PutRumMetricsDestinationRequest, output: PutRumMetricsDestinationResponse, kind: :request},
      {name: :update_rum_metric_definition, input: UpdateRumMetricDefinitionRequest, output: UpdateRumMetricDefinitionResponse, kind: :request},
    }
  end
end
