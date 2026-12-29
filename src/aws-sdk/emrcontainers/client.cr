require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::EMRContainers
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("emr-containers", config, sdk_id: "EMR containers")
    end

    # Cancels a job run. A job run is a unit of work, such as a Spark jar,
    # PySpark script, or SparkSQL query, that you submit to Amazon EMR on
    # EKS.
    rest_operation cancel_job_run, "CancelJobRun", ::AWS::EMRContainers::CancelJobRunRequest, ::AWS::EMRContainers::CancelJobRunResponse, "DELETE", "/virtualclusters/{virtualClusterId}/jobruns/{id}", path_shape: "CancelJobRunRequest",
      errors: [InternalServerException, ValidationException]

    # Creates a job template. Job template stores values of StartJobRun API
    # request in a template and can be used to start a job run. Job template
    # allows two use cases: avoid repeating recurring StartJobRun API
    # request values, enforcing certain values in StartJobRun API request.
    rest_operation create_job_template, "CreateJobTemplate", ::AWS::EMRContainers::CreateJobTemplateRequest, ::AWS::EMRContainers::CreateJobTemplateResponse, "POST", "/jobtemplates",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Creates a managed endpoint. A managed endpoint is a gateway that
    # connects Amazon EMR Studio to Amazon EMR on EKS so that Amazon EMR
    # Studio can communicate with your virtual cluster.
    rest_operation create_managed_endpoint, "CreateManagedEndpoint", ::AWS::EMRContainers::CreateManagedEndpointRequest, ::AWS::EMRContainers::CreateManagedEndpointResponse, "POST", "/virtualclusters/{virtualClusterId}/endpoints", path_shape: "CreateManagedEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Creates a security configuration. Security configurations in Amazon
    # EMR on EKS are templates for different security setups. You can use
    # security configurations to configure the Lake Formation integration
    # setup. You can also create a security configuration to re-use a
    # security setup each time you create a virtual cluster.
    rest_operation create_security_configuration, "CreateSecurityConfiguration", ::AWS::EMRContainers::CreateSecurityConfigurationRequest, ::AWS::EMRContainers::CreateSecurityConfigurationResponse, "POST", "/securityconfigurations",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException],
      idempotency_token: true

    # Creates a virtual cluster. Virtual cluster is a managed entity on
    # Amazon EMR on EKS. You can create, update, describe, list and delete
    # virtual clusters. They do not consume any additional resource in your
    # system. A single virtual cluster maps to a single Kubernetes
    # namespace. Given this relationship, you can model virtual clusters the
    # same way you model Kubernetes namespaces to meet your requirements.
    rest_operation create_virtual_cluster, "CreateVirtualCluster", ::AWS::EMRContainers::CreateVirtualClusterRequest, ::AWS::EMRContainers::CreateVirtualClusterResponse, "POST", "/virtualclusters",
      body: input.to_json, content_type: "application/json",
      errors: [EKSRequestThrottledException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Deletes a job template. Job template stores values of StartJobRun API
    # request in a template and can be used to start a job run. Job template
    # allows two use cases: avoid repeating recurring StartJobRun API
    # request values, enforcing certain values in StartJobRun API request.
    rest_operation delete_job_template, "DeleteJobTemplate", ::AWS::EMRContainers::DeleteJobTemplateRequest, ::AWS::EMRContainers::DeleteJobTemplateResponse, "DELETE", "/jobtemplates/{id}", path_shape: "DeleteJobTemplateRequest",
      errors: [InternalServerException, ValidationException]

    # Deletes a managed endpoint. A managed endpoint is a gateway that
    # connects Amazon EMR Studio to Amazon EMR on EKS so that Amazon EMR
    # Studio can communicate with your virtual cluster.
    rest_operation delete_managed_endpoint, "DeleteManagedEndpoint", ::AWS::EMRContainers::DeleteManagedEndpointRequest, ::AWS::EMRContainers::DeleteManagedEndpointResponse, "DELETE", "/virtualclusters/{virtualClusterId}/endpoints/{id}", path_shape: "DeleteManagedEndpointRequest",
      errors: [InternalServerException, ValidationException]

    # Deletes a security configuration.
    rest_operation delete_security_configuration, "DeleteSecurityConfiguration", ::AWS::EMRContainers::DeleteSecurityConfigurationRequest, ::AWS::EMRContainers::DeleteSecurityConfigurationResponse, "DELETE", "/securityconfigurations/{id}", path_shape: "DeleteSecurityConfigurationRequest",
      errors: [InternalServerException, ValidationException]

    # Deletes a virtual cluster. Virtual cluster is a managed entity on
    # Amazon EMR on EKS. You can create, update, describe, list and delete
    # virtual clusters. They do not consume any additional resource in your
    # system. A single virtual cluster maps to a single Kubernetes
    # namespace. Given this relationship, you can model virtual clusters the
    # same way you model Kubernetes namespaces to meet your requirements.
    rest_operation delete_virtual_cluster, "DeleteVirtualCluster", ::AWS::EMRContainers::DeleteVirtualClusterRequest, ::AWS::EMRContainers::DeleteVirtualClusterResponse, "DELETE", "/virtualclusters/{id}", path_shape: "DeleteVirtualClusterRequest",
      errors: [InternalServerException, ValidationException]

    # Displays detailed information about a job run. A job run is a unit of
    # work, such as a Spark jar, PySpark script, or SparkSQL query, that you
    # submit to Amazon EMR on EKS.
    rest_operation describe_job_run, "DescribeJobRun", ::AWS::EMRContainers::DescribeJobRunRequest, ::AWS::EMRContainers::DescribeJobRunResponse, "GET", "/virtualclusters/{virtualClusterId}/jobruns/{id}", path_shape: "DescribeJobRunRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Displays detailed information about a specified job template. Job
    # template stores values of StartJobRun API request in a template and
    # can be used to start a job run. Job template allows two use cases:
    # avoid repeating recurring StartJobRun API request values, enforcing
    # certain values in StartJobRun API request.
    rest_operation describe_job_template, "DescribeJobTemplate", ::AWS::EMRContainers::DescribeJobTemplateRequest, ::AWS::EMRContainers::DescribeJobTemplateResponse, "GET", "/jobtemplates/{id}", path_shape: "DescribeJobTemplateRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Displays detailed information about a managed endpoint. A managed
    # endpoint is a gateway that connects Amazon EMR Studio to Amazon EMR on
    # EKS so that Amazon EMR Studio can communicate with your virtual
    # cluster.
    rest_operation describe_managed_endpoint, "DescribeManagedEndpoint", ::AWS::EMRContainers::DescribeManagedEndpointRequest, ::AWS::EMRContainers::DescribeManagedEndpointResponse, "GET", "/virtualclusters/{virtualClusterId}/endpoints/{id}", path_shape: "DescribeManagedEndpointRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Displays detailed information about a specified security
    # configuration. Security configurations in Amazon EMR on EKS are
    # templates for different security setups. You can use security
    # configurations to configure the Lake Formation integration setup. You
    # can also create a security configuration to re-use a security setup
    # each time you create a virtual cluster.
    rest_operation describe_security_configuration, "DescribeSecurityConfiguration", ::AWS::EMRContainers::DescribeSecurityConfigurationRequest, ::AWS::EMRContainers::DescribeSecurityConfigurationResponse, "GET", "/securityconfigurations/{id}", path_shape: "DescribeSecurityConfigurationRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Displays detailed information about a specified virtual cluster.
    # Virtual cluster is a managed entity on Amazon EMR on EKS. You can
    # create, update, describe, list and delete virtual clusters. They do
    # not consume any additional resource in your system. A single virtual
    # cluster maps to a single Kubernetes namespace. Given this
    # relationship, you can model virtual clusters the same way you model
    # Kubernetes namespaces to meet your requirements.
    rest_operation describe_virtual_cluster, "DescribeVirtualCluster", ::AWS::EMRContainers::DescribeVirtualClusterRequest, ::AWS::EMRContainers::DescribeVirtualClusterResponse, "GET", "/virtualclusters/{id}", path_shape: "DescribeVirtualClusterRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Generate a session token to connect to a managed endpoint.
    rest_operation get_managed_endpoint_session_credentials, "GetManagedEndpointSessionCredentials", ::AWS::EMRContainers::GetManagedEndpointSessionCredentialsRequest, ::AWS::EMRContainers::GetManagedEndpointSessionCredentialsResponse, "POST", "/virtualclusters/{virtualClusterIdentifier}/endpoints/{endpointIdentifier}/credentials", path_shape: "GetManagedEndpointSessionCredentialsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, RequestThrottledException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Lists job runs based on a set of parameters. A job run is a unit of
    # work, such as a Spark jar, PySpark script, or SparkSQL query, that you
    # submit to Amazon EMR on EKS.
    rest_operation list_job_runs, "ListJobRuns", ::AWS::EMRContainers::ListJobRunsRequest, ::AWS::EMRContainers::ListJobRunsResponse, "GET", "/virtualclusters/{virtualClusterId}/jobruns", path_shape: "ListJobRunsRequest",
      errors: [InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists job templates based on a set of parameters. Job template stores
    # values of StartJobRun API request in a template and can be used to
    # start a job run. Job template allows two use cases: avoid repeating
    # recurring StartJobRun API request values, enforcing certain values in
    # StartJobRun API request.
    rest_operation list_job_templates, "ListJobTemplates", ::AWS::EMRContainers::ListJobTemplatesRequest, ::AWS::EMRContainers::ListJobTemplatesResponse, "GET", "/jobtemplates",
      errors: [InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists managed endpoints based on a set of parameters. A managed
    # endpoint is a gateway that connects Amazon EMR Studio to Amazon EMR on
    # EKS so that Amazon EMR Studio can communicate with your virtual
    # cluster.
    rest_operation list_managed_endpoints, "ListManagedEndpoints", ::AWS::EMRContainers::ListManagedEndpointsRequest, ::AWS::EMRContainers::ListManagedEndpointsResponse, "GET", "/virtualclusters/{virtualClusterId}/endpoints", path_shape: "ListManagedEndpointsRequest",
      errors: [InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists security configurations based on a set of parameters. Security
    # configurations in Amazon EMR on EKS are templates for different
    # security setups. You can use security configurations to configure the
    # Lake Formation integration setup. You can also create a security
    # configuration to re-use a security setup each time you create a
    # virtual cluster.
    rest_operation list_security_configurations, "ListSecurityConfigurations", ::AWS::EMRContainers::ListSecurityConfigurationsRequest, ::AWS::EMRContainers::ListSecurityConfigurationsResponse, "GET", "/securityconfigurations",
      errors: [InternalServerException, ValidationException]

    # Lists the tags assigned to the resources.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::EMRContainers::ListTagsForResourceRequest, ::AWS::EMRContainers::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists information about the specified virtual cluster. Virtual cluster
    # is a managed entity on Amazon EMR on EKS. You can create, update,
    # describe, list and delete virtual clusters. They do not consume any
    # additional resource in your system. A single virtual cluster maps to a
    # single Kubernetes namespace. Given this relationship, you can model
    # virtual clusters the same way you model Kubernetes namespaces to meet
    # your requirements.
    rest_operation list_virtual_clusters, "ListVirtualClusters", ::AWS::EMRContainers::ListVirtualClustersRequest, ::AWS::EMRContainers::ListVirtualClustersResponse, "GET", "/virtualclusters",
      errors: [InternalServerException, ValidationException]

    # Starts a job run. A job run is a unit of work, such as a Spark jar,
    # PySpark script, or SparkSQL query, that you submit to Amazon EMR on
    # EKS.
    rest_operation start_job_run, "StartJobRun", ::AWS::EMRContainers::StartJobRunRequest, ::AWS::EMRContainers::StartJobRunResponse, "POST", "/virtualclusters/{virtualClusterId}/jobruns", path_shape: "StartJobRunRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Assigns tags to resources. A tag is a label that you assign to an
    # Amazon Web Services resource. Each tag consists of a key and an
    # optional value, both of which you define. Tags enable you to
    # categorize your Amazon Web Services resources by attributes such as
    # purpose, owner, or environment. When you have many resources of the
    # same type, you can quickly identify a specific resource based on the
    # tags you've assigned to it. For example, you can define a set of tags
    # for your Amazon EMR on EKS clusters to help you track each cluster's
    # owner and stack level. We recommend that you devise a consistent set
    # of tag keys for each resource type. You can then search and filter the
    # resources based on the tags that you add.
    rest_operation tag_resource, "TagResource", ::AWS::EMRContainers::TagResourceRequest, ::AWS::EMRContainers::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes tags from resources.
    rest_operation untag_resource, "UntagResource", ::AWS::EMRContainers::UntagResourceRequest, ::AWS::EMRContainers::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates a virtual cluster. Virtual cluster is a managed entity on
    # Amazon EMR on EKS. You can create, update, describe, list and delete
    # virtual clusters. They do not consume any additional resource in your
    # system. A single virtual cluster maps to a single Kubernetes
    # namespace. Given this relationship, you can model virtual clusters the
    # same way you model Kubernetes namespaces to meet your requirements.
    rest_operation update_virtual_cluster, "UpdateVirtualCluster", ::AWS::EMRContainers::UpdateVirtualClusterRequest, ::AWS::EMRContainers::UpdateVirtualClusterResponse, "PATCH", "/virtualclusters/{id}", path_shape: "UpdateVirtualClusterRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    def list_job_runs_pages(input : ListJobRunsRequest) : ::Iterator(ListJobRunsResponse)
      Paginators::ListJobRuns.new(self, input)
    end

    define_kwargs_overload(:list_job_runs_pages, ListJobRunsRequest, ::Iterator(ListJobRunsResponse))

    def list_job_runs_each_item(input : ListJobRunsRequest) : ::Iterator(JobRun)
      list_job_runs_pages(input).flat_map do |page|
        page.job_runs || ::Array(JobRun?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_job_runs_each_item, ListJobRunsRequest, ::Iterator(JobRun))

    def list_job_templates_pages(input : ListJobTemplatesRequest) : ::Iterator(ListJobTemplatesResponse)
      Paginators::ListJobTemplates.new(self, input)
    end

    define_kwargs_overload(:list_job_templates_pages, ListJobTemplatesRequest, ::Iterator(ListJobTemplatesResponse))

    def list_job_templates_each_item(input : ListJobTemplatesRequest) : ::Iterator(JobTemplate)
      list_job_templates_pages(input).flat_map do |page|
        page.templates || ::Array(JobTemplate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_job_templates_each_item, ListJobTemplatesRequest, ::Iterator(JobTemplate))

    def list_managed_endpoints_pages(input : ListManagedEndpointsRequest) : ::Iterator(ListManagedEndpointsResponse)
      Paginators::ListManagedEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_managed_endpoints_pages, ListManagedEndpointsRequest, ::Iterator(ListManagedEndpointsResponse))

    def list_managed_endpoints_each_item(input : ListManagedEndpointsRequest) : ::Iterator(Endpoint)
      list_managed_endpoints_pages(input).flat_map do |page|
        page.endpoints || ::Array(Endpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_endpoints_each_item, ListManagedEndpointsRequest, ::Iterator(Endpoint))

    def list_security_configurations_pages(input : ListSecurityConfigurationsRequest) : ::Iterator(ListSecurityConfigurationsResponse)
      Paginators::ListSecurityConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_security_configurations_pages, ListSecurityConfigurationsRequest, ::Iterator(ListSecurityConfigurationsResponse))

    def list_security_configurations_each_item(input : ListSecurityConfigurationsRequest) : ::Iterator(SecurityConfiguration)
      list_security_configurations_pages(input).flat_map do |page|
        page.security_configurations || ::Array(SecurityConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_configurations_each_item, ListSecurityConfigurationsRequest, ::Iterator(SecurityConfiguration))

    def list_virtual_clusters_pages(input : ListVirtualClustersRequest) : ::Iterator(ListVirtualClustersResponse)
      Paginators::ListVirtualClusters.new(self, input)
    end

    define_kwargs_overload(:list_virtual_clusters_pages, ListVirtualClustersRequest, ::Iterator(ListVirtualClustersResponse))

    def list_virtual_clusters_each_item(input : ListVirtualClustersRequest) : ::Iterator(VirtualCluster)
      list_virtual_clusters_pages(input).flat_map do |page|
        page.virtual_clusters || ::Array(VirtualCluster?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_virtual_clusters_each_item, ListVirtualClustersRequest, ::Iterator(VirtualCluster))
    OPERATIONS = {
      {name: :cancel_job_run, input: CancelJobRunRequest, output: CancelJobRunResponse, kind: :request},
      {name: :create_job_template, input: CreateJobTemplateRequest, output: CreateJobTemplateResponse, kind: :request},
      {name: :create_managed_endpoint, input: CreateManagedEndpointRequest, output: CreateManagedEndpointResponse, kind: :request},
      {name: :create_security_configuration, input: CreateSecurityConfigurationRequest, output: CreateSecurityConfigurationResponse, kind: :request},
      {name: :create_virtual_cluster, input: CreateVirtualClusterRequest, output: CreateVirtualClusterResponse, kind: :request},
      {name: :delete_job_template, input: DeleteJobTemplateRequest, output: DeleteJobTemplateResponse, kind: :request},
      {name: :delete_managed_endpoint, input: DeleteManagedEndpointRequest, output: DeleteManagedEndpointResponse, kind: :request},
      {name: :delete_security_configuration, input: DeleteSecurityConfigurationRequest, output: DeleteSecurityConfigurationResponse, kind: :request},
      {name: :delete_virtual_cluster, input: DeleteVirtualClusterRequest, output: DeleteVirtualClusterResponse, kind: :request},
      {name: :describe_job_run, input: DescribeJobRunRequest, output: DescribeJobRunResponse, kind: :request},
      {name: :describe_job_template, input: DescribeJobTemplateRequest, output: DescribeJobTemplateResponse, kind: :request},
      {name: :describe_managed_endpoint, input: DescribeManagedEndpointRequest, output: DescribeManagedEndpointResponse, kind: :request},
      {name: :describe_security_configuration, input: DescribeSecurityConfigurationRequest, output: DescribeSecurityConfigurationResponse, kind: :request},
      {name: :describe_virtual_cluster, input: DescribeVirtualClusterRequest, output: DescribeVirtualClusterResponse, kind: :request},
      {name: :get_managed_endpoint_session_credentials, input: GetManagedEndpointSessionCredentialsRequest, output: GetManagedEndpointSessionCredentialsResponse, kind: :request},
      {name: :list_job_runs, input: ListJobRunsRequest, output: ListJobRunsResponse, kind: :request},
      {name: :list_job_templates, input: ListJobTemplatesRequest, output: ListJobTemplatesResponse, kind: :request},
      {name: :list_managed_endpoints, input: ListManagedEndpointsRequest, output: ListManagedEndpointsResponse, kind: :request},
      {name: :list_security_configurations, input: ListSecurityConfigurationsRequest, output: ListSecurityConfigurationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_virtual_clusters, input: ListVirtualClustersRequest, output: ListVirtualClustersResponse, kind: :request},
      {name: :start_job_run, input: StartJobRunRequest, output: StartJobRunResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_virtual_cluster, input: UpdateVirtualClusterRequest, output: UpdateVirtualClusterResponse, kind: :request},
    }
  end
end
