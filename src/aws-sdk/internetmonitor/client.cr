require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::InternetMonitor
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "internetmonitor", sdk_id: "InternetMonitor")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE  = ::Set(::String){"InternalServerErrorException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_TAGRESOURCE          = ::Set(::String){"InternalServerErrorException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_TAGRESOURCE         = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE        = ::Set(::String){"InternalServerErrorException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE       = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETINTERNETEVENT     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETINTERNETEVENT    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTINTERNETEVENTS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTINTERNETEVENTS  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMONITOR           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMONITOR          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMONITOR        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEMONITOR       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEMONITOR        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEMONITOR       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMONITOR        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEMONITOR       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMONITORS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMONITORS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUERYRESULTS      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUERYRESULTS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUERYSTATUS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUERYSTATUS      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTQUERY           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTQUERY          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPQUERY            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPQUERY           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETHEALTHEVENT       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETHEALTHEVENT      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTHEALTHEVENTS     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTHEALTHEVENTS    = ::Set(::String){"ThrottlingException"}
    # Lists the tags for a resource. Tags are supported only for monitors in
    # Amazon CloudWatch Internet Monitor.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::InternetMonitor::ListTagsForResourceRequest, ::AWS::InternetMonitor::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException, NotFoundException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds a tag to a resource. Tags are supported only for monitors in
    # Amazon CloudWatch Internet Monitor. You can add a maximum of 50 tags
    # in Internet Monitor.
    #
    # A minimum of one tag is required for this call. It returns an error if
    # you use the `TagResource` request with 0 tags.
    rest_operation tag_resource, "TagResource", ::AWS::InternetMonitor::TagResourceRequest, ::AWS::InternetMonitor::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException, NotFoundException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes a tag from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::InternetMonitor::UntagResourceRequest, ::AWS::InternetMonitor::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceInput",
      errors: [AccessDeniedException, BadRequestException, InternalServerErrorException, NotFoundException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Gets information that Amazon CloudWatch Internet Monitor has generated
    # about an internet event. Internet Monitor displays information about
    # 			recent global health events, called internet events, on a global
    # outages map that is available to all Amazon Web Services 			customers.
    #
    # The information returned here includes the impacted location, 			when
    # the event started and (if the event is over) ended, the type of event
    # (`PERFORMANCE` or `AVAILABILITY`), 			and the status (`ACTIVE` or
    # `RESOLVED`).
    rest_operation get_internet_event, "GetInternetEvent", ::AWS::InternetMonitor::GetInternetEventRequest, ::AWS::InternetMonitor::GetInternetEventResponse, "GET", "/v20210603/InternetEvents/{EventId}", path_shape: "GetInternetEventInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINTERNETEVENT, throttling_error_codes: THROTTLING_ERRORS_GETINTERNETEVENT}

    # Lists internet events that cause performance or availability issues
    # for client locations. Amazon CloudWatch Internet Monitor displays
    # information about 			recent global health events, called internet
    # events, on a global outages map that is available to all Amazon Web
    # Services 			customers.
    #
    # You can constrain the list of internet events returned by providing a
    # start time and end time to define a total 			time frame for events you
    # want to list. Both start time and end time specify the time when an
    # event started. End time 			is optional. If you don't include it, the
    # default end time is the current time.
    #
    # You can also limit the events returned to a specific status
    # 			(`ACTIVE` or `RESOLVED`) or type (`PERFORMANCE` or `AVAILABILITY`).
    rest_operation list_internet_events, "ListInternetEvents", ::AWS::InternetMonitor::ListInternetEventsRequest, ::AWS::InternetMonitor::ListInternetEventsResponse, "GET", "/v20210603/InternetEvents",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTINTERNETEVENTS, throttling_error_codes: THROTTLING_ERRORS_LISTINTERNETEVENTS}

    # Gets information about a monitor in Amazon CloudWatch Internet Monitor
    # based on a monitor name. The information returned includes the Amazon
    # Resource Name (ARN), create time, 			modified time, resources included
    # in the monitor, and status information.
    rest_operation get_monitor, "GetMonitor", ::AWS::InternetMonitor::GetMonitorRequest, ::AWS::InternetMonitor::GetMonitorResponse, "GET", "/v20210603/Monitors/{MonitorName}", path_shape: "GetMonitorInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMONITOR, throttling_error_codes: THROTTLING_ERRORS_GETMONITOR}

    # Updates a monitor. You can update a monitor to change the percentage
    # of traffic to monitor or the maximum number of city-networks
    # 			(locations and ASNs), to add or remove resources, or to change the
    # status of the monitor. Note that you can't change the name of a
    # monitor.
    #
    # The city-network maximum that you choose is the limit, but you only
    # pay for the number of city-networks that are actually monitored.
    # 			For more information, see [Choosing a city-network maximum
    # value](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/IMCityNetworksMaximum.html)
    # in the *Amazon CloudWatch User Guide*.
    rest_operation update_monitor, "UpdateMonitor", ::AWS::InternetMonitor::UpdateMonitorRequest, ::AWS::InternetMonitor::UpdateMonitorResponse, "PATCH", "/v20210603/Monitors/{MonitorName}", path_shape: "UpdateMonitorInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMONITOR, throttling_error_codes: THROTTLING_ERRORS_UPDATEMONITOR},
      idempotency_token: true

    # Deletes a monitor in Amazon CloudWatch Internet Monitor.
    rest_operation delete_monitor, "DeleteMonitor", ::AWS::InternetMonitor::DeleteMonitorRequest, ::AWS::InternetMonitor::DeleteMonitorResponse, "DELETE", "/v20210603/Monitors/{MonitorName}", path_shape: "DeleteMonitorInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMONITOR, throttling_error_codes: THROTTLING_ERRORS_DELETEMONITOR}

    # Creates a monitor in Amazon CloudWatch Internet Monitor. A monitor is
    # built based on information from the application resources that you
    # add: VPCs, 			Network Load Balancers (NLBs), Amazon CloudFront
    # distributions, and Amazon WorkSpaces directories. Internet Monitor
    # then publishes internet measurements from Amazon Web Services 			that
    # are specific to the *city-networks*. That is, the locations and ASNs
    # (typically internet service providers or ISPs), 			where clients
    # access your application. For more information, see [Using Amazon
    # CloudWatch Internet
    # Monitor](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-InternetMonitor.html)
    # in the *Amazon CloudWatch User 					Guide*.
    #
    # When you create a monitor, you choose the percentage of traffic that
    # you want to monitor. You can also set a maximum limit for the
    # 			number of city-networks where client traffic is monitored, that
    # caps the total traffic that Internet Monitor monitors. A city-network
    # 			maximum is the limit of city-networks, but you only pay for the
    # number of city-networks that are actually monitored. You can update
    # your monitor 			at any time to change the percentage of traffic to
    # monitor or the city-networks maximum. For more information, see
    # [Choosing a city-network maximum
    # value](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/IMCityNetworksMaximum.html)
    # in the *Amazon CloudWatch User Guide*.
    rest_operation create_monitor, "CreateMonitor", ::AWS::InternetMonitor::CreateMonitorRequest, ::AWS::InternetMonitor::CreateMonitorResponse, "POST", "/v20210603/Monitors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, LimitExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEMONITOR, throttling_error_codes: THROTTLING_ERRORS_CREATEMONITOR},
      idempotency_token: true

    # Lists all of your monitors for Amazon CloudWatch Internet Monitor and
    # their statuses, along with the Amazon Resource Name (ARN) and name of
    # each monitor.
    rest_operation list_monitors, "ListMonitors", ::AWS::InternetMonitor::ListMonitorsRequest, ::AWS::InternetMonitor::ListMonitorsResponse, "GET", "/v20210603/Monitors",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMONITORS, throttling_error_codes: THROTTLING_ERRORS_LISTMONITORS}

    # Return the data for a query with the Amazon CloudWatch Internet
    # Monitor query interface. Specify the query that you want to return
    # results for by providing 			a `QueryId` and a monitor name.
    #
    # For more information about using the query interface, including
    # examples, see 			[Using the Amazon CloudWatch Internet Monitor query
    # interface](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-view-cw-tools-cwim-query.html)
    # 			in the Amazon CloudWatch Internet Monitor User Guide.
    rest_operation get_query_results, "GetQueryResults", ::AWS::InternetMonitor::GetQueryResultsRequest, ::AWS::InternetMonitor::GetQueryResultsResponse, "GET", "/v20210603/Monitors/{MonitorName}/Queries/{QueryId}/Results", path_shape: "GetQueryResultsInput",
      errors: [AccessDeniedException, InternalServerException, LimitExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUERYRESULTS, throttling_error_codes: THROTTLING_ERRORS_GETQUERYRESULTS}

    # Returns the current status of a query for the Amazon CloudWatch
    # Internet Monitor query interface, for a specified query ID and
    # monitor. 			When you run a query, check the status to make sure that
    # the query has `SUCCEEDED` before you review the results.
    #
    # - `QUEUED`: The query is scheduled to run.
    # - `RUNNING`: The query is in progress but not complete.
    # - `SUCCEEDED`: The query completed sucessfully.
    # - `FAILED`: The query failed due to an error.
    # - `CANCELED`: The query was canceled.
    rest_operation get_query_status, "GetQueryStatus", ::AWS::InternetMonitor::GetQueryStatusRequest, ::AWS::InternetMonitor::GetQueryStatusResponse, "GET", "/v20210603/Monitors/{MonitorName}/Queries/{QueryId}/Status", path_shape: "GetQueryStatusInput",
      errors: [AccessDeniedException, InternalServerException, LimitExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUERYSTATUS, throttling_error_codes: THROTTLING_ERRORS_GETQUERYSTATUS}

    # Start a query to return data for a specific query type for the Amazon
    # CloudWatch Internet Monitor query interface. Specify a time period
    # 			for the data that you want returned by using `StartTime` and
    # `EndTime`. You filter the query 			results to return by providing
    # parameters that you specify with `FilterParameters`.
    #
    # For more information about using the query interface, including
    # examples, see 			[Using the Amazon CloudWatch Internet Monitor query
    # interface](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-view-cw-tools-cwim-query.html)
    # 		in the Amazon CloudWatch Internet Monitor User Guide.
    rest_operation start_query, "StartQuery", ::AWS::InternetMonitor::StartQueryRequest, ::AWS::InternetMonitor::StartQueryResponse, "POST", "/v20210603/Monitors/{MonitorName}/Queries", path_shape: "StartQueryInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, LimitExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTQUERY, throttling_error_codes: THROTTLING_ERRORS_STARTQUERY}

    # Stop a query that is progress for a specific monitor.
    rest_operation stop_query, "StopQuery", ::AWS::InternetMonitor::StopQueryRequest, ::AWS::InternetMonitor::StopQueryResponse, "DELETE", "/v20210603/Monitors/{MonitorName}/Queries/{QueryId}", path_shape: "StopQueryInput",
      errors: [AccessDeniedException, InternalServerException, LimitExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPQUERY, throttling_error_codes: THROTTLING_ERRORS_STOPQUERY}

    # Gets information that Amazon CloudWatch Internet Monitor has created
    # and stored about a health event for a specified monitor. This
    # information includes the impacted locations, 			and all the
    # information related to the event, by location.
    #
    # The information returned includes the impact on performance,
    # availability, and round-trip time, information about the network
    # providers (ASNs), 			the event type, and so on.
    #
    # Information rolled up at the global traffic level is also returned,
    # including the impact type and total traffic impact.
    rest_operation get_health_event, "GetHealthEvent", ::AWS::InternetMonitor::GetHealthEventRequest, ::AWS::InternetMonitor::GetHealthEventResponse, "GET", "/v20210603/Monitors/{MonitorName}/HealthEvents/{EventId}", path_shape: "GetHealthEventInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETHEALTHEVENT, throttling_error_codes: THROTTLING_ERRORS_GETHEALTHEVENT}

    # Lists all health events for a monitor in Amazon CloudWatch Internet
    # Monitor. Returns information for health events including the event
    # start and end times, and 			the status.
    #
    # **Note:**
    #
    # Health events that have start times during the time frame that is
    # requested are not included in the list of health events.
    rest_operation list_health_events, "ListHealthEvents", ::AWS::InternetMonitor::ListHealthEventsRequest, ::AWS::InternetMonitor::ListHealthEventsResponse, "GET", "/v20210603/Monitors/{MonitorName}/HealthEvents", path_shape: "ListHealthEventsInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTHEALTHEVENTS, throttling_error_codes: THROTTLING_ERRORS_LISTHEALTHEVENTS}

    def list_internet_events_pages(input : ListInternetEventsRequest) : ::Iterator(ListInternetEventsResponse)
      Paginators::ListInternetEvents.new(self, input)
    end

    define_kwargs_overload(:list_internet_events_pages, ListInternetEventsRequest, ::Iterator(ListInternetEventsResponse))

    def list_internet_events_each_item(input : ListInternetEventsRequest) : ::Iterator(InternetEventSummary)
      list_internet_events_pages(input).flat_map do |page|
        page.internet_events || ::Array(InternetEventSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_internet_events_each_item, ListInternetEventsRequest, ::Iterator(InternetEventSummary))

    def list_monitors_pages(input : ListMonitorsRequest) : ::Iterator(ListMonitorsResponse)
      Paginators::ListMonitors.new(self, input)
    end

    define_kwargs_overload(:list_monitors_pages, ListMonitorsRequest, ::Iterator(ListMonitorsResponse))

    def list_monitors_each_item(input : ListMonitorsRequest) : ::Iterator(Monitor)
      list_monitors_pages(input).flat_map do |page|
        page.monitors || ::Array(Monitor?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_monitors_each_item, ListMonitorsRequest, ::Iterator(Monitor))

    def get_query_results_pages(input : GetQueryResultsRequest) : ::Iterator(GetQueryResultsResponse)
      Paginators::GetQueryResults.new(self, input)
    end

    define_kwargs_overload(:get_query_results_pages, GetQueryResultsRequest, ::Iterator(GetQueryResultsResponse))

    def list_health_events_pages(input : ListHealthEventsRequest) : ::Iterator(ListHealthEventsResponse)
      Paginators::ListHealthEvents.new(self, input)
    end

    define_kwargs_overload(:list_health_events_pages, ListHealthEventsRequest, ::Iterator(ListHealthEventsResponse))

    def list_health_events_each_item(input : ListHealthEventsRequest) : ::Iterator(HealthEvent)
      list_health_events_pages(input).flat_map do |page|
        page.health_events || ::Array(HealthEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_health_events_each_item, ListHealthEventsRequest, ::Iterator(HealthEvent))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :get_internet_event, input: GetInternetEventRequest, output: GetInternetEventResponse, kind: :request},
      {name: :list_internet_events, input: ListInternetEventsRequest, output: ListInternetEventsResponse, kind: :request},
      {name: :get_monitor, input: GetMonitorRequest, output: GetMonitorResponse, kind: :request},
      {name: :update_monitor, input: UpdateMonitorRequest, output: UpdateMonitorResponse, kind: :request},
      {name: :delete_monitor, input: DeleteMonitorRequest, output: DeleteMonitorResponse, kind: :request},
      {name: :create_monitor, input: CreateMonitorRequest, output: CreateMonitorResponse, kind: :request},
      {name: :list_monitors, input: ListMonitorsRequest, output: ListMonitorsResponse, kind: :request},
      {name: :get_query_results, input: GetQueryResultsRequest, output: GetQueryResultsResponse, kind: :request},
      {name: :get_query_status, input: GetQueryStatusRequest, output: GetQueryStatusResponse, kind: :request},
      {name: :start_query, input: StartQueryRequest, output: StartQueryResponse, kind: :request},
      {name: :stop_query, input: StopQueryRequest, output: StopQueryResponse, kind: :request},
      {name: :get_health_event, input: GetHealthEventRequest, output: GetHealthEventResponse, kind: :request},
      {name: :list_health_events, input: ListHealthEventsRequest, output: ListHealthEventsResponse, kind: :request},
    }
  end
end
