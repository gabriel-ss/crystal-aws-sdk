require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ApplicationDiscoveryService
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSPoseidonService_V2015_11_01", "discovery", "1.1", config, sdk_id: "Application Discovery Service")
    end

    # Associates one or more configuration items with an application.
    json_operation associate_configuration_items_to_application, "AssociateConfigurationItemsToApplication", ::AWS::ApplicationDiscoveryService::AssociateConfigurationItemsToApplicationRequest, ::AWS::ApplicationDiscoveryService::AssociateConfigurationItemsToApplicationResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException]

    # Deletes one or more agents or collectors as specified by ID. Deleting
    # an agent or collector does not delete the previously discovered data.
    # To delete the data collected, use `StartBatchDeleteConfigurationTask`.
    json_operation batch_delete_agents, "BatchDeleteAgents", ::AWS::ApplicationDiscoveryService::BatchDeleteAgentsRequest, ::AWS::ApplicationDiscoveryService::BatchDeleteAgentsResponse,
      errors: [AuthorizationErrorException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException]

    # Deletes one or more import tasks, each identified by their import ID.
    # Each import task has a number of records that can identify servers or
    # applications.
    #
    # Amazon Web Services Application Discovery Service has built-in
    # matching logic that will identify when discovered servers match
    # existing entries that you've previously discovered, the information
    # for the already-existing discovered server is updated. When you delete
    # an import task that contains records that were used to match, the
    # information in those matched records that comes from the deleted
    # records will also be deleted.
    json_operation batch_delete_import_data, "BatchDeleteImportData", ::AWS::ApplicationDiscoveryService::BatchDeleteImportDataRequest, ::AWS::ApplicationDiscoveryService::BatchDeleteImportDataResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException]

    # Creates an application with the given name and description.
    json_operation create_application, "CreateApplication", ::AWS::ApplicationDiscoveryService::CreateApplicationRequest, ::AWS::ApplicationDiscoveryService::CreateApplicationResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException]

    # Creates one or more tags for configuration items. Tags are metadata
    # that help you categorize IT assets. This API accepts a list of
    # multiple configuration items.
    #
    # **Important:**
    #
    # Do not store sensitive information (like personal data) in tags.
    json_operation create_tags, "CreateTags", ::AWS::ApplicationDiscoveryService::CreateTagsRequest, ::AWS::ApplicationDiscoveryService::CreateTagsResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ResourceNotFoundException, ServerInternalErrorException]

    # Deletes a list of applications and their associations with
    # configuration items.
    json_operation delete_applications, "DeleteApplications", ::AWS::ApplicationDiscoveryService::DeleteApplicationsRequest, ::AWS::ApplicationDiscoveryService::DeleteApplicationsResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException]

    # Deletes the association between configuration items and one or more
    # tags. This API accepts a list of multiple configuration items.
    json_operation delete_tags, "DeleteTags", ::AWS::ApplicationDiscoveryService::DeleteTagsRequest, ::AWS::ApplicationDiscoveryService::DeleteTagsResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ResourceNotFoundException, ServerInternalErrorException]

    # Lists agents or collectors as specified by ID or other filters. All
    # agents/collectors associated with your user can be listed if you call
    # `DescribeAgents` as is without passing any parameters.
    json_operation describe_agents, "DescribeAgents", ::AWS::ApplicationDiscoveryService::DescribeAgentsRequest, ::AWS::ApplicationDiscoveryService::DescribeAgentsResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException],
      traits: {response_contains_sensitive: true}

    # Takes a unique deletion task identifier as input and returns metadata
    # about a configuration deletion task.
    json_operation describe_batch_delete_configuration_task, "DescribeBatchDeleteConfigurationTask", ::AWS::ApplicationDiscoveryService::DescribeBatchDeleteConfigurationTaskRequest, ::AWS::ApplicationDiscoveryService::DescribeBatchDeleteConfigurationTaskResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterValueException, ServerInternalErrorException]

    # Retrieves attributes for a list of configuration item IDs.
    #
    # **Note:**
    #
    # All of the supplied IDs must be for the same asset type from one of
    # the following:
    #
    # - server
    # - application
    # - process
    # - connection
    #
    # Output fields are specific to the asset type specified. For example,
    # the output for a *server* configuration item includes a list of
    # attributes about the server, such as host name, operating system,
    # number of network cards, etc.
    #
    # For a complete list of outputs for each asset type, see [Using the
    # DescribeConfigurations
    # Action](https://docs.aws.amazon.com/application-discovery/latest/userguide/discovery-api-queries.html#DescribeConfigurations)
    # in the *Amazon Web Services Application Discovery Service User Guide*.
    json_operation describe_configurations, "DescribeConfigurations", ::AWS::ApplicationDiscoveryService::DescribeConfigurationsRequest, ::AWS::ApplicationDiscoveryService::DescribeConfigurationsResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException]

    # Lists exports as specified by ID. All continuous exports associated
    # with your user can be listed if you call `DescribeContinuousExports`
    # as is without passing any parameters.
    json_operation describe_continuous_exports, "DescribeContinuousExports", ::AWS::ApplicationDiscoveryService::DescribeContinuousExportsRequest, ::AWS::ApplicationDiscoveryService::DescribeContinuousExportsResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, OperationNotPermittedException, ResourceNotFoundException, ServerInternalErrorException]

    # **Deprecated.**
    #
    # `DescribeExportConfigurations` is deprecated. Use
    # [DescribeExportTasks](https://docs.aws.amazon.com/application-discovery/latest/APIReference/API_DescribeExportTasks.html),
    # instead.
    @[Deprecated("deprecated")]
    json_operation describe_export_configurations, "DescribeExportConfigurations", ::AWS::ApplicationDiscoveryService::DescribeExportConfigurationsRequest, ::AWS::ApplicationDiscoveryService::DescribeExportConfigurationsResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ResourceNotFoundException, ServerInternalErrorException]

    # Retrieve status of one or more export tasks. You can retrieve the
    # status of up to 100 export tasks.
    json_operation describe_export_tasks, "DescribeExportTasks", ::AWS::ApplicationDiscoveryService::DescribeExportTasksRequest, ::AWS::ApplicationDiscoveryService::DescribeExportTasksResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException]

    # Returns an array of import tasks for your account, including status
    # information, times, IDs, the Amazon S3 Object URL for the import file,
    # and more.
    json_operation describe_import_tasks, "DescribeImportTasks", ::AWS::ApplicationDiscoveryService::DescribeImportTasksRequest, ::AWS::ApplicationDiscoveryService::DescribeImportTasksResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException]

    # Retrieves a list of configuration items that have tags as specified by
    # the key-value pairs, name and value, passed to the optional parameter
    # `filters`.
    #
    # There are three valid tag filter names:
    #
    # - tagKey
    # - tagValue
    # - configurationId
    #
    # Also, all configuration items associated with your user that have tags
    # can be listed if you call `DescribeTags` as is without passing any
    # parameters.
    json_operation describe_tags, "DescribeTags", ::AWS::ApplicationDiscoveryService::DescribeTagsRequest, ::AWS::ApplicationDiscoveryService::DescribeTagsResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ResourceNotFoundException, ServerInternalErrorException]

    # Disassociates one or more configuration items from an application.
    json_operation disassociate_configuration_items_from_application, "DisassociateConfigurationItemsFromApplication", ::AWS::ApplicationDiscoveryService::DisassociateConfigurationItemsFromApplicationRequest, ::AWS::ApplicationDiscoveryService::DisassociateConfigurationItemsFromApplicationResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException]

    # **Deprecated.**
    #
    # Deprecated. Use `StartExportTask` instead.
    #
    # Exports all discovered configuration data to an Amazon S3 bucket or an
    # application that enables you to view and evaluate the data. Data
    # includes tags and tag associations, processes, connections, servers,
    # and system performance. This API returns an export ID that you can
    # query using the *DescribeExportConfigurations* API. The system imposes
    # a limit of two configuration exports in six hours.
    @[Deprecated("deprecated")]
    json_operation export_configurations, "ExportConfigurations", nil, ::AWS::ApplicationDiscoveryService::ExportConfigurationsResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, OperationNotPermittedException, ServerInternalErrorException]

    # Retrieves a short summary of discovered assets.
    #
    # This API operation takes no request parameters and is called as is at
    # the command prompt as shown in the example.
    json_operation get_discovery_summary, "GetDiscoverySummary", ::AWS::ApplicationDiscoveryService::GetDiscoverySummaryRequest, ::AWS::ApplicationDiscoveryService::GetDiscoverySummaryResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException]

    # Retrieves a list of configuration items as specified by the value
    # passed to the required parameter `configurationType`. Optional
    # filtering may be applied to refine search results.
    json_operation list_configurations, "ListConfigurations", ::AWS::ApplicationDiscoveryService::ListConfigurationsRequest, ::AWS::ApplicationDiscoveryService::ListConfigurationsResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ResourceNotFoundException, ServerInternalErrorException]

    # Retrieves a list of servers that are one network hop away from a
    # specified server.
    json_operation list_server_neighbors, "ListServerNeighbors", ::AWS::ApplicationDiscoveryService::ListServerNeighborsRequest, ::AWS::ApplicationDiscoveryService::ListServerNeighborsResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException]

    # Takes a list of configurationId as input and starts an asynchronous
    # deletion task to remove the configurationItems. Returns a unique
    # deletion task identifier.
    json_operation start_batch_delete_configuration_task, "StartBatchDeleteConfigurationTask", ::AWS::ApplicationDiscoveryService::StartBatchDeleteConfigurationTaskRequest, ::AWS::ApplicationDiscoveryService::StartBatchDeleteConfigurationTaskResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, LimitExceededException, OperationNotPermittedException, ServerInternalErrorException]

    # Start the continuous flow of agent's discovered data into Amazon
    # Athena.
    json_operation start_continuous_export, "StartContinuousExport", ::AWS::ApplicationDiscoveryService::StartContinuousExportRequest, ::AWS::ApplicationDiscoveryService::StartContinuousExportResponse,
      errors: [AuthorizationErrorException, ConflictErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, OperationNotPermittedException, ResourceInUseException, ServerInternalErrorException]

    # Instructs the specified agents to start collecting data.
    json_operation start_data_collection_by_agent_ids, "StartDataCollectionByAgentIds", ::AWS::ApplicationDiscoveryService::StartDataCollectionByAgentIdsRequest, ::AWS::ApplicationDiscoveryService::StartDataCollectionByAgentIdsResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException]

    # Begins the export of a discovered data report to an Amazon S3 bucket
    # managed by Amazon Web Services.
    #
    # **Note:**
    #
    # Exports might provide an estimate of fees and savings based on certain
    # information that you provide. Fee estimates do not include any taxes
    # that might apply. Your actual fees and savings depend on a variety of
    # factors, including your actual usage of Amazon Web Services services,
    # which might vary from the estimates provided in this report.
    #
    # If you do not specify `preferences` or `agentIds` in the filter, a
    # summary of all servers, applications, tags, and performance is
    # generated. This data is an aggregation of all server data collected
    # through on-premises tooling, file import, application grouping and
    # applying tags.
    #
    # If you specify `agentIds` in a filter, the task exports up to 72 hours
    # of detailed data collected by the identified Application Discovery
    # Agent, including network, process, and performance details. A time
    # range for exported agent data may be set by using `startTime` and
    # `endTime`. Export of detailed agent data is limited to five
    # concurrently running exports. Export of detailed agent data is limited
    # to two exports per day.
    #
    # If you enable `ec2RecommendationsPreferences` in `preferences` , an
    # Amazon EC2 instance matching the characteristics of each server in
    # Application Discovery Service is generated. Changing the attributes of
    # the `ec2RecommendationsPreferences` changes the criteria of the
    # recommendation.
    json_operation start_export_task, "StartExportTask", ::AWS::ApplicationDiscoveryService::StartExportTaskRequest, ::AWS::ApplicationDiscoveryService::StartExportTaskResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, OperationNotPermittedException, ServerInternalErrorException]

    # Starts an import task, which allows you to import details of your
    # on-premises environment directly into Amazon Web Services Migration
    # Hub without having to use the Amazon Web Services Application
    # Discovery Service (Application Discovery Service) tools such as the
    # Amazon Web Services Application Discovery Service Agentless Collector
    # or Application Discovery Agent. This gives you the option to perform
    # migration assessment and planning directly from your imported data,
    # including the ability to group your devices as applications and track
    # their migration status.
    #
    # To start an import request, do this:
    #
    # - Download the specially formatted comma separated value (CSV) import
    #   template, which you can find here:
    #   [https://s3.us-west-2.amazonaws.com/templates-7cffcf56-bd96-4b1c-b45b-a5b42f282e46/import_template.csv](https://s3.us-west-2.amazonaws.com/templates-7cffcf56-bd96-4b1c-b45b-a5b42f282e46/import_template.csv).
    # - Fill out the template with your server and application data.
    # - Upload your import file to an Amazon S3 bucket, and make a note of
    #   it's Object URL. Your import file must be in the CSV format.
    # - Use the console or the `StartImportTask` command with the Amazon Web
    #   Services CLI or one of the Amazon Web Services SDKs to import the
    #   records from your file.
    #
    # For more information, including step-by-step procedures, see
    # [Migration Hub
    # Import](https://docs.aws.amazon.com/application-discovery/latest/userguide/discovery-import.html)
    # in the *Amazon Web Services Application Discovery Service User Guide*.
    #
    # **Note:**
    #
    # There are limits to the number of import tasks you can create (and
    # delete) in an Amazon Web Services account. For more information, see
    # [Amazon Web Services Application Discovery Service
    # Limits](https://docs.aws.amazon.com/application-discovery/latest/userguide/ads_service_limits.html)
    # in the *Amazon Web Services Application Discovery Service User Guide*.
    json_operation start_import_task, "StartImportTask", ::AWS::ApplicationDiscoveryService::StartImportTaskRequest, ::AWS::ApplicationDiscoveryService::StartImportTaskResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ResourceInUseException, ServerInternalErrorException],
      idempotency_token: true

    # Stop the continuous flow of agent's discovered data into Amazon
    # Athena.
    json_operation stop_continuous_export, "StopContinuousExport", ::AWS::ApplicationDiscoveryService::StopContinuousExportRequest, ::AWS::ApplicationDiscoveryService::StopContinuousExportResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, OperationNotPermittedException, ResourceInUseException, ResourceNotFoundException, ServerInternalErrorException]

    # Instructs the specified agents to stop collecting data.
    json_operation stop_data_collection_by_agent_ids, "StopDataCollectionByAgentIds", ::AWS::ApplicationDiscoveryService::StopDataCollectionByAgentIdsRequest, ::AWS::ApplicationDiscoveryService::StopDataCollectionByAgentIdsResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException]

    # Updates metadata about an application.
    json_operation update_application, "UpdateApplication", ::AWS::ApplicationDiscoveryService::UpdateApplicationRequest, ::AWS::ApplicationDiscoveryService::UpdateApplicationResponse,
      errors: [AuthorizationErrorException, HomeRegionNotSetException, InvalidParameterException, InvalidParameterValueException, ServerInternalErrorException]

    def describe_agents_pages(input : DescribeAgentsRequest) : ::Iterator(DescribeAgentsResponse)
      Paginators::DescribeAgents.new(self, input)
    end

    define_kwargs_overload(:describe_agents_pages, DescribeAgentsRequest, ::Iterator(DescribeAgentsResponse))

    def describe_agents_each_item(input : DescribeAgentsRequest) : ::Iterator(AgentInfo)
      describe_agents_pages(input).flat_map do |page|
        page.agents_info || ::Array(AgentInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_agents_each_item, DescribeAgentsRequest, ::Iterator(AgentInfo))

    def describe_continuous_exports_pages(input : DescribeContinuousExportsRequest) : ::Iterator(DescribeContinuousExportsResponse)
      Paginators::DescribeContinuousExports.new(self, input)
    end

    define_kwargs_overload(:describe_continuous_exports_pages, DescribeContinuousExportsRequest, ::Iterator(DescribeContinuousExportsResponse))

    def describe_continuous_exports_each_item(input : DescribeContinuousExportsRequest) : ::Iterator(ContinuousExportDescription)
      describe_continuous_exports_pages(input).flat_map do |page|
        page.descriptions || ::Array(ContinuousExportDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_continuous_exports_each_item, DescribeContinuousExportsRequest, ::Iterator(ContinuousExportDescription))

    def describe_export_configurations_pages(input : DescribeExportConfigurationsRequest) : ::Iterator(DescribeExportConfigurationsResponse)
      Paginators::DescribeExportConfigurations.new(self, input)
    end

    define_kwargs_overload(:describe_export_configurations_pages, DescribeExportConfigurationsRequest, ::Iterator(DescribeExportConfigurationsResponse))

    def describe_export_configurations_each_item(input : DescribeExportConfigurationsRequest) : ::Iterator(ExportInfo)
      describe_export_configurations_pages(input).flat_map do |page|
        page.exports_info || ::Array(ExportInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_export_configurations_each_item, DescribeExportConfigurationsRequest, ::Iterator(ExportInfo))

    def describe_export_tasks_pages(input : DescribeExportTasksRequest) : ::Iterator(DescribeExportTasksResponse)
      Paginators::DescribeExportTasks.new(self, input)
    end

    define_kwargs_overload(:describe_export_tasks_pages, DescribeExportTasksRequest, ::Iterator(DescribeExportTasksResponse))

    def describe_export_tasks_each_item(input : DescribeExportTasksRequest) : ::Iterator(ExportInfo)
      describe_export_tasks_pages(input).flat_map do |page|
        page.exports_info || ::Array(ExportInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_export_tasks_each_item, DescribeExportTasksRequest, ::Iterator(ExportInfo))

    def describe_import_tasks_pages(input : DescribeImportTasksRequest) : ::Iterator(DescribeImportTasksResponse)
      Paginators::DescribeImportTasks.new(self, input)
    end

    define_kwargs_overload(:describe_import_tasks_pages, DescribeImportTasksRequest, ::Iterator(DescribeImportTasksResponse))

    def describe_import_tasks_each_item(input : DescribeImportTasksRequest) : ::Iterator(ImportTask)
      describe_import_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(ImportTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_import_tasks_each_item, DescribeImportTasksRequest, ::Iterator(ImportTask))

    def describe_tags_pages(input : DescribeTagsRequest) : ::Iterator(DescribeTagsResponse)
      Paginators::DescribeTags.new(self, input)
    end

    define_kwargs_overload(:describe_tags_pages, DescribeTagsRequest, ::Iterator(DescribeTagsResponse))

    def describe_tags_each_item(input : DescribeTagsRequest) : ::Iterator(ConfigurationTag)
      describe_tags_pages(input).flat_map do |page|
        page.tags || ::Array(ConfigurationTag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_tags_each_item, DescribeTagsRequest, ::Iterator(ConfigurationTag))

    def list_configurations_pages(input : ListConfigurationsRequest) : ::Iterator(ListConfigurationsResponse)
      Paginators::ListConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_configurations_pages, ListConfigurationsRequest, ::Iterator(ListConfigurationsResponse))

    def list_configurations_each_item(input : ListConfigurationsRequest) : ::Iterator(::Hash(::String, ::String))
      list_configurations_pages(input).flat_map do |page|
        page.configurations || ::Array(::Hash(::String, ::String)?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configurations_each_item, ListConfigurationsRequest, ::Iterator(::Hash(::String, ::String)))
    OPERATIONS = {
      {name: :associate_configuration_items_to_application, input: AssociateConfigurationItemsToApplicationRequest, output: AssociateConfigurationItemsToApplicationResponse, kind: :request},
      {name: :batch_delete_agents, input: BatchDeleteAgentsRequest, output: BatchDeleteAgentsResponse, kind: :request},
      {name: :batch_delete_import_data, input: BatchDeleteImportDataRequest, output: BatchDeleteImportDataResponse, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :create_tags, input: CreateTagsRequest, output: CreateTagsResponse, kind: :request},
      {name: :delete_applications, input: DeleteApplicationsRequest, output: DeleteApplicationsResponse, kind: :request},
      {name: :delete_tags, input: DeleteTagsRequest, output: DeleteTagsResponse, kind: :request},
      {name: :describe_agents, input: DescribeAgentsRequest, output: DescribeAgentsResponse, kind: :request},
      {name: :describe_batch_delete_configuration_task, input: DescribeBatchDeleteConfigurationTaskRequest, output: DescribeBatchDeleteConfigurationTaskResponse, kind: :request},
      {name: :describe_configurations, input: DescribeConfigurationsRequest, output: DescribeConfigurationsResponse, kind: :request},
      {name: :describe_continuous_exports, input: DescribeContinuousExportsRequest, output: DescribeContinuousExportsResponse, kind: :request},
      {name: :describe_export_configurations, input: DescribeExportConfigurationsRequest, output: DescribeExportConfigurationsResponse, kind: :request},
      {name: :describe_export_tasks, input: DescribeExportTasksRequest, output: DescribeExportTasksResponse, kind: :request},
      {name: :describe_import_tasks, input: DescribeImportTasksRequest, output: DescribeImportTasksResponse, kind: :request},
      {name: :describe_tags, input: DescribeTagsRequest, output: DescribeTagsResponse, kind: :request},
      {name: :disassociate_configuration_items_from_application, input: DisassociateConfigurationItemsFromApplicationRequest, output: DisassociateConfigurationItemsFromApplicationResponse, kind: :request},
      {name: :export_configurations, input: ::Nil, output: ExportConfigurationsResponse, kind: :unit_input},
      {name: :get_discovery_summary, input: GetDiscoverySummaryRequest, output: GetDiscoverySummaryResponse, kind: :request},
      {name: :list_configurations, input: ListConfigurationsRequest, output: ListConfigurationsResponse, kind: :request},
      {name: :list_server_neighbors, input: ListServerNeighborsRequest, output: ListServerNeighborsResponse, kind: :request},
      {name: :start_batch_delete_configuration_task, input: StartBatchDeleteConfigurationTaskRequest, output: StartBatchDeleteConfigurationTaskResponse, kind: :request},
      {name: :start_continuous_export, input: StartContinuousExportRequest, output: StartContinuousExportResponse, kind: :request},
      {name: :start_data_collection_by_agent_ids, input: StartDataCollectionByAgentIdsRequest, output: StartDataCollectionByAgentIdsResponse, kind: :request},
      {name: :start_export_task, input: StartExportTaskRequest, output: StartExportTaskResponse, kind: :request},
      {name: :start_import_task, input: StartImportTaskRequest, output: StartImportTaskResponse, kind: :request},
      {name: :stop_continuous_export, input: StopContinuousExportRequest, output: StopContinuousExportResponse, kind: :request},
      {name: :stop_data_collection_by_agent_ids, input: StopDataCollectionByAgentIdsRequest, output: StopDataCollectionByAgentIdsResponse, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: UpdateApplicationResponse, kind: :request},
    }
  end
end
