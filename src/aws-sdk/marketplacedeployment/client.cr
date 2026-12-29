require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MarketplaceDeployment
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("deployment-marketplace", config, signing_name: "aws-marketplace", sdk_id: "Marketplace Deployment")
    end

    private RETRYABLE_ERRORS_GETDEPLOYMENTCONFIGURATIONJOB    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDEPLOYMENTCONFIGURATIONJOB   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDEPLOYMENTCONFIGURATIONJOBS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDEPLOYMENTCONFIGURATIONJOBS = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTDEPLOYMENTCONFIGURATIONJOB  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTDEPLOYMENTCONFIGURATIONJOB = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDEPLOYMENTCONFIGURATION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDEPLOYMENTCONFIGURATION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTDEPLOYMENTPARAMETER           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTDEPLOYMENTPARAMETER          = ::Set(::String){"ThrottlingException"}
    # Returns the details of a deployment configuration job. Only the seller
    # that started the job can call this operation.
    #
    # If the job doesn't belong to the product and delivery option in the
    # request path, the operation returns a `ResourceNotFoundException`.
    rest_operation get_deployment_configuration_job, "GetDeploymentConfigurationJob", ::AWS::MarketplaceDeployment::GetDeploymentConfigurationJobRequest, ::AWS::MarketplaceDeployment::GetDeploymentConfigurationJobResponse, "GET", "/catalogs/{catalog}/products/{productId}/delivery-options/{deliveryOptionType}/deployment-configuration/jobs/{jobId}", path_shape: "GetDeploymentConfigurationJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDEPLOYMENTCONFIGURATIONJOB, throttling_error_codes: THROTTLING_ERRORS_GETDEPLOYMENTCONFIGURATIONJOB}

    # Lists the deployment configuration jobs that you started for a product
    # and delivery option, ordered from newest to oldest. Results are
    # paginated. Use the `nextToken` parameter to retrieve additional
    # results.
    #
    # If you haven't started any jobs for the product and delivery option,
    # the operation returns an empty `jobs` list.
    rest_operation list_deployment_configuration_jobs, "ListDeploymentConfigurationJobs", ::AWS::MarketplaceDeployment::ListDeploymentConfigurationJobsRequest, ::AWS::MarketplaceDeployment::ListDeploymentConfigurationJobsResponse, "GET", "/catalogs/{catalog}/products/{productId}/delivery-options/{deliveryOptionType}/deployment-configuration/jobs", path_shape: "ListDeploymentConfigurationJobsRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDEPLOYMENTCONFIGURATIONJOBS, throttling_error_codes: THROTTLING_ERRORS_LISTDEPLOYMENTCONFIGURATIONJOBS}

    # Lists all tags that have been added to a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MarketplaceDeployment::ListTagsForResourceRequest, ::AWS::MarketplaceDeployment::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Starts a job that publishes a deployment configuration for a product
    # and delivery option. The job runs asynchronously. Use
    # `GetDeploymentConfigurationJob` to track its status. When the job
    # reaches the `SUCCEEDED` status, its configuration becomes the active
    # deployment configuration for the product and delivery option.
    #
    # The populated member of `configuration` must match the
    # `deliveryOptionType` in the request path.
    rest_operation start_deployment_configuration_job, "StartDeploymentConfigurationJob", ::AWS::MarketplaceDeployment::StartDeploymentConfigurationJobRequest, ::AWS::MarketplaceDeployment::StartDeploymentConfigurationJobResponse, "POST", "/catalogs/{catalog}/products/{productId}/delivery-options/{deliveryOptionType}/deployment-configuration/jobs", path_shape: "StartDeploymentConfigurationJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTDEPLOYMENTCONFIGURATIONJOB, throttling_error_codes: THROTTLING_ERRORS_STARTDEPLOYMENTCONFIGURATIONJOB},
      idempotency_token: true

    # Tags a resource.
    rest_operation tag_resource, "TagResource", ::AWS::MarketplaceDeployment::TagResourceRequest, ::AWS::MarketplaceDeployment::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes a tag or list of tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::MarketplaceDeployment::UntagResourceRequest, ::AWS::MarketplaceDeployment::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Returns the active deployment configuration for a product and delivery
    # option. The active deployment configuration is the configuration from
    # the most recent successful deployment configuration job. The seller
    # that owns the product and buyers entitled to the product can call this
    # operation.
    #
    # If the product and delivery option have no active deployment
    # configuration, the operation returns a `ResourceNotFoundException`.
    rest_operation get_deployment_configuration, "GetDeploymentConfiguration", ::AWS::MarketplaceDeployment::GetDeploymentConfigurationRequest, ::AWS::MarketplaceDeployment::GetDeploymentConfigurationResponse, "GET", "/catalogs/{catalog}/products/{productId}/delivery-options/{deliveryOptionType}/deployment-configuration", path_shape: "GetDeploymentConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDEPLOYMENTCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETDEPLOYMENTCONFIGURATION}

    # Creates or updates a deployment parameter and is targeted by `catalog`
    # and `agreementId`.
    rest_operation put_deployment_parameter, "PutDeploymentParameter", ::AWS::MarketplaceDeployment::PutDeploymentParameterRequest, ::AWS::MarketplaceDeployment::PutDeploymentParameterResponse, "POST", "/catalogs/{catalog}/products/{productId}/deployment-parameters", path_shape: "PutDeploymentParameterRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTDEPLOYMENTPARAMETER, throttling_error_codes: THROTTLING_ERRORS_PUTDEPLOYMENTPARAMETER},
      idempotency_token: true

    def list_deployment_configuration_jobs_pages(input : ListDeploymentConfigurationJobsRequest) : ::Iterator(ListDeploymentConfigurationJobsResponse)
      Paginators::ListDeploymentConfigurationJobs.new(self, input)
    end

    define_kwargs_overload(:list_deployment_configuration_jobs_pages, ListDeploymentConfigurationJobsRequest, ::Iterator(ListDeploymentConfigurationJobsResponse))

    def list_deployment_configuration_jobs_each_item(input : ListDeploymentConfigurationJobsRequest) : ::Iterator(DeploymentConfigurationJobSummary)
      list_deployment_configuration_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(DeploymentConfigurationJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployment_configuration_jobs_each_item, ListDeploymentConfigurationJobsRequest, ::Iterator(DeploymentConfigurationJobSummary))
    OPERATIONS = {
      {name: :get_deployment_configuration_job, input: GetDeploymentConfigurationJobRequest, output: GetDeploymentConfigurationJobResponse, kind: :request},
      {name: :list_deployment_configuration_jobs, input: ListDeploymentConfigurationJobsRequest, output: ListDeploymentConfigurationJobsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_deployment_configuration_job, input: StartDeploymentConfigurationJobRequest, output: StartDeploymentConfigurationJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :get_deployment_configuration, input: GetDeploymentConfigurationRequest, output: GetDeploymentConfigurationResponse, kind: :request},
      {name: :put_deployment_parameter, input: PutDeploymentParameterRequest, output: PutDeploymentParameterResponse, kind: :request},
    }
  end
end
