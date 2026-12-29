require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::EntityResolution
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "entityresolution", sdk_id: "EntityResolution")
    end

    private RETRYABLE_ERRORS_ADDPOLICYSTATEMENT       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ADDPOLICYSTATEMENT      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHDELETEUNIQUEID      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEIDMAPPINGWORKFLOW  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEIDMAPPINGWORKFLOW = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEIDNAMESPACE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEIDNAMESPACE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMATCHINGWORKFLOW   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEMATCHINGWORKFLOW  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESCHEMAMAPPING      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESCHEMAMAPPING     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEIDMAPPINGWORKFLOW  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEIDMAPPINGWORKFLOW = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEIDNAMESPACE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEIDNAMESPACE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEMATCHINGWORKFLOW   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEMATCHINGWORKFLOW  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPOLICYSTATEMENT    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPOLICYSTATEMENT   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESCHEMAMAPPING      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESCHEMAMAPPING     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GENERATEMATCHID          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GENERATEMATCHID         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETIDMAPPINGJOB          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETIDMAPPINGJOB         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETIDMAPPINGWORKFLOW     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETIDMAPPINGWORKFLOW    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETIDNAMESPACE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETIDNAMESPACE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMATCHID               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMATCHID              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMATCHINGJOB           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMATCHINGJOB          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMATCHINGWORKFLOW      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMATCHINGWORKFLOW     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPOLICY                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPOLICY               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROVIDERSERVICE       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPROVIDERSERVICE      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSCHEMAMAPPING         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSCHEMAMAPPING        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTIDMAPPINGJOBS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTIDMAPPINGJOBS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTIDMAPPINGWORKFLOWS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTIDMAPPINGWORKFLOWS  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTIDNAMESPACES         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTIDNAMESPACES        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMATCHINGJOBS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMATCHINGJOBS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMATCHINGWORKFLOWS    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMATCHINGWORKFLOWS   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROVIDERSERVICES     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPROVIDERSERVICES    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSCHEMAMAPPINGS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSCHEMAMAPPINGS      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_PUTPOLICY                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTPOLICY               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTIDMAPPINGJOB        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTIDMAPPINGJOB       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTMATCHINGJOB         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTMATCHINGJOB        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE            = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEIDMAPPINGWORKFLOW  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEIDMAPPINGWORKFLOW = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEIDNAMESPACE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEIDNAMESPACE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMATCHINGWORKFLOW   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEMATCHINGWORKFLOW  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESCHEMAMAPPING      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESCHEMAMAPPING     = ::Set(::String){"ThrottlingException"}
    # Adds a policy statement object. To retrieve a list of existing policy
    # statements, use the `GetPolicy` API.
    rest_operation add_policy_statement, "AddPolicyStatement", ::AWS::EntityResolution::AddPolicyStatementRequest, ::AWS::EntityResolution::AddPolicyStatementResponse, "POST", "/policies/{arn}/{statementId}", path_shape: "AddPolicyStatementInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ADDPOLICYSTATEMENT, throttling_error_codes: THROTTLING_ERRORS_ADDPOLICYSTATEMENT}

    # Deletes multiple unique IDs in a matching workflow.
    rest_operation batch_delete_unique_id, "BatchDeleteUniqueId", ::AWS::EntityResolution::BatchDeleteUniqueIdRequest, ::AWS::EntityResolution::BatchDeleteUniqueIdResponse, "DELETE", "/matchingworkflows/{workflowName}/uniqueids", path_shape: "BatchDeleteUniqueIdInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHDELETEUNIQUEID}

    # Creates an `IdMappingWorkflow` object which stores the configuration
    # of the data processing job to be run. Each `IdMappingWorkflow` must
    # have a unique workflow name. To modify an existing workflow, use the
    # UpdateIdMappingWorkflow API.
    #
    # **Important:**
    #
    # Incremental processing is not supported for ID mapping workflows.
    rest_operation create_id_mapping_workflow, "CreateIdMappingWorkflow", ::AWS::EntityResolution::CreateIdMappingWorkflowRequest, ::AWS::EntityResolution::CreateIdMappingWorkflowResponse, "POST", "/idmappingworkflows",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ExceedsLimitException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEIDMAPPINGWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_CREATEIDMAPPINGWORKFLOW}

    # Creates an ID namespace object which will help customers provide
    # metadata explaining their dataset and how to use it. Each ID namespace
    # must have a unique name. To modify an existing ID namespace, use the
    # UpdateIdNamespace API.
    rest_operation create_id_namespace, "CreateIdNamespace", ::AWS::EntityResolution::CreateIdNamespaceRequest, ::AWS::EntityResolution::CreateIdNamespaceResponse, "POST", "/idnamespaces",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ExceedsLimitException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEIDNAMESPACE, throttling_error_codes: THROTTLING_ERRORS_CREATEIDNAMESPACE}

    # Creates a matching workflow that defines the configuration for a data
    # processing job. The workflow name must be unique. To modify an
    # existing workflow, use `UpdateMatchingWorkflow`.
    #
    # **Important:**
    #
    # For workflows where `resolutionType` is `PROVIDER`, incremental
    # processing is not supported.
    rest_operation create_matching_workflow, "CreateMatchingWorkflow", ::AWS::EntityResolution::CreateMatchingWorkflowRequest, ::AWS::EntityResolution::CreateMatchingWorkflowResponse, "POST", "/matchingworkflows",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ExceedsLimitException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEMATCHINGWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_CREATEMATCHINGWORKFLOW}

    # Creates a schema mapping, which defines the schema of the input
    # customer records table. The `SchemaMapping` also provides Entity
    # Resolution with some metadata about the table, such as the attribute
    # types of the columns and which columns to match on.
    rest_operation create_schema_mapping, "CreateSchemaMapping", ::AWS::EntityResolution::CreateSchemaMappingRequest, ::AWS::EntityResolution::CreateSchemaMappingResponse, "POST", "/schemas",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ExceedsLimitException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESCHEMAMAPPING, throttling_error_codes: THROTTLING_ERRORS_CREATESCHEMAMAPPING}

    # Deletes the `IdMappingWorkflow` with a given name. This operation
    # returns a `ResourceNotFoundException` if a workflow with the given
    # name does not exist.
    rest_operation delete_id_mapping_workflow, "DeleteIdMappingWorkflow", ::AWS::EntityResolution::DeleteIdMappingWorkflowRequest, ::AWS::EntityResolution::DeleteIdMappingWorkflowResponse, "DELETE", "/idmappingworkflows/{workflowName}", path_shape: "DeleteIdMappingWorkflowInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEIDMAPPINGWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_DELETEIDMAPPINGWORKFLOW}

    # Deletes the `IdNamespace` with a given name. This operation returns a
    # `ResourceNotFoundException` if an ID namespace with the given name
    # does not exist.
    rest_operation delete_id_namespace, "DeleteIdNamespace", ::AWS::EntityResolution::DeleteIdNamespaceRequest, ::AWS::EntityResolution::DeleteIdNamespaceResponse, "DELETE", "/idnamespaces/{idNamespaceName}", path_shape: "DeleteIdNamespaceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEIDNAMESPACE, throttling_error_codes: THROTTLING_ERRORS_DELETEIDNAMESPACE}

    # Deletes the `MatchingWorkflow` with a given name. This operation
    # returns a `ResourceNotFoundException` if a workflow with the given
    # name does not exist.
    rest_operation delete_matching_workflow, "DeleteMatchingWorkflow", ::AWS::EntityResolution::DeleteMatchingWorkflowRequest, ::AWS::EntityResolution::DeleteMatchingWorkflowResponse, "DELETE", "/matchingworkflows/{workflowName}", path_shape: "DeleteMatchingWorkflowInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMATCHINGWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_DELETEMATCHINGWORKFLOW}

    # Deletes the policy statement.
    rest_operation delete_policy_statement, "DeletePolicyStatement", ::AWS::EntityResolution::DeletePolicyStatementRequest, ::AWS::EntityResolution::DeletePolicyStatementResponse, "DELETE", "/policies/{arn}/{statementId}", path_shape: "DeletePolicyStatementInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPOLICYSTATEMENT, throttling_error_codes: THROTTLING_ERRORS_DELETEPOLICYSTATEMENT}

    # Deletes the `SchemaMapping` with a given name. This operation returns
    # a `ResourceNotFoundException` if a schema with the given name does not
    # exist. This operation will fail if there is a `MatchingWorkflow`
    # object that references the `SchemaMapping` in the workflow's
    # `InputSourceConfig`.
    rest_operation delete_schema_mapping, "DeleteSchemaMapping", ::AWS::EntityResolution::DeleteSchemaMappingRequest, ::AWS::EntityResolution::DeleteSchemaMappingResponse, "DELETE", "/schemas/{schemaName}", path_shape: "DeleteSchemaMappingInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESCHEMAMAPPING, throttling_error_codes: THROTTLING_ERRORS_DELETESCHEMAMAPPING}

    # Generates or retrieves Match IDs for records using a rule-based
    # matching workflow. When you call this operation, it processes your
    # records against the workflow's matching rules to identify potential
    # matches. For existing records, it retrieves their Match IDs and
    # associated rules. For records without matches, it generates new Match
    # IDs. The operation saves results to Amazon S3.
    #
    # The processing type (`processingType`) you choose affects both the
    # accuracy and response time of the operation. Additional charges apply
    # for each API call, whether made through the Entity Resolution console
    # or directly via the API. The rule-based matching workflow must exist
    # and be active before calling this operation.
    rest_operation generate_match_id, "GenerateMatchId", ::AWS::EntityResolution::GenerateMatchIdRequest, ::AWS::EntityResolution::GenerateMatchIdResponse, "POST", "/matchingworkflows/{workflowName}/generateMatches", path_shape: "GenerateMatchIdInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GENERATEMATCHID, throttling_error_codes: THROTTLING_ERRORS_GENERATEMATCHID}

    # Returns the status, metrics, and errors (if there are any) that are
    # associated with a job.
    rest_operation get_id_mapping_job, "GetIdMappingJob", ::AWS::EntityResolution::GetIdMappingJobRequest, ::AWS::EntityResolution::GetIdMappingJobResponse, "GET", "/idmappingworkflows/{workflowName}/jobs/{jobId}", path_shape: "GetIdMappingJobInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETIDMAPPINGJOB, throttling_error_codes: THROTTLING_ERRORS_GETIDMAPPINGJOB}

    # Returns the `IdMappingWorkflow` with a given name, if it exists.
    rest_operation get_id_mapping_workflow, "GetIdMappingWorkflow", ::AWS::EntityResolution::GetIdMappingWorkflowRequest, ::AWS::EntityResolution::GetIdMappingWorkflowResponse, "GET", "/idmappingworkflows/{workflowName}", path_shape: "GetIdMappingWorkflowInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETIDMAPPINGWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_GETIDMAPPINGWORKFLOW}

    # Returns the `IdNamespace` with a given name, if it exists.
    rest_operation get_id_namespace, "GetIdNamespace", ::AWS::EntityResolution::GetIdNamespaceRequest, ::AWS::EntityResolution::GetIdNamespaceResponse, "GET", "/idnamespaces/{idNamespaceName}", path_shape: "GetIdNamespaceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETIDNAMESPACE, throttling_error_codes: THROTTLING_ERRORS_GETIDNAMESPACE}

    # Returns the corresponding Match ID of a customer record if the record
    # has been processed in a rule-based matching workflow.
    #
    # You can call this API as a dry run of an incremental load on the
    # rule-based matching workflow.
    rest_operation get_match_id, "GetMatchId", ::AWS::EntityResolution::GetMatchIdRequest, ::AWS::EntityResolution::GetMatchIdResponse, "POST", "/matchingworkflows/{workflowName}/matches", path_shape: "GetMatchIdInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMATCHID, throttling_error_codes: THROTTLING_ERRORS_GETMATCHID}

    # Returns the status, metrics, and errors (if there are any) that are
    # associated with a job.
    rest_operation get_matching_job, "GetMatchingJob", ::AWS::EntityResolution::GetMatchingJobRequest, ::AWS::EntityResolution::GetMatchingJobResponse, "GET", "/matchingworkflows/{workflowName}/jobs/{jobId}", path_shape: "GetMatchingJobInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMATCHINGJOB, throttling_error_codes: THROTTLING_ERRORS_GETMATCHINGJOB}

    # Returns the `MatchingWorkflow` with a given name, if it exists.
    rest_operation get_matching_workflow, "GetMatchingWorkflow", ::AWS::EntityResolution::GetMatchingWorkflowRequest, ::AWS::EntityResolution::GetMatchingWorkflowResponse, "GET", "/matchingworkflows/{workflowName}", path_shape: "GetMatchingWorkflowInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMATCHINGWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_GETMATCHINGWORKFLOW}

    # Returns the resource-based policy.
    rest_operation get_policy, "GetPolicy", ::AWS::EntityResolution::GetPolicyRequest, ::AWS::EntityResolution::GetPolicyResponse, "GET", "/policies/{arn}", path_shape: "GetPolicyInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETPOLICY}

    # Returns the `ProviderService` of a given name.
    rest_operation get_provider_service, "GetProviderService", ::AWS::EntityResolution::GetProviderServiceRequest, ::AWS::EntityResolution::GetProviderServiceResponse, "GET", "/providerservices/{providerName}/{providerServiceName}", path_shape: "GetProviderServiceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROVIDERSERVICE, throttling_error_codes: THROTTLING_ERRORS_GETPROVIDERSERVICE}

    # Returns the SchemaMapping of a given name.
    rest_operation get_schema_mapping, "GetSchemaMapping", ::AWS::EntityResolution::GetSchemaMappingRequest, ::AWS::EntityResolution::GetSchemaMappingResponse, "GET", "/schemas/{schemaName}", path_shape: "GetSchemaMappingInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSCHEMAMAPPING, throttling_error_codes: THROTTLING_ERRORS_GETSCHEMAMAPPING}

    # Lists all ID mapping jobs for a given workflow.
    rest_operation list_id_mapping_jobs, "ListIdMappingJobs", ::AWS::EntityResolution::ListIdMappingJobsRequest, ::AWS::EntityResolution::ListIdMappingJobsResponse, "GET", "/idmappingworkflows/{workflowName}/jobs", path_shape: "ListIdMappingJobsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTIDMAPPINGJOBS, throttling_error_codes: THROTTLING_ERRORS_LISTIDMAPPINGJOBS}

    # Returns a list of all the `IdMappingWorkflows` that have been created
    # for an Amazon Web Services account.
    rest_operation list_id_mapping_workflows, "ListIdMappingWorkflows", ::AWS::EntityResolution::ListIdMappingWorkflowsRequest, ::AWS::EntityResolution::ListIdMappingWorkflowsResponse, "GET", "/idmappingworkflows",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTIDMAPPINGWORKFLOWS, throttling_error_codes: THROTTLING_ERRORS_LISTIDMAPPINGWORKFLOWS}

    # Returns a list of all ID namespaces.
    rest_operation list_id_namespaces, "ListIdNamespaces", ::AWS::EntityResolution::ListIdNamespacesRequest, ::AWS::EntityResolution::ListIdNamespacesResponse, "GET", "/idnamespaces",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTIDNAMESPACES, throttling_error_codes: THROTTLING_ERRORS_LISTIDNAMESPACES}

    # Lists all jobs for a given workflow.
    rest_operation list_matching_jobs, "ListMatchingJobs", ::AWS::EntityResolution::ListMatchingJobsRequest, ::AWS::EntityResolution::ListMatchingJobsResponse, "GET", "/matchingworkflows/{workflowName}/jobs", path_shape: "ListMatchingJobsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMATCHINGJOBS, throttling_error_codes: THROTTLING_ERRORS_LISTMATCHINGJOBS}

    # Returns a list of all the `MatchingWorkflows` that have been created
    # for an Amazon Web Services account.
    rest_operation list_matching_workflows, "ListMatchingWorkflows", ::AWS::EntityResolution::ListMatchingWorkflowsRequest, ::AWS::EntityResolution::ListMatchingWorkflowsResponse, "GET", "/matchingworkflows",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMATCHINGWORKFLOWS, throttling_error_codes: THROTTLING_ERRORS_LISTMATCHINGWORKFLOWS}

    # Returns a list of all the `ProviderServices` that are available in
    # this Amazon Web Services Region.
    rest_operation list_provider_services, "ListProviderServices", ::AWS::EntityResolution::ListProviderServicesRequest, ::AWS::EntityResolution::ListProviderServicesResponse, "GET", "/providerservices",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROVIDERSERVICES, throttling_error_codes: THROTTLING_ERRORS_LISTPROVIDERSERVICES}

    # Returns a list of all the `SchemaMappings` that have been created for
    # an Amazon Web Services account.
    rest_operation list_schema_mappings, "ListSchemaMappings", ::AWS::EntityResolution::ListSchemaMappingsRequest, ::AWS::EntityResolution::ListSchemaMappingsResponse, "GET", "/schemas",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSCHEMAMAPPINGS, throttling_error_codes: THROTTLING_ERRORS_LISTSCHEMAMAPPINGS}

    # Displays the tags associated with an Entity Resolution resource. In
    # Entity Resolution, `SchemaMapping`, and `MatchingWorkflow` can be
    # tagged.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::EntityResolution::ListTagsForResourceRequest, ::AWS::EntityResolution::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Updates the resource-based policy.
    rest_operation put_policy, "PutPolicy", ::AWS::EntityResolution::PutPolicyRequest, ::AWS::EntityResolution::PutPolicyResponse, "PUT", "/policies/{arn}", path_shape: "PutPolicyInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTPOLICY, throttling_error_codes: THROTTLING_ERRORS_PUTPOLICY}

    # Starts the `IdMappingJob` of a workflow. The workflow must have
    # previously been created using the `CreateIdMappingWorkflow` endpoint.
    rest_operation start_id_mapping_job, "StartIdMappingJob", ::AWS::EntityResolution::StartIdMappingJobRequest, ::AWS::EntityResolution::StartIdMappingJobResponse, "POST", "/idmappingworkflows/{workflowName}/jobs", path_shape: "StartIdMappingJobInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ExceedsLimitException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTIDMAPPINGJOB, throttling_error_codes: THROTTLING_ERRORS_STARTIDMAPPINGJOB}

    # Starts the `MatchingJob` of a workflow. The workflow must have
    # previously been created using the `CreateMatchingWorkflow` endpoint.
    rest_operation start_matching_job, "StartMatchingJob", ::AWS::EntityResolution::StartMatchingJobRequest, ::AWS::EntityResolution::StartMatchingJobResponse, "POST", "/matchingworkflows/{workflowName}/jobs", path_shape: "StartMatchingJobInput",
      errors: [AccessDeniedException, ConflictException, ExceedsLimitException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTMATCHINGJOB, throttling_error_codes: THROTTLING_ERRORS_STARTMATCHINGJOB}

    # Assigns one or more tags (key-value pairs) to the specified Entity
    # Resolution resource. Tags can help you organize and categorize your
    # resources. You can also use them to scope user permissions by granting
    # a user permission to access or change only resources with certain tag
    # values. In Entity Resolution, `SchemaMapping` and `MatchingWorkflow`
    # can be tagged. Tags don't have any semantic meaning to Amazon Web
    # Services and are interpreted strictly as strings of characters. You
    # can use the `TagResource` action with a resource that already has
    # tags. If you specify a new tag key, this tag is appended to the list
    # of tags associated with the resource. If you specify a tag key that is
    # already associated with the resource, the new tag value that you
    # specify replaces the previous value for that tag.
    rest_operation tag_resource, "TagResource", ::AWS::EntityResolution::TagResourceRequest, ::AWS::EntityResolution::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes one or more tags from the specified Entity Resolution
    # resource. In Entity Resolution, `SchemaMapping`, and
    # `MatchingWorkflow` can be tagged.
    rest_operation untag_resource, "UntagResource", ::AWS::EntityResolution::UntagResourceRequest, ::AWS::EntityResolution::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [InternalServerException, ResourceNotFoundException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Updates an existing `IdMappingWorkflow`. This method is identical to
    # CreateIdMappingWorkflow, except it uses an HTTP `PUT` request instead
    # of a `POST` request, and the `IdMappingWorkflow` must already exist
    # for the method to succeed.
    #
    # **Important:**
    #
    # Incremental processing is not supported for ID mapping workflows.
    rest_operation update_id_mapping_workflow, "UpdateIdMappingWorkflow", ::AWS::EntityResolution::UpdateIdMappingWorkflowRequest, ::AWS::EntityResolution::UpdateIdMappingWorkflowResponse, "PUT", "/idmappingworkflows/{workflowName}", path_shape: "UpdateIdMappingWorkflowInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEIDMAPPINGWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_UPDATEIDMAPPINGWORKFLOW}

    # Updates an existing ID namespace.
    rest_operation update_id_namespace, "UpdateIdNamespace", ::AWS::EntityResolution::UpdateIdNamespaceRequest, ::AWS::EntityResolution::UpdateIdNamespaceResponse, "PUT", "/idnamespaces/{idNamespaceName}", path_shape: "UpdateIdNamespaceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEIDNAMESPACE, throttling_error_codes: THROTTLING_ERRORS_UPDATEIDNAMESPACE}

    # Updates an existing matching workflow. The workflow must already exist
    # for this operation to succeed.
    #
    # **Important:**
    #
    # For workflows where `resolutionType` is `PROVIDER`, incremental
    # processing is not supported.
    rest_operation update_matching_workflow, "UpdateMatchingWorkflow", ::AWS::EntityResolution::UpdateMatchingWorkflowRequest, ::AWS::EntityResolution::UpdateMatchingWorkflowResponse, "PUT", "/matchingworkflows/{workflowName}", path_shape: "UpdateMatchingWorkflowInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMATCHINGWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_UPDATEMATCHINGWORKFLOW}

    # Updates a schema mapping.
    #
    # **Note:**
    #
    # A schema is immutable if it is being used by a workflow. Therefore,
    # you can't update a schema mapping if it's associated with a workflow.
    rest_operation update_schema_mapping, "UpdateSchemaMapping", ::AWS::EntityResolution::UpdateSchemaMappingRequest, ::AWS::EntityResolution::UpdateSchemaMappingResponse, "PUT", "/schemas/{schemaName}", path_shape: "UpdateSchemaMappingInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESCHEMAMAPPING, throttling_error_codes: THROTTLING_ERRORS_UPDATESCHEMAMAPPING}

    def list_id_mapping_jobs_pages(input : ListIdMappingJobsRequest) : ::Iterator(ListIdMappingJobsResponse)
      Paginators::ListIdMappingJobs.new(self, input)
    end

    define_kwargs_overload(:list_id_mapping_jobs_pages, ListIdMappingJobsRequest, ::Iterator(ListIdMappingJobsResponse))

    def list_id_mapping_jobs_each_item(input : ListIdMappingJobsRequest) : ::Iterator(JobSummary)
      list_id_mapping_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(JobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_id_mapping_jobs_each_item, ListIdMappingJobsRequest, ::Iterator(JobSummary))

    def list_id_mapping_workflows_pages(input : ListIdMappingWorkflowsRequest) : ::Iterator(ListIdMappingWorkflowsResponse)
      Paginators::ListIdMappingWorkflows.new(self, input)
    end

    define_kwargs_overload(:list_id_mapping_workflows_pages, ListIdMappingWorkflowsRequest, ::Iterator(ListIdMappingWorkflowsResponse))

    def list_id_mapping_workflows_each_item(input : ListIdMappingWorkflowsRequest) : ::Iterator(IdMappingWorkflowSummary)
      list_id_mapping_workflows_pages(input).flat_map do |page|
        page.workflow_summaries || ::Array(IdMappingWorkflowSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_id_mapping_workflows_each_item, ListIdMappingWorkflowsRequest, ::Iterator(IdMappingWorkflowSummary))

    def list_id_namespaces_pages(input : ListIdNamespacesRequest) : ::Iterator(ListIdNamespacesResponse)
      Paginators::ListIdNamespaces.new(self, input)
    end

    define_kwargs_overload(:list_id_namespaces_pages, ListIdNamespacesRequest, ::Iterator(ListIdNamespacesResponse))

    def list_id_namespaces_each_item(input : ListIdNamespacesRequest) : ::Iterator(IdNamespaceSummary)
      list_id_namespaces_pages(input).flat_map do |page|
        page.id_namespace_summaries || ::Array(IdNamespaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_id_namespaces_each_item, ListIdNamespacesRequest, ::Iterator(IdNamespaceSummary))

    def list_matching_jobs_pages(input : ListMatchingJobsRequest) : ::Iterator(ListMatchingJobsResponse)
      Paginators::ListMatchingJobs.new(self, input)
    end

    define_kwargs_overload(:list_matching_jobs_pages, ListMatchingJobsRequest, ::Iterator(ListMatchingJobsResponse))

    def list_matching_jobs_each_item(input : ListMatchingJobsRequest) : ::Iterator(JobSummary)
      list_matching_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(JobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_matching_jobs_each_item, ListMatchingJobsRequest, ::Iterator(JobSummary))

    def list_matching_workflows_pages(input : ListMatchingWorkflowsRequest) : ::Iterator(ListMatchingWorkflowsResponse)
      Paginators::ListMatchingWorkflows.new(self, input)
    end

    define_kwargs_overload(:list_matching_workflows_pages, ListMatchingWorkflowsRequest, ::Iterator(ListMatchingWorkflowsResponse))

    def list_matching_workflows_each_item(input : ListMatchingWorkflowsRequest) : ::Iterator(MatchingWorkflowSummary)
      list_matching_workflows_pages(input).flat_map do |page|
        page.workflow_summaries || ::Array(MatchingWorkflowSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_matching_workflows_each_item, ListMatchingWorkflowsRequest, ::Iterator(MatchingWorkflowSummary))

    def list_provider_services_pages(input : ListProviderServicesRequest) : ::Iterator(ListProviderServicesResponse)
      Paginators::ListProviderServices.new(self, input)
    end

    define_kwargs_overload(:list_provider_services_pages, ListProviderServicesRequest, ::Iterator(ListProviderServicesResponse))

    def list_provider_services_each_item(input : ListProviderServicesRequest) : ::Iterator(ProviderServiceSummary)
      list_provider_services_pages(input).flat_map do |page|
        page.provider_service_summaries || ::Array(ProviderServiceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_provider_services_each_item, ListProviderServicesRequest, ::Iterator(ProviderServiceSummary))

    def list_schema_mappings_pages(input : ListSchemaMappingsRequest) : ::Iterator(ListSchemaMappingsResponse)
      Paginators::ListSchemaMappings.new(self, input)
    end

    define_kwargs_overload(:list_schema_mappings_pages, ListSchemaMappingsRequest, ::Iterator(ListSchemaMappingsResponse))

    def list_schema_mappings_each_item(input : ListSchemaMappingsRequest) : ::Iterator(SchemaMappingSummary)
      list_schema_mappings_pages(input).flat_map do |page|
        page.schema_list || ::Array(SchemaMappingSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_schema_mappings_each_item, ListSchemaMappingsRequest, ::Iterator(SchemaMappingSummary))
    OPERATIONS = {
      {name: :add_policy_statement, input: AddPolicyStatementRequest, output: AddPolicyStatementResponse, kind: :request},
      {name: :batch_delete_unique_id, input: BatchDeleteUniqueIdRequest, output: BatchDeleteUniqueIdResponse, kind: :request},
      {name: :create_id_mapping_workflow, input: CreateIdMappingWorkflowRequest, output: CreateIdMappingWorkflowResponse, kind: :request},
      {name: :create_id_namespace, input: CreateIdNamespaceRequest, output: CreateIdNamespaceResponse, kind: :request},
      {name: :create_matching_workflow, input: CreateMatchingWorkflowRequest, output: CreateMatchingWorkflowResponse, kind: :request},
      {name: :create_schema_mapping, input: CreateSchemaMappingRequest, output: CreateSchemaMappingResponse, kind: :request},
      {name: :delete_id_mapping_workflow, input: DeleteIdMappingWorkflowRequest, output: DeleteIdMappingWorkflowResponse, kind: :request},
      {name: :delete_id_namespace, input: DeleteIdNamespaceRequest, output: DeleteIdNamespaceResponse, kind: :request},
      {name: :delete_matching_workflow, input: DeleteMatchingWorkflowRequest, output: DeleteMatchingWorkflowResponse, kind: :request},
      {name: :delete_policy_statement, input: DeletePolicyStatementRequest, output: DeletePolicyStatementResponse, kind: :request},
      {name: :delete_schema_mapping, input: DeleteSchemaMappingRequest, output: DeleteSchemaMappingResponse, kind: :request},
      {name: :generate_match_id, input: GenerateMatchIdRequest, output: GenerateMatchIdResponse, kind: :request},
      {name: :get_id_mapping_job, input: GetIdMappingJobRequest, output: GetIdMappingJobResponse, kind: :request},
      {name: :get_id_mapping_workflow, input: GetIdMappingWorkflowRequest, output: GetIdMappingWorkflowResponse, kind: :request},
      {name: :get_id_namespace, input: GetIdNamespaceRequest, output: GetIdNamespaceResponse, kind: :request},
      {name: :get_match_id, input: GetMatchIdRequest, output: GetMatchIdResponse, kind: :request},
      {name: :get_matching_job, input: GetMatchingJobRequest, output: GetMatchingJobResponse, kind: :request},
      {name: :get_matching_workflow, input: GetMatchingWorkflowRequest, output: GetMatchingWorkflowResponse, kind: :request},
      {name: :get_policy, input: GetPolicyRequest, output: GetPolicyResponse, kind: :request},
      {name: :get_provider_service, input: GetProviderServiceRequest, output: GetProviderServiceResponse, kind: :request},
      {name: :get_schema_mapping, input: GetSchemaMappingRequest, output: GetSchemaMappingResponse, kind: :request},
      {name: :list_id_mapping_jobs, input: ListIdMappingJobsRequest, output: ListIdMappingJobsResponse, kind: :request},
      {name: :list_id_mapping_workflows, input: ListIdMappingWorkflowsRequest, output: ListIdMappingWorkflowsResponse, kind: :request},
      {name: :list_id_namespaces, input: ListIdNamespacesRequest, output: ListIdNamespacesResponse, kind: :request},
      {name: :list_matching_jobs, input: ListMatchingJobsRequest, output: ListMatchingJobsResponse, kind: :request},
      {name: :list_matching_workflows, input: ListMatchingWorkflowsRequest, output: ListMatchingWorkflowsResponse, kind: :request},
      {name: :list_provider_services, input: ListProviderServicesRequest, output: ListProviderServicesResponse, kind: :request},
      {name: :list_schema_mappings, input: ListSchemaMappingsRequest, output: ListSchemaMappingsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_policy, input: PutPolicyRequest, output: PutPolicyResponse, kind: :request},
      {name: :start_id_mapping_job, input: StartIdMappingJobRequest, output: StartIdMappingJobResponse, kind: :request},
      {name: :start_matching_job, input: StartMatchingJobRequest, output: StartMatchingJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_id_mapping_workflow, input: UpdateIdMappingWorkflowRequest, output: UpdateIdMappingWorkflowResponse, kind: :request},
      {name: :update_id_namespace, input: UpdateIdNamespaceRequest, output: UpdateIdNamespaceResponse, kind: :request},
      {name: :update_matching_workflow, input: UpdateMatchingWorkflowRequest, output: UpdateMatchingWorkflowResponse, kind: :request},
      {name: :update_schema_mapping, input: UpdateSchemaMappingRequest, output: UpdateSchemaMappingResponse, kind: :request},
    }
  end
end
