require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::TaxSettings
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "tax", sdk_id: "TaxSettings")
    end

    # Deletes tax registration for multiple accounts in batch. This can be
    # used to delete tax registrations for up to five accounts in one batch.
    #
    # **Note:**
    #
    # This API operation can't be used to delete your tax registration in
    # Brazil. Use the [Payment
    # preferences](https://console.aws.amazon.com/billing/home#/paymentpreferences/paymentmethods)
    # page in the Billing and Cost Management console instead.
    rest_operation batch_delete_tax_registration, "BatchDeleteTaxRegistration", ::AWS::TaxSettings::BatchDeleteTaxRegistrationRequest, ::AWS::TaxSettings::BatchDeleteTaxRegistrationResponse, "POST", "/BatchDeleteTaxRegistration",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Get the active tax exemptions for a given list of accounts. The IAM
    # action is `tax:GetExemptions`.
    rest_operation batch_get_tax_exemptions, "BatchGetTaxExemptions", ::AWS::TaxSettings::BatchGetTaxExemptionsRequest, ::AWS::TaxSettings::BatchGetTaxExemptionsResponse, "POST", "/BatchGetTaxExemptions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Adds or updates tax registration for multiple accounts in batch. This
    # can be used to add or update tax registrations for up to five accounts
    # in one batch. You can't set a TRN if there's a pending TRN. You'll
    # need to delete the pending TRN first.
    #
    # To call this API operation for specific countries, see the following
    # country-specific requirements.
    #
    # **Argentina**
    #
    # - `RegistrationType` valid values are `CUIT` (Clave Única de
    #   Identificación Tributaria) and `CDI` (Clave de Identificación).
    #
    # **Bangladesh**
    #
    # - You must specify the tax registration certificate document in the
    #   `taxRegistrationDocuments` field of the `VerificationDetails`
    #   object.
    #
    # **Brazil**
    #
    # - You must complete the tax registration process in the [Payment
    #   preferences](https://console.aws.amazon.com/billing/home#/paymentpreferences/paymentmethods)
    #   page in the Billing and Cost Management console. After your TRN and
    #   billing address are verified, you can call this API operation.
    # - For Amazon Web Services accounts created through Organizations, you
    #   can call this API operation when you don't have a billing address.
    #
    # **Colombia**
    #
    # - You can provide a Registro Único Tributario (RUT) document in the
    #   **verificationDetails** field.
    # - If you provide the RUT document, you do not need to provide address
    #   and legal name. These will be populated based on your document.
    #
    # **Georgia**
    #
    # - The valid `personType` values are `Physical Person` and `Business`.
    #
    # **Indonesia**
    #
    # - `PutTaxRegistration`: The use of this operation to submit tax
    #   information is subject to the [Amazon Web Services service
    #   terms](http://aws.amazon.com/service-terms/). By submitting,
    #   you’re providing consent for Amazon Web Services to validate NIK,
    #   NPWP, and NITKU data, provided by you with the Directorate General
    #   of Taxes of Indonesia in accordance with the Minister of Finance
    #   Regulation (PMK) Number 112/PMK.03/2022.
    # - `BatchPutTaxRegistration`: The use of this operation to submit tax
    #   information is subject to the [Amazon Web Services service
    #   terms](http://aws.amazon.com/service-terms/). By submitting,
    #   you’re providing consent for Amazon Web Services to validate NIK,
    #   NPWP, and NITKU data, provided by you with the Directorate General
    #   of Taxes of Indonesia in accordance with the Minister of Finance
    #   Regulation (PMK) Number 112/PMK.03/2022, through our third-party
    #   partner PT Achilles Advanced Management (OnlinePajak).
    # - You must specify the `taxRegistrationNumberType` in the
    #   `indonesiaAdditionalInfo` field of the `additionalTaxInformation`
    #   object.
    # - If you specify `decisionNumber`, you must specify the
    #   `ppnExceptionDesignationCode` in the `indonesiaAdditionalInfo` field
    #   of the `additionalTaxInformation` object. If the
    #   `taxRegistrationNumberType` is set to NPWP or NITKU, valid values
    #   for `ppnExceptionDesignationCode` are either `01`, `02`, `03`, `07`,
    #   or `08`. For other `taxRegistrationNumberType` values,
    #   `ppnExceptionDesignationCode` must be either `01`, `07`, or `08`.
    # - If `ppnExceptionDesignationCode` is `07` or `08`, you must specify
    #   the `decisionNumber` in the `indonesiaAdditionalInfo` field of the
    #   `additionalTaxInformation` object.
    #
    # **Kenya**
    #
    # - You must specify the `personType` in the `kenyaAdditionalInfo` field
    #   of the `additionalTaxInformation` object.
    # - If the `personType` is `Physical Person`, you must specify the tax
    #   registration certificate document in the `taxRegistrationDocuments`
    #   field of the `VerificationDetails` object.
    #
    # **Malaysia**
    #
    # - The sector valid values are `Business` and `Individual`.
    # - `RegistrationType` valid values are `NRIC` for individual, and TIN
    #   and sales and service tax (SST) for Business.
    # - For individual, you can specify the `taxInformationNumber` in
    #   `MalaysiaAdditionalInfo` with NRIC type, and a valid `MyKad` or NRIC
    #   number.
    # - For business, you must specify a `businessRegistrationNumber` in
    #   `MalaysiaAdditionalInfo` with a TIN type and tax identification
    #   number.
    # - For business resellers, you must specify a
    #   `businessRegistrationNumber` and `taxInformationNumber` in
    #   `MalaysiaAdditionalInfo` with a sales and service tax (SST) type and
    #   a valid SST number.
    # - For business resellers with service codes, you must specify
    #   `businessRegistrationNumber`, `taxInformationNumber`, and distinct
    #   `serviceTaxCodes` in `MalaysiaAdditionalInfo` with a SST type and
    #   valid sales and service tax (SST) number. By using this API
    #   operation, Amazon Web Services registers your self-declaration that
    #   you’re an authorized business reseller registered with the Royal
    #   Malaysia Customs Department (RMCD), and have a valid SST number.
    # - Amazon Web Services reserves the right to seek additional
    #   information and/or take other actions to support your
    #   self-declaration as appropriate.
    # - Amazon Web Services is currently registered under the following
    #   service tax codes. You must include at least one of the service tax
    #   codes in the service tax code strings to declare yourself as an
    #   authorized registered business reseller. Taxable service and service
    #   tax codes: Consultancy - 9907061674 Training or coaching service -
    #   9907071685 IT service - 9907101676 Digital services and electronic
    #   medium - 9907121690
    #
    # **Mexico**
    #
    # - You must provide a Constancia de Situación fiscal (CSF) document in
    #   the **verificationDetails** field.
    # - You do not need to provide address and legal name. These will be
    #   populated based on your tax registration number.
    #
    # **Nepal**
    #
    # - The sector valid values are `Business` and `Individual`.
    #
    # **New Zealand**
    #
    # - You can optionally specify the `sector`. Valid values are
    #   `Government` and `Business`. Non-government customers use
    #   `Business`.
    # - If your `sector` is `Government`, you can optionally specify the
    #   `peppolId` in the `newZealandAdditionalInfo` field of the
    #   `additionalTaxInformation` object.
    #
    # **Norway**
    #
    # - You can optionally specify the `taxRegistrationNumberType` in the
    #   `norwayAdditionalInfo` field of the `additionalTaxInformation`
    #   object. Valid values are `TaxRegistrationNumber` and
    #   `LocalRegistrationNumber`. Use `LocalRegistrationNumber` to register
    #   a Norwegian Organisation Number for a business that isn't VAT
    #   registered. In that case, the `registrationId` must be the 9-digit
    #   Organisation Number.
    # - You can optionally specify the `peppolId` in the
    #   `norwayAdditionalInfo` field of the `additionalTaxInformation`
    #   object.
    #
    # **Saudi Arabia**
    #
    # - For `address`, you must specify `addressLine3`.
    #
    # **South Korea**
    #
    # - You must specify the `certifiedEmailId` and `legalName` in the
    #   `TaxRegistrationEntry` object. Use Korean characters for
    #   `legalName`.
    # - You must specify the `businessRepresentativeName`, `itemOfBusiness`,
    #   and `lineOfBusiness` in the `southKoreaAdditionalInfo` field of the
    #   `additionalTaxInformation` object. Use Korean characters for these
    #   fields.
    # - You must specify the tax registration certificate document in the
    #   `taxRegistrationDocuments` field of the `VerificationDetails`
    #   object.
    # - For the `address` object, use Korean characters for `addressLine1`,
    #   `addressLine2` `city`, `postalCode`, and `stateOrRegion`.
    #
    # **Spain**
    #
    # - You must specify the `registrationType` in the `spainAdditionalInfo`
    #   field of the `additionalTaxInformation` object.
    # - If the `registrationType` is `Local`, you must specify the tax
    #   registration certificate document in the `taxRegistrationDocuments`
    #   field of the `VerificationDetails` object.
    #
    # **Turkey**
    #
    # - You must specify the `sector` in the `taxRegistrationEntry` object.
    # - If your `sector` is `Business`, `Individual`, or `Government`:
    #   Specify the `taxOffice`. If your `sector` is `Individual`, don't
    #   enter this value.
    # - (Optional) Specify the `kepEmailId`. If your `sector` is
    #   `Individual`, don't enter this value.
    # - **Note:** In the **Tax Settings** page of the Billing console,
    #   `Government` appears as **Public institutions**
    #
    # If your `sector` is `Business` and you're subject to KDV tax, you must
    # specify your industry in the `industries` field.
    #
    # For `address`, you must specify `districtOrCounty`.
    #
    # **Ukraine**
    #
    # - The sector valid values are `Business` and `Individual`.
    #
    # **United Arab Emirates**
    #
    # - You must specify the `taxRegistrationNumberType` in the
    #   `unitedArabEmiratesAdditionalInfo` field of the
    #   `additionalTaxInformation` object. Valid values are
    #   `VATTaxRegistrationNumber` and `LocalTaxRegistrationNumber`
    #   (Corporate Tax).
    # - You can optionally specify the `peppolId`, `tradeLicenseNumber`, and
    #   `emiratesId` in the `unitedArabEmiratesAdditionalInfo` field.
    #
    # **Uruguay**
    #
    # - `RegistrationType` valid values are `RUT` (Registro Único
    #   Tributario), `NIE` (Numero de Identificacion del Extranjero), and
    #   `CI` (Cedula Identidad).
    #
    # **Vietnam**
    #
    # - You must specify the `vatCreditMethod` in the
    #   `vietnamAdditionalInfo` field of the `additionalTaxInformation`
    #   object.
    # - If `vatCreditMethod` is `true`, the sector must be `Business`, and
    #   you must specify the `enterpriseIdentificationNumber`,
    #   `electronicTransactionCodeNumber`, `paymentVoucherNumber`, and
    #   `paymentVoucherNumberDate`.
    # - If `vatCreditMethod` is `false`, the sector must be `Individual`,
    #   and you must not specify those four fields. The tax registration
    #   number can also be 12 digits.
    #
    # **Philippines**
    #
    # - You can optionally specify the `isVatRegistered` in the
    #   `philippinesAdditionalInfo` field of the `additionalTaxInformation`
    #   object to indicate your VAT registration status with the Bureau of
    #   Internal Revenue (BIR).
    #
    # **Belgium**
    #
    # - You can optionally specify the `peppolId` in the
    #   `belgiumAdditionalInfo` field of the `additionalTaxInformation`
    #   object.
    #
    # **Chile**
    #
    # - You can optionally specify the `documentType` and `businessActivity`
    #   in the `chileAdditionalInfo` field of the `additionalTaxInformation`
    #   object.
    #
    # **France**
    #
    # - You must specify the `sirenNumber` in the `franceAdditionalInfo`
    #   field of the `additionalTaxInformation` object.
    # - You can optionally specify the `eInvoiceRoutingCode` in the
    #   `franceAdditionalInfo` field of the `additionalTaxInformation`
    #   object.
    #
    # **Monaco**
    #
    # - You must specify the `businessNumber` in the `monacoAdditionalInfo`
    #   field of the `additionalTaxInformation` object.
    #
    # **Germany**
    #
    # - You must provide at least one of the following: a Tax Registration
    #   Number (TRN) (`registrationId`), the `economicIdentificationNumber`,
    #   or the `steuernummer`.
    # - You can optionally specify the `economicIdentificationNumber`
    #   (Wirtschafts-Identifikationsnummer, or W-IdNr) and the
    #   `steuernummer` (tax number issued by the local tax office) in the
    #   `germanyAdditionalInfo` field of the `additionalTaxInformation`
    #   object.
    #
    # **Poland**
    #
    # - You can optionally specify the `taxRegistrationNumberType` in the
    #   `polandAdditionalInfo` field of the `additionalTaxInformation`
    #   object. Valid values are `EUTaxRegistrationNumber`,
    #   `LocalTaxRegistrationNumber`, or `LocalRegistrationNumber`.
    rest_operation batch_put_tax_registration, "BatchPutTaxRegistration", ::AWS::TaxSettings::BatchPutTaxRegistrationRequest, ::AWS::TaxSettings::BatchPutTaxRegistrationResponse, "POST", "/BatchPutTaxRegistration",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a supplemental tax registration for a single account.
    rest_operation delete_supplemental_tax_registration, "DeleteSupplementalTaxRegistration", ::AWS::TaxSettings::DeleteSupplementalTaxRegistrationRequest, ::AWS::TaxSettings::DeleteSupplementalTaxRegistrationResponse, "POST", "/DeleteSupplementalTaxRegistration",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes tax registration for a single account.
    #
    # **Note:**
    #
    # This API operation can't be used to delete your tax registration in
    # Brazil. Use the [Payment
    # preferences](https://console.aws.amazon.com/billing/home#/paymentpreferences/paymentmethods)
    # page in the Billing and Cost Management console instead.
    rest_operation delete_tax_registration, "DeleteTaxRegistration", ::AWS::TaxSettings::DeleteTaxRegistrationRequest, ::AWS::TaxSettings::DeleteTaxRegistrationResponse, "POST", "/DeleteTaxRegistration",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Get supported tax exemption types. The IAM action is
    # `tax:GetExemptions`.
    rest_operation get_tax_exemption_types, "GetTaxExemptionTypes", ::AWS::TaxSettings::GetTaxExemptionTypesRequest, ::AWS::TaxSettings::GetTaxExemptionTypesResponse, "POST", "/GetTaxExemptionTypes",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # The get account tax inheritance status.
    rest_operation get_tax_inheritance, "GetTaxInheritance", ::AWS::TaxSettings::GetTaxInheritanceRequest, ::AWS::TaxSettings::GetTaxInheritanceResponse, "POST", "/GetTaxInheritance",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves tax registration for a single account.
    rest_operation get_tax_registration, "GetTaxRegistration", ::AWS::TaxSettings::GetTaxRegistrationRequest, ::AWS::TaxSettings::GetTaxRegistrationResponse, "POST", "/GetTaxRegistration",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Downloads your tax documents to the Amazon S3 bucket that you specify
    # in your request.
    rest_operation get_tax_registration_document, "GetTaxRegistrationDocument", ::AWS::TaxSettings::GetTaxRegistrationDocumentRequest, ::AWS::TaxSettings::GetTaxRegistrationDocumentResponse, "POST", "/GetTaxRegistrationDocument",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves supplemental tax registrations for a single account.
    rest_operation list_supplemental_tax_registrations, "ListSupplementalTaxRegistrations", ::AWS::TaxSettings::ListSupplementalTaxRegistrationsRequest, ::AWS::TaxSettings::ListSupplementalTaxRegistrationsResponse, "POST", "/ListSupplementalTaxRegistrations",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the tax exemption of accounts listed in a consolidated
    # billing family. The IAM action is `tax:GetExemptions`.
    rest_operation list_tax_exemptions, "ListTaxExemptions", ::AWS::TaxSettings::ListTaxExemptionsRequest, ::AWS::TaxSettings::ListTaxExemptionsResponse, "POST", "/ListTaxExemptions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the tax registration of accounts listed in a consolidated
    # billing family. This can be used to retrieve up to 100 accounts' tax
    # registrations in one call (default 50).
    rest_operation list_tax_registrations, "ListTaxRegistrations", ::AWS::TaxSettings::ListTaxRegistrationsRequest, ::AWS::TaxSettings::ListTaxRegistrationsResponse, "POST", "/ListTaxRegistrations",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Stores supplemental tax registration for a single account.
    rest_operation put_supplemental_tax_registration, "PutSupplementalTaxRegistration", ::AWS::TaxSettings::PutSupplementalTaxRegistrationRequest, ::AWS::TaxSettings::PutSupplementalTaxRegistrationResponse, "POST", "/PutSupplementalTaxRegistration",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Adds the tax exemption for a single account or all accounts listed in
    # a consolidated billing family. The IAM action is
    # `tax:UpdateExemptions`.
    rest_operation put_tax_exemption, "PutTaxExemption", ::AWS::TaxSettings::PutTaxExemptionRequest, ::AWS::TaxSettings::PutTaxExemptionResponse, "POST", "/PutTaxExemption",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, AttachmentUploadException, CaseCreationLimitExceededException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # The updated tax inheritance status.
    rest_operation put_tax_inheritance, "PutTaxInheritance", ::AWS::TaxSettings::PutTaxInheritanceRequest, ::AWS::TaxSettings::PutTaxInheritanceResponse, "POST", "/PutTaxInheritance",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Adds or updates tax registration for a single account. You can't set a
    # TRN if there's a pending TRN. You'll need to delete the pending TRN
    # first.
    #
    # To call this API operation for specific countries, see the following
    # country-specific requirements.
    #
    # **Argentina**
    #
    # - `RegistrationType` valid values are `CUIT` (Clave Única de
    #   Identificación Tributaria) and `CDI` (Clave de Identificación).
    #
    # **Bangladesh**
    #
    # - You must specify the tax registration certificate document in the
    #   `taxRegistrationDocuments` field of the `VerificationDetails`
    #   object.
    #
    # **Brazil**
    #
    # - You must complete the tax registration process in the [Payment
    #   preferences](https://console.aws.amazon.com/billing/home#/paymentpreferences/paymentmethods)
    #   page in the Billing and Cost Management console. After your TRN and
    #   billing address are verified, you can call this API operation.
    # - For Amazon Web Services accounts created through Organizations, you
    #   can call this API operation when you don't have a billing address.
    #
    # **Colombia**
    #
    # - You can provide a Registro Único Tributario (RUT) document in the
    #   **verificationDetails** field.
    # - If you provide the RUT document, you do not need to provide address
    #   and legal name. These will be populated based on your document.
    #
    # **Georgia**
    #
    # - The valid `personType` values are `Physical Person` and `Business`.
    #
    # **Indonesia**
    #
    # - `PutTaxRegistration`: The use of this operation to submit tax
    #   information is subject to the [Amazon Web Services service
    #   terms](http://aws.amazon.com/service-terms/). By submitting,
    #   you’re providing consent for Amazon Web Services to validate NIK,
    #   NPWP, and NITKU data, provided by you with the Directorate General
    #   of Taxes of Indonesia in accordance with the Minister of Finance
    #   Regulation (PMK) Number 112/PMK.03/2022.
    # - `BatchPutTaxRegistration`: The use of this operation to submit tax
    #   information is subject to the [Amazon Web Services service
    #   terms](http://aws.amazon.com/service-terms/). By submitting,
    #   you’re providing consent for Amazon Web Services to validate NIK,
    #   NPWP, and NITKU data, provided by you with the Directorate General
    #   of Taxes of Indonesia in accordance with the Minister of Finance
    #   Regulation (PMK) Number 112/PMK.03/2022, through our third-party
    #   partner PT Achilles Advanced Management (OnlinePajak).
    # - You must specify the `taxRegistrationNumberType` in the
    #   `indonesiaAdditionalInfo` field of the `additionalTaxInformation`
    #   object.
    # - If you specify `decisionNumber`, you must specify the
    #   `ppnExceptionDesignationCode` in the `indonesiaAdditionalInfo` field
    #   of the `additionalTaxInformation` object. If the
    #   `taxRegistrationNumberType` is set to NPWP or NITKU, valid values
    #   for `ppnExceptionDesignationCode` are either `01`, `02`, `03`, `07`,
    #   or `08`. For other `taxRegistrationNumberType` values,
    #   `ppnExceptionDesignationCode` must be either `01`, `07`, or `08`.
    # - If `ppnExceptionDesignationCode` is `07` or `08`, you must specify
    #   the `decisionNumber` in the `indonesiaAdditionalInfo` field of the
    #   `additionalTaxInformation` object.
    #
    # **Kenya**
    #
    # - You must specify the `personType` in the `kenyaAdditionalInfo` field
    #   of the `additionalTaxInformation` object.
    # - If the `personType` is `Physical Person`, you must specify the tax
    #   registration certificate document in the `taxRegistrationDocuments`
    #   field of the `VerificationDetails` object.
    #
    # **Malaysia**
    #
    # - The sector valid values are `Business` and `Individual`.
    # - `RegistrationType` valid values are `NRIC` for individual, and TIN
    #   and sales and service tax (SST) for Business.
    # - For individual, you can specify the `taxInformationNumber` in
    #   `MalaysiaAdditionalInfo` with NRIC type, and a valid `MyKad` or NRIC
    #   number.
    # - For business, you must specify a `businessRegistrationNumber` in
    #   `MalaysiaAdditionalInfo` with a TIN type and tax identification
    #   number.
    # - For business resellers, you must specify a
    #   `businessRegistrationNumber` and `taxInformationNumber` in
    #   `MalaysiaAdditionalInfo` with a sales and service tax (SST) type and
    #   a valid SST number.
    # - For business resellers with service codes, you must specify
    #   `businessRegistrationNumber`, `taxInformationNumber`, and distinct
    #   `serviceTaxCodes` in `MalaysiaAdditionalInfo` with a SST type and
    #   valid sales and service tax (SST) number. By using this API
    #   operation, Amazon Web Services registers your self-declaration that
    #   you’re an authorized business reseller registered with the Royal
    #   Malaysia Customs Department (RMCD), and have a valid SST number.
    # - Amazon Web Services reserves the right to seek additional
    #   information and/or take other actions to support your
    #   self-declaration as appropriate.
    # - Amazon Web Services is currently registered under the following
    #   service tax codes. You must include at least one of the service tax
    #   codes in the service tax code strings to declare yourself as an
    #   authorized registered business reseller. Taxable service and service
    #   tax codes: Consultancy - 9907061674 Training or coaching service -
    #   9907071685 IT service - 9907101676 Digital services and electronic
    #   medium - 9907121690
    #
    # **Mexico**
    #
    # - You must provide a Constancia de Situación fiscal (CSF) document in
    #   the **verificationDetails** field.
    # - You do not need to provide address and legal name. These will be
    #   populated based on your tax registration number.
    #
    # **Nepal**
    #
    # - The sector valid values are `Business` and `Individual`.
    #
    # **New Zealand**
    #
    # - You can optionally specify the `sector`. Valid values are
    #   `Government` and `Business`. Non-government customers use
    #   `Business`.
    # - If your `sector` is `Government`, you can optionally specify the
    #   `peppolId` in the `newZealandAdditionalInfo` field of the
    #   `additionalTaxInformation` object.
    #
    # **Norway**
    #
    # - You can optionally specify the `taxRegistrationNumberType` in the
    #   `norwayAdditionalInfo` field of the `additionalTaxInformation`
    #   object. Valid values are `TaxRegistrationNumber` and
    #   `LocalRegistrationNumber`. Use `LocalRegistrationNumber` to register
    #   a Norwegian Organisation Number for a business that isn't VAT
    #   registered. In that case, the `registrationId` must be the 9-digit
    #   Organisation Number.
    # - You can optionally specify the `peppolId` in the
    #   `norwayAdditionalInfo` field of the `additionalTaxInformation`
    #   object.
    #
    # **Saudi Arabia**
    #
    # - For `address`, you must specify `addressLine3`.
    #
    # **South Korea**
    #
    # - You must specify the `certifiedEmailId` and `legalName` in the
    #   `TaxRegistrationEntry` object. Use Korean characters for
    #   `legalName`.
    # - You must specify the `businessRepresentativeName`, `itemOfBusiness`,
    #   and `lineOfBusiness` in the `southKoreaAdditionalInfo` field of the
    #   `additionalTaxInformation` object. Use Korean characters for these
    #   fields.
    # - You must specify the tax registration certificate document in the
    #   `taxRegistrationDocuments` field of the `VerificationDetails`
    #   object.
    # - For the `address` object, use Korean characters for `addressLine1`,
    #   `addressLine2` `city`, `postalCode`, and `stateOrRegion`.
    #
    # **Spain**
    #
    # - You must specify the `registrationType` in the `spainAdditionalInfo`
    #   field of the `additionalTaxInformation` object.
    # - If the `registrationType` is `Local`, you must specify the tax
    #   registration certificate document in the `taxRegistrationDocuments`
    #   field of the `VerificationDetails` object.
    #
    # **Turkey**
    #
    # - You must specify the `sector` in the `taxRegistrationEntry` object.
    # - If your `sector` is `Business`, `Individual`, or `Government`:
    #   Specify the `taxOffice`. If your `sector` is `Individual`, don't
    #   enter this value.
    # - (Optional) Specify the `kepEmailId`. If your `sector` is
    #   `Individual`, don't enter this value.
    # - **Note:** In the **Tax Settings** page of the Billing console,
    #   `Government` appears as **Public institutions**
    #
    # If your `sector` is `Business` and you're subject to KDV tax, you must
    # specify your industry in the `industries` field.
    #
    # For `address`, you must specify `districtOrCounty`.
    #
    # **Ukraine**
    #
    # - The sector valid values are `Business` and `Individual`.
    #
    # **United Arab Emirates**
    #
    # - You must specify the `taxRegistrationNumberType` in the
    #   `unitedArabEmiratesAdditionalInfo` field of the
    #   `additionalTaxInformation` object. Valid values are
    #   `VATTaxRegistrationNumber` and `LocalTaxRegistrationNumber`
    #   (Corporate Tax).
    # - You can optionally specify the `peppolId`, `tradeLicenseNumber`, and
    #   `emiratesId` in the `unitedArabEmiratesAdditionalInfo` field.
    #
    # **Uruguay**
    #
    # - `RegistrationType` valid values are `RUT` (Registro Único
    #   Tributario), `NIE` (Numero de Identificacion del Extranjero), and
    #   `CI` (Cedula Identidad).
    #
    # **Vietnam**
    #
    # - You must specify the `vatCreditMethod` in the
    #   `vietnamAdditionalInfo` field of the `additionalTaxInformation`
    #   object.
    # - If `vatCreditMethod` is `true`, the sector must be `Business`, and
    #   you must specify the `enterpriseIdentificationNumber`,
    #   `electronicTransactionCodeNumber`, `paymentVoucherNumber`, and
    #   `paymentVoucherNumberDate`.
    # - If `vatCreditMethod` is `false`, the sector must be `Individual`,
    #   and you must not specify those four fields. The tax registration
    #   number can also be 12 digits.
    #
    # **Philippines**
    #
    # - You can optionally specify the `isVatRegistered` in the
    #   `philippinesAdditionalInfo` field of the `additionalTaxInformation`
    #   object to indicate your VAT registration status with the Bureau of
    #   Internal Revenue (BIR).
    #
    # **Belgium**
    #
    # - You can optionally specify the `peppolId` in the
    #   `belgiumAdditionalInfo` field of the `additionalTaxInformation`
    #   object.
    #
    # **Chile**
    #
    # - You can optionally specify the `documentType` and `businessActivity`
    #   in the `chileAdditionalInfo` field of the `additionalTaxInformation`
    #   object.
    #
    # **France**
    #
    # - You must specify the `sirenNumber` in the `franceAdditionalInfo`
    #   field of the `additionalTaxInformation` object.
    # - You can optionally specify the `eInvoiceRoutingCode` in the
    #   `franceAdditionalInfo` field of the `additionalTaxInformation`
    #   object.
    #
    # **Monaco**
    #
    # - You must specify the `businessNumber` in the `monacoAdditionalInfo`
    #   field of the `additionalTaxInformation` object.
    #
    # **Germany**
    #
    # - You must provide at least one of the following: a Tax Registration
    #   Number (TRN) (`registrationId`), the `economicIdentificationNumber`,
    #   or the `steuernummer`.
    # - You can optionally specify the `economicIdentificationNumber`
    #   (Wirtschafts-Identifikationsnummer, or W-IdNr) and the
    #   `steuernummer` (tax number issued by the local tax office) in the
    #   `germanyAdditionalInfo` field of the `additionalTaxInformation`
    #   object.
    #
    # **Poland**
    #
    # - You can optionally specify the `taxRegistrationNumberType` in the
    #   `polandAdditionalInfo` field of the `additionalTaxInformation`
    #   object. Valid values are `EUTaxRegistrationNumber`,
    #   `LocalTaxRegistrationNumber`, or `LocalRegistrationNumber`.
    rest_operation put_tax_registration, "PutTaxRegistration", ::AWS::TaxSettings::PutTaxRegistrationRequest, ::AWS::TaxSettings::PutTaxRegistrationResponse, "POST", "/PutTaxRegistration",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    def list_supplemental_tax_registrations_pages(input : ListSupplementalTaxRegistrationsRequest) : ::Iterator(ListSupplementalTaxRegistrationsResponse)
      Paginators::ListSupplementalTaxRegistrations.new(self, input)
    end

    define_kwargs_overload(:list_supplemental_tax_registrations_pages, ListSupplementalTaxRegistrationsRequest, ::Iterator(ListSupplementalTaxRegistrationsResponse))

    def list_supplemental_tax_registrations_each_item(input : ListSupplementalTaxRegistrationsRequest) : ::Iterator(SupplementalTaxRegistration)
      list_supplemental_tax_registrations_pages(input).flat_map do |page|
        page.tax_registrations || ::Array(SupplementalTaxRegistration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_supplemental_tax_registrations_each_item, ListSupplementalTaxRegistrationsRequest, ::Iterator(SupplementalTaxRegistration))

    def list_tax_exemptions_pages(input : ListTaxExemptionsRequest) : ::Iterator(ListTaxExemptionsResponse)
      Paginators::ListTaxExemptions.new(self, input)
    end

    define_kwargs_overload(:list_tax_exemptions_pages, ListTaxExemptionsRequest, ::Iterator(ListTaxExemptionsResponse))

    def list_tax_registrations_pages(input : ListTaxRegistrationsRequest) : ::Iterator(ListTaxRegistrationsResponse)
      Paginators::ListTaxRegistrations.new(self, input)
    end

    define_kwargs_overload(:list_tax_registrations_pages, ListTaxRegistrationsRequest, ::Iterator(ListTaxRegistrationsResponse))

    def list_tax_registrations_each_item(input : ListTaxRegistrationsRequest) : ::Iterator(AccountDetails)
      list_tax_registrations_pages(input).flat_map do |page|
        page.account_details || ::Array(AccountDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tax_registrations_each_item, ListTaxRegistrationsRequest, ::Iterator(AccountDetails))
    OPERATIONS = {
      {name: :batch_delete_tax_registration, input: BatchDeleteTaxRegistrationRequest, output: BatchDeleteTaxRegistrationResponse, kind: :request},
      {name: :batch_get_tax_exemptions, input: BatchGetTaxExemptionsRequest, output: BatchGetTaxExemptionsResponse, kind: :request},
      {name: :batch_put_tax_registration, input: BatchPutTaxRegistrationRequest, output: BatchPutTaxRegistrationResponse, kind: :request},
      {name: :delete_supplemental_tax_registration, input: DeleteSupplementalTaxRegistrationRequest, output: DeleteSupplementalTaxRegistrationResponse, kind: :request},
      {name: :delete_tax_registration, input: DeleteTaxRegistrationRequest, output: DeleteTaxRegistrationResponse, kind: :request},
      {name: :get_tax_exemption_types, input: GetTaxExemptionTypesRequest, output: GetTaxExemptionTypesResponse, kind: :request},
      {name: :get_tax_inheritance, input: GetTaxInheritanceRequest, output: GetTaxInheritanceResponse, kind: :request},
      {name: :get_tax_registration, input: GetTaxRegistrationRequest, output: GetTaxRegistrationResponse, kind: :request},
      {name: :get_tax_registration_document, input: GetTaxRegistrationDocumentRequest, output: GetTaxRegistrationDocumentResponse, kind: :request},
      {name: :list_supplemental_tax_registrations, input: ListSupplementalTaxRegistrationsRequest, output: ListSupplementalTaxRegistrationsResponse, kind: :request},
      {name: :list_tax_exemptions, input: ListTaxExemptionsRequest, output: ListTaxExemptionsResponse, kind: :request},
      {name: :list_tax_registrations, input: ListTaxRegistrationsRequest, output: ListTaxRegistrationsResponse, kind: :request},
      {name: :put_supplemental_tax_registration, input: PutSupplementalTaxRegistrationRequest, output: PutSupplementalTaxRegistrationResponse, kind: :request},
      {name: :put_tax_exemption, input: PutTaxExemptionRequest, output: PutTaxExemptionResponse, kind: :request},
      {name: :put_tax_inheritance, input: PutTaxInheritanceRequest, output: PutTaxInheritanceResponse, kind: :request},
      {name: :put_tax_registration, input: PutTaxRegistrationRequest, output: PutTaxRegistrationResponse, kind: :request},
    }
  end
end
