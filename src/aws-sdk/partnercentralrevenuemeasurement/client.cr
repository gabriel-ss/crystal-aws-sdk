require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::PartnerCentralRevenueMeasurement
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("PartnerCentralRevenueMeasurement", "partnercentral-prm", config, signing_name: "partnercentral", sdk_id: "PartnerCentral Revenue Measurement")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMARKETPLACEREVENUESHARE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETMARKETPLACEREVENUESHARE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMARKETPLACEREVENUESHARE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMARKETPLACEREVENUESHARES            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMARKETPLACEREVENUESHAREALLOCATION = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETMARKETPLACEREVENUESHAREALLOCATION    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMARKETPLACEREVENUESHAREALLOCATIONS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMARKETPLACEREVENUESHAREALLOCATION = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEREVENUEATTRIBUTION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETREVENUEATTRIBUTION                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEREVENUEATTRIBUTION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREVENUEATTRIBUTIONS                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETREVENUEATTRIBUTIONALLOCATION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETREVENUEATTRIBUTIONALLOCATIONSTASK    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREVENUEATTRIBUTIONALLOCATIONS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTREVENUEATTRIBUTIONALLOCATIONSTASK  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # Returns the tags associated with the specified resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::PartnerCentralRevenueMeasurement::ListTagsForResourceRequest, ::AWS::PartnerCentralRevenueMeasurement::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Adds or overwrites one or more tags for the specified resource.
    cbor_operation tag_resource, "TagResource", ::AWS::PartnerCentralRevenueMeasurement::TagResourceRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes one or more tags from the specified resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::PartnerCentralRevenueMeasurement::UntagResourceRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Creates a new marketplace revenue share resource in the specified
    # catalog.
    cbor_operation create_marketplace_revenue_share, "CreateMarketplaceRevenueShare", ::AWS::PartnerCentralRevenueMeasurement::CreateMarketplaceRevenueShareRequest, ::AWS::PartnerCentralRevenueMeasurement::CreateMarketplaceRevenueShareResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEMARKETPLACEREVENUESHARE},
      idempotency_token: true

    # Retrieves the details of a specific marketplace revenue share.
    cbor_operation get_marketplace_revenue_share, "GetMarketplaceRevenueShare", ::AWS::PartnerCentralRevenueMeasurement::GetMarketplaceRevenueShareRequest, ::AWS::PartnerCentralRevenueMeasurement::GetMarketplaceRevenueShareResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETMARKETPLACEREVENUESHARE}

    # Replaces the products of a marketplace revenue share. The request
    # carries the complete desired set of products and their typed account
    # lists; a product not listed is removed and its account lists cleared,
    # and an empty Products list closes the marketplace revenue share.
    # Closing is one-way.
    cbor_operation update_marketplace_revenue_share, "UpdateMarketplaceRevenueShare", ::AWS::PartnerCentralRevenueMeasurement::UpdateMarketplaceRevenueShareRequest, ::AWS::PartnerCentralRevenueMeasurement::UpdateMarketplaceRevenueShareResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMARKETPLACEREVENUESHARE},
      idempotency_token: true

    # Returns a paginated list of marketplace revenue shares with optional
    # filters.
    cbor_operation list_marketplace_revenue_shares, "ListMarketplaceRevenueShares", ::AWS::PartnerCentralRevenueMeasurement::ListMarketplaceRevenueSharesRequest, ::AWS::PartnerCentralRevenueMeasurement::ListMarketplaceRevenueSharesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMARKETPLACEREVENUESHARES}

    # Creates a new allocation under the specified marketplace revenue
    # share.
    cbor_operation create_marketplace_revenue_share_allocation, "CreateMarketplaceRevenueShareAllocation", ::AWS::PartnerCentralRevenueMeasurement::CreateMarketplaceRevenueShareAllocationRequest, ::AWS::PartnerCentralRevenueMeasurement::CreateMarketplaceRevenueShareAllocationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEMARKETPLACEREVENUESHAREALLOCATION},
      idempotency_token: true

    # Retrieves the details of a specific marketplace revenue share
    # allocation.
    cbor_operation get_marketplace_revenue_share_allocation, "GetMarketplaceRevenueShareAllocation", ::AWS::PartnerCentralRevenueMeasurement::GetMarketplaceRevenueShareAllocationRequest, ::AWS::PartnerCentralRevenueMeasurement::GetMarketplaceRevenueShareAllocationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMARKETPLACEREVENUESHAREALLOCATION}

    # Returns a paginated list of allocations under a marketplace revenue
    # share, with optional filtering by status and effective date range.
    # Supports historical reads at a specific share revision.
    cbor_operation list_marketplace_revenue_share_allocations, "ListMarketplaceRevenueShareAllocations", ::AWS::PartnerCentralRevenueMeasurement::ListMarketplaceRevenueShareAllocationsRequest, ::AWS::PartnerCentralRevenueMeasurement::ListMarketplaceRevenueShareAllocationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMARKETPLACEREVENUESHAREALLOCATIONS}

    # Updates an existing marketplace revenue share allocation. Supports
    # modifying the revenue share percentage and status only, with
    # time-based mutability rules.
    cbor_operation update_marketplace_revenue_share_allocation, "UpdateMarketplaceRevenueShareAllocation", ::AWS::PartnerCentralRevenueMeasurement::UpdateMarketplaceRevenueShareAllocationRequest, ::AWS::PartnerCentralRevenueMeasurement::UpdateMarketplaceRevenueShareAllocationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMARKETPLACEREVENUESHAREALLOCATION},
      idempotency_token: true

    # Creates a new revenue attribution record in the specified catalog.
    cbor_operation create_revenue_attribution, "CreateRevenueAttribution", ::AWS::PartnerCentralRevenueMeasurement::CreateRevenueAttributionRequest, ::AWS::PartnerCentralRevenueMeasurement::CreateRevenueAttributionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEREVENUEATTRIBUTION},
      idempotency_token: true

    # Retrieves the details of a specific revenue attribution.
    cbor_operation get_revenue_attribution, "GetRevenueAttribution", ::AWS::PartnerCentralRevenueMeasurement::GetRevenueAttributionRequest, ::AWS::PartnerCentralRevenueMeasurement::GetRevenueAttributionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETREVENUEATTRIBUTION}

    # Updates an existing revenue attribution record.
    cbor_operation update_revenue_attribution, "UpdateRevenueAttribution", ::AWS::PartnerCentralRevenueMeasurement::UpdateRevenueAttributionRequest, ::AWS::PartnerCentralRevenueMeasurement::UpdateRevenueAttributionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEREVENUEATTRIBUTION},
      idempotency_token: true

    # Returns a paginated list of revenue attributions with optional
    # filters.
    cbor_operation list_revenue_attributions, "ListRevenueAttributions", ::AWS::PartnerCentralRevenueMeasurement::ListRevenueAttributionsRequest, ::AWS::PartnerCentralRevenueMeasurement::ListRevenueAttributionsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREVENUEATTRIBUTIONS}

    # Retrieves a single allocation by its RevenueAttributionAllocationId.
    # Supports optional point-in-time version queries.
    cbor_operation get_revenue_attribution_allocation, "GetRevenueAttributionAllocation", ::AWS::PartnerCentralRevenueMeasurement::GetRevenueAttributionAllocationRequest, ::AWS::PartnerCentralRevenueMeasurement::GetRevenueAttributionAllocationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETREVENUEATTRIBUTIONALLOCATION}

    # Retrieves the current status of a previously submitted allocations
    # task. When COMPLETE, includes the latest revision. When FAILED,
    # includes error details.
    cbor_operation get_revenue_attribution_allocations_task, "GetRevenueAttributionAllocationsTask", ::AWS::PartnerCentralRevenueMeasurement::GetRevenueAttributionAllocationsTaskRequest, ::AWS::PartnerCentralRevenueMeasurement::GetRevenueAttributionAllocationsTaskResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETREVENUEATTRIBUTIONALLOCATIONSTASK}

    # Returns a paginated list of committed allocations with support for
    # filtering by entity, customer, status, or date range.
    cbor_operation list_revenue_attribution_allocations, "ListRevenueAttributionAllocations", ::AWS::PartnerCentralRevenueMeasurement::ListRevenueAttributionAllocationsRequest, ::AWS::PartnerCentralRevenueMeasurement::ListRevenueAttributionAllocationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTREVENUEATTRIBUTIONALLOCATIONS}

    # Submits a batch of up to 250 allocation changes (CREATE and/or UPDATE)
    # for asynchronous processing. Returns a TaskId for tracking.
    cbor_operation start_revenue_attribution_allocations_task, "StartRevenueAttributionAllocationsTask", ::AWS::PartnerCentralRevenueMeasurement::StartRevenueAttributionAllocationsTaskRequest, ::AWS::PartnerCentralRevenueMeasurement::StartRevenueAttributionAllocationsTaskResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTREVENUEATTRIBUTIONALLOCATIONSTASK},
      idempotency_token: true

    def list_marketplace_revenue_shares_pages(input : ListMarketplaceRevenueSharesRequest) : ::Iterator(ListMarketplaceRevenueSharesResponse)
      Paginators::ListMarketplaceRevenueShares.new(self, input)
    end

    define_kwargs_overload(:list_marketplace_revenue_shares_pages, ListMarketplaceRevenueSharesRequest, ::Iterator(ListMarketplaceRevenueSharesResponse))

    def list_marketplace_revenue_shares_each_item(input : ListMarketplaceRevenueSharesRequest) : ::Iterator(MarketplaceRevenueShareSummary)
      list_marketplace_revenue_shares_pages(input).flat_map do |page|
        page.marketplace_revenue_share_summaries || ::Array(MarketplaceRevenueShareSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_marketplace_revenue_shares_each_item, ListMarketplaceRevenueSharesRequest, ::Iterator(MarketplaceRevenueShareSummary))

    def list_marketplace_revenue_share_allocations_pages(input : ListMarketplaceRevenueShareAllocationsRequest) : ::Iterator(ListMarketplaceRevenueShareAllocationsResponse)
      Paginators::ListMarketplaceRevenueShareAllocations.new(self, input)
    end

    define_kwargs_overload(:list_marketplace_revenue_share_allocations_pages, ListMarketplaceRevenueShareAllocationsRequest, ::Iterator(ListMarketplaceRevenueShareAllocationsResponse))

    def list_marketplace_revenue_share_allocations_each_item(input : ListMarketplaceRevenueShareAllocationsRequest) : ::Iterator(MarketplaceRevenueShareAllocationSummary)
      list_marketplace_revenue_share_allocations_pages(input).flat_map do |page|
        page.marketplace_revenue_share_allocation_summaries || ::Array(MarketplaceRevenueShareAllocationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_marketplace_revenue_share_allocations_each_item, ListMarketplaceRevenueShareAllocationsRequest, ::Iterator(MarketplaceRevenueShareAllocationSummary))

    def list_revenue_attributions_pages(input : ListRevenueAttributionsRequest) : ::Iterator(ListRevenueAttributionsResponse)
      Paginators::ListRevenueAttributions.new(self, input)
    end

    define_kwargs_overload(:list_revenue_attributions_pages, ListRevenueAttributionsRequest, ::Iterator(ListRevenueAttributionsResponse))

    def list_revenue_attributions_each_item(input : ListRevenueAttributionsRequest) : ::Iterator(AttributionSummary)
      list_revenue_attributions_pages(input).flat_map do |page|
        page.revenue_attribution_summaries || ::Array(AttributionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_revenue_attributions_each_item, ListRevenueAttributionsRequest, ::Iterator(AttributionSummary))

    def list_revenue_attribution_allocations_pages(input : ListRevenueAttributionAllocationsRequest) : ::Iterator(ListRevenueAttributionAllocationsResponse)
      Paginators::ListRevenueAttributionAllocations.new(self, input)
    end

    define_kwargs_overload(:list_revenue_attribution_allocations_pages, ListRevenueAttributionAllocationsRequest, ::Iterator(ListRevenueAttributionAllocationsResponse))

    def list_revenue_attribution_allocations_each_item(input : ListRevenueAttributionAllocationsRequest) : ::Iterator(RevenueAttributionAllocationSummary)
      list_revenue_attribution_allocations_pages(input).flat_map do |page|
        page.revenue_attribution_allocation_summaries || ::Array(RevenueAttributionAllocationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_revenue_attribution_allocations_each_item, ListRevenueAttributionAllocationsRequest, ::Iterator(RevenueAttributionAllocationSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :create_marketplace_revenue_share, input: CreateMarketplaceRevenueShareRequest, output: CreateMarketplaceRevenueShareResponse, kind: :request},
      {name: :get_marketplace_revenue_share, input: GetMarketplaceRevenueShareRequest, output: GetMarketplaceRevenueShareResponse, kind: :request},
      {name: :update_marketplace_revenue_share, input: UpdateMarketplaceRevenueShareRequest, output: UpdateMarketplaceRevenueShareResponse, kind: :request},
      {name: :list_marketplace_revenue_shares, input: ListMarketplaceRevenueSharesRequest, output: ListMarketplaceRevenueSharesResponse, kind: :request},
      {name: :create_marketplace_revenue_share_allocation, input: CreateMarketplaceRevenueShareAllocationRequest, output: CreateMarketplaceRevenueShareAllocationResponse, kind: :request},
      {name: :get_marketplace_revenue_share_allocation, input: GetMarketplaceRevenueShareAllocationRequest, output: GetMarketplaceRevenueShareAllocationResponse, kind: :request},
      {name: :list_marketplace_revenue_share_allocations, input: ListMarketplaceRevenueShareAllocationsRequest, output: ListMarketplaceRevenueShareAllocationsResponse, kind: :request},
      {name: :update_marketplace_revenue_share_allocation, input: UpdateMarketplaceRevenueShareAllocationRequest, output: UpdateMarketplaceRevenueShareAllocationResponse, kind: :request},
      {name: :create_revenue_attribution, input: CreateRevenueAttributionRequest, output: CreateRevenueAttributionResponse, kind: :request},
      {name: :get_revenue_attribution, input: GetRevenueAttributionRequest, output: GetRevenueAttributionResponse, kind: :request},
      {name: :update_revenue_attribution, input: UpdateRevenueAttributionRequest, output: UpdateRevenueAttributionResponse, kind: :request},
      {name: :list_revenue_attributions, input: ListRevenueAttributionsRequest, output: ListRevenueAttributionsResponse, kind: :request},
      {name: :get_revenue_attribution_allocation, input: GetRevenueAttributionAllocationRequest, output: GetRevenueAttributionAllocationResponse, kind: :request},
      {name: :get_revenue_attribution_allocations_task, input: GetRevenueAttributionAllocationsTaskRequest, output: GetRevenueAttributionAllocationsTaskResponse, kind: :request},
      {name: :list_revenue_attribution_allocations, input: ListRevenueAttributionAllocationsRequest, output: ListRevenueAttributionAllocationsResponse, kind: :request},
      {name: :start_revenue_attribution_allocations_task, input: StartRevenueAttributionAllocationsTaskRequest, output: StartRevenueAttributionAllocationsTaskResponse, kind: :request},
    }
  end
end
