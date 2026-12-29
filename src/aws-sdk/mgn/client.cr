require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Mgn
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "mgn", sdk_id: "mgn")
    end

    # Initialize Application Migration Service.
    rest_operation initialize_service, "InitializeService", ::AWS::Mgn::InitializeServiceRequest, ::AWS::Mgn::InitializeServiceResponse, "POST", "/InitializeService",
      errors: [AccessDeniedException, ValidationException]

    # Lists import file enrichment jobs with optional filtering by job IDs.
    rest_operation list_import_file_enrichments, "ListImportFileEnrichments", ::AWS::Mgn::ListImportFileEnrichmentsRequest, ::AWS::Mgn::ListImportFileEnrichmentsResponse, "POST", "/network-migration/ListImportFileEnrichments",
      body: input.to_json, content_type: "application/json",
      errors: [ValidationException]

    # List Managed Accounts.
    rest_operation list_managed_accounts, "ListManagedAccounts", ::AWS::Mgn::ListManagedAccountsRequest, ::AWS::Mgn::ListManagedAccountsResponse, "POST", "/ListManagedAccounts",
      body: input.to_json, content_type: "application/json",
      errors: [UninitializedAccountException, ValidationException]

    # List all tags for your Application Migration Service resources.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Mgn::ListTagsForResourceRequest, ::AWS::Mgn::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Starts an import file enrichment job to process and enrich network
    # migration import files with additional metadata and IP assignment
    # strategies.
    rest_operation start_import_file_enrichment, "StartImportFileEnrichment", ::AWS::Mgn::StartImportFileEnrichmentRequest, ::AWS::Mgn::StartImportFileEnrichmentResponse, "POST", "/network-migration/StartImportFileEnrichment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Adds or overwrites only the specified tags for the specified
    # Application Migration Service resource or resources. When you specify
    # an existing tag key, the value is overwritten with the new value. Each
    # resource can have a maximum of 50 tags. Each tag consists of a key and
    # optional value.
    rest_operation tag_resource, "TagResource", ::AWS::Mgn::TagResourceRequest, nil, "POST", "/tags/{resourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the specified set of tags from the specified set of
    # Application Migration Service resources.
    rest_operation untag_resource, "UntagResource", ::AWS::Mgn::UntagResourceRequest, nil, "DELETE", "/tags/{resourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Create application.
    rest_operation create_application, "CreateApplication", ::AWS::Mgn::CreateApplicationRequest, ::AWS::Mgn::Application, "POST", "/CreateApplication",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ServiceQuotaExceededException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Delete application.
    rest_operation delete_application, "DeleteApplication", ::AWS::Mgn::DeleteApplicationRequest, ::AWS::Mgn::DeleteApplicationResponse, "POST", "/DeleteApplication",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException]

    # Retrieves all applications or multiple applications by ID.
    rest_operation list_applications, "ListApplications", ::AWS::Mgn::ListApplicationsRequest, ::AWS::Mgn::ListApplicationsResponse, "POST", "/ListApplications",
      body: input.to_json, content_type: "application/json",
      errors: [UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Archive application.
    rest_operation archive_application, "ArchiveApplication", ::AWS::Mgn::ArchiveApplicationRequest, ::AWS::Mgn::Application, "POST", "/ArchiveApplication",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Associate source servers to application.
    rest_operation associate_source_servers, "AssociateSourceServers", ::AWS::Mgn::AssociateSourceServersRequest, ::AWS::Mgn::AssociateSourceServersResponse, "POST", "/AssociateSourceServers",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, UninitializedAccountException]

    # Disassociate source servers from application.
    rest_operation disassociate_source_servers, "DisassociateSourceServers", ::AWS::Mgn::DisassociateSourceServersRequest, ::AWS::Mgn::DisassociateSourceServersResponse, "POST", "/DisassociateSourceServers",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException]

    # Unarchive application.
    rest_operation unarchive_application, "UnarchiveApplication", ::AWS::Mgn::UnarchiveApplicationRequest, ::AWS::Mgn::Application, "POST", "/UnarchiveApplication",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ServiceQuotaExceededException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Update application.
    rest_operation update_application, "UpdateApplication", ::AWS::Mgn::UpdateApplicationRequest, ::AWS::Mgn::Application, "POST", "/UpdateApplication",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Create Connector.
    rest_operation create_connector, "CreateConnector", ::AWS::Mgn::CreateConnectorRequest, ::AWS::Mgn::Connector, "POST", "/CreateConnector",
      body: input.to_json, content_type: "application/json",
      errors: [UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Update Connector.
    rest_operation update_connector, "UpdateConnector", ::AWS::Mgn::UpdateConnectorRequest, ::AWS::Mgn::Connector, "POST", "/UpdateConnector",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Delete Connector.
    rest_operation delete_connector, "DeleteConnector", ::AWS::Mgn::DeleteConnectorRequest, nil, "POST", "/DeleteConnector", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException, ValidationException]

    # List Connectors.
    rest_operation list_connectors, "ListConnectors", ::AWS::Mgn::ListConnectorsRequest, ::AWS::Mgn::ListConnectorsResponse, "POST", "/ListConnectors",
      body: input.to_json, content_type: "application/json",
      errors: [UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Start export.
    rest_operation start_export, "StartExport", ::AWS::Mgn::StartExportRequest, ::AWS::Mgn::StartExportResponse, "POST", "/StartExport",
      body: input.to_json, content_type: "application/json",
      errors: [ServiceQuotaExceededException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # List exports.
    rest_operation list_exports, "ListExports", ::AWS::Mgn::ListExportsRequest, ::AWS::Mgn::ListExportsResponse, "POST", "/ListExports",
      body: input.to_json, content_type: "application/json",
      errors: [UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # List export errors.
    rest_operation list_export_errors, "ListExportErrors", ::AWS::Mgn::ListExportErrorsRequest, ::AWS::Mgn::ListExportErrorsResponse, "POST", "/ListExportErrors",
      body: input.to_json, content_type: "application/json",
      errors: [UninitializedAccountException, ValidationException]

    # Start import.
    rest_operation start_import, "StartImport", ::AWS::Mgn::StartImportRequest, ::AWS::Mgn::StartImportResponse, "POST", "/StartImport",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # List imports.
    rest_operation list_imports, "ListImports", ::AWS::Mgn::ListImportsRequest, ::AWS::Mgn::ListImportsResponse, "POST", "/ListImports",
      body: input.to_json, content_type: "application/json",
      errors: [UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # List import errors.
    rest_operation list_import_errors, "ListImportErrors", ::AWS::Mgn::ListImportErrorsRequest, ::AWS::Mgn::ListImportErrorsResponse, "POST", "/ListImportErrors",
      body: input.to_json, content_type: "application/json",
      errors: [UninitializedAccountException, ValidationException]

    # Deletes a single Job by ID.
    rest_operation delete_job, "DeleteJob", ::AWS::Mgn::DeleteJobRequest, ::AWS::Mgn::DeleteJobResponse, "POST", "/DeleteJob",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException]

    # Returns a list of Jobs. Use the jobIDs and fromDate and toDate filters
    # to limit which jobs are returned. The response is sorted by
    # creationDateTime - latest date first. Jobs are normally created by the
    # StartTest, StartCutover, and TerminateTargetInstances APIs. Jobs are
    # also created by DiagnosticLaunch and TerminateDiagnosticInstances,
    # which are APIs available only to *Support* and only used in response
    # to relevant support tickets.
    rest_operation describe_jobs, "DescribeJobs", ::AWS::Mgn::DescribeJobsRequest, ::AWS::Mgn::DescribeJobsResponse, "POST", "/DescribeJobs",
      body: input.to_json, content_type: "application/json",
      errors: [UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves detailed job log items with paging.
    rest_operation describe_job_log_items, "DescribeJobLogItems", ::AWS::Mgn::DescribeJobLogItemsRequest, ::AWS::Mgn::DescribeJobLogItemsResponse, "POST", "/DescribeJobLogItems",
      body: input.to_json, content_type: "application/json",
      errors: [UninitializedAccountException, ValidationException]

    # Creates a new Launch Configuration Template.
    rest_operation create_launch_configuration_template, "CreateLaunchConfigurationTemplate", ::AWS::Mgn::CreateLaunchConfigurationTemplateRequest, ::AWS::Mgn::LaunchConfigurationTemplate, "POST", "/CreateLaunchConfigurationTemplate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing Launch Configuration Template by ID.
    rest_operation update_launch_configuration_template, "UpdateLaunchConfigurationTemplate", ::AWS::Mgn::UpdateLaunchConfigurationTemplateRequest, ::AWS::Mgn::LaunchConfigurationTemplate, "POST", "/UpdateLaunchConfigurationTemplate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a single Launch Configuration Template by ID.
    rest_operation delete_launch_configuration_template, "DeleteLaunchConfigurationTemplate", ::AWS::Mgn::DeleteLaunchConfigurationTemplateRequest, ::AWS::Mgn::DeleteLaunchConfigurationTemplateResponse, "POST", "/DeleteLaunchConfigurationTemplate",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException]

    # Lists all Launch Configuration Templates, filtered by Launch
    # Configuration Template IDs
    rest_operation describe_launch_configuration_templates, "DescribeLaunchConfigurationTemplates", ::AWS::Mgn::DescribeLaunchConfigurationTemplatesRequest, ::AWS::Mgn::DescribeLaunchConfigurationTemplatesResponse, "POST", "/DescribeLaunchConfigurationTemplates",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # List template post migration custom actions.
    rest_operation list_template_actions, "ListTemplateActions", ::AWS::Mgn::ListTemplateActionsRequest, ::AWS::Mgn::ListTemplateActionsResponse, "POST", "/ListTemplateActions",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException]

    # Put template post migration custom action.
    rest_operation put_template_action, "PutTemplateAction", ::AWS::Mgn::PutTemplateActionRequest, ::AWS::Mgn::TemplateActionDocument, "POST", "/PutTemplateAction",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException, ValidationException]

    # Remove template post migration custom action.
    rest_operation remove_template_action, "RemoveTemplateAction", ::AWS::Mgn::RemoveTemplateActionRequest, ::AWS::Mgn::RemoveTemplateActionResponse, "POST", "/RemoveTemplateAction",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException, ValidationException]

    # Creates a new network migration definition that specifies the source
    # and target network configuration for a migration.
    rest_operation create_network_migration_definition, "CreateNetworkMigrationDefinition", ::AWS::Mgn::CreateNetworkMigrationDefinitionRequest, ::AWS::Mgn::NetworkMigrationDefinition, "POST", "/network-migration/CreateNetworkMigrationDefinition",
      body: input.to_json, content_type: "application/json",
      errors: [ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Updates an existing network migration definition with new source or
    # target configurations.
    rest_operation update_network_migration_definition, "UpdateNetworkMigrationDefinition", ::AWS::Mgn::UpdateNetworkMigrationDefinitionRequest, ::AWS::Mgn::NetworkMigrationDefinition, "POST", "/network-migration/UpdateNetworkMigrationDefinition",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a network migration definition. This operation removes the
    # migration definition and all associated metadata.
    rest_operation delete_network_migration_definition, "DeleteNetworkMigrationDefinition", ::AWS::Mgn::DeleteNetworkMigrationDefinitionRequest, ::AWS::Mgn::DeleteNetworkMigrationDefinitionResponse, "POST", "/network-migration/DeleteNetworkMigrationDefinition",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException]

    # Lists all network migration definitions in the account, with optional
    # filtering.
    rest_operation list_network_migration_definitions, "ListNetworkMigrationDefinitions", ::AWS::Mgn::ListNetworkMigrationDefinitionsRequest, ::AWS::Mgn::ListNetworkMigrationDefinitionsResponse, "POST", "/network-migration/ListNetworkMigrationDefinitions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException],
      traits: {response_contains_sensitive: true}

    # Retrieves the details of a network migration definition including
    # source and target configurations.
    rest_operation get_network_migration_definition, "GetNetworkMigrationDefinition", ::AWS::Mgn::GetNetworkMigrationDefinitionRequest, ::AWS::Mgn::NetworkMigrationDefinition, "POST", "/network-migration/GetNetworkMigrationDefinition",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Retrieves detailed information about a specific construct within a
    # mapper segment, including its properties and configuration data.
    rest_operation get_network_migration_mapper_segment_construct, "GetNetworkMigrationMapperSegmentConstruct", ::AWS::Mgn::GetNetworkMigrationMapperSegmentConstructRequest, ::AWS::Mgn::GetNetworkMigrationMapperSegmentConstructResponse, "POST", "/network-migration/GetNetworkMigrationMapperSegmentConstruct",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Lists network migration analysis jobs for a specified execution.
    # Returns information about analysis job status and results.
    rest_operation list_network_migration_analyses, "ListNetworkMigrationAnalyses", ::AWS::Mgn::ListNetworkMigrationAnalysesRequest, ::AWS::Mgn::ListNetworkMigrationAnalysesResponse, "POST", "/network-migration/ListNetworkMigrationAnalyses",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the results of network migration analyses, showing connectivity
    # and compatibility findings for migrated resources.
    rest_operation list_network_migration_analysis_results, "ListNetworkMigrationAnalysisResults", ::AWS::Mgn::ListNetworkMigrationAnalysisResultsRequest, ::AWS::Mgn::ListNetworkMigrationAnalysisResultsResponse, "POST", "/network-migration/ListNetworkMigrationAnalysisResults",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists network migration code generation jobs, which convert network
    # mappings into infrastructure-as-code templates.
    rest_operation list_network_migration_code_generations, "ListNetworkMigrationCodeGenerations", ::AWS::Mgn::ListNetworkMigrationCodeGenerationsRequest, ::AWS::Mgn::ListNetworkMigrationCodeGenerationsResponse, "POST", "/network-migration/ListNetworkMigrationCodeGenerations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists code generation segments, which represent individual
    # infrastructure components generated as code templates.
    rest_operation list_network_migration_code_generation_segments, "ListNetworkMigrationCodeGenerationSegments", ::AWS::Mgn::ListNetworkMigrationCodeGenerationSegmentsRequest, ::AWS::Mgn::ListNetworkMigrationCodeGenerationSegmentsResponse, "POST", "/network-migration/ListNetworkMigrationCodeGenerationSegments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists CloudFormation stacks that have been deployed as part of the
    # network migration.
    rest_operation list_network_migration_deployed_stacks, "ListNetworkMigrationDeployedStacks", ::AWS::Mgn::ListNetworkMigrationDeployedStacksRequest, ::AWS::Mgn::ListNetworkMigrationDeployedStacksResponse, "POST", "/network-migration/ListNetworkMigrationDeployedStacks",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists network migration deployment jobs and their current status.
    rest_operation list_network_migration_deployments, "ListNetworkMigrationDeployments", ::AWS::Mgn::ListNetworkMigrationDeploymentsRequest, ::AWS::Mgn::ListNetworkMigrationDeployerJobResponse, "POST", "/network-migration/ListNetworkMigrationDeployments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists network migration execution instances for a given definition,
    # showing the status and progress of each execution.
    rest_operation list_network_migration_executions, "ListNetworkMigrationExecutions", ::AWS::Mgn::ListNetworkMigrationExecutionsRequest, ::AWS::Mgn::ListNetworkMigrationExecutionsResponse, "POST", "/network-migration/ListNetworkMigrationExecutions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Lists network migration insights for a network migration definition.
    rest_operation list_network_migration_insights, "ListNetworkMigrationInsights", ::AWS::Mgn::ListNetworkMigrationInsightsRequest, ::AWS::Mgn::ListNetworkMigrationInsightsResponse, "POST", "/network-migration/ListNetworkMigrationInsights",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists constructs within a mapper segment, representing individual
    # infrastructure components like VPCs, subnets, or security groups.
    rest_operation list_network_migration_mapper_segment_constructs, "ListNetworkMigrationMapperSegmentConstructs", ::AWS::Mgn::ListNetworkMigrationMapperSegmentConstructsRequest, ::AWS::Mgn::ListNetworkMigrationMapperSegmentConstructsResponse, "POST", "/network-migration/ListNetworkMigrationMapperSegmentConstructs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists mapper segments, which represent logical groupings of network
    # resources to be migrated together.
    rest_operation list_network_migration_mapper_segments, "ListNetworkMigrationMapperSegments", ::AWS::Mgn::ListNetworkMigrationMapperSegmentsRequest, ::AWS::Mgn::ListNetworkMigrationMapperSegmentsResponse, "POST", "/network-migration/ListNetworkMigrationMapperSegments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists network migration mapping jobs, which analyze and create
    # relationships between source and target network resources.
    rest_operation list_network_migration_mappings, "ListNetworkMigrationMappings", ::AWS::Mgn::ListNetworkMigrationMappingsRequest, ::AWS::Mgn::ListNetworkMigrationMappingsResponse, "POST", "/network-migration/ListNetworkMigrationMappings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists mapping update jobs, which apply customer modifications to the
    # generated network mappings.
    rest_operation list_network_migration_mapping_updates, "ListNetworkMigrationMappingUpdates", ::AWS::Mgn::ListNetworkMigrationMappingUpdatesRequest, ::AWS::Mgn::ListNetworkMigrationMappingUpdatesResponse, "POST", "/network-migration/ListNetworkMigrationMappingUpdates",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts a network migration analysis job to evaluate connectivity and
    # compatibility of the migration mappings.
    rest_operation start_network_migration_analysis, "StartNetworkMigrationAnalysis", ::AWS::Mgn::StartNetworkMigrationAnalysisRequest, ::AWS::Mgn::StartNetworkMigrationAnalysisResponse, "POST", "/network-migration/StartNetworkMigrationAnalysis",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Starts a code generation job to convert network migration mappings
    # into infrastructure-as-code templates.
    rest_operation start_network_migration_code_generation, "StartNetworkMigrationCodeGeneration", ::AWS::Mgn::StartNetworkMigrationCodeGenerationRequest, ::AWS::Mgn::StartNetworkMigrationCodeGenerationResponse, "POST", "/network-migration/StartNetworkMigrationCodeGeneration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Starts a deployment job to create the target network infrastructure
    # based on the generated code templates.
    rest_operation start_network_migration_deployment, "StartNetworkMigrationDeployment", ::AWS::Mgn::StartNetworkMigrationDeploymentRequest, ::AWS::Mgn::StartNetworkMigrationDeployerJobResponse, "POST", "/network-migration/StartNetworkMigrationDeployment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Starts the network migration mapping process for a given network
    # migration execution.
    rest_operation start_network_migration_mapping, "StartNetworkMigrationMapping", ::AWS::Mgn::StartNetworkMigrationMappingRequest, ::AWS::Mgn::StartNetworkMigrationMappingResponse, "POST", "/network-migration/StartNetworkMigrationMapping",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Starts a job to apply customer modifications to network migration
    # mappings, such as changing properties.
    rest_operation start_network_migration_mapping_update, "StartNetworkMigrationMappingUpdate", ::AWS::Mgn::StartNetworkMigrationMappingUpdateRequest, ::AWS::Mgn::StartNetworkMigrationMappingUpdateResponse, "POST", "/network-migration/StartNetworkMigrationMappingUpdate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates a mapper segment's configuration, such as changing its scope
    # tags.
    rest_operation update_network_migration_mapper_segment, "UpdateNetworkMigrationMapperSegment", ::AWS::Mgn::UpdateNetworkMigrationMapperSegmentRequest, ::AWS::Mgn::NetworkMigrationMapperSegment, "POST", "/network-migration/UpdateNetworkMigrationMapperSegment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Starts a job that runs a source action on source servers through a
    # connector.
    rest_operation start_remote_source_action_job, "StartRemoteSourceActionJob", ::AWS::Mgn::StartRemoteSourceActionJobRequest, ::AWS::Mgn::StartRemoteSourceActionJobResponse, "POST", "/StartRemoteSourceActionJob",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Lists the source action jobs in the account, with optional filtering.
    rest_operation list_remote_source_action_jobs, "ListRemoteSourceActionJobs", ::AWS::Mgn::ListRemoteSourceActionJobsRequest, ::AWS::Mgn::ListRemoteSourceActionJobsResponse, "POST", "/ListRemoteSourceActionJobs",
      body: input.to_json, content_type: "application/json",
      errors: [UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the invocations of a source action job, one for each source
    # server and source action, with optional filtering.
    rest_operation list_remote_source_action_invocations, "ListRemoteSourceActionInvocations", ::AWS::Mgn::ListRemoteSourceActionInvocationsRequest, ::AWS::Mgn::ListRemoteSourceActionInvocationsResponse, "POST", "/ListRemoteSourceActionInvocations",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException, ValidationException]

    # Creates a source action, which references a script in AWS Systems
    # Manager Parameter Store that Application Migration Service runs on
    # source environment.
    rest_operation create_remote_source_action, "CreateRemoteSourceAction", ::AWS::Mgn::CreateRemoteSourceActionRequest, ::AWS::Mgn::CreateRemoteSourceActionResponse, "POST", "/CreateRemoteSourceAction",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ServiceQuotaExceededException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a source action.
    rest_operation update_remote_source_action, "UpdateRemoteSourceAction", ::AWS::Mgn::UpdateRemoteSourceActionRequest, ::AWS::Mgn::UpdateRemoteSourceActionResponse, "POST", "/UpdateRemoteSourceAction",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a source action. This operation also deletes the invocation
    # results of the source action.
    rest_operation delete_remote_source_action, "DeleteRemoteSourceAction", ::AWS::Mgn::DeleteRemoteSourceActionRequest, ::AWS::Mgn::DeleteRemoteSourceActionResponse, "POST", "/DeleteRemoteSourceAction",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException, ValidationException]

    # Lists the source actions in the account, with optional filtering.
    rest_operation list_remote_source_actions, "ListRemoteSourceActions", ::AWS::Mgn::ListRemoteSourceActionsRequest, ::AWS::Mgn::ListRemoteSourceActionsResponse, "POST", "/ListRemoteSourceActions",
      body: input.to_json, content_type: "application/json",
      errors: [UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a new ReplicationConfigurationTemplate.
    rest_operation create_replication_configuration_template, "CreateReplicationConfigurationTemplate", ::AWS::Mgn::CreateReplicationConfigurationTemplateRequest, ::AWS::Mgn::ReplicationConfigurationTemplate, "POST", "/CreateReplicationConfigurationTemplate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a ReplicationConfigurationTemplate by ID.
    rest_operation update_replication_configuration_template, "UpdateReplicationConfigurationTemplate", ::AWS::Mgn::UpdateReplicationConfigurationTemplateRequest, ::AWS::Mgn::ReplicationConfigurationTemplate, "POST", "/UpdateReplicationConfigurationTemplate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a single Replication Configuration Template by ID
    rest_operation delete_replication_configuration_template, "DeleteReplicationConfigurationTemplate", ::AWS::Mgn::DeleteReplicationConfigurationTemplateRequest, ::AWS::Mgn::DeleteReplicationConfigurationTemplateResponse, "POST", "/DeleteReplicationConfigurationTemplate",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException]

    # Lists all ReplicationConfigurationTemplates, filtered by replication
    # configuration template IDs.
    rest_operation describe_replication_configuration_templates, "DescribeReplicationConfigurationTemplates", ::AWS::Mgn::DescribeReplicationConfigurationTemplatesRequest, ::AWS::Mgn::DescribeReplicationConfigurationTemplatesResponse, "POST", "/DescribeReplicationConfigurationTemplates",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Update Source Server.
    rest_operation update_source_server, "UpdateSourceServer", ::AWS::Mgn::UpdateSourceServerRequest, ::AWS::Mgn::SourceServer, "POST", "/UpdateSourceServer",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Deletes a single source server by ID.
    rest_operation delete_source_server, "DeleteSourceServer", ::AWS::Mgn::DeleteSourceServerRequest, ::AWS::Mgn::DeleteSourceServerResponse, "POST", "/DeleteSourceServer",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException]

    # Retrieves all SourceServers or multiple SourceServers by ID.
    rest_operation describe_source_servers, "DescribeSourceServers", ::AWS::Mgn::DescribeSourceServersRequest, ::AWS::Mgn::DescribeSourceServersResponse, "POST", "/DescribeSourceServers",
      body: input.to_json, content_type: "application/json",
      errors: [UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Allows the user to set the SourceServer.LifeCycle.state property for
    # specific Source Server IDs to one of the following: READY_FOR_TEST or
    # READY_FOR_CUTOVER. This command only works if the Source Server is
    # already launchable (dataReplicationInfo.lagDuration is not null.)
    rest_operation change_server_life_cycle_state, "ChangeServerLifeCycleState", ::AWS::Mgn::ChangeServerLifeCycleStateRequest, ::AWS::Mgn::SourceServer, "POST", "/ChangeServerLifeCycleState",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Disconnects specific Source Servers from Application Migration
    # Service. Data replication is stopped immediately. All AWS resources
    # created by Application Migration Service for enabling the replication
    # of these source servers will be terminated / deleted within 90
    # minutes. Launched Test or Cutover instances will NOT be terminated. If
    # the agent on the source server has not been prevented from
    # communicating with Application Migration Service, then it will receive
    # a command to uninstall itself (within approximately 10 minutes). The
    # following properties of the SourceServer will be changed immediately:
    # dataReplicationInfo.dataReplicationState will be set to DISCONNECTED;
    # The totalStorageBytes property for each of
    # dataReplicationInfo.replicatedDisks will be set to zero;
    # dataReplicationInfo.lagDuration and dataReplicationInfo.etaDateTime
    # will be nullified.
    rest_operation disconnect_from_service, "DisconnectFromService", ::AWS::Mgn::DisconnectFromServiceRequest, ::AWS::Mgn::SourceServer, "POST", "/DisconnectFromService",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Finalizes the cutover immediately for specific Source Servers. All AWS
    # resources created by Application Migration Service for enabling the
    # replication of these source servers will be terminated / deleted
    # within 90 minutes. Launched Test or Cutover instances will NOT be
    # terminated. The AWS Replication Agent will receive a command to
    # uninstall itself (within 10 minutes). The following properties of the
    # SourceServer will be changed immediately:
    # dataReplicationInfo.dataReplicationState will be changed to
    # DISCONNECTED; The SourceServer.lifeCycle.state will be changed to
    # CUTOVER; The totalStorageBytes property for each of
    # dataReplicationInfo.replicatedDisks will be set to zero;
    # dataReplicationInfo.lagDuration and dataReplicationInfo.etaDateTime
    # will be nullified.
    rest_operation finalize_cutover, "FinalizeCutover", ::AWS::Mgn::FinalizeCutoverRequest, ::AWS::Mgn::SourceServer, "POST", "/FinalizeCutover",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all LaunchConfigurations available, filtered by Source Server
    # IDs.
    rest_operation get_launch_configuration, "GetLaunchConfiguration", ::AWS::Mgn::GetLaunchConfigurationRequest, ::AWS::Mgn::LaunchConfiguration, "POST", "/GetLaunchConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException]

    # Gets the launch configuration defaults of a source server: the Amazon
    # Elastic Block Store (Amazon EBS) volume configuration used for the
    # disk mappings created later in the source server's Amazon Elastic
    # Compute Cloud (Amazon EC2) launch template.
    rest_operation get_launch_configuration_defaults, "GetLaunchConfigurationDefaults", ::AWS::Mgn::GetLaunchConfigurationDefaultsRequest, ::AWS::Mgn::GetLaunchConfigurationDefaultsResponse, "POST", "/GetLaunchConfigurationDefaults",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException, ValidationException]

    # Lists all ReplicationConfigurations, filtered by Source Server ID.
    rest_operation get_replication_configuration, "GetReplicationConfiguration", ::AWS::Mgn::GetReplicationConfigurationRequest, ::AWS::Mgn::ReplicationConfiguration, "POST", "/GetReplicationConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Lists the latest invocation result of each source action that ran on a
    # source server.
    rest_operation list_remote_source_action_invocation_results, "ListRemoteSourceActionInvocationResults", ::AWS::Mgn::ListRemoteSourceActionInvocationResultsRequest, ::AWS::Mgn::ListRemoteSourceActionInvocationResultsResponse, "POST", "/ListRemoteSourceActionInvocationResults",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException, ValidationException]

    # List source server post migration custom actions.
    rest_operation list_source_server_actions, "ListSourceServerActions", ::AWS::Mgn::ListSourceServerActionsRequest, ::AWS::Mgn::ListSourceServerActionsResponse, "POST", "/ListSourceServerActions",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException]

    # Archives specific Source Servers by setting the
    # SourceServer.isArchived property to true for specified SourceServers
    # by ID. This command only works for SourceServers with a lifecycle
    # state that equals DISCONNECTED or CUTOVER.
    rest_operation mark_as_archived, "MarkAsArchived", ::AWS::Mgn::MarkAsArchivedRequest, ::AWS::Mgn::SourceServer, "POST", "/MarkAsArchived",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Pause Replication.
    rest_operation pause_replication, "PauseReplication", ::AWS::Mgn::PauseReplicationRequest, ::AWS::Mgn::SourceServer, "POST", "/PauseReplication",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Put source server post migration custom action.
    rest_operation put_source_server_action, "PutSourceServerAction", ::AWS::Mgn::PutSourceServerActionRequest, ::AWS::Mgn::SourceServerActionDocument, "POST", "/PutSourceServerAction",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException, ValidationException]

    # Remove source server post migration custom action.
    rest_operation remove_source_server_action, "RemoveSourceServerAction", ::AWS::Mgn::RemoveSourceServerActionRequest, ::AWS::Mgn::RemoveSourceServerActionResponse, "POST", "/RemoveSourceServerAction",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException, ValidationException]

    # Resume Replication.
    rest_operation resume_replication, "ResumeReplication", ::AWS::Mgn::ResumeReplicationRequest, ::AWS::Mgn::SourceServer, "POST", "/ResumeReplication",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Causes the data replication initiation sequence to begin immediately
    # upon next Handshake for specified SourceServer IDs, regardless of when
    # the previous initiation started. This command will not work if the
    # SourceServer is not stalled or is in a DISCONNECTED or STOPPED state.
    rest_operation retry_data_replication, "RetryDataReplication", ::AWS::Mgn::RetryDataReplicationRequest, ::AWS::Mgn::SourceServer, "POST", "/RetryDataReplication",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Start replication for source server irrespective of its replication
    # type.
    rest_operation start_replication, "StartReplication", ::AWS::Mgn::StartReplicationRequest, ::AWS::Mgn::SourceServer, "POST", "/StartReplication",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Stop Replication.
    rest_operation stop_replication, "StopReplication", ::AWS::Mgn::StopReplicationRequest, ::AWS::Mgn::SourceServer, "POST", "/StopReplication",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates multiple LaunchConfigurations by Source Server ID.
    #
    # **Note:**
    #
    # bootMode valid values are `LEGACY_BIOS | UEFI | USE_SOURCE`
    rest_operation update_launch_configuration, "UpdateLaunchConfiguration", ::AWS::Mgn::UpdateLaunchConfigurationRequest, ::AWS::Mgn::LaunchConfiguration, "POST", "/UpdateLaunchConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException, ValidationException]

    # Updates the launch configuration defaults of a source server. They
    # apply only to disk mappings created later in the source server's
    # Amazon Elastic Compute Cloud (Amazon EC2) launch template, and members
    # you omit keep their current values.
    rest_operation update_launch_configuration_defaults, "UpdateLaunchConfigurationDefaults", ::AWS::Mgn::UpdateLaunchConfigurationDefaultsRequest, ::AWS::Mgn::UpdateLaunchConfigurationDefaultsResponse, "POST", "/UpdateLaunchConfigurationDefaults",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException, ValidationException]

    # Allows you to update multiple ReplicationConfigurations by Source
    # Server ID.
    rest_operation update_replication_configuration, "UpdateReplicationConfiguration", ::AWS::Mgn::UpdateReplicationConfigurationRequest, ::AWS::Mgn::ReplicationConfiguration, "POST", "/UpdateReplicationConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Allows you to change between the AGENT_BASED replication type and the
    # SNAPSHOT_SHIPPING replication type.
    #
    # SNAPSHOT_SHIPPING should be used for agentless replication.
    rest_operation update_source_server_replication_type, "UpdateSourceServerReplicationType", ::AWS::Mgn::UpdateSourceServerReplicationTypeRequest, ::AWS::Mgn::SourceServer, "POST", "/UpdateSourceServerReplicationType",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Launches a Cutover Instance for specific Source Servers. This command
    # starts a LAUNCH job whose initiatedBy property is StartCutover and
    # changes the SourceServer.lifeCycle.state property to CUTTING_OVER.
    rest_operation start_cutover, "StartCutover", ::AWS::Mgn::StartCutoverRequest, ::AWS::Mgn::StartCutoverResponse, "POST", "/StartCutover",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Launches a Test Instance for specific Source Servers. This command
    # starts a LAUNCH job whose initiatedBy property is StartTest and
    # changes the SourceServer.lifeCycle.state property to TESTING.
    rest_operation start_test, "StartTest", ::AWS::Mgn::StartTestRequest, ::AWS::Mgn::StartTestResponse, "POST", "/StartTest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Starts a job that terminates specific launched EC2 Test and Cutover
    # instances. This command will not work for any Source Server with a
    # lifecycle.state of TESTING, CUTTING_OVER, or CUTOVER.
    rest_operation terminate_target_instances, "TerminateTargetInstances", ::AWS::Mgn::TerminateTargetInstancesRequest, ::AWS::Mgn::TerminateTargetInstancesResponse, "POST", "/TerminateTargetInstances",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a given vCenter client by ID.
    rest_operation delete_vcenter_client, "DeleteVcenterClient", ::AWS::Mgn::DeleteVcenterClientRequest, nil, "POST", "/DeleteVcenterClient", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, UninitializedAccountException, ValidationException]

    # Returns a list of the installed vCenter clients.
    rest_operation describe_vcenter_clients, "DescribeVcenterClients", ::AWS::Mgn::DescribeVcenterClientsRequest, ::AWS::Mgn::DescribeVcenterClientsResponse, "GET", "/DescribeVcenterClients",
      errors: [ResourceNotFoundException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Create wave.
    rest_operation create_wave, "CreateWave", ::AWS::Mgn::CreateWaveRequest, ::AWS::Mgn::Wave, "POST", "/CreateWave",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ServiceQuotaExceededException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Delete wave.
    rest_operation delete_wave, "DeleteWave", ::AWS::Mgn::DeleteWaveRequest, ::AWS::Mgn::DeleteWaveResponse, "POST", "/DeleteWave",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException]

    # Retrieves all waves or multiple waves by ID.
    rest_operation list_waves, "ListWaves", ::AWS::Mgn::ListWavesRequest, ::AWS::Mgn::ListWavesResponse, "POST", "/ListWaves",
      body: input.to_json, content_type: "application/json",
      errors: [UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Archive wave.
    rest_operation archive_wave, "ArchiveWave", ::AWS::Mgn::ArchiveWaveRequest, ::AWS::Mgn::Wave, "POST", "/ArchiveWave",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Associate applications to wave.
    rest_operation associate_applications, "AssociateApplications", ::AWS::Mgn::AssociateApplicationsRequest, ::AWS::Mgn::AssociateApplicationsResponse, "POST", "/AssociateApplications",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, UninitializedAccountException]

    # Disassociate applications from wave.
    rest_operation disassociate_applications, "DisassociateApplications", ::AWS::Mgn::DisassociateApplicationsRequest, ::AWS::Mgn::DisassociateApplicationsResponse, "POST", "/DisassociateApplications",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException]

    # Unarchive wave.
    rest_operation unarchive_wave, "UnarchiveWave", ::AWS::Mgn::UnarchiveWaveRequest, ::AWS::Mgn::Wave, "POST", "/UnarchiveWave",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ServiceQuotaExceededException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Update wave.
    rest_operation update_wave, "UpdateWave", ::AWS::Mgn::UpdateWaveRequest, ::AWS::Mgn::Wave, "POST", "/UpdateWave",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    def list_import_file_enrichments_pages(input : ListImportFileEnrichmentsRequest) : ::Iterator(ListImportFileEnrichmentsResponse)
      Paginators::ListImportFileEnrichments.new(self, input)
    end

    define_kwargs_overload(:list_import_file_enrichments_pages, ListImportFileEnrichmentsRequest, ::Iterator(ListImportFileEnrichmentsResponse))

    def list_import_file_enrichments_each_item(input : ListImportFileEnrichmentsRequest) : ::Iterator(ImportFileEnrichment)
      list_import_file_enrichments_pages(input).flat_map do |page|
        page.items || ::Array(ImportFileEnrichment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_import_file_enrichments_each_item, ListImportFileEnrichmentsRequest, ::Iterator(ImportFileEnrichment))

    def list_managed_accounts_pages(input : ListManagedAccountsRequest) : ::Iterator(ListManagedAccountsResponse)
      Paginators::ListManagedAccounts.new(self, input)
    end

    define_kwargs_overload(:list_managed_accounts_pages, ListManagedAccountsRequest, ::Iterator(ListManagedAccountsResponse))

    def list_managed_accounts_each_item(input : ListManagedAccountsRequest) : ::Iterator(ManagedAccount)
      list_managed_accounts_pages(input).flat_map do |page|
        page.items || ::Array(ManagedAccount?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_accounts_each_item, ListManagedAccountsRequest, ::Iterator(ManagedAccount))

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(Application)
      list_applications_pages(input).flat_map do |page|
        page.items || ::Array(Application?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(Application))

    def list_connectors_pages(input : ListConnectorsRequest) : ::Iterator(ListConnectorsResponse)
      Paginators::ListConnectors.new(self, input)
    end

    define_kwargs_overload(:list_connectors_pages, ListConnectorsRequest, ::Iterator(ListConnectorsResponse))

    def list_connectors_each_item(input : ListConnectorsRequest) : ::Iterator(Connector)
      list_connectors_pages(input).flat_map do |page|
        page.items || ::Array(Connector?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connectors_each_item, ListConnectorsRequest, ::Iterator(Connector))

    def list_exports_pages(input : ListExportsRequest) : ::Iterator(ListExportsResponse)
      Paginators::ListExports.new(self, input)
    end

    define_kwargs_overload(:list_exports_pages, ListExportsRequest, ::Iterator(ListExportsResponse))

    def list_exports_each_item(input : ListExportsRequest) : ::Iterator(ExportTask)
      list_exports_pages(input).flat_map do |page|
        page.items || ::Array(ExportTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_exports_each_item, ListExportsRequest, ::Iterator(ExportTask))

    def list_export_errors_pages(input : ListExportErrorsRequest) : ::Iterator(ListExportErrorsResponse)
      Paginators::ListExportErrors.new(self, input)
    end

    define_kwargs_overload(:list_export_errors_pages, ListExportErrorsRequest, ::Iterator(ListExportErrorsResponse))

    def list_export_errors_each_item(input : ListExportErrorsRequest) : ::Iterator(ExportTaskError)
      list_export_errors_pages(input).flat_map do |page|
        page.items || ::Array(ExportTaskError?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_export_errors_each_item, ListExportErrorsRequest, ::Iterator(ExportTaskError))

    def list_imports_pages(input : ListImportsRequest) : ::Iterator(ListImportsResponse)
      Paginators::ListImports.new(self, input)
    end

    define_kwargs_overload(:list_imports_pages, ListImportsRequest, ::Iterator(ListImportsResponse))

    def list_imports_each_item(input : ListImportsRequest) : ::Iterator(ImportTask)
      list_imports_pages(input).flat_map do |page|
        page.items || ::Array(ImportTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_imports_each_item, ListImportsRequest, ::Iterator(ImportTask))

    def list_import_errors_pages(input : ListImportErrorsRequest) : ::Iterator(ListImportErrorsResponse)
      Paginators::ListImportErrors.new(self, input)
    end

    define_kwargs_overload(:list_import_errors_pages, ListImportErrorsRequest, ::Iterator(ListImportErrorsResponse))

    def list_import_errors_each_item(input : ListImportErrorsRequest) : ::Iterator(ImportTaskError)
      list_import_errors_pages(input).flat_map do |page|
        page.items || ::Array(ImportTaskError?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_import_errors_each_item, ListImportErrorsRequest, ::Iterator(ImportTaskError))

    def describe_jobs_pages(input : DescribeJobsRequest) : ::Iterator(DescribeJobsResponse)
      Paginators::DescribeJobs.new(self, input)
    end

    define_kwargs_overload(:describe_jobs_pages, DescribeJobsRequest, ::Iterator(DescribeJobsResponse))

    def describe_jobs_each_item(input : DescribeJobsRequest) : ::Iterator(Job)
      describe_jobs_pages(input).flat_map do |page|
        page.items || ::Array(Job?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_jobs_each_item, DescribeJobsRequest, ::Iterator(Job))

    def describe_job_log_items_pages(input : DescribeJobLogItemsRequest) : ::Iterator(DescribeJobLogItemsResponse)
      Paginators::DescribeJobLogItems.new(self, input)
    end

    define_kwargs_overload(:describe_job_log_items_pages, DescribeJobLogItemsRequest, ::Iterator(DescribeJobLogItemsResponse))

    def describe_job_log_items_each_item(input : DescribeJobLogItemsRequest) : ::Iterator(JobLog)
      describe_job_log_items_pages(input).flat_map do |page|
        page.items || ::Array(JobLog?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_job_log_items_each_item, DescribeJobLogItemsRequest, ::Iterator(JobLog))

    def describe_launch_configuration_templates_pages(input : DescribeLaunchConfigurationTemplatesRequest) : ::Iterator(DescribeLaunchConfigurationTemplatesResponse)
      Paginators::DescribeLaunchConfigurationTemplates.new(self, input)
    end

    define_kwargs_overload(:describe_launch_configuration_templates_pages, DescribeLaunchConfigurationTemplatesRequest, ::Iterator(DescribeLaunchConfigurationTemplatesResponse))

    def describe_launch_configuration_templates_each_item(input : DescribeLaunchConfigurationTemplatesRequest) : ::Iterator(LaunchConfigurationTemplate)
      describe_launch_configuration_templates_pages(input).flat_map do |page|
        page.items || ::Array(LaunchConfigurationTemplate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_launch_configuration_templates_each_item, DescribeLaunchConfigurationTemplatesRequest, ::Iterator(LaunchConfigurationTemplate))

    def list_template_actions_pages(input : ListTemplateActionsRequest) : ::Iterator(ListTemplateActionsResponse)
      Paginators::ListTemplateActions.new(self, input)
    end

    define_kwargs_overload(:list_template_actions_pages, ListTemplateActionsRequest, ::Iterator(ListTemplateActionsResponse))

    def list_template_actions_each_item(input : ListTemplateActionsRequest) : ::Iterator(TemplateActionDocument)
      list_template_actions_pages(input).flat_map do |page|
        page.items || ::Array(TemplateActionDocument?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_template_actions_each_item, ListTemplateActionsRequest, ::Iterator(TemplateActionDocument))

    def list_network_migration_definitions_pages(input : ListNetworkMigrationDefinitionsRequest) : ::Iterator(ListNetworkMigrationDefinitionsResponse)
      Paginators::ListNetworkMigrationDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_network_migration_definitions_pages, ListNetworkMigrationDefinitionsRequest, ::Iterator(ListNetworkMigrationDefinitionsResponse))

    def list_network_migration_definitions_each_item(input : ListNetworkMigrationDefinitionsRequest) : ::Iterator(NetworkMigrationDefinitionSummary)
      list_network_migration_definitions_pages(input).flat_map do |page|
        page.items || ::Array(NetworkMigrationDefinitionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_migration_definitions_each_item, ListNetworkMigrationDefinitionsRequest, ::Iterator(NetworkMigrationDefinitionSummary))

    def list_network_migration_analyses_pages(input : ListNetworkMigrationAnalysesRequest) : ::Iterator(ListNetworkMigrationAnalysesResponse)
      Paginators::ListNetworkMigrationAnalyses.new(self, input)
    end

    define_kwargs_overload(:list_network_migration_analyses_pages, ListNetworkMigrationAnalysesRequest, ::Iterator(ListNetworkMigrationAnalysesResponse))

    def list_network_migration_analyses_each_item(input : ListNetworkMigrationAnalysesRequest) : ::Iterator(NetworkMigrationAnalysisJobDetails)
      list_network_migration_analyses_pages(input).flat_map do |page|
        page.items || ::Array(NetworkMigrationAnalysisJobDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_migration_analyses_each_item, ListNetworkMigrationAnalysesRequest, ::Iterator(NetworkMigrationAnalysisJobDetails))

    def list_network_migration_analysis_results_pages(input : ListNetworkMigrationAnalysisResultsRequest) : ::Iterator(ListNetworkMigrationAnalysisResultsResponse)
      Paginators::ListNetworkMigrationAnalysisResults.new(self, input)
    end

    define_kwargs_overload(:list_network_migration_analysis_results_pages, ListNetworkMigrationAnalysisResultsRequest, ::Iterator(ListNetworkMigrationAnalysisResultsResponse))

    def list_network_migration_analysis_results_each_item(input : ListNetworkMigrationAnalysisResultsRequest) : ::Iterator(NetworkMigrationAnalysisResult)
      list_network_migration_analysis_results_pages(input).flat_map do |page|
        page.items || ::Array(NetworkMigrationAnalysisResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_migration_analysis_results_each_item, ListNetworkMigrationAnalysisResultsRequest, ::Iterator(NetworkMigrationAnalysisResult))

    def list_network_migration_code_generations_pages(input : ListNetworkMigrationCodeGenerationsRequest) : ::Iterator(ListNetworkMigrationCodeGenerationsResponse)
      Paginators::ListNetworkMigrationCodeGenerations.new(self, input)
    end

    define_kwargs_overload(:list_network_migration_code_generations_pages, ListNetworkMigrationCodeGenerationsRequest, ::Iterator(ListNetworkMigrationCodeGenerationsResponse))

    def list_network_migration_code_generations_each_item(input : ListNetworkMigrationCodeGenerationsRequest) : ::Iterator(NetworkMigrationCodeGenerationJobDetails)
      list_network_migration_code_generations_pages(input).flat_map do |page|
        page.items || ::Array(NetworkMigrationCodeGenerationJobDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_migration_code_generations_each_item, ListNetworkMigrationCodeGenerationsRequest, ::Iterator(NetworkMigrationCodeGenerationJobDetails))

    def list_network_migration_code_generation_segments_pages(input : ListNetworkMigrationCodeGenerationSegmentsRequest) : ::Iterator(ListNetworkMigrationCodeGenerationSegmentsResponse)
      Paginators::ListNetworkMigrationCodeGenerationSegments.new(self, input)
    end

    define_kwargs_overload(:list_network_migration_code_generation_segments_pages, ListNetworkMigrationCodeGenerationSegmentsRequest, ::Iterator(ListNetworkMigrationCodeGenerationSegmentsResponse))

    def list_network_migration_code_generation_segments_each_item(input : ListNetworkMigrationCodeGenerationSegmentsRequest) : ::Iterator(NetworkMigrationCodeGenerationSegment)
      list_network_migration_code_generation_segments_pages(input).flat_map do |page|
        page.items || ::Array(NetworkMigrationCodeGenerationSegment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_migration_code_generation_segments_each_item, ListNetworkMigrationCodeGenerationSegmentsRequest, ::Iterator(NetworkMigrationCodeGenerationSegment))

    def list_network_migration_deployed_stacks_pages(input : ListNetworkMigrationDeployedStacksRequest) : ::Iterator(ListNetworkMigrationDeployedStacksResponse)
      Paginators::ListNetworkMigrationDeployedStacks.new(self, input)
    end

    define_kwargs_overload(:list_network_migration_deployed_stacks_pages, ListNetworkMigrationDeployedStacksRequest, ::Iterator(ListNetworkMigrationDeployedStacksResponse))

    def list_network_migration_deployed_stacks_each_item(input : ListNetworkMigrationDeployedStacksRequest) : ::Iterator(NetworkMigrationDeployedStackDetails)
      list_network_migration_deployed_stacks_pages(input).flat_map do |page|
        page.items || ::Array(NetworkMigrationDeployedStackDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_migration_deployed_stacks_each_item, ListNetworkMigrationDeployedStacksRequest, ::Iterator(NetworkMigrationDeployedStackDetails))

    def list_network_migration_deployments_pages(input : ListNetworkMigrationDeploymentsRequest) : ::Iterator(ListNetworkMigrationDeployerJobResponse)
      Paginators::ListNetworkMigrationDeployments.new(self, input)
    end

    define_kwargs_overload(:list_network_migration_deployments_pages, ListNetworkMigrationDeploymentsRequest, ::Iterator(ListNetworkMigrationDeployerJobResponse))

    def list_network_migration_deployments_each_item(input : ListNetworkMigrationDeploymentsRequest) : ::Iterator(NetworkMigrationDeployerJobDetails)
      list_network_migration_deployments_pages(input).flat_map do |page|
        page.items || ::Array(NetworkMigrationDeployerJobDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_migration_deployments_each_item, ListNetworkMigrationDeploymentsRequest, ::Iterator(NetworkMigrationDeployerJobDetails))

    def list_network_migration_executions_pages(input : ListNetworkMigrationExecutionsRequest) : ::Iterator(ListNetworkMigrationExecutionsResponse)
      Paginators::ListNetworkMigrationExecutions.new(self, input)
    end

    define_kwargs_overload(:list_network_migration_executions_pages, ListNetworkMigrationExecutionsRequest, ::Iterator(ListNetworkMigrationExecutionsResponse))

    def list_network_migration_executions_each_item(input : ListNetworkMigrationExecutionsRequest) : ::Iterator(NetworkMigrationExecution)
      list_network_migration_executions_pages(input).flat_map do |page|
        page.items || ::Array(NetworkMigrationExecution?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_migration_executions_each_item, ListNetworkMigrationExecutionsRequest, ::Iterator(NetworkMigrationExecution))

    def list_network_migration_insights_pages(input : ListNetworkMigrationInsightsRequest) : ::Iterator(ListNetworkMigrationInsightsResponse)
      Paginators::ListNetworkMigrationInsights.new(self, input)
    end

    define_kwargs_overload(:list_network_migration_insights_pages, ListNetworkMigrationInsightsRequest, ::Iterator(ListNetworkMigrationInsightsResponse))

    def list_network_migration_insights_each_item(input : ListNetworkMigrationInsightsRequest) : ::Iterator(NetworkMigrationInsight)
      list_network_migration_insights_pages(input).flat_map do |page|
        page.items || ::Array(NetworkMigrationInsight?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_migration_insights_each_item, ListNetworkMigrationInsightsRequest, ::Iterator(NetworkMigrationInsight))

    def list_network_migration_mapper_segment_constructs_pages(input : ListNetworkMigrationMapperSegmentConstructsRequest) : ::Iterator(ListNetworkMigrationMapperSegmentConstructsResponse)
      Paginators::ListNetworkMigrationMapperSegmentConstructs.new(self, input)
    end

    define_kwargs_overload(:list_network_migration_mapper_segment_constructs_pages, ListNetworkMigrationMapperSegmentConstructsRequest, ::Iterator(ListNetworkMigrationMapperSegmentConstructsResponse))

    def list_network_migration_mapper_segment_constructs_each_item(input : ListNetworkMigrationMapperSegmentConstructsRequest) : ::Iterator(NetworkMigrationMapperSegmentConstruct)
      list_network_migration_mapper_segment_constructs_pages(input).flat_map do |page|
        page.items || ::Array(NetworkMigrationMapperSegmentConstruct?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_migration_mapper_segment_constructs_each_item, ListNetworkMigrationMapperSegmentConstructsRequest, ::Iterator(NetworkMigrationMapperSegmentConstruct))

    def list_network_migration_mapper_segments_pages(input : ListNetworkMigrationMapperSegmentsRequest) : ::Iterator(ListNetworkMigrationMapperSegmentsResponse)
      Paginators::ListNetworkMigrationMapperSegments.new(self, input)
    end

    define_kwargs_overload(:list_network_migration_mapper_segments_pages, ListNetworkMigrationMapperSegmentsRequest, ::Iterator(ListNetworkMigrationMapperSegmentsResponse))

    def list_network_migration_mapper_segments_each_item(input : ListNetworkMigrationMapperSegmentsRequest) : ::Iterator(NetworkMigrationMapperSegment)
      list_network_migration_mapper_segments_pages(input).flat_map do |page|
        page.items || ::Array(NetworkMigrationMapperSegment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_migration_mapper_segments_each_item, ListNetworkMigrationMapperSegmentsRequest, ::Iterator(NetworkMigrationMapperSegment))

    def list_network_migration_mappings_pages(input : ListNetworkMigrationMappingsRequest) : ::Iterator(ListNetworkMigrationMappingsResponse)
      Paginators::ListNetworkMigrationMappings.new(self, input)
    end

    define_kwargs_overload(:list_network_migration_mappings_pages, ListNetworkMigrationMappingsRequest, ::Iterator(ListNetworkMigrationMappingsResponse))

    def list_network_migration_mappings_each_item(input : ListNetworkMigrationMappingsRequest) : ::Iterator(NetworkMigrationMappingJobDetails)
      list_network_migration_mappings_pages(input).flat_map do |page|
        page.items || ::Array(NetworkMigrationMappingJobDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_migration_mappings_each_item, ListNetworkMigrationMappingsRequest, ::Iterator(NetworkMigrationMappingJobDetails))

    def list_network_migration_mapping_updates_pages(input : ListNetworkMigrationMappingUpdatesRequest) : ::Iterator(ListNetworkMigrationMappingUpdatesResponse)
      Paginators::ListNetworkMigrationMappingUpdates.new(self, input)
    end

    define_kwargs_overload(:list_network_migration_mapping_updates_pages, ListNetworkMigrationMappingUpdatesRequest, ::Iterator(ListNetworkMigrationMappingUpdatesResponse))

    def list_network_migration_mapping_updates_each_item(input : ListNetworkMigrationMappingUpdatesRequest) : ::Iterator(NetworkMigrationMappingUpdateJobDetails)
      list_network_migration_mapping_updates_pages(input).flat_map do |page|
        page.items || ::Array(NetworkMigrationMappingUpdateJobDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_migration_mapping_updates_each_item, ListNetworkMigrationMappingUpdatesRequest, ::Iterator(NetworkMigrationMappingUpdateJobDetails))

    def list_remote_source_action_jobs_pages(input : ListRemoteSourceActionJobsRequest) : ::Iterator(ListRemoteSourceActionJobsResponse)
      Paginators::ListRemoteSourceActionJobs.new(self, input)
    end

    define_kwargs_overload(:list_remote_source_action_jobs_pages, ListRemoteSourceActionJobsRequest, ::Iterator(ListRemoteSourceActionJobsResponse))

    def list_remote_source_action_jobs_each_item(input : ListRemoteSourceActionJobsRequest) : ::Iterator(RemoteSourceActionJob)
      list_remote_source_action_jobs_pages(input).flat_map do |page|
        page.items || ::Array(RemoteSourceActionJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_remote_source_action_jobs_each_item, ListRemoteSourceActionJobsRequest, ::Iterator(RemoteSourceActionJob))

    def list_remote_source_action_invocations_pages(input : ListRemoteSourceActionInvocationsRequest) : ::Iterator(ListRemoteSourceActionInvocationsResponse)
      Paginators::ListRemoteSourceActionInvocations.new(self, input)
    end

    define_kwargs_overload(:list_remote_source_action_invocations_pages, ListRemoteSourceActionInvocationsRequest, ::Iterator(ListRemoteSourceActionInvocationsResponse))

    def list_remote_source_action_invocations_each_item(input : ListRemoteSourceActionInvocationsRequest) : ::Iterator(RemoteSourceActionInvocation)
      list_remote_source_action_invocations_pages(input).flat_map do |page|
        page.items || ::Array(RemoteSourceActionInvocation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_remote_source_action_invocations_each_item, ListRemoteSourceActionInvocationsRequest, ::Iterator(RemoteSourceActionInvocation))

    def list_remote_source_actions_pages(input : ListRemoteSourceActionsRequest) : ::Iterator(ListRemoteSourceActionsResponse)
      Paginators::ListRemoteSourceActions.new(self, input)
    end

    define_kwargs_overload(:list_remote_source_actions_pages, ListRemoteSourceActionsRequest, ::Iterator(ListRemoteSourceActionsResponse))

    def list_remote_source_actions_each_item(input : ListRemoteSourceActionsRequest) : ::Iterator(RemoteSourceAction)
      list_remote_source_actions_pages(input).flat_map do |page|
        page.items || ::Array(RemoteSourceAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_remote_source_actions_each_item, ListRemoteSourceActionsRequest, ::Iterator(RemoteSourceAction))

    def describe_replication_configuration_templates_pages(input : DescribeReplicationConfigurationTemplatesRequest) : ::Iterator(DescribeReplicationConfigurationTemplatesResponse)
      Paginators::DescribeReplicationConfigurationTemplates.new(self, input)
    end

    define_kwargs_overload(:describe_replication_configuration_templates_pages, DescribeReplicationConfigurationTemplatesRequest, ::Iterator(DescribeReplicationConfigurationTemplatesResponse))

    def describe_replication_configuration_templates_each_item(input : DescribeReplicationConfigurationTemplatesRequest) : ::Iterator(ReplicationConfigurationTemplate)
      describe_replication_configuration_templates_pages(input).flat_map do |page|
        page.items || ::Array(ReplicationConfigurationTemplate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replication_configuration_templates_each_item, DescribeReplicationConfigurationTemplatesRequest, ::Iterator(ReplicationConfigurationTemplate))

    def describe_source_servers_pages(input : DescribeSourceServersRequest) : ::Iterator(DescribeSourceServersResponse)
      Paginators::DescribeSourceServers.new(self, input)
    end

    define_kwargs_overload(:describe_source_servers_pages, DescribeSourceServersRequest, ::Iterator(DescribeSourceServersResponse))

    def describe_source_servers_each_item(input : DescribeSourceServersRequest) : ::Iterator(SourceServer)
      describe_source_servers_pages(input).flat_map do |page|
        page.items || ::Array(SourceServer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_source_servers_each_item, DescribeSourceServersRequest, ::Iterator(SourceServer))

    def list_remote_source_action_invocation_results_pages(input : ListRemoteSourceActionInvocationResultsRequest) : ::Iterator(ListRemoteSourceActionInvocationResultsResponse)
      Paginators::ListRemoteSourceActionInvocationResults.new(self, input)
    end

    define_kwargs_overload(:list_remote_source_action_invocation_results_pages, ListRemoteSourceActionInvocationResultsRequest, ::Iterator(ListRemoteSourceActionInvocationResultsResponse))

    def list_remote_source_action_invocation_results_each_item(input : ListRemoteSourceActionInvocationResultsRequest) : ::Iterator(RemoteSourceActionInvocationResult)
      list_remote_source_action_invocation_results_pages(input).flat_map do |page|
        page.items || ::Array(RemoteSourceActionInvocationResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_remote_source_action_invocation_results_each_item, ListRemoteSourceActionInvocationResultsRequest, ::Iterator(RemoteSourceActionInvocationResult))

    def list_source_server_actions_pages(input : ListSourceServerActionsRequest) : ::Iterator(ListSourceServerActionsResponse)
      Paginators::ListSourceServerActions.new(self, input)
    end

    define_kwargs_overload(:list_source_server_actions_pages, ListSourceServerActionsRequest, ::Iterator(ListSourceServerActionsResponse))

    def list_source_server_actions_each_item(input : ListSourceServerActionsRequest) : ::Iterator(SourceServerActionDocument)
      list_source_server_actions_pages(input).flat_map do |page|
        page.items || ::Array(SourceServerActionDocument?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_source_server_actions_each_item, ListSourceServerActionsRequest, ::Iterator(SourceServerActionDocument))

    def describe_vcenter_clients_pages(input : DescribeVcenterClientsRequest) : ::Iterator(DescribeVcenterClientsResponse)
      Paginators::DescribeVcenterClients.new(self, input)
    end

    define_kwargs_overload(:describe_vcenter_clients_pages, DescribeVcenterClientsRequest, ::Iterator(DescribeVcenterClientsResponse))

    def describe_vcenter_clients_each_item(input : DescribeVcenterClientsRequest) : ::Iterator(VcenterClient)
      describe_vcenter_clients_pages(input).flat_map do |page|
        page.items || ::Array(VcenterClient?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_vcenter_clients_each_item, DescribeVcenterClientsRequest, ::Iterator(VcenterClient))

    def list_waves_pages(input : ListWavesRequest) : ::Iterator(ListWavesResponse)
      Paginators::ListWaves.new(self, input)
    end

    define_kwargs_overload(:list_waves_pages, ListWavesRequest, ::Iterator(ListWavesResponse))

    def list_waves_each_item(input : ListWavesRequest) : ::Iterator(Wave)
      list_waves_pages(input).flat_map do |page|
        page.items || ::Array(Wave?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_waves_each_item, ListWavesRequest, ::Iterator(Wave))
    OPERATIONS = {
      {name: :initialize_service, input: InitializeServiceRequest, output: InitializeServiceResponse, kind: :request},
      {name: :list_import_file_enrichments, input: ListImportFileEnrichmentsRequest, output: ListImportFileEnrichmentsResponse, kind: :request},
      {name: :list_managed_accounts, input: ListManagedAccountsRequest, output: ListManagedAccountsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_import_file_enrichment, input: StartImportFileEnrichmentRequest, output: StartImportFileEnrichmentResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: Application, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: DeleteApplicationResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :archive_application, input: ArchiveApplicationRequest, output: Application, kind: :request},
      {name: :associate_source_servers, input: AssociateSourceServersRequest, output: AssociateSourceServersResponse, kind: :request},
      {name: :disassociate_source_servers, input: DisassociateSourceServersRequest, output: DisassociateSourceServersResponse, kind: :request},
      {name: :unarchive_application, input: UnarchiveApplicationRequest, output: Application, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: Application, kind: :request},
      {name: :create_connector, input: CreateConnectorRequest, output: Connector, kind: :request},
      {name: :update_connector, input: UpdateConnectorRequest, output: Connector, kind: :request},
      {name: :delete_connector, input: DeleteConnectorRequest, output: Nil, kind: :request},
      {name: :list_connectors, input: ListConnectorsRequest, output: ListConnectorsResponse, kind: :request},
      {name: :start_export, input: StartExportRequest, output: StartExportResponse, kind: :request},
      {name: :list_exports, input: ListExportsRequest, output: ListExportsResponse, kind: :request},
      {name: :list_export_errors, input: ListExportErrorsRequest, output: ListExportErrorsResponse, kind: :request},
      {name: :start_import, input: StartImportRequest, output: StartImportResponse, kind: :request},
      {name: :list_imports, input: ListImportsRequest, output: ListImportsResponse, kind: :request},
      {name: :list_import_errors, input: ListImportErrorsRequest, output: ListImportErrorsResponse, kind: :request},
      {name: :delete_job, input: DeleteJobRequest, output: DeleteJobResponse, kind: :request},
      {name: :describe_jobs, input: DescribeJobsRequest, output: DescribeJobsResponse, kind: :request},
      {name: :describe_job_log_items, input: DescribeJobLogItemsRequest, output: DescribeJobLogItemsResponse, kind: :request},
      {name: :create_launch_configuration_template, input: CreateLaunchConfigurationTemplateRequest, output: LaunchConfigurationTemplate, kind: :request},
      {name: :update_launch_configuration_template, input: UpdateLaunchConfigurationTemplateRequest, output: LaunchConfigurationTemplate, kind: :request},
      {name: :delete_launch_configuration_template, input: DeleteLaunchConfigurationTemplateRequest, output: DeleteLaunchConfigurationTemplateResponse, kind: :request},
      {name: :describe_launch_configuration_templates, input: DescribeLaunchConfigurationTemplatesRequest, output: DescribeLaunchConfigurationTemplatesResponse, kind: :request},
      {name: :list_template_actions, input: ListTemplateActionsRequest, output: ListTemplateActionsResponse, kind: :request},
      {name: :put_template_action, input: PutTemplateActionRequest, output: TemplateActionDocument, kind: :request},
      {name: :remove_template_action, input: RemoveTemplateActionRequest, output: RemoveTemplateActionResponse, kind: :request},
      {name: :create_network_migration_definition, input: CreateNetworkMigrationDefinitionRequest, output: NetworkMigrationDefinition, kind: :request},
      {name: :update_network_migration_definition, input: UpdateNetworkMigrationDefinitionRequest, output: NetworkMigrationDefinition, kind: :request},
      {name: :delete_network_migration_definition, input: DeleteNetworkMigrationDefinitionRequest, output: DeleteNetworkMigrationDefinitionResponse, kind: :request},
      {name: :list_network_migration_definitions, input: ListNetworkMigrationDefinitionsRequest, output: ListNetworkMigrationDefinitionsResponse, kind: :request},
      {name: :get_network_migration_definition, input: GetNetworkMigrationDefinitionRequest, output: NetworkMigrationDefinition, kind: :request},
      {name: :get_network_migration_mapper_segment_construct, input: GetNetworkMigrationMapperSegmentConstructRequest, output: GetNetworkMigrationMapperSegmentConstructResponse, kind: :request},
      {name: :list_network_migration_analyses, input: ListNetworkMigrationAnalysesRequest, output: ListNetworkMigrationAnalysesResponse, kind: :request},
      {name: :list_network_migration_analysis_results, input: ListNetworkMigrationAnalysisResultsRequest, output: ListNetworkMigrationAnalysisResultsResponse, kind: :request},
      {name: :list_network_migration_code_generations, input: ListNetworkMigrationCodeGenerationsRequest, output: ListNetworkMigrationCodeGenerationsResponse, kind: :request},
      {name: :list_network_migration_code_generation_segments, input: ListNetworkMigrationCodeGenerationSegmentsRequest, output: ListNetworkMigrationCodeGenerationSegmentsResponse, kind: :request},
      {name: :list_network_migration_deployed_stacks, input: ListNetworkMigrationDeployedStacksRequest, output: ListNetworkMigrationDeployedStacksResponse, kind: :request},
      {name: :list_network_migration_deployments, input: ListNetworkMigrationDeploymentsRequest, output: ListNetworkMigrationDeployerJobResponse, kind: :request},
      {name: :list_network_migration_executions, input: ListNetworkMigrationExecutionsRequest, output: ListNetworkMigrationExecutionsResponse, kind: :request},
      {name: :list_network_migration_insights, input: ListNetworkMigrationInsightsRequest, output: ListNetworkMigrationInsightsResponse, kind: :request},
      {name: :list_network_migration_mapper_segment_constructs, input: ListNetworkMigrationMapperSegmentConstructsRequest, output: ListNetworkMigrationMapperSegmentConstructsResponse, kind: :request},
      {name: :list_network_migration_mapper_segments, input: ListNetworkMigrationMapperSegmentsRequest, output: ListNetworkMigrationMapperSegmentsResponse, kind: :request},
      {name: :list_network_migration_mappings, input: ListNetworkMigrationMappingsRequest, output: ListNetworkMigrationMappingsResponse, kind: :request},
      {name: :list_network_migration_mapping_updates, input: ListNetworkMigrationMappingUpdatesRequest, output: ListNetworkMigrationMappingUpdatesResponse, kind: :request},
      {name: :start_network_migration_analysis, input: StartNetworkMigrationAnalysisRequest, output: StartNetworkMigrationAnalysisResponse, kind: :request},
      {name: :start_network_migration_code_generation, input: StartNetworkMigrationCodeGenerationRequest, output: StartNetworkMigrationCodeGenerationResponse, kind: :request},
      {name: :start_network_migration_deployment, input: StartNetworkMigrationDeploymentRequest, output: StartNetworkMigrationDeployerJobResponse, kind: :request},
      {name: :start_network_migration_mapping, input: StartNetworkMigrationMappingRequest, output: StartNetworkMigrationMappingResponse, kind: :request},
      {name: :start_network_migration_mapping_update, input: StartNetworkMigrationMappingUpdateRequest, output: StartNetworkMigrationMappingUpdateResponse, kind: :request},
      {name: :update_network_migration_mapper_segment, input: UpdateNetworkMigrationMapperSegmentRequest, output: NetworkMigrationMapperSegment, kind: :request},
      {name: :start_remote_source_action_job, input: StartRemoteSourceActionJobRequest, output: StartRemoteSourceActionJobResponse, kind: :request},
      {name: :list_remote_source_action_jobs, input: ListRemoteSourceActionJobsRequest, output: ListRemoteSourceActionJobsResponse, kind: :request},
      {name: :list_remote_source_action_invocations, input: ListRemoteSourceActionInvocationsRequest, output: ListRemoteSourceActionInvocationsResponse, kind: :request},
      {name: :create_remote_source_action, input: CreateRemoteSourceActionRequest, output: CreateRemoteSourceActionResponse, kind: :request},
      {name: :update_remote_source_action, input: UpdateRemoteSourceActionRequest, output: UpdateRemoteSourceActionResponse, kind: :request},
      {name: :delete_remote_source_action, input: DeleteRemoteSourceActionRequest, output: DeleteRemoteSourceActionResponse, kind: :request},
      {name: :list_remote_source_actions, input: ListRemoteSourceActionsRequest, output: ListRemoteSourceActionsResponse, kind: :request},
      {name: :create_replication_configuration_template, input: CreateReplicationConfigurationTemplateRequest, output: ReplicationConfigurationTemplate, kind: :request},
      {name: :update_replication_configuration_template, input: UpdateReplicationConfigurationTemplateRequest, output: ReplicationConfigurationTemplate, kind: :request},
      {name: :delete_replication_configuration_template, input: DeleteReplicationConfigurationTemplateRequest, output: DeleteReplicationConfigurationTemplateResponse, kind: :request},
      {name: :describe_replication_configuration_templates, input: DescribeReplicationConfigurationTemplatesRequest, output: DescribeReplicationConfigurationTemplatesResponse, kind: :request},
      {name: :update_source_server, input: UpdateSourceServerRequest, output: SourceServer, kind: :request},
      {name: :delete_source_server, input: DeleteSourceServerRequest, output: DeleteSourceServerResponse, kind: :request},
      {name: :describe_source_servers, input: DescribeSourceServersRequest, output: DescribeSourceServersResponse, kind: :request},
      {name: :change_server_life_cycle_state, input: ChangeServerLifeCycleStateRequest, output: SourceServer, kind: :request},
      {name: :disconnect_from_service, input: DisconnectFromServiceRequest, output: SourceServer, kind: :request},
      {name: :finalize_cutover, input: FinalizeCutoverRequest, output: SourceServer, kind: :request},
      {name: :get_launch_configuration, input: GetLaunchConfigurationRequest, output: LaunchConfiguration, kind: :request},
      {name: :get_launch_configuration_defaults, input: GetLaunchConfigurationDefaultsRequest, output: GetLaunchConfigurationDefaultsResponse, kind: :request},
      {name: :get_replication_configuration, input: GetReplicationConfigurationRequest, output: ReplicationConfiguration, kind: :request},
      {name: :list_remote_source_action_invocation_results, input: ListRemoteSourceActionInvocationResultsRequest, output: ListRemoteSourceActionInvocationResultsResponse, kind: :request},
      {name: :list_source_server_actions, input: ListSourceServerActionsRequest, output: ListSourceServerActionsResponse, kind: :request},
      {name: :mark_as_archived, input: MarkAsArchivedRequest, output: SourceServer, kind: :request},
      {name: :pause_replication, input: PauseReplicationRequest, output: SourceServer, kind: :request},
      {name: :put_source_server_action, input: PutSourceServerActionRequest, output: SourceServerActionDocument, kind: :request},
      {name: :remove_source_server_action, input: RemoveSourceServerActionRequest, output: RemoveSourceServerActionResponse, kind: :request},
      {name: :resume_replication, input: ResumeReplicationRequest, output: SourceServer, kind: :request},
      {name: :retry_data_replication, input: RetryDataReplicationRequest, output: SourceServer, kind: :request},
      {name: :start_replication, input: StartReplicationRequest, output: SourceServer, kind: :request},
      {name: :stop_replication, input: StopReplicationRequest, output: SourceServer, kind: :request},
      {name: :update_launch_configuration, input: UpdateLaunchConfigurationRequest, output: LaunchConfiguration, kind: :request},
      {name: :update_launch_configuration_defaults, input: UpdateLaunchConfigurationDefaultsRequest, output: UpdateLaunchConfigurationDefaultsResponse, kind: :request},
      {name: :update_replication_configuration, input: UpdateReplicationConfigurationRequest, output: ReplicationConfiguration, kind: :request},
      {name: :update_source_server_replication_type, input: UpdateSourceServerReplicationTypeRequest, output: SourceServer, kind: :request},
      {name: :start_cutover, input: StartCutoverRequest, output: StartCutoverResponse, kind: :request},
      {name: :start_test, input: StartTestRequest, output: StartTestResponse, kind: :request},
      {name: :terminate_target_instances, input: TerminateTargetInstancesRequest, output: TerminateTargetInstancesResponse, kind: :request},
      {name: :delete_vcenter_client, input: DeleteVcenterClientRequest, output: Nil, kind: :request},
      {name: :describe_vcenter_clients, input: DescribeVcenterClientsRequest, output: DescribeVcenterClientsResponse, kind: :request},
      {name: :create_wave, input: CreateWaveRequest, output: Wave, kind: :request},
      {name: :delete_wave, input: DeleteWaveRequest, output: DeleteWaveResponse, kind: :request},
      {name: :list_waves, input: ListWavesRequest, output: ListWavesResponse, kind: :request},
      {name: :archive_wave, input: ArchiveWaveRequest, output: Wave, kind: :request},
      {name: :associate_applications, input: AssociateApplicationsRequest, output: AssociateApplicationsResponse, kind: :request},
      {name: :disassociate_applications, input: DisassociateApplicationsRequest, output: DisassociateApplicationsResponse, kind: :request},
      {name: :unarchive_wave, input: UnarchiveWaveRequest, output: Wave, kind: :request},
      {name: :update_wave, input: UpdateWaveRequest, output: Wave, kind: :request},
    }
  end
end
