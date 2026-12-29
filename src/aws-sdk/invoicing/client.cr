require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Invoicing
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("Invoicing", "invoicing", "1.0", config, sdk_id: "Invoicing")
    end

    # This gets the invoice profile associated with a set of accounts. The
    # accounts must be linked accounts under the requester management
    # account organization.
    json_operation batch_get_invoice_profile, "BatchGetInvoiceProfile", ::AWS::Invoicing::BatchGetInvoiceProfileRequest, ::AWS::Invoicing::BatchGetInvoiceProfileResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # This creates a new invoice unit with the provided definition.
    json_operation create_invoice_unit, "CreateInvoiceUnit", ::AWS::Invoicing::CreateInvoiceUnitRequest, ::AWS::Invoicing::CreateInvoiceUnitResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # ***This feature API is subject to changing at any time. For more
    # information, see the [Amazon Web Services Service
    # Terms](https://aws.amazon.com/service-terms/) (Betas and Previews).***
    #
    # Creates a procurement portal preference configuration for e-invoice
    # delivery and purchase order retrieval. This preference defines how
    # invoices are delivered to a procurement portal and how purchase orders
    # are retrieved.
    #
    # A `CUSTOM` preference doesn't connect to a procurement portal. When
    # Amazon Web Services issues an e-invoice that matches the preference,
    # Amazon Web Services sends an `Einvoice Issued` event to the default
    # Amazon EventBridge event bus in your account in the US East (N.
    # Virginia) Region. A `CUSTOM` preference supports e-invoice delivery
    # only. Some required members don't apply to `CUSTOM` and take
    # placeholder values, as described for each member. A `CUSTOM`
    # preference doesn't support Marketplace PunchOut. If you set
    # `MarketplacePunchOutEnabled` to `true` or specify
    # `MarketplacePunchOutPreference`, the request fails with a
    # `ValidationException`.
    json_operation create_procurement_portal_preference, "CreateProcurementPortalPreference", ::AWS::Invoicing::CreateProcurementPortalPreferenceRequest, ::AWS::Invoicing::CreateProcurementPortalPreferenceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # This deletes an invoice unit with the provided invoice unit ARN.
    json_operation delete_invoice_unit, "DeleteInvoiceUnit", ::AWS::Invoicing::DeleteInvoiceUnitRequest, ::AWS::Invoicing::DeleteInvoiceUnitResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # ***This feature API is subject to changing at any time. For more
    # information, see the [Amazon Web Services Service
    # Terms](https://aws.amazon.com/service-terms/) (Betas and Previews).***
    #
    # Deletes an existing procurement portal preference. This action cannot
    # be undone. Active e-invoice delivery and PO retrieval configurations
    # will be terminated.
    json_operation delete_procurement_portal_preference, "DeleteProcurementPortalPreference", ::AWS::Invoicing::DeleteProcurementPortalPreferenceRequest, ::AWS::Invoicing::DeleteProcurementPortalPreferenceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # ***This feature API is subject to changing at any time. For more
    # information, see the [Amazon Web Services Service
    # Terms](https://aws.amazon.com/service-terms/) (Betas and Previews).***
    #
    # Returns one of your e-invoices as a document in a standard e-invoicing
    # format. You can import the document into procurement or accounts
    # payable systems that accept Universal Business Language (UBL) 2.1 or
    # Commerce eXtensible Markup Language (cXML) 1.2. These systems can then
    # process your Amazon Web Services invoices without manual data entry.
    #
    # You can get only the e-invoices that belong to the Amazon Web Services
    # account that makes the request. If the e-invoice doesn't exist or
    # belongs to another account, you receive a `ResourceNotFoundException`.
    # E-invoices for billing periods that start before January 1, 2024 (UTC)
    # aren't supported, and you receive a `ValidationException`.
    json_operation get_einvoice_document, "GetEinvoiceDocument", ::AWS::Invoicing::GetEinvoiceDocumentRequest, ::AWS::Invoicing::GetEinvoiceDocumentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns a URL to download the invoice document and supplemental
    # documents associated with an invoice. The URLs are pre-signed and have
    # expiration time. For special cases like Brazil, where Amazon Web
    # Services generated invoice identifiers and government provided
    # identifiers do not match, use the Amazon Web Services generated
    # invoice identifier when making API requests. To grant IAM permission
    # to use this operation, the caller needs the `invoicing:GetInvoicePDF`
    # policy action.
    json_operation get_invoice_pdf, "GetInvoicePDF", ::AWS::Invoicing::GetInvoicePDFRequest, ::AWS::Invoicing::GetInvoicePDFResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This retrieves the invoice unit definition.
    json_operation get_invoice_unit, "GetInvoiceUnit", ::AWS::Invoicing::GetInvoiceUnitRequest, ::AWS::Invoicing::GetInvoiceUnitResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # ***This feature API is subject to changing at any time. For more
    # information, see the [Amazon Web Services Service
    # Terms](https://aws.amazon.com/service-terms/) (Betas and Previews).***
    #
    # Retrieves the details of a specific procurement portal preference
    # configuration.
    json_operation get_procurement_portal_preference, "GetProcurementPortalPreference", ::AWS::Invoicing::GetProcurementPortalPreferenceRequest, ::AWS::Invoicing::GetProcurementPortalPreferenceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves your invoice details programmatically, without line item
    # details.
    json_operation list_invoice_summaries, "ListInvoiceSummaries", ::AWS::Invoicing::ListInvoiceSummariesRequest, ::AWS::Invoicing::ListInvoiceSummariesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This fetches a list of all invoice unit definitions for a given
    # account, as of the provided `AsOf` date.
    json_operation list_invoice_units, "ListInvoiceUnits", ::AWS::Invoicing::ListInvoiceUnitsRequest, ::AWS::Invoicing::ListInvoiceUnitsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # ***This feature API is subject to changing at any time. For more
    # information, see the [Amazon Web Services Service
    # Terms](https://aws.amazon.com/service-terms/) (Betas and Previews).***
    #
    # Retrieves a list of procurement portal preferences associated with the
    # Amazon Web Services account.
    json_operation list_procurement_portal_preferences, "ListProcurementPortalPreferences", ::AWS::Invoicing::ListProcurementPortalPreferencesRequest, ::AWS::Invoicing::ListProcurementPortalPreferencesResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns the Amazon Web Services-supported procurement portals for
    # e-invoice delivery and purchase order retrieval. Each entry includes
    # the portal identifier, name, and default feature configurations, which
    # define the supported document and attachment types. For faster, more
    # reliable responses, use pagination.
    json_operation list_procurement_portals, "ListProcurementPortals", ::AWS::Invoicing::ListProcurementPortalsRequest, ::AWS::Invoicing::ListProcurementPortalsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns the allowlisted suppliers for a specified procurement portal,
    # including supplier identifiers and associated metadata. Use this
    # operation to select a supplier identifier for every portal except
    # Coupa. For faster, more reliable responses, use pagination.
    json_operation list_procurement_portal_suppliers, "ListProcurementPortalSuppliers", ::AWS::Invoicing::ListProcurementPortalSuppliersRequest, ::AWS::Invoicing::ListProcurementPortalSuppliersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the tags for a resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Invoicing::ListTagsForResourceRequest, ::AWS::Invoicing::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # ***This feature API is subject to changing at any time. For more
    # information, see the [Amazon Web Services Service
    # Terms](https://aws.amazon.com/service-terms/) (Betas and Previews).***
    #
    # Updates an existing procurement portal preference configuration. This
    # operation can modify settings for e-invoice delivery and purchase
    # order retrieval.
    json_operation put_procurement_portal_preference, "PutProcurementPortalPreference", ::AWS::Invoicing::PutProcurementPortalPreferenceRequest, ::AWS::Invoicing::PutProcurementPortalPreferenceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # ***This feature API is subject to changing at any time. For more
    # information, see the [Amazon Web Services Service
    # Terms](https://aws.amazon.com/service-terms/) (Betas and Previews).***
    #
    # Sends a validation request for a procurement portal preference. This
    # operation initiates the validation process by issuing a validation
    # code that confirms ownership and connectivity of the configured
    # procurement portal endpoint. Use `VerifyProcurementPortalValidation`
    # to submit the received code and complete validation.
    json_operation send_procurement_portal_validation, "SendProcurementPortalValidation", ::AWS::Invoicing::SendProcurementPortalValidationRequest, ::AWS::Invoicing::SendProcurementPortalValidationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Adds a tag to a resource.
    json_operation tag_resource, "TagResource", ::AWS::Invoicing::TagResourceRequest, ::AWS::Invoicing::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Removes a tag from a resource.
    json_operation untag_resource, "UntagResource", ::AWS::Invoicing::UntagResourceRequest, ::AWS::Invoicing::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # You can update the invoice unit configuration at any time, and Amazon
    # Web Services will use the latest configuration at the end of the
    # month.
    json_operation update_invoice_unit, "UpdateInvoiceUnit", ::AWS::Invoicing::UpdateInvoiceUnitRequest, ::AWS::Invoicing::UpdateInvoiceUnitResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # ***This feature API is subject to changing at any time. For more
    # information, see the [Amazon Web Services Service
    # Terms](https://aws.amazon.com/service-terms/) (Betas and Previews).***
    #
    # Updates the status of a procurement portal preference, including the
    # activation state of e-invoice delivery and purchase order retrieval
    # features.
    json_operation update_procurement_portal_preference_status, "UpdateProcurementPortalPreferenceStatus", ::AWS::Invoicing::UpdateProcurementPortalPreferenceStatusRequest, ::AWS::Invoicing::UpdateProcurementPortalPreferenceStatusResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # ***This feature API is subject to changing at any time. For more
    # information, see the [Amazon Web Services Service
    # Terms](https://aws.amazon.com/service-terms/) (Betas and Previews).***
    #
    # Submits a validation code to complete the validation of a procurement
    # portal preference. Use this operation after calling
    # `SendProcurementPortalValidation` to confirm ownership and
    # connectivity of the configured procurement portal endpoint.
    json_operation verify_procurement_portal_validation, "VerifyProcurementPortalValidation", ::AWS::Invoicing::VerifyProcurementPortalValidationRequest, ::AWS::Invoicing::VerifyProcurementPortalValidationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    def list_invoice_summaries_pages(input : ListInvoiceSummariesRequest) : ::Iterator(ListInvoiceSummariesResponse)
      Paginators::ListInvoiceSummaries.new(self, input)
    end

    define_kwargs_overload(:list_invoice_summaries_pages, ListInvoiceSummariesRequest, ::Iterator(ListInvoiceSummariesResponse))

    def list_invoice_summaries_each_item(input : ListInvoiceSummariesRequest) : ::Iterator(InvoiceSummary)
      list_invoice_summaries_pages(input).flat_map do |page|
        page.invoice_summaries || ::Array(InvoiceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_invoice_summaries_each_item, ListInvoiceSummariesRequest, ::Iterator(InvoiceSummary))

    def list_invoice_units_pages(input : ListInvoiceUnitsRequest) : ::Iterator(ListInvoiceUnitsResponse)
      Paginators::ListInvoiceUnits.new(self, input)
    end

    define_kwargs_overload(:list_invoice_units_pages, ListInvoiceUnitsRequest, ::Iterator(ListInvoiceUnitsResponse))

    def list_invoice_units_each_item(input : ListInvoiceUnitsRequest) : ::Iterator(InvoiceUnit)
      list_invoice_units_pages(input).flat_map do |page|
        page.invoice_units || ::Array(InvoiceUnit?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_invoice_units_each_item, ListInvoiceUnitsRequest, ::Iterator(InvoiceUnit))

    def list_procurement_portal_preferences_pages(input : ListProcurementPortalPreferencesRequest) : ::Iterator(ListProcurementPortalPreferencesResponse)
      Paginators::ListProcurementPortalPreferences.new(self, input)
    end

    define_kwargs_overload(:list_procurement_portal_preferences_pages, ListProcurementPortalPreferencesRequest, ::Iterator(ListProcurementPortalPreferencesResponse))

    def list_procurement_portal_preferences_each_item(input : ListProcurementPortalPreferencesRequest) : ::Iterator(ProcurementPortalPreferenceSummary)
      list_procurement_portal_preferences_pages(input).flat_map do |page|
        page.procurement_portal_preferences || ::Array(ProcurementPortalPreferenceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_procurement_portal_preferences_each_item, ListProcurementPortalPreferencesRequest, ::Iterator(ProcurementPortalPreferenceSummary))

    def list_procurement_portals_pages(input : ListProcurementPortalsRequest) : ::Iterator(ListProcurementPortalsResponse)
      Paginators::ListProcurementPortals.new(self, input)
    end

    define_kwargs_overload(:list_procurement_portals_pages, ListProcurementPortalsRequest, ::Iterator(ListProcurementPortalsResponse))

    def list_procurement_portals_each_item(input : ListProcurementPortalsRequest) : ::Iterator(ProcurementPortal)
      list_procurement_portals_pages(input).flat_map do |page|
        page.procurement_portals || ::Array(ProcurementPortal?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_procurement_portals_each_item, ListProcurementPortalsRequest, ::Iterator(ProcurementPortal))

    def list_procurement_portal_suppliers_pages(input : ListProcurementPortalSuppliersRequest) : ::Iterator(ListProcurementPortalSuppliersResponse)
      Paginators::ListProcurementPortalSuppliers.new(self, input)
    end

    define_kwargs_overload(:list_procurement_portal_suppliers_pages, ListProcurementPortalSuppliersRequest, ::Iterator(ListProcurementPortalSuppliersResponse))

    def list_procurement_portal_suppliers_each_item(input : ListProcurementPortalSuppliersRequest) : ::Iterator(ProcurementPortalSupplier)
      list_procurement_portal_suppliers_pages(input).flat_map do |page|
        page.procurement_portal_suppliers || ::Array(ProcurementPortalSupplier?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_procurement_portal_suppliers_each_item, ListProcurementPortalSuppliersRequest, ::Iterator(ProcurementPortalSupplier))
    OPERATIONS = {
      {name: :batch_get_invoice_profile, input: BatchGetInvoiceProfileRequest, output: BatchGetInvoiceProfileResponse, kind: :request},
      {name: :create_invoice_unit, input: CreateInvoiceUnitRequest, output: CreateInvoiceUnitResponse, kind: :request},
      {name: :create_procurement_portal_preference, input: CreateProcurementPortalPreferenceRequest, output: CreateProcurementPortalPreferenceResponse, kind: :request},
      {name: :delete_invoice_unit, input: DeleteInvoiceUnitRequest, output: DeleteInvoiceUnitResponse, kind: :request},
      {name: :delete_procurement_portal_preference, input: DeleteProcurementPortalPreferenceRequest, output: DeleteProcurementPortalPreferenceResponse, kind: :request},
      {name: :get_einvoice_document, input: GetEinvoiceDocumentRequest, output: GetEinvoiceDocumentResponse, kind: :request},
      {name: :get_invoice_pdf, input: GetInvoicePDFRequest, output: GetInvoicePDFResponse, kind: :request},
      {name: :get_invoice_unit, input: GetInvoiceUnitRequest, output: GetInvoiceUnitResponse, kind: :request},
      {name: :get_procurement_portal_preference, input: GetProcurementPortalPreferenceRequest, output: GetProcurementPortalPreferenceResponse, kind: :request},
      {name: :list_invoice_summaries, input: ListInvoiceSummariesRequest, output: ListInvoiceSummariesResponse, kind: :request},
      {name: :list_invoice_units, input: ListInvoiceUnitsRequest, output: ListInvoiceUnitsResponse, kind: :request},
      {name: :list_procurement_portal_preferences, input: ListProcurementPortalPreferencesRequest, output: ListProcurementPortalPreferencesResponse, kind: :request},
      {name: :list_procurement_portals, input: ListProcurementPortalsRequest, output: ListProcurementPortalsResponse, kind: :request},
      {name: :list_procurement_portal_suppliers, input: ListProcurementPortalSuppliersRequest, output: ListProcurementPortalSuppliersResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_procurement_portal_preference, input: PutProcurementPortalPreferenceRequest, output: PutProcurementPortalPreferenceResponse, kind: :request},
      {name: :send_procurement_portal_validation, input: SendProcurementPortalValidationRequest, output: SendProcurementPortalValidationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_invoice_unit, input: UpdateInvoiceUnitRequest, output: UpdateInvoiceUnitResponse, kind: :request},
      {name: :update_procurement_portal_preference_status, input: UpdateProcurementPortalPreferenceStatusRequest, output: UpdateProcurementPortalPreferenceStatusResponse, kind: :request},
      {name: :verify_procurement_portal_validation, input: VerifyProcurementPortalValidationRequest, output: VerifyProcurementPortalValidationResponse, kind: :request},
    }
  end
end
