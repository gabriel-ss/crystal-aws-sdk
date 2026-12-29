require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Invoicing
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # You don't have sufficient access to perform this action.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # You don't have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Details about how the total amount was calculated and categorized.
  class AmountBreakdown
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total of a set of the breakdown.
    member sub_total_amount : ::String, "SubTotalAmount"

    # The discounted amount.
    member discounts : AWS::Invoicing::DiscountsBreakdown, "Discounts"

    # The tax amount.
    member taxes : AWS::Invoicing::TaxesBreakdown, "Taxes"

    # The fee amount.
    member fees : AWS::Invoicing::FeesBreakdown, "Fees"

    define_shape_methods
  end

  class BatchGetInvoiceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Retrieves the corresponding invoice profile data for these account
    # IDs.
    member account_ids : ::Array(::String), "AccountIds", required: true

    define_shape_methods
  end

  class BatchGetInvoiceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of invoice profiles corresponding to the requested accounts.
    member profiles : ::Array(AWS::Invoicing::InvoiceProfile), "Profiles"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profiles="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::BillType, BillType,
    {Anniversary, "ANNIVERSARY", ""},
    {Purchase, "PURCHASE", ""},
    {Refund, "REFUND", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::BillingEntity, BillingEntity,
    {Aws, "AWS", ""},
    {AwsMarketplace, "AWS_MARKETPLACE", ""},
  )

  # The billing period for which you want to retrieve invoice-related
  # documents.
  class BillingPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The billing period month.
    member month : ::Int32, "Month", required: true

    # **Required.**
    # The billing period year.
    member year : ::Int32, "Year", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::BuyerDomain, BuyerDomain,
    {Networkid, "NetworkID", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The identifier of the resource that caused the conflict.
    member resource_id : ::String, "resourceId"

    # The type of resource that caused the conflict.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request could not be completed due to a conflict with the current
  # state of the resource. This exception occurs when a concurrent
  # modification is detected during an update operation, or when attempting
  # to create a resource that already exists.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::ConnectionTestingMethod, ConnectionTestingMethod,
    {ProdEnvDollarTest, "PROD_ENV_DOLLAR_TEST", ""},
    {TestEnvReplayTest, "TEST_ENV_REPLAY_TEST", ""},
  )

  # Represents contact information for a person or role associated with the
  # procurement portal preference.
  class Contact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the contact person or role.
    member name : ::String, "Name"

    # The email address of the contact person or role.
    member email : ::String, "Email"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateInvoiceUnitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the invoice unit that is shown on the generated
    # invoice. This can't be changed once it is set. To change this name,
    # you must delete the invoice unit recreate.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Web Services account ID chosen to be the receiver of an
    # invoice unit. All invoices generated for that invoice unit will be
    # sent to this account ID.
    member invoice_receiver : ::String, "InvoiceReceiver", required: true

    # The invoice unit's description. This can be changed at a later time.
    member description : ::String, "Description"

    # Whether the invoice unit based tax inheritance is/ should be enabled
    # or disabled.
    member tax_inheritance_disabled : ::Bool, "TaxInheritanceDisabled"

    # **Required.**
    # The `InvoiceUnitRule` object used to create invoice units.
    member rule : AWS::Invoicing::InvoiceUnitRule, "Rule", required: true

    # The tag structure that contains a tag key and value.
    member resource_tags : ::Array(AWS::Invoicing::ResourceTag), "ResourceTags"

    # A unique, case-sensitive identifier that you provide to ensure
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateInvoiceUnitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN to identify an invoice unit. This information can't be
    # modified or deleted.
    member invoice_unit_arn : ::String, "InvoiceUnitArn"

    define_shape_methods
  end

  class CreateProcurementPortalPreferenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the procurement portal. Valid values:
    #
    # - `SAP_BUSINESS_NETWORK`: Deliver e-invoices to SAP Business Network.
    # - `COUPA`: Deliver e-invoices to Coupa.
    # - `CUSTOM`: Receive an Amazon EventBridge event for each matching
    #   e-invoice instead of delivering e-invoices to a procurement portal.
    #   After you create the preference, Amazon Web Services sends one test
    #   event with the e-invoice ID `TEST-EINVOICE`.
    member procurement_portal_name : (AWS::Invoicing::ProcurementPortalName | ::String), "ProcurementPortalName", converter: AWS::Invoicing::Converters::ProcurementPortalName, required: true

    # **Required.**
    # The domain identifier for the buyer in the procurement portal. For a
    # `CUSTOM` preference, this is a placeholder. Set it to `NetworkID`.
    member buyer_domain : (AWS::Invoicing::BuyerDomain | ::String), "BuyerDomain", converter: AWS::Invoicing::Converters::BuyerDomain, required: true

    # **Required.**
    # The unique identifier for the buyer in the procurement portal. For a
    # `CUSTOM` preference, specify a label of your choice, without spaces.
    member buyer_identifier : ::String, "BuyerIdentifier", required: true

    # The production email address that receives customer invoices for Zip.
    member einvoice_delivery_email : ::String, "EinvoiceDeliveryEmail"

    # **Required.**
    # The domain identifier for the supplier in the procurement portal. For
    # a `CUSTOM` preference, this is a placeholder. Set it to `NetworkID`.
    member supplier_domain : (AWS::Invoicing::SupplierDomain | ::String), "SupplierDomain", converter: AWS::Invoicing::Converters::SupplierDomain, required: true

    # **Required.**
    # Specifies the supplier identifier in the procurement portal. The value
    # depends on the portal:
    #
    # - For Coupa, specify a free-form value.
    # - For `CUSTOM`, this is a placeholder. Set it to `AWS`.
    # - For all other portals, call `ListProcurementPortals` to get the
    #   portal identifier, and then call `ListProcurementPortalSuppliers`.
    #   Use the exact `SupplierIdentifier` that the operation returns for
    #   the appropriate environment.
    member supplier_identifier : ::String, "SupplierIdentifier", required: true

    member selector : AWS::Invoicing::ProcurementPortalPreferenceSelector, "Selector"

    # The shared secret or authentication credential used to establish
    # secure communication with the procurement portal. This value must be
    # encrypted at rest. Not supported for a `CUSTOM` preference.
    member procurement_portal_shared_secret : ::String, "ProcurementPortalSharedSecret"

    # The endpoint URL where e-invoices will be delivered to the procurement
    # portal. Must be a valid HTTPS URL. Not supported for a `CUSTOM`
    # preference.
    member procurement_portal_instance_endpoint : ::String, "ProcurementPortalInstanceEndpoint"

    # Configuration settings for the test environment of the procurement
    # portal. Includes test credentials and endpoints that are used for
    # validation before production deployment. Not supported for a `CUSTOM`
    # preference.
    member test_env_preference : AWS::Invoicing::TestEnvPreferenceInput, "TestEnvPreference"

    # **Required.**
    # Indicates whether e-invoice delivery is enabled for this procurement
    # portal preference. Set to true to enable e-invoice delivery, false to
    # disable. A `CUSTOM` preference sends events only when this is `true`.
    member einvoice_delivery_enabled : ::Bool, "EinvoiceDeliveryEnabled", required: true

    # Specifies the e-invoice delivery configuration including document
    # types, attachment types, and customization settings for the portal.
    member einvoice_delivery_preference : AWS::Invoicing::EinvoiceDeliveryPreference, "EinvoiceDeliveryPreference"

    # **Required.**
    # Indicates whether purchase order retrieval is enabled for this
    # procurement portal preference. Set to true to enable PO retrieval,
    # false to disable. Must be `false` for a `CUSTOM` preference.
    member purchase_order_retrieval_enabled : ::Bool, "PurchaseOrderRetrievalEnabled", required: true

    # Specifies whether Amazon Web Services Marketplace PunchOut is enabled
    # for this procurement portal connection. The default value is false.
    member marketplace_punch_out_enabled : ::Bool, "MarketplacePunchOutEnabled"

    # The configuration for Amazon Web Services Marketplace PunchOut. This
    # member is required for Coupa when `MarketplacePunchOutEnabled` is
    # `true`.
    member marketplace_punch_out_preference : AWS::Invoicing::MarketplacePunchOutPreference, "MarketplacePunchOutPreference"

    # List of contact information for portal administrators and technical
    # contacts responsible for the e-invoice integration. Specify exactly
    # one contact when `EinvoiceDeliveryEnabled` or
    # `PurchaseOrderRetrievalEnabled` is `true`, for every procurement
    # portal except `CUSTOM`. For a `CUSTOM` preference, omit this member.
    member contacts : ::Array(AWS::Invoicing::Contact), "Contacts"

    # The tags to apply to this procurement portal preference resource. Each
    # tag consists of a key and an optional value.
    member resource_tags : ::Array(AWS::Invoicing::ResourceTag), "ResourceTags"

    # A unique, case-sensitive identifier that you provide to ensure
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " procurement_portal_name="
      @procurement_portal_name.inspect(io)
      io << ", buyer_domain="
      @buyer_domain.inspect(io)
      io << ", buyer_identifier="
      @buyer_identifier.inspect(io)
      io << ", einvoice_delivery_email="
      io << "[REDACTED]"
      io << ", supplier_domain="
      @supplier_domain.inspect(io)
      io << ", supplier_identifier="
      @supplier_identifier.inspect(io)
      io << ", selector="
      @selector.inspect(io)
      io << ", procurement_portal_shared_secret="
      io << "[REDACTED]"
      io << ", procurement_portal_instance_endpoint="
      @procurement_portal_instance_endpoint.inspect(io)
      io << ", test_env_preference="
      io << "[REDACTED]"
      io << ", einvoice_delivery_enabled="
      @einvoice_delivery_enabled.inspect(io)
      io << ", einvoice_delivery_preference="
      @einvoice_delivery_preference.inspect(io)
      io << ", purchase_order_retrieval_enabled="
      @purchase_order_retrieval_enabled.inspect(io)
      io << ", marketplace_punch_out_enabled="
      @marketplace_punch_out_enabled.inspect(io)
      io << ", marketplace_punch_out_preference="
      @marketplace_punch_out_preference.inspect(io)
      io << ", contacts="
      io << "[REDACTED]"
      io << ", resource_tags="
      @resource_tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateProcurementPortalPreferenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the created procurement portal
    # preference.
    member procurement_portal_preference_arn : ::String, "ProcurementPortalPreferenceArn", required: true

    define_shape_methods
  end

  # The details of currency exchange.
  class CurrencyExchangeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exchange source currency.
    member source_currency_code : ::String, "SourceCurrencyCode"

    # The exchange target currency.
    member target_currency_code : ::String, "TargetCurrencyCode"

    # The currency exchange rate.
    member rate : ::String, "Rate"

    define_shape_methods
  end

  # The time period that you want invoice-related documents for.
  class DateInterval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The beginning of the time period that you want invoice-related
    # documents for. The start date is inclusive. For example, if `start` is
    # `2019-01-01`, AWS retrieves invoices starting at `2019-01-01` up to
    # the end date.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time period that you want invoice-related documents
    # for. The end date is exclusive. For example, if `end` is `2019-01-10`,
    # Amazon Web Services retrieves invoice-related documents from the start
    # date up to, but not including, `2018-01-10`.
    member end_date : ::Time, "EndDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class DeleteInvoiceUnitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN to identify an invoice unit. This information can't be
    # modified or deleted.
    member invoice_unit_arn : ::String, "InvoiceUnitArn", required: true

    # A unique, case-sensitive identifier that you provide to ensure
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteInvoiceUnitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN to identify an invoice unit. This information can't be
    # modified or deleted.
    member invoice_unit_arn : ::String, "InvoiceUnitArn"

    define_shape_methods
  end

  class DeleteProcurementPortalPreferenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the procurement portal preference to
    # delete.
    member procurement_portal_preference_arn : ::String, "ProcurementPortalPreferenceArn", required: true

    # A unique, case-sensitive identifier that you provide to ensure
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteProcurementPortalPreferenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted procurement portal
    # preference.
    member procurement_portal_preference_arn : ::String, "ProcurementPortalPreferenceArn", required: true

    define_shape_methods
  end

  # The discounts details.
  class DiscountsBreakdown
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of discounts information.
    member breakdown : ::Array(AWS::Invoicing::DiscountsBreakdownAmount), "Breakdown"

    # The discount's total amount.
    member total_amount : ::String, "TotalAmount"

    define_shape_methods
  end

  # The discounted amount.
  class DiscountsBreakdownAmount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of discounts information.
    member description : ::String, "Description"

    # The discounted amount.
    member amount : ::String, "Amount"

    # The details for the discount rate..
    member rate : ::String, "Rate"

    define_shape_methods
  end

  # The standard format of an e-invoice document.
  ::AWS::Core.define_aws_enum(::AWS::Invoicing::DocumentFormat, DocumentFormat,
    {Ubl21, "UBL_2_1", "OASIS Universal Business Language (UBL) 2.1."},
    {Cxml12, "CXML_1_2", "Commerce eXtensible Markup Language (cXML) 1.2."},
  )

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::EinvoiceDeliveryAttachmentType, EinvoiceDeliveryAttachmentType,
    {InvoicePdf, "INVOICE_PDF", ""},
    {RfpPdf, "RFP_PDF", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::EinvoiceDeliveryDocumentType, EinvoiceDeliveryDocumentType,
    {AwsCloudInvoice, "AWS_CLOUD_INVOICE", ""},
    {AwsCloudCreditMemo, "AWS_CLOUD_CREDIT_MEMO", ""},
    {AwsMarketplaceInvoice, "AWS_MARKETPLACE_INVOICE", ""},
    {AwsMarketplaceCreditMemo, "AWS_MARKETPLACE_CREDIT_MEMO", ""},
    {AwsRequestForPayment, "AWS_REQUEST_FOR_PAYMENT", ""},
  )

  # Specifies the preferences for e-invoice delivery, including document
  # types, attachment types, and customization settings.
  class EinvoiceDeliveryPreference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The types of e-invoice documents to be delivered. A `CUSTOM`
    # preference doesn't support `AWS_REQUEST_FOR_PAYMENT`.
    member einvoice_delivery_document_types : ::Array((AWS::Invoicing::EinvoiceDeliveryDocumentType | ::String)), "EinvoiceDeliveryDocumentTypes", converter: ::JSON::ArrayConverter(AWS::Invoicing::Converters::EinvoiceDeliveryDocumentType), required: true

    # **Required.**
    # The communication protocol to use for e-invoice delivery. The value
    # depends on the portal:
    #
    # - For Zip, use Universal Business Language (`UBL`).
    # - For `CUSTOM`, this is a placeholder. Set it to `CXML`.
    # - For all other procurement portals, use commerce eXtensible Markup
    #   Language (cXML).
    member protocol : (AWS::Invoicing::Protocol | ::String), "Protocol", converter: AWS::Invoicing::Converters::Protocol, required: true

    # **Required.**
    # The sources of purchase order data to use for e-invoice generation and
    # delivery. A `CUSTOM` preference doesn't support an entry for
    # `AWS_REQUEST_FOR_PAYMENT`.
    member purchase_order_data_sources : ::Array(AWS::Invoicing::PurchaseOrderDataSource), "PurchaseOrderDataSources", required: true

    # **Required.**
    # The method to use for testing the connection to the procurement
    # portal. For a `CUSTOM` preference, this is a placeholder. Set it to
    # `PROD_ENV_DOLLAR_TEST`; `TEST_ENV_REPLAY_TEST` isn't supported. Amazon
    # Web Services sends one test event with the e-invoice ID
    # `TEST-EINVOICE` instead.
    member connection_testing_method : (AWS::Invoicing::ConnectionTestingMethod | ::String), "ConnectionTestingMethod", converter: AWS::Invoicing::Converters::ConnectionTestingMethod, required: true

    # **Required.**
    # The date when e-invoice delivery should be activated for this
    # preference.
    member einvoice_delivery_activation_date : ::Time, "EinvoiceDeliveryActivationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The types of attachments to include with the e-invoice delivery. Not
    # supported for a `CUSTOM` preference.
    member einvoice_delivery_attachment_types : ::Array((AWS::Invoicing::EinvoiceDeliveryAttachmentType | ::String)), "EinvoiceDeliveryAttachmentTypes", converter: ::JSON::ArrayConverter(AWS::Invoicing::Converters::EinvoiceDeliveryAttachmentType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::EinvoiceDeliveryStatus, EinvoiceDeliveryStatus,
    {Delivered, "DELIVERED", ""},
    {NotDelivered, "NOT_DELIVERED", ""},
  )

  # The organization name providing Amazon Web Services services.
  class Entity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the entity that issues the Amazon Web Services invoice.
    member invoicing_entity : ::String, "InvoicingEntity"

    # Helps you identify whether your invoices are for Amazon Web Services
    # Marketplace or for purchases of other Amazon Web Services services.
    member billing_entity : (AWS::Invoicing::BillingEntity | ::String), "BillingEntity", converter: AWS::Invoicing::Converters::BillingEntity

    define_shape_methods
  end

  # Contains the default feature configuration settings for a procurement
  # portal.
  class FeatureConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The invoice configuration settings for the procurement portal.
    member invoice_configuration : AWS::Invoicing::InvoiceConfiguration, "InvoiceConfiguration"

    define_shape_methods
  end

  # The details of fees.
  class FeesBreakdown
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of fees information.
    member breakdown : ::Array(AWS::Invoicing::FeesBreakdownAmount), "Breakdown"

    # The total amount of fees.
    member total_amount : ::String, "TotalAmount"

    define_shape_methods
  end

  # The fee amount.
  class FeesBreakdownAmount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of fees information.
    member description : ::String, "Description"

    # The fee amount.
    member amount : ::String, "Amount"

    # Details about the rate amount.
    member rate : ::String, "Rate"

    define_shape_methods
  end

  # An optional input to the list API. If multiple filters are specified,
  # the returned list will be a configuration that match all of the provided
  # filters. Supported filter types are `InvoiceReceivers`, `Names`, and
  # `Accounts`.
  class Filters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional input to the list API. You can specify a list of invoice
    # unit names inside filters to return invoice units that match only the
    # specified invoice unit names. If multiple names are provided, the
    # result is an `OR` condition (match any) of the specified invoice unit
    # names.
    member names : ::Array(::String), "Names"

    # You can specify a list of Amazon Web Services account IDs inside
    # filters to return invoice units that match only the specified
    # accounts. If multiple accounts are provided, the result is an `OR`
    # condition (match any) of the specified accounts. This filter only
    # matches the specified accounts on the invoice receivers of the invoice
    # units.
    member invoice_receivers : ::Array(::String), "InvoiceReceivers"

    # You can specify a list of Amazon Web Services account IDs inside
    # filters to return invoice units that match only the specified
    # accounts. If multiple accounts are provided, the result is an `OR`
    # condition (match any) of the specified accounts. The specified account
    # IDs are matched with either the receiver or the linked accounts in the
    # rules.
    member accounts : ::Array(::String), "Accounts"

    # A list of Amazon Web Services account IDs used to filter invoice
    # units. These are payer accounts from other Organizations that have
    # delegated their billing responsibility to the receiver account through
    # the billing transfer feature.
    member bill_source_accounts : ::Array(::String), "BillSourceAccounts"

    define_shape_methods
  end

  class GetEinvoiceDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the e-invoice to get the document for.
    member einvoice_id : ::String, "EinvoiceId", required: true

    # **Required.**
    # The standard format to return the e-invoice document in.
    member document_format : (AWS::Invoicing::DocumentFormat | ::String), "DocumentFormat", converter: AWS::Invoicing::Converters::DocumentFormat, required: true

    define_shape_methods
  end

  class GetEinvoiceDocumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the e-invoice that the document was generated for.
    member einvoice_id : ::String, "EinvoiceId", required: true

    # **Required.**
    # The standard format that the document was generated in.
    member document_format : (AWS::Invoicing::DocumentFormat | ::String), "DocumentFormat", converter: AWS::Invoicing::Converters::DocumentFormat, required: true

    # **Required.**
    # The e-invoice document, as an XML string in the requested format.
    member document : ::String, "Document", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " einvoice_id="
      @einvoice_id.inspect(io)
      io << ", document_format="
      @document_format.inspect(io)
      io << ", document="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetInvoicePDFRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Your unique invoice ID.
    member invoice_id : ::String, "InvoiceId", required: true

    define_shape_methods
  end

  class GetInvoicePDFResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The invoice document and supplemental documents associated with the
    # invoice.
    member invoice_pdf : AWS::Invoicing::InvoicePDF, "InvoicePDF"

    define_shape_methods
  end

  class GetInvoiceUnitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN to identify an invoice unit. This information can't be
    # modified or deleted.
    member invoice_unit_arn : ::String, "InvoiceUnitArn", required: true

    # The state of an invoice unit at a specified time. You can see legacy
    # invoice units that are currently deleted if the `AsOf` time is set to
    # before it was deleted. If an `AsOf` is not provided, the default value
    # is the current time.
    member as_of : ::Time, "AsOf", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetInvoiceUnitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN to identify an invoice unit. This information can't be
    # modified or deleted.
    member invoice_unit_arn : ::String, "InvoiceUnitArn"

    # The Amazon Web Services account ID chosen to be the receiver of an
    # invoice unit. All invoices generated for that invoice unit will be
    # sent to this account ID.
    member invoice_receiver : ::String, "InvoiceReceiver"

    # The unique name of the invoice unit that is shown on the generated
    # invoice.
    member name : ::String, "Name"

    # The assigned description for an invoice unit.
    member description : ::String, "Description"

    # Whether the invoice unit based tax inheritance is/ should be enabled
    # or disabled.
    member tax_inheritance_disabled : ::Bool, "TaxInheritanceDisabled"

    member rule : AWS::Invoicing::InvoiceUnitRule, "Rule"

    # The most recent date the invoice unit response was updated.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetProcurementPortalPreferenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the procurement portal preference to
    # retrieve.
    member procurement_portal_preference_arn : ::String, "ProcurementPortalPreferenceArn", required: true

    define_shape_methods
  end

  class GetProcurementPortalPreferenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed configuration of the requested procurement portal
    # preference.
    member procurement_portal_preference : AWS::Invoicing::ProcurementPortalPreference, "ProcurementPortalPreference", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " procurement_portal_preference="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The processing request failed because of an unknown error, exception,
    # or failure.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    member message : ::String, "message"

    define_shape_methods
  end

  # The processing request failed because of an unknown error, exception, or
  # failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Specifies the supported document types and attachment types for invoice
  # delivery to a procurement portal.
  class InvoiceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The e-invoice document types supported by the procurement portal.
    member document_types : ::Array((AWS::Invoicing::EinvoiceDeliveryDocumentType | ::String)), "DocumentTypes", converter: ::JSON::ArrayConverter(AWS::Invoicing::Converters::EinvoiceDeliveryDocumentType)

    # The attachment types supported by the procurement portal for e-invoice
    # delivery.
    member attachment_types : ::Array((AWS::Invoicing::EinvoiceDeliveryAttachmentType | ::String)), "AttachmentTypes", converter: ::JSON::ArrayConverter(AWS::Invoicing::Converters::EinvoiceDeliveryAttachmentType)

    define_shape_methods
  end

  # The amount charged after taxes, in the preferred currency.
  class InvoiceCurrencyAmount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The invoice currency amount.
    member total_amount : ::String, "TotalAmount"

    # Details about the invoice total amount before tax.
    member total_amount_before_tax : ::String, "TotalAmountBeforeTax"

    # The currency dominion of the invoice document.
    member currency_code : ::String, "CurrencyCode"

    # Details about the invoice currency amount.
    member amount_breakdown : AWS::Invoicing::AmountBreakdown, "AmountBreakdown"

    # The details of currency exchange.
    member currency_exchange_details : AWS::Invoicing::CurrencyExchangeDetails, "CurrencyExchangeDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::InvoiceFrequency, InvoiceFrequency,
    {OneTime, "ONE_TIME", ""},
    {Recurring, "RECURRING", ""},
  )

  # Invoice document data.
  class InvoicePDF
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Your unique invoice ID.
    member invoice_id : ::String, "InvoiceId"

    # The pre-signed URL to download the invoice document.
    member document_url : ::String, "DocumentUrl"

    # The pre-signed URL expiration date of the invoice document.
    member document_url_expiration_date : ::Time, "DocumentUrlExpirationDate", converter: AWS::JSON::EpochSecondsConverter

    # List of supplemental documents associated with the invoice.
    member supplemental_documents : ::Array(AWS::Invoicing::SupplementalDocument), "SupplementalDocuments"

    define_shape_methods
  end

  # Contains high-level information about the invoice receiver.
  class InvoiceProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account ID the invoice profile is generated for.
    member account_id : ::String, "AccountId"

    # The name of the person receiving the invoice profile.
    member receiver_name : ::String, "ReceiverName"

    # The address of the receiver that will be printed on the invoice.
    member receiver_address : AWS::Invoicing::ReceiverAddress, "ReceiverAddress"

    # The email address for the invoice profile receiver.
    member receiver_email : ::String, "ReceiverEmail"

    # This specifies the issuing entity of the invoice.
    member issuer : ::String, "Issuer"

    # Your Tax Registration Number (TRN) information.
    member tax_registration_number : ::String, "TaxRegistrationNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", receiver_name="
      @receiver_name.inspect(io)
      io << ", receiver_address="
      io << "[REDACTED]"
      io << ", receiver_email="
      io << "[REDACTED]"
      io << ", issuer="
      @issuer.inspect(io)
      io << ", tax_registration_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Filters for your invoice summaries.
  class InvoiceSummariesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date range for invoice summary retrieval.
    member time_interval : AWS::Invoicing::DateInterval, "TimeInterval"

    # The billing period associated with the invoice documents.
    member billing_period : AWS::Invoicing::BillingPeriod, "BillingPeriod"

    # The name of the entity that issues the Amazon Web Services invoice.
    member invoicing_entity : ::String, "InvoicingEntity"

    # The role of the invoice receiver to filter by.
    #
    # **Note:**
    #
    # When `ReceiverRole` is specified:
    #
    # - Data is available starting `2025-06-01`. Queries for periods before
    #   `2025-06-01` return a validation error.
    # - `TimeInterval` supports a time interval of up to 5 years. Without
    #   `ReceiverRole`, `TimeInterval` is limited to one month.
    member receiver_role : (AWS::Invoicing::ReceiverRole | ::String), "ReceiverRole", converter: AWS::Invoicing::Converters::ReceiverRole

    define_shape_methods
  end

  # Specifies the invoice summary.
  class InvoiceSummariesSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The query identifier type (`INVOICE_ID` or `ACCOUNT_ID`).
    member resource_type : (AWS::Invoicing::ListInvoiceSummariesResourceType | ::String), "ResourceType", converter: AWS::Invoicing::Converters::ListInvoiceSummariesResourceType, required: true

    # **Required.**
    # The value of the query identifier.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # The invoice that the API retrieved.
  class InvoiceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID.
    member account_id : ::String, "AccountId"

    # The invoice ID.
    member invoice_id : ::String, "InvoiceId"

    # The issued date of the invoice.
    member issued_date : ::Time, "IssuedDate", converter: AWS::JSON::EpochSecondsConverter

    # The invoice due date.
    member due_date : ::Time, "DueDate", converter: AWS::JSON::EpochSecondsConverter

    # The list of Amazon Web Services account IDs that are the bill source
    # of the invoice. Currently, only a single bill source account is
    # returned.
    member bill_source_accounts : ::Array(::String), "BillSourceAccounts"

    # The total number of accounts that are the bill source of the invoice.
    member bill_source_accounts_total_count : ::Int32, "BillSourceAccountsTotalCount"

    # The role of the invoice receiver.
    member receiver_role : (AWS::Invoicing::ReceiverRole | ::String), "ReceiverRole", converter: AWS::Invoicing::Converters::ReceiverRole

    # The organization name providing Amazon Web Services services.
    member entity : AWS::Invoicing::Entity, "Entity"

    # The billing period of the invoice-related document.
    member billing_period : AWS::Invoicing::BillingPeriod, "BillingPeriod"

    # The frequency of the invoice.
    member invoice_frequency : (AWS::Invoicing::InvoiceFrequency | ::String), "InvoiceFrequency", converter: AWS::Invoicing::Converters::InvoiceFrequency

    # The type of the bill.
    member bill_type : (AWS::Invoicing::BillType | ::String), "BillType", converter: AWS::Invoicing::Converters::BillType

    # The type of invoice.
    member invoice_type : (AWS::Invoicing::InvoiceType | ::String), "InvoiceType", converter: AWS::Invoicing::Converters::InvoiceType

    # The commercial invoice ID. This is only applicable for tax invoices
    # and identifies the associated commercial invoice.
    member commercial_invoice_id : ::String, "CommercialInvoiceId"

    # The initial or original invoice ID.
    member original_invoice_id : ::String, "OriginalInvoiceId"

    # The purchase order number associated to the invoice.
    member purchase_order_number : ::String, "PurchaseOrderNumber"

    # The e-invoice delivery status.
    member einvoice_delivery_status : (AWS::Invoicing::EinvoiceDeliveryStatus | ::String), "EinvoiceDeliveryStatus", converter: AWS::Invoicing::Converters::EinvoiceDeliveryStatus

    # The current status of an invoice as reported to the tax authority.
    # This captures scenarios where an invoice may be cancelled after
    # issuance.
    member tax_authority_status : (AWS::Invoicing::TaxAuthorityStatus | ::String), "TaxAuthorityStatus", converter: AWS::Invoicing::Converters::TaxAuthorityStatus

    # The summary with the product and service currency.
    member base_currency_amount : AWS::Invoicing::InvoiceCurrencyAmount, "BaseCurrencyAmount"

    # The summary with the tax currency.
    member tax_currency_amount : AWS::Invoicing::InvoiceCurrencyAmount, "TaxCurrencyAmount"

    # The summary with the customer configured currency.
    member payment_currency_amount : AWS::Invoicing::InvoiceCurrencyAmount, "PaymentCurrencyAmount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::InvoiceType, InvoiceType,
    {Invoice, "INVOICE", ""},
    {CreditMemo, "CREDIT_MEMO", ""},
    {PaymentReceipt, "PAYMENT_RECEIPT", ""},
    {SettlementStatement, "SETTLEMENT_STATEMENT", ""},
    {SettlementStatementCredit, "SETTLEMENT_STATEMENT_CREDIT", ""},
  )

  # An invoice unit is a set of mutually exclusive accounts that correspond
  # to your business entity. Invoice units allow you separate Amazon Web
  # Services account costs and configures your invoice for each business
  # entity going forward.
  class InvoiceUnit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN to identify an invoice unit. This information can't be modified or
    # deleted.
    member invoice_unit_arn : ::String, "InvoiceUnitArn"

    # The account that receives invoices related to the invoice unit.
    member invoice_receiver : ::String, "InvoiceReceiver"

    # A unique name that is distinctive within your Amazon Web Services.
    member name : ::String, "Name"

    # The assigned description for an invoice unit. This information can't
    # be modified or deleted.
    member description : ::String, "Description"

    # Whether the invoice unit based tax inheritance is/ should be enabled
    # or disabled.
    member tax_inheritance_disabled : ::Bool, "TaxInheritanceDisabled"

    # An `InvoiceUnitRule` object used the categorize invoice units.
    member rule : AWS::Invoicing::InvoiceUnitRule, "Rule"

    # The last time the invoice unit was updated. This is important to
    # determine the version of invoice unit configuration used to create the
    # invoices. Any invoice created after this modified time will use this
    # invoice unit configuration.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # This is used to categorize the invoice unit. Values are Amazon Web
  # Services account IDs. Currently, the only supported rule is
  # `LINKED_ACCOUNT`.
  class InvoiceUnitRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of `LINKED_ACCOUNT` IDs where charges are included within the
    # invoice unit.
    member linked_accounts : ::Array(::String), "LinkedAccounts"

    # A list of Amazon Web Services account IDs that have delegated their
    # billing responsibility to the receiver account through transfer
    # billing. Unlike linked accounts, these bill source accounts can be
    # payer accounts from other organizations that have authorized billing
    # transfer to this account.
    member bill_source_accounts : ::Array(::String), "BillSourceAccounts"

    define_shape_methods
  end

  class ListInvoiceSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The option to retrieve details for a specific invoice by providing its
    # unique ID. Alternatively, access information for all invoices linked
    # to the account by providing an account ID.
    member selector : AWS::Invoicing::InvoiceSummariesSelector, "Selector", required: true

    # Filters you can use to customize your invoice summary.
    member filter : AWS::Invoicing::InvoiceSummariesFilter, "Filter"

    # The token for the next set of results. (You received this token from a
    # previous call.)
    member next_token : ::String, "NextToken"

    # The maximum number of invoice summaries a paginated response can
    # contain.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::ListInvoiceSummariesResourceType, ListInvoiceSummariesResourceType,
    {AccountId, "ACCOUNT_ID", ""},
    {InvoiceId, "INVOICE_ID", ""},
  )

  class ListInvoiceSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of key (summary level) invoice details without line item details.
    member invoice_summaries : ::Array(AWS::Invoicing::InvoiceSummary), "InvoiceSummaries", required: true

    # The token to use to retrieve the next set of results, or null if there
    # are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInvoiceUnitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional input to the list API. If multiple filters are specified,
    # the returned list will be a configuration that match all of the
    # provided filters. Supported filter types are `InvoiceReceivers`,
    # `Names`, and `Accounts`.
    member filters : AWS::Invoicing::Filters, "Filters"

    # The next token used to indicate where the returned list should start
    # from.
    member next_token : ::String, "NextToken"

    # The maximum number of invoice units that can be returned.
    member max_results : ::Int32, "MaxResults"

    # The state of an invoice unit at a specified time. You can see legacy
    # invoice units that are currently deleted if the `AsOf` time is set to
    # before it was deleted. If an `AsOf` is not provided, the default value
    # is the current time.
    member as_of : ::Time, "AsOf", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class ListInvoiceUnitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An invoice unit is a set of mutually exclusive accounts that
    # correspond to your business entity.
    member invoice_units : ::Array(AWS::Invoicing::InvoiceUnit), "InvoiceUnits"

    # The next token used to indicate where the returned list should start
    # from.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProcurementPortalPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of results. (You received this token from a
    # previous call.)
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned NextToken
    # value.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListProcurementPortalPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of procurement portal preferences associated with the Amazon
    # Web Services account.
    member procurement_portal_preferences : ::Array(AWS::Invoicing::ProcurementPortalPreferenceSummary), "ProcurementPortalPreferences"

    # The token to use to retrieve the next set of results, or null if there
    # are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProcurementPortalSuppliersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the procurement portal for which to list
    # suppliers. Use the `PortalIdentifier` value returned by
    # `ListProcurementPortals`.
    member portal_identifier : ::String, "PortalIdentifier", required: true

    # The token for the next set of results. You received this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned NextToken
    # value. Default is 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListProcurementPortalSuppliersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of suppliers configured for the specified procurement portal.
    member procurement_portal_suppliers : ::Array(AWS::Invoicing::ProcurementPortalSupplier), "ProcurementPortalSuppliers", required: true

    # The token to use to retrieve the next set of results, or null if there
    # are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProcurementPortalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of results. You received this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned NextToken
    # value. Default is 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListProcurementPortalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of procurement portals available for configuration.
    member procurement_portals : ::Array(AWS::Invoicing::ProcurementPortal), "ProcurementPortals", required: true

    # The token to use to retrieve the next set of results, or null if there
    # are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of tags to list.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Adds a tag to a resource.
    member resource_tags : ::Array(AWS::Invoicing::ResourceTag), "ResourceTags"

    define_shape_methods
  end

  # Represents the Amazon Web Services Marketplace PunchOut configuration
  # for a procurement portal preference.
  class MarketplacePunchOutPreference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL that buyers are redirected to for approval requests in the
    # procurement portal. This is only supported for Coupa. When provided
    # together with the procurement portal instance endpoint, its host must
    # match the host of that endpoint.
    member approval_request_redirect_url : ::String, "ApprovalRequestRedirectUrl"

    define_shape_methods
  end

  # Contains metadata for a procurement portal, including the portal
  # identifier, name, and default feature configurations.
  class ProcurementPortal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the procurement portal.
    member portal_identifier : ::String, "PortalIdentifier", required: true

    # **Required.**
    # The name of the procurement portal.
    member portal_name : (AWS::Invoicing::ProcurementPortalName | ::String), "PortalName", converter: AWS::Invoicing::Converters::ProcurementPortalName, required: true

    # The display name of the procurement portal.
    member portal_display_name : ::String, "PortalDisplayName"

    # The default feature configurations for the procurement portal.
    member default_feature_configurations : AWS::Invoicing::FeatureConfigurations, "DefaultFeatureConfigurations"

    define_shape_methods
  end

  # The environment of a procurement portal supplier. `PROD` indicates the
  # production environment. `TEST` indicates the sandbox or test
  # environment.
  ::AWS::Core.define_aws_enum(::AWS::Invoicing::ProcurementPortalEnv, ProcurementPortalEnv,
    {Prod, "PROD", "The production environment."},
    {Test, "TEST", "The sandbox or test environment."},
  )

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::ProcurementPortalName, ProcurementPortalName,
    {SapBusinessNetwork, "SAP_BUSINESS_NETWORK", ""},
    {Coupa, "COUPA", ""},
    {Jaggaer, "JAGGAER", ""},
    {Zip, "ZIP", ""},
    {Custom, "CUSTOM", ""},
  )

  # Represents the full configuration of a procurement portal preference,
  # including settings for e-invoice delivery and purchase order retrieval.
  class ProcurementPortalPreference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID associated with this procurement
    # portal preference.
    member aws_account_id : ::String, "AwsAccountId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the procurement portal preference.
    member procurement_portal_preference_arn : ::String, "ProcurementPortalPreferenceArn", required: true

    # **Required.**
    # The name of the procurement portal.
    member procurement_portal_name : (AWS::Invoicing::ProcurementPortalName | ::String), "ProcurementPortalName", converter: AWS::Invoicing::Converters::ProcurementPortalName, required: true

    # **Required.**
    # The domain identifier for the buyer in the procurement portal.
    member buyer_domain : (AWS::Invoicing::BuyerDomain | ::String), "BuyerDomain", converter: AWS::Invoicing::Converters::BuyerDomain, required: true

    # **Required.**
    # The unique identifier for the buyer in the procurement portal.
    member buyer_identifier : ::String, "BuyerIdentifier", required: true

    # **Required.**
    # The domain identifier for the supplier in the procurement portal.
    member supplier_domain : (AWS::Invoicing::SupplierDomain | ::String), "SupplierDomain", converter: AWS::Invoicing::Converters::SupplierDomain, required: true

    # **Required.**
    # The supplier identifier in the procurement portal.
    member supplier_identifier : ::String, "SupplierIdentifier", required: true

    # **Required.**
    # Indicates whether e-invoice delivery is enabled for this procurement
    # portal preference.
    member einvoice_delivery_enabled : ::Bool, "EinvoiceDeliveryEnabled", required: true

    # **Required.**
    # Indicates whether purchase order retrieval is enabled for this
    # procurement portal preference.
    member purchase_order_retrieval_enabled : ::Bool, "PurchaseOrderRetrievalEnabled", required: true

    # **Required.**
    # The version number of the procurement portal preference configuration.
    member version : ::Int64, "Version", required: true

    # **Required.**
    # The date and time when the procurement portal preference was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the procurement portal preference was last
    # updated.
    member last_update_date : ::Time, "LastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The production email address that receives customer invoices for Zip.
    member einvoice_delivery_email : ::String, "EinvoiceDeliveryEmail"

    member selector : AWS::Invoicing::ProcurementPortalPreferenceSelector, "Selector"

    # The shared secret or authentication credential used for secure
    # communication with the procurement portal.
    member procurement_portal_shared_secret : ::String, "ProcurementPortalSharedSecret"

    # The endpoint URL where e-invoices are delivered to the procurement
    # portal.
    member procurement_portal_instance_endpoint : ::String, "ProcurementPortalInstanceEndpoint"

    # The endpoint URL used for retrieving purchase orders from the
    # procurement portal.
    member purchase_order_retrieval_endpoint : ::String, "PurchaseOrderRetrievalEndpoint"

    # Configuration on settings for the test environment of the procurement
    # portal.
    member test_env_preference : AWS::Invoicing::TestEnvPreference, "TestEnvPreference"

    # The e-invoice delivery configuration including document types,
    # attachment types, and customization settings.
    member einvoice_delivery_preference : AWS::Invoicing::EinvoiceDeliveryPreference, "EinvoiceDeliveryPreference"

    # Indicates whether Amazon Web Services Marketplace PunchOut is enabled
    # for this procurement portal preference. Defaults to `false`.
    member marketplace_punch_out_enabled : ::Bool, "MarketplacePunchOutEnabled"

    # The Amazon Web Services Marketplace PunchOut configuration for this
    # procurement portal preference. This is present when
    # `MarketplacePunchOutEnabled` is `true`.
    member marketplace_punch_out_preference : AWS::Invoicing::MarketplacePunchOutPreference, "MarketplacePunchOutPreference"

    # List of contact information for portal administrators and technical
    # contacts. This list is empty for a `CUSTOM` preference.
    member contacts : ::Array(AWS::Invoicing::Contact), "Contacts"

    # The current status of the e-invoice delivery preference.
    member einvoice_delivery_preference_status : (AWS::Invoicing::ProcurementPortalPreferenceStatus | ::String), "EinvoiceDeliveryPreferenceStatus", converter: AWS::Invoicing::Converters::ProcurementPortalPreferenceStatus

    # The reason for the current e-invoice delivery preference status.
    member einvoice_delivery_preference_status_reason : ::String, "EinvoiceDeliveryPreferenceStatusReason"

    # The current status of the purchase order retrieval preference.
    member purchase_order_retrieval_preference_status : (AWS::Invoicing::ProcurementPortalPreferenceStatus | ::String), "PurchaseOrderRetrievalPreferenceStatus", converter: AWS::Invoicing::Converters::ProcurementPortalPreferenceStatus

    # The reason for the current purchase order retrieval preference status.
    member purchase_order_retrieval_preference_status_reason : ::String, "PurchaseOrderRetrievalPreferenceStatusReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " aws_account_id="
      @aws_account_id.inspect(io)
      io << ", procurement_portal_preference_arn="
      @procurement_portal_preference_arn.inspect(io)
      io << ", procurement_portal_name="
      @procurement_portal_name.inspect(io)
      io << ", buyer_domain="
      @buyer_domain.inspect(io)
      io << ", buyer_identifier="
      @buyer_identifier.inspect(io)
      io << ", supplier_domain="
      @supplier_domain.inspect(io)
      io << ", supplier_identifier="
      @supplier_identifier.inspect(io)
      io << ", einvoice_delivery_enabled="
      @einvoice_delivery_enabled.inspect(io)
      io << ", purchase_order_retrieval_enabled="
      @purchase_order_retrieval_enabled.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", create_date="
      @create_date.inspect(io)
      io << ", last_update_date="
      @last_update_date.inspect(io)
      io << ", einvoice_delivery_email="
      io << "[REDACTED]"
      io << ", selector="
      @selector.inspect(io)
      io << ", procurement_portal_shared_secret="
      @procurement_portal_shared_secret.inspect(io)
      io << ", procurement_portal_instance_endpoint="
      @procurement_portal_instance_endpoint.inspect(io)
      io << ", purchase_order_retrieval_endpoint="
      @purchase_order_retrieval_endpoint.inspect(io)
      io << ", test_env_preference="
      io << "[REDACTED]"
      io << ", einvoice_delivery_preference="
      @einvoice_delivery_preference.inspect(io)
      io << ", marketplace_punch_out_enabled="
      @marketplace_punch_out_enabled.inspect(io)
      io << ", marketplace_punch_out_preference="
      @marketplace_punch_out_preference.inspect(io)
      io << ", contacts="
      io << "[REDACTED]"
      io << ", einvoice_delivery_preference_status="
      @einvoice_delivery_preference_status.inspect(io)
      io << ", einvoice_delivery_preference_status_reason="
      @einvoice_delivery_preference_status_reason.inspect(io)
      io << ", purchase_order_retrieval_preference_status="
      @purchase_order_retrieval_preference_status.inspect(io)
      io << ", purchase_order_retrieval_preference_status_reason="
      @purchase_order_retrieval_preference_status_reason.inspect(io)
      io << ">"
    end
  end

  # Specifies criteria for selecting which invoices should be processed
  # using a particular procurement portal preference.
  class ProcurementPortalPreferenceSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of invoice unit identifiers to which
    # this preference applies.
    member invoice_unit_arns : ::Array(::String), "InvoiceUnitArns"

    # The list of seller of record IDs to which this preference applies.
    member seller_of_records : ::Array(::String), "SellerOfRecords"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::ProcurementPortalPreferenceStatus, ProcurementPortalPreferenceStatus,
    {PendingVerification, "PENDING_VERIFICATION", ""},
    {Validated, "VALIDATED", ""},
    {TestInitialized, "TEST_INITIALIZED", ""},
    {TestInitializationFailed, "TEST_INITIALIZATION_FAILED", ""},
    {TestFailed, "TEST_FAILED", ""},
    {Active, "ACTIVE", ""},
    {Suspended, "SUSPENDED", ""},
  )

  # Provides a summary of a procurement portal preference, including key
  # identifiers and status information.
  class ProcurementPortalPreferenceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID associated with this procurement
    # portal preference summary.
    member aws_account_id : ::String, "AwsAccountId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the procurement portal preference.
    member procurement_portal_preference_arn : ::String, "ProcurementPortalPreferenceArn", required: true

    # **Required.**
    # The name of the procurement portal.
    member procurement_portal_name : (AWS::Invoicing::ProcurementPortalName | ::String), "ProcurementPortalName", converter: AWS::Invoicing::Converters::ProcurementPortalName, required: true

    # **Required.**
    # The domain identifier for the buyer in the procurement portal.
    member buyer_domain : (AWS::Invoicing::BuyerDomain | ::String), "BuyerDomain", converter: AWS::Invoicing::Converters::BuyerDomain, required: true

    # **Required.**
    # The unique identifier for the buyer in the procurement portal.
    member buyer_identifier : ::String, "BuyerIdentifier", required: true

    # **Required.**
    # The domain identifier for the supplier in the procurement portal.
    member supplier_domain : (AWS::Invoicing::SupplierDomain | ::String), "SupplierDomain", converter: AWS::Invoicing::Converters::SupplierDomain, required: true

    # **Required.**
    # The supplier identifier in the procurement portal.
    member supplier_identifier : ::String, "SupplierIdentifier", required: true

    # **Required.**
    # Indicates whether e-invoice delivery is enabled for this procurement
    # portal preference.
    member einvoice_delivery_enabled : ::Bool, "EinvoiceDeliveryEnabled", required: true

    # **Required.**
    # Indicates whether purchase order retrieval is enabled for this
    # procurement portal preference.
    member purchase_order_retrieval_enabled : ::Bool, "PurchaseOrderRetrievalEnabled", required: true

    # **Required.**
    # The version number of the procurement portal preference configuration
    # in this summary.
    member version : ::Int64, "Version", required: true

    # **Required.**
    # The date and time when the procurement portal preference was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the procurement portal preference was last
    # updated.
    member last_update_date : ::Time, "LastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    member selector : AWS::Invoicing::ProcurementPortalPreferenceSelector, "Selector"

    # Indicates whether Amazon Web Services Marketplace PunchOut is enabled
    # for this procurement portal preference. Defaults to `false`.
    member marketplace_punch_out_enabled : ::Bool, "MarketplacePunchOutEnabled"

    # The current status of the e-invoice delivery preference in this
    # summary.
    member einvoice_delivery_preference_status : (AWS::Invoicing::ProcurementPortalPreferenceStatus | ::String), "EinvoiceDeliveryPreferenceStatus", converter: AWS::Invoicing::Converters::ProcurementPortalPreferenceStatus

    # The reason for the current e-invoice delivery preference status in
    # this summary.
    member einvoice_delivery_preference_status_reason : ::String, "EinvoiceDeliveryPreferenceStatusReason"

    # The current status of the purchase order retrieval preference in this
    # summary.
    member purchase_order_retrieval_preference_status : (AWS::Invoicing::ProcurementPortalPreferenceStatus | ::String), "PurchaseOrderRetrievalPreferenceStatus", converter: AWS::Invoicing::Converters::ProcurementPortalPreferenceStatus

    # The reason for the current purchase order retrieval preference status
    # in this summary.
    member purchase_order_retrieval_preference_status_reason : ::String, "PurchaseOrderRetrievalPreferenceStatusReason"

    define_shape_methods
  end

  # Contains metadata for a supplier configured within a procurement portal.
  class ProcurementPortalSupplier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The allowlisted supplier identifier in the procurement portal. Use
    # this exact value as the `SupplierIdentifier` when you create the
    # procurement portal preference.
    member supplier_identifier : ::String, "SupplierIdentifier", required: true

    # The Amazon Web Services seller of record associated with the
    # supplier—the Amazon Web Services legal entity that issues invoices
    # for the account (for example, `AWS_INC` or `AWS_EUROPE`).
    member seller_of_record : ::String, "SellerOfRecord"

    # The two-letter ISO 3166-1 alpha-2 country code associated with the
    # supplier.
    member country_code : ::String, "CountryCode"

    # The environment identifier for the supplier in the procurement portal.
    # PROD for production env, or TEST for sandbox/test env.
    member environment : (AWS::Invoicing::ProcurementPortalEnv | ::String), "Environment", converter: AWS::Invoicing::Converters::ProcurementPortalEnv

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::Protocol, Protocol,
    {Cxml, "CXML", "The cXML protocol. Use this protocol for every procurement portal other\nthan Zip."},
    {Ubl, "UBL", "The Universal Business Language (UBL) protocol. Use this protocol only for\nZip."},
  )

  # Specifies the source configuration for retrieving purchase order data.
  class PurchaseOrderDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of e-invoice document that requires purchase order data.
    member einvoice_delivery_document_type : (AWS::Invoicing::EinvoiceDeliveryDocumentType | ::String), "EinvoiceDeliveryDocumentType", converter: AWS::Invoicing::Converters::EinvoiceDeliveryDocumentType

    # The type of source for purchase order data.
    member purchase_order_data_source_type : (AWS::Invoicing::PurchaseOrderDataSourceType | ::String), "PurchaseOrderDataSourceType", converter: AWS::Invoicing::Converters::PurchaseOrderDataSourceType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::PurchaseOrderDataSourceType, PurchaseOrderDataSourceType,
    {AssociatedPurchaseOrderRequired, "ASSOCIATED_PURCHASE_ORDER_REQUIRED", ""},
    {PurchaseOrderNotRequired, "PURCHASE_ORDER_NOT_REQUIRED", ""},
  )

  class PutProcurementPortalPreferenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the procurement portal preference to
    # update.
    member procurement_portal_preference_arn : ::String, "ProcurementPortalPreferenceArn", required: true

    member selector : AWS::Invoicing::ProcurementPortalPreferenceSelector, "Selector"

    # The updated shared secret or authentication credential for the
    # procurement portal. This value must be encrypted at rest. Not
    # supported for a `CUSTOM` preference.
    member procurement_portal_shared_secret : ::String, "ProcurementPortalSharedSecret"

    # The updated endpoint URL where e-invoices will be delivered to the
    # procurement portal. Must be a valid HTTPS URL. Not supported for a
    # `CUSTOM` preference.
    member procurement_portal_instance_endpoint : ::String, "ProcurementPortalInstanceEndpoint"

    # Updated configuration settings for the test environment of the
    # procurement portal. Not supported for a `CUSTOM` preference.
    member test_env_preference : AWS::Invoicing::TestEnvPreferenceInput, "TestEnvPreference"

    # **Required.**
    # Updated flag indicating whether e-invoice delivery is enabled for this
    # procurement portal preference.
    member einvoice_delivery_enabled : ::Bool, "EinvoiceDeliveryEnabled", required: true

    # Updated e-invoice delivery configuration including document types,
    # attachment types, and customization settings for the portal.
    member einvoice_delivery_preference : AWS::Invoicing::EinvoiceDeliveryPreference, "EinvoiceDeliveryPreference"

    # **Required.**
    # Updated flag indicating whether purchase order retrieval is enabled
    # for this procurement portal preference. Must be `false` for a `CUSTOM`
    # preference.
    member purchase_order_retrieval_enabled : ::Bool, "PurchaseOrderRetrievalEnabled", required: true

    # Specifies whether Amazon Web Services Marketplace PunchOut is enabled
    # for this connection. The default value is false.
    member marketplace_punch_out_enabled : ::Bool, "MarketplacePunchOutEnabled"

    # The configuration for Amazon Web Services Marketplace PunchOut. This
    # member is required for Coupa when `MarketplacePunchOutEnabled` is
    # `true`.
    member marketplace_punch_out_preference : AWS::Invoicing::MarketplacePunchOutPreference, "MarketplacePunchOutPreference"

    # Updated list of contact information for portal administrators and
    # technical contacts. Specify exactly one contact when
    # `EinvoiceDeliveryEnabled` or `PurchaseOrderRetrievalEnabled` is
    # `true`, for every procurement portal except `CUSTOM`. For a `CUSTOM`
    # preference, omit this member.
    member contacts : ::Array(AWS::Invoicing::Contact), "Contacts"

    # A unique, case-sensitive identifier that you provide to ensure
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " procurement_portal_preference_arn="
      @procurement_portal_preference_arn.inspect(io)
      io << ", selector="
      @selector.inspect(io)
      io << ", procurement_portal_shared_secret="
      io << "[REDACTED]"
      io << ", procurement_portal_instance_endpoint="
      @procurement_portal_instance_endpoint.inspect(io)
      io << ", test_env_preference="
      io << "[REDACTED]"
      io << ", einvoice_delivery_enabled="
      @einvoice_delivery_enabled.inspect(io)
      io << ", einvoice_delivery_preference="
      @einvoice_delivery_preference.inspect(io)
      io << ", purchase_order_retrieval_enabled="
      @purchase_order_retrieval_enabled.inspect(io)
      io << ", marketplace_punch_out_enabled="
      @marketplace_punch_out_enabled.inspect(io)
      io << ", marketplace_punch_out_preference="
      @marketplace_punch_out_preference.inspect(io)
      io << ", contacts="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class PutProcurementPortalPreferenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated procurement portal
    # preference.
    member procurement_portal_preference_arn : ::String, "ProcurementPortalPreferenceArn", required: true

    define_shape_methods
  end

  # The details of the address associated with the receiver.
  class ReceiverAddress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The first line of the address.
    member address_line1 : ::String, "AddressLine1"

    # The second line of the address, if applicable.
    member address_line2 : ::String, "AddressLine2"

    # The third line of the address, if applicable.
    member address_line3 : ::String, "AddressLine3"

    # The district or country the address is located in.
    member district_or_county : ::String, "DistrictOrCounty"

    # The city that the address is in.
    member city : ::String, "City"

    # The state, region, or province the address is located.
    member state_or_region : ::String, "StateOrRegion"

    # The country code for the country the address is in.
    member country_code : ::String, "CountryCode"

    # A unique company name.
    member company_name : ::String, "CompanyName"

    # The postal code associated with the address.
    member postal_code : ::String, "PostalCode"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " address_line1="
      io << "[REDACTED]"
      io << ", address_line2="
      io << "[REDACTED]"
      io << ", address_line3="
      io << "[REDACTED]"
      io << ", district_or_county="
      io << "[REDACTED]"
      io << ", city="
      io << "[REDACTED]"
      io << ", state_or_region="
      io << "[REDACTED]"
      io << ", country_code="
      io << "[REDACTED]"
      io << ", company_name="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::ReceiverRole, ReceiverRole,
    {Seller, "SELLER", ""},
    {Reseller, "RESELLER", ""},
    {Buyer, "BUYER", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The resource could not be found.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # The resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The tag structure that contains a tag key and value.
  class ResourceTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The object key of your of your resource tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The specific value of the resource tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class SendProcurementPortalValidationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the procurement portal preference to
    # validate.
    member procurement_portal_preference_arn : ::String, "ProcurementPortalPreferenceArn", required: true

    # A unique, case-sensitive identifier that you provide to ensure
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class SendProcurementPortalValidationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the procurement portal preference
    # for which the validation request was sent.
    member procurement_portal_preference_arn : ::String, "ProcurementPortalPreferenceArn", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was rejected because it attempted to create resources beyond
  # the current Amazon Web Services account limits. The error message
  # describes the limit exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Supplemental document associated with the invoice.
  class SupplementalDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of supplemental document.
    member document_type : (AWS::Invoicing::SupplementalDocumentType | ::String), "DocumentType", converter: AWS::Invoicing::Converters::SupplementalDocumentType

    # The ID of the supplemental document.
    member document_id : ::String, "DocumentId"

    # The pre-signed URL to download invoice supplemental document.
    member document_url : ::String, "DocumentUrl"

    # The pre-signed URL expiration date of invoice supplemental document.
    member document_url_expiration_date : ::Time, "DocumentUrlExpirationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::SupplementalDocumentType, SupplementalDocumentType,
    {GovernmentInvoice, "GOVERNMENT_INVOICE", ""},
    {TaxEInvoice, "TAX_E_INVOICE", ""},
    {PaymentReceipt, "PAYMENT_RECEIPT", ""},
    {Supplement, "SUPPLEMENT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::SupplierDomain, SupplierDomain,
    {Networkid, "NetworkID", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the tags.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Adds a tag to a resource.
    member resource_tags : ::Array(AWS::Invoicing::ResourceTag), "ResourceTags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::TaxAuthorityStatus, TaxAuthorityStatus,
    {Issued, "ISSUED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # The details of the taxes.
  class TaxesBreakdown
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tax information.
    member breakdown : ::Array(AWS::Invoicing::TaxesBreakdownAmount), "Breakdown"

    # The total amount for your taxes.
    member total_amount : ::String, "TotalAmount"

    define_shape_methods
  end

  # The tax amount.
  class TaxesBreakdownAmount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the taxes.
    member description : ::String, "Description"

    # The tax amount.
    member amount : ::String, "Amount"

    # The details of the tax rate.
    member rate : ::String, "Rate"

    define_shape_methods
  end

  # Contains configuration settings for testing the procurement portal
  # integration in a non-production environment.
  class TestEnvPreference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain identifier for the buyer in the test environment of the
    # procurement portal.
    member buyer_domain : (AWS::Invoicing::BuyerDomain | ::String), "BuyerDomain", converter: AWS::Invoicing::Converters::BuyerDomain, required: true

    # **Required.**
    # The unique identifier for the buyer in the test environment of the
    # procurement portal.
    member buyer_identifier : ::String, "BuyerIdentifier", required: true

    # **Required.**
    # The domain identifier for the supplier in the test environment of the
    # procurement portal.
    member supplier_domain : (AWS::Invoicing::SupplierDomain | ::String), "SupplierDomain", converter: AWS::Invoicing::Converters::SupplierDomain, required: true

    # **Required.**
    # Specifies the supplier identifier in the test environment of the
    # procurement portal.
    member supplier_identifier : ::String, "SupplierIdentifier", required: true

    # The shared secret or authentication credential used for secure
    # communication with the test environment.
    member procurement_portal_shared_secret : ::String, "ProcurementPortalSharedSecret"

    # The endpoint URL where e-invoices are delivered in the test
    # environment.
    member procurement_portal_instance_endpoint : ::String, "ProcurementPortalInstanceEndpoint"

    # The endpoint URL used for retrieving purchase orders in the test
    # environment.
    member purchase_order_retrieval_endpoint : ::String, "PurchaseOrderRetrievalEndpoint"

    # The test environment email address that receives customer invoices for
    # Zip.
    member einvoice_delivery_email : ::String, "EinvoiceDeliveryEmail"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " buyer_domain="
      @buyer_domain.inspect(io)
      io << ", buyer_identifier="
      @buyer_identifier.inspect(io)
      io << ", supplier_domain="
      @supplier_domain.inspect(io)
      io << ", supplier_identifier="
      @supplier_identifier.inspect(io)
      io << ", procurement_portal_shared_secret="
      @procurement_portal_shared_secret.inspect(io)
      io << ", procurement_portal_instance_endpoint="
      @procurement_portal_instance_endpoint.inspect(io)
      io << ", purchase_order_retrieval_endpoint="
      @purchase_order_retrieval_endpoint.inspect(io)
      io << ", einvoice_delivery_email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input parameters for configuring test environment preferences for a
  # procurement portal.
  class TestEnvPreferenceInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain identifier to use for the buyer in the test environment.
    member buyer_domain : (AWS::Invoicing::BuyerDomain | ::String), "BuyerDomain", converter: AWS::Invoicing::Converters::BuyerDomain, required: true

    # **Required.**
    # The unique identifier to use for the buyer in the test environment.
    member buyer_identifier : ::String, "BuyerIdentifier", required: true

    # **Required.**
    # The domain identifier to use for the supplier in the test environment.
    member supplier_domain : (AWS::Invoicing::SupplierDomain | ::String), "SupplierDomain", converter: AWS::Invoicing::Converters::SupplierDomain, required: true

    # **Required.**
    # Specifies the supplier identifier in the test environment. The value
    # depends on the portal:
    #
    # - For Coupa, specify a free-form value.
    # - For all other portals, use the exact `SupplierIdentifier` that
    #   `ListProcurementPortalSuppliers` returns for the test environment.
    member supplier_identifier : ::String, "SupplierIdentifier", required: true

    # The shared secret or authentication credential to use for secure
    # communication in the test environment.
    member procurement_portal_shared_secret : ::String, "ProcurementPortalSharedSecret"

    # The endpoint URL where e-invoices will be delivered in the test
    # environment.
    member procurement_portal_instance_endpoint : ::String, "ProcurementPortalInstanceEndpoint"

    # The test environment email address that receives customer invoices for
    # Zip.
    member einvoice_delivery_email : ::String, "EinvoiceDeliveryEmail"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " buyer_domain="
      @buyer_domain.inspect(io)
      io << ", buyer_identifier="
      @buyer_identifier.inspect(io)
      io << ", supplier_domain="
      @supplier_domain.inspect(io)
      io << ", supplier_identifier="
      @supplier_identifier.inspect(io)
      io << ", procurement_portal_shared_secret="
      @procurement_portal_shared_secret.inspect(io)
      io << ", procurement_portal_instance_endpoint="
      @procurement_portal_instance_endpoint.inspect(io)
      io << ", einvoice_delivery_email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) to untag.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Keys for the tags to be removed.
    member resource_tag_keys : ::Array(::String), "ResourceTagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateInvoiceUnitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN to identify an invoice unit. This information can't be
    # modified or deleted.
    member invoice_unit_arn : ::String, "InvoiceUnitArn", required: true

    # The assigned description for an invoice unit. This information can't
    # be modified or deleted.
    member description : ::String, "Description"

    # Whether the invoice unit based tax inheritance is/ should be enabled
    # or disabled.
    member tax_inheritance_disabled : ::Bool, "TaxInheritanceDisabled"

    # The `InvoiceUnitRule` object used to update invoice units.
    member rule : AWS::Invoicing::InvoiceUnitRule, "Rule"

    # A unique, case-sensitive identifier that you provide to ensure
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateInvoiceUnitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN to identify an invoice unit. This information can't be
    # modified or deleted.
    member invoice_unit_arn : ::String, "InvoiceUnitArn"

    define_shape_methods
  end

  class UpdateProcurementPortalPreferenceStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the procurement portal preference to
    # update.
    member procurement_portal_preference_arn : ::String, "ProcurementPortalPreferenceArn", required: true

    # The updated status of the e-invoice delivery preference.
    member einvoice_delivery_preference_status : (AWS::Invoicing::ProcurementPortalPreferenceStatus | ::String), "EinvoiceDeliveryPreferenceStatus", converter: AWS::Invoicing::Converters::ProcurementPortalPreferenceStatus

    # The reason for the e-invoice delivery preference status update,
    # providing context for the change.
    member einvoice_delivery_preference_status_reason : ::String, "EinvoiceDeliveryPreferenceStatusReason"

    # The updated status of the purchase order retrieval preference.
    member purchase_order_retrieval_preference_status : (AWS::Invoicing::ProcurementPortalPreferenceStatus | ::String), "PurchaseOrderRetrievalPreferenceStatus", converter: AWS::Invoicing::Converters::ProcurementPortalPreferenceStatus

    # The reason for the purchase order retrieval preference status update,
    # providing context for the change.
    member purchase_order_retrieval_preference_status_reason : ::String, "PurchaseOrderRetrievalPreferenceStatusReason"

    # A unique, case-sensitive identifier that you provide to ensure
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateProcurementPortalPreferenceStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the procurement portal preference
    # with updated status.
    member procurement_portal_preference_arn : ::String, "ProcurementPortalPreferenceArn", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # You don't have sufficient access to perform this action.
    member resource_name : ::String, "resourceName"

    # You don't have sufficient access to perform this action.
    member reason : (AWS::Invoicing::ValidationExceptionReason | ::String), "reason", converter: AWS::Invoicing::Converters::ValidationExceptionReason

    # The input fails to satisfy the constraints specified by an Amazon Web
    # Services service.
    member field_list : ::Array(AWS::Invoicing::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input fails to satisfy the constraints specified by an Amazon Web
    # Services service.
    member name : ::String, "name", required: true

    # **Required.**
    # The input fails to satisfy the constraints specified by an Amazon Web
    # Services service.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Invoicing::ValidationExceptionReason, ValidationExceptionReason,
    {NonMembersPresent, "nonMemberPresent", ""},
    {MaxAccountsExceeded, "maxAccountsExceeded", ""},
    {MaxInvoiceUnitsExceeded, "maxInvoiceUnitsExceeded", ""},
    {DuplicateInvoiceUnit, "duplicateInvoiceUnit", ""},
    {MutualExclusionError, "mutualExclusionError", ""},
    {AccountMembershipError, "accountMembershipError", ""},
    {TaxSettingsError, "taxSettingsError", ""},
    {ExpiredNextToken, "expiredNextToken", ""},
    {InvalidNextToken, "invalidNextToken", ""},
    {InvalidInput, "invalidInput", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {CannotParse, "cannotParse", ""},
    {UnknownOperation, "unknownOperation", ""},
    {Other, "other", ""},
  )

  class VerifyProcurementPortalValidationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the procurement portal preference to
    # validate.
    member procurement_portal_preference_arn : ::String, "ProcurementPortalPreferenceArn", required: true

    # **Required.**
    # The validation code received from the procurement portal in response
    # to a previous `SendProcurementPortalValidation` request.
    member code : ::String, "Code", required: true

    # A unique, case-sensitive identifier that you provide to ensure
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class VerifyProcurementPortalValidationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the procurement portal preference
    # for which validation was completed.
    member procurement_portal_preference_arn : ::String, "ProcurementPortalPreferenceArn", required: true

    define_shape_methods
  end
end
