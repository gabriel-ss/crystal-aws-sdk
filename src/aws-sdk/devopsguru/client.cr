require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::DevOpsGuru
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("devops-guru", config, sdk_id: "DevOps Guru")
    end

    # Adds a notification channel to DevOps Guru. A notification channel is
    # used to notify you 			about important DevOps Guru events, such as when
    # an insight is generated.
    #
    # If you use an Amazon SNS topic in another account, you must attach a
    # policy to it that grants DevOps Guru permission 				to send it
    # notifications. DevOps Guru adds the required policy on your behalf to
    # send notifications using Amazon SNS in your account. DevOps Guru only
    # supports standard SNS topics. 				For more information, see
    # [Permissions 				for Amazon SNS
    # topics](https://docs.aws.amazon.com/devops-guru/latest/userguide/sns-required-permissions.html).
    #
    # If you use an Amazon SNS topic that is encrypted by an Amazon Web
    # Services Key Management Service customer-managed key (CMK), then you
    # must add permissions 				to the CMK. For more information, see
    # [Permissions for 				Amazon Web Services KMS–encrypted Amazon SNS
    # topics](https://docs.aws.amazon.com/devops-guru/latest/userguide/sns-kms-permissions.html).
    rest_operation add_notification_channel, "AddNotificationChannel", ::AWS::DevOpsGuru::AddNotificationChannelRequest, ::AWS::DevOpsGuru::AddNotificationChannelResponse, "PUT", "/channels",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes the insight along with the associated anomalies, events and
    # recommendations.
    rest_operation delete_insight, "DeleteInsight", ::AWS::DevOpsGuru::DeleteInsightRequest, ::AWS::DevOpsGuru::DeleteInsightResponse, "DELETE", "/insights/{Id}", path_shape: "DeleteInsightRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the number of open reactive insights, the number of open
    # proactive insights, 			and the number of metrics analyzed in your
    # Amazon Web Services account. Use these numbers to gauge the 			health
    # of operations in your Amazon Web Services account.
    rest_operation describe_account_health, "DescribeAccountHealth", ::AWS::DevOpsGuru::DescribeAccountHealthRequest, ::AWS::DevOpsGuru::DescribeAccountHealthResponse, "GET", "/accounts/health",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # For the time range passed in, returns the number of open reactive
    # insight that were 			created, the number of open proactive insights
    # that were created, and the Mean Time to Recover (MTTR) for all
    # 			closed reactive insights.
    rest_operation describe_account_overview, "DescribeAccountOverview", ::AWS::DevOpsGuru::DescribeAccountOverviewRequest, ::AWS::DevOpsGuru::DescribeAccountOverviewResponse, "POST", "/accounts/overview",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns details about an anomaly that you specify using its ID.
    rest_operation describe_anomaly, "DescribeAnomaly", ::AWS::DevOpsGuru::DescribeAnomalyRequest, ::AWS::DevOpsGuru::DescribeAnomalyResponse, "GET", "/anomalies/{Id}", path_shape: "DescribeAnomalyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the integration status of services that are integrated with
    # DevOps Guru as Consumer 			via EventBridge. The one service that can
    # be integrated with DevOps Guru is Amazon CodeGuru 			Profiler, which
    # can produce proactive recommendations which can be stored and viewed
    # in 			DevOps Guru.
    rest_operation describe_event_sources_config, "DescribeEventSourcesConfig", ::AWS::DevOpsGuru::DescribeEventSourcesConfigRequest, ::AWS::DevOpsGuru::DescribeEventSourcesConfigResponse, "POST", "/event-sources",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns the most recent feedback submitted in the current Amazon Web
    # Services account and Region.
    rest_operation describe_feedback, "DescribeFeedback", ::AWS::DevOpsGuru::DescribeFeedbackRequest, ::AWS::DevOpsGuru::DescribeFeedbackResponse, "POST", "/feedback",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns details about an insight that you specify using its ID.
    rest_operation describe_insight, "DescribeInsight", ::AWS::DevOpsGuru::DescribeInsightRequest, ::AWS::DevOpsGuru::DescribeInsightResponse, "GET", "/insights/{Id}", path_shape: "DescribeInsightRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns active insights, predictive insights, and resource hours
    # analyzed in last 			hour.
    rest_operation describe_organization_health, "DescribeOrganizationHealth", ::AWS::DevOpsGuru::DescribeOrganizationHealthRequest, ::AWS::DevOpsGuru::DescribeOrganizationHealthResponse, "POST", "/organization/health",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns an overview of your organization's history based on the
    # specified time range. 			The overview includes the total reactive and
    # proactive insights.
    rest_operation describe_organization_overview, "DescribeOrganizationOverview", ::AWS::DevOpsGuru::DescribeOrganizationOverviewRequest, ::AWS::DevOpsGuru::DescribeOrganizationOverviewResponse, "POST", "/organization/overview",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Provides an overview of your system's health. If additional member
    # accounts are part 			of your organization, you can filter those
    # accounts using the `AccountIds` 			field.
    rest_operation describe_organization_resource_collection_health, "DescribeOrganizationResourceCollectionHealth", ::AWS::DevOpsGuru::DescribeOrganizationResourceCollectionHealthRequest, ::AWS::DevOpsGuru::DescribeOrganizationResourceCollectionHealthResponse, "POST", "/organization/health/resource-collection",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns the number of open proactive insights, open reactive insights,
    # and the Mean Time to Recover (MTTR) 			for all closed insights in
    # resource collections in your account. You specify the type of
    # 			Amazon Web Services resources collection. The two types of Amazon
    # Web Services resource collections supported are Amazon Web Services
    # CloudFormation stacks and Amazon Web Services resources that contain
    # the same Amazon Web Services tag. DevOps Guru can be configured to
    # analyze 	the Amazon Web Services resources that are defined in the
    # stacks or that are tagged using the same tag *key*. You can specify up
    # to 500 Amazon Web Services CloudFormation stacks.
    rest_operation describe_resource_collection_health, "DescribeResourceCollectionHealth", ::AWS::DevOpsGuru::DescribeResourceCollectionHealthRequest, ::AWS::DevOpsGuru::DescribeResourceCollectionHealthResponse, "GET", "/accounts/health/resource-collection/{ResourceCollectionType}", path_shape: "DescribeResourceCollectionHealthRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns the integration status of services that are integrated with
    # DevOps Guru. 			The one service that can be integrated with DevOps
    # Guru 	is Amazon Web Services Systems Manager, which can be used to
    # create an OpsItem for each generated insight.
    rest_operation describe_service_integration, "DescribeServiceIntegration", ::AWS::DevOpsGuru::DescribeServiceIntegrationRequest, ::AWS::DevOpsGuru::DescribeServiceIntegrationResponse, "GET", "/service-integrations",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns an estimate of the monthly cost for DevOps Guru to analyze
    # your Amazon Web Services resources. 			For more information, 			see
    # [Estimate your 			Amazon DevOps Guru
    # costs](https://docs.aws.amazon.com/devops-guru/latest/userguide/cost-estimate.html)
    # and 			[Amazon DevOps Guru
    # pricing](http://aws.amazon.com/devops-guru/pricing/).
    rest_operation get_cost_estimation, "GetCostEstimation", ::AWS::DevOpsGuru::GetCostEstimationRequest, ::AWS::DevOpsGuru::GetCostEstimationResponse, "GET", "/cost-estimation",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns lists Amazon Web Services resources that are of the specified
    # resource collection type. 			The two types of Amazon Web Services
    # resource collections supported are Amazon Web Services CloudFormation
    # stacks and Amazon Web Services resources that contain the same Amazon
    # Web Services tag. DevOps Guru can be configured to analyze 	the Amazon
    # Web Services resources that are defined in the stacks or that are
    # tagged using the same tag *key*. You can specify up to 500 Amazon Web
    # Services CloudFormation stacks.
    rest_operation get_resource_collection, "GetResourceCollection", ::AWS::DevOpsGuru::GetResourceCollectionRequest, ::AWS::DevOpsGuru::GetResourceCollectionResponse, "GET", "/resource-collections/{ResourceCollectionType}", path_shape: "GetResourceCollectionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of the anomalies that belong to an insight that you
    # specify using its 			ID.
    rest_operation list_anomalies_for_insight, "ListAnomaliesForInsight", ::AWS::DevOpsGuru::ListAnomaliesForInsightRequest, ::AWS::DevOpsGuru::ListAnomaliesForInsightResponse, "POST", "/anomalies/insight/{InsightId}", path_shape: "ListAnomaliesForInsightRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the list of log groups that contain log anomalies.
    rest_operation list_anomalous_log_groups, "ListAnomalousLogGroups", ::AWS::DevOpsGuru::ListAnomalousLogGroupsRequest, ::AWS::DevOpsGuru::ListAnomalousLogGroupsResponse, "POST", "/list-log-anomalies",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of the events emitted by the resources that are
    # evaluated by DevOps Guru. 			You can use filters to specify which
    # events are returned.
    rest_operation list_events, "ListEvents", ::AWS::DevOpsGuru::ListEventsRequest, ::AWS::DevOpsGuru::ListEventsResponse, "POST", "/events",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of insights in your Amazon Web Services account. You
    # can specify which insights are 			returned by their start time and
    # status (`ONGOING`, `CLOSED`, or 				`ANY`).
    rest_operation list_insights, "ListInsights", ::AWS::DevOpsGuru::ListInsightsRequest, ::AWS::DevOpsGuru::ListInsightsResponse, "POST", "/insights",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns the list of all log groups that are being monitored and tagged
    # by DevOps Guru.
    rest_operation list_monitored_resources, "ListMonitoredResources", ::AWS::DevOpsGuru::ListMonitoredResourcesRequest, ::AWS::DevOpsGuru::ListMonitoredResourcesResponse, "POST", "/monitoredResources",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of notification channels configured for DevOps Guru.
    # Each notification 			channel is used to notify you when DevOps Guru
    # generates an insight that contains information 			about how to improve
    # your operations. The one 	supported notification channel is Amazon
    # Simple Notification Service (Amazon SNS).
    rest_operation list_notification_channels, "ListNotificationChannels", ::AWS::DevOpsGuru::ListNotificationChannelsRequest, ::AWS::DevOpsGuru::ListNotificationChannelsResponse, "POST", "/channels",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of insights associated with the account or OU Id.
    rest_operation list_organization_insights, "ListOrganizationInsights", ::AWS::DevOpsGuru::ListOrganizationInsightsRequest, ::AWS::DevOpsGuru::ListOrganizationInsightsResponse, "POST", "/organization/insights",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of a specified insight's recommendations. Each
    # recommendation includes 			a list of related metrics and a list of
    # related events.
    rest_operation list_recommendations, "ListRecommendations", ::AWS::DevOpsGuru::ListRecommendationsRequest, ::AWS::DevOpsGuru::ListRecommendationsResponse, "POST", "/recommendations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Collects customer feedback about the specified insight.
    rest_operation put_feedback, "PutFeedback", ::AWS::DevOpsGuru::PutFeedbackRequest, ::AWS::DevOpsGuru::PutFeedbackResponse, "PUT", "/feedback",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes a notification channel from DevOps Guru. A notification
    # channel is used to notify 			you when DevOps Guru generates an insight
    # that contains information about how to improve your 			operations.
    rest_operation remove_notification_channel, "RemoveNotificationChannel", ::AWS::DevOpsGuru::RemoveNotificationChannelRequest, ::AWS::DevOpsGuru::RemoveNotificationChannelResponse, "DELETE", "/channels/{Id}", path_shape: "RemoveNotificationChannelRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of insights in your Amazon Web Services account. You
    # can specify which insights are 			returned by their start time, one or
    # more statuses (`ONGOING` or `CLOSED`), one or more severities
    # 				(`LOW`, `MEDIUM`, and `HIGH`), and type 				(`REACTIVE` or
    # `PROACTIVE`).
    #
    # Use the `Filters` parameter to specify status and severity search
    # 			parameters. Use the `Type` parameter to specify `REACTIVE` or
    # 				`PROACTIVE` in your search.
    rest_operation search_insights, "SearchInsights", ::AWS::DevOpsGuru::SearchInsightsRequest, ::AWS::DevOpsGuru::SearchInsightsResponse, "POST", "/insights/search",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of insights in your organization. You can specify which
    # insights are 			returned by their start time, one or more statuses
    # (`ONGOING`, 				`CLOSED`, and `CLOSED`), one or more severities
    # 				(`LOW`, `MEDIUM`, and `HIGH`), and type 				(`REACTIVE` or
    # `PROACTIVE`).
    #
    # Use the `Filters` parameter to specify status and severity search
    # 			parameters. Use the `Type` parameter to specify `REACTIVE` or
    # 				`PROACTIVE` in your search.
    rest_operation search_organization_insights, "SearchOrganizationInsights", ::AWS::DevOpsGuru::SearchOrganizationInsightsRequest, ::AWS::DevOpsGuru::SearchOrganizationInsightsResponse, "POST", "/organization/insights/search",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Starts the creation of an estimate of the monthly cost to analyze your
    # Amazon Web Services 			resources.
    rest_operation start_cost_estimation, "StartCostEstimation", ::AWS::DevOpsGuru::StartCostEstimationRequest, ::AWS::DevOpsGuru::StartCostEstimationResponse, "PUT", "/cost-estimation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Enables or disables integration with a service that can be integrated
    # with DevOps Guru. The 			one service that can be integrated with
    # DevOps Guru is Amazon CodeGuru Profiler, which 			can produce
    # proactive recommendations which can be stored and viewed in DevOps
    # Guru.
    rest_operation update_event_sources_config, "UpdateEventSourcesConfig", ::AWS::DevOpsGuru::UpdateEventSourcesConfigRequest, ::AWS::DevOpsGuru::UpdateEventSourcesConfigResponse, "PUT", "/event-sources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates the collection of resources that DevOps Guru analyzes. 			The
    # two types of Amazon Web Services resource collections supported are
    # Amazon Web Services CloudFormation stacks and Amazon Web Services
    # resources that contain the same Amazon Web Services tag. DevOps Guru
    # can be configured to analyze 	the Amazon Web Services resources that
    # are defined in the stacks or that are tagged using the same tag *key*.
    # You can specify up to 500 Amazon Web Services CloudFormation stacks.
    # This method also creates the IAM role required for 			you to use
    # DevOps Guru.
    rest_operation update_resource_collection, "UpdateResourceCollection", ::AWS::DevOpsGuru::UpdateResourceCollectionRequest, ::AWS::DevOpsGuru::UpdateResourceCollectionResponse, "PUT", "/resource-collections",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Enables or disables integration with a service that can be integrated
    # with DevOps Guru. The 			one service that can be integrated with
    # DevOps Guru is Amazon Web Services Systems Manager, which can be used
    # to create 			an OpsItem for each generated insight.
    rest_operation update_service_integration, "UpdateServiceIntegration", ::AWS::DevOpsGuru::UpdateServiceIntegrationRequest, ::AWS::DevOpsGuru::UpdateServiceIntegrationResponse, "PUT", "/service-integrations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    def describe_organization_resource_collection_health_pages(input : DescribeOrganizationResourceCollectionHealthRequest) : ::Iterator(DescribeOrganizationResourceCollectionHealthResponse)
      Paginators::DescribeOrganizationResourceCollectionHealth.new(self, input)
    end

    define_kwargs_overload(:describe_organization_resource_collection_health_pages, DescribeOrganizationResourceCollectionHealthRequest, ::Iterator(DescribeOrganizationResourceCollectionHealthResponse))

    def describe_resource_collection_health_pages(input : DescribeResourceCollectionHealthRequest) : ::Iterator(DescribeResourceCollectionHealthResponse)
      Paginators::DescribeResourceCollectionHealth.new(self, input)
    end

    define_kwargs_overload(:describe_resource_collection_health_pages, DescribeResourceCollectionHealthRequest, ::Iterator(DescribeResourceCollectionHealthResponse))

    def get_cost_estimation_pages(input : GetCostEstimationRequest) : ::Iterator(GetCostEstimationResponse)
      Paginators::GetCostEstimation.new(self, input)
    end

    define_kwargs_overload(:get_cost_estimation_pages, GetCostEstimationRequest, ::Iterator(GetCostEstimationResponse))

    def get_cost_estimation_each_item(input : GetCostEstimationRequest) : ::Iterator(ServiceResourceCost)
      get_cost_estimation_pages(input).flat_map do |page|
        page.costs || ::Array(ServiceResourceCost?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_cost_estimation_each_item, GetCostEstimationRequest, ::Iterator(ServiceResourceCost))

    def get_resource_collection_pages(input : GetResourceCollectionRequest) : ::Iterator(GetResourceCollectionResponse)
      Paginators::GetResourceCollection.new(self, input)
    end

    define_kwargs_overload(:get_resource_collection_pages, GetResourceCollectionRequest, ::Iterator(GetResourceCollectionResponse))

    def list_anomalies_for_insight_pages(input : ListAnomaliesForInsightRequest) : ::Iterator(ListAnomaliesForInsightResponse)
      Paginators::ListAnomaliesForInsight.new(self, input)
    end

    define_kwargs_overload(:list_anomalies_for_insight_pages, ListAnomaliesForInsightRequest, ::Iterator(ListAnomaliesForInsightResponse))

    def list_anomalous_log_groups_pages(input : ListAnomalousLogGroupsRequest) : ::Iterator(ListAnomalousLogGroupsResponse)
      Paginators::ListAnomalousLogGroups.new(self, input)
    end

    define_kwargs_overload(:list_anomalous_log_groups_pages, ListAnomalousLogGroupsRequest, ::Iterator(ListAnomalousLogGroupsResponse))

    def list_anomalous_log_groups_each_item(input : ListAnomalousLogGroupsRequest) : ::Iterator(AnomalousLogGroup)
      list_anomalous_log_groups_pages(input).flat_map do |page|
        page.anomalous_log_groups || ::Array(AnomalousLogGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_anomalous_log_groups_each_item, ListAnomalousLogGroupsRequest, ::Iterator(AnomalousLogGroup))

    def list_events_pages(input : ListEventsRequest) : ::Iterator(ListEventsResponse)
      Paginators::ListEvents.new(self, input)
    end

    define_kwargs_overload(:list_events_pages, ListEventsRequest, ::Iterator(ListEventsResponse))

    def list_events_each_item(input : ListEventsRequest) : ::Iterator(Event)
      list_events_pages(input).flat_map do |page|
        page.events || ::Array(Event?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_events_each_item, ListEventsRequest, ::Iterator(Event))

    def list_insights_pages(input : ListInsightsRequest) : ::Iterator(ListInsightsResponse)
      Paginators::ListInsights.new(self, input)
    end

    define_kwargs_overload(:list_insights_pages, ListInsightsRequest, ::Iterator(ListInsightsResponse))

    def list_monitored_resources_pages(input : ListMonitoredResourcesRequest) : ::Iterator(ListMonitoredResourcesResponse)
      Paginators::ListMonitoredResources.new(self, input)
    end

    define_kwargs_overload(:list_monitored_resources_pages, ListMonitoredResourcesRequest, ::Iterator(ListMonitoredResourcesResponse))

    def list_monitored_resources_each_item(input : ListMonitoredResourcesRequest) : ::Iterator(MonitoredResourceIdentifier)
      list_monitored_resources_pages(input).flat_map do |page|
        page.monitored_resource_identifiers || ::Array(MonitoredResourceIdentifier?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_monitored_resources_each_item, ListMonitoredResourcesRequest, ::Iterator(MonitoredResourceIdentifier))

    def list_notification_channels_pages(input : ListNotificationChannelsRequest) : ::Iterator(ListNotificationChannelsResponse)
      Paginators::ListNotificationChannels.new(self, input)
    end

    define_kwargs_overload(:list_notification_channels_pages, ListNotificationChannelsRequest, ::Iterator(ListNotificationChannelsResponse))

    def list_notification_channels_each_item(input : ListNotificationChannelsRequest) : ::Iterator(NotificationChannel)
      list_notification_channels_pages(input).flat_map do |page|
        page.channels || ::Array(NotificationChannel?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notification_channels_each_item, ListNotificationChannelsRequest, ::Iterator(NotificationChannel))

    def list_organization_insights_pages(input : ListOrganizationInsightsRequest) : ::Iterator(ListOrganizationInsightsResponse)
      Paginators::ListOrganizationInsights.new(self, input)
    end

    define_kwargs_overload(:list_organization_insights_pages, ListOrganizationInsightsRequest, ::Iterator(ListOrganizationInsightsResponse))

    def list_recommendations_pages(input : ListRecommendationsRequest) : ::Iterator(ListRecommendationsResponse)
      Paginators::ListRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_recommendations_pages, ListRecommendationsRequest, ::Iterator(ListRecommendationsResponse))

    def list_recommendations_each_item(input : ListRecommendationsRequest) : ::Iterator(Recommendation)
      list_recommendations_pages(input).flat_map do |page|
        page.recommendations || ::Array(Recommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommendations_each_item, ListRecommendationsRequest, ::Iterator(Recommendation))

    def search_insights_pages(input : SearchInsightsRequest) : ::Iterator(SearchInsightsResponse)
      Paginators::SearchInsights.new(self, input)
    end

    define_kwargs_overload(:search_insights_pages, SearchInsightsRequest, ::Iterator(SearchInsightsResponse))

    def search_organization_insights_pages(input : SearchOrganizationInsightsRequest) : ::Iterator(SearchOrganizationInsightsResponse)
      Paginators::SearchOrganizationInsights.new(self, input)
    end

    define_kwargs_overload(:search_organization_insights_pages, SearchOrganizationInsightsRequest, ::Iterator(SearchOrganizationInsightsResponse))
    OPERATIONS = {
      {name: :add_notification_channel, input: AddNotificationChannelRequest, output: AddNotificationChannelResponse, kind: :request},
      {name: :delete_insight, input: DeleteInsightRequest, output: DeleteInsightResponse, kind: :request},
      {name: :describe_account_health, input: DescribeAccountHealthRequest, output: DescribeAccountHealthResponse, kind: :request},
      {name: :describe_account_overview, input: DescribeAccountOverviewRequest, output: DescribeAccountOverviewResponse, kind: :request},
      {name: :describe_anomaly, input: DescribeAnomalyRequest, output: DescribeAnomalyResponse, kind: :request},
      {name: :describe_event_sources_config, input: DescribeEventSourcesConfigRequest, output: DescribeEventSourcesConfigResponse, kind: :request},
      {name: :describe_feedback, input: DescribeFeedbackRequest, output: DescribeFeedbackResponse, kind: :request},
      {name: :describe_insight, input: DescribeInsightRequest, output: DescribeInsightResponse, kind: :request},
      {name: :describe_organization_health, input: DescribeOrganizationHealthRequest, output: DescribeOrganizationHealthResponse, kind: :request},
      {name: :describe_organization_overview, input: DescribeOrganizationOverviewRequest, output: DescribeOrganizationOverviewResponse, kind: :request},
      {name: :describe_organization_resource_collection_health, input: DescribeOrganizationResourceCollectionHealthRequest, output: DescribeOrganizationResourceCollectionHealthResponse, kind: :request},
      {name: :describe_resource_collection_health, input: DescribeResourceCollectionHealthRequest, output: DescribeResourceCollectionHealthResponse, kind: :request},
      {name: :describe_service_integration, input: DescribeServiceIntegrationRequest, output: DescribeServiceIntegrationResponse, kind: :request},
      {name: :get_cost_estimation, input: GetCostEstimationRequest, output: GetCostEstimationResponse, kind: :request},
      {name: :get_resource_collection, input: GetResourceCollectionRequest, output: GetResourceCollectionResponse, kind: :request},
      {name: :list_anomalies_for_insight, input: ListAnomaliesForInsightRequest, output: ListAnomaliesForInsightResponse, kind: :request},
      {name: :list_anomalous_log_groups, input: ListAnomalousLogGroupsRequest, output: ListAnomalousLogGroupsResponse, kind: :request},
      {name: :list_events, input: ListEventsRequest, output: ListEventsResponse, kind: :request},
      {name: :list_insights, input: ListInsightsRequest, output: ListInsightsResponse, kind: :request},
      {name: :list_monitored_resources, input: ListMonitoredResourcesRequest, output: ListMonitoredResourcesResponse, kind: :request},
      {name: :list_notification_channels, input: ListNotificationChannelsRequest, output: ListNotificationChannelsResponse, kind: :request},
      {name: :list_organization_insights, input: ListOrganizationInsightsRequest, output: ListOrganizationInsightsResponse, kind: :request},
      {name: :list_recommendations, input: ListRecommendationsRequest, output: ListRecommendationsResponse, kind: :request},
      {name: :put_feedback, input: PutFeedbackRequest, output: PutFeedbackResponse, kind: :request},
      {name: :remove_notification_channel, input: RemoveNotificationChannelRequest, output: RemoveNotificationChannelResponse, kind: :request},
      {name: :search_insights, input: SearchInsightsRequest, output: SearchInsightsResponse, kind: :request},
      {name: :search_organization_insights, input: SearchOrganizationInsightsRequest, output: SearchOrganizationInsightsResponse, kind: :request},
      {name: :start_cost_estimation, input: StartCostEstimationRequest, output: StartCostEstimationResponse, kind: :request},
      {name: :update_event_sources_config, input: UpdateEventSourcesConfigRequest, output: UpdateEventSourcesConfigResponse, kind: :request},
      {name: :update_resource_collection, input: UpdateResourceCollectionRequest, output: UpdateResourceCollectionResponse, kind: :request},
      {name: :update_service_integration, input: UpdateServiceIntegrationRequest, output: UpdateServiceIntegrationResponse, kind: :request},
    }
  end
end
