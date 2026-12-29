require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::TrustedAdvisor
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "trustedadvisor", sdk_id: "TrustedAdvisor")
    end

    private RETRYABLE_ERRORS_BATCHUPDATERECOMMENDATIONRESOURCEEXCLUSION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHUPDATERECOMMENDATIONRESOURCEEXCLUSION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETORGANIZATIONRECOMMENDATION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETORGANIZATIONRECOMMENDATION              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRECOMMENDATION                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRECOMMENDATION                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCHECKS                                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCHECKS                                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTORGANIZATIONRECOMMENDATIONACCOUNTS      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTORGANIZATIONRECOMMENDATIONACCOUNTS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTORGANIZATIONRECOMMENDATIONRESOURCES     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTORGANIZATIONRECOMMENDATIONRESOURCES    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTORGANIZATIONRECOMMENDATIONS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTORGANIZATIONRECOMMENDATIONS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRECOMMENDATIONRESOURCES                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRECOMMENDATIONRESOURCES                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRECOMMENDATIONS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRECOMMENDATIONS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRECOMMENDATIONSFORRESOURCE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRECOMMENDATIONSFORRESOURCE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEORGANIZATIONRECOMMENDATIONLIFECYCLE   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEORGANIZATIONRECOMMENDATIONLIFECYCLE  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERECOMMENDATIONLIFECYCLE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATERECOMMENDATIONLIFECYCLE              = ::Set(::String){"ThrottlingException"}
    # Update one or more exclusion statuses for a list of recommendation
    # resources. This API supports up to 25 unique recommendation resource
    # ARNs per request. This API currently doesn't support prioritized
    # recommendation resources. This API updates global recommendations,
    # eliminating the need to call the API in each AWS Region. After
    # submitting an exclusion update, note that it might take a few minutes
    # for the changes to be reflected in the system.
    rest_operation batch_update_recommendation_resource_exclusion, "BatchUpdateRecommendationResourceExclusion", ::AWS::TrustedAdvisor::BatchUpdateRecommendationResourceExclusionRequest, ::AWS::TrustedAdvisor::BatchUpdateRecommendationResourceExclusionResponse, "PUT", "/v1/batch-update-recommendation-resource-exclusion",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHUPDATERECOMMENDATIONRESOURCEEXCLUSION, throttling_error_codes: THROTTLING_ERRORS_BATCHUPDATERECOMMENDATIONRESOURCEEXCLUSION}

    # Get a specific recommendation within an AWS Organizations
    # organization. This API supports only prioritized recommendations and
    # provides global priority recommendations, eliminating the need to call
    # the API in each AWS Region.
    rest_operation get_organization_recommendation, "GetOrganizationRecommendation", ::AWS::TrustedAdvisor::GetOrganizationRecommendationRequest, ::AWS::TrustedAdvisor::GetOrganizationRecommendationResponse, "GET", "/v1/organization-recommendations/{organizationRecommendationIdentifier}", path_shape: "GetOrganizationRecommendationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETORGANIZATIONRECOMMENDATION, throttling_error_codes: THROTTLING_ERRORS_GETORGANIZATIONRECOMMENDATION}

    # Get a specific Recommendation. This API provides global
    # recommendations, eliminating the need to call the API in each AWS
    # Region.
    rest_operation get_recommendation, "GetRecommendation", ::AWS::TrustedAdvisor::GetRecommendationRequest, ::AWS::TrustedAdvisor::GetRecommendationResponse, "GET", "/v1/recommendations/{recommendationIdentifier}", path_shape: "GetRecommendationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETRECOMMENDATION, throttling_error_codes: THROTTLING_ERRORS_GETRECOMMENDATION}

    # List a filterable set of Checks. This API provides global
    # recommendations, eliminating the need to call the API in each AWS
    # Region.
    rest_operation list_checks, "ListChecks", ::AWS::TrustedAdvisor::ListChecksRequest, ::AWS::TrustedAdvisor::ListChecksResponse, "GET", "/v1/checks",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCHECKS, throttling_error_codes: THROTTLING_ERRORS_LISTCHECKS}

    # Lists the accounts that own the resources for an organization
    # aggregate recommendation. This API only supports prioritized
    # recommendations and provides global priority recommendations,
    # eliminating the need to call the API in each AWS Region.
    rest_operation list_organization_recommendation_accounts, "ListOrganizationRecommendationAccounts", ::AWS::TrustedAdvisor::ListOrganizationRecommendationAccountsRequest, ::AWS::TrustedAdvisor::ListOrganizationRecommendationAccountsResponse, "GET", "/v1/organization-recommendations/{organizationRecommendationIdentifier}/accounts", path_shape: "ListOrganizationRecommendationAccountsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTORGANIZATIONRECOMMENDATIONACCOUNTS, throttling_error_codes: THROTTLING_ERRORS_LISTORGANIZATIONRECOMMENDATIONACCOUNTS}

    # List Resources of a Recommendation within an Organization. This API
    # only supports prioritized recommendations and provides global priority
    # recommendations, eliminating the need to call the API in each AWS
    # Region.
    rest_operation list_organization_recommendation_resources, "ListOrganizationRecommendationResources", ::AWS::TrustedAdvisor::ListOrganizationRecommendationResourcesRequest, ::AWS::TrustedAdvisor::ListOrganizationRecommendationResourcesResponse, "GET", "/v1/organization-recommendations/{organizationRecommendationIdentifier}/resources", path_shape: "ListOrganizationRecommendationResourcesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTORGANIZATIONRECOMMENDATIONRESOURCES, throttling_error_codes: THROTTLING_ERRORS_LISTORGANIZATIONRECOMMENDATIONRESOURCES}

    # List a filterable set of Recommendations within an Organization. This
    # API only supports prioritized recommendations and provides global
    # priority recommendations, eliminating the need to call the API in each
    # AWS Region.
    rest_operation list_organization_recommendations, "ListOrganizationRecommendations", ::AWS::TrustedAdvisor::ListOrganizationRecommendationsRequest, ::AWS::TrustedAdvisor::ListOrganizationRecommendationsResponse, "GET", "/v1/organization-recommendations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTORGANIZATIONRECOMMENDATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTORGANIZATIONRECOMMENDATIONS}

    # List Resources of a Recommendation. This API provides global
    # recommendations, eliminating the need to call the API in each AWS
    # Region.
    rest_operation list_recommendation_resources, "ListRecommendationResources", ::AWS::TrustedAdvisor::ListRecommendationResourcesRequest, ::AWS::TrustedAdvisor::ListRecommendationResourcesResponse, "GET", "/v1/recommendations/{recommendationIdentifier}/resources", path_shape: "ListRecommendationResourcesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRECOMMENDATIONRESOURCES, throttling_error_codes: THROTTLING_ERRORS_LISTRECOMMENDATIONRESOURCES}

    # List a filterable set of Recommendations. This API provides global
    # recommendations, eliminating the need to call the API in each AWS
    # Region.
    rest_operation list_recommendations, "ListRecommendations", ::AWS::TrustedAdvisor::ListRecommendationsRequest, ::AWS::TrustedAdvisor::ListRecommendationsResponse, "GET", "/v1/recommendations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRECOMMENDATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTRECOMMENDATIONS}

    # List all Trusted Advisor recommendations for a given AWS resource ARN.
    rest_operation list_recommendations_for_resource, "ListRecommendationsForResource", ::AWS::TrustedAdvisor::ListRecommendationsForResourceRequest, ::AWS::TrustedAdvisor::ListRecommendationsForResourceResponse, "GET", "/v1/recommendations-for-resource/{awsResourceArn}", path_shape: "ListRecommendationsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRECOMMENDATIONSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTRECOMMENDATIONSFORRESOURCE}

    # Update the lifecycle of a Recommendation within an Organization. This
    # API only supports prioritized recommendations and updates global
    # priority recommendations, eliminating the need to call the API in each
    # AWS Region.
    rest_operation update_organization_recommendation_lifecycle, "UpdateOrganizationRecommendationLifecycle", ::AWS::TrustedAdvisor::UpdateOrganizationRecommendationLifecycleRequest, nil, "PUT", "/v1/organization-recommendations/{organizationRecommendationIdentifier}/lifecycle", return_type: Nil, path_shape: "UpdateOrganizationRecommendationLifecycleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEORGANIZATIONRECOMMENDATIONLIFECYCLE, throttling_error_codes: THROTTLING_ERRORS_UPDATEORGANIZATIONRECOMMENDATIONLIFECYCLE}

    # Update the lifecyle of a Recommendation. This API only supports
    # prioritized recommendations and updates global priority
    # recommendations, eliminating the need to call the API in each AWS
    # Region.
    rest_operation update_recommendation_lifecycle, "UpdateRecommendationLifecycle", ::AWS::TrustedAdvisor::UpdateRecommendationLifecycleRequest, nil, "PUT", "/v1/recommendations/{recommendationIdentifier}/lifecycle", return_type: Nil, path_shape: "UpdateRecommendationLifecycleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERECOMMENDATIONLIFECYCLE, throttling_error_codes: THROTTLING_ERRORS_UPDATERECOMMENDATIONLIFECYCLE}

    def list_checks_pages(input : ListChecksRequest) : ::Iterator(ListChecksResponse)
      Paginators::ListChecks.new(self, input)
    end

    define_kwargs_overload(:list_checks_pages, ListChecksRequest, ::Iterator(ListChecksResponse))

    def list_checks_each_item(input : ListChecksRequest) : ::Iterator(CheckSummary)
      list_checks_pages(input).flat_map do |page|
        page.check_summaries || ::Array(CheckSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_checks_each_item, ListChecksRequest, ::Iterator(CheckSummary))

    def list_organization_recommendation_accounts_pages(input : ListOrganizationRecommendationAccountsRequest) : ::Iterator(ListOrganizationRecommendationAccountsResponse)
      Paginators::ListOrganizationRecommendationAccounts.new(self, input)
    end

    define_kwargs_overload(:list_organization_recommendation_accounts_pages, ListOrganizationRecommendationAccountsRequest, ::Iterator(ListOrganizationRecommendationAccountsResponse))

    def list_organization_recommendation_accounts_each_item(input : ListOrganizationRecommendationAccountsRequest) : ::Iterator(AccountRecommendationLifecycleSummary)
      list_organization_recommendation_accounts_pages(input).flat_map do |page|
        page.account_recommendation_lifecycle_summaries || ::Array(AccountRecommendationLifecycleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_organization_recommendation_accounts_each_item, ListOrganizationRecommendationAccountsRequest, ::Iterator(AccountRecommendationLifecycleSummary))

    def list_organization_recommendation_resources_pages(input : ListOrganizationRecommendationResourcesRequest) : ::Iterator(ListOrganizationRecommendationResourcesResponse)
      Paginators::ListOrganizationRecommendationResources.new(self, input)
    end

    define_kwargs_overload(:list_organization_recommendation_resources_pages, ListOrganizationRecommendationResourcesRequest, ::Iterator(ListOrganizationRecommendationResourcesResponse))

    def list_organization_recommendation_resources_each_item(input : ListOrganizationRecommendationResourcesRequest) : ::Iterator(OrganizationRecommendationResourceSummary)
      list_organization_recommendation_resources_pages(input).flat_map do |page|
        page.organization_recommendation_resource_summaries || ::Array(OrganizationRecommendationResourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_organization_recommendation_resources_each_item, ListOrganizationRecommendationResourcesRequest, ::Iterator(OrganizationRecommendationResourceSummary))

    def list_organization_recommendations_pages(input : ListOrganizationRecommendationsRequest) : ::Iterator(ListOrganizationRecommendationsResponse)
      Paginators::ListOrganizationRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_organization_recommendations_pages, ListOrganizationRecommendationsRequest, ::Iterator(ListOrganizationRecommendationsResponse))

    def list_organization_recommendations_each_item(input : ListOrganizationRecommendationsRequest) : ::Iterator(OrganizationRecommendationSummary)
      list_organization_recommendations_pages(input).flat_map do |page|
        page.organization_recommendation_summaries || ::Array(OrganizationRecommendationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_organization_recommendations_each_item, ListOrganizationRecommendationsRequest, ::Iterator(OrganizationRecommendationSummary))

    def list_recommendation_resources_pages(input : ListRecommendationResourcesRequest) : ::Iterator(ListRecommendationResourcesResponse)
      Paginators::ListRecommendationResources.new(self, input)
    end

    define_kwargs_overload(:list_recommendation_resources_pages, ListRecommendationResourcesRequest, ::Iterator(ListRecommendationResourcesResponse))

    def list_recommendation_resources_each_item(input : ListRecommendationResourcesRequest) : ::Iterator(RecommendationResourceSummary)
      list_recommendation_resources_pages(input).flat_map do |page|
        page.recommendation_resource_summaries || ::Array(RecommendationResourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommendation_resources_each_item, ListRecommendationResourcesRequest, ::Iterator(RecommendationResourceSummary))

    def list_recommendations_pages(input : ListRecommendationsRequest) : ::Iterator(ListRecommendationsResponse)
      Paginators::ListRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_recommendations_pages, ListRecommendationsRequest, ::Iterator(ListRecommendationsResponse))

    def list_recommendations_each_item(input : ListRecommendationsRequest) : ::Iterator(RecommendationSummary)
      list_recommendations_pages(input).flat_map do |page|
        page.recommendation_summaries || ::Array(RecommendationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommendations_each_item, ListRecommendationsRequest, ::Iterator(RecommendationSummary))

    def list_recommendations_for_resource_pages(input : ListRecommendationsForResourceRequest) : ::Iterator(ListRecommendationsForResourceResponse)
      Paginators::ListRecommendationsForResource.new(self, input)
    end

    define_kwargs_overload(:list_recommendations_for_resource_pages, ListRecommendationsForResourceRequest, ::Iterator(ListRecommendationsForResourceResponse))

    def list_recommendations_for_resource_each_item(input : ListRecommendationsForResourceRequest) : ::Iterator(RecommendationForResourceSummary)
      list_recommendations_for_resource_pages(input).flat_map do |page|
        page.recommendation_for_resource_summaries || ::Array(RecommendationForResourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommendations_for_resource_each_item, ListRecommendationsForResourceRequest, ::Iterator(RecommendationForResourceSummary))
    OPERATIONS = {
      {name: :batch_update_recommendation_resource_exclusion, input: BatchUpdateRecommendationResourceExclusionRequest, output: BatchUpdateRecommendationResourceExclusionResponse, kind: :request},
      {name: :get_organization_recommendation, input: GetOrganizationRecommendationRequest, output: GetOrganizationRecommendationResponse, kind: :request},
      {name: :get_recommendation, input: GetRecommendationRequest, output: GetRecommendationResponse, kind: :request},
      {name: :list_checks, input: ListChecksRequest, output: ListChecksResponse, kind: :request},
      {name: :list_organization_recommendation_accounts, input: ListOrganizationRecommendationAccountsRequest, output: ListOrganizationRecommendationAccountsResponse, kind: :request},
      {name: :list_organization_recommendation_resources, input: ListOrganizationRecommendationResourcesRequest, output: ListOrganizationRecommendationResourcesResponse, kind: :request},
      {name: :list_organization_recommendations, input: ListOrganizationRecommendationsRequest, output: ListOrganizationRecommendationsResponse, kind: :request},
      {name: :list_recommendation_resources, input: ListRecommendationResourcesRequest, output: ListRecommendationResourcesResponse, kind: :request},
      {name: :list_recommendations, input: ListRecommendationsRequest, output: ListRecommendationsResponse, kind: :request},
      {name: :list_recommendations_for_resource, input: ListRecommendationsForResourceRequest, output: ListRecommendationsForResourceResponse, kind: :request},
      {name: :update_organization_recommendation_lifecycle, input: UpdateOrganizationRecommendationLifecycleRequest, output: Nil, kind: :request},
      {name: :update_recommendation_lifecycle, input: UpdateRecommendationLifecycleRequest, output: Nil, kind: :request},
    }
  end
end
