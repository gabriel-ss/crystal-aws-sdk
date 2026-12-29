require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::BedrockDataAutomation
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("bedrock-data-automation", config, signing_name: "bedrock", sdk_id: "Bedrock Data Automation")
    end

    # Copies a Blueprint from one stage to another
    rest_operation copy_blueprint_stage, "CopyBlueprintStage", ::AWS::BedrockDataAutomation::CopyBlueprintStageRequest, ::AWS::BedrockDataAutomation::CopyBlueprintStageResponse, "PUT", "/blueprints/{blueprintArn}/copy-stage", path_shape: "CopyBlueprintStageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new version of an existing Amazon Bedrock Data Automation
    # Blueprint
    rest_operation create_blueprint_version, "CreateBlueprintVersion", ::AWS::BedrockDataAutomation::CreateBlueprintVersionRequest, ::AWS::BedrockDataAutomation::CreateBlueprintVersionResponse, "POST", "/blueprints/{blueprintArn}/versions/", path_shape: "CreateBlueprintVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Gets an existing entity based on entity type from the library
    rest_operation get_data_automation_library_entity, "GetDataAutomationLibraryEntity", ::AWS::BedrockDataAutomation::GetDataAutomationLibraryEntityRequest, ::AWS::BedrockDataAutomation::GetDataAutomationLibraryEntityResponse, "POST", "/data-automation-libraries/{libraryArn}/entityType/{entityType}/entities/{entityId}", path_shape: "GetDataAutomationLibraryEntityRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all stored entities in the library
    rest_operation list_data_automation_library_entities, "ListDataAutomationLibraryEntities", ::AWS::BedrockDataAutomation::ListDataAutomationLibraryEntitiesRequest, ::AWS::BedrockDataAutomation::ListDataAutomationLibraryEntitiesResponse, "POST", "/data-automation-libraries/{libraryArn}/entityType/{entityType}/entities/", path_shape: "ListDataAutomationLibraryEntitiesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # List tags for an Amazon Bedrock Data Automation resource
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::BedrockDataAutomation::ListTagsForResourceRequest, ::AWS::BedrockDataAutomation::ListTagsForResourceResponse, "POST", "/listTagsForResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Tag an Amazon Bedrock Data Automation resource
    rest_operation tag_resource, "TagResource", ::AWS::BedrockDataAutomation::TagResourceRequest, ::AWS::BedrockDataAutomation::TagResourceResponse, "POST", "/tagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Untag an Amazon Bedrock Data Automation resource
    rest_operation untag_resource, "UntagResource", ::AWS::BedrockDataAutomation::UntagResourceRequest, ::AWS::BedrockDataAutomation::UntagResourceResponse, "POST", "/untagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Invoke an async job to perform Blueprint Optimization
    rest_operation invoke_blueprint_optimization_async, "InvokeBlueprintOptimizationAsync", ::AWS::BedrockDataAutomation::InvokeBlueprintOptimizationAsyncRequest, ::AWS::BedrockDataAutomation::InvokeBlueprintOptimizationAsyncResponse, "POST", "/invokeBlueprintOptimizationAsync",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # API used to get blueprint optimization status.
    rest_operation get_blueprint_optimization_status, "GetBlueprintOptimizationStatus", ::AWS::BedrockDataAutomation::GetBlueprintOptimizationStatusRequest, ::AWS::BedrockDataAutomation::GetBlueprintOptimizationStatusResponse, "POST", "/getBlueprintOptimizationStatus/{invocationArn}", path_shape: "GetBlueprintOptimizationStatusRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an Amazon Bedrock Data Automation Blueprint
    rest_operation create_blueprint, "CreateBlueprint", ::AWS::BedrockDataAutomation::CreateBlueprintRequest, ::AWS::BedrockDataAutomation::CreateBlueprintResponse, "PUT", "/blueprints/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Gets an existing Amazon Bedrock Data Automation Blueprint
    rest_operation get_blueprint, "GetBlueprint", ::AWS::BedrockDataAutomation::GetBlueprintRequest, ::AWS::BedrockDataAutomation::GetBlueprintResponse, "POST", "/blueprints/{blueprintArn}/", path_shape: "GetBlueprintRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing Amazon Bedrock Data Automation Blueprint
    rest_operation update_blueprint, "UpdateBlueprint", ::AWS::BedrockDataAutomation::UpdateBlueprintRequest, ::AWS::BedrockDataAutomation::UpdateBlueprintResponse, "PUT", "/blueprints/{blueprintArn}/", path_shape: "UpdateBlueprintRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes an existing Amazon Bedrock Data Automation Blueprint
    rest_operation delete_blueprint, "DeleteBlueprint", ::AWS::BedrockDataAutomation::DeleteBlueprintRequest, ::AWS::BedrockDataAutomation::DeleteBlueprintResponse, "DELETE", "/blueprints/{blueprintArn}/", path_shape: "DeleteBlueprintRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all existing Amazon Bedrock Data Automation Blueprints
    rest_operation list_blueprints, "ListBlueprints", ::AWS::BedrockDataAutomation::ListBlueprintsRequest, ::AWS::BedrockDataAutomation::ListBlueprintsResponse, "POST", "/blueprints/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Async API: Invoke data automation library ingestion job
    rest_operation invoke_data_automation_library_ingestion_job, "InvokeDataAutomationLibraryIngestionJob", ::AWS::BedrockDataAutomation::InvokeDataAutomationLibraryIngestionJobRequest, ::AWS::BedrockDataAutomation::InvokeDataAutomationLibraryIngestionJobResponse, "PUT", "/data-automation-libraries/{libraryArn}/library-ingestion-jobs/", path_shape: "InvokeDataAutomationLibraryIngestionJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # API used to get status of data automation library ingestion job
    rest_operation get_data_automation_library_ingestion_job, "GetDataAutomationLibraryIngestionJob", ::AWS::BedrockDataAutomation::GetDataAutomationLibraryIngestionJobRequest, ::AWS::BedrockDataAutomation::GetDataAutomationLibraryIngestionJobResponse, "POST", "/data-automation-libraries/{libraryArn}/library-ingestion-jobs/{jobArn}", path_shape: "GetDataAutomationLibraryIngestionJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all data automation library ingestion jobs
    rest_operation list_data_automation_library_ingestion_jobs, "ListDataAutomationLibraryIngestionJobs", ::AWS::BedrockDataAutomation::ListDataAutomationLibraryIngestionJobsRequest, ::AWS::BedrockDataAutomation::ListDataAutomationLibraryIngestionJobsResponse, "POST", "/data-automation-libraries/{libraryArn}/library-ingestion-jobs/", path_shape: "ListDataAutomationLibraryIngestionJobsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an Amazon Bedrock Data Automation Library
    rest_operation create_data_automation_library, "CreateDataAutomationLibrary", ::AWS::BedrockDataAutomation::CreateDataAutomationLibraryRequest, ::AWS::BedrockDataAutomation::CreateDataAutomationLibraryResponse, "PUT", "/data-automation-libraries/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets an existing Amazon Bedrock Data Automation Library
    rest_operation get_data_automation_library, "GetDataAutomationLibrary", ::AWS::BedrockDataAutomation::GetDataAutomationLibraryRequest, ::AWS::BedrockDataAutomation::GetDataAutomationLibraryResponse, "POST", "/data-automation-libraries/{libraryArn}/", path_shape: "GetDataAutomationLibraryRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing Amazon Bedrock Data Automation Library
    rest_operation update_data_automation_library, "UpdateDataAutomationLibrary", ::AWS::BedrockDataAutomation::UpdateDataAutomationLibraryRequest, ::AWS::BedrockDataAutomation::UpdateDataAutomationLibraryResponse, "PUT", "/data-automation-libraries/{libraryArn}/", path_shape: "UpdateDataAutomationLibraryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes an existing Amazon Bedrock Data Automation Library
    rest_operation delete_data_automation_library, "DeleteDataAutomationLibrary", ::AWS::BedrockDataAutomation::DeleteDataAutomationLibraryRequest, ::AWS::BedrockDataAutomation::DeleteDataAutomationLibraryResponse, "DELETE", "/data-automation-libraries/{libraryArn}/", path_shape: "DeleteDataAutomationLibraryRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all existing Amazon Bedrock Data Automation Libraries
    rest_operation list_data_automation_libraries, "ListDataAutomationLibraries", ::AWS::BedrockDataAutomation::ListDataAutomationLibrariesRequest, ::AWS::BedrockDataAutomation::ListDataAutomationLibrariesResponse, "POST", "/data-automation-libraries/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates an Amazon Bedrock Data Automation Project
    rest_operation create_data_automation_project, "CreateDataAutomationProject", ::AWS::BedrockDataAutomation::CreateDataAutomationProjectRequest, ::AWS::BedrockDataAutomation::CreateDataAutomationProjectResponse, "PUT", "/data-automation-projects/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets an existing Amazon Bedrock Data Automation Project
    rest_operation get_data_automation_project, "GetDataAutomationProject", ::AWS::BedrockDataAutomation::GetDataAutomationProjectRequest, ::AWS::BedrockDataAutomation::GetDataAutomationProjectResponse, "POST", "/data-automation-projects/{projectArn}/", path_shape: "GetDataAutomationProjectRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing Amazon Bedrock Data Automation Project
    rest_operation update_data_automation_project, "UpdateDataAutomationProject", ::AWS::BedrockDataAutomation::UpdateDataAutomationProjectRequest, ::AWS::BedrockDataAutomation::UpdateDataAutomationProjectResponse, "PUT", "/data-automation-projects/{projectArn}/", path_shape: "UpdateDataAutomationProjectRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes an existing Amazon Bedrock Data Automation Project
    rest_operation delete_data_automation_project, "DeleteDataAutomationProject", ::AWS::BedrockDataAutomation::DeleteDataAutomationProjectRequest, ::AWS::BedrockDataAutomation::DeleteDataAutomationProjectResponse, "DELETE", "/data-automation-projects/{projectArn}/", path_shape: "DeleteDataAutomationProjectRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all existing Amazon Bedrock Data Automation Projects
    rest_operation list_data_automation_projects, "ListDataAutomationProjects", ::AWS::BedrockDataAutomation::ListDataAutomationProjectsRequest, ::AWS::BedrockDataAutomation::ListDataAutomationProjectsResponse, "POST", "/data-automation-projects/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    def list_data_automation_library_entities_pages(input : ListDataAutomationLibraryEntitiesRequest) : ::Iterator(ListDataAutomationLibraryEntitiesResponse)
      Paginators::ListDataAutomationLibraryEntities.new(self, input)
    end

    define_kwargs_overload(:list_data_automation_library_entities_pages, ListDataAutomationLibraryEntitiesRequest, ::Iterator(ListDataAutomationLibraryEntitiesResponse))

    def list_data_automation_library_entities_each_item(input : ListDataAutomationLibraryEntitiesRequest) : ::Iterator(DataAutomationLibraryEntitySummary::Type)
      list_data_automation_library_entities_pages(input).flat_map do |page|
        page.entities || ::Array(DataAutomationLibraryEntitySummary::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_automation_library_entities_each_item, ListDataAutomationLibraryEntitiesRequest, ::Iterator(DataAutomationLibraryEntitySummary::Type))

    def list_blueprints_pages(input : ListBlueprintsRequest) : ::Iterator(ListBlueprintsResponse)
      Paginators::ListBlueprints.new(self, input)
    end

    define_kwargs_overload(:list_blueprints_pages, ListBlueprintsRequest, ::Iterator(ListBlueprintsResponse))

    def list_blueprints_each_item(input : ListBlueprintsRequest) : ::Iterator(BlueprintSummary)
      list_blueprints_pages(input).flat_map do |page|
        page.blueprints || ::Array(BlueprintSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_blueprints_each_item, ListBlueprintsRequest, ::Iterator(BlueprintSummary))

    def list_data_automation_library_ingestion_jobs_pages(input : ListDataAutomationLibraryIngestionJobsRequest) : ::Iterator(ListDataAutomationLibraryIngestionJobsResponse)
      Paginators::ListDataAutomationLibraryIngestionJobs.new(self, input)
    end

    define_kwargs_overload(:list_data_automation_library_ingestion_jobs_pages, ListDataAutomationLibraryIngestionJobsRequest, ::Iterator(ListDataAutomationLibraryIngestionJobsResponse))

    def list_data_automation_library_ingestion_jobs_each_item(input : ListDataAutomationLibraryIngestionJobsRequest) : ::Iterator(DataAutomationLibraryIngestionJobSummary)
      list_data_automation_library_ingestion_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(DataAutomationLibraryIngestionJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_automation_library_ingestion_jobs_each_item, ListDataAutomationLibraryIngestionJobsRequest, ::Iterator(DataAutomationLibraryIngestionJobSummary))

    def list_data_automation_libraries_pages(input : ListDataAutomationLibrariesRequest) : ::Iterator(ListDataAutomationLibrariesResponse)
      Paginators::ListDataAutomationLibraries.new(self, input)
    end

    define_kwargs_overload(:list_data_automation_libraries_pages, ListDataAutomationLibrariesRequest, ::Iterator(ListDataAutomationLibrariesResponse))

    def list_data_automation_libraries_each_item(input : ListDataAutomationLibrariesRequest) : ::Iterator(DataAutomationLibrarySummary)
      list_data_automation_libraries_pages(input).flat_map do |page|
        page.libraries || ::Array(DataAutomationLibrarySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_automation_libraries_each_item, ListDataAutomationLibrariesRequest, ::Iterator(DataAutomationLibrarySummary))

    def list_data_automation_projects_pages(input : ListDataAutomationProjectsRequest) : ::Iterator(ListDataAutomationProjectsResponse)
      Paginators::ListDataAutomationProjects.new(self, input)
    end

    define_kwargs_overload(:list_data_automation_projects_pages, ListDataAutomationProjectsRequest, ::Iterator(ListDataAutomationProjectsResponse))

    def list_data_automation_projects_each_item(input : ListDataAutomationProjectsRequest) : ::Iterator(DataAutomationProjectSummary)
      list_data_automation_projects_pages(input).flat_map do |page|
        page.projects || ::Array(DataAutomationProjectSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_automation_projects_each_item, ListDataAutomationProjectsRequest, ::Iterator(DataAutomationProjectSummary))
    OPERATIONS = {
      {name: :copy_blueprint_stage, input: CopyBlueprintStageRequest, output: CopyBlueprintStageResponse, kind: :request},
      {name: :create_blueprint_version, input: CreateBlueprintVersionRequest, output: CreateBlueprintVersionResponse, kind: :request},
      {name: :get_data_automation_library_entity, input: GetDataAutomationLibraryEntityRequest, output: GetDataAutomationLibraryEntityResponse, kind: :request},
      {name: :list_data_automation_library_entities, input: ListDataAutomationLibraryEntitiesRequest, output: ListDataAutomationLibraryEntitiesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :invoke_blueprint_optimization_async, input: InvokeBlueprintOptimizationAsyncRequest, output: InvokeBlueprintOptimizationAsyncResponse, kind: :request},
      {name: :get_blueprint_optimization_status, input: GetBlueprintOptimizationStatusRequest, output: GetBlueprintOptimizationStatusResponse, kind: :request},
      {name: :create_blueprint, input: CreateBlueprintRequest, output: CreateBlueprintResponse, kind: :request},
      {name: :get_blueprint, input: GetBlueprintRequest, output: GetBlueprintResponse, kind: :request},
      {name: :update_blueprint, input: UpdateBlueprintRequest, output: UpdateBlueprintResponse, kind: :request},
      {name: :delete_blueprint, input: DeleteBlueprintRequest, output: DeleteBlueprintResponse, kind: :request},
      {name: :list_blueprints, input: ListBlueprintsRequest, output: ListBlueprintsResponse, kind: :request},
      {name: :invoke_data_automation_library_ingestion_job, input: InvokeDataAutomationLibraryIngestionJobRequest, output: InvokeDataAutomationLibraryIngestionJobResponse, kind: :request},
      {name: :get_data_automation_library_ingestion_job, input: GetDataAutomationLibraryIngestionJobRequest, output: GetDataAutomationLibraryIngestionJobResponse, kind: :request},
      {name: :list_data_automation_library_ingestion_jobs, input: ListDataAutomationLibraryIngestionJobsRequest, output: ListDataAutomationLibraryIngestionJobsResponse, kind: :request},
      {name: :create_data_automation_library, input: CreateDataAutomationLibraryRequest, output: CreateDataAutomationLibraryResponse, kind: :request},
      {name: :get_data_automation_library, input: GetDataAutomationLibraryRequest, output: GetDataAutomationLibraryResponse, kind: :request},
      {name: :update_data_automation_library, input: UpdateDataAutomationLibraryRequest, output: UpdateDataAutomationLibraryResponse, kind: :request},
      {name: :delete_data_automation_library, input: DeleteDataAutomationLibraryRequest, output: DeleteDataAutomationLibraryResponse, kind: :request},
      {name: :list_data_automation_libraries, input: ListDataAutomationLibrariesRequest, output: ListDataAutomationLibrariesResponse, kind: :request},
      {name: :create_data_automation_project, input: CreateDataAutomationProjectRequest, output: CreateDataAutomationProjectResponse, kind: :request},
      {name: :get_data_automation_project, input: GetDataAutomationProjectRequest, output: GetDataAutomationProjectResponse, kind: :request},
      {name: :update_data_automation_project, input: UpdateDataAutomationProjectRequest, output: UpdateDataAutomationProjectResponse, kind: :request},
      {name: :delete_data_automation_project, input: DeleteDataAutomationProjectRequest, output: DeleteDataAutomationProjectResponse, kind: :request},
      {name: :list_data_automation_projects, input: ListDataAutomationProjectsRequest, output: ListDataAutomationProjectsResponse, kind: :request},
    }
  end
end
