require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ApplicationSignals
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("application-signals", config, sdk_id: "Application Signals")
    end

    # Deletes multiple instrumentation configurations in a single request.
    # Supports two mutually exclusive selection methods:
    # - By scope: Delete all configurations matching a Service + Environment
    #   + InstrumentationType
    # - By ARN list: Delete specific configurations by providing a list of
    #   resource ARNs
    rest_operation batch_delete_instrumentation_configurations, "BatchDeleteInstrumentationConfigurations", ::AWS::ApplicationSignals::BatchDeleteInstrumentationConfigurationsRequest, ::AWS::ApplicationSignals::BatchDeleteInstrumentationConfigurationsResponse, "POST", "/batch-delete-instrumentation-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [ThrottlingException, ValidationException]

    # Use this operation to retrieve one or more *service level objective
    # (SLO) budget reports*.
    #
    # An *error budget* is the amount of time or requests in an unhealthy
    # state that your service can accumulate during an interval before your
    # overall SLO budget health is breached and the SLO is considered to be
    # unmet. For example, an SLO with a threshold of 99.95% and a monthly
    # interval translates to an error budget of 21.9 minutes of downtime in
    # a 30-day month.
    #
    # Budget reports include a health indicator, the attainment value, and
    # remaining budget.
    #
    # For more information about SLO error budgets, see [SLO
    # concepts](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-ServiceLevelObjectives.html#CloudWatch-ServiceLevelObjectives-concepts).
    rest_operation batch_get_service_level_objective_budget_report, "BatchGetServiceLevelObjectiveBudgetReport", ::AWS::ApplicationSignals::BatchGetServiceLevelObjectiveBudgetReportRequest, ::AWS::ApplicationSignals::BatchGetServiceLevelObjectiveBudgetReportResponse, "POST", "/budget-report",
      body: input.to_json, content_type: "application/json",
      errors: [ThrottlingException, ValidationException]

    # Add or remove time window exclusions for one or more Service Level
    # Objectives (SLOs).
    rest_operation batch_update_exclusion_windows, "BatchUpdateExclusionWindows", ::AWS::ApplicationSignals::BatchUpdateExclusionWindowsRequest, ::AWS::ApplicationSignals::BatchUpdateExclusionWindowsResponse, "PATCH", "/exclusion-windows",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a dynamic instrumentation configuration for a specific code or
    # endpoint location within a service and environment. Configurations are
    # immutable after creation.
    #
    # For `BREAKPOINT` type configurations, they expire after 24 hours
    # unless a shorter expiration is provided. For `PROBE` type
    # configurations, they persist until explicitly deleted; an expiration
    # cannot be set for `PROBE` configurations.
    #
    # If a configuration already exists for the same service, environment,
    # signal type, and location, this operation returns a conflict instead
    # of overwriting it. Use attribute filters and capture settings to
    # control where the instrumentation runs and which data is collected.
    rest_operation create_instrumentation_configuration, "CreateInstrumentationConfiguration", ::AWS::ApplicationSignals::CreateInstrumentationConfigurationRequest, ::AWS::ApplicationSignals::CreateInstrumentationConfigurationResponse, "POST", "/create-instrumentation-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes the grouping configuration for this account. This removes all
    # custom grouping attribute definitions that were previously configured.
    rest_operation delete_grouping_configuration, "DeleteGroupingConfiguration", nil, ::AWS::ApplicationSignals::DeleteGroupingConfigurationResponse, "DELETE", "/grouping-configuration",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Deletes the specified instrumentation configuration. SDKs remove the
    # instrumentation during their next sync after the configuration is
    # deleted or expires.
    rest_operation delete_instrumentation_configuration, "DeleteInstrumentationConfiguration", ::AWS::ApplicationSignals::DeleteInstrumentationConfigurationRequest, ::AWS::ApplicationSignals::DeleteInstrumentationConfigurationResponse, "POST", "/delete-instrumentation-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the details of a single instrumentation configuration
    # identified by service, environment, signal type, and location. Use
    # this to audit or display configuration details.
    rest_operation get_instrumentation_configuration, "GetInstrumentationConfiguration", ::AWS::ApplicationSignals::GetInstrumentationConfigurationRequest, ::AWS::ApplicationSignals::GetInstrumentationConfigurationResponse, "POST", "/get-instrumentation-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the status history for a single instrumentation
    # configuration during a specified time range. The response lists when
    # the configuration was ACTIVE, READY, ERROR, or DISABLED.
    #
    # If no status or time window is provided, the operation defaults to
    # ACTIVE events from the last hour.
    rest_operation get_instrumentation_configuration_status, "GetInstrumentationConfigurationStatus", ::AWS::ApplicationSignals::GetInstrumentationConfigurationStatusRequest, ::AWS::ApplicationSignals::GetInstrumentationConfigurationStatusResponse, "POST", "/get-instrumentation-configuration-status",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about a service discovered by Application Signals.
    rest_operation get_service, "GetService", ::AWS::ApplicationSignals::GetServiceRequest, ::AWS::ApplicationSignals::GetServiceResponse, "POST", "/service",
      body: input.to_json, content_type: "application/json",
      errors: [ThrottlingException, ValidationException]

    # Returns a list of audit findings that provide automated analysis of
    # service behavior and root cause analysis. These findings help identify
    # the most significant observations about your services, including
    # performance issues, anomalies, and potential problems. The findings
    # are generated using heuristic algorithms based on established
    # troubleshooting patterns.
    rest_operation list_audit_findings, "ListAuditFindings", ::AWS::ApplicationSignals::ListAuditFindingsRequest, ::AWS::ApplicationSignals::ListAuditFindingsResponse, "POST", "/auditFindings",
      body: input.to_json, content_type: "application/json",
      errors: [ThrottlingException, ValidationException]

    # Returns a list of change events for a specific entity, such as
    # deployments, configuration changes, or other state-changing
    # activities. This operation helps track the history of changes that may
    # have affected service performance.
    rest_operation list_entity_events, "ListEntityEvents", ::AWS::ApplicationSignals::ListEntityEventsRequest, ::AWS::ApplicationSignals::ListEntityEventsResponse, "POST", "/events",
      body: input.to_json, content_type: "application/json",
      errors: [ThrottlingException, ValidationException]

    # Returns the current grouping configuration for this account, including
    # all custom grouping attribute definitions that have been configured.
    # These definitions determine how services are logically grouped based
    # on telemetry attributes, Amazon Web Services tags, or predefined
    # mappings.
    rest_operation list_grouping_attribute_definitions, "ListGroupingAttributeDefinitions", ::AWS::ApplicationSignals::ListGroupingAttributeDefinitionsRequest, ::AWS::ApplicationSignals::ListGroupingAttributeDefinitionsResponse, "POST", "/grouping-attribute-definitions",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Returns all active instrumentation configurations for a service and
    # environment. SDKs use this operation to sync configurations and apply
    # client-side filters locally.
    #
    # Include the previous `SyncedAt` value to perform incremental syncs.
    # When no changes are detected, the response sets `Changed` to `false`
    # and omits configuration details.
    rest_operation list_instrumentation_configurations, "ListInstrumentationConfigurations", ::AWS::ApplicationSignals::ListInstrumentationConfigurationsRequest, ::AWS::ApplicationSignals::InstrumentationConfigurationsPage, "POST", "/list-instrumentation-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of service dependencies of the service that you
    # specify. A dependency is an infrastructure component that an operation
    # of this service connects with. Dependencies can include Amazon Web
    # Services services, Amazon Web Services resources, and third-party
    # services.
    rest_operation list_service_dependencies, "ListServiceDependencies", ::AWS::ApplicationSignals::ListServiceDependenciesRequest, ::AWS::ApplicationSignals::ListServiceDependenciesResponse, "POST", "/service-dependencies",
      body: input.to_json, content_type: "application/json",
      errors: [ThrottlingException, ValidationException]

    # Returns the list of dependents that invoked the specified service
    # during the provided time range. Dependents include other services,
    # CloudWatch Synthetics canaries, and clients that are instrumented with
    # CloudWatch RUM app monitors.
    rest_operation list_service_dependents, "ListServiceDependents", ::AWS::ApplicationSignals::ListServiceDependentsRequest, ::AWS::ApplicationSignals::ListServiceDependentsResponse, "POST", "/service-dependents",
      body: input.to_json, content_type: "application/json",
      errors: [ThrottlingException, ValidationException]

    # Retrieves all exclusion windows configured for a specific SLO.
    rest_operation list_service_level_objective_exclusion_windows, "ListServiceLevelObjectiveExclusionWindows", ::AWS::ApplicationSignals::ListServiceLevelObjectiveExclusionWindowsRequest, ::AWS::ApplicationSignals::ListServiceLevelObjectiveExclusionWindowsResponse, "GET", "/slo/{Id}/exclusion-windows", path_shape: "ListServiceLevelObjectiveExclusionWindowsInput",
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of the *operations* of this service that have been
    # discovered by Application Signals. Only the operations that were
    # invoked during the specified time range are returned.
    rest_operation list_service_operations, "ListServiceOperations", ::AWS::ApplicationSignals::ListServiceOperationsRequest, ::AWS::ApplicationSignals::ListServiceOperationsResponse, "POST", "/service-operations",
      body: input.to_json, content_type: "application/json",
      errors: [ThrottlingException, ValidationException]

    # Returns a list of services that have been discovered by Application
    # Signals. A service represents a minimum logical and transactional unit
    # that completes a business function. Services are discovered through
    # Application Signals instrumentation.
    rest_operation list_services, "ListServices", ::AWS::ApplicationSignals::ListServicesRequest, ::AWS::ApplicationSignals::ListServicesResponse, "GET", "/services",
      errors: [ThrottlingException, ValidationException]

    # Returns information about the last deployment and other change states
    # of services. This API provides visibility into recent changes that may
    # have affected service performance, helping with troubleshooting and
    # change correlation.
    rest_operation list_service_states, "ListServiceStates", ::AWS::ApplicationSignals::ListServiceStatesRequest, ::AWS::ApplicationSignals::ListServiceStatesResponse, "POST", "/service/states",
      body: input.to_json, content_type: "application/json",
      errors: [ThrottlingException, ValidationException]

    # Displays the tags associated with a CloudWatch resource. Tags can be
    # assigned to service level objectives.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ApplicationSignals::ListTagsForResourceRequest, ::AWS::ApplicationSignals::ListTagsForResourceResponse, "GET", "/tags",
      errors: [ResourceNotFoundException, ThrottlingException]

    # Creates or updates the grouping configuration for this account. This
    # operation allows you to define custom grouping attributes that
    # determine how services are logically grouped based on telemetry
    # attributes, Amazon Web Services tags, or predefined mappings. These
    # grouping attributes can then be used to organize and filter services
    # in the Application Signals console and APIs.
    rest_operation put_grouping_configuration, "PutGroupingConfiguration", ::AWS::ApplicationSignals::PutGroupingConfigurationRequest, ::AWS::ApplicationSignals::PutGroupingConfigurationResponse, "PUT", "/grouping-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Reports the status of one or more instrumentation configurations from
    # SDK instances. Use this to record when configurations become ready,
    # hit errors, become active, or are disabled by limits.
    #
    # Report `READY`, `ERROR`, and `DISABLED` when the status changes.
    # Report `ACTIVE` periodically (for example, every minute) while
    # instrumentation is running.
    rest_operation report_instrumentation_configuration_status, "ReportInstrumentationConfigurationStatus", ::AWS::ApplicationSignals::ReportInstrumentationConfigurationStatusRequest, ::AWS::ApplicationSignals::ReportInstrumentationConfigurationStatusResponse, "POST", "/report-instrumentation-configuration-status",
      body: input.to_json, content_type: "application/json",
      errors: [ThrottlingException, ValidationException]

    # Enables this Amazon Web Services account to be able to use CloudWatch
    # Application Signals by creating the
    # *AWSServiceRoleForCloudWatchApplicationSignals* service-linked role.
    # This service- linked role has the following permissions:
    #
    # - `xray:GetServiceGraph`
    # - `logs:StartQuery`
    # - `logs:GetQueryResults`
    # - `cloudwatch:GetMetricData`
    # - `cloudwatch:ListMetrics`
    # - `tag:GetResources`
    # - `autoscaling:DescribeAutoScalingGroups`
    #
    # A service-linked CloudTrail event channel is created to process
    # CloudTrail events and return change event information. This includes
    # last deployment time, userName, eventName, and other event metadata.
    #
    # After completing this step, you still need to instrument your Java and
    # Python applications to send data to Application Signals. For more
    # information, see [Enabling Application
    # Signals](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Application-Signals-Enable.html).
    rest_operation start_discovery, "StartDiscovery", ::AWS::ApplicationSignals::StartDiscoveryRequest, ::AWS::ApplicationSignals::StartDiscoveryResponse, "POST", "/start-discovery",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Assigns one or more tags (key-value pairs) to the specified CloudWatch
    # resource, such as a service level objective.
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
    rest_operation tag_resource, "TagResource", ::AWS::ApplicationSignals::TagResourceRequest, ::AWS::ApplicationSignals::TagResourceResponse, "POST", "/tag-resource",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Removes one or more tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::ApplicationSignals::UntagResourceRequest, ::AWS::ApplicationSignals::UntagResourceResponse, "POST", "/untag-resource",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ThrottlingException]

    # Creates a service level objective (SLO), which can help you ensure
    # that your critical business operations are meeting customer
    # expectations. Use SLOs to set and track specific target levels for the
    # reliability and availability of your applications and services. SLOs
    # use service level indicators (SLIs) to calculate whether the
    # application is performing at the level that you want.
    #
    # Create an SLO to set a target for a service or operation’s
    # availability or latency. CloudWatch measures this target frequently
    # you can find whether it has been breached.
    #
    # The target performance quality that is defined for an SLO is the
    # *attainment goal*.
    #
    # You can set SLO targets for your applications that are discovered by
    # Application Signals, using critical metrics such as latency and
    # availability. You can also set SLOs against any CloudWatch metric or
    # math expression that produces a time series.
    #
    # **Note:**
    #
    # You can't create an SLO for a service operation that was discovered by
    # Application Signals until after that operation has reported standard
    # metrics to Application Signals.
    #
    # When you create an SLO, you specify whether it is a *period-based SLO*
    # or a *request-based SLO*. Each type of SLO has a different way of
    # evaluating your application's performance against its attainment goal.
    #
    # - A *period-based SLO* uses defined *periods* of time within a
    #   specified total time interval. For each period of time, Application
    #   Signals determines whether the application met its goal. The
    #   attainment rate is calculated as the `number of good periods/number
    #   of total periods`. For example, for a period-based SLO, meeting an
    #   attainment goal of 99.9% means that within your interval, your
    #   application must meet its performance goal during at least 99.9% of
    #   the time periods.
    # - A *request-based SLO* doesn't use pre-defined periods of time.
    #   Instead, the SLO measures `number of good requests/number of total
    #   requests` during the interval. At any time, you can find the ratio
    #   of good requests to total requests for the interval up to the time
    #   stamp that you specify, and measure that ratio against the goal set
    #   in your SLO.
    #
    # After you have created an SLO, you can retrieve error budget reports
    # for it. An *error budget* is the amount of time or amount of requests
    # that your application can be non-compliant with the SLO's goal, and
    # still have your application meet the goal.
    #
    # - For a period-based SLO, the error budget starts at a number defined
    #   by the highest number of periods that can fail to meet the
    #   threshold, while still meeting the overall goal. The *remaining
    #   error budget* decreases with every failed period that is recorded.
    #   The error budget within one interval can never increase. For
    #   example, an SLO with a threshold that 99.95% of requests must be
    #   completed under 2000ms every month translates to an error budget of
    #   21.9 minutes of downtime per month.
    # - For a request-based SLO, the remaining error budget is dynamic and
    #   can increase or decrease, depending on the ratio of good requests to
    #   total requests.
    #
    # For more information about SLOs, see [Service level objectives
    # (SLOs)](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-ServiceLevelObjectives.html).
    #
    # When you perform a `CreateServiceLevelObjective` operation,
    # Application Signals creates the
    # *AWSServiceRoleForCloudWatchApplicationSignals* service-linked role,
    # if it doesn't already exist in your account. This service- linked role
    # has the following permissions:
    #
    # - `xray:GetServiceGraph`
    # - `logs:StartQuery`
    # - `logs:GetQueryResults`
    # - `cloudwatch:GetMetricData`
    # - `cloudwatch:ListMetrics`
    # - `tag:GetResources`
    # - `autoscaling:DescribeAutoScalingGroups`
    rest_operation create_service_level_objective, "CreateServiceLevelObjective", ::AWS::ApplicationSignals::CreateServiceLevelObjectiveRequest, ::AWS::ApplicationSignals::CreateServiceLevelObjectiveResponse, "POST", "/slo",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns information about one SLO created in the account.
    rest_operation get_service_level_objective, "GetServiceLevelObjective", ::AWS::ApplicationSignals::GetServiceLevelObjectiveRequest, ::AWS::ApplicationSignals::GetServiceLevelObjectiveResponse, "GET", "/slo/{Id}", path_shape: "GetServiceLevelObjectiveInput",
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing service level objective (SLO). If you omit
    # parameters, the previous values of those parameters are retained.
    #
    # You cannot change from a period-based SLO to a request-based SLO, or
    # change from a request-based SLO to a period-based SLO.
    rest_operation update_service_level_objective, "UpdateServiceLevelObjective", ::AWS::ApplicationSignals::UpdateServiceLevelObjectiveRequest, ::AWS::ApplicationSignals::UpdateServiceLevelObjectiveResponse, "PATCH", "/slo/{Id}", path_shape: "UpdateServiceLevelObjectiveInput",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the specified service level objective.
    rest_operation delete_service_level_objective, "DeleteServiceLevelObjective", ::AWS::ApplicationSignals::DeleteServiceLevelObjectiveRequest, ::AWS::ApplicationSignals::DeleteServiceLevelObjectiveResponse, "DELETE", "/slo/{Id}", path_shape: "DeleteServiceLevelObjectiveInput",
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of SLOs created in this account.
    rest_operation list_service_level_objectives, "ListServiceLevelObjectives", ::AWS::ApplicationSignals::ListServiceLevelObjectivesRequest, ::AWS::ApplicationSignals::ListServiceLevelObjectivesResponse, "POST", "/slos",
      body: input.to_json, content_type: "application/json",
      errors: [ThrottlingException, ValidationException]

    def get_instrumentation_configuration_status_pages(input : GetInstrumentationConfigurationStatusRequest) : ::Iterator(GetInstrumentationConfigurationStatusResponse)
      Paginators::GetInstrumentationConfigurationStatus.new(self, input)
    end

    define_kwargs_overload(:get_instrumentation_configuration_status_pages, GetInstrumentationConfigurationStatusRequest, ::Iterator(GetInstrumentationConfigurationStatusResponse))

    def get_instrumentation_configuration_status_each_item(input : GetInstrumentationConfigurationStatusRequest) : ::Iterator(InstrumentationStatusEvent)
      get_instrumentation_configuration_status_pages(input).flat_map do |page|
        page.events || ::Array(InstrumentationStatusEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_instrumentation_configuration_status_each_item, GetInstrumentationConfigurationStatusRequest, ::Iterator(InstrumentationStatusEvent))

    def list_entity_events_pages(input : ListEntityEventsRequest) : ::Iterator(ListEntityEventsResponse)
      Paginators::ListEntityEvents.new(self, input)
    end

    define_kwargs_overload(:list_entity_events_pages, ListEntityEventsRequest, ::Iterator(ListEntityEventsResponse))

    def list_entity_events_each_item(input : ListEntityEventsRequest) : ::Iterator(ChangeEvent)
      list_entity_events_pages(input).flat_map do |page|
        page.change_events || ::Array(ChangeEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_entity_events_each_item, ListEntityEventsRequest, ::Iterator(ChangeEvent))

    def list_instrumentation_configurations_pages(input : ListInstrumentationConfigurationsRequest) : ::Iterator(InstrumentationConfigurationsPage)
      Paginators::ListInstrumentationConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_instrumentation_configurations_pages, ListInstrumentationConfigurationsRequest, ::Iterator(InstrumentationConfigurationsPage))

    def list_instrumentation_configurations_each_item(input : ListInstrumentationConfigurationsRequest) : ::Iterator(InstrumentationConfigurationWithoutServiceEnv)
      list_instrumentation_configurations_pages(input).flat_map do |page|
        page.latest_configurations || ::Array(InstrumentationConfigurationWithoutServiceEnv?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instrumentation_configurations_each_item, ListInstrumentationConfigurationsRequest, ::Iterator(InstrumentationConfigurationWithoutServiceEnv))

    def list_service_dependencies_pages(input : ListServiceDependenciesRequest) : ::Iterator(ListServiceDependenciesResponse)
      Paginators::ListServiceDependencies.new(self, input)
    end

    define_kwargs_overload(:list_service_dependencies_pages, ListServiceDependenciesRequest, ::Iterator(ListServiceDependenciesResponse))

    def list_service_dependencies_each_item(input : ListServiceDependenciesRequest) : ::Iterator(ServiceDependency)
      list_service_dependencies_pages(input).flat_map do |page|
        page.service_dependencies || ::Array(ServiceDependency?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_dependencies_each_item, ListServiceDependenciesRequest, ::Iterator(ServiceDependency))

    def list_service_dependents_pages(input : ListServiceDependentsRequest) : ::Iterator(ListServiceDependentsResponse)
      Paginators::ListServiceDependents.new(self, input)
    end

    define_kwargs_overload(:list_service_dependents_pages, ListServiceDependentsRequest, ::Iterator(ListServiceDependentsResponse))

    def list_service_dependents_each_item(input : ListServiceDependentsRequest) : ::Iterator(ServiceDependent)
      list_service_dependents_pages(input).flat_map do |page|
        page.service_dependents || ::Array(ServiceDependent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_dependents_each_item, ListServiceDependentsRequest, ::Iterator(ServiceDependent))

    def list_service_level_objective_exclusion_windows_pages(input : ListServiceLevelObjectiveExclusionWindowsRequest) : ::Iterator(ListServiceLevelObjectiveExclusionWindowsResponse)
      Paginators::ListServiceLevelObjectiveExclusionWindows.new(self, input)
    end

    define_kwargs_overload(:list_service_level_objective_exclusion_windows_pages, ListServiceLevelObjectiveExclusionWindowsRequest, ::Iterator(ListServiceLevelObjectiveExclusionWindowsResponse))

    def list_service_level_objective_exclusion_windows_each_item(input : ListServiceLevelObjectiveExclusionWindowsRequest) : ::Iterator(ExclusionWindow)
      list_service_level_objective_exclusion_windows_pages(input).flat_map do |page|
        page.exclusion_windows || ::Array(ExclusionWindow?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_level_objective_exclusion_windows_each_item, ListServiceLevelObjectiveExclusionWindowsRequest, ::Iterator(ExclusionWindow))

    def list_service_operations_pages(input : ListServiceOperationsRequest) : ::Iterator(ListServiceOperationsResponse)
      Paginators::ListServiceOperations.new(self, input)
    end

    define_kwargs_overload(:list_service_operations_pages, ListServiceOperationsRequest, ::Iterator(ListServiceOperationsResponse))

    def list_service_operations_each_item(input : ListServiceOperationsRequest) : ::Iterator(ServiceOperation)
      list_service_operations_pages(input).flat_map do |page|
        page.service_operations || ::Array(ServiceOperation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_operations_each_item, ListServiceOperationsRequest, ::Iterator(ServiceOperation))

    def list_services_pages(input : ListServicesRequest) : ::Iterator(ListServicesResponse)
      Paginators::ListServices.new(self, input)
    end

    define_kwargs_overload(:list_services_pages, ListServicesRequest, ::Iterator(ListServicesResponse))

    def list_services_each_item(input : ListServicesRequest) : ::Iterator(ServiceSummary)
      list_services_pages(input).flat_map do |page|
        page.service_summaries || ::Array(ServiceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_services_each_item, ListServicesRequest, ::Iterator(ServiceSummary))

    def list_service_states_pages(input : ListServiceStatesRequest) : ::Iterator(ListServiceStatesResponse)
      Paginators::ListServiceStates.new(self, input)
    end

    define_kwargs_overload(:list_service_states_pages, ListServiceStatesRequest, ::Iterator(ListServiceStatesResponse))

    def list_service_states_each_item(input : ListServiceStatesRequest) : ::Iterator(ServiceState)
      list_service_states_pages(input).flat_map do |page|
        page.service_states || ::Array(ServiceState?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_states_each_item, ListServiceStatesRequest, ::Iterator(ServiceState))

    def list_service_level_objectives_pages(input : ListServiceLevelObjectivesRequest) : ::Iterator(ListServiceLevelObjectivesResponse)
      Paginators::ListServiceLevelObjectives.new(self, input)
    end

    define_kwargs_overload(:list_service_level_objectives_pages, ListServiceLevelObjectivesRequest, ::Iterator(ListServiceLevelObjectivesResponse))

    def list_service_level_objectives_each_item(input : ListServiceLevelObjectivesRequest) : ::Iterator(ServiceLevelObjectiveSummary)
      list_service_level_objectives_pages(input).flat_map do |page|
        page.slo_summaries || ::Array(ServiceLevelObjectiveSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_level_objectives_each_item, ListServiceLevelObjectivesRequest, ::Iterator(ServiceLevelObjectiveSummary))
    OPERATIONS = {
      {name: :batch_delete_instrumentation_configurations, input: BatchDeleteInstrumentationConfigurationsRequest, output: BatchDeleteInstrumentationConfigurationsResponse, kind: :request},
      {name: :batch_get_service_level_objective_budget_report, input: BatchGetServiceLevelObjectiveBudgetReportRequest, output: BatchGetServiceLevelObjectiveBudgetReportResponse, kind: :request},
      {name: :batch_update_exclusion_windows, input: BatchUpdateExclusionWindowsRequest, output: BatchUpdateExclusionWindowsResponse, kind: :request},
      {name: :create_instrumentation_configuration, input: CreateInstrumentationConfigurationRequest, output: CreateInstrumentationConfigurationResponse, kind: :request},
      {name: :delete_grouping_configuration, input: ::Nil, output: DeleteGroupingConfigurationResponse, kind: :unit_input},
      {name: :delete_instrumentation_configuration, input: DeleteInstrumentationConfigurationRequest, output: DeleteInstrumentationConfigurationResponse, kind: :request},
      {name: :get_instrumentation_configuration, input: GetInstrumentationConfigurationRequest, output: GetInstrumentationConfigurationResponse, kind: :request},
      {name: :get_instrumentation_configuration_status, input: GetInstrumentationConfigurationStatusRequest, output: GetInstrumentationConfigurationStatusResponse, kind: :request},
      {name: :get_service, input: GetServiceRequest, output: GetServiceResponse, kind: :request},
      {name: :list_audit_findings, input: ListAuditFindingsRequest, output: ListAuditFindingsResponse, kind: :request},
      {name: :list_entity_events, input: ListEntityEventsRequest, output: ListEntityEventsResponse, kind: :request},
      {name: :list_grouping_attribute_definitions, input: ListGroupingAttributeDefinitionsRequest, output: ListGroupingAttributeDefinitionsResponse, kind: :request},
      {name: :list_instrumentation_configurations, input: ListInstrumentationConfigurationsRequest, output: InstrumentationConfigurationsPage, kind: :request},
      {name: :list_service_dependencies, input: ListServiceDependenciesRequest, output: ListServiceDependenciesResponse, kind: :request},
      {name: :list_service_dependents, input: ListServiceDependentsRequest, output: ListServiceDependentsResponse, kind: :request},
      {name: :list_service_level_objective_exclusion_windows, input: ListServiceLevelObjectiveExclusionWindowsRequest, output: ListServiceLevelObjectiveExclusionWindowsResponse, kind: :request},
      {name: :list_service_operations, input: ListServiceOperationsRequest, output: ListServiceOperationsResponse, kind: :request},
      {name: :list_services, input: ListServicesRequest, output: ListServicesResponse, kind: :request},
      {name: :list_service_states, input: ListServiceStatesRequest, output: ListServiceStatesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_grouping_configuration, input: PutGroupingConfigurationRequest, output: PutGroupingConfigurationResponse, kind: :request},
      {name: :report_instrumentation_configuration_status, input: ReportInstrumentationConfigurationStatusRequest, output: ReportInstrumentationConfigurationStatusResponse, kind: :request},
      {name: :start_discovery, input: StartDiscoveryRequest, output: StartDiscoveryResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_service_level_objective, input: CreateServiceLevelObjectiveRequest, output: CreateServiceLevelObjectiveResponse, kind: :request},
      {name: :get_service_level_objective, input: GetServiceLevelObjectiveRequest, output: GetServiceLevelObjectiveResponse, kind: :request},
      {name: :update_service_level_objective, input: UpdateServiceLevelObjectiveRequest, output: UpdateServiceLevelObjectiveResponse, kind: :request},
      {name: :delete_service_level_objective, input: DeleteServiceLevelObjectiveRequest, output: DeleteServiceLevelObjectiveResponse, kind: :request},
      {name: :list_service_level_objectives, input: ListServiceLevelObjectivesRequest, output: ListServiceLevelObjectivesResponse, kind: :request},
    }
  end
end
