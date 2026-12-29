require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::NetworkMonitor
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "networkmonitor", sdk_id: "NetworkMonitor")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE       = ::Set(::String){"ThrottlingException"}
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
    private RETRYABLE_ERRORS_CREATEPROBE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPROBE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROBE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPROBE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROBE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPROBE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROBE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPROBE         = ::Set(::String){"ThrottlingException"}
    # Lists the tags assigned to this resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::NetworkMonitor::ListTagsForResourceRequest, ::AWS::NetworkMonitor::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds key-value pairs to a monitor or probe.
    rest_operation tag_resource, "TagResource", ::AWS::NetworkMonitor::TagResourceRequest, ::AWS::NetworkMonitor::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes a key-value pair from a monitor or probe.
    rest_operation untag_resource, "UntagResource", ::AWS::NetworkMonitor::UntagResourceRequest, ::AWS::NetworkMonitor::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Returns details about a specific monitor.
    #
    # This action requires the `monitorName` parameter. Run `ListMonitors`
    # to get a list of monitor names.
    rest_operation get_monitor, "GetMonitor", ::AWS::NetworkMonitor::GetMonitorRequest, ::AWS::NetworkMonitor::GetMonitorResponse, "GET", "/monitors/{monitorName}", path_shape: "GetMonitorInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMONITOR, throttling_error_codes: THROTTLING_ERRORS_GETMONITOR}

    # Updates the `aggregationPeriod` for a monitor. Monitors support an
    # `aggregationPeriod` of either `30` or `60` seconds. This action
    # requires the `monitorName` and `probeId` parameter. Run `ListMonitors`
    # to get a list of monitor names.
    rest_operation update_monitor, "UpdateMonitor", ::AWS::NetworkMonitor::UpdateMonitorRequest, ::AWS::NetworkMonitor::UpdateMonitorResponse, "PATCH", "/monitors/{monitorName}", path_shape: "UpdateMonitorInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMONITOR, throttling_error_codes: THROTTLING_ERRORS_UPDATEMONITOR}

    # Deletes a specified monitor.
    #
    # This action requires the `monitorName` parameter. Run `ListMonitors`
    # to get a list of monitor names.
    rest_operation delete_monitor, "DeleteMonitor", ::AWS::NetworkMonitor::DeleteMonitorRequest, ::AWS::NetworkMonitor::DeleteMonitorResponse, "DELETE", "/monitors/{monitorName}", path_shape: "DeleteMonitorInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMONITOR, throttling_error_codes: THROTTLING_ERRORS_DELETEMONITOR}

    # Creates a monitor between a source subnet and destination IP address.
    # Within a monitor you'll create one or more probes that monitor network
    # traffic between your source Amazon Web Services VPC subnets and your
    # destination IP addresses. Each probe then aggregates and sends metrics
    # to Amazon CloudWatch.
    #
    # You can also create a monitor with probes using this command. For each
    # probe, you define the following:
    #
    # - `source`—The subnet IDs where the probes will be created.
    # - `destination`— The target destination IP address for the probe.
    # - `destinationPort`—Required only if the protocol is `TCP`.
    # - `protocol`—The communication protocol between the source and
    #   destination. This will be either `TCP` or `ICMP`.
    # - `packetSize`—The size of the packets. This must be a number
    #   between `56` and `8500`.
    # - (Optional) `tags` —Key-value pairs created and assigned to the
    #   probe.
    rest_operation create_monitor, "CreateMonitor", ::AWS::NetworkMonitor::CreateMonitorRequest, ::AWS::NetworkMonitor::CreateMonitorResponse, "POST", "/monitors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEMONITOR, throttling_error_codes: THROTTLING_ERRORS_CREATEMONITOR},
      idempotency_token: true

    # Returns a list of all of your monitors.
    rest_operation list_monitors, "ListMonitors", ::AWS::NetworkMonitor::ListMonitorsRequest, ::AWS::NetworkMonitor::ListMonitorsResponse, "GET", "/monitors",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMONITORS, throttling_error_codes: THROTTLING_ERRORS_LISTMONITORS}

    # Create a probe within a monitor. Once you create a probe, and it
    # begins monitoring your network traffic, you'll incur billing charges
    # for that probe. This action requires the `monitorName` parameter. Run
    # `ListMonitors` to get a list of monitor names. Note the name of the
    # `monitorName` you want to create the probe for.
    rest_operation create_probe, "CreateProbe", ::AWS::NetworkMonitor::CreateProbeRequest, ::AWS::NetworkMonitor::CreateProbeResponse, "POST", "/monitors/{monitorName}/probes", path_shape: "CreateProbeInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPROBE, throttling_error_codes: THROTTLING_ERRORS_CREATEPROBE},
      idempotency_token: true

    # Returns the details about a probe. This action requires both the
    # `monitorName` and `probeId` parameters. Run `ListMonitors` to get a
    # list of monitor names. Run `GetMonitor` to get a list of probes and
    # probe IDs.
    rest_operation get_probe, "GetProbe", ::AWS::NetworkMonitor::GetProbeRequest, ::AWS::NetworkMonitor::GetProbeResponse, "GET", "/monitors/{monitorName}/probes/{probeId}", path_shape: "GetProbeInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROBE, throttling_error_codes: THROTTLING_ERRORS_GETPROBE}

    # Updates a monitor probe. This action requires both the `monitorName`
    # and `probeId` parameters. Run `ListMonitors` to get a list of monitor
    # names. Run `GetMonitor` to get a list of probes and probe IDs.
    #
    # You can update the following para create a monitor with probes using
    # this command. For each probe, you define the following:
    #
    # - `state`—The state of the probe.
    # - `destination`— The target destination IP address for the probe.
    # - `destinationPort`—Required only if the protocol is `TCP`.
    # - `protocol`—The communication protocol between the source and
    #   destination. This will be either `TCP` or `ICMP`.
    # - `packetSize`—The size of the packets. This must be a number
    #   between `56` and `8500`.
    # - (Optional) `tags` —Key-value pairs created and assigned to the
    #   probe.
    rest_operation update_probe, "UpdateProbe", ::AWS::NetworkMonitor::UpdateProbeRequest, ::AWS::NetworkMonitor::UpdateProbeResponse, "PATCH", "/monitors/{monitorName}/probes/{probeId}", path_shape: "UpdateProbeInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROBE, throttling_error_codes: THROTTLING_ERRORS_UPDATEPROBE}

    # Deletes the specified probe. Once a probe is deleted you'll no longer
    # incur any billing fees for that probe.
    #
    # This action requires both the `monitorName` and `probeId` parameters.
    # Run `ListMonitors` to get a list of monitor names. Run `GetMonitor` to
    # get a list of probes and probe IDs. You can only delete a single probe
    # at a time using this action.
    rest_operation delete_probe, "DeleteProbe", ::AWS::NetworkMonitor::DeleteProbeRequest, ::AWS::NetworkMonitor::DeleteProbeResponse, "DELETE", "/monitors/{monitorName}/probes/{probeId}", path_shape: "DeleteProbeInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROBE, throttling_error_codes: THROTTLING_ERRORS_DELETEPROBE}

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
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :get_monitor, input: GetMonitorRequest, output: GetMonitorResponse, kind: :request},
      {name: :update_monitor, input: UpdateMonitorRequest, output: UpdateMonitorResponse, kind: :request},
      {name: :delete_monitor, input: DeleteMonitorRequest, output: DeleteMonitorResponse, kind: :request},
      {name: :create_monitor, input: CreateMonitorRequest, output: CreateMonitorResponse, kind: :request},
      {name: :list_monitors, input: ListMonitorsRequest, output: ListMonitorsResponse, kind: :request},
      {name: :create_probe, input: CreateProbeRequest, output: CreateProbeResponse, kind: :request},
      {name: :get_probe, input: GetProbeRequest, output: GetProbeResponse, kind: :request},
      {name: :update_probe, input: UpdateProbeRequest, output: UpdateProbeResponse, kind: :request},
      {name: :delete_probe, input: DeleteProbeRequest, output: DeleteProbeResponse, kind: :request},
    }
  end
end
