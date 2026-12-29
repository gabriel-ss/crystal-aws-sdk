require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::MarketplaceAgreement
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("AWSMPCommerceService_v20200301", "agreement-marketplace", config, signing_name: "aws-marketplace", sdk_id: "Marketplace Agreement")
    end

    # Allows the management account or a delegated administrator of the
    # buyer's AWS organization to approve an agreement approval that is in
    # `PENDING_APPROVAL` status, as the organization administrator approver
    # or on behalf of another approver. Once every level is approved, the
    # agreement approval transitions to `APPROVED` status. You can
    # optionally provide purchase order references and a note.
    cbor_operation accept_agreement_approval, "AcceptAgreementApproval", ::AWS::MarketplaceAgreement::AcceptAgreementApprovalRequest, ::AWS::MarketplaceAgreement::AcceptAgreementApprovalResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Allows buyers (acceptors) to accept a cancellation request that is in
    # `PENDING_APPROVAL` status. Once accepted, the cancellation request
    # transitions to `APPROVED` status and the agreement cancellation will
    # be processed.
    #
    # **Note:**
    #
    # Only cancellation requests in `PENDING_APPROVAL` status can be
    # accepted. A `ConflictException` is thrown if the cancellation request
    # is in any other status.
    cbor_operation accept_agreement_cancellation_request, "AcceptAgreementCancellationRequest", ::AWS::MarketplaceAgreement::AcceptAgreementCancellationRequestRequest, ::AWS::MarketplaceAgreement::AcceptAgreementCancellationRequestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Allows buyers (acceptors) to accept a payment request that is in
    # `PENDING_APPROVAL` status. Once accepted, the payment request
    # transitions to `APPROVED` status and the charge will be processed.
    # Buyers can optionally provide a purchase order reference for their
    # internal tracking.
    #
    # **Note:**
    #
    # Only payment requests in `PENDING_APPROVAL` status can be accepted. A
    # `ConflictException` is thrown if the payment request is in any other
    # status.
    cbor_operation accept_agreement_payment_request, "AcceptAgreementPaymentRequest", ::AWS::MarketplaceAgreement::AcceptAgreementPaymentRequestRequest, ::AWS::MarketplaceAgreement::AcceptAgreementPaymentRequestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Accepts an agreement request to finalize the agreement. The acceptor
    # can optionally provide purchase orders to associate with the agreement
    # charges.
    cbor_operation accept_agreement_request, "AcceptAgreementRequest", ::AWS::MarketplaceAgreement::AcceptAgreementRequestRequest, ::AWS::MarketplaceAgreement::AcceptAgreementRequestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Allows sellers (proposers) to submit billing adjustment requests for
    # one or more invoices within an agreement. Each entry in the batch
    # specifies an invoice and the adjustment amount. The operation returns
    # successfully created adjustment request IDs and any errors for entries
    # that failed to process.
    #
    # **Note:**
    #
    # Each entry requires a unique `clientToken` for idempotency.
    cbor_operation batch_create_billing_adjustment_request, "BatchCreateBillingAdjustmentRequest", ::AWS::MarketplaceAgreement::BatchCreateBillingAdjustmentRequestRequest, ::AWS::MarketplaceAgreement::BatchCreateBillingAdjustmentRequestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Allows an acceptor to cancel an active agreement. Not all agreements
    # are eligible for cancellation. Use the error response to determine why
    # a cancellation request was rejected.
    cbor_operation cancel_agreement, "CancelAgreement", ::AWS::MarketplaceAgreement::CancelAgreementRequest, ::AWS::MarketplaceAgreement::CancelAgreementResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Allows sellers (proposers) to withdraw an existing agreement
    # cancellation request that is in a pending state. Once cancelled, the
    # cancellation request transitions to `CANCELLED` status and can no
    # longer be approved or rejected by the buyer.
    #
    # **Note:**
    #
    # Only cancellation requests in `PENDING_APPROVAL` status can be
    # cancelled. A `ConflictException` is thrown if the cancellation request
    # is in any other status.
    cbor_operation cancel_agreement_cancellation_request, "CancelAgreementCancellationRequest", ::AWS::MarketplaceAgreement::CancelAgreementCancellationRequestRequest, ::AWS::MarketplaceAgreement::CancelAgreementCancellationRequestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Allows sellers (proposers) to cancel a payment request that is in
    # `PENDING_APPROVAL` status. Once cancelled, the payment request
    # transitions to `CANCELLED` status and can no longer be accepted or
    # rejected by the buyer.
    #
    # **Note:**
    #
    # Only payment requests in `PENDING_APPROVAL` status can be cancelled. A
    # `ConflictException` is thrown if the payment request is in any other
    # status.
    cbor_operation cancel_agreement_payment_request, "CancelAgreementPaymentRequest", ::AWS::MarketplaceAgreement::CancelAgreementPaymentRequestRequest, ::AWS::MarketplaceAgreement::CancelAgreementPaymentRequestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Allows buyers (acceptors) to cancel an agreement request that is in
    # `PENDING_APPROVAL` status, or in `APPROVED` status when no agreement
    # has been created from it. Once cancelled, the agreement request
    # transitions to `CANCELLED` status and its open agreement approvals are
    # cancelled.
    cbor_operation cancel_agreement_request, "CancelAgreementRequest", ::AWS::MarketplaceAgreement::CancelAgreementRequestRequest, ::AWS::MarketplaceAgreement::CancelAgreementRequestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an agreement request that acts as a quote for the terms you
    # want to accept. The agreement request captures the requested terms,
    # calculates charges, and returns a summary. Use
    # `AcceptAgreementRequest` with the returned `agreementRequestId` to
    # finalize the agreement.
    cbor_operation create_agreement_request, "CreateAgreementRequest", ::AWS::MarketplaceAgreement::CreateAgreementRequestRequest, ::AWS::MarketplaceAgreement::CreateAgreementRequestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Provides details about an agreement, such as the proposer, acceptor,
    # start date, and end date.
    cbor_operation describe_agreement, "DescribeAgreement", ::AWS::MarketplaceAgreement::DescribeAgreementRequest, ::AWS::MarketplaceAgreement::DescribeAgreementResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves detailed information about a specific agreement approval,
    # including its approval levels, the approvers at each level, and the
    # decision of each approver. The acceptor, or the management account or
    # a delegated administrator of the acceptor's AWS organization, can call
    # this operation.
    cbor_operation get_agreement_approval, "GetAgreementApproval", ::AWS::MarketplaceAgreement::GetAgreementApprovalRequest, ::AWS::MarketplaceAgreement::GetAgreementApprovalResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves detailed information about a specific agreement cancellation
    # request. Both sellers (proposers) and buyers (acceptors) can use this
    # operation to view cancellation requests associated with their
    # agreements.
    cbor_operation get_agreement_cancellation_request, "GetAgreementCancellationRequest", ::AWS::MarketplaceAgreement::GetAgreementCancellationRequestRequest, ::AWS::MarketplaceAgreement::GetAgreementCancellationRequestResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Obtains details about the acceptor's contact information for an active
    # agreement that you participate in as the proposer, acceptor, or
    # manufacturer.
    #
    # **Note:**
    #
    # If the acceptor's contact information isn't available, the operation
    # succeeds but doesn't return `acceptorContact`. This happens when the
    # acceptor didn't provide it, the information was removed, or the
    # agreement isn't active.
    cbor_operation get_agreement_contacts, "GetAgreementContacts", ::AWS::MarketplaceAgreement::GetAgreementContactsRequest, ::AWS::MarketplaceAgreement::GetAgreementContactsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Obtains details about the entitlements of an agreement.
    cbor_operation get_agreement_entitlements, "GetAgreementEntitlements", ::AWS::MarketplaceAgreement::GetAgreementEntitlementsRequest, ::AWS::MarketplaceAgreement::GetAgreementEntitlementsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves detailed information about a specific payment request. Both
    # sellers (proposers) and buyers (acceptors) can use this operation to
    # view payment requests associated with their agreements. The response
    # includes the current status, charge details, timestamps, and the
    # charge ID if the request has been approved.
    #
    # **Note:**
    #
    # The calling identity must be either the acceptor or proposer of the
    # payment request. A `ResourceNotFoundException` is returned if the
    # payment request does not exist.
    cbor_operation get_agreement_payment_request, "GetAgreementPaymentRequest", ::AWS::MarketplaceAgreement::GetAgreementPaymentRequestRequest, ::AWS::MarketplaceAgreement::GetAgreementPaymentRequestResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves detailed information about a specific agreement request,
    # including its status, intent, approval requirement, and charges. The
    # acceptor, or the management account or a delegated administrator of
    # the acceptor's AWS organization, can call this operation.
    cbor_operation get_agreement_request, "GetAgreementRequest", ::AWS::MarketplaceAgreement::GetAgreementRequestRequest, ::AWS::MarketplaceAgreement::GetAgreementRequestResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the approval plans that apply to an agreement request. The
    # acceptor, or the management account or a delegated administrator of
    # the acceptor's AWS organization, can call this operation. Each
    # approval plan lists its approval levels and the approvers at each
    # level. Pass the `planReference` of an approval plan to
    # `StartAgreementApprovals` to start an agreement approval for it.
    cbor_operation get_agreement_request_approval_plans, "GetAgreementRequestApprovalPlans", ::AWS::MarketplaceAgreement::GetAgreementRequestApprovalPlansRequest, ::AWS::MarketplaceAgreement::GetAgreementRequestApprovalPlansResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the terms proposed for an agreement request, such as
    # pricing, legal, and renewal terms. The acceptor, or the management
    # account or a delegated administrator of the acceptor's AWS
    # organization, can call this operation. This operation is similar to
    # `GetAgreementTerms`, but it takes an `agreementRequestId` instead of
    # an `agreementId`.
    cbor_operation get_agreement_request_terms, "GetAgreementRequestTerms", ::AWS::MarketplaceAgreement::GetAgreementRequestTermsRequest, ::AWS::MarketplaceAgreement::GetAgreementRequestTermsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Obtains details about the terms in an agreement that you participated
    # in as proposer or acceptor.
    #
    # The details include:
    #
    # - `TermType` – The type of term, such as `LegalTerm`, `RenewalTerm`,
    #   or `ConfigurableUpfrontPricingTerm`.
    # - `TermID` – The ID of the particular term, which is common between
    #   offer and agreement.
    # - `TermPayload` – The key information contained in the term, such as
    #   the EULA for `LegalTerm` or pricing and dimensions for various
    #   pricing terms, such as `ConfigurableUpfrontPricingTerm` or
    #   `UsageBasedPricingTerm`.
    #
    # - `Configuration` – The buyer/acceptor's selection at the time of
    #   agreement creation, such as the number of units purchased for a
    #   dimension or setting the `EnableAutoRenew` flag.
    cbor_operation get_agreement_terms, "GetAgreementTerms", ::AWS::MarketplaceAgreement::GetAgreementTermsRequest, ::AWS::MarketplaceAgreement::GetAgreementTermsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves detailed information about a specific billing adjustment
    # request. Sellers (proposers) can use this operation to view the status
    # and details of a billing adjustment request they submitted.
    cbor_operation get_billing_adjustment_request, "GetBillingAdjustmentRequest", ::AWS::MarketplaceAgreement::GetBillingAdjustmentRequestRequest, ::AWS::MarketplaceAgreement::GetBillingAdjustmentRequestResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists agreement approvals available to you as a buyer. Use `REQUESTER`
    # as the `partyType` to list the agreement approvals that your account
    # started. Use `AWS_ORGANIZATION_ADMIN` to list the agreement approvals
    # in your AWS organization, if your account is the management account or
    # a delegated administrator of the organization. You can filter the
    # results by agreement request, approval type, and status.
    cbor_operation list_agreement_approvals, "ListAgreementApprovals", ::AWS::MarketplaceAgreement::ListAgreementApprovalsRequest, ::AWS::MarketplaceAgreement::ListAgreementApprovalsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists agreement cancellation requests available to you as a seller or
    # buyer. Both sellers (proposers) and buyers (acceptors) can use this
    # operation to find cancellation requests by specifying their party type
    # and applying optional filters.
    #
    # **Note:**
    #
    # `PartyType` is a required parameter. A `ValidationException` is
    # returned if `PartyType` is not provided.
    cbor_operation list_agreement_cancellation_requests, "ListAgreementCancellationRequests", ::AWS::MarketplaceAgreement::ListAgreementCancellationRequestsRequest, ::AWS::MarketplaceAgreement::ListAgreementCancellationRequestsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Allows acceptors to view charges and purchase orders that are
    # associated with an agreement. The response includes details about all
    # charges regardless of whether a purchase order is linked to each
    # charge.
    cbor_operation list_agreement_charges, "ListAgreementCharges", ::AWS::MarketplaceAgreement::ListAgreementChargesRequest, ::AWS::MarketplaceAgreement::ListAgreementChargesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Allows sellers (proposers) to retrieve aggregated billing data from
    # AWS Marketplace agreements using flexible grouping. Supports
    # invoice-level aggregation with filtering by billing period, invoice
    # type, and issued date.
    #
    # **Note:**
    #
    # The `groupBy` parameter is required and supports only `INVOICE_ID` as
    # a value. The `agreementId` parameter is required.
    cbor_operation list_agreement_invoice_line_items, "ListAgreementInvoiceLineItems", ::AWS::MarketplaceAgreement::ListAgreementInvoiceLineItemsRequest, ::AWS::MarketplaceAgreement::ListAgreementInvoiceLineItemsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists payment requests available to you as a seller or buyer. Both
    # sellers (proposers) and buyers (acceptors) can use this operation to
    # find payment requests by specifying their party type and applying
    # optional parameters.
    #
    # **Note:**
    #
    # `PartyType` is a required parameter. A `ValidationException` is
    # returned if `PartyType` is not provided. Pagination is supported
    # through `maxResults` (1-50, default 50) and `nextToken` parameters.
    cbor_operation list_agreement_payment_requests, "ListAgreementPaymentRequests", ::AWS::MarketplaceAgreement::ListAgreementPaymentRequestsRequest, ::AWS::MarketplaceAgreement::ListAgreementPaymentRequestsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists agreement requests available to you as a buyer (acceptor). You
    # can filter the results by `catalog`, `status`, and `resourceId`.
    cbor_operation list_agreement_requests, "ListAgreementRequests", ::AWS::MarketplaceAgreement::ListAgreementRequestsRequest, ::AWS::MarketplaceAgreement::ListAgreementRequestsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists billing adjustment requests for a specific agreement. Sellers
    # (proposers) can use this operation to view all billing adjustment
    # requests associated with an agreement.
    cbor_operation list_billing_adjustment_requests, "ListBillingAdjustmentRequests", ::AWS::MarketplaceAgreement::ListBillingAdjustmentRequestsRequest, ::AWS::MarketplaceAgreement::ListBillingAdjustmentRequestsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Allows the management account or a delegated administrator of the
    # buyer's AWS organization to reject an agreement approval that is in
    # `PENDING_APPROVAL` status, as the organization administrator approver
    # or on behalf of another approver. Once rejected, the agreement
    # approval and its agreement request transition to `REJECTED` status.
    # You must provide a reason for the rejection.
    cbor_operation reject_agreement_approval, "RejectAgreementApproval", ::AWS::MarketplaceAgreement::RejectAgreementApprovalRequest, ::AWS::MarketplaceAgreement::RejectAgreementApprovalResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Allows buyers (acceptors) to reject a cancellation request that is in
    # `PENDING_APPROVAL` status. Once rejected, the cancellation request
    # transitions to `REJECTED` status and the agreement remains active.
    # Buyers must provide a reason for the rejection.
    #
    # **Note:**
    #
    # Only cancellation requests in `PENDING_APPROVAL` status can be
    # rejected. A `ConflictException` is thrown if the cancellation request
    # is in any other status.
    cbor_operation reject_agreement_cancellation_request, "RejectAgreementCancellationRequest", ::AWS::MarketplaceAgreement::RejectAgreementCancellationRequestRequest, ::AWS::MarketplaceAgreement::RejectAgreementCancellationRequestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Allows buyers (acceptors) to reject a payment request that is in
    # `PENDING_APPROVAL` status. Once rejected, the payment request
    # transitions to `REJECTED` status and cannot be accepted. Buyers can
    # optionally provide a reason for the rejection.
    #
    # **Note:**
    #
    # Only payment requests in `PENDING_APPROVAL` status can be rejected. A
    # `ConflictException` is thrown if the payment request is in any other
    # status.
    cbor_operation reject_agreement_payment_request, "RejectAgreementPaymentRequest", ::AWS::MarketplaceAgreement::RejectAgreementPaymentRequestRequest, ::AWS::MarketplaceAgreement::RejectAgreementPaymentRequestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Searches across all agreements that a proposer or an acceptor has in
    # AWS Marketplace. The search returns a list of agreements with basic
    # agreement information.
    cbor_operation search_agreements, "SearchAgreements", ::AWS::MarketplaceAgreement::SearchAgreementsRequest, ::AWS::MarketplaceAgreement::SearchAgreementsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Allows sellers (proposers) to submit a cancellation request for an
    # active agreement. The cancellation request is created in
    # `PENDING_APPROVAL` status, at which point the buyer can review it.
    cbor_operation send_agreement_cancellation_request, "SendAgreementCancellationRequest", ::AWS::MarketplaceAgreement::SendAgreementCancellationRequestRequest, ::AWS::MarketplaceAgreement::SendAgreementCancellationRequestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Allows sellers (proposers) to submit a payment request to buyers
    # (acceptors) for a specific charge amount for an agreement that
    # includes a `VariablePaymentTerm`. The payment request is created in
    # `PENDING_APPROVAL` status, at which point the buyer can accept or
    # reject it.
    #
    # **Note:**
    #
    # The agreement must be active and have a `VariablePaymentTerm` to
    # support payment requests. The `chargeAmount` must not exceed the
    # remaining available balance under the `VariablePaymentTerm`
    # `maxTotalChargeAmount`.
    cbor_operation send_agreement_payment_request, "SendAgreementPaymentRequest", ::AWS::MarketplaceAgreement::SendAgreementPaymentRequestRequest, ::AWS::MarketplaceAgreement::SendAgreementPaymentRequestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Allows buyers (acceptors) to start the approvals that their
    # organization requires for an agreement request. You start one
    # agreement approval for each approval plan that you specify. Use
    # `GetAgreementRequestApprovalPlans` to retrieve the approval plans of
    # the agreement request. Once the agreement approvals start, the
    # agreement request transitions to `PENDING_APPROVAL` status.
    cbor_operation start_agreement_approvals, "StartAgreementApprovals", ::AWS::MarketplaceAgreement::StartAgreementApprovalsRequest, ::AWS::MarketplaceAgreement::StartAgreementApprovalsResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Allows acceptors to associate purchase orders with agreement charges
    # after an agreement is created.
    cbor_operation update_purchase_orders, "UpdatePurchaseOrders", ::AWS::MarketplaceAgreement::UpdatePurchaseOrdersRequest, ::AWS::MarketplaceAgreement::UpdatePurchaseOrdersResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def get_agreement_entitlements_pages(input : GetAgreementEntitlementsRequest) : ::Iterator(GetAgreementEntitlementsResponse)
      Paginators::GetAgreementEntitlements.new(self, input)
    end

    define_kwargs_overload(:get_agreement_entitlements_pages, GetAgreementEntitlementsRequest, ::Iterator(GetAgreementEntitlementsResponse))

    def get_agreement_entitlements_each_item(input : GetAgreementEntitlementsRequest) : ::Iterator(AgreementEntitlement)
      get_agreement_entitlements_pages(input).flat_map do |page|
        page.agreement_entitlements || ::Array(AgreementEntitlement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_agreement_entitlements_each_item, GetAgreementEntitlementsRequest, ::Iterator(AgreementEntitlement))

    def get_agreement_request_approval_plans_pages(input : GetAgreementRequestApprovalPlansRequest) : ::Iterator(GetAgreementRequestApprovalPlansResponse)
      Paginators::GetAgreementRequestApprovalPlans.new(self, input)
    end

    define_kwargs_overload(:get_agreement_request_approval_plans_pages, GetAgreementRequestApprovalPlansRequest, ::Iterator(GetAgreementRequestApprovalPlansResponse))

    def get_agreement_request_approval_plans_each_item(input : GetAgreementRequestApprovalPlansRequest) : ::Iterator(AgreementApprovalPlan::Type)
      get_agreement_request_approval_plans_pages(input).flat_map do |page|
        page.items || ::Array(AgreementApprovalPlan::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_agreement_request_approval_plans_each_item, GetAgreementRequestApprovalPlansRequest, ::Iterator(AgreementApprovalPlan::Type))

    def get_agreement_request_terms_pages(input : GetAgreementRequestTermsRequest) : ::Iterator(GetAgreementRequestTermsResponse)
      Paginators::GetAgreementRequestTerms.new(self, input)
    end

    define_kwargs_overload(:get_agreement_request_terms_pages, GetAgreementRequestTermsRequest, ::Iterator(GetAgreementRequestTermsResponse))

    def get_agreement_request_terms_each_item(input : GetAgreementRequestTermsRequest) : ::Iterator(AgreementRequestTerm::Type)
      get_agreement_request_terms_pages(input).flat_map do |page|
        page.terms || ::Array(AgreementRequestTerm::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_agreement_request_terms_each_item, GetAgreementRequestTermsRequest, ::Iterator(AgreementRequestTerm::Type))

    def get_agreement_terms_pages(input : GetAgreementTermsRequest) : ::Iterator(GetAgreementTermsResponse)
      Paginators::GetAgreementTerms.new(self, input)
    end

    define_kwargs_overload(:get_agreement_terms_pages, GetAgreementTermsRequest, ::Iterator(GetAgreementTermsResponse))

    def get_agreement_terms_each_item(input : GetAgreementTermsRequest) : ::Iterator(AcceptedTerm::Type)
      get_agreement_terms_pages(input).flat_map do |page|
        page.accepted_terms || ::Array(AcceptedTerm::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_agreement_terms_each_item, GetAgreementTermsRequest, ::Iterator(AcceptedTerm::Type))

    def list_agreement_approvals_pages(input : ListAgreementApprovalsRequest) : ::Iterator(ListAgreementApprovalsResponse)
      Paginators::ListAgreementApprovals.new(self, input)
    end

    define_kwargs_overload(:list_agreement_approvals_pages, ListAgreementApprovalsRequest, ::Iterator(ListAgreementApprovalsResponse))

    def list_agreement_approvals_each_item(input : ListAgreementApprovalsRequest) : ::Iterator(AgreementApprovalSummary)
      list_agreement_approvals_pages(input).flat_map do |page|
        page.items || ::Array(AgreementApprovalSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agreement_approvals_each_item, ListAgreementApprovalsRequest, ::Iterator(AgreementApprovalSummary))

    def list_agreement_cancellation_requests_pages(input : ListAgreementCancellationRequestsRequest) : ::Iterator(ListAgreementCancellationRequestsResponse)
      Paginators::ListAgreementCancellationRequests.new(self, input)
    end

    define_kwargs_overload(:list_agreement_cancellation_requests_pages, ListAgreementCancellationRequestsRequest, ::Iterator(ListAgreementCancellationRequestsResponse))

    def list_agreement_cancellation_requests_each_item(input : ListAgreementCancellationRequestsRequest) : ::Iterator(AgreementCancellationRequestSummary)
      list_agreement_cancellation_requests_pages(input).flat_map do |page|
        page.items || ::Array(AgreementCancellationRequestSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agreement_cancellation_requests_each_item, ListAgreementCancellationRequestsRequest, ::Iterator(AgreementCancellationRequestSummary))

    def list_agreement_charges_pages(input : ListAgreementChargesRequest) : ::Iterator(ListAgreementChargesResponse)
      Paginators::ListAgreementCharges.new(self, input)
    end

    define_kwargs_overload(:list_agreement_charges_pages, ListAgreementChargesRequest, ::Iterator(ListAgreementChargesResponse))

    def list_agreement_charges_each_item(input : ListAgreementChargesRequest) : ::Iterator(Charge)
      list_agreement_charges_pages(input).flat_map do |page|
        page.items || ::Array(Charge?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agreement_charges_each_item, ListAgreementChargesRequest, ::Iterator(Charge))

    def list_agreement_invoice_line_items_pages(input : ListAgreementInvoiceLineItemsRequest) : ::Iterator(ListAgreementInvoiceLineItemsResponse)
      Paginators::ListAgreementInvoiceLineItems.new(self, input)
    end

    define_kwargs_overload(:list_agreement_invoice_line_items_pages, ListAgreementInvoiceLineItemsRequest, ::Iterator(ListAgreementInvoiceLineItemsResponse))

    def list_agreement_invoice_line_items_each_item(input : ListAgreementInvoiceLineItemsRequest) : ::Iterator(AgreementInvoiceLineItemGroupSummary)
      list_agreement_invoice_line_items_pages(input).flat_map do |page|
        page.agreement_invoice_line_item_group_summaries || ::Array(AgreementInvoiceLineItemGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agreement_invoice_line_items_each_item, ListAgreementInvoiceLineItemsRequest, ::Iterator(AgreementInvoiceLineItemGroupSummary))

    def list_agreement_payment_requests_pages(input : ListAgreementPaymentRequestsRequest) : ::Iterator(ListAgreementPaymentRequestsResponse)
      Paginators::ListAgreementPaymentRequests.new(self, input)
    end

    define_kwargs_overload(:list_agreement_payment_requests_pages, ListAgreementPaymentRequestsRequest, ::Iterator(ListAgreementPaymentRequestsResponse))

    def list_agreement_payment_requests_each_item(input : ListAgreementPaymentRequestsRequest) : ::Iterator(PaymentRequestSummary)
      list_agreement_payment_requests_pages(input).flat_map do |page|
        page.items || ::Array(PaymentRequestSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agreement_payment_requests_each_item, ListAgreementPaymentRequestsRequest, ::Iterator(PaymentRequestSummary))

    def list_agreement_requests_pages(input : ListAgreementRequestsRequest) : ::Iterator(ListAgreementRequestsResponse)
      Paginators::ListAgreementRequests.new(self, input)
    end

    define_kwargs_overload(:list_agreement_requests_pages, ListAgreementRequestsRequest, ::Iterator(ListAgreementRequestsResponse))

    def list_agreement_requests_each_item(input : ListAgreementRequestsRequest) : ::Iterator(AgreementRequestSummary)
      list_agreement_requests_pages(input).flat_map do |page|
        page.items || ::Array(AgreementRequestSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agreement_requests_each_item, ListAgreementRequestsRequest, ::Iterator(AgreementRequestSummary))

    def list_billing_adjustment_requests_pages(input : ListBillingAdjustmentRequestsRequest) : ::Iterator(ListBillingAdjustmentRequestsResponse)
      Paginators::ListBillingAdjustmentRequests.new(self, input)
    end

    define_kwargs_overload(:list_billing_adjustment_requests_pages, ListBillingAdjustmentRequestsRequest, ::Iterator(ListBillingAdjustmentRequestsResponse))

    def list_billing_adjustment_requests_each_item(input : ListBillingAdjustmentRequestsRequest) : ::Iterator(BillingAdjustmentSummary)
      list_billing_adjustment_requests_pages(input).flat_map do |page|
        page.items || ::Array(BillingAdjustmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_billing_adjustment_requests_each_item, ListBillingAdjustmentRequestsRequest, ::Iterator(BillingAdjustmentSummary))

    def search_agreements_pages(input : SearchAgreementsRequest) : ::Iterator(SearchAgreementsResponse)
      Paginators::SearchAgreements.new(self, input)
    end

    define_kwargs_overload(:search_agreements_pages, SearchAgreementsRequest, ::Iterator(SearchAgreementsResponse))

    def search_agreements_each_item(input : SearchAgreementsRequest) : ::Iterator(AgreementViewSummary)
      search_agreements_pages(input).flat_map do |page|
        page.agreement_view_summaries || ::Array(AgreementViewSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_agreements_each_item, SearchAgreementsRequest, ::Iterator(AgreementViewSummary))
    OPERATIONS = {
      {name: :accept_agreement_approval, input: AcceptAgreementApprovalRequest, output: AcceptAgreementApprovalResponse, kind: :request},
      {name: :accept_agreement_cancellation_request, input: AcceptAgreementCancellationRequestRequest, output: AcceptAgreementCancellationRequestResponse, kind: :request},
      {name: :accept_agreement_payment_request, input: AcceptAgreementPaymentRequestRequest, output: AcceptAgreementPaymentRequestResponse, kind: :request},
      {name: :accept_agreement_request, input: AcceptAgreementRequestRequest, output: AcceptAgreementRequestResponse, kind: :request},
      {name: :batch_create_billing_adjustment_request, input: BatchCreateBillingAdjustmentRequestRequest, output: BatchCreateBillingAdjustmentRequestResponse, kind: :request},
      {name: :cancel_agreement, input: CancelAgreementRequest, output: CancelAgreementResponse, kind: :request},
      {name: :cancel_agreement_cancellation_request, input: CancelAgreementCancellationRequestRequest, output: CancelAgreementCancellationRequestResponse, kind: :request},
      {name: :cancel_agreement_payment_request, input: CancelAgreementPaymentRequestRequest, output: CancelAgreementPaymentRequestResponse, kind: :request},
      {name: :cancel_agreement_request, input: CancelAgreementRequestRequest, output: CancelAgreementRequestResponse, kind: :request},
      {name: :create_agreement_request, input: CreateAgreementRequestRequest, output: CreateAgreementRequestResponse, kind: :request},
      {name: :describe_agreement, input: DescribeAgreementRequest, output: DescribeAgreementResponse, kind: :request},
      {name: :get_agreement_approval, input: GetAgreementApprovalRequest, output: GetAgreementApprovalResponse, kind: :request},
      {name: :get_agreement_cancellation_request, input: GetAgreementCancellationRequestRequest, output: GetAgreementCancellationRequestResponse, kind: :request},
      {name: :get_agreement_contacts, input: GetAgreementContactsRequest, output: GetAgreementContactsResponse, kind: :request},
      {name: :get_agreement_entitlements, input: GetAgreementEntitlementsRequest, output: GetAgreementEntitlementsResponse, kind: :request},
      {name: :get_agreement_payment_request, input: GetAgreementPaymentRequestRequest, output: GetAgreementPaymentRequestResponse, kind: :request},
      {name: :get_agreement_request, input: GetAgreementRequestRequest, output: GetAgreementRequestResponse, kind: :request},
      {name: :get_agreement_request_approval_plans, input: GetAgreementRequestApprovalPlansRequest, output: GetAgreementRequestApprovalPlansResponse, kind: :request},
      {name: :get_agreement_request_terms, input: GetAgreementRequestTermsRequest, output: GetAgreementRequestTermsResponse, kind: :request},
      {name: :get_agreement_terms, input: GetAgreementTermsRequest, output: GetAgreementTermsResponse, kind: :request},
      {name: :get_billing_adjustment_request, input: GetBillingAdjustmentRequestRequest, output: GetBillingAdjustmentRequestResponse, kind: :request},
      {name: :list_agreement_approvals, input: ListAgreementApprovalsRequest, output: ListAgreementApprovalsResponse, kind: :request},
      {name: :list_agreement_cancellation_requests, input: ListAgreementCancellationRequestsRequest, output: ListAgreementCancellationRequestsResponse, kind: :request},
      {name: :list_agreement_charges, input: ListAgreementChargesRequest, output: ListAgreementChargesResponse, kind: :request},
      {name: :list_agreement_invoice_line_items, input: ListAgreementInvoiceLineItemsRequest, output: ListAgreementInvoiceLineItemsResponse, kind: :request},
      {name: :list_agreement_payment_requests, input: ListAgreementPaymentRequestsRequest, output: ListAgreementPaymentRequestsResponse, kind: :request},
      {name: :list_agreement_requests, input: ListAgreementRequestsRequest, output: ListAgreementRequestsResponse, kind: :request},
      {name: :list_billing_adjustment_requests, input: ListBillingAdjustmentRequestsRequest, output: ListBillingAdjustmentRequestsResponse, kind: :request},
      {name: :reject_agreement_approval, input: RejectAgreementApprovalRequest, output: RejectAgreementApprovalResponse, kind: :request},
      {name: :reject_agreement_cancellation_request, input: RejectAgreementCancellationRequestRequest, output: RejectAgreementCancellationRequestResponse, kind: :request},
      {name: :reject_agreement_payment_request, input: RejectAgreementPaymentRequestRequest, output: RejectAgreementPaymentRequestResponse, kind: :request},
      {name: :search_agreements, input: SearchAgreementsRequest, output: SearchAgreementsResponse, kind: :request},
      {name: :send_agreement_cancellation_request, input: SendAgreementCancellationRequestRequest, output: SendAgreementCancellationRequestResponse, kind: :request},
      {name: :send_agreement_payment_request, input: SendAgreementPaymentRequestRequest, output: SendAgreementPaymentRequestResponse, kind: :request},
      {name: :start_agreement_approvals, input: StartAgreementApprovalsRequest, output: StartAgreementApprovalsResponse, kind: :request},
      {name: :update_purchase_orders, input: UpdatePurchaseOrdersRequest, output: UpdatePurchaseOrdersResponse, kind: :request},
    }
  end
end
