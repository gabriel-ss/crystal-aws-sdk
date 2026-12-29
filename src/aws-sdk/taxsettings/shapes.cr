require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::TaxSettings
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The access is denied for the Amazon Web Services Support API.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # An object with your `accountId` and TRN information.
  class AccountDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of unique account identifiers.
    member account_id : ::String, "accountId"

    # Your TRN information. Instead of having full legal address, here TRN
    # information will have jurisdiction details (for example, country code
    # and state/region/province if applicable).
    member tax_registration : AWS::TaxSettings::TaxRegistrationWithJurisdiction, "taxRegistration"

    # Tax inheritance information associated with the account.
    member tax_inheritance_details : AWS::TaxSettings::TaxInheritanceDetails, "taxInheritanceDetails"

    # The meta data information associated with the account.
    member account_meta_data : AWS::TaxSettings::AccountMetaData, "accountMetaData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      io << "[REDACTED]"
      io << ", tax_registration="
      io << "[REDACTED]"
      io << ", tax_inheritance_details="
      io << "[REDACTED]"
      io << ", account_meta_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The meta data information associated with the account.
  class AccountMetaData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services accounts name.
    member account_name : ::String, "accountName"

    # Seller information associated with the account.
    member seller : ::String, "seller"

    member address : AWS::TaxSettings::Address, "address"

    # The type of address associated with the legal profile.
    member address_type : (AWS::TaxSettings::AddressRoleType | ::String), "addressType", converter: AWS::TaxSettings::Converters::AddressRoleType

    # Address roles associated with the account containing country code
    # information.
    member address_role_map : ::Hash((AWS::TaxSettings::AddressRoleType | ::String), AWS::TaxSettings::Jurisdiction), "addressRoleMap", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::TaxSettings::AddressRoleType, AWS::JSON::IdentityConverter(AWS::TaxSettings::Jurisdiction))

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_name="
      io << "[REDACTED]"
      io << ", seller="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", address_type="
      io << "[REDACTED]"
      io << ", address_role_map="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Additional tax information associated with your tax registration number
  # (TRN). Depending on the TRN for a specific country, you might need to
  # specify this information when you set your TRN.
  #
  # You can only specify one of the following parameters and the value can't
  # be empty.
  #
  # **Note:**
  #
  # The parameter that you specify must match the country for the TRN, if
  # available. For example, if you set a TRN in Canada for specific
  # provinces, you must also specify the `canadaAdditionalInfo` parameter.
  class AdditionalInfoRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Additional tax information to specify for a TRN in Malaysia.
    member malaysia_additional_info : AWS::TaxSettings::MalaysiaAdditionalInfo, "malaysiaAdditionalInfo"

    # Additional tax information to specify for a TRN in Israel.
    member israel_additional_info : AWS::TaxSettings::IsraelAdditionalInfo, "israelAdditionalInfo"

    # Additional tax information to specify for a TRN in Estonia.
    member estonia_additional_info : AWS::TaxSettings::EstoniaAdditionalInfo, "estoniaAdditionalInfo"

    # Additional tax information associated with your TRN in Canada.
    member canada_additional_info : AWS::TaxSettings::CanadaAdditionalInfo, "canadaAdditionalInfo"

    # Additional tax information to specify for a TRN in Spain.
    member spain_additional_info : AWS::TaxSettings::SpainAdditionalInfo, "spainAdditionalInfo"

    # Additional tax information to specify for a TRN in Kenya.
    member kenya_additional_info : AWS::TaxSettings::KenyaAdditionalInfo, "kenyaAdditionalInfo"

    # Additional tax information to specify for a TRN in South Korea.
    member south_korea_additional_info : AWS::TaxSettings::SouthKoreaAdditionalInfo, "southKoreaAdditionalInfo"

    # Additional tax information to specify for a TRN in Turkey.
    member turkey_additional_info : AWS::TaxSettings::TurkeyAdditionalInfo, "turkeyAdditionalInfo"

    # Additional tax information to specify for a TRN in Georgia.
    member georgia_additional_info : AWS::TaxSettings::GeorgiaAdditionalInfo, "georgiaAdditionalInfo"

    # Additional tax information to specify for a TRN in Italy.
    member italy_additional_info : AWS::TaxSettings::ItalyAdditionalInfo, "italyAdditionalInfo"

    # Additional tax information to specify for a TRN in Romania.
    member romania_additional_info : AWS::TaxSettings::RomaniaAdditionalInfo, "romaniaAdditionalInfo"

    # Additional tax information associated with your TRN in Ukraine.
    member ukraine_additional_info : AWS::TaxSettings::UkraineAdditionalInfo, "ukraineAdditionalInfo"

    # Additional tax information associated with your TRN in Poland.
    member poland_additional_info : AWS::TaxSettings::PolandAdditionalInfo, "polandAdditionalInfo"

    # Additional tax information associated with your TRN in Saudi Arabia.
    member saudi_arabia_additional_info : AWS::TaxSettings::SaudiArabiaAdditionalInfo, "saudiArabiaAdditionalInfo"

    member indonesia_additional_info : AWS::TaxSettings::IndonesiaAdditionalInfo, "indonesiaAdditionalInfo"

    # Additional tax information to specify for a TRN in Vietnam.
    member vietnam_additional_info : AWS::TaxSettings::VietnamAdditionalInfo, "vietnamAdditionalInfo"

    # Additional tax information to specify for a TRN in Egypt.
    member egypt_additional_info : AWS::TaxSettings::EgyptAdditionalInfo, "egyptAdditionalInfo"

    # Additional tax information to specify for a TRN in Greece.
    member greece_additional_info : AWS::TaxSettings::GreeceAdditionalInfo, "greeceAdditionalInfo"

    # Additional tax information to specify for a TRN in Uzbekistan.
    member uzbekistan_additional_info : AWS::TaxSettings::UzbekistanAdditionalInfo, "uzbekistanAdditionalInfo"

    # Additional tax information to specify for a TRN in the Philippines.
    member philippines_additional_info : AWS::TaxSettings::PhilippinesAdditionalInfo, "philippinesAdditionalInfo"

    # Additional tax information to specify for a TRN in Belgium.
    member belgium_additional_info : AWS::TaxSettings::BelgiumAdditionalInfo, "belgiumAdditionalInfo"

    # Additional tax information to specify for a TRN in Chile.
    member chile_additional_info : AWS::TaxSettings::ChileAdditionalInfo, "chileAdditionalInfo"

    # Additional tax information to specify for a TRN in France.
    member france_additional_info : AWS::TaxSettings::FranceAdditionalInfo, "franceAdditionalInfo"

    # Additional tax information to specify for a TRN in Monaco.
    member monaco_additional_info : AWS::TaxSettings::MonacoAdditionalInfo, "monacoAdditionalInfo"

    # Additional tax information to specify for a Tax Registration Number
    # (TRN) in Germany.
    member germany_additional_info : AWS::TaxSettings::GermanyAdditionalInfo, "germanyAdditionalInfo"

    # Additional tax information to specify for a Tax Registration Number
    # (TRN) in Mexico.
    member mexico_additional_info : AWS::TaxSettings::MexicoAdditionalInfo, "mexicoAdditionalInfo"

    # Additional tax information to specify for a Tax Registration Number
    # (TRN) in the United Arab Emirates.
    member united_arab_emirates_additional_info : AWS::TaxSettings::UnitedArabEmiratesAdditionalInfo, "unitedArabEmiratesAdditionalInfo"

    # Additional tax information to specify for a Tax Registration Number
    # (TRN) in Norway.
    member norway_additional_info : AWS::TaxSettings::NorwayAdditionalInfo, "norwayAdditionalInfo"

    # Additional tax information to specify for a Tax Registration Number
    # (TRN) in New Zealand.
    member new_zealand_additional_info : AWS::TaxSettings::NewZealandAdditionalInfo, "newZealandAdditionalInfo"

    define_shape_methods
  end

  # Additional tax information associated with your TRN. The Tax Settings
  # API returns country-specific information in the response when any
  # additional information is present with your TRN for the following
  # countries.
  class AdditionalInfoResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Additional tax information associated with your TRN in Malaysia.
    member malaysia_additional_info : AWS::TaxSettings::MalaysiaAdditionalInfo, "malaysiaAdditionalInfo"

    # Additional tax information associated with your TRN in Israel.
    member israel_additional_info : AWS::TaxSettings::IsraelAdditionalInfo, "israelAdditionalInfo"

    # Additional tax information associated with your TRN in Estonia.
    member estonia_additional_info : AWS::TaxSettings::EstoniaAdditionalInfo, "estoniaAdditionalInfo"

    # Additional tax information associated with your TRN in Canada.
    member canada_additional_info : AWS::TaxSettings::CanadaAdditionalInfo, "canadaAdditionalInfo"

    # Additional tax information associated with your TRN in Brazil. The Tax
    # Settings API returns this information in your response when any
    # additional information is present with your TRN in Brazil.
    member brazil_additional_info : AWS::TaxSettings::BrazilAdditionalInfo, "brazilAdditionalInfo"

    # Additional tax information associated with your TRN in Spain.
    member spain_additional_info : AWS::TaxSettings::SpainAdditionalInfo, "spainAdditionalInfo"

    # Additional tax information associated with your TRN in Kenya.
    member kenya_additional_info : AWS::TaxSettings::KenyaAdditionalInfo, "kenyaAdditionalInfo"

    # Additional tax information associated with your TRN in South Korea.
    member south_korea_additional_info : AWS::TaxSettings::SouthKoreaAdditionalInfo, "southKoreaAdditionalInfo"

    # Additional tax information associated with your TRN in Turkey.
    member turkey_additional_info : AWS::TaxSettings::TurkeyAdditionalInfo, "turkeyAdditionalInfo"

    # Additional tax information associated with your TRN in Georgia.
    member georgia_additional_info : AWS::TaxSettings::GeorgiaAdditionalInfo, "georgiaAdditionalInfo"

    # Additional tax information associated with your TRN in Italy.
    member italy_additional_info : AWS::TaxSettings::ItalyAdditionalInfo, "italyAdditionalInfo"

    # Additional tax information to specify for a TRN in Romania.
    member romania_additional_info : AWS::TaxSettings::RomaniaAdditionalInfo, "romaniaAdditionalInfo"

    # Additional tax information associated with your TRN in Ukraine.
    member ukraine_additional_info : AWS::TaxSettings::UkraineAdditionalInfo, "ukraineAdditionalInfo"

    # Additional tax information associated with your TRN in Poland.
    member poland_additional_info : AWS::TaxSettings::PolandAdditionalInfo, "polandAdditionalInfo"

    # Additional tax information associated with your TRN in Saudi Arabia.
    member saudi_arabia_additional_info : AWS::TaxSettings::SaudiArabiaAdditionalInfo, "saudiArabiaAdditionalInfo"

    # Additional tax information in India.
    member india_additional_info : AWS::TaxSettings::IndiaAdditionalInfo, "indiaAdditionalInfo"

    # Additional tax information associated with your TRN in Indonesia.
    member indonesia_additional_info : AWS::TaxSettings::IndonesiaAdditionalInfo, "indonesiaAdditionalInfo"

    # Additional tax information to specify for a TRN in Vietnam.
    member vietnam_additional_info : AWS::TaxSettings::VietnamAdditionalInfo, "vietnamAdditionalInfo"

    # Additional tax information to specify for a TRN in Egypt.
    member egypt_additional_info : AWS::TaxSettings::EgyptAdditionalInfo, "egyptAdditionalInfo"

    # Additional tax information to specify for a TRN in Greece.
    member greece_additional_info : AWS::TaxSettings::GreeceAdditionalInfo, "greeceAdditionalInfo"

    # Additional tax information associated with your TRN in Uzbekistan.
    member uzbekistan_additional_info : AWS::TaxSettings::UzbekistanAdditionalInfo, "uzbekistanAdditionalInfo"

    # Additional tax information associated with your TRN in the
    # Philippines.
    member philippines_additional_info : AWS::TaxSettings::PhilippinesAdditionalInfo, "philippinesAdditionalInfo"

    # Additional tax information associated with your TRN in Belgium.
    member belgium_additional_info : AWS::TaxSettings::BelgiumAdditionalInfo, "belgiumAdditionalInfo"

    # Additional tax information associated with your TRN in Chile.
    member chile_additional_info : AWS::TaxSettings::ChileAdditionalInfo, "chileAdditionalInfo"

    # Additional tax information associated with your TRN in France.
    member france_additional_info : AWS::TaxSettings::FranceAdditionalInfo, "franceAdditionalInfo"

    # Additional tax information associated with your TRN in Monaco.
    member monaco_additional_info : AWS::TaxSettings::MonacoAdditionalInfo, "monacoAdditionalInfo"

    # Additional tax information associated with your Tax Registration
    # Number (TRN) in Germany.
    member germany_additional_info : AWS::TaxSettings::GermanyAdditionalInfo, "germanyAdditionalInfo"

    # Additional tax information associated with your Tax Registration
    # Number (TRN) in Mexico.
    member mexico_additional_info : AWS::TaxSettings::MexicoAdditionalInfo, "mexicoAdditionalInfo"

    # Additional tax information associated with your Tax Registration
    # Number (TRN) in Colombia.
    member colombia_additional_info : AWS::TaxSettings::ColombiaAdditionalInfo, "colombiaAdditionalInfo"

    # Additional tax information associated with your Tax Registration
    # Number (TRN) in the United Arab Emirates.
    member united_arab_emirates_additional_info : AWS::TaxSettings::UnitedArabEmiratesAdditionalInfo, "unitedArabEmiratesAdditionalInfo"

    # Additional tax information associated with your Tax Registration
    # Number (TRN) in Norway.
    member norway_additional_info : AWS::TaxSettings::NorwayAdditionalInfo, "norwayAdditionalInfo"

    # Additional tax information associated with your Tax Registration
    # Number (TRN) in New Zealand.
    member new_zealand_additional_info : AWS::TaxSettings::NewZealandAdditionalInfo, "newZealandAdditionalInfo"

    define_shape_methods
  end

  # The details of the address associated with the TRN information.
  class Address
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The postal code associated with the address.
    member postal_code : ::String, "postalCode", required: true

    # **Required.**
    # The country code for the country that the address is in.
    member country_code : ::String, "countryCode", required: true

    # The first line of the address.
    member address_line1 : ::String, "addressLine1", default: "Unknown"

    # The second line of the address, if applicable.
    member address_line2 : ::String, "addressLine2"

    # The third line of the address, if applicable. Currently, the Tax
    # Settings API accepts the `addressLine3` parameter only for Saudi
    # Arabia. When you specify a TRN in Saudi Arabia, you must enter the
    # `addressLine3` and specify the building number for the address. For
    # example, you might enter `1234`.
    member address_line3 : ::String, "addressLine3"

    # The district or county the address is located.
    #
    # **Note:**
    #
    # For addresses in Brazil, this parameter uses the name of the
    # neighborhood. When you set a TRN in Brazil, use `districtOrCounty` for
    # the neighborhood name.
    member district_or_county : ::String, "districtOrCounty"

    # The city that the address is in.
    member city : ::String, "city", default: "Unknown"

    # The state, region, or province that the address is located. This field
    # is only required for Canada, India, United Arab Emirates, Romania, and
    # Brazil (CPF). It is optional for all other countries.
    #
    # If this is required for tax settings, use the same name as shown on
    # the **Tax Settings** page.
    member state_or_region : ::String, "stateOrRegion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::AddressRoleType, AddressRoleType,
    {TaxAddress, "TaxAddress", ""},
    {BillingAddress, "BillingAddress", ""},
    {ContactAddress, "ContactAddress", ""},
  )

  struct AttachmentUploadExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Failed to upload the tax exemption document to Amazon Web Services
  # Support case.
  class AttachmentUploadException < ServiceError
    json_error AttachmentUploadExceptionPayload, message: message, message_key: "message"
  end

  # The address domain associate with the tax information.
  class Authority
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The country code for the country that the address is in.
    member country : ::String, "country", required: true

    # The state that the address is located.
    member state : ::String, "state"

    define_shape_methods
  end

  # The error object for representing failures in the
  # `BatchDeleteTaxRegistration` operation.
  class BatchDeleteTaxRegistrationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique account identifier for the account whose tax registration
    # couldn't be deleted during the `BatchDeleteTaxRegistration` operation.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The error message for an individual failure in the
    # `BatchDeleteTaxRegistration` operation.
    member message : ::String, "message", required: true

    # The error code for an individual failure in BatchDeleteTaxRegistration
    # operation.
    member code : ::String, "code"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ", code="
      @code.inspect(io)
      io << ">"
    end
  end

  class BatchDeleteTaxRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of unique account identifiers.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class BatchDeleteTaxRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of errors for the accounts the TRN information could not be
    # deleted for.
    member errors : ::Array(AWS::TaxSettings::BatchDeleteTaxRegistrationError), "errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchGetTaxExemptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of unique account identifiers.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class BatchGetTaxExemptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tax exemption details map of accountId and tax exemption details.
    member tax_exemption_details_map : ::Hash(::String, AWS::TaxSettings::TaxExemptionDetails), "taxExemptionDetailsMap"

    # The list of accounts that failed to get tax exemptions.
    member failed_accounts : ::Array(::String), "failedAccounts"

    define_shape_methods
  end

  # The error object for representing failures in the
  # `BatchPutTaxRegistration` operation.
  class BatchPutTaxRegistrationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique account identifier for the account that the tax
    # registration couldn't be added, or updated during the
    # `BatchPutTaxRegistration` operation.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The error message for an individual failure in the
    # `BatchPutTaxRegistration` operation.
    member message : ::String, "message", required: true

    # The error code for an individual failure in the
    # `BatchPutTaxRegistration` operation.
    member code : ::String, "code"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ", code="
      @code.inspect(io)
      io << ">"
    end
  end

  class BatchPutTaxRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of unique account identifiers.
    member account_ids : ::Array(::String), "accountIds", required: true

    # **Required.**
    # Your TRN information that will be stored to the accounts mentioned in
    # `putEntries`.
    member tax_registration_entry : AWS::TaxSettings::TaxRegistrationEntry, "taxRegistrationEntry", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_ids="
      @account_ids.inspect(io)
      io << ", tax_registration_entry="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchPutTaxRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of errors for the accounts the TRN information could not be added
    # or updated to.
    member errors : ::Array(AWS::TaxSettings::BatchPutTaxRegistrationError), "errors", required: true

    # The status of your TRN stored in the system after processing. Based on
    # the validation occurring on the TRN, the status can be `Verified`,
    # `Pending` or `Rejected`.
    member status : (AWS::TaxSettings::TaxRegistrationStatus | ::String), "status", converter: AWS::TaxSettings::Converters::TaxRegistrationStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " errors="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ">"
    end
  end

  # Additional tax information associated with your TRN in Belgium.
  class BelgiumAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Peppol ID for electronic invoicing in Belgium.
    member peppol_id : ::String, "peppolId"

    # Indicates whether the Mercurius e-invoicing box is enabled for
    # business-to-government (B2G) invoicing in Belgium.
    member is_mercurius_box_enabled : ::Bool, "isMercuriusBoxEnabled"

    define_shape_methods
  end

  # Additional tax information associated with your TRN in Brazil.
  class BrazilAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Cadastro de Contribuintes Mobiliários (CCM) code for your TRN in
    # Brazil. This only applies for a CNPJ tax type for the São Paulo
    # municipality.
    member ccm_code : ::String, "ccmCode"

    # Legal nature of business, based on your TRN in Brazil. This only
    # applies for a CNPJ tax type.
    member legal_nature_code : ::String, "legalNatureCode"

    define_shape_methods
  end

  # Additional tax information associated with your TRN in Canada .
  class CanadaAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The provincial sales tax ID for your TRN in Canada. This parameter can
    # represent the following:
    #
    # - Provincial sales tax ID number for British Columbia and Saskatchewan
    #   provinces
    # - Manitoba retail sales tax ID number for Manitoba province
    # - Quebec sales tax ID number for Quebec province
    #
    # The Tax Setting API only accepts this parameter if the TRN is
    # specified for the previous provinces. For other provinces, the Tax
    # Settings API doesn't accept this parameter.
    member provincial_sales_tax_id : ::String, "provincialSalesTaxId"

    # The Quebec Sales Tax ID number. Leave blank if you do not have a
    # Quebec Sales Tax ID number.
    member canada_quebec_sales_tax_number : ::String, "canadaQuebecSalesTaxNumber"

    # Manitoba Retail Sales Tax ID number. Customers purchasing Amazon Web
    # Services services for resale in Manitoba must provide a valid Retail
    # Sales Tax ID number for Manitoba. Leave this blank if you do not have
    # a Retail Sales Tax ID number in Manitoba or are not purchasing Amazon
    # Web Services services for resale.
    member canada_retail_sales_tax_number : ::String, "canadaRetailSalesTaxNumber"

    # The value for this parameter must be `true` if the
    # `provincialSalesTaxId` value is provided for a TRN in British
    # Columbia, Saskatchewan, or Manitoba provinces.
    #
    # To claim a provincial sales tax (PST) and retail sales tax (RST)
    # reseller exemption, you must confirm that purchases from this account
    # were made for resale. Otherwise, remove the PST or RST number from the
    # `provincialSalesTaxId` parameter from your request.
    member is_reseller_account : ::Bool, "isResellerAccount"

    define_shape_methods
  end

  struct CaseCreationLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # You've exceeded the Amazon Web Services Support case creation limit for
  # your account.
  class CaseCreationLimitExceededException < ServiceError
    json_error CaseCreationLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Additional tax information associated with your TRN in Chile.
  class ChileAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of tax document. For Chile, this can be `Invoice` or
    # `Receipt`.
    member document_type : (AWS::TaxSettings::ChileDocumentType | ::String), "documentType", converter: AWS::TaxSettings::Converters::ChileDocumentType

    # The business activity code of the taxpayer in Chile. This must be the
    # activity code shown on your SII (Servicio de Impuestos Internos) tax
    # profile. For the list of valid activity codes, see [SII activity
    # codes](https://www.sii.cl/ayudas/ayudas_por_servicios/1956-codigos-1959.html).
    member business_activity : ::String, "businessActivity"

    define_shape_methods
  end

  # The type of tax document for Chile.
  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::ChileDocumentType, ChileDocumentType,
    {Invoice, "Invoice", ""},
    {Receipt, "Receipt", ""},
  )

  # Contains additional tax information associated with your Tax
  # Registration Number (TRN) in Colombia, derived from your Registro Único
  # Tributario (RUT) document.
  class ColombiaAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DIAN fiscal responsibility codes from Box 53 of the RUT document
    # (for example, `48` for value-added tax (VAT) responsibility).
    member responsibility_codes : ::Array(::String), "responsibilityCodes"

    # The taxpayer category from Box 24 of the RUT document (`1` for a legal
    # entity, `2` for a natural person).
    member taxpayer_type_code : ::String, "taxpayerTypeCode"

    # The issue date of the RUT document from Box 61, in `YYYY-MM-DD`
    # format.
    member issue_date : ::String, "issueDate"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # 409
    member error_code : ::String, "errorCode"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ", error_code="
      @error_code.inspect(io)
      io << ">"
    end
  end

  # The exception when the input is creating conflict with the given state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::CustomerType, CustomerType,
    {Business, "Business", ""},
    {Individual, "Individual", ""},
  )

  class DeleteSupplementalTaxRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique authority Id for the supplemental TRN information that
    # needs to be deleted.
    member authority_id : ::String, "authorityId", required: true

    define_shape_methods
  end

  class DeleteSupplementalTaxRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteTaxRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique account identifier for the TRN information that needs to be
    # deleted. If this isn't passed, the account ID corresponding to the
    # credentials of the API caller will be used for this parameter.
    member account_id : ::String, "accountId"

    define_shape_methods
  end

  class DeleteTaxRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The location of the Amazon S3 bucket that you specify to download your
  # tax documents to.
  class DestinationS3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your Amazon S3 bucket that you specify to download your
    # tax documents to.
    member bucket : ::String, "bucket", required: true

    # The Amazon S3 object prefix that you specify for your tax document
    # file.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # Additional tax information to specify for a TRN in Egypt.
  class EgyptAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identification number provided by the Egypt Tax Authority.
    member unique_identification_number : ::String, "uniqueIdentificationNumber"

    # The expiration date of the unique identification number provided by
    # the Egypt Tax Authority.
    member unique_identification_number_expiration_date : ::String, "uniqueIdentificationNumberExpirationDate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::EntityExemptionAccountStatus, EntityExemptionAccountStatus,
    {None, "None", ""},
    {Valid, "Valid", ""},
    {Expired, "Expired", ""},
    {Pending, "Pending", ""},
  )

  # Additional tax information associated with your TRN in Estonia.
  class EstoniaAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Registry commercial code (RCC) for your TRN in Estonia. This value is
    # an eight-numeric string, such as `12345678`.
    member registry_commercial_code : ::String, "registryCommercialCode", required: true

    define_shape_methods
  end

  # The exemption certificate.
  class ExemptionCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The exemption certificate file name.
    member document_name : ::String, "documentName", required: true

    # **Required.**
    # The exemption certificate file content.
    member document_file : ::Bytes, "documentFile", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  # Additional tax information associated with your TRN in France.
  class FranceAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SIREN number for the company in France. Must be a 9-digit number.
    member siren_number : ::String, "sirenNumber", required: true

    # The routing code used for electronic invoicing (e-invoicing) for the
    # company in France.
    member e_invoice_routing_code : ::String, "eInvoiceRoutingCode"

    define_shape_methods
  end

  # Additional tax information associated with your TRN in Georgia.
  class GeorgiaAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The legal person or physical person assigned to this TRN in Georgia.
    member person_type : (AWS::TaxSettings::PersonType | ::String), "personType", converter: AWS::TaxSettings::Converters::PersonType, required: true

    define_shape_methods
  end

  # Contains additional tax information associated with your Tax
  # Registration Number (TRN) in Germany, such as the economic
  # identification number and Steuernummer.
  class GermanyAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The economic identification number (Wirtschafts-Identifikationsnummer,
    # or W-IdNr) in Germany.
    member economic_identification_number : ::String, "economicIdentificationNumber"

    # The Steuernummer (tax number issued by the local tax office) in
    # Germany.
    member steuernummer : ::String, "steuernummer"

    define_shape_methods
  end

  class GetTaxExemptionTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetTaxExemptionTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The supported types of tax exemptions.
    member tax_exemption_types : ::Array(AWS::TaxSettings::TaxExemptionType), "taxExemptionTypes"

    define_shape_methods
  end

  class GetTaxInheritanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetTaxInheritanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tax inheritance status.
    member heritage_status : (AWS::TaxSettings::HeritageStatus | ::String), "heritageStatus", converter: AWS::TaxSettings::Converters::HeritageStatus

    define_shape_methods
  end

  class GetTaxRegistrationDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 bucket that you specify to download your tax documents
    # to.
    member destination_s3_location : AWS::TaxSettings::DestinationS3Location, "destinationS3Location"

    # **Required.**
    # The metadata for your tax document.
    member tax_document_metadata : AWS::TaxSettings::TaxDocumentMetadata, "taxDocumentMetadata", required: true

    define_shape_methods
  end

  class GetTaxRegistrationDocumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The file path of the Amazon S3 bucket where you want to download your
    # tax document to.
    member destination_file_path : ::String, "destinationFilePath"

    # The Amazon S3 presigned URL of the tax registration document.
    member presigned_s3_url : ::String, "presignedS3Url"

    define_shape_methods
  end

  class GetTaxRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Your unique account identifier.
    member account_id : ::String, "accountId"

    define_shape_methods
  end

  class GetTaxRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # TRN information of the account mentioned in the request.
    member tax_registration : AWS::TaxSettings::TaxRegistration, "taxRegistration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tax_registration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Additional tax information to specify for a TRN in Greece.
  class GreeceAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The code of contracting authority for e-invoicing.
    member contracting_authority_code : ::String, "contractingAuthorityCode"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::HeritageStatus, HeritageStatus,
    {OptIn, "OptIn", ""},
    {OptOut, "OptOut", ""},
  )

  # Additional tax information in India.
  class IndiaAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # India pan information associated with the account.
    member pan : ::String, "pan"

    define_shape_methods
  end

  # Additional tax information associated with your TRN in Indonesia.
  class IndonesiaAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tax registration number type.
    member tax_registration_number_type : (AWS::TaxSettings::IndonesiaTaxRegistrationNumberType | ::String), "taxRegistrationNumberType", converter: AWS::TaxSettings::Converters::IndonesiaTaxRegistrationNumberType

    # Exception code if you are designated by Directorate General of
    # Taxation (DGT) as a VAT collector, non-collected VAT, or VAT-exempt
    # customer.
    member ppn_exception_designation_code : ::String, "ppnExceptionDesignationCode"

    # VAT-exempt customers have a Directorate General of Taxation (DGT)
    # exemption letter or certificate (Surat Keterangan Bebas) decision
    # number. Non-collected VAT have a DGT letter or certificate (Surat
    # Keterangan Tidak Dipungut).
    member decision_number : ::String, "decisionNumber"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::IndonesiaTaxRegistrationNumberType, IndonesiaTaxRegistrationNumberType,
    {Nik, "NIK", ""},
    {PassportNumber, "PassportNumber", ""},
    {Npwp, "NPWP", ""},
    {Nitku, "NITKU", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::Industries, Industries,
    {CirculatingOrg, "CirculatingOrg", ""},
    {ProfessionalOrg, "ProfessionalOrg", ""},
    {Banks, "Banks", ""},
    {Insurance, "Insurance", ""},
    {PensionAndBenefitFunds, "PensionAndBenefitFunds", ""},
    {DevelopmentAgencies, "DevelopmentAgencies", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # 500
    member error_code : ::String, "errorCode"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ", error_code="
      @error_code.inspect(io)
      io << ">"
    end
  end

  # The exception thrown when an unexpected error occurs when processing a
  # request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Additional tax information associated with your TRN in Israel.
  class IsraelAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Dealer type for your TRN in Israel. If you're not a local authorized
    # dealer with an Israeli VAT ID, specify your tax identification number
    # so that Amazon Web Services can send you a compliant tax invoice.
    member dealer_type : (AWS::TaxSettings::IsraelDealerType | ::String), "dealerType", converter: AWS::TaxSettings::Converters::IsraelDealerType, required: true

    # **Required.**
    # Customer type for your TRN in Israel. The value can be `Business` or
    # `Individual`. Use `Business`for entities such as not-for-profit and
    # financial institutions.
    member customer_type : (AWS::TaxSettings::IsraelCustomerType | ::String), "customerType", converter: AWS::TaxSettings::Converters::IsraelCustomerType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::IsraelCustomerType, IsraelCustomerType,
    {Business, "Business", ""},
    {Individual, "Individual", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::IsraelDealerType, IsraelDealerType,
    {Authorized, "Authorized", ""},
    {NonAuthorized, "Non-authorized", ""},
  )

  # Additional tax information associated with your TRN in Italy.
  class ItalyAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Additional tax information to specify for a TRN in Italy. Use
    # CodiceDestinatario to receive your invoices via web service (API) or
    # FTP.
    member sdi_account_id : ::String, "sdiAccountId"

    # The tender procedure identification code.
    member cig_number : ::String, "cigNumber"

    # Additional tax information to specify for a TRN in Italy. This is
    # managed by the Interministerial Committee for Economic Planning (CIPE)
    # which characterizes every public investment project (Individual
    # Project Code).
    member cup_number : ::String, "cupNumber"

    # List of service tax codes for your TRN in Italy. You can use your
    # customer tax code as part of a VAT Group.
    member tax_code : ::String, "taxCode"

    # The customer type for tax registration in Italy. Valid values are
    # `Business` or `Individual`.
    member customer_type : (AWS::TaxSettings::CustomerType | ::String), "customerType", converter: AWS::TaxSettings::Converters::CustomerType

    define_shape_methods
  end

  # The jurisdiction details of the TRN information of the customers. This
  # doesn't contain full legal address, and contains only country code and
  # state/region/province.
  class Jurisdiction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The country code of the jurisdiction.
    member country_code : ::String, "countryCode", required: true

    # The state, region, or province associated with the country of the
    # jurisdiction, if applicable.
    member state_or_region : ::String, "stateOrRegion"

    define_shape_methods
  end

  # Additional tax information associated with your TRN in Kenya.
  class KenyaAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The legal person or physical person assigned to this TRN in Kenya.
    member person_type : (AWS::TaxSettings::PersonType | ::String), "personType", converter: AWS::TaxSettings::Converters::PersonType, required: true

    define_shape_methods
  end

  class ListSupplementalTaxRegistrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of `taxRegistrations` results you want in one response.
    member max_results : ::Int32, "maxResults"

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSupplementalTaxRegistrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of supplemental tax registrations.
    member tax_registrations : ::Array(AWS::TaxSettings::SupplementalTaxRegistration), "taxRegistrations", required: true

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tax_registrations="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTaxExemptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of results you want in one response.
    member max_results : ::Int32, "maxResults"

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTaxExemptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    # The tax exemption details map of `accountId` and tax exemption
    # details.
    member tax_exemption_details_map : ::Hash(::String, AWS::TaxSettings::TaxExemptionDetails), "taxExemptionDetailsMap"

    define_shape_methods
  end

  class ListTaxRegistrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Number of `accountDetails` results you want in one response.
    member max_results : ::Int32, "maxResults"

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTaxRegistrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of account details. This contains account Ids and TRN
    # Information for each of the linked accounts.
    member account_details : ::Array(AWS::TaxSettings::AccountDetails), "accountDetails", required: true

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_details="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Additional tax information associated with your TRN in Malaysia.
  class MalaysiaAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of service tax codes for your TRN in Malaysia.
    member service_tax_codes : ::Array((AWS::TaxSettings::MalaysiaServiceTaxCode | ::String)), "serviceTaxCodes", default: ::Array((AWS::TaxSettings::MalaysiaServiceTaxCode | ::String)).new, converter: ::JSON::ArrayConverter(AWS::TaxSettings::Converters::MalaysiaServiceTaxCode)

    # The tax information number in Malaysia.
    #
    # For individual, you can specify the `taxInformationNumber` in
    # `MalaysiaAdditionalInfo` with NRIC type, and a valid MyKad or NRIC
    # number. For business resellers, you must specify a
    # `businessRegistrationNumber` and `taxInformationNumber` in
    # `MalaysiaAdditionalInfo` with a sales and service tax (SST) type and a
    # valid SST number.
    #
    # For business resellers with service codes, you must specify
    # `businessRegistrationNumber`, `taxInformationNumber`, and distinct
    # `serviceTaxCodes` in `MalaysiaAdditionalInfo` with a SST type and
    # valid sales and service tax (SST) number. By using this API operation,
    # Amazon Web Services registers your self-declaration that you’re an
    # authorized business reseller registered with the Royal Malaysia
    # Customs Department (RMCD), and have a valid SST number.
    member tax_information_number : ::String, "taxInformationNumber"

    # The tax registration number (TRN) in Malaysia.
    #
    # For individual, you can specify the `taxInformationNumber` in
    # `MalaysiaAdditionalInfo` with NRIC type, and a valid MyKad or NRIC
    # number. For business, you must specify a `businessRegistrationNumber`
    # in `MalaysiaAdditionalInfo` with a TIN type and tax identification
    # number. For business resellers, you must specify a
    # `businessRegistrationNumber` and `taxInformationNumber` in
    # `MalaysiaAdditionalInfo` with a sales and service tax (SST) type and a
    # valid SST number.
    #
    # For business resellers with service codes, you must specify
    # `businessRegistrationNumber`, `taxInformationNumber`, and distinct
    # `serviceTaxCodes` in `MalaysiaAdditionalInfo` with a SST type and
    # valid sales and service tax (SST) number. By using this API operation,
    # Amazon Web Services registers your self-declaration that you’re an
    # authorized business reseller registered with the Royal Malaysia
    # Customs Department (RMCD), and have a valid SST number.
    member business_registration_number : ::String, "businessRegistrationNumber"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::MalaysiaServiceTaxCode, MalaysiaServiceTaxCode,
    {Consultancy, "Consultancy", ""},
    {DigitalSvcElectronicMedium, "Digital Service And Electronic Medium", ""},
    {ItServices, "IT Services", ""},
    {TrainingOrCoaching, "Training Or Coaching", ""},
  )

  # Contains additional tax information associated with your Tax
  # Registration Number (TRN) in Mexico, such as the SAT tax regime and CFDI
  # usage code.
  class MexicoAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The SAT-assigned tax regime code for your business in Mexico. Must be
    # a 3-digit number (for example, `601` for General de Ley Personas
    # Morales).
    member tax_regime : ::String, "taxRegime"

    # The full name of the SAT tax regime associated with your business in
    # Mexico.
    member tax_regime_full_name : ::String, "taxRegimeFullName"

    # The SAT CFDI usage code that identifies the purpose of the invoice in
    # Mexico (for example, `G01` for goods acquisition, `S01` for no tax
    # effects).
    member cfdi_usage_code : ::String, "cfdiUsageCode"

    define_shape_methods
  end

  # Additional tax information associated with your TRN in Monaco.
  class MonacoAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The business number for the company in Monaco. Can be up to 12
    # alphanumeric characters.
    member business_number : ::String, "businessNumber", required: true

    define_shape_methods
  end

  # Contains additional tax information associated with your Tax
  # Registration Number (TRN) in New Zealand, such as the Peppol ID used for
  # electronic invoicing (e-invoicing).
  class NewZealandAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Peppol ID used for electronic invoicing (e-invoicing) in New
    # Zealand. Must be your 13-digit New Zealand Business Number (NZBN),
    # without the `0088` scheme prefix. Only accepted when the `sector` is
    # `Government`.
    member peppol_id : ::String, "peppolId"

    define_shape_methods
  end

  # Contains additional tax information associated with your Tax
  # Registration Number (TRN) in Norway, such as the tax registration number
  # type and the Peppol ID used for electronic invoicing (e-invoicing).
  class NorwayAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Treated as TaxRegistrationNumber when absent.
    member tax_registration_number_type : (AWS::TaxSettings::NorwayTaxRegistrationNumberType | ::String), "taxRegistrationNumberType", converter: AWS::TaxSettings::Converters::NorwayTaxRegistrationNumberType

    # The Peppol ID used for electronic invoicing (e-invoicing) in Norway.
    # Must be a valid 9-digit Norwegian Organisation Number, without the
    # `0192` scheme prefix.
    member peppol_id : ::String, "peppolId"

    define_shape_methods
  end

  # The tax registration number type in Norway.
  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::NorwayTaxRegistrationNumberType, NorwayTaxRegistrationNumberType,
    {TaxRegistrationNumber, "TaxRegistrationNumber", "VAT registration number (MVA)."},
    {LocalRegistrationNumber, "LocalRegistrationNumber", "Norwegian Organisation Number of a non-VAT registered business."},
  )

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::PersonType, PersonType,
    {LegalPerson, "Legal Person", ""},
    {PhysicalPerson, "Physical Person", ""},
    {Business, "Business", ""},
  )

  # Additional tax information associated with your TRN in the Philippines.
  class PhilippinesAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether the account is VAT-registered with the Philippines
    # Bureau of Internal Revenue (BIR).
    member is_vat_registered : ::Bool, "isVatRegistered"

    define_shape_methods
  end

  # Additional tax information associated with your TRN in Poland.
  class PolandAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The individual tax registration number (NIP). Individual NIP is valid
    # for other taxes excluding VAT purposes.
    member individual_registration_number : ::String, "individualRegistrationNumber"

    # True if your business is a member of a VAT group with a NIP active for
    # VAT purposes. Otherwise, this is false.
    member is_group_vat_enabled : ::Bool, "isGroupVatEnabled"

    # The tax registration number type. Valid values are
    # `EUTaxRegistrationNumber`, `LocalTaxRegistrationNumber`, or
    # `LocalRegistrationNumber`.
    member tax_registration_number_type : (AWS::TaxSettings::PolandTaxRegistrationNumberType | ::String), "taxRegistrationNumberType", converter: AWS::TaxSettings::Converters::PolandTaxRegistrationNumberType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::PolandTaxRegistrationNumberType, PolandTaxRegistrationNumberType,
    {EuTaxRegistrationNumber, "EUTaxRegistrationNumber", ""},
    {LocalTaxRegistrationNumber, "LocalTaxRegistrationNumber", ""},
    {LocalRegistrationNumber, "LocalRegistrationNumber", ""},
  )

  class PutSupplementalTaxRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The supplemental TRN information that will be stored for the caller
    # account ID.
    member tax_registration_entry : AWS::TaxSettings::SupplementalTaxRegistrationEntry, "taxRegistrationEntry", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tax_registration_entry="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutSupplementalTaxRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique authority ID for the supplemental TRN information that was
    # stored.
    member authority_id : ::String, "authorityId", required: true

    # **Required.**
    # The status of the supplemental TRN stored in the system after
    # processing. Based on the validation occurring on the TRN, the status
    # can be `Verified`, `Pending`, `Rejected`, or `Deleted`.
    member status : (AWS::TaxSettings::TaxRegistrationStatus | ::String), "status", converter: AWS::TaxSettings::Converters::TaxRegistrationStatus, required: true

    define_shape_methods
  end

  class PutTaxExemptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of unique account identifiers.
    member account_ids : ::Array(::String), "accountIds", required: true

    # **Required.**
    member authority : AWS::TaxSettings::Authority, "authority", required: true

    # **Required.**
    # The exemption type. Use the supported tax exemption type description.
    member exemption_type : ::String, "exemptionType", required: true

    # **Required.**
    member exemption_certificate : AWS::TaxSettings::ExemptionCertificate, "exemptionCertificate", required: true

    define_shape_methods
  end

  class PutTaxExemptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The customer support case ID.
    member case_id : ::String, "caseId"

    define_shape_methods
  end

  class PutTaxInheritanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tax inheritance status.
    member heritage_status : (AWS::TaxSettings::HeritageStatus | ::String), "heritageStatus", converter: AWS::TaxSettings::Converters::HeritageStatus

    define_shape_methods
  end

  class PutTaxInheritanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutTaxRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Your unique account identifier.
    member account_id : ::String, "accountId"

    # **Required.**
    # Your TRN information that will be stored to the account mentioned in
    # `accountId`.
    member tax_registration_entry : AWS::TaxSettings::TaxRegistrationEntry, "taxRegistrationEntry", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", tax_registration_entry="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutTaxRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of your TRN stored in the system after processing. Based on
    # the validation occurring on the TRN, the status can be `Verified`,
    # `Pending` or `Rejected`.
    member status : (AWS::TaxSettings::TaxRegistrationStatus | ::String), "status", converter: AWS::TaxSettings::Converters::TaxRegistrationStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::RegistrationType, RegistrationType,
    {IntraEu, "Intra-EU", ""},
    {Local, "Local", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # 404
    member error_code : ::String, "errorCode"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ", error_code="
      @error_code.inspect(io)
      io << ">"
    end
  end

  # The exception thrown when the input doesn't have a resource associated
  # to it.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Additional tax information to specify for a TRN in Romania.
  class RomaniaAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tax registration number type. The value can be
    # `TaxRegistrationNumber` or `LocalRegistrationNumber`.
    member tax_registration_number_type : (AWS::TaxSettings::TaxRegistrationNumberType | ::String), "taxRegistrationNumberType", converter: AWS::TaxSettings::Converters::TaxRegistrationNumberType, required: true

    define_shape_methods
  end

  # Additional tax information associated with your TRN in Saudi Arabia.
  class SaudiArabiaAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tax registration number type.
    member tax_registration_number_type : (AWS::TaxSettings::SaudiArabiaTaxRegistrationNumberType | ::String), "taxRegistrationNumberType", converter: AWS::TaxSettings::Converters::SaudiArabiaTaxRegistrationNumberType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::SaudiArabiaTaxRegistrationNumberType, SaudiArabiaTaxRegistrationNumberType,
    {TaxRegistrationNumber, "TaxRegistrationNumber", ""},
    {TaxIdentificationNumber, "TaxIdentificationNumber", ""},
    {CommercialRegistrationNumber, "CommercialRegistrationNumber", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::Sector, Sector,
    {Business, "Business", ""},
    {Individual, "Individual", ""},
    {PublicInstitutions, "Government", ""},
  )

  # The Amazon S3 bucket in your account where your tax document is located.
  class SourceS3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your Amazon S3 bucket that your tax document is located.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # The object key of your tax document object in Amazon S3.
    member key : ::String, "key", required: true

    define_shape_methods
  end

  # Additional tax information associated with your TRN in South Korea.
  class SouthKoreaAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The business legal name based on the most recently uploaded tax
    # registration certificate.
    member business_representative_name : ::String, "businessRepresentativeName", required: true

    # **Required.**
    # Line of business based on the most recently uploaded tax registration
    # certificate.
    member line_of_business : ::String, "lineOfBusiness", required: true

    # **Required.**
    # Item of business based on the most recently uploaded tax registration
    # certificate.
    member item_of_business : ::String, "itemOfBusiness", required: true

    define_shape_methods
  end

  # Additional tax information associated with your TRN in Spain.
  class SpainAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The registration type in Spain.
    member registration_type : (AWS::TaxSettings::RegistrationType | ::String), "registrationType", converter: AWS::TaxSettings::Converters::RegistrationType, required: true

    define_shape_methods
  end

  # Supplemental TRN details.
  class SupplementalTaxRegistration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The supplemental TRN unique identifier.
    member registration_id : ::String, "registrationId", required: true

    # **Required.**
    # Type of supplemental TRN. Currently, this can only be VAT.
    member registration_type : (AWS::TaxSettings::SupplementalTaxRegistrationType | ::String), "registrationType", converter: AWS::TaxSettings::Converters::SupplementalTaxRegistrationType, required: true

    # **Required.**
    # The legal name associated with your TRN registration.
    member legal_name : ::String, "legalName", required: true

    # **Required.**
    member address : AWS::TaxSettings::Address, "address", required: true

    # **Required.**
    # Unique authority ID for the supplemental TRN.
    member authority_id : ::String, "authorityId", required: true

    # **Required.**
    # The status of your TRN.
    member status : (AWS::TaxSettings::TaxRegistrationStatus | ::String), "status", converter: AWS::TaxSettings::Converters::TaxRegistrationStatus, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registration_id="
      io << "[REDACTED]"
      io << ", registration_type="
      io << "[REDACTED]"
      io << ", legal_name="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", authority_id="
      io << "[REDACTED]"
      io << ", status="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The supplemental TRN information to provide when adding or updating a
  # supplemental TRN.
  class SupplementalTaxRegistrationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The supplemental TRN unique identifier.
    member registration_id : ::String, "registrationId", required: true

    # **Required.**
    # Type of supplemental TRN. Currently, this can only be VAT.
    member registration_type : (AWS::TaxSettings::SupplementalTaxRegistrationType | ::String), "registrationType", converter: AWS::TaxSettings::Converters::SupplementalTaxRegistrationType, required: true

    # **Required.**
    # The legal name associated with your TRN registration.
    member legal_name : ::String, "legalName", required: true

    # **Required.**
    member address : AWS::TaxSettings::Address, "address", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registration_id="
      io << "[REDACTED]"
      io << ", registration_type="
      io << "[REDACTED]"
      io << ", legal_name="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::SupplementalTaxRegistrationType, SupplementalTaxRegistrationType,
    {Vat, "VAT", ""},
  )

  # The metadata for your tax document.
  class TaxDocumentMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tax document access token, which contains information that the Tax
    # Settings API uses to locate the tax document.
    #
    # **Note:**
    #
    # If you update your tax registration, the existing
    # `taxDocumentAccessToken` won't be valid. To get the latest token, call
    # the `GetTaxRegistration` or `ListTaxRegistrations` API operation. This
    # token is valid for 24 hours.
    member tax_document_access_token : ::String, "taxDocumentAccessToken", required: true

    # **Required.**
    # The name of your tax document.
    member tax_document_name : ::String, "taxDocumentName", required: true

    define_shape_methods
  end

  # The tax exemption.
  class TaxExemption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The address domain associate with tax exemption.
    member authority : AWS::TaxSettings::Authority, "authority", required: true

    # **Required.**
    # The tax exemption type.
    member tax_exemption_type : AWS::TaxSettings::TaxExemptionType, "taxExemptionType", required: true

    # The tax exemption effective date.
    member effective_date : ::Time, "effectiveDate", converter: AWS::JSON::EpochSecondsConverter

    # The tax exemption expiration date.
    member expiration_date : ::Time, "expirationDate", converter: AWS::JSON::EpochSecondsConverter

    # The tax exemption recording time in the `TaxSettings` system.
    member system_effective_date : ::Time, "systemEffectiveDate", converter: AWS::JSON::EpochSecondsConverter

    # The tax exemption status.
    member status : (AWS::TaxSettings::EntityExemptionAccountStatus | ::String), "status", converter: AWS::TaxSettings::Converters::EntityExemptionAccountStatus

    define_shape_methods
  end

  # The tax exemption details.
  class TaxExemptionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Tax exemptions.
    member tax_exemptions : ::Array(AWS::TaxSettings::TaxExemption), "taxExemptions"

    # The indicator if the tax exemption is inherited from the consolidated
    # billing family management account.
    member heritage_obtained_details : ::Bool, "heritageObtainedDetails"

    # The consolidated billing family management account the tax exemption
    # inherited from.
    member heritage_obtained_parent_entity : ::String, "heritageObtainedParentEntity"

    # The reason of the heritage inheritance.
    member heritage_obtained_reason : ::String, "heritageObtainedReason"

    define_shape_methods
  end

  # The tax exemption type.
  class TaxExemptionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tax exemption's type display name.
    member display_name : ::String, "displayName"

    # The tax exemption's type description.
    member description : ::String, "description"

    # The tax exemption's applicable jurisdictions.
    member applicable_jurisdictions : ::Array(AWS::TaxSettings::Authority), "applicableJurisdictions"

    define_shape_methods
  end

  # Tax inheritance information associated with the account.
  class TaxInheritanceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Tax inheritance parent account information associated with the
    # account.
    member parent_entity_id : ::String, "parentEntityId"

    # Tax inheritance reason information associated with the account.
    member inheritance_obtained_reason : ::String, "inheritanceObtainedReason"

    define_shape_methods
  end

  # Your TRN information.
  class TaxRegistration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Your tax registration unique identifier.
    member registration_id : ::String, "registrationId", required: true

    # **Required.**
    # Type of your tax registration.
    member registration_type : (AWS::TaxSettings::TaxRegistrationType | ::String), "registrationType", converter: AWS::TaxSettings::Converters::TaxRegistrationType, required: true

    # **Required.**
    # The legal name associated with your TRN registration.
    member legal_name : ::String, "legalName", required: true

    # **Required.**
    # The status of your TRN. This can be either `Verified`, `Pending`,
    # `Deleted`, or `Rejected`. If the status is `Rejected`, see
    # `statusReason` for the reason.
    member status : (AWS::TaxSettings::TaxRegistrationStatus | ::String), "status", converter: AWS::TaxSettings::Converters::TaxRegistrationStatus, required: true

    # **Required.**
    # The legal address associated with your TRN registration.
    member legal_address : AWS::TaxSettings::Address, "legalAddress", required: true

    # The industry that describes your business. For business-to-business
    # (B2B) customers, specify Business. For business-to-consumer (B2C)
    # customers, specify Individual. For business-to-government (B2G),
    # specify Government. Note that certain values may not applicable for
    # the request country. Please refer to country specific information in
    # API document.
    member sector : (AWS::TaxSettings::Sector | ::String), "sector", converter: AWS::TaxSettings::Converters::Sector

    # The metadata for your tax document.
    member tax_document_metadatas : ::Array(AWS::TaxSettings::TaxDocumentMetadata), "taxDocumentMetadatas"

    # The email address to receive VAT invoices.
    member certified_email_id : ::String, "certifiedEmailId"

    # Additional tax information associated with your TRN.
    member additional_tax_information : AWS::TaxSettings::AdditionalInfoResponse, "additionalTaxInformation"

    # The reason that your TRN was rejected. This is returned only when
    # `status` is `Rejected`.
    member status_reason : AWS::TaxSettings::TaxRegistrationStatusReason, "statusReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registration_id="
      io << "[REDACTED]"
      io << ", registration_type="
      io << "[REDACTED]"
      io << ", legal_name="
      io << "[REDACTED]"
      io << ", status="
      io << "[REDACTED]"
      io << ", legal_address="
      io << "[REDACTED]"
      io << ", sector="
      io << "[REDACTED]"
      io << ", tax_document_metadatas="
      io << "[REDACTED]"
      io << ", certified_email_id="
      io << "[REDACTED]"
      io << ", additional_tax_information="
      io << "[REDACTED]"
      io << ", status_reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The tax registration document.
  class TaxRegistrationDocFile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tax registration document name.
    member file_name : ::String, "fileName", required: true

    # **Required.**
    # The tax registration document content.
    member file_content : ::Bytes, "fileContent", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  # Tax registration document information.
  class TaxRegistrationDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 location where your tax registration document is stored.
    member s3_location : AWS::TaxSettings::SourceS3Location, "s3Location"

    # The tax registration document.
    member file : AWS::TaxSettings::TaxRegistrationDocFile, "file"

    define_shape_methods
  end

  # The TRN information you provide when you add a new TRN, or update.
  class TaxRegistrationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Your tax registration unique identifier.
    member registration_id : ::String, "registrationId", required: true

    # **Required.**
    # Your tax registration type. This can be either `VAT` or `GST`.
    member registration_type : (AWS::TaxSettings::TaxRegistrationType | ::String), "registrationType", converter: AWS::TaxSettings::Converters::TaxRegistrationType, required: true

    # The legal name associated with your TRN.
    #
    # **Note:**
    #
    # If you're setting a TRN in Brazil, you don't need to specify the legal
    # name. For TRNs in other countries, you must specify the legal name.
    member legal_name : ::String, "legalName"

    # The legal address associated with your TRN.
    #
    # **Note:**
    #
    # If you're setting a TRN in Brazil for the CNPJ tax type, you don't
    # need to specify the legal address.
    #
    # For TRNs in other countries and for CPF tax types Brazil, you must
    # specify the legal address.
    member legal_address : AWS::TaxSettings::Address, "legalAddress"

    # The industry that describes your business. For business-to-business
    # (B2B) customers, specify Business. For business-to-consumer (B2C)
    # customers, specify Individual. For business-to-government (B2G),
    # specify Government.Note that certain values may not applicable for the
    # request country. Please refer to country specific information in API
    # document.
    member sector : (AWS::TaxSettings::Sector | ::String), "sector", converter: AWS::TaxSettings::Converters::Sector

    # Additional tax information associated with your TRN. You only need to
    # specify this parameter if Amazon Web Services collects any additional
    # information for your country within AdditionalInfoRequest.
    member additional_tax_information : AWS::TaxSettings::AdditionalInfoRequest, "additionalTaxInformation"

    # Additional details needed to verify your TRN information in Brazil.
    # You only need to specify this parameter when you set a TRN in Brazil
    # that is the CPF tax type.
    #
    # **Note:**
    #
    # Don't specify this parameter to set a TRN in Brazil of the CNPJ tax
    # type or to set a TRN for another country.
    member verification_details : AWS::TaxSettings::VerificationDetails, "verificationDetails"

    # The email address to receive VAT invoices.
    member certified_email_id : ::String, "certifiedEmailId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registration_id="
      io << "[REDACTED]"
      io << ", registration_type="
      io << "[REDACTED]"
      io << ", legal_name="
      io << "[REDACTED]"
      io << ", legal_address="
      io << "[REDACTED]"
      io << ", sector="
      io << "[REDACTED]"
      io << ", additional_tax_information="
      io << "[REDACTED]"
      io << ", verification_details="
      io << "[REDACTED]"
      io << ", certified_email_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::TaxRegistrationNumberType, TaxRegistrationNumberType,
    {TaxRegistrationNumber, "TaxRegistrationNumber", ""},
    {LocalRegistrationNumber, "LocalRegistrationNumber", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::TaxRegistrationStatus, TaxRegistrationStatus,
    {Verified, "Verified", ""},
    {Pending, "Pending", ""},
    {Deleted, "Deleted", ""},
    {Rejected, "Rejected", ""},
  )

  # The reason that a tax registration was rejected.
  class TaxRegistrationStatusReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A code that identifies the rejection reason (for example,
    # `NIT_MISMATCH` or `ENCRYPTED_PDF`). If the reason isn't recognized,
    # the value is `OTHER`. New codes might be added in the future.
    member code : ::String, "code"

    # A description of the rejection reason in English.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::TaxRegistrationType, TaxRegistrationType,
    {Vat, "VAT", ""},
    {Gst, "GST", ""},
    {Cpf, "CPF", ""},
    {Cnpj, "CNPJ", ""},
    {Sst, "SST", ""},
    {Tin, "TIN", ""},
    {Nric, "NRIC", ""},
    {Pan, "PAN", ""},
    {Nip, "NIP", ""},
    {Cuit, "CUIT", ""},
    {Cdi, "CDI", ""},
    {Rut, "RUT", ""},
    {Nie, "NIE", ""},
    {Ci, "CI", ""},
  )

  # Your TRN information with jurisdiction details. This doesn't contain the
  # full legal address associated with the TRN information.
  class TaxRegistrationWithJurisdiction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Your tax registration unique identifier.
    member registration_id : ::String, "registrationId", required: true

    # **Required.**
    # The type of your tax registration. This can be either `VAT` or `GST`.
    member registration_type : (AWS::TaxSettings::TaxRegistrationType | ::String), "registrationType", converter: AWS::TaxSettings::Converters::TaxRegistrationType, required: true

    # **Required.**
    # The legal name associated with your TRN information.
    member legal_name : ::String, "legalName", required: true

    # **Required.**
    # The status of your TRN. This can be either `Verified`, `Pending`,
    # `Deleted`, or `Rejected`. If the status is `Rejected`, see
    # `statusReason` for the reason.
    member status : (AWS::TaxSettings::TaxRegistrationStatus | ::String), "status", converter: AWS::TaxSettings::Converters::TaxRegistrationStatus, required: true

    # **Required.**
    # The jurisdiction associated with your TRN information.
    member jurisdiction : AWS::TaxSettings::Jurisdiction, "jurisdiction", required: true

    # The industry that describes your business. For business-to-business
    # (B2B) customers, specify Business. For business-to-consumer (B2C)
    # customers, specify Individual. For business-to-government (B2G),
    # specify Government.Note that certain values may not applicable for the
    # request country. Please refer to country specific information in API
    # document.
    member sector : (AWS::TaxSettings::Sector | ::String), "sector", converter: AWS::TaxSettings::Converters::Sector

    # The metadata for your tax document.
    member tax_document_metadatas : ::Array(AWS::TaxSettings::TaxDocumentMetadata), "taxDocumentMetadatas"

    # The email address to receive VAT invoices.
    member certified_email_id : ::String, "certifiedEmailId"

    # Additional tax information associated with your TRN.
    member additional_tax_information : AWS::TaxSettings::AdditionalInfoResponse, "additionalTaxInformation"

    # The reason that your TRN was rejected. This is returned only when
    # `status` is `Rejected`.
    member status_reason : AWS::TaxSettings::TaxRegistrationStatusReason, "statusReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registration_id="
      io << "[REDACTED]"
      io << ", registration_type="
      io << "[REDACTED]"
      io << ", legal_name="
      io << "[REDACTED]"
      io << ", status="
      io << "[REDACTED]"
      io << ", jurisdiction="
      io << "[REDACTED]"
      io << ", sector="
      io << "[REDACTED]"
      io << ", tax_document_metadatas="
      io << "[REDACTED]"
      io << ", certified_email_id="
      io << "[REDACTED]"
      io << ", additional_tax_information="
      io << "[REDACTED]"
      io << ", status_reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Additional tax information associated with your TRN in Turkey.
  class TurkeyAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tax office where you're registered. You can enter this information
    # as a string. The Tax Settings API will add this information to your
    # invoice. This parameter is required for business-to-business (B2B) and
    # business-to-government customers. It's not required for
    # business-to-consumer (B2C) customers.
    member tax_office : ::String, "taxOffice"

    # The Registered Electronic Mail (REM) that is used to send notarized
    # communication. This parameter is optional for business-to-business
    # (B2B) and business-to-government (B2G) customers. It's not required
    # for business-to-consumer (B2C) customers.
    member kep_email_id : ::String, "kepEmailId"

    # Secondary tax ID (“harcama birimi VKN”si”). If one isn't
    # provided, we will use your VKN as the secondary ID.
    member secondary_tax_id : ::String, "secondaryTaxId"

    # The industry information that tells the Tax Settings API if you're
    # subject to additional withholding taxes. This information required for
    # business-to-business (B2B) customers. This information is
    # conditionally mandatory for B2B customers who are subject to KDV tax.
    member industries : (AWS::TaxSettings::Industries | ::String), "industries", converter: AWS::TaxSettings::Converters::Industries

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::UaeTaxRegistrationNumberType, UaeTaxRegistrationNumberType,
    {VatTaxRegistrationNumber, "VATTaxRegistrationNumber", ""},
    {LocalTaxRegistrationNumber, "LocalTaxRegistrationNumber", "Corporate Income Tax (CIT)."},
  )

  # Additional tax information associated with your TRN in Ukraine.
  class UkraineAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tax registration type.
    member ukraine_trn_type : (AWS::TaxSettings::UkraineTrnType | ::String), "ukraineTrnType", converter: AWS::TaxSettings::Converters::UkraineTrnType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::UkraineTrnType, UkraineTrnType,
    {Business, "Business", ""},
    {Individual, "Individual", ""},
  )

  # Contains additional tax information associated with your Tax
  # Registration Number (TRN) in the United Arab Emirates, such as the TRN
  # type and the Peppol ID used for electronic invoicing (e-invoicing).
  class UnitedArabEmiratesAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of your TRN in the United Arab Emirates. Valid values are
    # `VATTaxRegistrationNumber` and `LocalTaxRegistrationNumber` (Corporate
    # Tax). This field must be provided.
    member tax_registration_number_type : (AWS::TaxSettings::UaeTaxRegistrationNumberType | ::String), "taxRegistrationNumberType", converter: AWS::TaxSettings::Converters::UaeTaxRegistrationNumberType

    # The Peppol ID used for electronic invoicing (e-invoicing) in the
    # United Arab Emirates. Optional. Must be a 10-digit number.
    member peppol_id : ::String, "peppolId"

    # Your trade license number in the United Arab Emirates. Optional. Must
    # be a 10-digit number.
    member trade_license_number : ::String, "tradeLicenseNumber"

    # Your Emirates ID. Optional. Must be in the format
    # `784-YYYY-NNNNNNN-N`.
    member emirates_id : ::String, "emiratesId"

    define_shape_methods
  end

  # Additional tax information to specify for a TRN in Uzbekistan.
  class UzbekistanAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tax registration number type. The tax registration number type
    # valid values are `Business` and `Individual`.
    member tax_registration_number_type : (AWS::TaxSettings::UzbekistanTaxRegistrationNumberType | ::String), "taxRegistrationNumberType", converter: AWS::TaxSettings::Converters::UzbekistanTaxRegistrationNumberType

    # The unique 12-digit number issued to identify VAT-registered
    # identities in Uzbekistan.
    member vat_registration_number : ::String, "vatRegistrationNumber"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::UzbekistanTaxRegistrationNumberType, UzbekistanTaxRegistrationNumberType,
    {Business, "Business", ""},
    {Individual, "Individual", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # 400
    member error_code : (AWS::TaxSettings::ValidationExceptionErrorCode | ::String), "errorCode", converter: AWS::TaxSettings::Converters::ValidationExceptionErrorCode

    # 400
    member field_list : ::Array(AWS::TaxSettings::ValidationExceptionField), "fieldList"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ", error_code="
      @error_code.inspect(io)
      io << ", field_list="
      @field_list.inspect(io)
      io << ">"
    end
  end

  # The exception when the input doesn't pass validation for at least one of
  # the input parameters.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::TaxSettings::ValidationExceptionErrorCode, ValidationExceptionErrorCode,
    {MalformedToken, "MalformedToken", ""},
    {ExpiredToken, "ExpiredToken", ""},
    {InvalidToken, "InvalidToken", ""},
    {FieldValidationFailed, "FieldValidationFailed", ""},
    {MissingInput, "MissingInput", ""},
    {NonIndiaCustomerCanNotSetPan, "NonIndiaCustomerCanNotSetPAN", ""},
    {GstExistenceBlockSetPan, "GSTExistenceBlockSetPAN", ""},
  )

  # The information about the specified parameter in the request that caused
  # an error.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter that caused a `ValidationException` error.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Required information to verify your TRN.
  class VerificationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Date of birth to verify your submitted TRN. Use the `YYYY-MM-DD`
    # format.
    member date_of_birth : ::String, "dateOfBirth"

    # The tax registration document, which is required for specific
    # countries such as Bangladesh, Kenya, South Korea and Spain.
    member tax_registration_documents : ::Array(AWS::TaxSettings::TaxRegistrationDocument), "taxRegistrationDocuments"

    define_shape_methods
  end

  # Additional tax information to specify for a TRN in Vietnam.
  class VietnamAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The enterprise identification number for tax registration. Required
    # when `vatCreditMethod` is `true`; must not be specified when it is
    # `false`.
    member enterprise_identification_number : ::String, "enterpriseIdentificationNumber"

    # The electronic transaction code number on the tax return document.
    # Required when `vatCreditMethod` is `true`; must not be specified when
    # it is `false`.
    member electronic_transaction_code_number : ::String, "electronicTransactionCodeNumber"

    # The payment voucher number on the tax return payment document.
    # Required when `vatCreditMethod` is `true`; must not be specified when
    # it is `false`.
    member payment_voucher_number : ::String, "paymentVoucherNumber"

    # The date on the tax return payment document. Required when
    # `vatCreditMethod` is `true`; must not be specified when it is `false`.
    member payment_voucher_number_date : ::String, "paymentVoucherNumberDate"

    # Whether your business applies the VAT credit method in Vietnam.
    # Specify `true` for a business (sector `Business`) or `false` for an
    # individual (sector `Individual`).
    member vat_credit_method : ::Bool, "vatCreditMethod"

    define_shape_methods
  end
end
