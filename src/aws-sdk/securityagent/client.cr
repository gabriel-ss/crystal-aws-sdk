require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SecurityAgent
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "securityagent", sdk_id: "SecurityAgent")
    end

    # Uploads an artifact to an agent space. Artifacts provide additional
    # context for security testing, such as architecture diagrams, API
    # specifications, or configuration files.
    rest_operation add_artifact, "AddArtifact", ::AWS::SecurityAgent::AddArtifactRequest, ::AWS::SecurityAgent::AddArtifactResponse, "POST", "/AddArtifact",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Batch creates security requirements in a customer managed pack.
    rest_operation batch_create_security_requirements, "BatchCreateSecurityRequirements", ::AWS::SecurityAgent::BatchCreateSecurityRequirementsRequest, ::AWS::SecurityAgent::BatchCreateSecurityRequirementsResponse, "POST", "/BatchCreateSecurityRequirements",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes one or more code reviews from an agent space.
    rest_operation batch_delete_code_reviews, "BatchDeleteCodeReviews", ::AWS::SecurityAgent::BatchDeleteCodeReviewsRequest, ::AWS::SecurityAgent::BatchDeleteCodeReviewsResponse, "POST", "/BatchDeleteCodeReviews",
      body: input.to_json, content_type: "application/json"

    # Deletes one or more pentests from an agent space.
    rest_operation batch_delete_pentests, "BatchDeletePentests", ::AWS::SecurityAgent::BatchDeletePentestsRequest, ::AWS::SecurityAgent::BatchDeletePentestsResponse, "POST", "/BatchDeletePentests",
      body: input.to_json, content_type: "application/json",
      traits: {response_contains_sensitive: true}

    # Batch deletes security requirements from a customer managed pack.
    rest_operation batch_delete_security_requirements, "BatchDeleteSecurityRequirements", ::AWS::SecurityAgent::BatchDeleteSecurityRequirementsRequest, ::AWS::SecurityAgent::BatchDeleteSecurityRequirementsResponse, "POST", "/BatchDeleteSecurityRequirements",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes one or more threat models from an agent space.
    rest_operation batch_delete_threat_models, "BatchDeleteThreatModels", ::AWS::SecurityAgent::BatchDeleteThreatModelsRequest, ::AWS::SecurityAgent::BatchDeleteThreatModelsResponse, "POST", "/BatchDeleteThreatModels",
      body: input.to_json, content_type: "application/json"

    # Disassociates a batch of findings from their linked issues.
    rest_operation batch_disassociate_finding_issue, "BatchDisassociateFindingIssue", ::AWS::SecurityAgent::BatchDisassociateFindingIssueRequest, ::AWS::SecurityAgent::BatchDisassociateFindingIssueResponse, "POST", "/BatchDisassociateFindingIssue",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Exports a batch of findings to the connected issue tracker as issues.
    rest_operation batch_export_findings, "BatchExportFindings", ::AWS::SecurityAgent::BatchExportFindingsRequest, ::AWS::SecurityAgent::BatchExportFindingsResponse, "POST", "/BatchExportFindings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves metadata for one or more artifacts in an agent space.
    rest_operation batch_get_artifact_metadata, "BatchGetArtifactMetadata", ::AWS::SecurityAgent::BatchGetArtifactMetadataRequest, ::AWS::SecurityAgent::BatchGetArtifactMetadataResponse, "POST", "/BatchGetArtifactMetadata",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about one or more code review jobs in an agent
    # space.
    rest_operation batch_get_code_review_jobs, "BatchGetCodeReviewJobs", ::AWS::SecurityAgent::BatchGetCodeReviewJobsRequest, ::AWS::SecurityAgent::BatchGetCodeReviewJobsResponse, "POST", "/BatchGetCodeReviewJobs",
      body: input.to_json, content_type: "application/json"

    # Retrieves information about one or more tasks within a code review
    # job.
    rest_operation batch_get_code_review_job_tasks, "BatchGetCodeReviewJobTasks", ::AWS::SecurityAgent::BatchGetCodeReviewJobTasksRequest, ::AWS::SecurityAgent::BatchGetCodeReviewJobTasksResponse, "POST", "/BatchGetCodeReviewJobTasks",
      body: input.to_json, content_type: "application/json"

    # Retrieves information about one or more code reviews in an agent
    # space.
    rest_operation batch_get_code_reviews, "BatchGetCodeReviews", ::AWS::SecurityAgent::BatchGetCodeReviewsRequest, ::AWS::SecurityAgent::BatchGetCodeReviewsResponse, "POST", "/BatchGetCodeReviews",
      body: input.to_json, content_type: "application/json",
      traits: {response_contains_sensitive: true}

    # Retrieves information about one or more security findings in an agent
    # space.
    rest_operation batch_get_findings, "BatchGetFindings", ::AWS::SecurityAgent::BatchGetFindingsRequest, ::AWS::SecurityAgent::BatchGetFindingsResponse, "POST", "/BatchGetFindings",
      body: input.to_json, content_type: "application/json"

    # Retrieves information about one or more pentest jobs in an agent
    # space.
    rest_operation batch_get_pentest_jobs, "BatchGetPentestJobs", ::AWS::SecurityAgent::BatchGetPentestJobsRequest, ::AWS::SecurityAgent::BatchGetPentestJobsResponse, "POST", "/BatchGetPentestJobs",
      body: input.to_json, content_type: "application/json",
      traits: {response_contains_sensitive: true}

    # Retrieves information about one or more tasks within a pentest job.
    rest_operation batch_get_pentest_job_tasks, "BatchGetPentestJobTasks", ::AWS::SecurityAgent::BatchGetPentestJobTasksRequest, ::AWS::SecurityAgent::BatchGetPentestJobTasksResponse, "POST", "/BatchGetPentestJobTasks",
      body: input.to_json, content_type: "application/json"

    # Retrieves information about one or more pentests in an agent space.
    rest_operation batch_get_pentests, "BatchGetPentests", ::AWS::SecurityAgent::BatchGetPentestsRequest, ::AWS::SecurityAgent::BatchGetPentestsResponse, "POST", "/BatchGetPentests",
      body: input.to_json, content_type: "application/json",
      traits: {response_contains_sensitive: true}

    # Batch retrieves security requirements from a pack.
    rest_operation batch_get_security_requirements, "BatchGetSecurityRequirements", ::AWS::SecurityAgent::BatchGetSecurityRequirementsRequest, ::AWS::SecurityAgent::BatchGetSecurityRequirementsResponse, "POST", "/BatchGetSecurityRequirements",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about one or more threat model jobs in an agent
    # space.
    rest_operation batch_get_threat_model_jobs, "BatchGetThreatModelJobs", ::AWS::SecurityAgent::BatchGetThreatModelJobsRequest, ::AWS::SecurityAgent::BatchGetThreatModelJobsResponse, "POST", "/BatchGetThreatModelJobs",
      body: input.to_json, content_type: "application/json"

    # Retrieves information about one or more tasks within a threat model
    # job.
    rest_operation batch_get_threat_model_job_tasks, "BatchGetThreatModelJobTasks", ::AWS::SecurityAgent::BatchGetThreatModelJobTasksRequest, ::AWS::SecurityAgent::BatchGetThreatModelJobTasksResponse, "POST", "/BatchGetThreatModelJobTasks",
      body: input.to_json, content_type: "application/json"

    # Retrieves information about one or more threat models in an agent
    # space.
    rest_operation batch_get_threat_models, "BatchGetThreatModels", ::AWS::SecurityAgent::BatchGetThreatModelsRequest, ::AWS::SecurityAgent::BatchGetThreatModelsResponse, "POST", "/BatchGetThreatModels",
      body: input.to_json, content_type: "application/json",
      traits: {response_contains_sensitive: true}

    # Retrieves information about one or more threats.
    rest_operation batch_get_threats, "BatchGetThreats", ::AWS::SecurityAgent::BatchGetThreatsRequest, ::AWS::SecurityAgent::BatchGetThreatsResponse, "POST", "/BatchGetThreats",
      body: input.to_json, content_type: "application/json"

    # Batch updates security requirements within a customer managed pack.
    rest_operation batch_update_security_requirements, "BatchUpdateSecurityRequirements", ::AWS::SecurityAgent::BatchUpdateSecurityRequirementsRequest, ::AWS::SecurityAgent::BatchUpdateSecurityRequirementsResponse, "POST", "/BatchUpdateSecurityRequirements",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new code review configuration in an agent space. A code
    # review defines the parameters for automated security-focused code
    # analysis.
    rest_operation create_code_review, "CreateCodeReview", ::AWS::SecurityAgent::CreateCodeReviewRequest, ::AWS::SecurityAgent::CreateCodeReviewResponse, "POST", "/CreateCodeReview",
      body: input.to_json, content_type: "application/json",
      traits: {response_contains_sensitive: true}

    # Creates a new membership, granting a user or group access to an agent
    # space within an application.
    rest_operation create_membership, "CreateMembership", ::AWS::SecurityAgent::CreateMembershipRequest, ::AWS::SecurityAgent::CreateMembershipResponse, "POST", "/CreateMembership",
      body: input.to_json, content_type: "application/json"

    # Creates a new pentest configuration in an agent space. A pentest
    # defines the security test parameters, including target assets, risk
    # type exclusions, and logging configuration.
    rest_operation create_pentest, "CreatePentest", ::AWS::SecurityAgent::CreatePentestRequest, ::AWS::SecurityAgent::CreatePentestResponse, "POST", "/CreatePentest",
      body: input.to_json, content_type: "application/json",
      traits: {response_contains_sensitive: true}

    # Creates a new threat under a threat model job.
    rest_operation create_threat, "CreateThreat", ::AWS::SecurityAgent::CreateThreatRequest, ::AWS::SecurityAgent::CreateThreatResponse, "POST", "/CreateThreat",
      body: input.to_json, content_type: "application/json"

    # Creates a new threat model configuration in an agent space. A threat
    # model defines the parameters for automated threat analysis.
    rest_operation create_threat_model, "CreateThreatModel", ::AWS::SecurityAgent::CreateThreatModelRequest, ::AWS::SecurityAgent::CreateThreatModelResponse, "POST", "/CreateThreatModel",
      body: input.to_json, content_type: "application/json",
      traits: {response_contains_sensitive: true}

    # Deletes an artifact from an agent space.
    rest_operation delete_artifact, "DeleteArtifact", ::AWS::SecurityAgent::DeleteArtifactRequest, ::AWS::SecurityAgent::DeleteArtifactResponse, "POST", "/DeleteArtifact",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a membership, revoking a user's or group's access to an agent
    # space.
    rest_operation delete_membership, "DeleteMembership", ::AWS::SecurityAgent::DeleteMembershipRequest, ::AWS::SecurityAgent::DeleteMembershipResponse, "POST", "/DeleteMembership",
      body: input.to_json, content_type: "application/json"

    # Retrieves an artifact from an agent space.
    rest_operation get_artifact, "GetArtifact", ::AWS::SecurityAgent::GetArtifactRequest, ::AWS::SecurityAgent::GetArtifactResponse, "POST", "/GetArtifact",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Imports security requirements from uploaded documents into a customer
    # managed security requirement pack. The import process asynchronously
    # extracts and generates structured security requirements from the
    # provided source files.
    rest_operation import_security_requirements, "ImportSecurityRequirements", ::AWS::SecurityAgent::ImportSecurityRequirementsRequest, ::AWS::SecurityAgent::ImportSecurityRequirementsResponse, "POST", "/ImportSecurityRequirements",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Initiates the OAuth registration flow with a third-party provider.
    # Returns a redirect URL and CSRF state token for completing the
    # authorization.
    rest_operation initiate_provider_registration, "InitiateProviderRegistration", ::AWS::SecurityAgent::InitiateProviderRegistrationRequest, ::AWS::SecurityAgent::InitiateProviderRegistrationResponse, "POST", "/oauth2/provider/register",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a paginated list of the email MFA messages received for an
    # actor at its server-generated email address, most recent first.
    rest_operation list_actor_messages, "ListActorMessages", ::AWS::SecurityAgent::ListActorMessagesRequest, ::AWS::SecurityAgent::ListActorMessagesResponse, "POST", "/ListActorMessages",
      body: input.to_json, content_type: "application/json",
      traits: {response_contains_sensitive: true}

    # Returns a paginated list of artifact summaries for the specified agent
    # space.
    rest_operation list_artifacts, "ListArtifacts", ::AWS::SecurityAgent::ListArtifactsRequest, ::AWS::SecurityAgent::ListArtifactsResponse, "POST", "/ListArtifacts",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a paginated list of code review job summaries for the
    # specified code review configuration.
    rest_operation list_code_review_jobs_for_code_review, "ListCodeReviewJobsForCodeReview", ::AWS::SecurityAgent::ListCodeReviewJobsForCodeReviewRequest, ::AWS::SecurityAgent::ListCodeReviewJobsForCodeReviewResponse, "POST", "/ListCodeReviewJobsForCodeReview",
      body: input.to_json, content_type: "application/json"

    # Returns a paginated list of task summaries for the specified code
    # review job, optionally filtered by step name or category.
    rest_operation list_code_review_job_tasks, "ListCodeReviewJobTasks", ::AWS::SecurityAgent::ListCodeReviewJobTasksRequest, ::AWS::SecurityAgent::ListCodeReviewJobTasksResponse, "POST", "/ListCodeReviewJobTasks",
      body: input.to_json, content_type: "application/json"

    # Returns a paginated list of code review summaries for the specified
    # agent space.
    rest_operation list_code_reviews, "ListCodeReviews", ::AWS::SecurityAgent::ListCodeReviewsRequest, ::AWS::SecurityAgent::ListCodeReviewsResponse, "POST", "/ListCodeReviews",
      body: input.to_json, content_type: "application/json"

    # Returns a paginated list of endpoints discovered during a pentest job
    # execution.
    rest_operation list_discovered_endpoints, "ListDiscoveredEndpoints", ::AWS::SecurityAgent::ListDiscoveredEndpointsRequest, ::AWS::SecurityAgent::ListDiscoveredEndpointsResponse, "POST", "/ListDiscoveredEndpoints",
      body: input.to_json, content_type: "application/json"

    # Lists the security findings for a pentest job.
    rest_operation list_findings, "ListFindings", ::AWS::SecurityAgent::ListFindingsRequest, ::AWS::SecurityAgent::ListFindingsResponse, "POST", "/ListFindings",
      body: input.to_json, content_type: "application/json"

    # Lists the integrated resources for an agent space, optionally filtered
    # by integration or resource type.
    rest_operation list_integrated_resources, "ListIntegratedResources", ::AWS::SecurityAgent::ListIntegratedResourcesRequest, ::AWS::SecurityAgent::ListIntegratedResourcesResponse, "POST", "/ListIntegratedResources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a paginated list of membership summaries for the specified
    # agent space within an application.
    rest_operation list_memberships, "ListMemberships", ::AWS::SecurityAgent::ListMembershipsRequest, ::AWS::SecurityAgent::ListMembershipsResponse, "POST", "/ListMemberships",
      body: input.to_json, content_type: "application/json"

    # Returns a paginated list of pentest job summaries for the specified
    # pentest configuration.
    rest_operation list_pentest_jobs_for_pentest, "ListPentestJobsForPentest", ::AWS::SecurityAgent::ListPentestJobsForPentestRequest, ::AWS::SecurityAgent::ListPentestJobsForPentestResponse, "POST", "/ListPentestJobsForPentest",
      body: input.to_json, content_type: "application/json"

    # Returns a paginated list of task summaries for the specified pentest
    # job, optionally filtered by step name or category.
    rest_operation list_pentest_job_tasks, "ListPentestJobTasks", ::AWS::SecurityAgent::ListPentestJobTasksRequest, ::AWS::SecurityAgent::ListPentestJobTasksResponse, "POST", "/ListPentestJobTasks",
      body: input.to_json, content_type: "application/json"

    # Returns a paginated list of pentest summaries for the specified agent
    # space.
    rest_operation list_pentests, "ListPentests", ::AWS::SecurityAgent::ListPentestsRequest, ::AWS::SecurityAgent::ListPentestsResponse, "POST", "/ListPentests",
      body: input.to_json, content_type: "application/json"

    # Lists security requirements within a pack.
    rest_operation list_security_requirements, "ListSecurityRequirements", ::AWS::SecurityAgent::ListSecurityRequirementsRequest, ::AWS::SecurityAgent::ListSecurityRequirementsResponse, "POST", "/ListSecurityRequirements",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the tags associated with the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SecurityAgent::ListTagsForResourceRequest, ::AWS::SecurityAgent::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput"

    # Returns a paginated list of threat model job summaries for the
    # specified threat model.
    rest_operation list_threat_model_jobs, "ListThreatModelJobs", ::AWS::SecurityAgent::ListThreatModelJobsRequest, ::AWS::SecurityAgent::ListThreatModelJobsResponse, "POST", "/ListThreatModelJobs",
      body: input.to_json, content_type: "application/json"

    # Returns a paginated list of task summaries for the specified threat
    # model job.
    rest_operation list_threat_model_job_tasks, "ListThreatModelJobTasks", ::AWS::SecurityAgent::ListThreatModelJobTasksRequest, ::AWS::SecurityAgent::ListThreatModelJobTasksResponse, "POST", "/ListThreatModelJobTasks",
      body: input.to_json, content_type: "application/json"

    # Returns a paginated list of threat model summaries for the specified
    # agent space.
    rest_operation list_threat_models, "ListThreatModels", ::AWS::SecurityAgent::ListThreatModelsRequest, ::AWS::SecurityAgent::ListThreatModelsResponse, "POST", "/ListThreatModels",
      body: input.to_json, content_type: "application/json"

    # Returns a paginated list of threats for a threat model job.
    rest_operation list_threats, "ListThreats", ::AWS::SecurityAgent::ListThreatsRequest, ::AWS::SecurityAgent::ListThreatsResponse, "POST", "/ListThreats",
      body: input.to_json, content_type: "application/json"

    # Resumes a stopped or paused pentest job from its last saved
    # checkpoint. The job keeps its pentest job identifier and continues as
    # a new version, keeping the findings and progress from earlier runs.
    # You can resume a job within 7 days of when it was created.
    rest_operation resume_pentest_job, "ResumePentestJob", ::AWS::SecurityAgent::ResumePentestJobRequest, ::AWS::SecurityAgent::ResumePentestJobResponse, "POST", "/ResumePentestJob",
      body: input.to_json, content_type: "application/json"

    # Initiates code remediation for one or more security findings. This
    # creates pull requests in integrated repositories to fix the identified
    # vulnerabilities.
    rest_operation start_code_remediation, "StartCodeRemediation", ::AWS::SecurityAgent::StartCodeRemediationRequest, ::AWS::SecurityAgent::StartCodeRemediationResponse, "POST", "/StartCodeRemediation",
      body: input.to_json, content_type: "application/json"

    # Starts a new code review job for a code review configuration. The job
    # executes the security-focused code analysis defined in the code
    # review.
    rest_operation start_code_review_job, "StartCodeReviewJob", ::AWS::SecurityAgent::StartCodeReviewJobRequest, ::AWS::SecurityAgent::StartCodeReviewJobResponse, "POST", "/StartCodeReviewJob",
      body: input.to_json, content_type: "application/json"

    # Starts a new pentest job for a pentest configuration. The job executes
    # the security tests defined in the pentest.
    rest_operation start_pentest_job, "StartPentestJob", ::AWS::SecurityAgent::StartPentestJobRequest, ::AWS::SecurityAgent::StartPentestJobResponse, "POST", "/StartPentestJob",
      body: input.to_json, content_type: "application/json"

    # Starts a new threat model job for a threat model configuration.
    rest_operation start_threat_model_job, "StartThreatModelJob", ::AWS::SecurityAgent::StartThreatModelJobRequest, ::AWS::SecurityAgent::StartThreatModelJobResponse, "POST", "/StartThreatModelJob",
      body: input.to_json, content_type: "application/json"

    # Stops a running code review job. The job transitions to a stopping
    # state and then to stopped after cleanup completes.
    rest_operation stop_code_review_job, "StopCodeReviewJob", ::AWS::SecurityAgent::StopCodeReviewJobRequest, ::AWS::SecurityAgent::StopCodeReviewJobResponse, "POST", "/StopCodeReviewJob",
      body: input.to_json, content_type: "application/json"

    # Stops a running pentest job. The job transitions to a stopping state
    # and then to stopped after cleanup completes.
    rest_operation stop_pentest_job, "StopPentestJob", ::AWS::SecurityAgent::StopPentestJobRequest, ::AWS::SecurityAgent::StopPentestJobResponse, "POST", "/StopPentestJob",
      body: input.to_json, content_type: "application/json"

    # Stops a running threat model job.
    rest_operation stop_threat_model_job, "StopThreatModelJob", ::AWS::SecurityAgent::StopThreatModelJobRequest, ::AWS::SecurityAgent::StopThreatModelJobResponse, "POST", "/StopThreatModelJob",
      body: input.to_json, content_type: "application/json"

    # Adds tags to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::SecurityAgent::TagResourceRequest, ::AWS::SecurityAgent::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json"

    # Removes tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::SecurityAgent::UntagResourceRequest, ::AWS::SecurityAgent::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceInput"

    # Updates an existing code review configuration.
    rest_operation update_code_review, "UpdateCodeReview", ::AWS::SecurityAgent::UpdateCodeReviewRequest, ::AWS::SecurityAgent::UpdateCodeReviewResponse, "POST", "/UpdateCodeReview",
      body: input.to_json, content_type: "application/json",
      traits: {response_contains_sensitive: true}

    # Updates the status or risk level of a security finding.
    rest_operation update_finding, "UpdateFinding", ::AWS::SecurityAgent::UpdateFindingRequest, ::AWS::SecurityAgent::UpdateFindingResponse, "POST", "/UpdateFinding",
      body: input.to_json, content_type: "application/json"

    # Updates the integrated resources for an agent space, including their
    # capabilities.
    rest_operation update_integrated_resources, "UpdateIntegratedResources", ::AWS::SecurityAgent::UpdateIntegratedResourcesRequest, ::AWS::SecurityAgent::UpdateIntegratedResourcesResponse, "POST", "/UpdateIntegratedResources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing pentest configuration.
    rest_operation update_pentest, "UpdatePentest", ::AWS::SecurityAgent::UpdatePentestRequest, ::AWS::SecurityAgent::UpdatePentestResponse, "POST", "/UpdatePentest",
      body: input.to_json, content_type: "application/json",
      traits: {response_contains_sensitive: true}

    # Updates a threat.
    rest_operation update_threat, "UpdateThreat", ::AWS::SecurityAgent::UpdateThreatRequest, ::AWS::SecurityAgent::UpdateThreatResponse, "POST", "/UpdateThreat",
      body: input.to_json, content_type: "application/json"

    # Updates an existing threat model configuration.
    rest_operation update_threat_model, "UpdateThreatModel", ::AWS::SecurityAgent::UpdateThreatModelRequest, ::AWS::SecurityAgent::UpdateThreatModelResponse, "POST", "/UpdateThreatModel",
      body: input.to_json, content_type: "application/json",
      traits: {response_contains_sensitive: true}

    # Initiates verification of a target domain. This checks whether the
    # domain ownership verification token has been properly configured.
    rest_operation verify_target_domain, "VerifyTargetDomain", ::AWS::SecurityAgent::VerifyTargetDomainRequest, ::AWS::SecurityAgent::VerifyTargetDomainResponse, "POST", "/VerifyTargetDomain",
      body: input.to_json, content_type: "application/json"

    # Creates a new agent space. An agent space is a dedicated workspace for
    # securing a specific application.
    rest_operation create_agent_space, "CreateAgentSpace", ::AWS::SecurityAgent::CreateAgentSpaceRequest, ::AWS::SecurityAgent::CreateAgentSpaceResponse, "POST", "/CreateAgentSpace",
      body: input.to_json, content_type: "application/json"

    # Updates the configuration of an existing agent space, including its
    # name, description, AWS resources, target domains, and code review
    # settings.
    rest_operation update_agent_space, "UpdateAgentSpace", ::AWS::SecurityAgent::UpdateAgentSpaceRequest, ::AWS::SecurityAgent::UpdateAgentSpaceResponse, "POST", "/UpdateAgentSpace",
      body: input.to_json, content_type: "application/json"

    # Deletes an agent space and all of its associated resources, including
    # pentests, findings, and artifacts.
    rest_operation delete_agent_space, "DeleteAgentSpace", ::AWS::SecurityAgent::DeleteAgentSpaceRequest, ::AWS::SecurityAgent::DeleteAgentSpaceResponse, "POST", "/DeleteAgentSpace",
      body: input.to_json, content_type: "application/json"

    # Returns a paginated list of agent space summaries in your account.
    rest_operation list_agent_spaces, "ListAgentSpaces", ::AWS::SecurityAgent::ListAgentSpacesRequest, ::AWS::SecurityAgent::ListAgentSpacesResponse, "POST", "/ListAgentSpaces",
      body: input.to_json, content_type: "application/json"

    # Retrieves information about one or more agent spaces.
    rest_operation batch_get_agent_spaces, "BatchGetAgentSpaces", ::AWS::SecurityAgent::BatchGetAgentSpacesRequest, ::AWS::SecurityAgent::BatchGetAgentSpacesResponse, "POST", "/BatchGetAgentSpaces",
      body: input.to_json, content_type: "application/json"

    # Creates a new application. An application is the top-level
    # organizational unit that supports IAM Identity Center integration.
    rest_operation create_application, "CreateApplication", ::AWS::SecurityAgent::CreateApplicationRequest, ::AWS::SecurityAgent::CreateApplicationResponse, "POST", "/CreateApplication",
      body: input.to_json, content_type: "application/json"

    # Retrieves information about an application.
    rest_operation get_application, "GetApplication", ::AWS::SecurityAgent::GetApplicationRequest, ::AWS::SecurityAgent::GetApplicationResponse, "POST", "/GetApplication",
      body: input.to_json, content_type: "application/json"

    # Updates the configuration of an existing application, including the
    # IAM role and default KMS key.
    rest_operation update_application, "UpdateApplication", ::AWS::SecurityAgent::UpdateApplicationRequest, ::AWS::SecurityAgent::UpdateApplicationResponse, "POST", "/UpdateApplication",
      body: input.to_json, content_type: "application/json"

    # Deletes an application and its associated configuration, including IAM
    # Identity Center settings.
    rest_operation delete_application, "DeleteApplication", ::AWS::SecurityAgent::DeleteApplicationRequest, nil, "POST", "/DeleteApplication", return_type: Nil,
      body: input.to_json, content_type: "application/json"

    # Returns a paginated list of application summaries in your account.
    rest_operation list_applications, "ListApplications", ::AWS::SecurityAgent::ListApplicationsRequest, ::AWS::SecurityAgent::ListApplicationsResponse, "POST", "/ListApplications",
      body: input.to_json, content_type: "application/json"

    # Creates a new integration with a third-party provider, such as GitHub,
    # for code review and remediation.
    rest_operation create_integration, "CreateIntegration", ::AWS::SecurityAgent::CreateIntegrationRequest, ::AWS::SecurityAgent::CreateIntegrationResponse, "POST", "/CreateIntegration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about an integration.
    rest_operation get_integration, "GetIntegration", ::AWS::SecurityAgent::GetIntegrationRequest, ::AWS::SecurityAgent::GetIntegrationResponse, "POST", "/GetIntegration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an integration's webhook, or rotates the HMAC signing secret
    # of an existing one. The secret is returned only once, in this
    # response, and cannot be retrieved again.
    rest_operation update_integration, "UpdateIntegration", ::AWS::SecurityAgent::UpdateIntegrationRequest, ::AWS::SecurityAgent::UpdateIntegrationResponse, "POST", "/UpdateIntegration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes an integration with a third-party provider.
    rest_operation delete_integration, "DeleteIntegration", ::AWS::SecurityAgent::DeleteIntegrationRequest, ::AWS::SecurityAgent::DeleteIntegrationResponse, "POST", "/DeleteIntegration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the integrations in your account, optionally filtered by
    # provider or provider type.
    rest_operation list_integrations, "ListIntegrations", ::AWS::SecurityAgent::ListIntegrationsRequest, ::AWS::SecurityAgent::ListIntegrationsResponse, "POST", "/ListIntegrations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the details of a private connection.
    rest_operation describe_private_connection, "DescribePrivateConnection", ::AWS::SecurityAgent::DescribePrivateConnectionRequest, ::AWS::SecurityAgent::DescribePrivateConnectionResponse, "POST", "/DescribePrivateConnection",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a private connection.
    rest_operation delete_private_connection, "DeletePrivateConnection", ::AWS::SecurityAgent::DeletePrivateConnectionRequest, ::AWS::SecurityAgent::DeletePrivateConnectionResponse, "POST", "/DeletePrivateConnection",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the private connections in your account.
    rest_operation list_private_connections, "ListPrivateConnections", ::AWS::SecurityAgent::ListPrivateConnectionsRequest, ::AWS::SecurityAgent::ListPrivateConnectionsResponse, "POST", "/ListPrivateConnections",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a private connection for reaching a self-hosted provider
    # instance over private networking using Amazon VPC Lattice.
    rest_operation create_private_connection, "CreatePrivateConnection", ::AWS::SecurityAgent::CreatePrivateConnectionRequest, ::AWS::SecurityAgent::CreatePrivateConnectionResponse, "POST", "/CreatePrivateConnection",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the certificate associated with a private connection.
    # Certificates can be added or replaced but not removed.
    rest_operation update_private_connection_certificate, "UpdatePrivateConnectionCertificate", ::AWS::SecurityAgent::UpdatePrivateConnectionCertificateRequest, ::AWS::SecurityAgent::UpdatePrivateConnectionCertificateResponse, "POST", "/UpdatePrivateConnectionCertificate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a customer managed security requirement pack.
    rest_operation create_security_requirement_pack, "CreateSecurityRequirementPack", ::AWS::SecurityAgent::CreateSecurityRequirementPackRequest, ::AWS::SecurityAgent::CreateSecurityRequirementPackResponse, "POST", "/CreateSecurityRequirementPack",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves information about a security requirement pack.
    rest_operation get_security_requirement_pack, "GetSecurityRequirementPack", ::AWS::SecurityAgent::GetSecurityRequirementPackRequest, ::AWS::SecurityAgent::GetSecurityRequirementPackResponse, "POST", "/GetSecurityRequirementPack",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a security requirement pack. For customer managed packs, both
    # metadata and status can be updated. For AWS managed packs, only status
    # can be updated.
    rest_operation update_security_requirement_pack, "UpdateSecurityRequirementPack", ::AWS::SecurityAgent::UpdateSecurityRequirementPackRequest, ::AWS::SecurityAgent::UpdateSecurityRequirementPackResponse, "POST", "/UpdateSecurityRequirementPack",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a customer managed security requirement pack and all its
    # associated security requirements.
    rest_operation delete_security_requirement_pack, "DeleteSecurityRequirementPack", ::AWS::SecurityAgent::DeleteSecurityRequirementPackRequest, ::AWS::SecurityAgent::DeleteSecurityRequirementPackResponse, "POST", "/DeleteSecurityRequirementPack",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all security requirement packs in the caller's account.
    rest_operation list_security_requirement_packs, "ListSecurityRequirementPacks", ::AWS::SecurityAgent::ListSecurityRequirementPacksRequest, ::AWS::SecurityAgent::ListSecurityRequirementPacksResponse, "POST", "/ListSecurityRequirementPacks",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a new target domain for penetration testing. A target domain
    # is a web domain that must be registered and verified before it can be
    # tested.
    rest_operation create_target_domain, "CreateTargetDomain", ::AWS::SecurityAgent::CreateTargetDomainRequest, ::AWS::SecurityAgent::CreateTargetDomainResponse, "POST", "/CreateTargetDomain",
      body: input.to_json, content_type: "application/json"

    # Updates the verification method for a target domain.
    rest_operation update_target_domain, "UpdateTargetDomain", ::AWS::SecurityAgent::UpdateTargetDomainRequest, ::AWS::SecurityAgent::UpdateTargetDomainResponse, "POST", "/UpdateTargetDomain",
      body: input.to_json, content_type: "application/json"

    # Deletes a target domain registration. After deletion, the domain can
    # no longer be used for penetration testing.
    rest_operation delete_target_domain, "DeleteTargetDomain", ::AWS::SecurityAgent::DeleteTargetDomainRequest, ::AWS::SecurityAgent::DeleteTargetDomainResponse, "POST", "/DeleteTargetDomain",
      body: input.to_json, content_type: "application/json"

    # Returns a paginated list of target domain summaries in your account.
    rest_operation list_target_domains, "ListTargetDomains", ::AWS::SecurityAgent::ListTargetDomainsRequest, ::AWS::SecurityAgent::ListTargetDomainsResponse, "POST", "/ListTargetDomains",
      body: input.to_json, content_type: "application/json"

    # Retrieves information about one or more target domains.
    rest_operation batch_get_target_domains, "BatchGetTargetDomains", ::AWS::SecurityAgent::BatchGetTargetDomainsRequest, ::AWS::SecurityAgent::BatchGetTargetDomainsResponse, "POST", "/BatchGetTargetDomains",
      body: input.to_json, content_type: "application/json"

    def list_actor_messages_pages(input : ListActorMessagesRequest) : ::Iterator(ListActorMessagesResponse)
      Paginators::ListActorMessages.new(self, input)
    end

    define_kwargs_overload(:list_actor_messages_pages, ListActorMessagesRequest, ::Iterator(ListActorMessagesResponse))

    def list_actor_messages_each_item(input : ListActorMessagesRequest) : ::Iterator(ActorMessage)
      list_actor_messages_pages(input).flat_map do |page|
        page.messages || ::Array(ActorMessage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_actor_messages_each_item, ListActorMessagesRequest, ::Iterator(ActorMessage))

    def list_artifacts_pages(input : ListArtifactsRequest) : ::Iterator(ListArtifactsResponse)
      Paginators::ListArtifacts.new(self, input)
    end

    define_kwargs_overload(:list_artifacts_pages, ListArtifactsRequest, ::Iterator(ListArtifactsResponse))

    def list_artifacts_each_item(input : ListArtifactsRequest) : ::Iterator(ArtifactSummary)
      list_artifacts_pages(input).flat_map do |page|
        page.artifact_summaries || ::Array(ArtifactSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_artifacts_each_item, ListArtifactsRequest, ::Iterator(ArtifactSummary))

    def list_code_review_jobs_for_code_review_pages(input : ListCodeReviewJobsForCodeReviewRequest) : ::Iterator(ListCodeReviewJobsForCodeReviewResponse)
      Paginators::ListCodeReviewJobsForCodeReview.new(self, input)
    end

    define_kwargs_overload(:list_code_review_jobs_for_code_review_pages, ListCodeReviewJobsForCodeReviewRequest, ::Iterator(ListCodeReviewJobsForCodeReviewResponse))

    def list_code_review_jobs_for_code_review_each_item(input : ListCodeReviewJobsForCodeReviewRequest) : ::Iterator(CodeReviewJobSummary)
      list_code_review_jobs_for_code_review_pages(input).flat_map do |page|
        page.code_review_job_summaries || ::Array(CodeReviewJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_code_review_jobs_for_code_review_each_item, ListCodeReviewJobsForCodeReviewRequest, ::Iterator(CodeReviewJobSummary))

    def list_code_review_job_tasks_pages(input : ListCodeReviewJobTasksRequest) : ::Iterator(ListCodeReviewJobTasksResponse)
      Paginators::ListCodeReviewJobTasks.new(self, input)
    end

    define_kwargs_overload(:list_code_review_job_tasks_pages, ListCodeReviewJobTasksRequest, ::Iterator(ListCodeReviewJobTasksResponse))

    def list_code_review_job_tasks_each_item(input : ListCodeReviewJobTasksRequest) : ::Iterator(CodeReviewJobTaskSummary)
      list_code_review_job_tasks_pages(input).flat_map do |page|
        page.code_review_job_task_summaries || ::Array(CodeReviewJobTaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_code_review_job_tasks_each_item, ListCodeReviewJobTasksRequest, ::Iterator(CodeReviewJobTaskSummary))

    def list_code_reviews_pages(input : ListCodeReviewsRequest) : ::Iterator(ListCodeReviewsResponse)
      Paginators::ListCodeReviews.new(self, input)
    end

    define_kwargs_overload(:list_code_reviews_pages, ListCodeReviewsRequest, ::Iterator(ListCodeReviewsResponse))

    def list_code_reviews_each_item(input : ListCodeReviewsRequest) : ::Iterator(CodeReviewSummary)
      list_code_reviews_pages(input).flat_map do |page|
        page.code_review_summaries || ::Array(CodeReviewSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_code_reviews_each_item, ListCodeReviewsRequest, ::Iterator(CodeReviewSummary))

    def list_discovered_endpoints_pages(input : ListDiscoveredEndpointsRequest) : ::Iterator(ListDiscoveredEndpointsResponse)
      Paginators::ListDiscoveredEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_discovered_endpoints_pages, ListDiscoveredEndpointsRequest, ::Iterator(ListDiscoveredEndpointsResponse))

    def list_discovered_endpoints_each_item(input : ListDiscoveredEndpointsRequest) : ::Iterator(DiscoveredEndpoint)
      list_discovered_endpoints_pages(input).flat_map do |page|
        page.discovered_endpoints || ::Array(DiscoveredEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_discovered_endpoints_each_item, ListDiscoveredEndpointsRequest, ::Iterator(DiscoveredEndpoint))

    def list_findings_pages(input : ListFindingsRequest) : ::Iterator(ListFindingsResponse)
      Paginators::ListFindings.new(self, input)
    end

    define_kwargs_overload(:list_findings_pages, ListFindingsRequest, ::Iterator(ListFindingsResponse))

    def list_findings_each_item(input : ListFindingsRequest) : ::Iterator(FindingSummary)
      list_findings_pages(input).flat_map do |page|
        page.findings_summaries || ::Array(FindingSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_findings_each_item, ListFindingsRequest, ::Iterator(FindingSummary))

    def list_integrated_resources_pages(input : ListIntegratedResourcesRequest) : ::Iterator(ListIntegratedResourcesResponse)
      Paginators::ListIntegratedResources.new(self, input)
    end

    define_kwargs_overload(:list_integrated_resources_pages, ListIntegratedResourcesRequest, ::Iterator(ListIntegratedResourcesResponse))

    def list_integrated_resources_each_item(input : ListIntegratedResourcesRequest) : ::Iterator(IntegratedResourceSummary)
      list_integrated_resources_pages(input).flat_map do |page|
        page.integrated_resource_summaries || ::Array(IntegratedResourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_integrated_resources_each_item, ListIntegratedResourcesRequest, ::Iterator(IntegratedResourceSummary))

    def list_memberships_pages(input : ListMembershipsRequest) : ::Iterator(ListMembershipsResponse)
      Paginators::ListMemberships.new(self, input)
    end

    define_kwargs_overload(:list_memberships_pages, ListMembershipsRequest, ::Iterator(ListMembershipsResponse))

    def list_memberships_each_item(input : ListMembershipsRequest) : ::Iterator(MembershipSummary)
      list_memberships_pages(input).flat_map do |page|
        page.membership_summaries || ::Array(MembershipSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_memberships_each_item, ListMembershipsRequest, ::Iterator(MembershipSummary))

    def list_pentest_jobs_for_pentest_pages(input : ListPentestJobsForPentestRequest) : ::Iterator(ListPentestJobsForPentestResponse)
      Paginators::ListPentestJobsForPentest.new(self, input)
    end

    define_kwargs_overload(:list_pentest_jobs_for_pentest_pages, ListPentestJobsForPentestRequest, ::Iterator(ListPentestJobsForPentestResponse))

    def list_pentest_jobs_for_pentest_each_item(input : ListPentestJobsForPentestRequest) : ::Iterator(PentestJobSummary)
      list_pentest_jobs_for_pentest_pages(input).flat_map do |page|
        page.pentest_job_summaries || ::Array(PentestJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pentest_jobs_for_pentest_each_item, ListPentestJobsForPentestRequest, ::Iterator(PentestJobSummary))

    def list_pentest_job_tasks_pages(input : ListPentestJobTasksRequest) : ::Iterator(ListPentestJobTasksResponse)
      Paginators::ListPentestJobTasks.new(self, input)
    end

    define_kwargs_overload(:list_pentest_job_tasks_pages, ListPentestJobTasksRequest, ::Iterator(ListPentestJobTasksResponse))

    def list_pentest_job_tasks_each_item(input : ListPentestJobTasksRequest) : ::Iterator(TaskSummary)
      list_pentest_job_tasks_pages(input).flat_map do |page|
        page.task_summaries || ::Array(TaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pentest_job_tasks_each_item, ListPentestJobTasksRequest, ::Iterator(TaskSummary))

    def list_pentests_pages(input : ListPentestsRequest) : ::Iterator(ListPentestsResponse)
      Paginators::ListPentests.new(self, input)
    end

    define_kwargs_overload(:list_pentests_pages, ListPentestsRequest, ::Iterator(ListPentestsResponse))

    def list_pentests_each_item(input : ListPentestsRequest) : ::Iterator(PentestSummary)
      list_pentests_pages(input).flat_map do |page|
        page.pentest_summaries || ::Array(PentestSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pentests_each_item, ListPentestsRequest, ::Iterator(PentestSummary))

    def list_security_requirements_pages(input : ListSecurityRequirementsRequest) : ::Iterator(ListSecurityRequirementsResponse)
      Paginators::ListSecurityRequirements.new(self, input)
    end

    define_kwargs_overload(:list_security_requirements_pages, ListSecurityRequirementsRequest, ::Iterator(ListSecurityRequirementsResponse))

    def list_security_requirements_each_item(input : ListSecurityRequirementsRequest) : ::Iterator(SecurityRequirementSummary)
      list_security_requirements_pages(input).flat_map do |page|
        page.security_requirement_summaries || ::Array(SecurityRequirementSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_requirements_each_item, ListSecurityRequirementsRequest, ::Iterator(SecurityRequirementSummary))

    def list_threat_model_jobs_pages(input : ListThreatModelJobsRequest) : ::Iterator(ListThreatModelJobsResponse)
      Paginators::ListThreatModelJobs.new(self, input)
    end

    define_kwargs_overload(:list_threat_model_jobs_pages, ListThreatModelJobsRequest, ::Iterator(ListThreatModelJobsResponse))

    def list_threat_model_jobs_each_item(input : ListThreatModelJobsRequest) : ::Iterator(ThreatModelJobSummary)
      list_threat_model_jobs_pages(input).flat_map do |page|
        page.threat_model_job_summaries || ::Array(ThreatModelJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_threat_model_jobs_each_item, ListThreatModelJobsRequest, ::Iterator(ThreatModelJobSummary))

    def list_threat_model_job_tasks_pages(input : ListThreatModelJobTasksRequest) : ::Iterator(ListThreatModelJobTasksResponse)
      Paginators::ListThreatModelJobTasks.new(self, input)
    end

    define_kwargs_overload(:list_threat_model_job_tasks_pages, ListThreatModelJobTasksRequest, ::Iterator(ListThreatModelJobTasksResponse))

    def list_threat_model_job_tasks_each_item(input : ListThreatModelJobTasksRequest) : ::Iterator(ThreatModelJobTaskSummary)
      list_threat_model_job_tasks_pages(input).flat_map do |page|
        page.threat_model_job_task_summaries || ::Array(ThreatModelJobTaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_threat_model_job_tasks_each_item, ListThreatModelJobTasksRequest, ::Iterator(ThreatModelJobTaskSummary))

    def list_threat_models_pages(input : ListThreatModelsRequest) : ::Iterator(ListThreatModelsResponse)
      Paginators::ListThreatModels.new(self, input)
    end

    define_kwargs_overload(:list_threat_models_pages, ListThreatModelsRequest, ::Iterator(ListThreatModelsResponse))

    def list_threat_models_each_item(input : ListThreatModelsRequest) : ::Iterator(ThreatModelSummary)
      list_threat_models_pages(input).flat_map do |page|
        page.threat_model_summaries || ::Array(ThreatModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_threat_models_each_item, ListThreatModelsRequest, ::Iterator(ThreatModelSummary))

    def list_threats_pages(input : ListThreatsRequest) : ::Iterator(ListThreatsResponse)
      Paginators::ListThreats.new(self, input)
    end

    define_kwargs_overload(:list_threats_pages, ListThreatsRequest, ::Iterator(ListThreatsResponse))

    def list_threats_each_item(input : ListThreatsRequest) : ::Iterator(ThreatSummary)
      list_threats_pages(input).flat_map do |page|
        page.threats || ::Array(ThreatSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_threats_each_item, ListThreatsRequest, ::Iterator(ThreatSummary))

    def list_agent_spaces_pages(input : ListAgentSpacesRequest) : ::Iterator(ListAgentSpacesResponse)
      Paginators::ListAgentSpaces.new(self, input)
    end

    define_kwargs_overload(:list_agent_spaces_pages, ListAgentSpacesRequest, ::Iterator(ListAgentSpacesResponse))

    def list_agent_spaces_each_item(input : ListAgentSpacesRequest) : ::Iterator(AgentSpaceSummary)
      list_agent_spaces_pages(input).flat_map do |page|
        page.agent_space_summaries || ::Array(AgentSpaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_spaces_each_item, ListAgentSpacesRequest, ::Iterator(AgentSpaceSummary))

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(ApplicationSummary)
      list_applications_pages(input).flat_map do |page|
        page.application_summaries || ::Array(ApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(ApplicationSummary))

    def list_integrations_pages(input : ListIntegrationsRequest) : ::Iterator(ListIntegrationsResponse)
      Paginators::ListIntegrations.new(self, input)
    end

    define_kwargs_overload(:list_integrations_pages, ListIntegrationsRequest, ::Iterator(ListIntegrationsResponse))

    def list_integrations_each_item(input : ListIntegrationsRequest) : ::Iterator(IntegrationSummary)
      list_integrations_pages(input).flat_map do |page|
        page.integration_summaries || ::Array(IntegrationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_integrations_each_item, ListIntegrationsRequest, ::Iterator(IntegrationSummary))

    def list_private_connections_pages(input : ListPrivateConnectionsRequest) : ::Iterator(ListPrivateConnectionsResponse)
      Paginators::ListPrivateConnections.new(self, input)
    end

    define_kwargs_overload(:list_private_connections_pages, ListPrivateConnectionsRequest, ::Iterator(ListPrivateConnectionsResponse))

    def list_private_connections_each_item(input : ListPrivateConnectionsRequest) : ::Iterator(PrivateConnectionSummary)
      list_private_connections_pages(input).flat_map do |page|
        page.private_connections || ::Array(PrivateConnectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_private_connections_each_item, ListPrivateConnectionsRequest, ::Iterator(PrivateConnectionSummary))

    def list_security_requirement_packs_pages(input : ListSecurityRequirementPacksRequest) : ::Iterator(ListSecurityRequirementPacksResponse)
      Paginators::ListSecurityRequirementPacks.new(self, input)
    end

    define_kwargs_overload(:list_security_requirement_packs_pages, ListSecurityRequirementPacksRequest, ::Iterator(ListSecurityRequirementPacksResponse))

    def list_security_requirement_packs_each_item(input : ListSecurityRequirementPacksRequest) : ::Iterator(SecurityRequirementPackSummary)
      list_security_requirement_packs_pages(input).flat_map do |page|
        page.security_requirement_pack_summaries || ::Array(SecurityRequirementPackSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_requirement_packs_each_item, ListSecurityRequirementPacksRequest, ::Iterator(SecurityRequirementPackSummary))

    def list_target_domains_pages(input : ListTargetDomainsRequest) : ::Iterator(ListTargetDomainsResponse)
      Paginators::ListTargetDomains.new(self, input)
    end

    define_kwargs_overload(:list_target_domains_pages, ListTargetDomainsRequest, ::Iterator(ListTargetDomainsResponse))

    def list_target_domains_each_item(input : ListTargetDomainsRequest) : ::Iterator(TargetDomainSummary)
      list_target_domains_pages(input).flat_map do |page|
        page.target_domain_summaries || ::Array(TargetDomainSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_target_domains_each_item, ListTargetDomainsRequest, ::Iterator(TargetDomainSummary))
    OPERATIONS = {
      {name: :add_artifact, input: AddArtifactRequest, output: AddArtifactResponse, kind: :request},
      {name: :batch_create_security_requirements, input: BatchCreateSecurityRequirementsRequest, output: BatchCreateSecurityRequirementsResponse, kind: :request},
      {name: :batch_delete_code_reviews, input: BatchDeleteCodeReviewsRequest, output: BatchDeleteCodeReviewsResponse, kind: :request},
      {name: :batch_delete_pentests, input: BatchDeletePentestsRequest, output: BatchDeletePentestsResponse, kind: :request},
      {name: :batch_delete_security_requirements, input: BatchDeleteSecurityRequirementsRequest, output: BatchDeleteSecurityRequirementsResponse, kind: :request},
      {name: :batch_delete_threat_models, input: BatchDeleteThreatModelsRequest, output: BatchDeleteThreatModelsResponse, kind: :request},
      {name: :batch_disassociate_finding_issue, input: BatchDisassociateFindingIssueRequest, output: BatchDisassociateFindingIssueResponse, kind: :request},
      {name: :batch_export_findings, input: BatchExportFindingsRequest, output: BatchExportFindingsResponse, kind: :request},
      {name: :batch_get_artifact_metadata, input: BatchGetArtifactMetadataRequest, output: BatchGetArtifactMetadataResponse, kind: :request},
      {name: :batch_get_code_review_jobs, input: BatchGetCodeReviewJobsRequest, output: BatchGetCodeReviewJobsResponse, kind: :request},
      {name: :batch_get_code_review_job_tasks, input: BatchGetCodeReviewJobTasksRequest, output: BatchGetCodeReviewJobTasksResponse, kind: :request},
      {name: :batch_get_code_reviews, input: BatchGetCodeReviewsRequest, output: BatchGetCodeReviewsResponse, kind: :request},
      {name: :batch_get_findings, input: BatchGetFindingsRequest, output: BatchGetFindingsResponse, kind: :request},
      {name: :batch_get_pentest_jobs, input: BatchGetPentestJobsRequest, output: BatchGetPentestJobsResponse, kind: :request},
      {name: :batch_get_pentest_job_tasks, input: BatchGetPentestJobTasksRequest, output: BatchGetPentestJobTasksResponse, kind: :request},
      {name: :batch_get_pentests, input: BatchGetPentestsRequest, output: BatchGetPentestsResponse, kind: :request},
      {name: :batch_get_security_requirements, input: BatchGetSecurityRequirementsRequest, output: BatchGetSecurityRequirementsResponse, kind: :request},
      {name: :batch_get_threat_model_jobs, input: BatchGetThreatModelJobsRequest, output: BatchGetThreatModelJobsResponse, kind: :request},
      {name: :batch_get_threat_model_job_tasks, input: BatchGetThreatModelJobTasksRequest, output: BatchGetThreatModelJobTasksResponse, kind: :request},
      {name: :batch_get_threat_models, input: BatchGetThreatModelsRequest, output: BatchGetThreatModelsResponse, kind: :request},
      {name: :batch_get_threats, input: BatchGetThreatsRequest, output: BatchGetThreatsResponse, kind: :request},
      {name: :batch_update_security_requirements, input: BatchUpdateSecurityRequirementsRequest, output: BatchUpdateSecurityRequirementsResponse, kind: :request},
      {name: :create_code_review, input: CreateCodeReviewRequest, output: CreateCodeReviewResponse, kind: :request},
      {name: :create_membership, input: CreateMembershipRequest, output: CreateMembershipResponse, kind: :request},
      {name: :create_pentest, input: CreatePentestRequest, output: CreatePentestResponse, kind: :request},
      {name: :create_threat, input: CreateThreatRequest, output: CreateThreatResponse, kind: :request},
      {name: :create_threat_model, input: CreateThreatModelRequest, output: CreateThreatModelResponse, kind: :request},
      {name: :delete_artifact, input: DeleteArtifactRequest, output: DeleteArtifactResponse, kind: :request},
      {name: :delete_membership, input: DeleteMembershipRequest, output: DeleteMembershipResponse, kind: :request},
      {name: :get_artifact, input: GetArtifactRequest, output: GetArtifactResponse, kind: :request},
      {name: :import_security_requirements, input: ImportSecurityRequirementsRequest, output: ImportSecurityRequirementsResponse, kind: :request},
      {name: :initiate_provider_registration, input: InitiateProviderRegistrationRequest, output: InitiateProviderRegistrationResponse, kind: :request},
      {name: :list_actor_messages, input: ListActorMessagesRequest, output: ListActorMessagesResponse, kind: :request},
      {name: :list_artifacts, input: ListArtifactsRequest, output: ListArtifactsResponse, kind: :request},
      {name: :list_code_review_jobs_for_code_review, input: ListCodeReviewJobsForCodeReviewRequest, output: ListCodeReviewJobsForCodeReviewResponse, kind: :request},
      {name: :list_code_review_job_tasks, input: ListCodeReviewJobTasksRequest, output: ListCodeReviewJobTasksResponse, kind: :request},
      {name: :list_code_reviews, input: ListCodeReviewsRequest, output: ListCodeReviewsResponse, kind: :request},
      {name: :list_discovered_endpoints, input: ListDiscoveredEndpointsRequest, output: ListDiscoveredEndpointsResponse, kind: :request},
      {name: :list_findings, input: ListFindingsRequest, output: ListFindingsResponse, kind: :request},
      {name: :list_integrated_resources, input: ListIntegratedResourcesRequest, output: ListIntegratedResourcesResponse, kind: :request},
      {name: :list_memberships, input: ListMembershipsRequest, output: ListMembershipsResponse, kind: :request},
      {name: :list_pentest_jobs_for_pentest, input: ListPentestJobsForPentestRequest, output: ListPentestJobsForPentestResponse, kind: :request},
      {name: :list_pentest_job_tasks, input: ListPentestJobTasksRequest, output: ListPentestJobTasksResponse, kind: :request},
      {name: :list_pentests, input: ListPentestsRequest, output: ListPentestsResponse, kind: :request},
      {name: :list_security_requirements, input: ListSecurityRequirementsRequest, output: ListSecurityRequirementsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_threat_model_jobs, input: ListThreatModelJobsRequest, output: ListThreatModelJobsResponse, kind: :request},
      {name: :list_threat_model_job_tasks, input: ListThreatModelJobTasksRequest, output: ListThreatModelJobTasksResponse, kind: :request},
      {name: :list_threat_models, input: ListThreatModelsRequest, output: ListThreatModelsResponse, kind: :request},
      {name: :list_threats, input: ListThreatsRequest, output: ListThreatsResponse, kind: :request},
      {name: :resume_pentest_job, input: ResumePentestJobRequest, output: ResumePentestJobResponse, kind: :request},
      {name: :start_code_remediation, input: StartCodeRemediationRequest, output: StartCodeRemediationResponse, kind: :request},
      {name: :start_code_review_job, input: StartCodeReviewJobRequest, output: StartCodeReviewJobResponse, kind: :request},
      {name: :start_pentest_job, input: StartPentestJobRequest, output: StartPentestJobResponse, kind: :request},
      {name: :start_threat_model_job, input: StartThreatModelJobRequest, output: StartThreatModelJobResponse, kind: :request},
      {name: :stop_code_review_job, input: StopCodeReviewJobRequest, output: StopCodeReviewJobResponse, kind: :request},
      {name: :stop_pentest_job, input: StopPentestJobRequest, output: StopPentestJobResponse, kind: :request},
      {name: :stop_threat_model_job, input: StopThreatModelJobRequest, output: StopThreatModelJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_code_review, input: UpdateCodeReviewRequest, output: UpdateCodeReviewResponse, kind: :request},
      {name: :update_finding, input: UpdateFindingRequest, output: UpdateFindingResponse, kind: :request},
      {name: :update_integrated_resources, input: UpdateIntegratedResourcesRequest, output: UpdateIntegratedResourcesResponse, kind: :request},
      {name: :update_pentest, input: UpdatePentestRequest, output: UpdatePentestResponse, kind: :request},
      {name: :update_threat, input: UpdateThreatRequest, output: UpdateThreatResponse, kind: :request},
      {name: :update_threat_model, input: UpdateThreatModelRequest, output: UpdateThreatModelResponse, kind: :request},
      {name: :verify_target_domain, input: VerifyTargetDomainRequest, output: VerifyTargetDomainResponse, kind: :request},
      {name: :create_agent_space, input: CreateAgentSpaceRequest, output: CreateAgentSpaceResponse, kind: :request},
      {name: :update_agent_space, input: UpdateAgentSpaceRequest, output: UpdateAgentSpaceResponse, kind: :request},
      {name: :delete_agent_space, input: DeleteAgentSpaceRequest, output: DeleteAgentSpaceResponse, kind: :request},
      {name: :list_agent_spaces, input: ListAgentSpacesRequest, output: ListAgentSpacesResponse, kind: :request},
      {name: :batch_get_agent_spaces, input: BatchGetAgentSpacesRequest, output: BatchGetAgentSpacesResponse, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :get_application, input: GetApplicationRequest, output: GetApplicationResponse, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: UpdateApplicationResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: Nil, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :create_integration, input: CreateIntegrationRequest, output: CreateIntegrationResponse, kind: :request},
      {name: :get_integration, input: GetIntegrationRequest, output: GetIntegrationResponse, kind: :request},
      {name: :update_integration, input: UpdateIntegrationRequest, output: UpdateIntegrationResponse, kind: :request},
      {name: :delete_integration, input: DeleteIntegrationRequest, output: DeleteIntegrationResponse, kind: :request},
      {name: :list_integrations, input: ListIntegrationsRequest, output: ListIntegrationsResponse, kind: :request},
      {name: :describe_private_connection, input: DescribePrivateConnectionRequest, output: DescribePrivateConnectionResponse, kind: :request},
      {name: :delete_private_connection, input: DeletePrivateConnectionRequest, output: DeletePrivateConnectionResponse, kind: :request},
      {name: :list_private_connections, input: ListPrivateConnectionsRequest, output: ListPrivateConnectionsResponse, kind: :request},
      {name: :create_private_connection, input: CreatePrivateConnectionRequest, output: CreatePrivateConnectionResponse, kind: :request},
      {name: :update_private_connection_certificate, input: UpdatePrivateConnectionCertificateRequest, output: UpdatePrivateConnectionCertificateResponse, kind: :request},
      {name: :create_security_requirement_pack, input: CreateSecurityRequirementPackRequest, output: CreateSecurityRequirementPackResponse, kind: :request},
      {name: :get_security_requirement_pack, input: GetSecurityRequirementPackRequest, output: GetSecurityRequirementPackResponse, kind: :request},
      {name: :update_security_requirement_pack, input: UpdateSecurityRequirementPackRequest, output: UpdateSecurityRequirementPackResponse, kind: :request},
      {name: :delete_security_requirement_pack, input: DeleteSecurityRequirementPackRequest, output: DeleteSecurityRequirementPackResponse, kind: :request},
      {name: :list_security_requirement_packs, input: ListSecurityRequirementPacksRequest, output: ListSecurityRequirementPacksResponse, kind: :request},
      {name: :create_target_domain, input: CreateTargetDomainRequest, output: CreateTargetDomainResponse, kind: :request},
      {name: :update_target_domain, input: UpdateTargetDomainRequest, output: UpdateTargetDomainResponse, kind: :request},
      {name: :delete_target_domain, input: DeleteTargetDomainRequest, output: DeleteTargetDomainResponse, kind: :request},
      {name: :list_target_domains, input: ListTargetDomainsRequest, output: ListTargetDomainsResponse, kind: :request},
      {name: :batch_get_target_domains, input: BatchGetTargetDomainsRequest, output: BatchGetTargetDomainsResponse, kind: :request},
    }
  end
end
