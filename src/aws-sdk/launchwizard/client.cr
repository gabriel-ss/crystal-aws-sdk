require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::LaunchWizard
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("launchwizard", config, sdk_id: "Launch Wizard")
    end

    # Lists the tags associated with a specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::LaunchWizard::ListTagsForResourceRequest, ::AWS::LaunchWizard::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Adds the specified tags to the given resource.
    rest_operation tag_resource, "TagResource", ::AWS::LaunchWizard::TagResourceRequest, ::AWS::LaunchWizard::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes the specified tags from the given resource.
    rest_operation untag_resource, "UntagResource", ::AWS::LaunchWizard::UntagResourceRequest, ::AWS::LaunchWizard::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Creates a deployment for the given workload. Deployments created by
    # this operation are not available in the Launch Wizard console to use
    # the `Clone deployment` action on.
    rest_operation create_deployment, "CreateDeployment", ::AWS::LaunchWizard::CreateDeploymentRequest, ::AWS::LaunchWizard::CreateDeploymentResponse, "POST", "/createDeployment",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceLimitException, ResourceNotFoundException, ValidationException]

    # Returns information about the deployment.
    rest_operation get_deployment, "GetDeployment", ::AWS::LaunchWizard::GetDeploymentRequest, ::AWS::LaunchWizard::GetDeploymentResponse, "POST", "/getDeployment",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a deployment.
    rest_operation update_deployment, "UpdateDeployment", ::AWS::LaunchWizard::UpdateDeploymentRequest, ::AWS::LaunchWizard::UpdateDeploymentResponse, "POST", "/updateDeployment",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceLimitException, ResourceNotFoundException, ValidationException]

    # Deletes a deployment.
    rest_operation delete_deployment, "DeleteDeployment", ::AWS::LaunchWizard::DeleteDeploymentRequest, ::AWS::LaunchWizard::DeleteDeploymentResponse, "POST", "/deleteDeployment",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceLimitException, ResourceNotFoundException, ValidationException]

    # Lists the deployments that have been created.
    rest_operation list_deployments, "ListDeployments", ::AWS::LaunchWizard::ListDeploymentsRequest, ::AWS::LaunchWizard::ListDeploymentsResponse, "POST", "/listDeployments",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Lists the events of a deployment.
    rest_operation list_deployment_events, "ListDeploymentEvents", ::AWS::LaunchWizard::ListDeploymentEventsRequest, ::AWS::LaunchWizard::ListDeploymentEventsResponse, "POST", "/listDeploymentEvents",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns information about a workload.
    rest_operation get_workload, "GetWorkload", ::AWS::LaunchWizard::GetWorkloadRequest, ::AWS::LaunchWizard::GetWorkloadResponse, "POST", "/getWorkload",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the available workload names. You can use the
    # [ListWorkloadDeploymentPatterns](https://docs.aws.amazon.com/launchwizard/latest/APIReference/API_ListWorkloadDeploymentPatterns.html)
    # operation to discover the available deployment patterns for a given
    # workload.
    rest_operation list_workloads, "ListWorkloads", ::AWS::LaunchWizard::ListWorkloadsRequest, ::AWS::LaunchWizard::ListWorkloadsResponse, "POST", "/listWorkloads",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Returns details for a given workload and deployment pattern, including
    # the available specifications. You can use the
    # [ListWorkloads](https://docs.aws.amazon.com/launchwizard/latest/APIReference/API_ListWorkloads.html)
    # operation to discover the available workload names and the
    # [ListWorkloadDeploymentPatterns](https://docs.aws.amazon.com/launchwizard/latest/APIReference/API_ListWorkloadDeploymentPatterns.html)
    # operation to discover the available deployment pattern names of a
    # given workload.
    rest_operation get_workload_deployment_pattern, "GetWorkloadDeploymentPattern", ::AWS::LaunchWizard::GetWorkloadDeploymentPatternRequest, ::AWS::LaunchWizard::GetWorkloadDeploymentPatternResponse, "POST", "/getWorkloadDeploymentPattern",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the workload deployment patterns for a given workload name. You
    # can use the
    # [ListWorkloads](https://docs.aws.amazon.com/launchwizard/latest/APIReference/API_ListWorkloads.html)
    # operation to discover the available workload names.
    rest_operation list_workload_deployment_patterns, "ListWorkloadDeploymentPatterns", ::AWS::LaunchWizard::ListWorkloadDeploymentPatternsRequest, ::AWS::LaunchWizard::ListWorkloadDeploymentPatternsResponse, "POST", "/listWorkloadDeploymentPatterns",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns information about a deployment pattern version.
    rest_operation get_deployment_pattern_version, "GetDeploymentPatternVersion", ::AWS::LaunchWizard::GetDeploymentPatternVersionRequest, ::AWS::LaunchWizard::GetDeploymentPatternVersionResponse, "POST", "/getDeploymentPatternVersion",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException]

    # Lists the deployment pattern versions.
    rest_operation list_deployment_pattern_versions, "ListDeploymentPatternVersions", ::AWS::LaunchWizard::ListDeploymentPatternVersionsRequest, ::AWS::LaunchWizard::ListDeploymentPatternVersionsResponse, "POST", "/listDeploymentPatternVersions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    def list_deployments_pages(input : ListDeploymentsRequest) : ::Iterator(ListDeploymentsResponse)
      Paginators::ListDeployments.new(self, input)
    end

    define_kwargs_overload(:list_deployments_pages, ListDeploymentsRequest, ::Iterator(ListDeploymentsResponse))

    def list_deployments_each_item(input : ListDeploymentsRequest) : ::Iterator(DeploymentDataSummary)
      list_deployments_pages(input).flat_map do |page|
        page.deployments || ::Array(DeploymentDataSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployments_each_item, ListDeploymentsRequest, ::Iterator(DeploymentDataSummary))

    def list_deployment_events_pages(input : ListDeploymentEventsRequest) : ::Iterator(ListDeploymentEventsResponse)
      Paginators::ListDeploymentEvents.new(self, input)
    end

    define_kwargs_overload(:list_deployment_events_pages, ListDeploymentEventsRequest, ::Iterator(ListDeploymentEventsResponse))

    def list_deployment_events_each_item(input : ListDeploymentEventsRequest) : ::Iterator(DeploymentEventDataSummary)
      list_deployment_events_pages(input).flat_map do |page|
        page.deployment_events || ::Array(DeploymentEventDataSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployment_events_each_item, ListDeploymentEventsRequest, ::Iterator(DeploymentEventDataSummary))

    def list_workloads_pages(input : ListWorkloadsRequest) : ::Iterator(ListWorkloadsResponse)
      Paginators::ListWorkloads.new(self, input)
    end

    define_kwargs_overload(:list_workloads_pages, ListWorkloadsRequest, ::Iterator(ListWorkloadsResponse))

    def list_workloads_each_item(input : ListWorkloadsRequest) : ::Iterator(WorkloadDataSummary)
      list_workloads_pages(input).flat_map do |page|
        page.workloads || ::Array(WorkloadDataSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workloads_each_item, ListWorkloadsRequest, ::Iterator(WorkloadDataSummary))

    def list_workload_deployment_patterns_pages(input : ListWorkloadDeploymentPatternsRequest) : ::Iterator(ListWorkloadDeploymentPatternsResponse)
      Paginators::ListWorkloadDeploymentPatterns.new(self, input)
    end

    define_kwargs_overload(:list_workload_deployment_patterns_pages, ListWorkloadDeploymentPatternsRequest, ::Iterator(ListWorkloadDeploymentPatternsResponse))

    def list_workload_deployment_patterns_each_item(input : ListWorkloadDeploymentPatternsRequest) : ::Iterator(WorkloadDeploymentPatternDataSummary)
      list_workload_deployment_patterns_pages(input).flat_map do |page|
        page.workload_deployment_patterns || ::Array(WorkloadDeploymentPatternDataSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workload_deployment_patterns_each_item, ListWorkloadDeploymentPatternsRequest, ::Iterator(WorkloadDeploymentPatternDataSummary))

    def list_deployment_pattern_versions_pages(input : ListDeploymentPatternVersionsRequest) : ::Iterator(ListDeploymentPatternVersionsResponse)
      Paginators::ListDeploymentPatternVersions.new(self, input)
    end

    define_kwargs_overload(:list_deployment_pattern_versions_pages, ListDeploymentPatternVersionsRequest, ::Iterator(ListDeploymentPatternVersionsResponse))

    def list_deployment_pattern_versions_each_item(input : ListDeploymentPatternVersionsRequest) : ::Iterator(DeploymentPatternVersionDataSummary)
      list_deployment_pattern_versions_pages(input).flat_map do |page|
        page.deployment_pattern_versions || ::Array(DeploymentPatternVersionDataSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployment_pattern_versions_each_item, ListDeploymentPatternVersionsRequest, ::Iterator(DeploymentPatternVersionDataSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_deployment, input: CreateDeploymentRequest, output: CreateDeploymentResponse, kind: :request},
      {name: :get_deployment, input: GetDeploymentRequest, output: GetDeploymentResponse, kind: :request},
      {name: :update_deployment, input: UpdateDeploymentRequest, output: UpdateDeploymentResponse, kind: :request},
      {name: :delete_deployment, input: DeleteDeploymentRequest, output: DeleteDeploymentResponse, kind: :request},
      {name: :list_deployments, input: ListDeploymentsRequest, output: ListDeploymentsResponse, kind: :request},
      {name: :list_deployment_events, input: ListDeploymentEventsRequest, output: ListDeploymentEventsResponse, kind: :request},
      {name: :get_workload, input: GetWorkloadRequest, output: GetWorkloadResponse, kind: :request},
      {name: :list_workloads, input: ListWorkloadsRequest, output: ListWorkloadsResponse, kind: :request},
      {name: :get_workload_deployment_pattern, input: GetWorkloadDeploymentPatternRequest, output: GetWorkloadDeploymentPatternResponse, kind: :request},
      {name: :list_workload_deployment_patterns, input: ListWorkloadDeploymentPatternsRequest, output: ListWorkloadDeploymentPatternsResponse, kind: :request},
      {name: :get_deployment_pattern_version, input: GetDeploymentPatternVersionRequest, output: GetDeploymentPatternVersionResponse, kind: :request},
      {name: :list_deployment_pattern_versions, input: ListDeploymentPatternVersionsRequest, output: ListDeploymentPatternVersionsResponse, kind: :request},
    }
  end
end
