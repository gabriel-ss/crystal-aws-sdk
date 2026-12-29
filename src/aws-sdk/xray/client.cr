require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::XRay
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("xray", config, sdk_id: "XRay")
    end

    # **Note:**
    #
    # You cannot find traces through this API if Transaction Search is
    # enabled since trace is not indexed in X-Ray.
    #
    # Retrieves a list of traces specified by ID. Each trace is a collection
    # of segment documents that originates from a single request. Use
    # `GetTraceSummaries` to get a list of trace IDs.
    rest_operation batch_get_traces, "BatchGetTraces", ::AWS::XRay::BatchGetTracesRequest, ::AWS::XRay::BatchGetTracesResponse, "POST", "/Traces",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Cancels an ongoing trace retrieval job initiated by
    # `StartTraceRetrieval` using the provided `RetrievalToken`. A
    # successful cancellation will return an HTTP 200 response.
    rest_operation cancel_trace_retrieval, "CancelTraceRetrieval", ::AWS::XRay::CancelTraceRetrievalRequest, ::AWS::XRay::CancelTraceRetrievalResponse, "POST", "/CancelTraceRetrieval",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ResourceNotFoundException, ThrottledException]

    # Creates a group resource with a name and a filter expression.
    rest_operation create_group, "CreateGroup", ::AWS::XRay::CreateGroupRequest, ::AWS::XRay::CreateGroupResponse, "POST", "/CreateGroup",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Creates a rule to control sampling behavior for instrumented
    # applications. Services retrieve rules with
    # [GetSamplingRules](https://docs.aws.amazon.com/xray/latest/api/API_GetSamplingRules.html),
    # and evaluate each rule in ascending order of *priority* for each
    # request. If a rule matches, the service records a trace, borrowing it
    # from the reservoir size. After 10 seconds, the service reports back to
    # X-Ray with
    # [GetSamplingTargets](https://docs.aws.amazon.com/xray/latest/api/API_GetSamplingTargets.html)
    # to get updated versions of each in-use rule. The updated rule contains
    # a trace quota that the service can use instead of borrowing from the
    # reservoir.
    rest_operation create_sampling_rule, "CreateSamplingRule", ::AWS::XRay::CreateSamplingRuleRequest, ::AWS::XRay::CreateSamplingRuleResponse, "POST", "/CreateSamplingRule",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, RuleLimitExceededException, ThrottledException]

    # Deletes a group resource.
    rest_operation delete_group, "DeleteGroup", ::AWS::XRay::DeleteGroupRequest, ::AWS::XRay::DeleteGroupResponse, "POST", "/DeleteGroup",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Deletes a resource policy from the target Amazon Web Services account.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::XRay::DeleteResourcePolicyRequest, ::AWS::XRay::DeleteResourcePolicyResponse, "POST", "/DeleteResourcePolicy",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidPolicyRevisionIdException, InvalidRequestException, ThrottledException]

    # Deletes a sampling rule.
    rest_operation delete_sampling_rule, "DeleteSamplingRule", ::AWS::XRay::DeleteSamplingRuleRequest, ::AWS::XRay::DeleteSamplingRuleResponse, "POST", "/DeleteSamplingRule",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Retrieves the current encryption configuration for X-Ray data.
    rest_operation get_encryption_config, "GetEncryptionConfig", ::AWS::XRay::GetEncryptionConfigRequest, ::AWS::XRay::GetEncryptionConfigResponse, "POST", "/EncryptionConfig",
      errors: [InvalidRequestException, ThrottledException]

    # Retrieves group resource details.
    rest_operation get_group, "GetGroup", ::AWS::XRay::GetGroupRequest, ::AWS::XRay::GetGroupResponse, "POST", "/GetGroup",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Retrieves all active group details.
    rest_operation get_groups, "GetGroups", ::AWS::XRay::GetGroupsRequest, ::AWS::XRay::GetGroupsResponse, "POST", "/Groups",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Retrieves all indexing rules.
    #
    # Indexing rules are used to determine the server-side sampling rate for
    # spans ingested through the CloudWatchLogs destination and indexed by
    # X-Ray. For more information, see [Transaction
    # Search](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Transaction-Search.html).
    rest_operation get_indexing_rules, "GetIndexingRules", ::AWS::XRay::GetIndexingRulesRequest, ::AWS::XRay::GetIndexingRulesResponse, "POST", "/GetIndexingRules",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Retrieves the summary information of an insight. This includes impact
    # to clients and root cause services, the top anomalous services, the
    # category, the state of the insight, and the start and end time of the
    # insight.
    rest_operation get_insight, "GetInsight", ::AWS::XRay::GetInsightRequest, ::AWS::XRay::GetInsightResponse, "POST", "/Insight",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # X-Ray reevaluates insights periodically until they're resolved, and
    # records each intermediate state as an event. You can review an
    # insight's events in the Impact Timeline on the Inspect page in the
    # X-Ray console.
    rest_operation get_insight_events, "GetInsightEvents", ::AWS::XRay::GetInsightEventsRequest, ::AWS::XRay::GetInsightEventsResponse, "POST", "/InsightEvents",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Retrieves a service graph structure filtered by the specified insight.
    # The service graph is limited to only structural information. For a
    # complete service graph, use this API with the GetServiceGraph API.
    rest_operation get_insight_impact_graph, "GetInsightImpactGraph", ::AWS::XRay::GetInsightImpactGraphRequest, ::AWS::XRay::GetInsightImpactGraphResponse, "POST", "/InsightImpactGraph",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Retrieves the summaries of all insights in the specified group
    # matching the provided filter values.
    rest_operation get_insight_summaries, "GetInsightSummaries", ::AWS::XRay::GetInsightSummariesRequest, ::AWS::XRay::GetInsightSummariesResponse, "POST", "/InsightSummaries",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Retrieves a service graph for traces based on the specified
    # `RetrievalToken` from the CloudWatch log group generated by
    # Transaction Search. This API does not initiate a retrieval job. You
    # must first execute `StartTraceRetrieval` to obtain the required
    # `RetrievalToken`.
    #
    # The trace graph describes services that process incoming requests and
    # any downstream services they call, which may include Amazon Web
    # Services resources, external APIs, or databases.
    #
    # The response is empty until the `RetrievalStatus` is *COMPLETE*. Retry
    # the request after the status changes from *RUNNING* or *SCHEDULED* to
    # *COMPLETE* to access the full service graph.
    #
    # When CloudWatch log is the destination, this API can support
    # cross-account observability and service graph retrieval across linked
    # accounts.
    #
    # For retrieving graphs from X-Ray directly as opposed to the
    # Transaction-Search Log group, see
    # [GetTraceGraph](https://docs.aws.amazon.com/xray/latest/api/API_GetTraceGraph.html).
    rest_operation get_retrieved_traces_graph, "GetRetrievedTracesGraph", ::AWS::XRay::GetRetrievedTracesGraphRequest, ::AWS::XRay::GetRetrievedTracesGraphResponse, "POST", "/GetRetrievedTracesGraph",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ResourceNotFoundException, ThrottledException]

    # Retrieves all sampling rules.
    rest_operation get_sampling_rules, "GetSamplingRules", ::AWS::XRay::GetSamplingRulesRequest, ::AWS::XRay::GetSamplingRulesResponse, "POST", "/GetSamplingRules",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Retrieves information about recent sampling results for all sampling
    # rules.
    rest_operation get_sampling_statistic_summaries, "GetSamplingStatisticSummaries", ::AWS::XRay::GetSamplingStatisticSummariesRequest, ::AWS::XRay::GetSamplingStatisticSummariesResponse, "POST", "/SamplingStatisticSummaries",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Requests a sampling quota for rules that the service is using to
    # sample requests.
    rest_operation get_sampling_targets, "GetSamplingTargets", ::AWS::XRay::GetSamplingTargetsRequest, ::AWS::XRay::GetSamplingTargetsResponse, "POST", "/SamplingTargets",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Retrieves a document that describes services that process incoming
    # requests, and downstream services that they call as a result. Root
    # services process incoming requests and make calls to downstream
    # services. Root services are applications that use the [Amazon Web
    # Services X-Ray SDK](https://docs.aws.amazon.com/xray/index.html).
    # Downstream services can be other applications, Amazon Web Services
    # resources, HTTP web APIs, or SQL databases.
    rest_operation get_service_graph, "GetServiceGraph", ::AWS::XRay::GetServiceGraphRequest, ::AWS::XRay::GetServiceGraphResponse, "POST", "/ServiceGraph",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Get an aggregation of service statistics defined by a specific time
    # range.
    rest_operation get_time_series_service_statistics, "GetTimeSeriesServiceStatistics", ::AWS::XRay::GetTimeSeriesServiceStatisticsRequest, ::AWS::XRay::GetTimeSeriesServiceStatisticsResponse, "POST", "/TimeSeriesServiceStatistics",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Retrieves a service graph for one or more specific trace IDs.
    rest_operation get_trace_graph, "GetTraceGraph", ::AWS::XRay::GetTraceGraphRequest, ::AWS::XRay::GetTraceGraphResponse, "POST", "/TraceGraph",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Retrieves the current destination of data sent to `PutTraceSegments`
    # and *OpenTelemetry protocol (OTLP)* endpoint. The Transaction Search
    # feature requires a CloudWatchLogs destination. For more information,
    # see [Transaction
    # Search](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Transaction-Search.html)
    # and
    # [OpenTelemetry](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-OpenTelemetry-Sections.html).
    rest_operation get_trace_segment_destination, "GetTraceSegmentDestination", ::AWS::XRay::GetTraceSegmentDestinationRequest, ::AWS::XRay::GetTraceSegmentDestinationResponse, "POST", "/GetTraceSegmentDestination",
      errors: [InvalidRequestException, ThrottledException]

    # Retrieves IDs and annotations for traces available for a specified
    # time frame using an optional filter. To get the full traces, pass the
    # trace IDs to `BatchGetTraces`.
    #
    # A filter expression can target traced requests that hit specific
    # service nodes or edges, have errors, or come from a known user. For
    # example, the following filter expression targets traces that pass
    # through `api.example.com`:
    #
    # `service("api.example.com")`
    #
    # This filter expression finds traces that have an annotation named
    # `account` with the value `12345`:
    #
    # `annotation.account = "12345"`
    #
    # For a full list of indexed fields and keywords that you can use in
    # filter expressions, see [Use filter
    # expressions](https://docs.aws.amazon.com/xray/latest/devguide/aws-xray-interface-console.html#xray-console-filters)
    # in the *Amazon Web Services X-Ray Developer Guide*.
    rest_operation get_trace_summaries, "GetTraceSummaries", ::AWS::XRay::GetTraceSummariesRequest, ::AWS::XRay::GetTraceSummariesResponse, "POST", "/TraceSummaries",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Returns the list of resource policies in the target Amazon Web
    # Services account.
    rest_operation list_resource_policies, "ListResourcePolicies", ::AWS::XRay::ListResourcePoliciesRequest, ::AWS::XRay::ListResourcePoliciesResponse, "POST", "/ListResourcePolicies",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Retrieves a list of traces for a given `RetrievalToken` from the
    # CloudWatch log group generated by Transaction Search. For information
    # on what each trace returns, see
    # [BatchGetTraces](https://docs.aws.amazon.com/xray/latest/api/API_BatchGetTraces.html).
    #
    # This API does not initiate a retrieval process. To start a trace
    # retrieval, use `StartTraceRetrieval`, which generates the required
    # `RetrievalToken`.
    #
    # When the `RetrievalStatus` is not *COMPLETE*, the API will return an
    # empty response. Retry the request once the retrieval has completed to
    # access the full list of traces.
    #
    # For cross-account observability, this API can retrieve traces from
    # linked accounts when CloudWatch log is set as the destination across
    # relevant accounts. For more details, see [CloudWatch cross-account
    # observability](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Unified-Cross-Account.html).
    #
    # For retrieving data from X-Ray directly as opposed to the Transaction
    # Search generated log group, see
    # [BatchGetTraces](https://docs.aws.amazon.com/xray/latest/api/API_BatchGetTraces.html).
    rest_operation list_retrieved_traces, "ListRetrievedTraces", ::AWS::XRay::ListRetrievedTracesRequest, ::AWS::XRay::ListRetrievedTracesResponse, "POST", "/ListRetrievedTraces",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ResourceNotFoundException, ThrottledException]

    # Returns a list of tags that are applied to the specified Amazon Web
    # Services X-Ray group or sampling rule.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::XRay::ListTagsForResourceRequest, ::AWS::XRay::ListTagsForResourceResponse, "POST", "/ListTagsForResource",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ResourceNotFoundException, ThrottledException]

    # Updates the encryption configuration for X-Ray data.
    rest_operation put_encryption_config, "PutEncryptionConfig", ::AWS::XRay::PutEncryptionConfigRequest, ::AWS::XRay::PutEncryptionConfigResponse, "POST", "/PutEncryptionConfig",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Sets the resource policy to grant one or more Amazon Web Services
    # services and accounts permissions to access X-Ray. Each resource
    # policy will be associated with a specific Amazon Web Services account.
    # Each Amazon Web Services account can have a maximum of 5 resource
    # policies, and each policy name must be unique within that account. The
    # maximum size of each resource policy is 5KB.
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::XRay::PutResourcePolicyRequest, ::AWS::XRay::PutResourcePolicyResponse, "POST", "/PutResourcePolicy",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidPolicyRevisionIdException, LockoutPreventionException, MalformedPolicyDocumentException, PolicyCountLimitExceededException, PolicySizeLimitExceededException, ThrottledException]

    # Used by the Amazon Web Services X-Ray daemon to upload telemetry.
    rest_operation put_telemetry_records, "PutTelemetryRecords", ::AWS::XRay::PutTelemetryRecordsRequest, ::AWS::XRay::PutTelemetryRecordsResponse, "POST", "/TelemetryRecords",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Uploads segment documents to Amazon Web Services X-Ray. A segment
    # document can be a completed segment, an in-progress segment, or an
    # array of subsegments.
    #
    # Segments must include the following fields. For the full segment
    # document schema, see [Amazon Web Services X-Ray Segment
    # Documents](https://docs.aws.amazon.com/xray/latest/devguide/aws-xray-interface-api.html#xray-api-segmentdocuments.html)
    # in the *Amazon Web Services X-Ray Developer Guide*.
    #
    # **Required segment document fields**
    #
    # - `name` - The name of the service that handled the request.
    # - `id` - A 64-bit identifier for the segment, unique among segments in
    #   the same trace, in 16 hexadecimal digits.
    # - `trace_id` - A unique identifier that connects all segments and
    #   subsegments originating from a single client request.
    # - `start_time` - Time the segment or subsegment was created, in
    #   floating point seconds in epoch time, accurate to milliseconds. For
    #   example, `1480615200.010` or `1.480615200010E9`.
    # - `end_time` - Time the segment or subsegment was closed. For example,
    #   `1480615200.090` or `1.480615200090E9`. Specify either an `end_time`
    #   or `in_progress`.
    # - `in_progress` - Set to `true` instead of specifying an `end_time` to
    #   record that a segment has been started, but is not complete. Send an
    #   in-progress segment when your application receives a request that
    #   will take a long time to serve, to trace that the request was
    #   received. When the response is sent, send the complete segment to
    #   overwrite the in-progress segment.
    #
    # A `trace_id` consists of three numbers separated by hyphens. For
    # example, 1-58406520-a006649127e371903a2de979. For trace IDs created by
    # an X-Ray SDK, or by Amazon Web Services services integrated with
    # X-Ray, a trace ID includes:
    #
    # **Trace ID Format**
    #
    # - The version number, for instance, `1`.
    # - The time of the original request, in Unix epoch time, in 8
    #   hexadecimal digits. For example, 10:00AM December 2nd, 2016 PST in
    #   epoch time is `1480615200` seconds, or `58406520` in hexadecimal.
    # - A 96-bit identifier for the trace, globally unique, in 24
    #   hexadecimal digits.
    #
    # **Note:**
    #
    # Trace IDs created via OpenTelemetry have a different format based on
    # the [W3C Trace Context
    # specification](https://www.w3.org/TR/trace-context/). A W3C trace ID
    # must be formatted in the X-Ray trace ID format when sending to X-Ray.
    # For example, a W3C trace ID `4efaaf4d1e8720b39541901950019ee5` should
    # be formatted as `1-4efaaf4d-1e8720b39541901950019ee5` when sending to
    # X-Ray. While X-Ray trace IDs include the original request timestamp in
    # Unix epoch time, this is not required or validated.
    rest_operation put_trace_segments, "PutTraceSegments", ::AWS::XRay::PutTraceSegmentsRequest, ::AWS::XRay::PutTraceSegmentsResponse, "POST", "/TraceSegments",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Initiates a trace retrieval process using the specified time range and
    # for the given trace IDs in the Transaction Search generated CloudWatch
    # log group. For more information, see [Transaction
    # Search](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Transaction-Search.html).
    #
    # API returns a `RetrievalToken`, which can be used with
    # `ListRetrievedTraces` or `GetRetrievedTracesGraph` to fetch results.
    # Retrievals will time out after 60 minutes. To execute long time
    # ranges, consider segmenting into multiple retrievals.
    #
    # If you are using [CloudWatch cross-account
    # observability](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Unified-Cross-Account.html),
    # you can use this operation in a monitoring account to retrieve data
    # from a linked source account, as long as both accounts have
    # transaction search enabled.
    #
    # For retrieving data from X-Ray directly as opposed to the
    # Transaction-Search Log group, see
    # [BatchGetTraces](https://docs.aws.amazon.com/xray/latest/api/API_BatchGetTraces.html).
    rest_operation start_trace_retrieval, "StartTraceRetrieval", ::AWS::XRay::StartTraceRetrievalRequest, ::AWS::XRay::StartTraceRetrievalResponse, "POST", "/StartTraceRetrieval",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ResourceNotFoundException, ThrottledException]

    # Applies tags to an existing Amazon Web Services X-Ray group or
    # sampling rule.
    rest_operation tag_resource, "TagResource", ::AWS::XRay::TagResourceRequest, ::AWS::XRay::TagResourceResponse, "POST", "/TagResource",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ResourceNotFoundException, ThrottledException, TooManyTagsException]

    # Removes tags from an Amazon Web Services X-Ray group or sampling rule.
    # You cannot edit or delete system tags (those with an `aws:` prefix).
    rest_operation untag_resource, "UntagResource", ::AWS::XRay::UntagResourceRequest, ::AWS::XRay::UntagResourceResponse, "POST", "/UntagResource",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ResourceNotFoundException, ThrottledException]

    # Updates a group resource.
    rest_operation update_group, "UpdateGroup", ::AWS::XRay::UpdateGroupRequest, ::AWS::XRay::UpdateGroupResponse, "POST", "/UpdateGroup",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Modifies an indexing rule’s configuration.
    #
    # Indexing rules are used for determining the sampling rate for spans
    # indexed from CloudWatch Logs. For more information, see [Transaction
    # Search](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Transaction-Search.html).
    rest_operation update_indexing_rule, "UpdateIndexingRule", ::AWS::XRay::UpdateIndexingRuleRequest, ::AWS::XRay::UpdateIndexingRuleResponse, "POST", "/UpdateIndexingRule",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ResourceNotFoundException, ThrottledException]

    # Modifies a sampling rule's configuration.
    rest_operation update_sampling_rule, "UpdateSamplingRule", ::AWS::XRay::UpdateSamplingRuleRequest, ::AWS::XRay::UpdateSamplingRuleResponse, "POST", "/UpdateSamplingRule",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    # Modifies the destination of data sent to `PutTraceSegments`. The
    # Transaction Search feature requires the CloudWatchLogs destination.
    # For more information, see [Transaction
    # Search](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Transaction-Search.html).
    rest_operation update_trace_segment_destination, "UpdateTraceSegmentDestination", ::AWS::XRay::UpdateTraceSegmentDestinationRequest, ::AWS::XRay::UpdateTraceSegmentDestinationResponse, "POST", "/UpdateTraceSegmentDestination",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidRequestException, ThrottledException]

    def batch_get_traces_pages(input : BatchGetTracesRequest) : ::Iterator(BatchGetTracesResponse)
      Paginators::BatchGetTraces.new(self, input)
    end

    define_kwargs_overload(:batch_get_traces_pages, BatchGetTracesRequest, ::Iterator(BatchGetTracesResponse))

    def batch_get_traces_each_item(input : BatchGetTracesRequest) : ::Iterator(Trace)
      batch_get_traces_pages(input).flat_map do |page|
        page.traces || ::Array(Trace?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:batch_get_traces_each_item, BatchGetTracesRequest, ::Iterator(Trace))

    def get_groups_pages(input : GetGroupsRequest) : ::Iterator(GetGroupsResponse)
      Paginators::GetGroups.new(self, input)
    end

    define_kwargs_overload(:get_groups_pages, GetGroupsRequest, ::Iterator(GetGroupsResponse))

    def get_groups_each_item(input : GetGroupsRequest) : ::Iterator(GroupSummary)
      get_groups_pages(input).flat_map do |page|
        page.groups || ::Array(GroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_groups_each_item, GetGroupsRequest, ::Iterator(GroupSummary))

    def get_insight_events_pages(input : GetInsightEventsRequest) : ::Iterator(GetInsightEventsResponse)
      Paginators::GetInsightEvents.new(self, input)
    end

    define_kwargs_overload(:get_insight_events_pages, GetInsightEventsRequest, ::Iterator(GetInsightEventsResponse))

    def get_insight_events_each_item(input : GetInsightEventsRequest) : ::Iterator(InsightEvent)
      get_insight_events_pages(input).flat_map do |page|
        page.insight_events || ::Array(InsightEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_insight_events_each_item, GetInsightEventsRequest, ::Iterator(InsightEvent))

    def get_insight_summaries_pages(input : GetInsightSummariesRequest) : ::Iterator(GetInsightSummariesResponse)
      Paginators::GetInsightSummaries.new(self, input)
    end

    define_kwargs_overload(:get_insight_summaries_pages, GetInsightSummariesRequest, ::Iterator(GetInsightSummariesResponse))

    def get_insight_summaries_each_item(input : GetInsightSummariesRequest) : ::Iterator(InsightSummary)
      get_insight_summaries_pages(input).flat_map do |page|
        page.insight_summaries || ::Array(InsightSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_insight_summaries_each_item, GetInsightSummariesRequest, ::Iterator(InsightSummary))

    def get_sampling_rules_pages(input : GetSamplingRulesRequest) : ::Iterator(GetSamplingRulesResponse)
      Paginators::GetSamplingRules.new(self, input)
    end

    define_kwargs_overload(:get_sampling_rules_pages, GetSamplingRulesRequest, ::Iterator(GetSamplingRulesResponse))

    def get_sampling_rules_each_item(input : GetSamplingRulesRequest) : ::Iterator(SamplingRuleRecord)
      get_sampling_rules_pages(input).flat_map do |page|
        page.sampling_rule_records || ::Array(SamplingRuleRecord?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_sampling_rules_each_item, GetSamplingRulesRequest, ::Iterator(SamplingRuleRecord))

    def get_sampling_statistic_summaries_pages(input : GetSamplingStatisticSummariesRequest) : ::Iterator(GetSamplingStatisticSummariesResponse)
      Paginators::GetSamplingStatisticSummaries.new(self, input)
    end

    define_kwargs_overload(:get_sampling_statistic_summaries_pages, GetSamplingStatisticSummariesRequest, ::Iterator(GetSamplingStatisticSummariesResponse))

    def get_sampling_statistic_summaries_each_item(input : GetSamplingStatisticSummariesRequest) : ::Iterator(SamplingStatisticSummary)
      get_sampling_statistic_summaries_pages(input).flat_map do |page|
        page.sampling_statistic_summaries || ::Array(SamplingStatisticSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_sampling_statistic_summaries_each_item, GetSamplingStatisticSummariesRequest, ::Iterator(SamplingStatisticSummary))

    def get_service_graph_pages(input : GetServiceGraphRequest) : ::Iterator(GetServiceGraphResponse)
      Paginators::GetServiceGraph.new(self, input)
    end

    define_kwargs_overload(:get_service_graph_pages, GetServiceGraphRequest, ::Iterator(GetServiceGraphResponse))

    def get_service_graph_each_item(input : GetServiceGraphRequest) : ::Iterator(Service)
      get_service_graph_pages(input).flat_map do |page|
        page.services || ::Array(Service?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_service_graph_each_item, GetServiceGraphRequest, ::Iterator(Service))

    def get_time_series_service_statistics_pages(input : GetTimeSeriesServiceStatisticsRequest) : ::Iterator(GetTimeSeriesServiceStatisticsResponse)
      Paginators::GetTimeSeriesServiceStatistics.new(self, input)
    end

    define_kwargs_overload(:get_time_series_service_statistics_pages, GetTimeSeriesServiceStatisticsRequest, ::Iterator(GetTimeSeriesServiceStatisticsResponse))

    def get_time_series_service_statistics_each_item(input : GetTimeSeriesServiceStatisticsRequest) : ::Iterator(TimeSeriesServiceStatistics)
      get_time_series_service_statistics_pages(input).flat_map do |page|
        page.time_series_service_statistics || ::Array(TimeSeriesServiceStatistics?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_time_series_service_statistics_each_item, GetTimeSeriesServiceStatisticsRequest, ::Iterator(TimeSeriesServiceStatistics))

    def get_trace_graph_pages(input : GetTraceGraphRequest) : ::Iterator(GetTraceGraphResponse)
      Paginators::GetTraceGraph.new(self, input)
    end

    define_kwargs_overload(:get_trace_graph_pages, GetTraceGraphRequest, ::Iterator(GetTraceGraphResponse))

    def get_trace_graph_each_item(input : GetTraceGraphRequest) : ::Iterator(Service)
      get_trace_graph_pages(input).flat_map do |page|
        page.services || ::Array(Service?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_trace_graph_each_item, GetTraceGraphRequest, ::Iterator(Service))

    def get_trace_summaries_pages(input : GetTraceSummariesRequest) : ::Iterator(GetTraceSummariesResponse)
      Paginators::GetTraceSummaries.new(self, input)
    end

    define_kwargs_overload(:get_trace_summaries_pages, GetTraceSummariesRequest, ::Iterator(GetTraceSummariesResponse))

    def get_trace_summaries_each_item(input : GetTraceSummariesRequest) : ::Iterator(TraceSummary)
      get_trace_summaries_pages(input).flat_map do |page|
        page.trace_summaries || ::Array(TraceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_trace_summaries_each_item, GetTraceSummariesRequest, ::Iterator(TraceSummary))

    def list_resource_policies_pages(input : ListResourcePoliciesRequest) : ::Iterator(ListResourcePoliciesResponse)
      Paginators::ListResourcePolicies.new(self, input)
    end

    define_kwargs_overload(:list_resource_policies_pages, ListResourcePoliciesRequest, ::Iterator(ListResourcePoliciesResponse))

    def list_resource_policies_each_item(input : ListResourcePoliciesRequest) : ::Iterator(ResourcePolicy)
      list_resource_policies_pages(input).flat_map do |page|
        page.resource_policies || ::Array(ResourcePolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_policies_each_item, ListResourcePoliciesRequest, ::Iterator(ResourcePolicy))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))
    OPERATIONS = {
      {name: :batch_get_traces, input: BatchGetTracesRequest, output: BatchGetTracesResponse, kind: :request},
      {name: :cancel_trace_retrieval, input: CancelTraceRetrievalRequest, output: CancelTraceRetrievalResponse, kind: :request},
      {name: :create_group, input: CreateGroupRequest, output: CreateGroupResponse, kind: :request},
      {name: :create_sampling_rule, input: CreateSamplingRuleRequest, output: CreateSamplingRuleResponse, kind: :request},
      {name: :delete_group, input: DeleteGroupRequest, output: DeleteGroupResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_sampling_rule, input: DeleteSamplingRuleRequest, output: DeleteSamplingRuleResponse, kind: :request},
      {name: :get_encryption_config, input: GetEncryptionConfigRequest, output: GetEncryptionConfigResponse, kind: :request},
      {name: :get_group, input: GetGroupRequest, output: GetGroupResponse, kind: :request},
      {name: :get_groups, input: GetGroupsRequest, output: GetGroupsResponse, kind: :request},
      {name: :get_indexing_rules, input: GetIndexingRulesRequest, output: GetIndexingRulesResponse, kind: :request},
      {name: :get_insight, input: GetInsightRequest, output: GetInsightResponse, kind: :request},
      {name: :get_insight_events, input: GetInsightEventsRequest, output: GetInsightEventsResponse, kind: :request},
      {name: :get_insight_impact_graph, input: GetInsightImpactGraphRequest, output: GetInsightImpactGraphResponse, kind: :request},
      {name: :get_insight_summaries, input: GetInsightSummariesRequest, output: GetInsightSummariesResponse, kind: :request},
      {name: :get_retrieved_traces_graph, input: GetRetrievedTracesGraphRequest, output: GetRetrievedTracesGraphResponse, kind: :request},
      {name: :get_sampling_rules, input: GetSamplingRulesRequest, output: GetSamplingRulesResponse, kind: :request},
      {name: :get_sampling_statistic_summaries, input: GetSamplingStatisticSummariesRequest, output: GetSamplingStatisticSummariesResponse, kind: :request},
      {name: :get_sampling_targets, input: GetSamplingTargetsRequest, output: GetSamplingTargetsResponse, kind: :request},
      {name: :get_service_graph, input: GetServiceGraphRequest, output: GetServiceGraphResponse, kind: :request},
      {name: :get_time_series_service_statistics, input: GetTimeSeriesServiceStatisticsRequest, output: GetTimeSeriesServiceStatisticsResponse, kind: :request},
      {name: :get_trace_graph, input: GetTraceGraphRequest, output: GetTraceGraphResponse, kind: :request},
      {name: :get_trace_segment_destination, input: GetTraceSegmentDestinationRequest, output: GetTraceSegmentDestinationResponse, kind: :request},
      {name: :get_trace_summaries, input: GetTraceSummariesRequest, output: GetTraceSummariesResponse, kind: :request},
      {name: :list_resource_policies, input: ListResourcePoliciesRequest, output: ListResourcePoliciesResponse, kind: :request},
      {name: :list_retrieved_traces, input: ListRetrievedTracesRequest, output: ListRetrievedTracesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_encryption_config, input: PutEncryptionConfigRequest, output: PutEncryptionConfigResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :put_telemetry_records, input: PutTelemetryRecordsRequest, output: PutTelemetryRecordsResponse, kind: :request},
      {name: :put_trace_segments, input: PutTraceSegmentsRequest, output: PutTraceSegmentsResponse, kind: :request},
      {name: :start_trace_retrieval, input: StartTraceRetrievalRequest, output: StartTraceRetrievalResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_group, input: UpdateGroupRequest, output: UpdateGroupResponse, kind: :request},
      {name: :update_indexing_rule, input: UpdateIndexingRuleRequest, output: UpdateIndexingRuleResponse, kind: :request},
      {name: :update_sampling_rule, input: UpdateSamplingRuleRequest, output: UpdateSamplingRuleResponse, kind: :request},
      {name: :update_trace_segment_destination, input: UpdateTraceSegmentDestinationRequest, output: UpdateTraceSegmentDestinationResponse, kind: :request},
    }
  end
end
