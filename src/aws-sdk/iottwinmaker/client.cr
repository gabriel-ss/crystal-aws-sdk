require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::IoTTwinMaker
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("iottwinmaker", config, sdk_id: "IoTTwinMaker")
    end

    private RETRYABLE_ERRORS_EXECUTEQUERY = ::Set(::String){"QueryTimeoutException"}
    # Sets values for multiple time series properties.
    rest_operation batch_put_property_values, "BatchPutPropertyValues", ::AWS::IoTTwinMaker::BatchPutPropertyValuesRequest, ::AWS::IoTTwinMaker::BatchPutPropertyValuesResponse, "POST", "/workspaces/{workspaceId}/entity-properties", path_shape: "BatchPutPropertyValuesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "data."

    # Cancels the metadata transfer job.
    rest_operation cancel_metadata_transfer_job, "CancelMetadataTransferJob", ::AWS::IoTTwinMaker::CancelMetadataTransferJobRequest, ::AWS::IoTTwinMaker::CancelMetadataTransferJobResponse, "PUT", "/metadata-transfer-jobs/{metadataTransferJobId}/cancel", path_shape: "CancelMetadataTransferJobRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Creates a component type.
    rest_operation create_component_type, "CreateComponentType", ::AWS::IoTTwinMaker::CreateComponentTypeRequest, ::AWS::IoTTwinMaker::CreateComponentTypeResponse, "POST", "/workspaces/{workspaceId}/component-types/{componentTypeId}", path_shape: "CreateComponentTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Creates an entity.
    rest_operation create_entity, "CreateEntity", ::AWS::IoTTwinMaker::CreateEntityRequest, ::AWS::IoTTwinMaker::CreateEntityResponse, "POST", "/workspaces/{workspaceId}/entities", path_shape: "CreateEntityRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Creates a new metadata transfer job.
    rest_operation create_metadata_transfer_job, "CreateMetadataTransferJob", ::AWS::IoTTwinMaker::CreateMetadataTransferJobRequest, ::AWS::IoTTwinMaker::CreateMetadataTransferJobResponse, "POST", "/metadata-transfer-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Creates a scene.
    rest_operation create_scene, "CreateScene", ::AWS::IoTTwinMaker::CreateSceneRequest, ::AWS::IoTTwinMaker::CreateSceneResponse, "POST", "/workspaces/{workspaceId}/scenes", path_shape: "CreateSceneRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # This action creates a SyncJob.
    rest_operation create_sync_job, "CreateSyncJob", ::AWS::IoTTwinMaker::CreateSyncJobRequest, ::AWS::IoTTwinMaker::CreateSyncJobResponse, "POST", "/workspaces/{workspaceId}/sync-jobs/{syncSource}", path_shape: "CreateSyncJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Creates a workplace.
    rest_operation create_workspace, "CreateWorkspace", ::AWS::IoTTwinMaker::CreateWorkspaceRequest, ::AWS::IoTTwinMaker::CreateWorkspaceResponse, "POST", "/workspaces/{workspaceId}", path_shape: "CreateWorkspaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Deletes a component type.
    rest_operation delete_component_type, "DeleteComponentType", ::AWS::IoTTwinMaker::DeleteComponentTypeRequest, ::AWS::IoTTwinMaker::DeleteComponentTypeResponse, "DELETE", "/workspaces/{workspaceId}/component-types/{componentTypeId}", path_shape: "DeleteComponentTypeRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Deletes an entity.
    rest_operation delete_entity, "DeleteEntity", ::AWS::IoTTwinMaker::DeleteEntityRequest, ::AWS::IoTTwinMaker::DeleteEntityResponse, "DELETE", "/workspaces/{workspaceId}/entities/{entityId}", path_shape: "DeleteEntityRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Deletes a scene.
    rest_operation delete_scene, "DeleteScene", ::AWS::IoTTwinMaker::DeleteSceneRequest, ::AWS::IoTTwinMaker::DeleteSceneResponse, "DELETE", "/workspaces/{workspaceId}/scenes/{sceneId}", path_shape: "DeleteSceneRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Delete the SyncJob.
    rest_operation delete_sync_job, "DeleteSyncJob", ::AWS::IoTTwinMaker::DeleteSyncJobRequest, ::AWS::IoTTwinMaker::DeleteSyncJobResponse, "DELETE", "/workspaces/{workspaceId}/sync-jobs/{syncSource}", path_shape: "DeleteSyncJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Deletes a workspace.
    rest_operation delete_workspace, "DeleteWorkspace", ::AWS::IoTTwinMaker::DeleteWorkspaceRequest, ::AWS::IoTTwinMaker::DeleteWorkspaceResponse, "DELETE", "/workspaces/{workspaceId}", path_shape: "DeleteWorkspaceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Run queries to access information from your knowledge graph of
    # entities within individual workspaces.
    #
    # **Note:**
    #
    # The ExecuteQuery action only works with [Amazon Web Services Java
    # SDK2](https://docs.aws.amazon.com/sdk-for-java/latest/developer-guide/home.html).
    # ExecuteQuery will not work with any Amazon Web Services Java SDK
    # version < 2.x.
    rest_operation execute_query, "ExecuteQuery", ::AWS::IoTTwinMaker::ExecuteQueryRequest, ::AWS::IoTTwinMaker::ExecuteQueryResponse, "POST", "/queries/execution",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, QueryTimeoutException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_EXECUTEQUERY},
      host_prefix: "api."

    # Retrieves information about a component type.
    rest_operation get_component_type, "GetComponentType", ::AWS::IoTTwinMaker::GetComponentTypeRequest, ::AWS::IoTTwinMaker::GetComponentTypeResponse, "GET", "/workspaces/{workspaceId}/component-types/{componentTypeId}", path_shape: "GetComponentTypeRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Retrieves information about an entity.
    rest_operation get_entity, "GetEntity", ::AWS::IoTTwinMaker::GetEntityRequest, ::AWS::IoTTwinMaker::GetEntityResponse, "GET", "/workspaces/{workspaceId}/entities/{entityId}", path_shape: "GetEntityRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Gets a nmetadata transfer job.
    rest_operation get_metadata_transfer_job, "GetMetadataTransferJob", ::AWS::IoTTwinMaker::GetMetadataTransferJobRequest, ::AWS::IoTTwinMaker::GetMetadataTransferJobResponse, "GET", "/metadata-transfer-jobs/{metadataTransferJobId}", path_shape: "GetMetadataTransferJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Gets the pricing plan.
    rest_operation get_pricing_plan, "GetPricingPlan", ::AWS::IoTTwinMaker::GetPricingPlanRequest, ::AWS::IoTTwinMaker::GetPricingPlanResponse, "GET", "/pricingplan",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Gets the property values for a component, component type, entity, or
    # workspace.
    #
    # You must specify a value for either `componentName`,
    # `componentTypeId`, `entityId`, or `workspaceId`.
    rest_operation get_property_value, "GetPropertyValue", ::AWS::IoTTwinMaker::GetPropertyValueRequest, ::AWS::IoTTwinMaker::GetPropertyValueResponse, "POST", "/workspaces/{workspaceId}/entity-properties/value", path_shape: "GetPropertyValueRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConnectorFailureException, ConnectorTimeoutException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "data."

    # Retrieves information about the history of a time series property
    # value for a component, component type, entity, or workspace.
    #
    # You must specify a value for `workspaceId`. For entity-specific
    # queries, specify values for `componentName` and `entityId`. For
    # cross-entity quries, specify a value for `componentTypeId`.
    rest_operation get_property_value_history, "GetPropertyValueHistory", ::AWS::IoTTwinMaker::GetPropertyValueHistoryRequest, ::AWS::IoTTwinMaker::GetPropertyValueHistoryResponse, "POST", "/workspaces/{workspaceId}/entity-properties/history", path_shape: "GetPropertyValueHistoryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConnectorFailureException, ConnectorTimeoutException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "data."

    # Retrieves information about a scene.
    rest_operation get_scene, "GetScene", ::AWS::IoTTwinMaker::GetSceneRequest, ::AWS::IoTTwinMaker::GetSceneResponse, "GET", "/workspaces/{workspaceId}/scenes/{sceneId}", path_shape: "GetSceneRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Gets the SyncJob.
    rest_operation get_sync_job, "GetSyncJob", ::AWS::IoTTwinMaker::GetSyncJobRequest, ::AWS::IoTTwinMaker::GetSyncJobResponse, "GET", "/sync-jobs/{syncSource}", path_shape: "GetSyncJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Retrieves information about a workspace.
    rest_operation get_workspace, "GetWorkspace", ::AWS::IoTTwinMaker::GetWorkspaceRequest, ::AWS::IoTTwinMaker::GetWorkspaceResponse, "GET", "/workspaces/{workspaceId}", path_shape: "GetWorkspaceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # This API lists the components of an entity.
    rest_operation list_components, "ListComponents", ::AWS::IoTTwinMaker::ListComponentsRequest, ::AWS::IoTTwinMaker::ListComponentsResponse, "POST", "/workspaces/{workspaceId}/entities/{entityId}/components-list", path_shape: "ListComponentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Lists all component types in a workspace.
    rest_operation list_component_types, "ListComponentTypes", ::AWS::IoTTwinMaker::ListComponentTypesRequest, ::AWS::IoTTwinMaker::ListComponentTypesResponse, "POST", "/workspaces/{workspaceId}/component-types-list", path_shape: "ListComponentTypesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Lists all entities in a workspace.
    rest_operation list_entities, "ListEntities", ::AWS::IoTTwinMaker::ListEntitiesRequest, ::AWS::IoTTwinMaker::ListEntitiesResponse, "POST", "/workspaces/{workspaceId}/entities-list", path_shape: "ListEntitiesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Lists the metadata transfer jobs.
    rest_operation list_metadata_transfer_jobs, "ListMetadataTransferJobs", ::AWS::IoTTwinMaker::ListMetadataTransferJobsRequest, ::AWS::IoTTwinMaker::ListMetadataTransferJobsResponse, "POST", "/metadata-transfer-jobs-list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # This API lists the properties of a component.
    rest_operation list_properties, "ListProperties", ::AWS::IoTTwinMaker::ListPropertiesRequest, ::AWS::IoTTwinMaker::ListPropertiesResponse, "POST", "/workspaces/{workspaceId}/properties-list", path_shape: "ListPropertiesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Lists all scenes in a workspace.
    rest_operation list_scenes, "ListScenes", ::AWS::IoTTwinMaker::ListScenesRequest, ::AWS::IoTTwinMaker::ListScenesResponse, "POST", "/workspaces/{workspaceId}/scenes-list", path_shape: "ListScenesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # List all SyncJobs.
    rest_operation list_sync_jobs, "ListSyncJobs", ::AWS::IoTTwinMaker::ListSyncJobsRequest, ::AWS::IoTTwinMaker::ListSyncJobsResponse, "POST", "/workspaces/{workspaceId}/sync-jobs-list", path_shape: "ListSyncJobsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Lists the sync resources.
    rest_operation list_sync_resources, "ListSyncResources", ::AWS::IoTTwinMaker::ListSyncResourcesRequest, ::AWS::IoTTwinMaker::ListSyncResourcesResponse, "POST", "/workspaces/{workspaceId}/sync-jobs/{syncSource}/resources-list", path_shape: "ListSyncResourcesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Lists all tags associated with a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::IoTTwinMaker::ListTagsForResourceRequest, ::AWS::IoTTwinMaker::ListTagsForResourceResponse, "POST", "/tags-list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException],
      host_prefix: "api."

    # Retrieves information about workspaces in the current account.
    rest_operation list_workspaces, "ListWorkspaces", ::AWS::IoTTwinMaker::ListWorkspacesRequest, ::AWS::IoTTwinMaker::ListWorkspacesResponse, "POST", "/workspaces-list",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Adds tags to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::IoTTwinMaker::TagResourceRequest, ::AWS::IoTTwinMaker::TagResourceResponse, "POST", "/tags",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, TooManyTagsException],
      host_prefix: "api."

    # Removes tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::IoTTwinMaker::UntagResourceRequest, ::AWS::IoTTwinMaker::UntagResourceResponse, "DELETE", "/tags",
      errors: [AccessDeniedException, ResourceNotFoundException],
      host_prefix: "api."

    # Updates information in a component type.
    rest_operation update_component_type, "UpdateComponentType", ::AWS::IoTTwinMaker::UpdateComponentTypeRequest, ::AWS::IoTTwinMaker::UpdateComponentTypeResponse, "PUT", "/workspaces/{workspaceId}/component-types/{componentTypeId}", path_shape: "UpdateComponentTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Updates an entity.
    rest_operation update_entity, "UpdateEntity", ::AWS::IoTTwinMaker::UpdateEntityRequest, ::AWS::IoTTwinMaker::UpdateEntityResponse, "PUT", "/workspaces/{workspaceId}/entities/{entityId}", path_shape: "UpdateEntityRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Update the pricing plan.
    rest_operation update_pricing_plan, "UpdatePricingPlan", ::AWS::IoTTwinMaker::UpdatePricingPlanRequest, ::AWS::IoTTwinMaker::UpdatePricingPlanResponse, "POST", "/pricingplan",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Updates a scene.
    rest_operation update_scene, "UpdateScene", ::AWS::IoTTwinMaker::UpdateSceneRequest, ::AWS::IoTTwinMaker::UpdateSceneResponse, "PUT", "/workspaces/{workspaceId}/scenes/{sceneId}", path_shape: "UpdateSceneRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Updates a workspace.
    rest_operation update_workspace, "UpdateWorkspace", ::AWS::IoTTwinMaker::UpdateWorkspaceRequest, ::AWS::IoTTwinMaker::UpdateWorkspaceResponse, "PUT", "/workspaces/{workspaceId}", path_shape: "UpdateWorkspaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "api."

    def execute_query_pages(input : ExecuteQueryRequest) : ::Iterator(ExecuteQueryResponse)
      Paginators::ExecuteQuery.new(self, input)
    end

    define_kwargs_overload(:execute_query_pages, ExecuteQueryRequest, ::Iterator(ExecuteQueryResponse))

    def get_property_value_pages(input : GetPropertyValueRequest) : ::Iterator(GetPropertyValueResponse)
      Paginators::GetPropertyValue.new(self, input)
    end

    define_kwargs_overload(:get_property_value_pages, GetPropertyValueRequest, ::Iterator(GetPropertyValueResponse))

    def get_property_value_each_item(input : GetPropertyValueRequest) : ::Iterator(::Array(::Hash(::String, DataValue)))
      get_property_value_pages(input).flat_map do |page|
        page.tabular_property_values || ::Array(::Array(::Hash(::String, DataValue))?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_property_value_each_item, GetPropertyValueRequest, ::Iterator(::Array(::Hash(::String, DataValue))))

    def get_property_value_history_pages(input : GetPropertyValueHistoryRequest) : ::Iterator(GetPropertyValueHistoryResponse)
      Paginators::GetPropertyValueHistory.new(self, input)
    end

    define_kwargs_overload(:get_property_value_history_pages, GetPropertyValueHistoryRequest, ::Iterator(GetPropertyValueHistoryResponse))

    def get_property_value_history_each_item(input : GetPropertyValueHistoryRequest) : ::Iterator(PropertyValueHistory)
      get_property_value_history_pages(input).flat_map do |page|
        page.property_values || ::Array(PropertyValueHistory?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_property_value_history_each_item, GetPropertyValueHistoryRequest, ::Iterator(PropertyValueHistory))

    def list_components_pages(input : ListComponentsRequest) : ::Iterator(ListComponentsResponse)
      Paginators::ListComponents.new(self, input)
    end

    define_kwargs_overload(:list_components_pages, ListComponentsRequest, ::Iterator(ListComponentsResponse))

    def list_components_each_item(input : ListComponentsRequest) : ::Iterator(ComponentSummary)
      list_components_pages(input).flat_map do |page|
        page.component_summaries || ::Array(ComponentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_components_each_item, ListComponentsRequest, ::Iterator(ComponentSummary))

    def list_component_types_pages(input : ListComponentTypesRequest) : ::Iterator(ListComponentTypesResponse)
      Paginators::ListComponentTypes.new(self, input)
    end

    define_kwargs_overload(:list_component_types_pages, ListComponentTypesRequest, ::Iterator(ListComponentTypesResponse))

    def list_component_types_each_item(input : ListComponentTypesRequest) : ::Iterator(ComponentTypeSummary)
      list_component_types_pages(input).flat_map do |page|
        page.component_type_summaries || ::Array(ComponentTypeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_component_types_each_item, ListComponentTypesRequest, ::Iterator(ComponentTypeSummary))

    def list_entities_pages(input : ListEntitiesRequest) : ::Iterator(ListEntitiesResponse)
      Paginators::ListEntities.new(self, input)
    end

    define_kwargs_overload(:list_entities_pages, ListEntitiesRequest, ::Iterator(ListEntitiesResponse))

    def list_entities_each_item(input : ListEntitiesRequest) : ::Iterator(EntitySummary)
      list_entities_pages(input).flat_map do |page|
        page.entity_summaries || ::Array(EntitySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_entities_each_item, ListEntitiesRequest, ::Iterator(EntitySummary))

    def list_metadata_transfer_jobs_pages(input : ListMetadataTransferJobsRequest) : ::Iterator(ListMetadataTransferJobsResponse)
      Paginators::ListMetadataTransferJobs.new(self, input)
    end

    define_kwargs_overload(:list_metadata_transfer_jobs_pages, ListMetadataTransferJobsRequest, ::Iterator(ListMetadataTransferJobsResponse))

    def list_metadata_transfer_jobs_each_item(input : ListMetadataTransferJobsRequest) : ::Iterator(MetadataTransferJobSummary)
      list_metadata_transfer_jobs_pages(input).flat_map do |page|
        page.metadata_transfer_job_summaries || ::Array(MetadataTransferJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_metadata_transfer_jobs_each_item, ListMetadataTransferJobsRequest, ::Iterator(MetadataTransferJobSummary))

    def list_properties_pages(input : ListPropertiesRequest) : ::Iterator(ListPropertiesResponse)
      Paginators::ListProperties.new(self, input)
    end

    define_kwargs_overload(:list_properties_pages, ListPropertiesRequest, ::Iterator(ListPropertiesResponse))

    def list_properties_each_item(input : ListPropertiesRequest) : ::Iterator(PropertySummary)
      list_properties_pages(input).flat_map do |page|
        page.property_summaries || ::Array(PropertySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_properties_each_item, ListPropertiesRequest, ::Iterator(PropertySummary))

    def list_scenes_pages(input : ListScenesRequest) : ::Iterator(ListScenesResponse)
      Paginators::ListScenes.new(self, input)
    end

    define_kwargs_overload(:list_scenes_pages, ListScenesRequest, ::Iterator(ListScenesResponse))

    def list_scenes_each_item(input : ListScenesRequest) : ::Iterator(SceneSummary)
      list_scenes_pages(input).flat_map do |page|
        page.scene_summaries || ::Array(SceneSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scenes_each_item, ListScenesRequest, ::Iterator(SceneSummary))

    def list_sync_jobs_pages(input : ListSyncJobsRequest) : ::Iterator(ListSyncJobsResponse)
      Paginators::ListSyncJobs.new(self, input)
    end

    define_kwargs_overload(:list_sync_jobs_pages, ListSyncJobsRequest, ::Iterator(ListSyncJobsResponse))

    def list_sync_jobs_each_item(input : ListSyncJobsRequest) : ::Iterator(SyncJobSummary)
      list_sync_jobs_pages(input).flat_map do |page|
        page.sync_job_summaries || ::Array(SyncJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sync_jobs_each_item, ListSyncJobsRequest, ::Iterator(SyncJobSummary))

    def list_sync_resources_pages(input : ListSyncResourcesRequest) : ::Iterator(ListSyncResourcesResponse)
      Paginators::ListSyncResources.new(self, input)
    end

    define_kwargs_overload(:list_sync_resources_pages, ListSyncResourcesRequest, ::Iterator(ListSyncResourcesResponse))

    def list_sync_resources_each_item(input : ListSyncResourcesRequest) : ::Iterator(SyncResourceSummary)
      list_sync_resources_pages(input).flat_map do |page|
        page.sync_resources || ::Array(SyncResourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sync_resources_each_item, ListSyncResourcesRequest, ::Iterator(SyncResourceSummary))

    def list_workspaces_pages(input : ListWorkspacesRequest) : ::Iterator(ListWorkspacesResponse)
      Paginators::ListWorkspaces.new(self, input)
    end

    define_kwargs_overload(:list_workspaces_pages, ListWorkspacesRequest, ::Iterator(ListWorkspacesResponse))

    def list_workspaces_each_item(input : ListWorkspacesRequest) : ::Iterator(WorkspaceSummary)
      list_workspaces_pages(input).flat_map do |page|
        page.workspace_summaries || ::Array(WorkspaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workspaces_each_item, ListWorkspacesRequest, ::Iterator(WorkspaceSummary))
    OPERATIONS = {
      {name: :batch_put_property_values, input: BatchPutPropertyValuesRequest, output: BatchPutPropertyValuesResponse, kind: :request},
      {name: :cancel_metadata_transfer_job, input: CancelMetadataTransferJobRequest, output: CancelMetadataTransferJobResponse, kind: :request},
      {name: :create_component_type, input: CreateComponentTypeRequest, output: CreateComponentTypeResponse, kind: :request},
      {name: :create_entity, input: CreateEntityRequest, output: CreateEntityResponse, kind: :request},
      {name: :create_metadata_transfer_job, input: CreateMetadataTransferJobRequest, output: CreateMetadataTransferJobResponse, kind: :request},
      {name: :create_scene, input: CreateSceneRequest, output: CreateSceneResponse, kind: :request},
      {name: :create_sync_job, input: CreateSyncJobRequest, output: CreateSyncJobResponse, kind: :request},
      {name: :create_workspace, input: CreateWorkspaceRequest, output: CreateWorkspaceResponse, kind: :request},
      {name: :delete_component_type, input: DeleteComponentTypeRequest, output: DeleteComponentTypeResponse, kind: :request},
      {name: :delete_entity, input: DeleteEntityRequest, output: DeleteEntityResponse, kind: :request},
      {name: :delete_scene, input: DeleteSceneRequest, output: DeleteSceneResponse, kind: :request},
      {name: :delete_sync_job, input: DeleteSyncJobRequest, output: DeleteSyncJobResponse, kind: :request},
      {name: :delete_workspace, input: DeleteWorkspaceRequest, output: DeleteWorkspaceResponse, kind: :request},
      {name: :execute_query, input: ExecuteQueryRequest, output: ExecuteQueryResponse, kind: :request},
      {name: :get_component_type, input: GetComponentTypeRequest, output: GetComponentTypeResponse, kind: :request},
      {name: :get_entity, input: GetEntityRequest, output: GetEntityResponse, kind: :request},
      {name: :get_metadata_transfer_job, input: GetMetadataTransferJobRequest, output: GetMetadataTransferJobResponse, kind: :request},
      {name: :get_pricing_plan, input: GetPricingPlanRequest, output: GetPricingPlanResponse, kind: :request},
      {name: :get_property_value, input: GetPropertyValueRequest, output: GetPropertyValueResponse, kind: :request},
      {name: :get_property_value_history, input: GetPropertyValueHistoryRequest, output: GetPropertyValueHistoryResponse, kind: :request},
      {name: :get_scene, input: GetSceneRequest, output: GetSceneResponse, kind: :request},
      {name: :get_sync_job, input: GetSyncJobRequest, output: GetSyncJobResponse, kind: :request},
      {name: :get_workspace, input: GetWorkspaceRequest, output: GetWorkspaceResponse, kind: :request},
      {name: :list_components, input: ListComponentsRequest, output: ListComponentsResponse, kind: :request},
      {name: :list_component_types, input: ListComponentTypesRequest, output: ListComponentTypesResponse, kind: :request},
      {name: :list_entities, input: ListEntitiesRequest, output: ListEntitiesResponse, kind: :request},
      {name: :list_metadata_transfer_jobs, input: ListMetadataTransferJobsRequest, output: ListMetadataTransferJobsResponse, kind: :request},
      {name: :list_properties, input: ListPropertiesRequest, output: ListPropertiesResponse, kind: :request},
      {name: :list_scenes, input: ListScenesRequest, output: ListScenesResponse, kind: :request},
      {name: :list_sync_jobs, input: ListSyncJobsRequest, output: ListSyncJobsResponse, kind: :request},
      {name: :list_sync_resources, input: ListSyncResourcesRequest, output: ListSyncResourcesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_workspaces, input: ListWorkspacesRequest, output: ListWorkspacesResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_component_type, input: UpdateComponentTypeRequest, output: UpdateComponentTypeResponse, kind: :request},
      {name: :update_entity, input: UpdateEntityRequest, output: UpdateEntityResponse, kind: :request},
      {name: :update_pricing_plan, input: UpdatePricingPlanRequest, output: UpdatePricingPlanResponse, kind: :request},
      {name: :update_scene, input: UpdateSceneRequest, output: UpdateSceneResponse, kind: :request},
      {name: :update_workspace, input: UpdateWorkspaceRequest, output: UpdateWorkspaceResponse, kind: :request},
    }
  end
end
