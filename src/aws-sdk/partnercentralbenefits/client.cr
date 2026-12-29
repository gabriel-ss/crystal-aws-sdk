require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::PartnerCentralBenefits
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("PartnerCentralBenefitsService", "partnercentral-benefits", "1.0", config, sdk_id: "PartnerCentral Benefits")
    end

    private RETRYABLE_ERRORS_TAGRESOURCE   = ::Set(::String){"ServiceQuotaExceededException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE = ::Set(::String){"ServiceQuotaExceededException"}
    # Modifies an existing benefit application by applying amendments to
    # specific fields while maintaining revision control.
    json_operation amend_benefit_application, "AmendBenefitApplication", ::AWS::PartnerCentralBenefits::AmendBenefitApplicationRequest, ::AWS::PartnerCentralBenefits::AmendBenefitApplicationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Links an AWS resource to an existing benefit application for tracking
    # and management purposes.
    json_operation associate_benefit_application_resource, "AssociateBenefitApplicationResource", ::AWS::PartnerCentralBenefits::AssociateBenefitApplicationResourceRequest, ::AWS::PartnerCentralBenefits::AssociateBenefitApplicationResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Cancels a benefit application that is currently in progress,
    # preventing further processing.
    json_operation cancel_benefit_application, "CancelBenefitApplication", ::AWS::PartnerCentralBenefits::CancelBenefitApplicationRequest, ::AWS::PartnerCentralBenefits::CancelBenefitApplicationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new benefit application for a partner to request access to
    # AWS benefits and programs.
    json_operation create_benefit_application, "CreateBenefitApplication", ::AWS::PartnerCentralBenefits::CreateBenefitApplicationRequest, ::AWS::PartnerCentralBenefits::CreateBenefitApplicationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes the association between an AWS resource and a benefit
    # application.
    json_operation disassociate_benefit_application_resource, "DisassociateBenefitApplicationResource", ::AWS::PartnerCentralBenefits::DisassociateBenefitApplicationResourceRequest, ::AWS::PartnerCentralBenefits::DisassociateBenefitApplicationResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves detailed information about a specific benefit available in
    # the partner catalog.
    json_operation get_benefit, "GetBenefit", ::AWS::PartnerCentralBenefits::GetBenefitRequest, ::AWS::PartnerCentralBenefits::GetBenefitResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves detailed information about a specific benefit allocation
    # that has been granted to a partner.
    json_operation get_benefit_allocation, "GetBenefitAllocation", ::AWS::PartnerCentralBenefits::GetBenefitAllocationRequest, ::AWS::PartnerCentralBenefits::GetBenefitAllocationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves detailed information about a specific benefit application.
    json_operation get_benefit_application, "GetBenefitApplication", ::AWS::PartnerCentralBenefits::GetBenefitApplicationRequest, ::AWS::PartnerCentralBenefits::GetBenefitApplicationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a paginated list of benefit allocations based on specified
    # filter criteria.
    json_operation list_benefit_allocations, "ListBenefitAllocations", ::AWS::PartnerCentralBenefits::ListBenefitAllocationsRequest, ::AWS::PartnerCentralBenefits::ListBenefitAllocationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a paginated list of benefit applications based on specified
    # filter criteria.
    json_operation list_benefit_applications, "ListBenefitApplications", ::AWS::PartnerCentralBenefits::ListBenefitApplicationsRequest, ::AWS::PartnerCentralBenefits::ListBenefitApplicationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a paginated list of available benefits based on specified
    # filter criteria.
    json_operation list_benefits, "ListBenefits", ::AWS::PartnerCentralBenefits::ListBenefitsRequest, ::AWS::PartnerCentralBenefits::ListBenefitsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves all tags associated with a specific resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::PartnerCentralBenefits::ListTagsForResourceRequest, ::AWS::PartnerCentralBenefits::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Recalls a submitted benefit application, returning it to draft status
    # for further modifications.
    json_operation recall_benefit_application, "RecallBenefitApplication", ::AWS::PartnerCentralBenefits::RecallBenefitApplicationRequest, ::AWS::PartnerCentralBenefits::RecallBenefitApplicationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Submits a benefit application for review and processing by AWS.
    json_operation submit_benefit_application, "SubmitBenefitApplication", ::AWS::PartnerCentralBenefits::SubmitBenefitApplicationRequest, ::AWS::PartnerCentralBenefits::SubmitBenefitApplicationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds or updates tags for a specified resource.
    json_operation tag_resource, "TagResource", ::AWS::PartnerCentralBenefits::TagResourceRequest, ::AWS::PartnerCentralBenefits::TagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes specified tags from a resource.
    json_operation untag_resource, "UntagResource", ::AWS::PartnerCentralBenefits::UntagResourceRequest, ::AWS::PartnerCentralBenefits::UntagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Updates an existing benefit application with new information while
    # maintaining revision control.
    json_operation update_benefit_application, "UpdateBenefitApplication", ::AWS::PartnerCentralBenefits::UpdateBenefitApplicationRequest, ::AWS::PartnerCentralBenefits::UpdateBenefitApplicationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_benefit_allocations_pages(input : ListBenefitAllocationsRequest) : ::Iterator(ListBenefitAllocationsResponse)
      Paginators::ListBenefitAllocations.new(self, input)
    end

    define_kwargs_overload(:list_benefit_allocations_pages, ListBenefitAllocationsRequest, ::Iterator(ListBenefitAllocationsResponse))

    def list_benefit_allocations_each_item(input : ListBenefitAllocationsRequest) : ::Iterator(BenefitAllocationSummary)
      list_benefit_allocations_pages(input).flat_map do |page|
        page.benefit_allocation_summaries || ::Array(BenefitAllocationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_benefit_allocations_each_item, ListBenefitAllocationsRequest, ::Iterator(BenefitAllocationSummary))

    def list_benefit_applications_pages(input : ListBenefitApplicationsRequest) : ::Iterator(ListBenefitApplicationsResponse)
      Paginators::ListBenefitApplications.new(self, input)
    end

    define_kwargs_overload(:list_benefit_applications_pages, ListBenefitApplicationsRequest, ::Iterator(ListBenefitApplicationsResponse))

    def list_benefit_applications_each_item(input : ListBenefitApplicationsRequest) : ::Iterator(BenefitApplicationSummary)
      list_benefit_applications_pages(input).flat_map do |page|
        page.benefit_application_summaries || ::Array(BenefitApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_benefit_applications_each_item, ListBenefitApplicationsRequest, ::Iterator(BenefitApplicationSummary))

    def list_benefits_pages(input : ListBenefitsRequest) : ::Iterator(ListBenefitsResponse)
      Paginators::ListBenefits.new(self, input)
    end

    define_kwargs_overload(:list_benefits_pages, ListBenefitsRequest, ::Iterator(ListBenefitsResponse))

    def list_benefits_each_item(input : ListBenefitsRequest) : ::Iterator(BenefitSummary)
      list_benefits_pages(input).flat_map do |page|
        page.benefit_summaries || ::Array(BenefitSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_benefits_each_item, ListBenefitsRequest, ::Iterator(BenefitSummary))
    OPERATIONS = {
      {name: :amend_benefit_application, input: AmendBenefitApplicationRequest, output: AmendBenefitApplicationResponse, kind: :request},
      {name: :associate_benefit_application_resource, input: AssociateBenefitApplicationResourceRequest, output: AssociateBenefitApplicationResourceResponse, kind: :request},
      {name: :cancel_benefit_application, input: CancelBenefitApplicationRequest, output: CancelBenefitApplicationResponse, kind: :request},
      {name: :create_benefit_application, input: CreateBenefitApplicationRequest, output: CreateBenefitApplicationResponse, kind: :request},
      {name: :disassociate_benefit_application_resource, input: DisassociateBenefitApplicationResourceRequest, output: DisassociateBenefitApplicationResourceResponse, kind: :request},
      {name: :get_benefit, input: GetBenefitRequest, output: GetBenefitResponse, kind: :request},
      {name: :get_benefit_allocation, input: GetBenefitAllocationRequest, output: GetBenefitAllocationResponse, kind: :request},
      {name: :get_benefit_application, input: GetBenefitApplicationRequest, output: GetBenefitApplicationResponse, kind: :request},
      {name: :list_benefit_allocations, input: ListBenefitAllocationsRequest, output: ListBenefitAllocationsResponse, kind: :request},
      {name: :list_benefit_applications, input: ListBenefitApplicationsRequest, output: ListBenefitApplicationsResponse, kind: :request},
      {name: :list_benefits, input: ListBenefitsRequest, output: ListBenefitsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :recall_benefit_application, input: RecallBenefitApplicationRequest, output: RecallBenefitApplicationResponse, kind: :request},
      {name: :submit_benefit_application, input: SubmitBenefitApplicationRequest, output: SubmitBenefitApplicationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_benefit_application, input: UpdateBenefitApplicationRequest, output: UpdateBenefitApplicationResponse, kind: :request},
    }
  end
end
