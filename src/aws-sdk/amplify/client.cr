require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Amplify
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("amplify", config, sdk_id: "Amplify")
    end

    # Creates a new Amplify app.
    rest_operation create_app, "CreateApp", ::AWS::Amplify::CreateAppRequest, ::AWS::Amplify::CreateAppResponse, "POST", "/apps",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, DependentServiceFailureException, InternalFailureException, LimitExceededException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Creates a new backend environment for an Amplify app.
    #
    # This API is available only to Amplify Gen 1 applications where the
    # backend is created using Amplify Studio or the Amplify command line
    # interface (CLI). This API isn’t available to Amplify Gen 2
    # applications. When you deploy an application with Amplify Gen 2, you
    # provision the app's backend infrastructure using Typescript code.
    rest_operation create_backend_environment, "CreateBackendEnvironment", ::AWS::Amplify::CreateBackendEnvironmentRequest, ::AWS::Amplify::CreateBackendEnvironmentResponse, "POST", "/apps/{appId}/backendenvironments", path_shape: "CreateBackendEnvironmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Creates a new branch for an Amplify app.
    rest_operation create_branch, "CreateBranch", ::AWS::Amplify::CreateBranchRequest, ::AWS::Amplify::CreateBranchResponse, "POST", "/apps/{appId}/branches", path_shape: "CreateBranchRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, DependentServiceFailureException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Creates a deployment for a manually deployed Amplify app. Manually
    # deployed apps are not connected to a Git repository.
    #
    # The maximum duration between the `CreateDeployment` call and the
    # `StartDeployment` call cannot exceed 8 hours. If the duration exceeds
    # 8 hours, the `StartDeployment` call and the associated `Job` will
    # fail.
    rest_operation create_deployment, "CreateDeployment", ::AWS::Amplify::CreateDeploymentRequest, ::AWS::Amplify::CreateDeploymentResponse, "POST", "/apps/{appId}/branches/{branchName}/deployments", path_shape: "CreateDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, UnauthorizedException]

    # Creates a new domain association for an Amplify app. This action
    # associates a custom domain with the Amplify app
    rest_operation create_domain_association, "CreateDomainAssociation", ::AWS::Amplify::CreateDomainAssociationRequest, ::AWS::Amplify::CreateDomainAssociationResponse, "POST", "/apps/{appId}/domains", path_shape: "CreateDomainAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, DependentServiceFailureException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Creates a new webhook on an Amplify app.
    rest_operation create_webhook, "CreateWebhook", ::AWS::Amplify::CreateWebhookRequest, ::AWS::Amplify::CreateWebhookResponse, "POST", "/apps/{appId}/webhooks", path_shape: "CreateWebhookRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, DependentServiceFailureException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Deletes an existing Amplify app specified by an app ID.
    rest_operation delete_app, "DeleteApp", ::AWS::Amplify::DeleteAppRequest, ::AWS::Amplify::DeleteAppResponse, "DELETE", "/apps/{appId}", path_shape: "DeleteAppRequest",
      errors: [BadRequestException, DependentServiceFailureException, InternalFailureException, NotFoundException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Deletes a backend environment for an Amplify app.
    #
    # This API is available only to Amplify Gen 1 applications where the
    # backend is created using Amplify Studio or the Amplify command line
    # interface (CLI). This API isn’t available to Amplify Gen 2
    # applications. When you deploy an application with Amplify Gen 2, you
    # provision the app's backend infrastructure using Typescript code.
    rest_operation delete_backend_environment, "DeleteBackendEnvironment", ::AWS::Amplify::DeleteBackendEnvironmentRequest, ::AWS::Amplify::DeleteBackendEnvironmentResponse, "DELETE", "/apps/{appId}/backendenvironments/{environmentName}", path_shape: "DeleteBackendEnvironmentRequest",
      errors: [BadRequestException, DependentServiceFailureException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Deletes a branch for an Amplify app.
    rest_operation delete_branch, "DeleteBranch", ::AWS::Amplify::DeleteBranchRequest, ::AWS::Amplify::DeleteBranchResponse, "DELETE", "/apps/{appId}/branches/{branchName}", path_shape: "DeleteBranchRequest",
      errors: [BadRequestException, DependentServiceFailureException, InternalFailureException, NotFoundException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Deletes a domain association for an Amplify app.
    rest_operation delete_domain_association, "DeleteDomainAssociation", ::AWS::Amplify::DeleteDomainAssociationRequest, ::AWS::Amplify::DeleteDomainAssociationResponse, "DELETE", "/apps/{appId}/domains/{domainName}", path_shape: "DeleteDomainAssociationRequest",
      errors: [BadRequestException, DependentServiceFailureException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Deletes a job for a branch of an Amplify app.
    rest_operation delete_job, "DeleteJob", ::AWS::Amplify::DeleteJobRequest, ::AWS::Amplify::DeleteJobResponse, "DELETE", "/apps/{appId}/branches/{branchName}/jobs/{jobId}", path_shape: "DeleteJobRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Deletes a webhook.
    rest_operation delete_webhook, "DeleteWebhook", ::AWS::Amplify::DeleteWebhookRequest, ::AWS::Amplify::DeleteWebhookResponse, "DELETE", "/webhooks/{webhookId}", path_shape: "DeleteWebhookRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Returns the website access logs for a specific time range using a
    # presigned URL.
    rest_operation generate_access_logs, "GenerateAccessLogs", ::AWS::Amplify::GenerateAccessLogsRequest, ::AWS::Amplify::GenerateAccessLogsResponse, "POST", "/apps/{appId}/accesslogs", path_shape: "GenerateAccessLogsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Returns an existing Amplify app specified by an app ID.
    rest_operation get_app, "GetApp", ::AWS::Amplify::GetAppRequest, ::AWS::Amplify::GetAppResponse, "GET", "/apps/{appId}", path_shape: "GetAppRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Returns the artifact info that corresponds to an artifact id.
    rest_operation get_artifact_url, "GetArtifactUrl", ::AWS::Amplify::GetArtifactUrlRequest, ::AWS::Amplify::GetArtifactUrlResponse, "GET", "/artifacts/{artifactId}", path_shape: "GetArtifactUrlRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Returns a backend environment for an Amplify app.
    #
    # This API is available only to Amplify Gen 1 applications where the
    # backend is created using Amplify Studio or the Amplify command line
    # interface (CLI). This API isn’t available to Amplify Gen 2
    # applications. When you deploy an application with Amplify Gen 2, you
    # provision the app's backend infrastructure using Typescript code.
    rest_operation get_backend_environment, "GetBackendEnvironment", ::AWS::Amplify::GetBackendEnvironmentRequest, ::AWS::Amplify::GetBackendEnvironmentResponse, "GET", "/apps/{appId}/backendenvironments/{environmentName}", path_shape: "GetBackendEnvironmentRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Returns a branch for an Amplify app.
    rest_operation get_branch, "GetBranch", ::AWS::Amplify::GetBranchRequest, ::AWS::Amplify::GetBranchResponse, "GET", "/apps/{appId}/branches/{branchName}", path_shape: "GetBranchRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Returns the domain information for an Amplify app.
    rest_operation get_domain_association, "GetDomainAssociation", ::AWS::Amplify::GetDomainAssociationRequest, ::AWS::Amplify::GetDomainAssociationResponse, "GET", "/apps/{appId}/domains/{domainName}", path_shape: "GetDomainAssociationRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Returns a job for a branch of an Amplify app.
    rest_operation get_job, "GetJob", ::AWS::Amplify::GetJobRequest, ::AWS::Amplify::GetJobResponse, "GET", "/apps/{appId}/branches/{branchName}/jobs/{jobId}", path_shape: "GetJobRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Returns the webhook information that corresponds to a specified
    # webhook ID.
    rest_operation get_webhook, "GetWebhook", ::AWS::Amplify::GetWebhookRequest, ::AWS::Amplify::GetWebhookResponse, "GET", "/webhooks/{webhookId}", path_shape: "GetWebhookRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Returns a list of the existing Amplify apps.
    rest_operation list_apps, "ListApps", ::AWS::Amplify::ListAppsRequest, ::AWS::Amplify::ListAppsResponse, "GET", "/apps",
      errors: [BadRequestException, InternalFailureException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Returns a list of end-to-end testing artifacts for a specified app,
    # branch, and job.
    #
    # To return the build artifacts, use the
    # [GetJob](https://docs.aws.amazon.com/amplify/latest/APIReference/API_GetJob.html)
    # API.
    #
    # For more information about Amplify testing support, see [Setting up
    # end-to-end Cypress tests for your Amplify
    # application](https://docs.aws.amazon.com/amplify/latest/userguide/running-tests.html)
    # in the *Amplify Hosting User Guide*.
    rest_operation list_artifacts, "ListArtifacts", ::AWS::Amplify::ListArtifactsRequest, ::AWS::Amplify::ListArtifactsResponse, "GET", "/apps/{appId}/branches/{branchName}/jobs/{jobId}/artifacts", path_shape: "ListArtifactsRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, UnauthorizedException]

    # Lists the backend environments for an Amplify app.
    #
    # This API is available only to Amplify Gen 1 applications where the
    # backend is created using Amplify Studio or the Amplify command line
    # interface (CLI). This API isn’t available to Amplify Gen 2
    # applications. When you deploy an application with Amplify Gen 2, you
    # provision the app's backend infrastructure using Typescript code.
    rest_operation list_backend_environments, "ListBackendEnvironments", ::AWS::Amplify::ListBackendEnvironmentsRequest, ::AWS::Amplify::ListBackendEnvironmentsResponse, "GET", "/apps/{appId}/backendenvironments", path_shape: "ListBackendEnvironmentsRequest",
      errors: [BadRequestException, InternalFailureException, UnauthorizedException]

    # Lists the branches of an Amplify app.
    rest_operation list_branches, "ListBranches", ::AWS::Amplify::ListBranchesRequest, ::AWS::Amplify::ListBranchesResponse, "GET", "/apps/{appId}/branches", path_shape: "ListBranchesRequest",
      errors: [BadRequestException, InternalFailureException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Returns the domain associations for an Amplify app.
    rest_operation list_domain_associations, "ListDomainAssociations", ::AWS::Amplify::ListDomainAssociationsRequest, ::AWS::Amplify::ListDomainAssociationsResponse, "GET", "/apps/{appId}/domains", path_shape: "ListDomainAssociationsRequest",
      errors: [BadRequestException, InternalFailureException, UnauthorizedException]

    # Lists the jobs for a branch of an Amplify app.
    rest_operation list_jobs, "ListJobs", ::AWS::Amplify::ListJobsRequest, ::AWS::Amplify::ListJobsResponse, "GET", "/apps/{appId}/branches/{branchName}/jobs", path_shape: "ListJobsRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, UnauthorizedException]

    # Returns a list of tags for a specified Amazon Resource Name (ARN).
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Amplify::ListTagsForResourceRequest, ::AWS::Amplify::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException, InternalFailureException, ResourceNotFoundException]

    # Returns a list of webhooks for an Amplify app.
    rest_operation list_webhooks, "ListWebhooks", ::AWS::Amplify::ListWebhooksRequest, ::AWS::Amplify::ListWebhooksResponse, "GET", "/apps/{appId}/webhooks", path_shape: "ListWebhooksRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, UnauthorizedException]

    # Starts a deployment for a manually deployed app. Manually deployed
    # apps are not connected to a Git repository.
    #
    # The maximum duration between the `CreateDeployment` call and the
    # `StartDeployment` call cannot exceed 8 hours. If the duration exceeds
    # 8 hours, the `StartDeployment` call and the associated `Job` will
    # fail.
    rest_operation start_deployment, "StartDeployment", ::AWS::Amplify::StartDeploymentRequest, ::AWS::Amplify::StartDeploymentResponse, "POST", "/apps/{appId}/branches/{branchName}/deployments/start", path_shape: "StartDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Starts a new job for a branch of an Amplify app.
    rest_operation start_job, "StartJob", ::AWS::Amplify::StartJobRequest, ::AWS::Amplify::StartJobResponse, "POST", "/apps/{appId}/branches/{branchName}/jobs", path_shape: "StartJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Stops a job that is in progress for a branch of an Amplify app.
    rest_operation stop_job, "StopJob", ::AWS::Amplify::StopJobRequest, ::AWS::Amplify::StopJobResponse, "DELETE", "/apps/{appId}/branches/{branchName}/jobs/{jobId}/stop", path_shape: "StopJobRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Tags the resource with a tag key and value.
    rest_operation tag_resource, "TagResource", ::AWS::Amplify::TagResourceRequest, ::AWS::Amplify::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalFailureException, ResourceNotFoundException]

    # Untags a resource with a specified Amazon Resource Name (ARN).
    rest_operation untag_resource, "UntagResource", ::AWS::Amplify::UntagResourceRequest, ::AWS::Amplify::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [BadRequestException, InternalFailureException, ResourceNotFoundException]

    # Updates an existing Amplify app.
    rest_operation update_app, "UpdateApp", ::AWS::Amplify::UpdateAppRequest, ::AWS::Amplify::UpdateAppResponse, "POST", "/apps/{appId}", path_shape: "UpdateAppRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Updates a branch for an Amplify app.
    rest_operation update_branch, "UpdateBranch", ::AWS::Amplify::UpdateBranchRequest, ::AWS::Amplify::UpdateBranchResponse, "POST", "/apps/{appId}/branches/{branchName}", path_shape: "UpdateBranchRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, DependentServiceFailureException, InternalFailureException, NotFoundException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Creates a new domain association for an Amplify app.
    rest_operation update_domain_association, "UpdateDomainAssociation", ::AWS::Amplify::UpdateDomainAssociationRequest, ::AWS::Amplify::UpdateDomainAssociationResponse, "POST", "/apps/{appId}/domains/{domainName}", path_shape: "UpdateDomainAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, DependentServiceFailureException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Updates a webhook.
    rest_operation update_webhook, "UpdateWebhook", ::AWS::Amplify::UpdateWebhookRequest, ::AWS::Amplify::UpdateWebhookResponse, "POST", "/webhooks/{webhookId}", path_shape: "UpdateWebhookRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, DependentServiceFailureException, InternalFailureException, NotFoundException, UnauthorizedException]

    def list_apps_pages(input : ListAppsRequest) : ::Iterator(ListAppsResponse)
      Paginators::ListApps.new(self, input)
    end

    define_kwargs_overload(:list_apps_pages, ListAppsRequest, ::Iterator(ListAppsResponse))

    def list_apps_each_item(input : ListAppsRequest) : ::Iterator(App)
      list_apps_pages(input).flat_map do |page|
        page.apps || ::Array(App?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_apps_each_item, ListAppsRequest, ::Iterator(App))

    def list_branches_pages(input : ListBranchesRequest) : ::Iterator(ListBranchesResponse)
      Paginators::ListBranches.new(self, input)
    end

    define_kwargs_overload(:list_branches_pages, ListBranchesRequest, ::Iterator(ListBranchesResponse))

    def list_branches_each_item(input : ListBranchesRequest) : ::Iterator(Branch)
      list_branches_pages(input).flat_map do |page|
        page.branches || ::Array(Branch?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_branches_each_item, ListBranchesRequest, ::Iterator(Branch))

    def list_domain_associations_pages(input : ListDomainAssociationsRequest) : ::Iterator(ListDomainAssociationsResponse)
      Paginators::ListDomainAssociations.new(self, input)
    end

    define_kwargs_overload(:list_domain_associations_pages, ListDomainAssociationsRequest, ::Iterator(ListDomainAssociationsResponse))

    def list_domain_associations_each_item(input : ListDomainAssociationsRequest) : ::Iterator(DomainAssociation)
      list_domain_associations_pages(input).flat_map do |page|
        page.domain_associations || ::Array(DomainAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domain_associations_each_item, ListDomainAssociationsRequest, ::Iterator(DomainAssociation))

    def list_jobs_pages(input : ListJobsRequest) : ::Iterator(ListJobsResponse)
      Paginators::ListJobs.new(self, input)
    end

    define_kwargs_overload(:list_jobs_pages, ListJobsRequest, ::Iterator(ListJobsResponse))

    def list_jobs_each_item(input : ListJobsRequest) : ::Iterator(JobSummary)
      list_jobs_pages(input).flat_map do |page|
        page.job_summaries || ::Array(JobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_each_item, ListJobsRequest, ::Iterator(JobSummary))
    OPERATIONS = {
      {name: :create_app, input: CreateAppRequest, output: CreateAppResponse, kind: :request},
      {name: :create_backend_environment, input: CreateBackendEnvironmentRequest, output: CreateBackendEnvironmentResponse, kind: :request},
      {name: :create_branch, input: CreateBranchRequest, output: CreateBranchResponse, kind: :request},
      {name: :create_deployment, input: CreateDeploymentRequest, output: CreateDeploymentResponse, kind: :request},
      {name: :create_domain_association, input: CreateDomainAssociationRequest, output: CreateDomainAssociationResponse, kind: :request},
      {name: :create_webhook, input: CreateWebhookRequest, output: CreateWebhookResponse, kind: :request},
      {name: :delete_app, input: DeleteAppRequest, output: DeleteAppResponse, kind: :request},
      {name: :delete_backend_environment, input: DeleteBackendEnvironmentRequest, output: DeleteBackendEnvironmentResponse, kind: :request},
      {name: :delete_branch, input: DeleteBranchRequest, output: DeleteBranchResponse, kind: :request},
      {name: :delete_domain_association, input: DeleteDomainAssociationRequest, output: DeleteDomainAssociationResponse, kind: :request},
      {name: :delete_job, input: DeleteJobRequest, output: DeleteJobResponse, kind: :request},
      {name: :delete_webhook, input: DeleteWebhookRequest, output: DeleteWebhookResponse, kind: :request},
      {name: :generate_access_logs, input: GenerateAccessLogsRequest, output: GenerateAccessLogsResponse, kind: :request},
      {name: :get_app, input: GetAppRequest, output: GetAppResponse, kind: :request},
      {name: :get_artifact_url, input: GetArtifactUrlRequest, output: GetArtifactUrlResponse, kind: :request},
      {name: :get_backend_environment, input: GetBackendEnvironmentRequest, output: GetBackendEnvironmentResponse, kind: :request},
      {name: :get_branch, input: GetBranchRequest, output: GetBranchResponse, kind: :request},
      {name: :get_domain_association, input: GetDomainAssociationRequest, output: GetDomainAssociationResponse, kind: :request},
      {name: :get_job, input: GetJobRequest, output: GetJobResponse, kind: :request},
      {name: :get_webhook, input: GetWebhookRequest, output: GetWebhookResponse, kind: :request},
      {name: :list_apps, input: ListAppsRequest, output: ListAppsResponse, kind: :request},
      {name: :list_artifacts, input: ListArtifactsRequest, output: ListArtifactsResponse, kind: :request},
      {name: :list_backend_environments, input: ListBackendEnvironmentsRequest, output: ListBackendEnvironmentsResponse, kind: :request},
      {name: :list_branches, input: ListBranchesRequest, output: ListBranchesResponse, kind: :request},
      {name: :list_domain_associations, input: ListDomainAssociationsRequest, output: ListDomainAssociationsResponse, kind: :request},
      {name: :list_jobs, input: ListJobsRequest, output: ListJobsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_webhooks, input: ListWebhooksRequest, output: ListWebhooksResponse, kind: :request},
      {name: :start_deployment, input: StartDeploymentRequest, output: StartDeploymentResponse, kind: :request},
      {name: :start_job, input: StartJobRequest, output: StartJobResponse, kind: :request},
      {name: :stop_job, input: StopJobRequest, output: StopJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_app, input: UpdateAppRequest, output: UpdateAppResponse, kind: :request},
      {name: :update_branch, input: UpdateBranchRequest, output: UpdateBranchResponse, kind: :request},
      {name: :update_domain_association, input: UpdateDomainAssociationRequest, output: UpdateDomainAssociationResponse, kind: :request},
      {name: :update_webhook, input: UpdateWebhookRequest, output: UpdateWebhookResponse, kind: :request},
    }
  end
end
