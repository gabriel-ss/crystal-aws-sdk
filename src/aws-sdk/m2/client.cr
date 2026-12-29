require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::M2
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("m2", config, sdk_id: "m2")
    end

    private RETRYABLE_ERRORS_GETSIGNEDBLUINSIGHTSURL           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSIGNEDBLUINSIGHTSURL          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENGINEVERSIONS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTENGINEVERSIONS               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAPPLICATION                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEAPPLICATION                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPPLICATION                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPPLICATION                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAPPLICATION                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEAPPLICATION                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAPPLICATION                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEAPPLICATION                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAPPLICATIONS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAPPLICATIONS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELBATCHJOBEXECUTION           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELBATCHJOBEXECUTION          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDATASETEXPORTTASK           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDATASETEXPORTTASK          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDATASETIMPORTTASK           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDATASETIMPORTTASK          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDEPLOYMENT                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDEPLOYMENT                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAPPLICATIONFROMENVIRONMENT  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEAPPLICATIONFROMENVIRONMENT = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPPLICATIONVERSION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPPLICATIONVERSION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETBATCHJOBEXECUTION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETBATCHJOBEXECUTION             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATASETDETAILS                 = ::Set(::String){"ExecutionTimeoutException", "InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDATASETDETAILS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATASETEXPORTTASK              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDATASETEXPORTTASK             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATASETIMPORTTASK              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDATASETIMPORTTASK             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDEPLOYMENT                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDEPLOYMENT                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAPPLICATIONVERSIONS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAPPLICATIONVERSIONS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBATCHJOBDEFINITIONS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTBATCHJOBDEFINITIONS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBATCHJOBEXECUTIONS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTBATCHJOBEXECUTIONS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBATCHJOBRESTARTPOINTS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTBATCHJOBRESTARTPOINTS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDATASETEXPORTHISTORY          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDATASETEXPORTHISTORY         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDATASETIMPORTHISTORY          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDATASETIMPORTHISTORY         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDATASETS                      = ::Set(::String){"ExecutionTimeoutException", "InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDATASETS                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDEPLOYMENTS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDEPLOYMENTS                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTAPPLICATION                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTAPPLICATION                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTBATCHJOB                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTBATCHJOB                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPAPPLICATION                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPAPPLICATION                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENVIRONMENT                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEENVIRONMENT                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETENVIRONMENT                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETENVIRONMENT                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENVIRONMENT                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEENVIRONMENT                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENVIRONMENT                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEENVIRONMENT                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTENVIRONMENTS                 = ::Set(::String){"ThrottlingException"}
    # Gets a single sign-on URL that can be used to connect to AWS Blu
    # Insights.
    rest_operation get_signed_bluinsights_url, "GetSignedBluinsightsUrl", nil, ::AWS::M2::GetSignedBluinsightsUrlResponse, "GET", "/signed-bi-url",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSIGNEDBLUINSIGHTSURL, throttling_error_codes: THROTTLING_ERRORS_GETSIGNEDBLUINSIGHTSURL}

    # Lists the available engine versions.
    rest_operation list_engine_versions, "ListEngineVersions", ::AWS::M2::ListEngineVersionsRequest, ::AWS::M2::ListEngineVersionsResponse, "GET", "/engine-versions",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTENGINEVERSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTENGINEVERSIONS}

    # Lists the tags for the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::M2::ListTagsForResourceRequest, ::AWS::M2::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds one or more tags to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::M2::TagResourceRequest, ::AWS::M2::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes one or more tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::M2::UntagResourceRequest, ::AWS::M2::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Creates a new application with given parameters. Requires an existing
    # runtime environment and application definition file.
    rest_operation create_application, "CreateApplication", ::AWS::M2::CreateApplicationRequest, ::AWS::M2::CreateApplicationResponse, "POST", "/applications",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEAPPLICATION, throttling_error_codes: THROTTLING_ERRORS_CREATEAPPLICATION},
      idempotency_token: true

    # Describes the details of a specific application.
    rest_operation get_application, "GetApplication", ::AWS::M2::GetApplicationRequest, ::AWS::M2::GetApplicationResponse, "GET", "/applications/{applicationId}", path_shape: "GetApplicationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPPLICATION, throttling_error_codes: THROTTLING_ERRORS_GETAPPLICATION}

    # Updates an application and creates a new version.
    rest_operation update_application, "UpdateApplication", ::AWS::M2::UpdateApplicationRequest, ::AWS::M2::UpdateApplicationResponse, "PATCH", "/applications/{applicationId}", path_shape: "UpdateApplicationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEAPPLICATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEAPPLICATION}

    # Deletes a specific application. You cannot delete a running
    # application.
    rest_operation delete_application, "DeleteApplication", ::AWS::M2::DeleteApplicationRequest, ::AWS::M2::DeleteApplicationResponse, "DELETE", "/applications/{applicationId}", path_shape: "DeleteApplicationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAPPLICATION, throttling_error_codes: THROTTLING_ERRORS_DELETEAPPLICATION}

    # Lists the applications associated with a specific Amazon Web Services
    # account. You can provide the unique identifier of a specific runtime
    # environment in a query parameter to see all applications associated
    # with that environment.
    rest_operation list_applications, "ListApplications", ::AWS::M2::ListApplicationsRequest, ::AWS::M2::ListApplicationsResponse, "GET", "/applications",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAPPLICATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTAPPLICATIONS}

    # Cancels the running of a specific batch job execution.
    rest_operation cancel_batch_job_execution, "CancelBatchJobExecution", ::AWS::M2::CancelBatchJobExecutionRequest, ::AWS::M2::CancelBatchJobExecutionResponse, "POST", "/applications/{applicationId}/batch-job-executions/{executionId}/cancel", path_shape: "CancelBatchJobExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELBATCHJOBEXECUTION, throttling_error_codes: THROTTLING_ERRORS_CANCELBATCHJOBEXECUTION}

    # Starts a data set export task for a specific application.
    rest_operation create_data_set_export_task, "CreateDataSetExportTask", ::AWS::M2::CreateDataSetExportTaskRequest, ::AWS::M2::CreateDataSetExportTaskResponse, "POST", "/applications/{applicationId}/dataset-export-task", path_shape: "CreateDataSetExportTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDATASETEXPORTTASK, throttling_error_codes: THROTTLING_ERRORS_CREATEDATASETEXPORTTASK},
      idempotency_token: true

    # Starts a data set import task for a specific application.
    rest_operation create_data_set_import_task, "CreateDataSetImportTask", ::AWS::M2::CreateDataSetImportTaskRequest, ::AWS::M2::CreateDataSetImportTaskResponse, "POST", "/applications/{applicationId}/dataset-import-task", path_shape: "CreateDataSetImportTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDATASETIMPORTTASK, throttling_error_codes: THROTTLING_ERRORS_CREATEDATASETIMPORTTASK},
      idempotency_token: true

    # Creates and starts a deployment to deploy an application into a
    # runtime environment.
    rest_operation create_deployment, "CreateDeployment", ::AWS::M2::CreateDeploymentRequest, ::AWS::M2::CreateDeploymentResponse, "POST", "/applications/{applicationId}/deployments", path_shape: "CreateDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_CREATEDEPLOYMENT},
      idempotency_token: true

    # Deletes a specific application from the specific runtime environment
    # where it was previously deployed. You cannot delete a runtime
    # environment using DeleteEnvironment if any application has ever been
    # deployed to it. This API removes the association of the application
    # with the runtime environment so you can delete the environment
    # smoothly.
    rest_operation delete_application_from_environment, "DeleteApplicationFromEnvironment", ::AWS::M2::DeleteApplicationFromEnvironmentRequest, ::AWS::M2::DeleteApplicationFromEnvironmentResponse, "DELETE", "/applications/{applicationId}/environment/{environmentId}", path_shape: "DeleteApplicationFromEnvironmentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAPPLICATIONFROMENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_DELETEAPPLICATIONFROMENVIRONMENT}

    # Returns details about a specific version of a specific application.
    rest_operation get_application_version, "GetApplicationVersion", ::AWS::M2::GetApplicationVersionRequest, ::AWS::M2::GetApplicationVersionResponse, "GET", "/applications/{applicationId}/versions/{applicationVersion}", path_shape: "GetApplicationVersionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPPLICATIONVERSION, throttling_error_codes: THROTTLING_ERRORS_GETAPPLICATIONVERSION}

    # Gets the details of a specific batch job execution for a specific
    # application.
    rest_operation get_batch_job_execution, "GetBatchJobExecution", ::AWS::M2::GetBatchJobExecutionRequest, ::AWS::M2::GetBatchJobExecutionResponse, "GET", "/applications/{applicationId}/batch-job-executions/{executionId}", path_shape: "GetBatchJobExecutionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETBATCHJOBEXECUTION, throttling_error_codes: THROTTLING_ERRORS_GETBATCHJOBEXECUTION}

    # Gets the details of a specific data set.
    rest_operation get_data_set_details, "GetDataSetDetails", ::AWS::M2::GetDataSetDetailsRequest, ::AWS::M2::GetDataSetDetailsResponse, "GET", "/applications/{applicationId}/datasets/{dataSetName}", path_shape: "GetDataSetDetailsRequest",
      errors: [AccessDeniedException, ConflictException, ExecutionTimeoutException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDATASETDETAILS, throttling_error_codes: THROTTLING_ERRORS_GETDATASETDETAILS}

    # Gets the status of a data set import task initiated with the
    # CreateDataSetExportTask operation.
    rest_operation get_data_set_export_task, "GetDataSetExportTask", ::AWS::M2::GetDataSetExportTaskRequest, ::AWS::M2::GetDataSetExportTaskResponse, "GET", "/applications/{applicationId}/dataset-export-tasks/{taskId}", path_shape: "GetDataSetExportTaskRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDATASETEXPORTTASK, throttling_error_codes: THROTTLING_ERRORS_GETDATASETEXPORTTASK}

    # Gets the status of a data set import task initiated with the
    # CreateDataSetImportTask operation.
    rest_operation get_data_set_import_task, "GetDataSetImportTask", ::AWS::M2::GetDataSetImportTaskRequest, ::AWS::M2::GetDataSetImportTaskResponse, "GET", "/applications/{applicationId}/dataset-import-tasks/{taskId}", path_shape: "GetDataSetImportTaskRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDATASETIMPORTTASK, throttling_error_codes: THROTTLING_ERRORS_GETDATASETIMPORTTASK}

    # Gets details of a specific deployment with a given deployment
    # identifier.
    rest_operation get_deployment, "GetDeployment", ::AWS::M2::GetDeploymentRequest, ::AWS::M2::GetDeploymentResponse, "GET", "/applications/{applicationId}/deployments/{deploymentId}", path_shape: "GetDeploymentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_GETDEPLOYMENT}

    # Returns a list of the application versions for a specific application.
    rest_operation list_application_versions, "ListApplicationVersions", ::AWS::M2::ListApplicationVersionsRequest, ::AWS::M2::ListApplicationVersionsResponse, "GET", "/applications/{applicationId}/versions", path_shape: "ListApplicationVersionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAPPLICATIONVERSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTAPPLICATIONVERSIONS}

    # Lists all the available batch job definitions based on the batch job
    # resources uploaded during the application creation. You can use the
    # batch job definitions in the list to start a batch job.
    rest_operation list_batch_job_definitions, "ListBatchJobDefinitions", ::AWS::M2::ListBatchJobDefinitionsRequest, ::AWS::M2::ListBatchJobDefinitionsResponse, "GET", "/applications/{applicationId}/batch-job-definitions", path_shape: "ListBatchJobDefinitionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTBATCHJOBDEFINITIONS, throttling_error_codes: THROTTLING_ERRORS_LISTBATCHJOBDEFINITIONS}

    # Lists historical, current, and scheduled batch job executions for a
    # specific application.
    rest_operation list_batch_job_executions, "ListBatchJobExecutions", ::AWS::M2::ListBatchJobExecutionsRequest, ::AWS::M2::ListBatchJobExecutionsResponse, "GET", "/applications/{applicationId}/batch-job-executions", path_shape: "ListBatchJobExecutionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTBATCHJOBEXECUTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTBATCHJOBEXECUTIONS}

    # Lists all the job steps for a JCL file to restart a batch job. This is
    # only applicable for Micro Focus engine with versions 8.0.6 and above.
    rest_operation list_batch_job_restart_points, "ListBatchJobRestartPoints", ::AWS::M2::ListBatchJobRestartPointsRequest, ::AWS::M2::ListBatchJobRestartPointsResponse, "GET", "/applications/{applicationId}/batch-job-executions/{executionId}/steps", path_shape: "ListBatchJobRestartPointsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTBATCHJOBRESTARTPOINTS, throttling_error_codes: THROTTLING_ERRORS_LISTBATCHJOBRESTARTPOINTS}

    # Lists the data set exports for the specified application.
    rest_operation list_data_set_export_history, "ListDataSetExportHistory", ::AWS::M2::ListDataSetExportHistoryRequest, ::AWS::M2::ListDataSetExportHistoryResponse, "GET", "/applications/{applicationId}/dataset-export-tasks", path_shape: "ListDataSetExportHistoryRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDATASETEXPORTHISTORY, throttling_error_codes: THROTTLING_ERRORS_LISTDATASETEXPORTHISTORY}

    # Lists the data set imports for the specified application.
    rest_operation list_data_set_import_history, "ListDataSetImportHistory", ::AWS::M2::ListDataSetImportHistoryRequest, ::AWS::M2::ListDataSetImportHistoryResponse, "GET", "/applications/{applicationId}/dataset-import-tasks", path_shape: "ListDataSetImportHistoryRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDATASETIMPORTHISTORY, throttling_error_codes: THROTTLING_ERRORS_LISTDATASETIMPORTHISTORY}

    # Lists the data sets imported for a specific application. In Amazon Web
    # Services Mainframe Modernization, data sets are associated with
    # applications deployed on runtime environments. This is known as
    # importing data sets. Currently, Amazon Web Services Mainframe
    # Modernization can import data sets into catalogs using
    # [CreateDataSetImportTask](https://docs.aws.amazon.com/m2/latest/APIReference/API_CreateDataSetImportTask.html).
    rest_operation list_data_sets, "ListDataSets", ::AWS::M2::ListDataSetsRequest, ::AWS::M2::ListDataSetsResponse, "GET", "/applications/{applicationId}/datasets", path_shape: "ListDataSetsRequest",
      errors: [AccessDeniedException, ConflictException, ExecutionTimeoutException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDATASETS, throttling_error_codes: THROTTLING_ERRORS_LISTDATASETS}

    # Returns a list of all deployments of a specific application. A
    # deployment is a combination of a specific application and a specific
    # version of that application. Each deployment is mapped to a particular
    # application version.
    rest_operation list_deployments, "ListDeployments", ::AWS::M2::ListDeploymentsRequest, ::AWS::M2::ListDeploymentsResponse, "GET", "/applications/{applicationId}/deployments", path_shape: "ListDeploymentsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDEPLOYMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTDEPLOYMENTS}

    # Starts an application that is currently stopped.
    rest_operation start_application, "StartApplication", ::AWS::M2::StartApplicationRequest, ::AWS::M2::StartApplicationResponse, "POST", "/applications/{applicationId}/start", path_shape: "StartApplicationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTAPPLICATION, throttling_error_codes: THROTTLING_ERRORS_STARTAPPLICATION}

    # Starts a batch job and returns the unique identifier of this execution
    # of the batch job. The associated application must be running in order
    # to start the batch job.
    rest_operation start_batch_job, "StartBatchJob", ::AWS::M2::StartBatchJobRequest, ::AWS::M2::StartBatchJobResponse, "POST", "/applications/{applicationId}/batch-job", path_shape: "StartBatchJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTBATCHJOB, throttling_error_codes: THROTTLING_ERRORS_STARTBATCHJOB}

    # Stops a running application.
    rest_operation stop_application, "StopApplication", ::AWS::M2::StopApplicationRequest, ::AWS::M2::StopApplicationResponse, "POST", "/applications/{applicationId}/stop", path_shape: "StopApplicationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPAPPLICATION, throttling_error_codes: THROTTLING_ERRORS_STOPAPPLICATION}

    # Creates a runtime environment for a given runtime engine.
    rest_operation create_environment, "CreateEnvironment", ::AWS::M2::CreateEnvironmentRequest, ::AWS::M2::CreateEnvironmentResponse, "POST", "/environments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_CREATEENVIRONMENT},
      idempotency_token: true

    # Describes a specific runtime environment.
    rest_operation get_environment, "GetEnvironment", ::AWS::M2::GetEnvironmentRequest, ::AWS::M2::GetEnvironmentResponse, "GET", "/environments/{environmentId}", path_shape: "GetEnvironmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_GETENVIRONMENT}

    # Updates the configuration details for a specific runtime environment.
    rest_operation update_environment, "UpdateEnvironment", ::AWS::M2::UpdateEnvironmentRequest, ::AWS::M2::UpdateEnvironmentResponse, "PATCH", "/environments/{environmentId}", path_shape: "UpdateEnvironmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_UPDATEENVIRONMENT}

    # Deletes a specific runtime environment. The environment cannot contain
    # deployed applications. If it does, you must delete those applications
    # before you delete the environment.
    rest_operation delete_environment, "DeleteEnvironment", ::AWS::M2::DeleteEnvironmentRequest, ::AWS::M2::DeleteEnvironmentResponse, "DELETE", "/environments/{environmentId}", path_shape: "DeleteEnvironmentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_DELETEENVIRONMENT}

    # Lists the runtime environments.
    rest_operation list_environments, "ListEnvironments", ::AWS::M2::ListEnvironmentsRequest, ::AWS::M2::ListEnvironmentsResponse, "GET", "/environments",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTENVIRONMENTS}

    def list_engine_versions_pages(input : ListEngineVersionsRequest) : ::Iterator(ListEngineVersionsResponse)
      Paginators::ListEngineVersions.new(self, input)
    end

    define_kwargs_overload(:list_engine_versions_pages, ListEngineVersionsRequest, ::Iterator(ListEngineVersionsResponse))

    def list_engine_versions_each_item(input : ListEngineVersionsRequest) : ::Iterator(EngineVersionsSummary)
      list_engine_versions_pages(input).flat_map do |page|
        page.engine_versions || ::Array(EngineVersionsSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_engine_versions_each_item, ListEngineVersionsRequest, ::Iterator(EngineVersionsSummary))

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(ApplicationSummary)
      list_applications_pages(input).flat_map do |page|
        page.applications || ::Array(ApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(ApplicationSummary))

    def list_application_versions_pages(input : ListApplicationVersionsRequest) : ::Iterator(ListApplicationVersionsResponse)
      Paginators::ListApplicationVersions.new(self, input)
    end

    define_kwargs_overload(:list_application_versions_pages, ListApplicationVersionsRequest, ::Iterator(ListApplicationVersionsResponse))

    def list_application_versions_each_item(input : ListApplicationVersionsRequest) : ::Iterator(ApplicationVersionSummary)
      list_application_versions_pages(input).flat_map do |page|
        page.application_versions || ::Array(ApplicationVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_versions_each_item, ListApplicationVersionsRequest, ::Iterator(ApplicationVersionSummary))

    def list_batch_job_definitions_pages(input : ListBatchJobDefinitionsRequest) : ::Iterator(ListBatchJobDefinitionsResponse)
      Paginators::ListBatchJobDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_batch_job_definitions_pages, ListBatchJobDefinitionsRequest, ::Iterator(ListBatchJobDefinitionsResponse))

    def list_batch_job_definitions_each_item(input : ListBatchJobDefinitionsRequest) : ::Iterator(BatchJobDefinition::Type)
      list_batch_job_definitions_pages(input).flat_map do |page|
        page.batch_job_definitions || ::Array(BatchJobDefinition::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_batch_job_definitions_each_item, ListBatchJobDefinitionsRequest, ::Iterator(BatchJobDefinition::Type))

    def list_batch_job_executions_pages(input : ListBatchJobExecutionsRequest) : ::Iterator(ListBatchJobExecutionsResponse)
      Paginators::ListBatchJobExecutions.new(self, input)
    end

    define_kwargs_overload(:list_batch_job_executions_pages, ListBatchJobExecutionsRequest, ::Iterator(ListBatchJobExecutionsResponse))

    def list_batch_job_executions_each_item(input : ListBatchJobExecutionsRequest) : ::Iterator(BatchJobExecutionSummary)
      list_batch_job_executions_pages(input).flat_map do |page|
        page.batch_job_executions || ::Array(BatchJobExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_batch_job_executions_each_item, ListBatchJobExecutionsRequest, ::Iterator(BatchJobExecutionSummary))

    def list_data_set_export_history_pages(input : ListDataSetExportHistoryRequest) : ::Iterator(ListDataSetExportHistoryResponse)
      Paginators::ListDataSetExportHistory.new(self, input)
    end

    define_kwargs_overload(:list_data_set_export_history_pages, ListDataSetExportHistoryRequest, ::Iterator(ListDataSetExportHistoryResponse))

    def list_data_set_export_history_each_item(input : ListDataSetExportHistoryRequest) : ::Iterator(DataSetExportTask)
      list_data_set_export_history_pages(input).flat_map do |page|
        page.data_set_export_tasks || ::Array(DataSetExportTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_set_export_history_each_item, ListDataSetExportHistoryRequest, ::Iterator(DataSetExportTask))

    def list_data_set_import_history_pages(input : ListDataSetImportHistoryRequest) : ::Iterator(ListDataSetImportHistoryResponse)
      Paginators::ListDataSetImportHistory.new(self, input)
    end

    define_kwargs_overload(:list_data_set_import_history_pages, ListDataSetImportHistoryRequest, ::Iterator(ListDataSetImportHistoryResponse))

    def list_data_set_import_history_each_item(input : ListDataSetImportHistoryRequest) : ::Iterator(DataSetImportTask)
      list_data_set_import_history_pages(input).flat_map do |page|
        page.data_set_import_tasks || ::Array(DataSetImportTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_set_import_history_each_item, ListDataSetImportHistoryRequest, ::Iterator(DataSetImportTask))

    def list_data_sets_pages(input : ListDataSetsRequest) : ::Iterator(ListDataSetsResponse)
      Paginators::ListDataSets.new(self, input)
    end

    define_kwargs_overload(:list_data_sets_pages, ListDataSetsRequest, ::Iterator(ListDataSetsResponse))

    def list_data_sets_each_item(input : ListDataSetsRequest) : ::Iterator(DataSetSummary)
      list_data_sets_pages(input).flat_map do |page|
        page.data_sets || ::Array(DataSetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_sets_each_item, ListDataSetsRequest, ::Iterator(DataSetSummary))

    def list_deployments_pages(input : ListDeploymentsRequest) : ::Iterator(ListDeploymentsResponse)
      Paginators::ListDeployments.new(self, input)
    end

    define_kwargs_overload(:list_deployments_pages, ListDeploymentsRequest, ::Iterator(ListDeploymentsResponse))

    def list_deployments_each_item(input : ListDeploymentsRequest) : ::Iterator(DeploymentSummary)
      list_deployments_pages(input).flat_map do |page|
        page.deployments || ::Array(DeploymentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployments_each_item, ListDeploymentsRequest, ::Iterator(DeploymentSummary))

    def list_environments_pages(input : ListEnvironmentsRequest) : ::Iterator(ListEnvironmentsResponse)
      Paginators::ListEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_environments_pages, ListEnvironmentsRequest, ::Iterator(ListEnvironmentsResponse))

    def list_environments_each_item(input : ListEnvironmentsRequest) : ::Iterator(EnvironmentSummary)
      list_environments_pages(input).flat_map do |page|
        page.environments || ::Array(EnvironmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environments_each_item, ListEnvironmentsRequest, ::Iterator(EnvironmentSummary))
    OPERATIONS = {
      {name: :get_signed_bluinsights_url, input: ::Nil, output: GetSignedBluinsightsUrlResponse, kind: :unit_input},
      {name: :list_engine_versions, input: ListEngineVersionsRequest, output: ListEngineVersionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :get_application, input: GetApplicationRequest, output: GetApplicationResponse, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: UpdateApplicationResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: DeleteApplicationResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :cancel_batch_job_execution, input: CancelBatchJobExecutionRequest, output: CancelBatchJobExecutionResponse, kind: :request},
      {name: :create_data_set_export_task, input: CreateDataSetExportTaskRequest, output: CreateDataSetExportTaskResponse, kind: :request},
      {name: :create_data_set_import_task, input: CreateDataSetImportTaskRequest, output: CreateDataSetImportTaskResponse, kind: :request},
      {name: :create_deployment, input: CreateDeploymentRequest, output: CreateDeploymentResponse, kind: :request},
      {name: :delete_application_from_environment, input: DeleteApplicationFromEnvironmentRequest, output: DeleteApplicationFromEnvironmentResponse, kind: :request},
      {name: :get_application_version, input: GetApplicationVersionRequest, output: GetApplicationVersionResponse, kind: :request},
      {name: :get_batch_job_execution, input: GetBatchJobExecutionRequest, output: GetBatchJobExecutionResponse, kind: :request},
      {name: :get_data_set_details, input: GetDataSetDetailsRequest, output: GetDataSetDetailsResponse, kind: :request},
      {name: :get_data_set_export_task, input: GetDataSetExportTaskRequest, output: GetDataSetExportTaskResponse, kind: :request},
      {name: :get_data_set_import_task, input: GetDataSetImportTaskRequest, output: GetDataSetImportTaskResponse, kind: :request},
      {name: :get_deployment, input: GetDeploymentRequest, output: GetDeploymentResponse, kind: :request},
      {name: :list_application_versions, input: ListApplicationVersionsRequest, output: ListApplicationVersionsResponse, kind: :request},
      {name: :list_batch_job_definitions, input: ListBatchJobDefinitionsRequest, output: ListBatchJobDefinitionsResponse, kind: :request},
      {name: :list_batch_job_executions, input: ListBatchJobExecutionsRequest, output: ListBatchJobExecutionsResponse, kind: :request},
      {name: :list_batch_job_restart_points, input: ListBatchJobRestartPointsRequest, output: ListBatchJobRestartPointsResponse, kind: :request},
      {name: :list_data_set_export_history, input: ListDataSetExportHistoryRequest, output: ListDataSetExportHistoryResponse, kind: :request},
      {name: :list_data_set_import_history, input: ListDataSetImportHistoryRequest, output: ListDataSetImportHistoryResponse, kind: :request},
      {name: :list_data_sets, input: ListDataSetsRequest, output: ListDataSetsResponse, kind: :request},
      {name: :list_deployments, input: ListDeploymentsRequest, output: ListDeploymentsResponse, kind: :request},
      {name: :start_application, input: StartApplicationRequest, output: StartApplicationResponse, kind: :request},
      {name: :start_batch_job, input: StartBatchJobRequest, output: StartBatchJobResponse, kind: :request},
      {name: :stop_application, input: StopApplicationRequest, output: StopApplicationResponse, kind: :request},
      {name: :create_environment, input: CreateEnvironmentRequest, output: CreateEnvironmentResponse, kind: :request},
      {name: :get_environment, input: GetEnvironmentRequest, output: GetEnvironmentResponse, kind: :request},
      {name: :update_environment, input: UpdateEnvironmentRequest, output: UpdateEnvironmentResponse, kind: :request},
      {name: :delete_environment, input: DeleteEnvironmentRequest, output: DeleteEnvironmentResponse, kind: :request},
      {name: :list_environments, input: ListEnvironmentsRequest, output: ListEnvironmentsResponse, kind: :request},
    }
  end
end
