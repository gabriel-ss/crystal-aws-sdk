require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::NetworkFlowMonitor
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "networkflowmonitor", sdk_id: "NetworkFlowMonitor")
    end

    private RETRYABLE_ERRORS_GETMONITORSCOPESUGGESTIONS                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMONITORSCOPESUGGESTIONS                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMONITOR                                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMONITOR                                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMONITOR                                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEMONITOR                                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEMONITOR                                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEMONITOR                                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMONITOR                                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEMONITOR                                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMONITORS                                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMONITORS                                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUERYRESULTSMONITORTOPCONTRIBUTORS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUERYRESULTSMONITORTOPCONTRIBUTORS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUERYSTATUSMONITORTOPCONTRIBUTORS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUERYSTATUSMONITORTOPCONTRIBUTORS               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTQUERYMONITORTOPCONTRIBUTORS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTQUERYMONITORTOPCONTRIBUTORS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPQUERYMONITORTOPCONTRIBUTORS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPQUERYMONITORTOPCONTRIBUTORS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPERFORMANCEMONITOR                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPERFORMANCEMONITOR                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPERFORMANCEMONITOR                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPERFORMANCEMONITOR                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPERFORMANCEMONITOR                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPERFORMANCEMONITOR                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPERFORMANCEMONITOR                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPERFORMANCEMONITOR                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPERFORMANCEMONITORS                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPERFORMANCEMONITORS                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUERYRESULTSPERFORMANCEMONITOR                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUERYRESULTSPERFORMANCEMONITOR                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUERYSTATUSPERFORMANCEMONITOR                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUERYSTATUSPERFORMANCEMONITOR                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTQUERYPERFORMANCEMONITOR                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTQUERYPERFORMANCEMONITOR                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPQUERYPERFORMANCEMONITOR                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPQUERYPERFORMANCEMONITOR                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESCOPE                                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESCOPE                                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSCOPE                                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSCOPE                                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESCOPE                                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESCOPE                                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESCOPE                                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESCOPE                                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSCOPES                                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSCOPES                                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUERYRESULTSWORKLOADINSIGHTSTOPCONTRIBUTORS      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUERYRESULTSWORKLOADINSIGHTSTOPCONTRIBUTORS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUERYRESULTSWORKLOADINSIGHTSTOPCONTRIBUTORSDATA  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUERYRESULTSWORKLOADINSIGHTSTOPCONTRIBUTORSDATA = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUERYSTATUSWORKLOADINSIGHTSTOPCONTRIBUTORS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUERYSTATUSWORKLOADINSIGHTSTOPCONTRIBUTORS      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUERYSTATUSWORKLOADINSIGHTSTOPCONTRIBUTORSDATA   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUERYSTATUSWORKLOADINSIGHTSTOPCONTRIBUTORSDATA  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTQUERYWORKLOADINSIGHTSTOPCONTRIBUTORS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTQUERYWORKLOADINSIGHTSTOPCONTRIBUTORS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTQUERYWORKLOADINSIGHTSTOPCONTRIBUTORSDATA       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTQUERYWORKLOADINSIGHTSTOPCONTRIBUTORSDATA      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPQUERYWORKLOADINSIGHTSTOPCONTRIBUTORS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPQUERYWORKLOADINSIGHTSTOPCONTRIBUTORS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPQUERYWORKLOADINSIGHTSTOPCONTRIBUTORSDATA        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPQUERYWORKLOADINSIGHTSTOPCONTRIBUTORSDATA       = ::Set(::String){"ThrottlingException"}
    # Returns the accounts that are sending traffic to, or receiving traffic
    # from, resources in a monitor, but that aren't included in the
    # monitoring scope for the monitor. By adding the suggested accounts to
    # your scope, you enable Network Flow Monitor to resolve the network
    # paths for that traffic.
    rest_operation get_monitor_scope_suggestions, "GetMonitorScopeSuggestions", ::AWS::NetworkFlowMonitor::GetMonitorScopeSuggestionsRequest, ::AWS::NetworkFlowMonitor::GetMonitorScopeSuggestionsResponse, "GET", "/monitor-scope-suggestions",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMONITORSCOPESUGGESTIONS, throttling_error_codes: THROTTLING_ERRORS_GETMONITORSCOPESUGGESTIONS}

    # Returns all the tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::NetworkFlowMonitor::ListTagsForResourceRequest, ::AWS::NetworkFlowMonitor::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds a tag to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::NetworkFlowMonitor::TagResourceRequest, ::AWS::NetworkFlowMonitor::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes a tag from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::NetworkFlowMonitor::UntagResourceRequest, ::AWS::NetworkFlowMonitor::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Gets information about a monitor in Network Flow Monitor based on a
    # monitor name. The information returned includes the Amazon Resource
    # Name (ARN), create time, modified time, resources included in the
    # monitor, and status information.
    rest_operation get_monitor, "GetMonitor", ::AWS::NetworkFlowMonitor::GetMonitorRequest, ::AWS::NetworkFlowMonitor::GetMonitorResponse, "GET", "/monitors/{monitorName}", path_shape: "GetMonitorInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMONITOR, throttling_error_codes: THROTTLING_ERRORS_GETMONITOR}

    # Update a monitor to add or remove local or remote resources.
    rest_operation update_monitor, "UpdateMonitor", ::AWS::NetworkFlowMonitor::UpdateMonitorRequest, ::AWS::NetworkFlowMonitor::UpdateMonitorResponse, "PATCH", "/monitors/{monitorName}", path_shape: "UpdateMonitorInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMONITOR, throttling_error_codes: THROTTLING_ERRORS_UPDATEMONITOR},
      idempotency_token: true

    # Deletes a monitor in Network Flow Monitor.
    rest_operation delete_monitor, "DeleteMonitor", ::AWS::NetworkFlowMonitor::DeleteMonitorRequest, ::AWS::NetworkFlowMonitor::DeleteMonitorResponse, "DELETE", "/monitors/{monitorName}", path_shape: "DeleteMonitorInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMONITOR, throttling_error_codes: THROTTLING_ERRORS_DELETEMONITOR}

    # Create a monitor for specific network flows between local and remote
    # resources, so that you can monitor network performance for one or
    # several of your workloads. For each monitor, Network Flow Monitor
    # publishes detailed end-to-end performance metrics and a network health
    # indicator (NHI) that informs you whether there were Amazon Web
    # Services network issues for one or more of the network flows tracked
    # by a monitor, during a time period that you choose.
    rest_operation create_monitor, "CreateMonitor", ::AWS::NetworkFlowMonitor::CreateMonitorRequest, ::AWS::NetworkFlowMonitor::CreateMonitorResponse, "POST", "/monitors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEMONITOR, throttling_error_codes: THROTTLING_ERRORS_CREATEMONITOR},
      idempotency_token: true

    # List all monitors in an account. Optionally, you can list only
    # monitors that have a specific status, by using the `STATUS` parameter.
    rest_operation list_monitors, "ListMonitors", ::AWS::NetworkFlowMonitor::ListMonitorsRequest, ::AWS::NetworkFlowMonitor::ListMonitorsResponse, "GET", "/monitors",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMONITORS, throttling_error_codes: THROTTLING_ERRORS_LISTMONITORS}

    # Return the data for a query with the Network Flow Monitor query
    # interface. You specify the query that you want to return results for
    # by providing a query ID and a monitor name. This query returns the top
    # contributors for a specific monitor.
    #
    # Create a query ID for this call by calling the corresponding API call
    # to start the query, `StartQueryMonitorTopContributors`. Use the scope
    # ID that was returned for your account by `CreateScope`.
    #
    # Top contributors in Network Flow Monitor are network flows with the
    # highest values for a specific metric type. Top contributors can be
    # across all workload insights, for a given scope, or for a specific
    # monitor. Use the applicable call for the top contributors that you
    # want to be returned.
    rest_operation get_query_results_monitor_top_contributors, "GetQueryResultsMonitorTopContributors", ::AWS::NetworkFlowMonitor::GetQueryResultsMonitorTopContributorsRequest, ::AWS::NetworkFlowMonitor::GetQueryResultsMonitorTopContributorsResponse, "GET", "/monitors/{monitorName}/topContributorsQueries/{queryId}/results", path_shape: "GetQueryResultsMonitorTopContributorsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUERYRESULTSMONITORTOPCONTRIBUTORS, throttling_error_codes: THROTTLING_ERRORS_GETQUERYRESULTSMONITORTOPCONTRIBUTORS}

    # Returns the current status of a query for the Network Flow Monitor
    # query interface, for a specified query ID and monitor. This call
    # returns the query status for the top contributors for a monitor.
    #
    # When you create a query, use this call to check the status of the
    # query to make sure that it has has `SUCCEEDED` before you review the
    # results. Use the same query ID that you used for the corresponding API
    # call to start (create) the query, `StartQueryMonitorTopContributors`.
    #
    # When you run a query, use this call to check the status of the query
    # to make sure that the query has `SUCCEEDED` before you review the
    # results.
    rest_operation get_query_status_monitor_top_contributors, "GetQueryStatusMonitorTopContributors", ::AWS::NetworkFlowMonitor::GetQueryStatusMonitorTopContributorsRequest, ::AWS::NetworkFlowMonitor::GetQueryStatusMonitorTopContributorsResponse, "GET", "/monitors/{monitorName}/topContributorsQueries/{queryId}/status", path_shape: "GetQueryStatusMonitorTopContributorsInput",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUERYSTATUSMONITORTOPCONTRIBUTORS, throttling_error_codes: THROTTLING_ERRORS_GETQUERYSTATUSMONITORTOPCONTRIBUTORS}

    # Create a query that you can use with the Network Flow Monitor query
    # interface to return the top contributors for a monitor. Specify the
    # monitor that you want to create the query for.
    #
    # The call returns a query ID that you can use with
    # [GetQueryResultsMonitorTopContributors](https://docs.aws.amazon.com/networkflowmonitor/2.0/APIReference/API_GetQueryResultsMonitorTopContributors.html)
    # to run the query and return the top contributors for a specific
    # monitor.
    #
    # Top contributors in Network Flow Monitor are network flows with the
    # highest values for a specific metric type. Top contributors can be
    # across all workload insights, for a given scope, or for a specific
    # monitor. Use the applicable APIs for the top contributors that you
    # want to be returned.
    rest_operation start_query_monitor_top_contributors, "StartQueryMonitorTopContributors", ::AWS::NetworkFlowMonitor::StartQueryMonitorTopContributorsRequest, ::AWS::NetworkFlowMonitor::StartQueryMonitorTopContributorsResponse, "POST", "/monitors/{monitorName}/topContributorsQueries", path_shape: "StartQueryMonitorTopContributorsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTQUERYMONITORTOPCONTRIBUTORS, throttling_error_codes: THROTTLING_ERRORS_STARTQUERYMONITORTOPCONTRIBUTORS}

    # Stop a top contributors query for a monitor. Specify the query that
    # you want to stop by providing a query ID and a monitor name.
    #
    # Top contributors in Network Flow Monitor are network flows with the
    # highest values for a specific metric type. Top contributors can be
    # across all workload insights, for a given scope, or for a specific
    # monitor. Use the applicable call for the top contributors that you
    # want to be returned.
    rest_operation stop_query_monitor_top_contributors, "StopQueryMonitorTopContributors", ::AWS::NetworkFlowMonitor::StopQueryMonitorTopContributorsRequest, ::AWS::NetworkFlowMonitor::StopQueryMonitorTopContributorsResponse, "DELETE", "/monitors/{monitorName}/topContributorsQueries/{queryId}", path_shape: "StopQueryMonitorTopContributorsInput",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPQUERYMONITORTOPCONTRIBUTORS, throttling_error_codes: THROTTLING_ERRORS_STOPQUERYMONITORTOPCONTRIBUTORS}

    # Returns information about a performance monitor, including the
    # resources that it monitors, its status, and the tags for the monitor.
    rest_operation get_performance_monitor, "GetPerformanceMonitor", ::AWS::NetworkFlowMonitor::GetPerformanceMonitorRequest, ::AWS::NetworkFlowMonitor::GetPerformanceMonitorResponse, "GET", "/performance-monitors/{monitorName}", path_shape: "GetPerformanceMonitorInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPERFORMANCEMONITOR, throttling_error_codes: THROTTLING_ERRORS_GETPERFORMANCEMONITOR}

    # Update a performance monitor, to add or remove the resources that the
    # monitor tracks network performance for.
    rest_operation update_performance_monitor, "UpdatePerformanceMonitor", ::AWS::NetworkFlowMonitor::UpdatePerformanceMonitorRequest, ::AWS::NetworkFlowMonitor::UpdatePerformanceMonitorResponse, "PATCH", "/performance-monitors/{monitorName}", path_shape: "UpdatePerformanceMonitorInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPERFORMANCEMONITOR, throttling_error_codes: THROTTLING_ERRORS_UPDATEPERFORMANCEMONITOR},
      idempotency_token: true

    # Delete a performance monitor. Network Flow Monitor stops tracking
    # network performance for the resources that the monitor included.
    rest_operation delete_performance_monitor, "DeletePerformanceMonitor", ::AWS::NetworkFlowMonitor::DeletePerformanceMonitorRequest, ::AWS::NetworkFlowMonitor::DeletePerformanceMonitorResponse, "DELETE", "/performance-monitors/{monitorName}", path_shape: "DeletePerformanceMonitorInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPERFORMANCEMONITOR, throttling_error_codes: THROTTLING_ERRORS_DELETEPERFORMANCEMONITOR}

    # Create a performance monitor to monitor the traffic of the Amazon
    # Virtual Private Clouds (VPCs) that you specify as targets, to
    # determine whether the Amazon Web Services network is causing issues
    # for your workloads. With a performance monitor, you can identify
    # network degradation across paths between Availability Zones and across
    # Amazon Web Services Regions.
    rest_operation create_performance_monitor, "CreatePerformanceMonitor", ::AWS::NetworkFlowMonitor::CreatePerformanceMonitorRequest, ::AWS::NetworkFlowMonitor::CreatePerformanceMonitorResponse, "POST", "/performance-monitors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPERFORMANCEMONITOR, throttling_error_codes: THROTTLING_ERRORS_CREATEPERFORMANCEMONITOR},
      idempotency_token: true

    # Returns a list of the performance monitors in an account. You can
    # optionally return only the monitors that have a specific status or
    # type.
    #
    # Results are paginated. Use the `nextToken` parameter to return
    # additional results.
    rest_operation list_performance_monitors, "ListPerformanceMonitors", ::AWS::NetworkFlowMonitor::ListPerformanceMonitorsRequest, ::AWS::NetworkFlowMonitor::ListPerformanceMonitorsResponse, "GET", "/performance-monitors",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPERFORMANCEMONITORS, throttling_error_codes: THROTTLING_ERRORS_LISTPERFORMANCEMONITORS}

    # Returns the results of a query for the Network Flow Monitor query
    # interface, for a specified query ID and performance monitor. This call
    # returns the top paths for a performance monitor.
    #
    # Create a query with
    # [StartQueryPerformanceMonitor](https://docs.aws.amazon.com/networkflowmonitor/2.0/APIReference/API_StartQueryPerformanceMonitor.html),
    # and then use the query ID with this call to return the results.
    rest_operation get_query_results_performance_monitor, "GetQueryResultsPerformanceMonitor", ::AWS::NetworkFlowMonitor::GetQueryResultsPerformanceMonitorRequest, ::AWS::NetworkFlowMonitor::GetQueryResultsPerformanceMonitorResponse, "GET", "/performance-monitors/{monitorName}/queries/{queryId}/results", path_shape: "GetQueryResultsPerformanceMonitorInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUERYRESULTSPERFORMANCEMONITOR, throttling_error_codes: THROTTLING_ERRORS_GETQUERYRESULTSPERFORMANCEMONITOR}

    # Returns the current status of a query for the Network Flow Monitor
    # query interface, for a specified query ID and performance monitor.
    # This call returns the query status for the top paths for a performance
    # monitor.
    #
    # When you run a query, use this call to check the status of the query
    # to make sure that the query has `SUCCEEDED` before you review the
    # results. Use the same query ID that you used for the corresponding API
    # call to start (create) the query, `StartQueryPerformanceMonitor`.
    rest_operation get_query_status_performance_monitor, "GetQueryStatusPerformanceMonitor", ::AWS::NetworkFlowMonitor::GetQueryStatusPerformanceMonitorRequest, ::AWS::NetworkFlowMonitor::GetQueryStatusPerformanceMonitorResponse, "GET", "/performance-monitors/{monitorName}/queries/{queryId}/status", path_shape: "GetQueryStatusPerformanceMonitorInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUERYSTATUSPERFORMANCEMONITOR, throttling_error_codes: THROTTLING_ERRORS_GETQUERYSTATUSPERFORMANCEMONITOR}

    # Create a query that you can use with the Network Flow Monitor query
    # interface to return the top paths for a performance monitor. Specify
    # the performance monitor that you want to create the query for.
    #
    # The call returns a query ID that you can use with
    # [GetQueryResultsPerformanceMonitor](https://docs.aws.amazon.com/networkflowmonitor/2.0/APIReference/API_GetQueryResultsPerformanceMonitor.html)
    # to return the results of the query.
    #
    # Top paths in Network Flow Monitor are the network paths used by the
    # traffic for the resources that a performance monitor tracks, ranked by
    # impact score and then by traffic volume. Each path includes the
    # traffic and round-trip time for the path, together with a breakdown of
    # the subnet pairs that the path includes.
    rest_operation start_query_performance_monitor, "StartQueryPerformanceMonitor", ::AWS::NetworkFlowMonitor::StartQueryPerformanceMonitorRequest, ::AWS::NetworkFlowMonitor::StartQueryPerformanceMonitorResponse, "POST", "/performance-monitors/{monitorName}/queries", path_shape: "StartQueryPerformanceMonitorInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTQUERYPERFORMANCEMONITOR, throttling_error_codes: THROTTLING_ERRORS_STARTQUERYPERFORMANCEMONITOR}

    # Stop a query for the Network Flow Monitor query interface, for a
    # specified query ID and performance monitor. Use the same query ID that
    # you used for the corresponding API call to start the query,
    # `StartQueryPerformanceMonitor`.
    rest_operation stop_query_performance_monitor, "StopQueryPerformanceMonitor", ::AWS::NetworkFlowMonitor::StopQueryPerformanceMonitorRequest, ::AWS::NetworkFlowMonitor::StopQueryPerformanceMonitorResponse, "DELETE", "/performance-monitors/{monitorName}/queries/{queryId}", path_shape: "StopQueryPerformanceMonitorInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPQUERYPERFORMANCEMONITOR, throttling_error_codes: THROTTLING_ERRORS_STOPQUERYPERFORMANCEMONITOR}

    # In Network Flow Monitor, you specify a scope for the service to
    # generate metrics for. By using the scope, Network Flow Monitor can
    # generate a topology of all the resources to measure performance
    # metrics for. When you create a scope, you enable permissions for
    # Network Flow Monitor.
    #
    # A scope is a Region-account pair or multiple Region-account pairs.
    # Network Flow Monitor uses your scope to determine all the resources
    # (the topology) where Network Flow Monitor will gather network flow
    # performance metrics for you. To provide performance metrics, Network
    # Flow Monitor uses the data that is sent by the Network Flow Monitor
    # agents you install on the resources.
    #
    # To define the Region-account pairs for your scope, the Network Flow
    # Monitor API uses the following constucts, which allow for future
    # flexibility in defining scopes:
    #
    # - *Targets*, which are arrays of targetResources.
    # - *Target resources*, which are Region-targetIdentifier pairs.
    # - *Target identifiers*, made up of a targetID (currently always an
    #   account ID) and a targetType (currently always an account).
    rest_operation create_scope, "CreateScope", ::AWS::NetworkFlowMonitor::CreateScopeRequest, ::AWS::NetworkFlowMonitor::CreateScopeResponse, "POST", "/scopes",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESCOPE, throttling_error_codes: THROTTLING_ERRORS_CREATESCOPE},
      idempotency_token: true

    # Gets information about a scope, including the name, status, tags, and
    # target details. The scope in Network Flow Monitor is an account.
    rest_operation get_scope, "GetScope", ::AWS::NetworkFlowMonitor::GetScopeRequest, ::AWS::NetworkFlowMonitor::GetScopeResponse, "GET", "/scopes/{scopeId}", path_shape: "GetScopeInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSCOPE, throttling_error_codes: THROTTLING_ERRORS_GETSCOPE}

    # Update a scope to add or remove resources that you want to be
    # available for Network Flow Monitor to generate metrics for, when you
    # have active agents on those resources sending metrics reports to the
    # Network Flow Monitor backend.
    rest_operation update_scope, "UpdateScope", ::AWS::NetworkFlowMonitor::UpdateScopeRequest, ::AWS::NetworkFlowMonitor::UpdateScopeResponse, "PATCH", "/scopes/{scopeId}", path_shape: "UpdateScopeInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESCOPE, throttling_error_codes: THROTTLING_ERRORS_UPDATESCOPE}

    # Deletes a scope that has been defined.
    rest_operation delete_scope, "DeleteScope", ::AWS::NetworkFlowMonitor::DeleteScopeRequest, ::AWS::NetworkFlowMonitor::DeleteScopeResponse, "DELETE", "/scopes/{scopeId}", path_shape: "DeleteScopeInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESCOPE, throttling_error_codes: THROTTLING_ERRORS_DELETESCOPE}

    # List all the scopes for an account.
    rest_operation list_scopes, "ListScopes", ::AWS::NetworkFlowMonitor::ListScopesRequest, ::AWS::NetworkFlowMonitor::ListScopesResponse, "GET", "/scopes",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSCOPES, throttling_error_codes: THROTTLING_ERRORS_LISTSCOPES}

    # Return the data for a query with the Network Flow Monitor query
    # interface. You specify the query that you want to return results for
    # by providing a query ID and a monitor name.
    #
    # This query returns the top contributors for a scope for workload
    # insights. Workload insights provide a high level view of network flow
    # performance data collected by agents. To return the data for the top
    # contributors, see
    # `GetQueryResultsWorkloadInsightsTopContributorsData`.
    #
    # Create a query ID for this call by calling the corresponding API call
    # to start the query, `StartQueryWorkloadInsightsTopContributors`. Use
    # the scope ID that was returned for your account by `CreateScope`.
    #
    # Top contributors in Network Flow Monitor are network flows with the
    # highest values for a specific metric type. Top contributors can be
    # across all workload insights, for a given scope, or for a specific
    # monitor. Use the applicable call for the top contributors that you
    # want to be returned.
    rest_operation get_query_results_workload_insights_top_contributors, "GetQueryResultsWorkloadInsightsTopContributors", ::AWS::NetworkFlowMonitor::GetQueryResultsWorkloadInsightsTopContributorsRequest, ::AWS::NetworkFlowMonitor::GetQueryResultsWorkloadInsightsTopContributorsResponse, "GET", "/workloadInsights/{scopeId}/topContributorsQueries/{queryId}/results", path_shape: "GetQueryResultsWorkloadInsightsTopContributorsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUERYRESULTSWORKLOADINSIGHTSTOPCONTRIBUTORS, throttling_error_codes: THROTTLING_ERRORS_GETQUERYRESULTSWORKLOADINSIGHTSTOPCONTRIBUTORS}

    # Return the data for a query with the Network Flow Monitor query
    # interface. Specify the query that you want to return results for by
    # providing a query ID and a scope ID.
    #
    # This query returns the data for top contributors for workload insights
    # for a specific scope. Workload insights provide a high level view of
    # network flow performance data collected by agents for a scope. To
    # return just the top contributors, see
    # `GetQueryResultsWorkloadInsightsTopContributors`.
    #
    # Create a query ID for this call by calling the corresponding API call
    # to start the query, `StartQueryWorkloadInsightsTopContributorsData`.
    # Use the scope ID that was returned for your account by `CreateScope`.
    #
    # Top contributors in Network Flow Monitor are network flows with the
    # highest values for a specific metric type. Top contributors can be
    # across all workload insights, for a given scope, or for a specific
    # monitor. Use the applicable call for the top contributors that you
    # want to be returned.
    #
    # The top contributor network flows overall are for a specific metric
    # type, for example, the number of retransmissions.
    rest_operation get_query_results_workload_insights_top_contributors_data, "GetQueryResultsWorkloadInsightsTopContributorsData", ::AWS::NetworkFlowMonitor::GetQueryResultsWorkloadInsightsTopContributorsDataRequest, ::AWS::NetworkFlowMonitor::GetQueryResultsWorkloadInsightsTopContributorsDataResponse, "GET", "/workloadInsights/{scopeId}/topContributorsDataQueries/{queryId}/results", path_shape: "GetQueryResultsWorkloadInsightsTopContributorsDataInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUERYRESULTSWORKLOADINSIGHTSTOPCONTRIBUTORSDATA, throttling_error_codes: THROTTLING_ERRORS_GETQUERYRESULTSWORKLOADINSIGHTSTOPCONTRIBUTORSDATA}

    # Return the data for a query with the Network Flow Monitor query
    # interface. Specify the query that you want to return results for by
    # providing a query ID and a monitor name. This query returns the top
    # contributors for workload insights.
    #
    # When you start a query, use this call to check the status of the query
    # to make sure that it has has `SUCCEEDED` before you review the
    # results. Use the same query ID that you used for the corresponding API
    # call to start the query, `StartQueryWorkloadInsightsTopContributors`.
    #
    # Top contributors in Network Flow Monitor are network flows with the
    # highest values for a specific metric type. Top contributors can be
    # across all workload insights, for a given scope, or for a specific
    # monitor. Use the applicable call for the top contributors that you
    # want to be returned.
    rest_operation get_query_status_workload_insights_top_contributors, "GetQueryStatusWorkloadInsightsTopContributors", ::AWS::NetworkFlowMonitor::GetQueryStatusWorkloadInsightsTopContributorsRequest, ::AWS::NetworkFlowMonitor::GetQueryStatusWorkloadInsightsTopContributorsResponse, "GET", "/workloadInsights/{scopeId}/topContributorsQueries/{queryId}/status", path_shape: "GetQueryStatusWorkloadInsightsTopContributorsInput",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUERYSTATUSWORKLOADINSIGHTSTOPCONTRIBUTORS, throttling_error_codes: THROTTLING_ERRORS_GETQUERYSTATUSWORKLOADINSIGHTSTOPCONTRIBUTORS}

    # Returns the current status of a query for the Network Flow Monitor
    # query interface, for a specified query ID and monitor. This call
    # returns the query status for the top contributors data for workload
    # insights.
    #
    # When you start a query, use this call to check the status of the query
    # to make sure that it has has `SUCCEEDED` before you review the
    # results. Use the same query ID that you used for the corresponding API
    # call to start the query,
    # `StartQueryWorkloadInsightsTopContributorsData`.
    #
    # Top contributors in Network Flow Monitor are network flows with the
    # highest values for a specific metric type. Top contributors can be
    # across all workload insights, for a given scope, or for a specific
    # monitor. Use the applicable call for the top contributors that you
    # want to be returned.
    #
    # The top contributor network flows overall are for a specific metric
    # type, for example, the number of retransmissions.
    rest_operation get_query_status_workload_insights_top_contributors_data, "GetQueryStatusWorkloadInsightsTopContributorsData", ::AWS::NetworkFlowMonitor::GetQueryStatusWorkloadInsightsTopContributorsDataRequest, ::AWS::NetworkFlowMonitor::GetQueryStatusWorkloadInsightsTopContributorsDataResponse, "GET", "/workloadInsights/{scopeId}/topContributorsDataQueries/{queryId}/status", path_shape: "GetQueryStatusWorkloadInsightsTopContributorsDataInput",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUERYSTATUSWORKLOADINSIGHTSTOPCONTRIBUTORSDATA, throttling_error_codes: THROTTLING_ERRORS_GETQUERYSTATUSWORKLOADINSIGHTSTOPCONTRIBUTORSDATA}

    # Create a query with the Network Flow Monitor query interface that you
    # can run to return workload insights top contributors. Specify the
    # scope that you want to create a query for.
    #
    # The call returns a query ID that you can use with
    # [GetQueryResultsWorkloadInsightsTopContributors](https://docs.aws.amazon.com/networkflowmonitor/2.0/APIReference/API_GetQueryResultsWorkloadInsightsTopContributors.html)
    # to run the query and return the top contributors for the workload
    # insights for a scope.
    #
    # Top contributors in Network Flow Monitor are network flows with the
    # highest values for a specific metric type. Top contributors can be
    # across all workload insights, for a given scope, or for a specific
    # monitor. Use the applicable APIs for the top contributors that you
    # want to be returned.
    rest_operation start_query_workload_insights_top_contributors, "StartQueryWorkloadInsightsTopContributors", ::AWS::NetworkFlowMonitor::StartQueryWorkloadInsightsTopContributorsRequest, ::AWS::NetworkFlowMonitor::StartQueryWorkloadInsightsTopContributorsResponse, "POST", "/workloadInsights/{scopeId}/topContributorsQueries", path_shape: "StartQueryWorkloadInsightsTopContributorsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTQUERYWORKLOADINSIGHTSTOPCONTRIBUTORS, throttling_error_codes: THROTTLING_ERRORS_STARTQUERYWORKLOADINSIGHTSTOPCONTRIBUTORS}

    # Create a query with the Network Flow Monitor query interface that you
    # can run to return data for workload insights top contributors. Specify
    # the scope that you want to create a query for.
    #
    # The call returns a query ID that you can use with
    # [GetQueryResultsWorkloadInsightsTopContributorsData](https://docs.aws.amazon.com/networkflowmonitor/2.0/APIReference/API_GetQueryResultsWorkloadInsightsTopContributorsData.html)
    # to run the query and return the data for the top contributors for the
    # workload insights for a scope.
    #
    # Top contributors in Network Flow Monitor are network flows with the
    # highest values for a specific metric type. Top contributors can be
    # across all workload insights, for a given scope, or for a specific
    # monitor. Use the applicable call for the top contributors that you
    # want to be returned.
    rest_operation start_query_workload_insights_top_contributors_data, "StartQueryWorkloadInsightsTopContributorsData", ::AWS::NetworkFlowMonitor::StartQueryWorkloadInsightsTopContributorsDataRequest, ::AWS::NetworkFlowMonitor::StartQueryWorkloadInsightsTopContributorsDataResponse, "POST", "/workloadInsights/{scopeId}/topContributorsDataQueries", path_shape: "StartQueryWorkloadInsightsTopContributorsDataInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTQUERYWORKLOADINSIGHTSTOPCONTRIBUTORSDATA, throttling_error_codes: THROTTLING_ERRORS_STARTQUERYWORKLOADINSIGHTSTOPCONTRIBUTORSDATA}

    # Stop a top contributors query for workload insights. Specify the query
    # that you want to stop by providing a query ID and a scope ID.
    #
    # Top contributors in Network Flow Monitor are network flows with the
    # highest values for a specific metric type. Top contributors can be
    # across all workload insights, for a given scope, or for a specific
    # monitor. Use the applicable call for the top contributors that you
    # want to be returned.
    rest_operation stop_query_workload_insights_top_contributors, "StopQueryWorkloadInsightsTopContributors", ::AWS::NetworkFlowMonitor::StopQueryWorkloadInsightsTopContributorsRequest, ::AWS::NetworkFlowMonitor::StopQueryWorkloadInsightsTopContributorsResponse, "DELETE", "/workloadInsights/{scopeId}/topContributorsQueries/{queryId}", path_shape: "StopQueryWorkloadInsightsTopContributorsInput",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPQUERYWORKLOADINSIGHTSTOPCONTRIBUTORS, throttling_error_codes: THROTTLING_ERRORS_STOPQUERYWORKLOADINSIGHTSTOPCONTRIBUTORS}

    # Stop a top contributors data query for workload insights. Specify the
    # query that you want to stop by providing a query ID and a scope ID.
    #
    # Top contributors in Network Flow Monitor are network flows with the
    # highest values for a specific metric type. Top contributors can be
    # across all workload insights, for a given scope, or for a specific
    # monitor. Use the applicable call for the top contributors that you
    # want to be returned.
    rest_operation stop_query_workload_insights_top_contributors_data, "StopQueryWorkloadInsightsTopContributorsData", ::AWS::NetworkFlowMonitor::StopQueryWorkloadInsightsTopContributorsDataRequest, ::AWS::NetworkFlowMonitor::StopQueryWorkloadInsightsTopContributorsDataResponse, "DELETE", "/workloadInsights/{scopeId}/topContributorsDataQueries/{queryId}", path_shape: "StopQueryWorkloadInsightsTopContributorsDataInput",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPQUERYWORKLOADINSIGHTSTOPCONTRIBUTORSDATA, throttling_error_codes: THROTTLING_ERRORS_STOPQUERYWORKLOADINSIGHTSTOPCONTRIBUTORSDATA}

    def get_monitor_scope_suggestions_pages(input : GetMonitorScopeSuggestionsRequest) : ::Iterator(GetMonitorScopeSuggestionsResponse)
      Paginators::GetMonitorScopeSuggestions.new(self, input)
    end

    define_kwargs_overload(:get_monitor_scope_suggestions_pages, GetMonitorScopeSuggestionsRequest, ::Iterator(GetMonitorScopeSuggestionsResponse))

    def get_monitor_scope_suggestions_each_item(input : GetMonitorScopeSuggestionsRequest) : ::Iterator(AccountToAdd)
      get_monitor_scope_suggestions_pages(input).flat_map do |page|
        page.accounts_to_add || ::Array(AccountToAdd?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_monitor_scope_suggestions_each_item, GetMonitorScopeSuggestionsRequest, ::Iterator(AccountToAdd))

    def list_monitors_pages(input : ListMonitorsRequest) : ::Iterator(ListMonitorsResponse)
      Paginators::ListMonitors.new(self, input)
    end

    define_kwargs_overload(:list_monitors_pages, ListMonitorsRequest, ::Iterator(ListMonitorsResponse))

    def list_monitors_each_item(input : ListMonitorsRequest) : ::Iterator(MonitorSummary)
      list_monitors_pages(input).flat_map do |page|
        page.monitors || ::Array(MonitorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_monitors_each_item, ListMonitorsRequest, ::Iterator(MonitorSummary))

    def get_query_results_monitor_top_contributors_pages(input : GetQueryResultsMonitorTopContributorsRequest) : ::Iterator(GetQueryResultsMonitorTopContributorsResponse)
      Paginators::GetQueryResultsMonitorTopContributors.new(self, input)
    end

    define_kwargs_overload(:get_query_results_monitor_top_contributors_pages, GetQueryResultsMonitorTopContributorsRequest, ::Iterator(GetQueryResultsMonitorTopContributorsResponse))

    def get_query_results_monitor_top_contributors_each_item(input : GetQueryResultsMonitorTopContributorsRequest) : ::Iterator(MonitorTopContributorsRow)
      get_query_results_monitor_top_contributors_pages(input).flat_map do |page|
        page.top_contributors || ::Array(MonitorTopContributorsRow?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_query_results_monitor_top_contributors_each_item, GetQueryResultsMonitorTopContributorsRequest, ::Iterator(MonitorTopContributorsRow))

    def list_performance_monitors_pages(input : ListPerformanceMonitorsRequest) : ::Iterator(ListPerformanceMonitorsResponse)
      Paginators::ListPerformanceMonitors.new(self, input)
    end

    define_kwargs_overload(:list_performance_monitors_pages, ListPerformanceMonitorsRequest, ::Iterator(ListPerformanceMonitorsResponse))

    def list_performance_monitors_each_item(input : ListPerformanceMonitorsRequest) : ::Iterator(PerformanceMonitorSummary)
      list_performance_monitors_pages(input).flat_map do |page|
        page.monitors || ::Array(PerformanceMonitorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_performance_monitors_each_item, ListPerformanceMonitorsRequest, ::Iterator(PerformanceMonitorSummary))

    def get_query_results_performance_monitor_pages(input : GetQueryResultsPerformanceMonitorRequest) : ::Iterator(GetQueryResultsPerformanceMonitorResponse)
      Paginators::GetQueryResultsPerformanceMonitor.new(self, input)
    end

    define_kwargs_overload(:get_query_results_performance_monitor_pages, GetQueryResultsPerformanceMonitorRequest, ::Iterator(GetQueryResultsPerformanceMonitorResponse))

    def get_query_results_performance_monitor_each_item(input : GetQueryResultsPerformanceMonitorRequest) : ::Iterator(::Array(::String?))
      get_query_results_performance_monitor_pages(input).flat_map do |page|
        page.data || ::Array(::Array(::String?)?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_query_results_performance_monitor_each_item, GetQueryResultsPerformanceMonitorRequest, ::Iterator(::Array(::String?)))

    def list_scopes_pages(input : ListScopesRequest) : ::Iterator(ListScopesResponse)
      Paginators::ListScopes.new(self, input)
    end

    define_kwargs_overload(:list_scopes_pages, ListScopesRequest, ::Iterator(ListScopesResponse))

    def list_scopes_each_item(input : ListScopesRequest) : ::Iterator(ScopeSummary)
      list_scopes_pages(input).flat_map do |page|
        page.scopes || ::Array(ScopeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scopes_each_item, ListScopesRequest, ::Iterator(ScopeSummary))

    def get_query_results_workload_insights_top_contributors_pages(input : GetQueryResultsWorkloadInsightsTopContributorsRequest) : ::Iterator(GetQueryResultsWorkloadInsightsTopContributorsResponse)
      Paginators::GetQueryResultsWorkloadInsightsTopContributors.new(self, input)
    end

    define_kwargs_overload(:get_query_results_workload_insights_top_contributors_pages, GetQueryResultsWorkloadInsightsTopContributorsRequest, ::Iterator(GetQueryResultsWorkloadInsightsTopContributorsResponse))

    def get_query_results_workload_insights_top_contributors_each_item(input : GetQueryResultsWorkloadInsightsTopContributorsRequest) : ::Iterator(WorkloadInsightsTopContributorsRow)
      get_query_results_workload_insights_top_contributors_pages(input).flat_map do |page|
        page.top_contributors || ::Array(WorkloadInsightsTopContributorsRow?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_query_results_workload_insights_top_contributors_each_item, GetQueryResultsWorkloadInsightsTopContributorsRequest, ::Iterator(WorkloadInsightsTopContributorsRow))

    def get_query_results_workload_insights_top_contributors_data_pages(input : GetQueryResultsWorkloadInsightsTopContributorsDataRequest) : ::Iterator(GetQueryResultsWorkloadInsightsTopContributorsDataResponse)
      Paginators::GetQueryResultsWorkloadInsightsTopContributorsData.new(self, input)
    end

    define_kwargs_overload(:get_query_results_workload_insights_top_contributors_data_pages, GetQueryResultsWorkloadInsightsTopContributorsDataRequest, ::Iterator(GetQueryResultsWorkloadInsightsTopContributorsDataResponse))

    def get_query_results_workload_insights_top_contributors_data_each_item(input : GetQueryResultsWorkloadInsightsTopContributorsDataRequest) : ::Iterator(WorkloadInsightsTopContributorsDataPoint)
      get_query_results_workload_insights_top_contributors_data_pages(input).flat_map do |page|
        page.datapoints || ::Array(WorkloadInsightsTopContributorsDataPoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_query_results_workload_insights_top_contributors_data_each_item, GetQueryResultsWorkloadInsightsTopContributorsDataRequest, ::Iterator(WorkloadInsightsTopContributorsDataPoint))
    OPERATIONS = {
      {name: :get_monitor_scope_suggestions, input: GetMonitorScopeSuggestionsRequest, output: GetMonitorScopeSuggestionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :get_monitor, input: GetMonitorRequest, output: GetMonitorResponse, kind: :request},
      {name: :update_monitor, input: UpdateMonitorRequest, output: UpdateMonitorResponse, kind: :request},
      {name: :delete_monitor, input: DeleteMonitorRequest, output: DeleteMonitorResponse, kind: :request},
      {name: :create_monitor, input: CreateMonitorRequest, output: CreateMonitorResponse, kind: :request},
      {name: :list_monitors, input: ListMonitorsRequest, output: ListMonitorsResponse, kind: :request},
      {name: :get_query_results_monitor_top_contributors, input: GetQueryResultsMonitorTopContributorsRequest, output: GetQueryResultsMonitorTopContributorsResponse, kind: :request},
      {name: :get_query_status_monitor_top_contributors, input: GetQueryStatusMonitorTopContributorsRequest, output: GetQueryStatusMonitorTopContributorsResponse, kind: :request},
      {name: :start_query_monitor_top_contributors, input: StartQueryMonitorTopContributorsRequest, output: StartQueryMonitorTopContributorsResponse, kind: :request},
      {name: :stop_query_monitor_top_contributors, input: StopQueryMonitorTopContributorsRequest, output: StopQueryMonitorTopContributorsResponse, kind: :request},
      {name: :get_performance_monitor, input: GetPerformanceMonitorRequest, output: GetPerformanceMonitorResponse, kind: :request},
      {name: :update_performance_monitor, input: UpdatePerformanceMonitorRequest, output: UpdatePerformanceMonitorResponse, kind: :request},
      {name: :delete_performance_monitor, input: DeletePerformanceMonitorRequest, output: DeletePerformanceMonitorResponse, kind: :request},
      {name: :create_performance_monitor, input: CreatePerformanceMonitorRequest, output: CreatePerformanceMonitorResponse, kind: :request},
      {name: :list_performance_monitors, input: ListPerformanceMonitorsRequest, output: ListPerformanceMonitorsResponse, kind: :request},
      {name: :get_query_results_performance_monitor, input: GetQueryResultsPerformanceMonitorRequest, output: GetQueryResultsPerformanceMonitorResponse, kind: :request},
      {name: :get_query_status_performance_monitor, input: GetQueryStatusPerformanceMonitorRequest, output: GetQueryStatusPerformanceMonitorResponse, kind: :request},
      {name: :start_query_performance_monitor, input: StartQueryPerformanceMonitorRequest, output: StartQueryPerformanceMonitorResponse, kind: :request},
      {name: :stop_query_performance_monitor, input: StopQueryPerformanceMonitorRequest, output: StopQueryPerformanceMonitorResponse, kind: :request},
      {name: :create_scope, input: CreateScopeRequest, output: CreateScopeResponse, kind: :request},
      {name: :get_scope, input: GetScopeRequest, output: GetScopeResponse, kind: :request},
      {name: :update_scope, input: UpdateScopeRequest, output: UpdateScopeResponse, kind: :request},
      {name: :delete_scope, input: DeleteScopeRequest, output: DeleteScopeResponse, kind: :request},
      {name: :list_scopes, input: ListScopesRequest, output: ListScopesResponse, kind: :request},
      {name: :get_query_results_workload_insights_top_contributors, input: GetQueryResultsWorkloadInsightsTopContributorsRequest, output: GetQueryResultsWorkloadInsightsTopContributorsResponse, kind: :request},
      {name: :get_query_results_workload_insights_top_contributors_data, input: GetQueryResultsWorkloadInsightsTopContributorsDataRequest, output: GetQueryResultsWorkloadInsightsTopContributorsDataResponse, kind: :request},
      {name: :get_query_status_workload_insights_top_contributors, input: GetQueryStatusWorkloadInsightsTopContributorsRequest, output: GetQueryStatusWorkloadInsightsTopContributorsResponse, kind: :request},
      {name: :get_query_status_workload_insights_top_contributors_data, input: GetQueryStatusWorkloadInsightsTopContributorsDataRequest, output: GetQueryStatusWorkloadInsightsTopContributorsDataResponse, kind: :request},
      {name: :start_query_workload_insights_top_contributors, input: StartQueryWorkloadInsightsTopContributorsRequest, output: StartQueryWorkloadInsightsTopContributorsResponse, kind: :request},
      {name: :start_query_workload_insights_top_contributors_data, input: StartQueryWorkloadInsightsTopContributorsDataRequest, output: StartQueryWorkloadInsightsTopContributorsDataResponse, kind: :request},
      {name: :stop_query_workload_insights_top_contributors, input: StopQueryWorkloadInsightsTopContributorsRequest, output: StopQueryWorkloadInsightsTopContributorsResponse, kind: :request},
      {name: :stop_query_workload_insights_top_contributors_data, input: StopQueryWorkloadInsightsTopContributorsDataRequest, output: StopQueryWorkloadInsightsTopContributorsDataResponse, kind: :request},
    }
  end
end
