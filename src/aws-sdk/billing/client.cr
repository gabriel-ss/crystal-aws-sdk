require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Billing
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSBilling", "billing", "1.0", config, sdk_id: "Billing")
    end

    # Private Pricing contracts let eligible payer accounts manage private
    # pricing agreements with Amazon Web Services. This operation associates
    # a private pricing contract with the caller's Amazon Web Services
    # account. The caller must be a payer (management) account listed on the
    # contract. This operation is idempotent, so retrying a request that
    # already succeeded is safe.
    json_operation associate_contract, "AssociateContract", ::AWS::Billing::AssociateContractRequest, ::AWS::Billing::AssociateContractResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates one or more source billing views with an existing billing
    # view. This allows creating aggregate billing views that combine data
    # from multiple sources.
    json_operation associate_source_views, "AssociateSourceViews", ::AWS::Billing::AssociateSourceViewsRequest, ::AWS::Billing::AssociateSourceViewsResponse,
      errors: [AccessDeniedException, BillingViewHealthStatusException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Cancels a contractual investment attestation. This operation is
    # idempotent, so retrying is safe. You can cancel an attestation only
    # while it is still pending (its `isCancellable` value is `true`).
    json_operation cancel_contractual_investment_attestation, "CancelContractualInvestmentAttestation", ::AWS::Billing::CancelContractualInvestmentAttestationRequest, ::AWS::Billing::CancelContractualInvestmentAttestationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a billing view with the specified billing view attributes.
    json_operation create_billing_view, "CreateBillingView", ::AWS::Billing::CreateBillingViewRequest, ::AWS::Billing::CreateBillingViewResponse,
      errors: [AccessDeniedException, BillingViewHealthStatusException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates an attestation that claims an investment award for a completed
    # milestone or outcome within a private pricing contract. Supply a
    # `clientToken` to make the request idempotent so a safe retry does not
    # create a duplicate attestation. This operation starts an asynchronous
    # review and returns an `attestationId` while the attestation is
    # pending.
    json_operation create_contractual_investment_attestation, "CreateContractualInvestmentAttestation", ::AWS::Billing::CreateContractualInvestmentAttestationRequest, ::AWS::Billing::CreateContractualInvestmentAttestationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes the specified billing view.
    json_operation delete_billing_view, "DeleteBillingView", ::AWS::Billing::DeleteBillingViewRequest, ::AWS::Billing::DeleteBillingViewResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Removes the association between a private pricing contract and your
    # Amazon Web Services account. The account must have been associated
    # with the contract previously. This operation is idempotent, so
    # retrying is safe.
    json_operation disassociate_contract, "DisassociateContract", ::AWS::Billing::DisassociateContractRequest, ::AWS::Billing::DisassociateContractResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes the association between one or more source billing views and
    # an existing billing view. This allows modifying the composition of
    # aggregate billing views.
    json_operation disassociate_source_views, "DisassociateSourceViews", ::AWS::Billing::DisassociateSourceViewsRequest, ::AWS::Billing::DisassociateSourceViewsResponse,
      errors: [AccessDeniedException, BillingViewHealthStatusException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves billing preferences for the specified feature. Each feature
    # controls a distinct billing capability: which accounts can share
    # Reserved Instances or credits, whether billing alerts are enabled, the
    # historical record of sharing changes, per-credit options, and which
    # accounts an individual Reserved Instance or Savings Plan is shared
    # with.
    json_operation get_billing_preferences, "GetBillingPreferences", ::AWS::Billing::GetBillingPreferencesRequest, ::AWS::Billing::GetBillingPreferencesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns the metadata associated to the specified billing view ARN.
    json_operation get_billing_view, "GetBillingView", ::AWS::Billing::GetBillingViewRequest, ::AWS::Billing::GetBillingViewResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns information about a specific private pricing contract,
    # including its term (duration), eligible payer accounts, investment
    # accounts, and legal entities. This operation is read-only.
    json_operation get_contract_information, "GetContractInformation", ::AWS::Billing::GetContractInformationRequest, ::AWS::Billing::GetContractInformationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns the per-billing-month allocation history for credits applied
    # to an Amazon Web Services account's bills. Traverses the consolidated
    # billing family to capture cross-account credit applications. Supports
    # pagination and optional filtering to a single credit.
    json_operation get_credit_allocation_history, "GetCreditAllocationHistory", ::AWS::Billing::GetCreditAllocationHistoryRequest, ::AWS::Billing::GetCreditAllocationHistoryResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns the list of Amazon Web Services account credits for the
    # specified account. Each credit includes its identifier, type, monetary
    # amounts, applicable products, expiration, sharing configuration, and
    # current enabled status.
    #
    # When the caller is the management account of a consolidated billing
    # family and `payerAccountFlag` is `true`, the response aggregates
    # credits across the entire family. Otherwise, the response includes
    # only credits owned by the account specified in `accountId`.
    json_operation get_credits, "GetCredits", ::AWS::Billing::GetCreditsRequest, ::AWS::Billing::GetCreditsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a summary of Enterprise Support data aggregated across all
    # accounts in the Enterprise Support profile.
    json_operation get_enterprise_support_charge_summary, "GetEnterpriseSupportChargeSummary", ::AWS::Billing::GetEnterpriseSupportChargeSummaryRequest, ::AWS::Billing::GetEnterpriseSupportChargeSummaryResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns Enterprise Support contract details.
    json_operation get_enterprise_support_contract_details, "GetEnterpriseSupportContractDetails", ::AWS::Billing::GetEnterpriseSupportContractDetailsRequest, ::AWS::Billing::GetEnterpriseSupportContractDetailsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the resource-based policy document attached to the resource in
    # `JSON` format.
    json_operation get_resource_policy, "GetResourcePolicy", ::AWS::Billing::GetResourcePolicyRequest, ::AWS::Billing::GetResourcePolicyResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the billing views available for a given time period.
    #
    # Every Amazon Web Services account has a unique `PRIMARY` billing view
    # that represents the billing data available by default. Accounts that
    # use Billing Conductor also have `BILLING_GROUP` billing views
    # representing pro forma costs associated with each created billing
    # group.
    json_operation list_billing_views, "ListBillingViews", ::AWS::Billing::ListBillingViewsRequest, ::AWS::Billing::ListBillingViewsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the segments of a billing view over a given time period. Each
    # segment identifies the billing domain (`PRO_FORMA` or `BILLABLE`) and
    # the account relationships that apply during its time range.
    #
    # If you don't provide an `arn`, the response includes segments for the
    # caller's `PRIMARY` billing view.
    #
    # If a mid-period change occurs, the response includes multiple
    # segments, each with its own time range. The response omits hidden
    # segments, so the segments it returns might not cover the entire
    # requested time period.
    json_operation list_billing_view_segments, "ListBillingViewSegments", ::AWS::Billing::ListBillingViewSegmentsRequest, ::AWS::Billing::ListBillingViewSegmentsResponse,
      errors: [AccessDeniedException, BillingViewHealthStatusException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns Business Support charges broken down at the linked account
    # level for a given billing month.
    json_operation list_business_support_account_charges, "ListBusinessSupportAccountCharges", ::AWS::Billing::ListBusinessSupportAccountChargesRequest, ::AWS::Billing::ListBusinessSupportAccountChargesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the history of Business Support subscription contracts across
    # accounts.
    json_operation list_business_support_subscription_history, "ListBusinessSupportSubscriptionHistory", ::AWS::Billing::ListBusinessSupportSubscriptionHistoryRequest, ::AWS::Billing::ListBusinessSupportSubscriptionHistoryResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the private pricing contracts that your Amazon Web Services
    # account is an eligible payer account of. This operation is read-only
    # and paginated.
    json_operation list_contracts, "ListContracts", ::AWS::Billing::ListContractsRequest, ::AWS::Billing::ListContractsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the investment attestations submitted under a specific private
    # pricing contract. Use this operation to track attestation status,
    # including the terminal statuses `DISBURSED`, `REJECTED`, and
    # `CANCELLED`. This operation is read-only and paginated.
    json_operation list_contractual_investment_attestations, "ListContractualInvestmentAttestations", ::AWS::Billing::ListContractualInvestmentAttestationsRequest, ::AWS::Billing::ListContractualInvestmentAttestationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the investments within a specific investment summary. This
    # operation is read-only and paginated.
    json_operation list_contractual_investments, "ListContractualInvestments", ::AWS::Billing::ListContractualInvestmentsRequest, ::AWS::Billing::ListContractualInvestmentsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the investment summaries within a specific private pricing
    # contract. This operation is read-only and paginated.
    json_operation list_contractual_investment_summaries, "ListContractualInvestmentSummaries", ::AWS::Billing::ListContractualInvestmentSummariesRequest, ::AWS::Billing::ListContractualInvestmentSummariesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns Support-eligible spend broken down at linked account level.
    json_operation list_enterprise_support_linked_account_charges, "ListEnterpriseSupportLinkedAccountCharges", ::AWS::Billing::ListEnterpriseSupportLinkedAccountChargesRequest, ::AWS::Billing::ListEnterpriseSupportLinkedAccountChargesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the source views (managed Amazon Web Services billing views)
    # associated with the billing view.
    json_operation list_source_views_for_billing_view, "ListSourceViewsForBillingView", ::AWS::Billing::ListSourceViewsForBillingViewRequest, ::AWS::Billing::ListSourceViewsForBillingViewResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists tags associated with the billing view resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Billing::ListTagsForResourceRequest, ::AWS::Billing::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Redeems an Amazon Web Services promotional credit code on behalf of
    # the calling account. On success, a new credit is added to the
    # account's credit ledger with the amount, validity period, and
    # applicable products defined by the promotion. The credit is then
    # automatically applied to subsequent bills according to the standard
    # credit application order.
    json_operation redeem_credits, "RedeemCredits", ::AWS::Billing::RedeemCreditsRequest, ::AWS::Billing::RedeemCreditsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Splits the available balance of a credit into 2 to 99 new credits in
    # the same account, and cancels the original credit. The new credits
    # keep the original credit's end date and applicable products.
    #
    # The available balance is the remaining balance minus any amount
    # reserved for a bill that isn't finalized. The portions must add up to
    # exactly the available balance. Each portion must be at least 100.00 in
    # the currency of the credit. For example, if the credit is in USD, each
    # portion must be at least USD $100.00. A reserved amount stays on the
    # original credit and still applies to that bill.
    #
    # A credit and every credit split from it count toward a limit of 100
    # credits. After a split, you can't split or transfer the original
    # credit. You can split or transfer its new credits, and you can split a
    # credit after you transfer it.
    #
    # You must own the credit or be the payer of the account that owns it.
    # You can't undo a split. This operation is idempotent and supports a
    # dry run.
    json_operation split_credit, "SplitCredit", ::AWS::Billing::SplitCreditRequest, ::AWS::Billing::SplitCreditResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # An API operation for adding one or more tags (key-value pairs) to a
    # resource.
    json_operation tag_resource, "TagResource", ::AWS::Billing::TagResourceRequest, ::AWS::Billing::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Moves a credit to another account in the same consolidated billing
    # family. The credit keeps its ID, balance, end date, and applicable
    # products. Only the account that owns the credit changes.
    #
    # The transfer removes the credit's sharing settings. The new owner or
    # the payer can set them again. Any amount reserved for a bill that
    # isn't finalized moves with the credit and still applies to that bill.
    #
    # You must be the payer of both accounts. You can't transfer a credit
    # that has ended, has no available balance, or is the original credit of
    # a split. A transfer creates no credit, so it doesn't count toward the
    # split limit, and the payer can transfer the credit back. This
    # operation is idempotent and supports a dry run.
    json_operation transfer_credit, "TransferCredit", ::AWS::Billing::TransferCreditRequest, ::AWS::Billing::TransferCreditResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Removes one or more tags from a resource. Specify only tag keys in
    # your request. Don't specify the value.
    json_operation untag_resource, "UntagResource", ::AWS::Billing::UntagResourceRequest, ::AWS::Billing::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates billing preferences for the specified feature. Each feature
    # targets a distinct billing capability and has its own set of supported
    # keys. The action sets the value for each provided key; keys not
    # present in the request are unchanged.
    #
    # To set sharing keys (`RI_SHARING`, `CREDIT_SHARING`,
    # `CREDIT_LEVEL_SHARING`, `BENEFIT_LEVEL_SHARING`, and sharing keys
    # under `CREDIT_PREFERENCE_OPTIONS`), you must use the management
    # account of a consolidated billing family. To set the
    # `credit/{creditId}/status` key, you must own the credit or use the
    # management account of its family.
    json_operation update_billing_preferences, "UpdateBillingPreferences", ::AWS::Billing::UpdateBillingPreferencesRequest, ::AWS::Billing::UpdateBillingPreferencesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # An API to update the attributes of the billing view.
    json_operation update_billing_view, "UpdateBillingView", ::AWS::Billing::UpdateBillingViewRequest, ::AWS::Billing::UpdateBillingViewResponse,
      errors: [AccessDeniedException, BillingViewHealthStatusException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    def get_credit_allocation_history_pages(input : GetCreditAllocationHistoryRequest) : ::Iterator(GetCreditAllocationHistoryResponse)
      Paginators::GetCreditAllocationHistory.new(self, input)
    end

    define_kwargs_overload(:get_credit_allocation_history_pages, GetCreditAllocationHistoryRequest, ::Iterator(GetCreditAllocationHistoryResponse))

    def get_credit_allocation_history_each_item(input : GetCreditAllocationHistoryRequest) : ::Iterator(CreditAllocationHistoryEntry)
      get_credit_allocation_history_pages(input).flat_map do |page|
        page.credit_allocation_history_list || ::Array(CreditAllocationHistoryEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_credit_allocation_history_each_item, GetCreditAllocationHistoryRequest, ::Iterator(CreditAllocationHistoryEntry))

    def list_billing_views_pages(input : ListBillingViewsRequest) : ::Iterator(ListBillingViewsResponse)
      Paginators::ListBillingViews.new(self, input)
    end

    define_kwargs_overload(:list_billing_views_pages, ListBillingViewsRequest, ::Iterator(ListBillingViewsResponse))

    def list_billing_views_each_item(input : ListBillingViewsRequest) : ::Iterator(BillingViewListElement)
      list_billing_views_pages(input).flat_map do |page|
        page.billing_views || ::Array(BillingViewListElement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_billing_views_each_item, ListBillingViewsRequest, ::Iterator(BillingViewListElement))

    def list_billing_view_segments_pages(input : ListBillingViewSegmentsRequest) : ::Iterator(ListBillingViewSegmentsResponse)
      Paginators::ListBillingViewSegments.new(self, input)
    end

    define_kwargs_overload(:list_billing_view_segments_pages, ListBillingViewSegmentsRequest, ::Iterator(ListBillingViewSegmentsResponse))

    def list_billing_view_segments_each_item(input : ListBillingViewSegmentsRequest) : ::Iterator(BillingViewSegmentsListElement)
      list_billing_view_segments_pages(input).flat_map do |page|
        page.items || ::Array(BillingViewSegmentsListElement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_billing_view_segments_each_item, ListBillingViewSegmentsRequest, ::Iterator(BillingViewSegmentsListElement))

    def list_business_support_account_charges_pages(input : ListBusinessSupportAccountChargesRequest) : ::Iterator(ListBusinessSupportAccountChargesResponse)
      Paginators::ListBusinessSupportAccountCharges.new(self, input)
    end

    define_kwargs_overload(:list_business_support_account_charges_pages, ListBusinessSupportAccountChargesRequest, ::Iterator(ListBusinessSupportAccountChargesResponse))

    def list_business_support_account_charges_each_item(input : ListBusinessSupportAccountChargesRequest) : ::Iterator(BusinessSupportAccountCharge)
      list_business_support_account_charges_pages(input).flat_map do |page|
        page.account_charges || ::Array(BusinessSupportAccountCharge?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_business_support_account_charges_each_item, ListBusinessSupportAccountChargesRequest, ::Iterator(BusinessSupportAccountCharge))

    def list_business_support_subscription_history_pages(input : ListBusinessSupportSubscriptionHistoryRequest) : ::Iterator(ListBusinessSupportSubscriptionHistoryResponse)
      Paginators::ListBusinessSupportSubscriptionHistory.new(self, input)
    end

    define_kwargs_overload(:list_business_support_subscription_history_pages, ListBusinessSupportSubscriptionHistoryRequest, ::Iterator(ListBusinessSupportSubscriptionHistoryResponse))

    def list_business_support_subscription_history_each_item(input : ListBusinessSupportSubscriptionHistoryRequest) : ::Iterator(BusinessSupportSubscriptionContract)
      list_business_support_subscription_history_pages(input).flat_map do |page|
        page.subscription_contracts || ::Array(BusinessSupportSubscriptionContract?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_business_support_subscription_history_each_item, ListBusinessSupportSubscriptionHistoryRequest, ::Iterator(BusinessSupportSubscriptionContract))

    def list_contracts_pages(input : ListContractsRequest) : ::Iterator(ListContractsResponse)
      Paginators::ListContracts.new(self, input)
    end

    define_kwargs_overload(:list_contracts_pages, ListContractsRequest, ::Iterator(ListContractsResponse))

    def list_contracts_each_item(input : ListContractsRequest) : ::Iterator(ContractSummary)
      list_contracts_pages(input).flat_map do |page|
        page.items || ::Array(ContractSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contracts_each_item, ListContractsRequest, ::Iterator(ContractSummary))

    def list_contractual_investment_attestations_pages(input : ListContractualInvestmentAttestationsRequest) : ::Iterator(ListContractualInvestmentAttestationsResponse)
      Paginators::ListContractualInvestmentAttestations.new(self, input)
    end

    define_kwargs_overload(:list_contractual_investment_attestations_pages, ListContractualInvestmentAttestationsRequest, ::Iterator(ListContractualInvestmentAttestationsResponse))

    def list_contractual_investment_attestations_each_item(input : ListContractualInvestmentAttestationsRequest) : ::Iterator(InvestmentAttestation)
      list_contractual_investment_attestations_pages(input).flat_map do |page|
        page.items || ::Array(InvestmentAttestation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contractual_investment_attestations_each_item, ListContractualInvestmentAttestationsRequest, ::Iterator(InvestmentAttestation))

    def list_contractual_investments_pages(input : ListContractualInvestmentsRequest) : ::Iterator(ListContractualInvestmentsResponse)
      Paginators::ListContractualInvestments.new(self, input)
    end

    define_kwargs_overload(:list_contractual_investments_pages, ListContractualInvestmentsRequest, ::Iterator(ListContractualInvestmentsResponse))

    def list_contractual_investments_each_item(input : ListContractualInvestmentsRequest) : ::Iterator(Investment::Type)
      list_contractual_investments_pages(input).flat_map do |page|
        page.items || ::Array(Investment::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contractual_investments_each_item, ListContractualInvestmentsRequest, ::Iterator(Investment::Type))

    def list_contractual_investment_summaries_pages(input : ListContractualInvestmentSummariesRequest) : ::Iterator(ListContractualInvestmentSummariesResponse)
      Paginators::ListContractualInvestmentSummaries.new(self, input)
    end

    define_kwargs_overload(:list_contractual_investment_summaries_pages, ListContractualInvestmentSummariesRequest, ::Iterator(ListContractualInvestmentSummariesResponse))

    def list_contractual_investment_summaries_each_item(input : ListContractualInvestmentSummariesRequest) : ::Iterator(InvestmentSummary)
      list_contractual_investment_summaries_pages(input).flat_map do |page|
        page.items || ::Array(InvestmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contractual_investment_summaries_each_item, ListContractualInvestmentSummariesRequest, ::Iterator(InvestmentSummary))

    def list_enterprise_support_linked_account_charges_pages(input : ListEnterpriseSupportLinkedAccountChargesRequest) : ::Iterator(ListEnterpriseSupportLinkedAccountChargesResponse)
      Paginators::ListEnterpriseSupportLinkedAccountCharges.new(self, input)
    end

    define_kwargs_overload(:list_enterprise_support_linked_account_charges_pages, ListEnterpriseSupportLinkedAccountChargesRequest, ::Iterator(ListEnterpriseSupportLinkedAccountChargesResponse))

    def list_enterprise_support_linked_account_charges_each_item(input : ListEnterpriseSupportLinkedAccountChargesRequest) : ::Iterator(LinkedAccountCharge)
      list_enterprise_support_linked_account_charges_pages(input).flat_map do |page|
        page.linked_account || ::Array(LinkedAccountCharge?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_enterprise_support_linked_account_charges_each_item, ListEnterpriseSupportLinkedAccountChargesRequest, ::Iterator(LinkedAccountCharge))

    def list_source_views_for_billing_view_pages(input : ListSourceViewsForBillingViewRequest) : ::Iterator(ListSourceViewsForBillingViewResponse)
      Paginators::ListSourceViewsForBillingView.new(self, input)
    end

    define_kwargs_overload(:list_source_views_for_billing_view_pages, ListSourceViewsForBillingViewRequest, ::Iterator(ListSourceViewsForBillingViewResponse))

    def list_source_views_for_billing_view_each_item(input : ListSourceViewsForBillingViewRequest) : ::Iterator(::String)
      list_source_views_for_billing_view_pages(input).flat_map do |page|
        page.source_views || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_source_views_for_billing_view_each_item, ListSourceViewsForBillingViewRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :associate_contract, input: AssociateContractRequest, output: AssociateContractResponse, kind: :request},
      {name: :associate_source_views, input: AssociateSourceViewsRequest, output: AssociateSourceViewsResponse, kind: :request},
      {name: :cancel_contractual_investment_attestation, input: CancelContractualInvestmentAttestationRequest, output: CancelContractualInvestmentAttestationResponse, kind: :request},
      {name: :create_billing_view, input: CreateBillingViewRequest, output: CreateBillingViewResponse, kind: :request},
      {name: :create_contractual_investment_attestation, input: CreateContractualInvestmentAttestationRequest, output: CreateContractualInvestmentAttestationResponse, kind: :request},
      {name: :delete_billing_view, input: DeleteBillingViewRequest, output: DeleteBillingViewResponse, kind: :request},
      {name: :disassociate_contract, input: DisassociateContractRequest, output: DisassociateContractResponse, kind: :request},
      {name: :disassociate_source_views, input: DisassociateSourceViewsRequest, output: DisassociateSourceViewsResponse, kind: :request},
      {name: :get_billing_preferences, input: GetBillingPreferencesRequest, output: GetBillingPreferencesResponse, kind: :request},
      {name: :get_billing_view, input: GetBillingViewRequest, output: GetBillingViewResponse, kind: :request},
      {name: :get_contract_information, input: GetContractInformationRequest, output: GetContractInformationResponse, kind: :request},
      {name: :get_credit_allocation_history, input: GetCreditAllocationHistoryRequest, output: GetCreditAllocationHistoryResponse, kind: :request},
      {name: :get_credits, input: GetCreditsRequest, output: GetCreditsResponse, kind: :request},
      {name: :get_enterprise_support_charge_summary, input: GetEnterpriseSupportChargeSummaryRequest, output: GetEnterpriseSupportChargeSummaryResponse, kind: :request},
      {name: :get_enterprise_support_contract_details, input: GetEnterpriseSupportContractDetailsRequest, output: GetEnterpriseSupportContractDetailsResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :list_billing_views, input: ListBillingViewsRequest, output: ListBillingViewsResponse, kind: :request},
      {name: :list_billing_view_segments, input: ListBillingViewSegmentsRequest, output: ListBillingViewSegmentsResponse, kind: :request},
      {name: :list_business_support_account_charges, input: ListBusinessSupportAccountChargesRequest, output: ListBusinessSupportAccountChargesResponse, kind: :request},
      {name: :list_business_support_subscription_history, input: ListBusinessSupportSubscriptionHistoryRequest, output: ListBusinessSupportSubscriptionHistoryResponse, kind: :request},
      {name: :list_contracts, input: ListContractsRequest, output: ListContractsResponse, kind: :request},
      {name: :list_contractual_investment_attestations, input: ListContractualInvestmentAttestationsRequest, output: ListContractualInvestmentAttestationsResponse, kind: :request},
      {name: :list_contractual_investments, input: ListContractualInvestmentsRequest, output: ListContractualInvestmentsResponse, kind: :request},
      {name: :list_contractual_investment_summaries, input: ListContractualInvestmentSummariesRequest, output: ListContractualInvestmentSummariesResponse, kind: :request},
      {name: :list_enterprise_support_linked_account_charges, input: ListEnterpriseSupportLinkedAccountChargesRequest, output: ListEnterpriseSupportLinkedAccountChargesResponse, kind: :request},
      {name: :list_source_views_for_billing_view, input: ListSourceViewsForBillingViewRequest, output: ListSourceViewsForBillingViewResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :redeem_credits, input: RedeemCreditsRequest, output: RedeemCreditsResponse, kind: :request},
      {name: :split_credit, input: SplitCreditRequest, output: SplitCreditResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :transfer_credit, input: TransferCreditRequest, output: TransferCreditResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_billing_preferences, input: UpdateBillingPreferencesRequest, output: UpdateBillingPreferencesResponse, kind: :request},
      {name: :update_billing_view, input: UpdateBillingViewRequest, output: UpdateBillingViewResponse, kind: :request},
    }
  end
end
