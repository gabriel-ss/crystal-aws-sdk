require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PartnerCentralBenefits
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the access denial.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Thrown when the caller does not have sufficient permissions to perform
  # the requested operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Contains information about access-based benefit fulfillment, such as
  # service permissions or feature access.
  class AccessDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the access privileges or permissions granted by this
    # benefit.
    member description : ::String, "Description"

    define_shape_methods
  end

  class AmendBenefitApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier that specifies which benefit catalog the
    # application belongs to.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # A unique, case-sensitive identifier to ensure idempotent processing of
    # the amendment request.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # The current revision number of the benefit application to ensure
    # optimistic concurrency control.
    member revision : ::String, "Revision", required: true

    # **Required.**
    # The unique identifier of the benefit application to be amended.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # A descriptive reason explaining why the benefit application is being
    # amended.
    member amendment_reason : ::String, "AmendmentReason", required: true

    # **Required.**
    # A list of specific field amendments to apply to the benefit
    # application.
    member amendments : ::Array(AWS::PartnerCentralBenefits::Amendment), "Amendments", required: true

    define_shape_methods
  end

  class AmendBenefitApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a specific change to be made to a benefit application field.
  class Amendment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The JSON path or field identifier specifying which field in the
    # benefit application to modify.
    member field_path : ::String, "FieldPath", required: true

    # **Required.**
    # The new value to set for the specified field in the benefit
    # application.
    member new_value : ::String, "NewValue", required: true

    define_shape_methods
  end

  class AssociateBenefitApplicationResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier that specifies which benefit catalog the
    # application belongs to.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the benefit application to associate the
    # resource with.
    member benefit_application_identifier : ::String, "BenefitApplicationIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS resource to associate with
    # the benefit application.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class AssociateBenefitApplicationResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the benefit application after the resource
    # association.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the benefit application after the
    # resource association.
    member arn : ::String, "Arn"

    # The updated revision number of the benefit application after the
    # resource association.
    member revision : ::String, "Revision"

    define_shape_methods
  end

  # Represents an AWS resource that is associated with a benefit application
  # for tracking and management.
  class AssociatedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of AWS resource (e.g., EC2 instance, S3 bucket, Lambda
    # function).
    member resource_type : (AWS::PartnerCentralBenefits::ResourceType | ::String), "ResourceType", converter: AWS::PartnerCentralBenefits::Converters::ResourceType

    # **Deprecated since Oct 08 2025.** This field is no longer used
    #
    # The unique identifier of the AWS resource within its service.
    member resource_identifier : ::String, "ResourceIdentifier"

    # The Amazon Resource Name (ARN) that uniquely identifies the AWS
    # resource.
    member resource_arn : ::String, "ResourceArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralBenefits::BenefitAllocationStatus, BenefitAllocationStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Fulfilled, "FULFILLED", ""},
  )

  # A summary view of a benefit allocation containing key information for
  # list operations.
  class BenefitAllocationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the benefit allocation.
    member id : ::String, "Id"

    # The catalog identifier that the benefit allocation belongs to.
    member catalog : ::String, "Catalog"

    # The Amazon Resource Name (ARN) of the benefit allocation.
    member arn : ::String, "Arn"

    # The current status of the benefit allocation.
    member status : (AWS::PartnerCentralBenefits::BenefitAllocationStatus | ::String), "Status", converter: AWS::PartnerCentralBenefits::Converters::BenefitAllocationStatus

    # Additional information explaining the current status of the benefit
    # allocation.
    member status_reason : ::String, "StatusReason"

    # The human-readable name of the benefit allocation.
    member name : ::String, "Name"

    # The identifier of the benefit that this allocation is based on.
    member benefit_id : ::String, "BenefitId"

    # The identifier of the benefit application that resulted in this
    # allocation.
    member benefit_application_id : ::String, "BenefitApplicationId"

    # The fulfillment types used for this benefit allocation.
    member fulfillment_types : ::Array((AWS::PartnerCentralBenefits::FulfillmentType | ::String)), "FulfillmentTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralBenefits::Converters::FulfillmentType)

    # The timestamp when the benefit allocation was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the benefit allocation expires.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    # The identifiers of the benefits applicable for this allocation.
    member applicable_benefit_ids : ::Array(::String), "ApplicableBenefitIds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralBenefits::BenefitApplicationStatus, BenefitApplicationStatus,
    {PendingSubmission, "PENDING_SUBMISSION", ""},
    {InReview, "IN_REVIEW", ""},
    {ActionRequired, "ACTION_REQUIRED", ""},
    {Approved, "APPROVED", ""},
    {Rejected, "REJECTED", ""},
    {Canceled, "CANCELED", ""},
  )

  # A summary view of a benefit application containing key information for
  # list operations.
  class BenefitApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The catalog identifier that the benefit application belongs to.
    member catalog : ::String, "Catalog"

    # The human-readable name of the benefit application.
    member name : ::String, "Name"

    # The unique identifier of the benefit application.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the benefit application.
    member arn : ::String, "Arn"

    # The identifier of the benefit being requested in this application.
    member benefit_id : ::String, "BenefitId"

    # The AWS partner programs associated with this benefit application.
    member programs : ::Array(::String), "Programs"

    # The fulfillment types requested for this benefit application.
    member fulfillment_types : ::Array((AWS::PartnerCentralBenefits::FulfillmentType | ::String)), "FulfillmentTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralBenefits::Converters::FulfillmentType)

    # The current processing status of the benefit application.
    member status : (AWS::PartnerCentralBenefits::BenefitApplicationStatus | ::String), "Status", converter: AWS::PartnerCentralBenefits::Converters::BenefitApplicationStatus

    # The current stage in the benefit application processing workflow..
    member stage : ::String, "Stage"

    # The timestamp when the benefit application was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the benefit application was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Additional attributes and metadata associated with the benefit
    # application.
    member benefit_application_details : ::Hash(::String, ::String), "BenefitApplicationDetails"

    # AWS resources that are associated with this benefit application.
    member associated_resources : ::Array(::String), "AssociatedResources"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralBenefits::BenefitStatus, BenefitStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # A summary view of a benefit containing key information for list
  # operations.
  class BenefitSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the benefit.
    member id : ::String, "Id"

    # The catalog identifier that the benefit belongs to.
    member catalog : ::String, "Catalog"

    # The Amazon Resource Name (ARN) of the benefit.
    member arn : ::String, "Arn"

    # The human-readable name of the benefit.
    member name : ::String, "Name"

    # A brief description of the benefit and its purpose.
    member description : ::String, "Description"

    # The AWS partner programs that this benefit is associated with.
    member programs : ::Array(::String), "Programs"

    # The available fulfillment types for this benefit.
    member fulfillment_types : ::Array((AWS::PartnerCentralBenefits::FulfillmentType | ::String)), "FulfillmentTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralBenefits::Converters::FulfillmentType)

    # The current status of the benefit.
    member status : (AWS::PartnerCentralBenefits::BenefitStatus | ::String), "Status", converter: AWS::PartnerCentralBenefits::Converters::BenefitStatus

    define_shape_methods
  end

  class CancelBenefitApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier that specifies which benefit catalog the
    # application belongs to.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # A unique, case-sensitive identifier to ensure idempotent processing of
    # the cancellation request.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # The unique identifier of the benefit application to cancel.
    member identifier : ::String, "Identifier", required: true

    # A descriptive reason explaining why the benefit application is being
    # cancelled.
    member reason : ::String, "Reason"

    define_shape_methods
  end

  class CancelBenefitApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the conflict.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Thrown when the request conflicts with the current state of the
  # resource, such as attempting to modify a resource that has been changed
  # by another process.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Contains information about consumable benefit fulfillment, such as usage
  # quotas or service limits.
  class ConsumableDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total amount of the consumable benefit that has been allocated.
    member allocated_amount : AWS::PartnerCentralBenefits::MonetaryValue, "AllocatedAmount"

    # The remaining amount of the consumable benefit that is still available
    # for use.
    member remaining_amount : AWS::PartnerCentralBenefits::MonetaryValue, "RemainingAmount"

    # The amount of the consumable benefit that has already been used.
    member utilized_amount : AWS::PartnerCentralBenefits::MonetaryValue, "UtilizedAmount"

    # Detailed information about how the consumable benefit was issued and
    # distributed.
    member issuance_details : AWS::PartnerCentralBenefits::IssuanceDetail, "IssuanceDetails"

    define_shape_methods
  end

  # Represents contact information for a partner representative.
  class Contact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The email address of the contact person.
    member email : ::String, "Email"

    # The first name of the contact person.
    member first_name : ::String, "FirstName"

    # The last name of the contact person.
    member last_name : ::String, "LastName"

    # The business title or role of the contact person within the
    # organization.
    member business_title : ::String, "BusinessTitle"

    # The phone number of the contact person.
    member phone : ::String, "Phone"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email="
      io << "[REDACTED]"
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", business_title="
      @business_title.inspect(io)
      io << ", phone="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateBenefitApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier that specifies which benefit catalog to create
    # the application in.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # A unique, case-sensitive identifier to ensure idempotent processing of
    # the creation request.
    member client_token : ::String, "ClientToken", required: true

    # A human-readable name for the benefit application.
    member name : ::String, "Name"

    # A detailed description of the benefit application and its intended
    # use.
    member description : ::String, "Description"

    # **Required.**
    # The unique identifier of the benefit being requested in this
    # application.
    member benefit_identifier : ::String, "BenefitIdentifier", required: true

    # The types of fulfillment requested for this benefit application (e.g.,
    # credits, access, disbursement).
    member fulfillment_types : ::Array((AWS::PartnerCentralBenefits::FulfillmentType | ::String)), "FulfillmentTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralBenefits::Converters::FulfillmentType)

    # Detailed information and requirements specific to the benefit being
    # requested.
    member benefit_application_details : ::AWS::Document, "BenefitApplicationDetails"

    # Key-value pairs to categorize and organize the benefit application.
    member tags : ::Array(AWS::PartnerCentralBenefits::Tag), "Tags"

    # AWS resources that are associated with this benefit application.
    member associated_resources : ::Array(::String), "AssociatedResources"

    # Contact information for partner representatives responsible for this
    # benefit application.
    member partner_contacts : ::Array(AWS::PartnerCentralBenefits::Contact), "PartnerContacts"

    # Supporting documents and files attached to the benefit application.
    member file_details : ::Array(AWS::PartnerCentralBenefits::FileInput), "FileDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", benefit_identifier="
      @benefit_identifier.inspect(io)
      io << ", fulfillment_types="
      @fulfillment_types.inspect(io)
      io << ", benefit_application_details="
      @benefit_application_details.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", associated_resources="
      @associated_resources.inspect(io)
      io << ", partner_contacts="
      io << "[REDACTED]"
      io << ", file_details="
      @file_details.inspect(io)
      io << ">"
    end
  end

  class CreateBenefitApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the newly created benefit
    # application.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the newly created benefit
    # application.
    member arn : ::String, "Arn"

    # The initial revision number of the newly created benefit application.
    member revision : ::String, "Revision"

    define_shape_methods
  end

  # Represents an AWS credit code that can be applied to an AWS account for
  # billing purposes.
  class CreditCode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS account ID that the credit code is associated with or can be
    # applied to.
    member aws_account_id : ::String, "AwsAccountId", required: true

    # **Required.**
    # The monetary value of the credit code.
    member value : AWS::PartnerCentralBenefits::MonetaryValue, "Value", required: true

    # **Required.**
    # The actual credit code string that can be redeemed in the AWS billing
    # console.
    member aws_credit_code : ::String, "AwsCreditCode", required: true

    # **Required.**
    # The current status of the credit code (e.g., active, redeemed,
    # expired).
    member status : (AWS::PartnerCentralBenefits::BenefitAllocationStatus | ::String), "Status", converter: AWS::PartnerCentralBenefits::Converters::BenefitAllocationStatus, required: true

    # **Required.**
    # The timestamp when the credit code was issued.
    member issued_at : ::Time, "IssuedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the credit code expires and can no longer be
    # redeemed.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Contains information about credit-based benefit fulfillment, including
  # AWS promotional credits.
  class CreditDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total amount of credits that have been allocated for this benefit.
    member allocated_amount : AWS::PartnerCentralBenefits::MonetaryValue, "AllocatedAmount", required: true

    # **Required.**
    # The amount of credits that have actually been issued and are available
    # for use.
    member issued_amount : AWS::PartnerCentralBenefits::MonetaryValue, "IssuedAmount", required: true

    # **Required.**
    # A list of credit codes that have been generated for this benefit
    # allocation.
    member codes : ::Array(AWS::PartnerCentralBenefits::CreditCode), "Codes", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralBenefits::CurrencyCode, CurrencyCode,
    {Aed, "AED", ""},
    {Amd, "AMD", ""},
    {Ars, "ARS", ""},
    {Aud, "AUD", ""},
    {Awg, "AWG", ""},
    {Azn, "AZN", ""},
    {Bbd, "BBD", ""},
    {Bdt, "BDT", ""},
    {Bgn, "BGN", ""},
    {Bmd, "BMD", ""},
    {Bnd, "BND", ""},
    {Bob, "BOB", ""},
    {Brl, "BRL", ""},
    {Bsd, "BSD", ""},
    {Byr, "BYR", ""},
    {Bzd, "BZD", ""},
    {Cad, "CAD", ""},
    {Chf, "CHF", ""},
    {Clp, "CLP", ""},
    {Cny, "CNY", ""},
    {Cop, "COP", ""},
    {Crc, "CRC", ""},
    {Czk, "CZK", ""},
    {Dkk, "DKK", ""},
    {Dop, "DOP", ""},
    {Eek, "EEK", ""},
    {Egp, "EGP", ""},
    {Eur, "EUR", ""},
    {Gbp, "GBP", ""},
    {Gel, "GEL", ""},
    {Ghs, "GHS", ""},
    {Gtq, "GTQ", ""},
    {Gyd, "GYD", ""},
    {Hkd, "HKD", ""},
    {Hnl, "HNL", ""},
    {Hrk, "HRK", ""},
    {Htg, "HTG", ""},
    {Huf, "HUF", ""},
    {Idr, "IDR", ""},
    {Ils, "ILS", ""},
    {Inr, "INR", ""},
    {Isk, "ISK", ""},
    {Jmd, "JMD", ""},
    {Jpy, "JPY", ""},
    {Kes, "KES", ""},
    {Khr, "KHR", ""},
    {Krw, "KRW", ""},
    {Kyd, "KYD", ""},
    {Kzt, "KZT", ""},
    {Lbp, "LBP", ""},
    {Lkr, "LKR", ""},
    {Ltl, "LTL", ""},
    {Lvl, "LVL", ""},
    {Mad, "MAD", ""},
    {Mnt, "MNT", ""},
    {Mop, "MOP", ""},
    {Mur, "MUR", ""},
    {Mvr, "MVR", ""},
    {Mxn, "MXN", ""},
    {Myr, "MYR", ""},
    {Nad, "NAD", ""},
    {Ngn, "NGN", ""},
    {Nio, "NIO", ""},
    {Nok, "NOK", ""},
    {Nzd, "NZD", ""},
    {Pab, "PAB", ""},
    {Pen, "PEN", ""},
    {Php, "PHP", ""},
    {Pkr, "PKR", ""},
    {Pln, "PLN", ""},
    {Pyg, "PYG", ""},
    {Qar, "QAR", ""},
    {Ron, "RON", ""},
    {Rub, "RUB", ""},
    {Sar, "SAR", ""},
    {Sek, "SEK", ""},
    {Sgd, "SGD", ""},
    {Sit, "SIT", ""},
    {Skk, "SKK", ""},
    {Thb, "THB", ""},
    {Tnd, "TND", ""},
    {Try, "TRY", ""},
    {Ttd, "TTD", ""},
    {Twd, "TWD", ""},
    {Tzs, "TZS", ""},
    {Uah, "UAH", ""},
    {Usd, "USD", ""},
    {Uyu, "UYU", ""},
    {Uzs, "UZS", ""},
    {Vnd, "VND", ""},
    {Xaf, "XAF", ""},
    {Xcd, "XCD", ""},
    {Xof, "XOF", ""},
    {Xpf, "XPF", ""},
    {Zar, "ZAR", ""},
  )

  class DisassociateBenefitApplicationResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier that specifies which benefit catalog the
    # application belongs to.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the benefit application to disassociate the
    # resource from.
    member benefit_application_identifier : ::String, "BenefitApplicationIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS resource to disassociate
    # from the benefit application.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DisassociateBenefitApplicationResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the benefit application after the resource
    # disassociation.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the benefit application after the
    # resource disassociation.
    member arn : ::String, "Arn"

    # The updated revision number of the benefit application after the
    # resource disassociation.
    member revision : ::String, "Revision"

    define_shape_methods
  end

  # Contains information about disbursement-based benefit fulfillment, such
  # as direct payments or reimbursements.
  class DisbursementDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total amount that has been disbursed for this benefit allocation.
    member disbursed_amount : AWS::PartnerCentralBenefits::MonetaryValue, "DisbursedAmount"

    # Detailed information about how the disbursement was issued and
    # processed.
    member issuance_details : AWS::PartnerCentralBenefits::IssuanceDetail, "IssuanceDetails"

    define_shape_methods
  end

  # Represents detailed information about a file attached to a benefit
  # application.
  class FileDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URI or location where the file is stored.
    member file_uri : ::String, "FileURI", required: true

    # The business purpose or use case that this file supports in the
    # benefit application.
    member business_use_case : ::String, "BusinessUseCase"

    # The original name of the uploaded file.
    member file_name : ::String, "FileName"

    # The current processing status of the file (e.g., uploaded, processing,
    # approved, rejected).
    member file_status : ::String, "FileStatus"

    # The reason for that particulat file status.
    member file_status_reason : ::String, "FileStatusReason"

    # The type or category of the file (e.g., document, image, spreadsheet).
    member file_type : (AWS::PartnerCentralBenefits::FileType | ::String), "FileType", converter: AWS::PartnerCentralBenefits::Converters::FileType

    # The identifier of the user who uploaded the file.
    member created_by : ::String, "CreatedBy"

    # The timestamp when the file was uploaded.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Represents input information for uploading a file to a benefit
  # application.
  class FileInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URI or location where the file should be stored or has been
    # uploaded.
    member file_uri : ::String, "FileURI", required: true

    # The business purpose or use case that this file supports in the
    # benefit application.
    member business_use_case : ::String, "BusinessUseCase"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralBenefits::FileType, FileType,
    {Doc, "application/msword", ""},
    {Docx, "application/vnd.openxmlformats-officedocument.wordprocessingml.document", ""},
    {Xlsx, "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet", ""},
    {Pptx, "application/vnd.openxmlformats-officedocument.presentationml.presentation", ""},
    {Pdf, "application/pdf", ""},
    {Png, "image/png", ""},
    {Jpg, "image/jpeg", ""},
    {Svg, "image/svg+xml", ""},
    {Csv, "text/csv", ""},
  )

  # Contains comprehensive information about how a benefit allocation is
  # fulfilled across different fulfillment types.
  module FulfillmentDetails
    module Readers
      define_variant_readers(
        {as_disbursement_details, Variants::DisbursementDetails, AWS::PartnerCentralBenefits::DisbursementDetails},
        {as_consumable_details, Variants::ConsumableDetails, AWS::PartnerCentralBenefits::ConsumableDetails},
        {as_credit_details, Variants::CreditDetails, AWS::PartnerCentralBenefits::CreditDetails},
        {as_access_details, Variants::AccessDetails, AWS::PartnerCentralBenefits::AccessDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details about disbursement-based fulfillment, if applicable to this
      # benefit allocation.
      class DisbursementDetails
        getter value : AWS::PartnerCentralBenefits::DisbursementDetails

        def initialize(@value : AWS::PartnerCentralBenefits::DisbursementDetails)
        end

        include Readers
        override_variant_reader(as_disbursement_details, AWS::PartnerCentralBenefits::DisbursementDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralBenefits::DisbursementDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about consumable-based fulfillment, if applicable to this
      # benefit allocation.
      class ConsumableDetails
        getter value : AWS::PartnerCentralBenefits::ConsumableDetails

        def initialize(@value : AWS::PartnerCentralBenefits::ConsumableDetails)
        end

        include Readers
        override_variant_reader(as_consumable_details, AWS::PartnerCentralBenefits::ConsumableDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralBenefits::ConsumableDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about credit-based fulfillment, if applicable to this benefit
      # allocation.
      class CreditDetails
        getter value : AWS::PartnerCentralBenefits::CreditDetails

        def initialize(@value : AWS::PartnerCentralBenefits::CreditDetails)
        end

        include Readers
        override_variant_reader(as_credit_details, AWS::PartnerCentralBenefits::CreditDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralBenefits::CreditDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about access-based fulfillment, if applicable to this benefit
      # allocation.
      class AccessDetails
        getter value : AWS::PartnerCentralBenefits::AccessDetails

        def initialize(@value : AWS::PartnerCentralBenefits::AccessDetails)
        end

        include Readers
        override_variant_reader(as_access_details, AWS::PartnerCentralBenefits::AccessDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralBenefits::AccessDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DisbursementDetails | Variants::ConsumableDetails | Variants::CreditDetails | Variants::AccessDetails | Unknown

    define_variant_factories(
      {disbursement_details, DisbursementDetails, AWS::PartnerCentralBenefits::DisbursementDetails},
      {consumable_details, ConsumableDetails, AWS::PartnerCentralBenefits::ConsumableDetails},
      {credit_details, CreditDetails, AWS::PartnerCentralBenefits::CreditDetails},
      {access_details, AccessDetails, AWS::PartnerCentralBenefits::AccessDetails},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "DisbursementDetails" then Variants::DisbursementDetails.new(pull)
                 when "ConsumableDetails"   then Variants::ConsumableDetails.new(pull)
                 when "CreditDetails"       then Variants::CreditDetails.new(pull)
                 when "AccessDetails"       then Variants::AccessDetails.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FulfillmentDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FulfillmentDetails",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::DisbursementDetails then "DisbursementDetails"
              in Variants::ConsumableDetails   then "ConsumableDetails"
              in Variants::CreditDetails       then "CreditDetails"
              in Variants::AccessDetails       then "AccessDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralBenefits::FulfillmentDetails::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::PartnerCentralBenefits::FulfillmentDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralBenefits::FulfillmentDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralBenefits::FulfillmentDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralBenefits::FulfillmentDetails.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralBenefits::FulfillmentType, FulfillmentType,
    {Credits, "CREDITS", ""},
    {Cash, "CASH", ""},
    {Access, "ACCESS", ""},
  )

  class GetBenefitAllocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier that specifies which benefit catalog to query.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the benefit allocation to retrieve.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetBenefitAllocationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the benefit allocation.
    member id : ::String, "Id"

    # The catalog identifier that the benefit allocation belongs to.
    member catalog : ::String, "Catalog"

    # The Amazon Resource Name (ARN) of the benefit allocation.
    member arn : ::String, "Arn"

    # The human-readable name of the benefit allocation.
    member name : ::String, "Name"

    # A detailed description of the benefit allocation.
    member description : ::String, "Description"

    # The current status of the benefit allocation (e.g., active, expired,
    # consumed).
    member status : (AWS::PartnerCentralBenefits::BenefitAllocationStatus | ::String), "Status", converter: AWS::PartnerCentralBenefits::Converters::BenefitAllocationStatus

    # Additional information explaining the current status of the benefit
    # allocation.
    member status_reason : ::String, "StatusReason"

    # The identifier of the benefit application that resulted in this
    # allocation.
    member benefit_application_id : ::String, "BenefitApplicationId"

    # The identifier of the benefit that this allocation is based on.
    member benefit_id : ::String, "BenefitId"

    # The fulfillment type used for this benefit allocation.
    member fulfillment_type : (AWS::PartnerCentralBenefits::FulfillmentType | ::String), "FulfillmentType", converter: AWS::PartnerCentralBenefits::Converters::FulfillmentType

    # A list of benefit identifiers that this allocation can be applied to.
    member applicable_benefit_ids : ::Array(::String), "ApplicableBenefitIds"

    # Detailed information about how the benefit allocation is fulfilled.
    member fulfillment_detail : AWS::PartnerCentralBenefits::FulfillmentDetails::Type, "FulfillmentDetail", converter: AWS::PartnerCentralBenefits::FulfillmentDetails

    # The timestamp when the benefit allocation was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the benefit allocation was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the benefit allocation becomes active and usable.
    member starts_at : ::Time, "StartsAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the benefit allocation expires and is no longer
    # usable.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetBenefitApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier that specifies which benefit catalog to query.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the benefit application to retrieve.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetBenefitApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the benefit application.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the benefit application.
    member arn : ::String, "Arn"

    # The catalog identifier that the benefit application belongs to.
    member catalog : ::String, "Catalog"

    # The identifier of the benefit being requested in this application.
    member benefit_id : ::String, "BenefitId"

    # The human-readable name of the benefit application.
    member name : ::String, "Name"

    # A detailed description of the benefit application.
    member description : ::String, "Description"

    # The fulfillment types requested for this benefit application.
    member fulfillment_types : ::Array((AWS::PartnerCentralBenefits::FulfillmentType | ::String)), "FulfillmentTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralBenefits::Converters::FulfillmentType)

    # Detailed information and requirements specific to the benefit being
    # requested.
    member benefit_application_details : ::AWS::Document, "BenefitApplicationDetails"

    # The AWS partner programs associated with this benefit application.
    member programs : ::Array(::String), "Programs"

    # The current processing status of the benefit application.
    member status : (AWS::PartnerCentralBenefits::BenefitApplicationStatus | ::String), "Status", converter: AWS::PartnerCentralBenefits::Converters::BenefitApplicationStatus

    # The current stage in the benefit application processing workflow.
    member stage : ::String, "Stage"

    # Additional information explaining the current status of the benefit
    # application.
    member status_reason : ::String, "StatusReason"

    # **Deprecated since Nov 08 2025.** This field is no longer used
    #
    # A standardized code representing the reason for the current status.
    member status_reason_code : ::String, "StatusReasonCode"

    # The list of standardized codes representing the reason for the current
    # status.
    member status_reason_codes : ::Array(::String), "StatusReasonCodes"

    # The timestamp when the benefit application was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the benefit application was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The current revision number of the benefit application.
    member revision : ::String, "Revision"

    # AWS resources that are associated with this benefit application.
    member associated_resources : ::Array(::String), "AssociatedResources"

    # Contact information for partner representatives responsible for this
    # benefit application.
    member partner_contacts : ::Array(AWS::PartnerCentralBenefits::Contact), "PartnerContacts"

    # Supporting documents and files attached to the benefit application.
    member file_details : ::Array(AWS::PartnerCentralBenefits::FileDetail), "FileDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", benefit_id="
      @benefit_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", fulfillment_types="
      @fulfillment_types.inspect(io)
      io << ", benefit_application_details="
      @benefit_application_details.inspect(io)
      io << ", programs="
      @programs.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", stage="
      @stage.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", status_reason_code="
      @status_reason_code.inspect(io)
      io << ", status_reason_codes="
      @status_reason_codes.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", revision="
      @revision.inspect(io)
      io << ", associated_resources="
      @associated_resources.inspect(io)
      io << ", partner_contacts="
      io << "[REDACTED]"
      io << ", file_details="
      @file_details.inspect(io)
      io << ">"
    end
  end

  class GetBenefitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier that specifies which benefit catalog to query.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the benefit to retrieve.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetBenefitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the benefit.
    member id : ::String, "Id"

    # The catalog identifier that the benefit belongs to.
    member catalog : ::String, "Catalog"

    # The Amazon Resource Name (ARN) of the benefit.
    member arn : ::String, "Arn"

    # The human-readable name of the benefit.
    member name : ::String, "Name"

    # A detailed description of the benefit and its purpose.
    member description : ::String, "Description"

    # The AWS partner programs that this benefit is associated with.
    member programs : ::Array(::String), "Programs"

    # The available fulfillment types for this benefit (e.g., credits,
    # access, disbursement).
    member fulfillment_types : ::Array((AWS::PartnerCentralBenefits::FulfillmentType | ::String)), "FulfillmentTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralBenefits::Converters::FulfillmentType)

    # The schema definition that describes the required fields for
    # requesting this benefit.
    member benefit_request_schema : ::AWS::Document, "BenefitRequestSchema"

    # The current status of the benefit (e.g., active, inactive,
    # deprecated).
    member status : (AWS::PartnerCentralBenefits::BenefitStatus | ::String), "Status", converter: AWS::PartnerCentralBenefits::Converters::BenefitStatus

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the internal server error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Thrown when an unexpected error occurs on the server side during request
  # processing.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # Represents detailed information about a specific issuance of benefit
  # value.
  class IssuanceDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for this specific issuance.
    member issuance_id : ::String, "IssuanceId"

    # The monetary amount or value that was issued in this specific
    # issuance.
    member issuance_amount : AWS::PartnerCentralBenefits::MonetaryValue, "IssuanceAmount"

    # The timestamp when this specific issuance was processed.
    member issued_at : ::Time, "IssuedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class ListBenefitAllocationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier to filter benefit allocations by catalog.
    member catalog : ::String, "Catalog", required: true

    # Filter benefit allocations by specific fulfillment types.
    member fulfillment_types : ::Array((AWS::PartnerCentralBenefits::FulfillmentType | ::String)), "FulfillmentTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralBenefits::Converters::FulfillmentType)

    # Filter benefit allocations by specific benefit identifiers.
    member benefit_identifiers : ::Array(::String), "BenefitIdentifiers"

    # Filter benefit allocations by specific benefit application
    # identifiers.
    member benefit_application_identifiers : ::Array(::String), "BenefitApplicationIdentifiers"

    # Filter benefit allocations by their current status.
    member status : ::Array((AWS::PartnerCentralBenefits::BenefitAllocationStatus | ::String)), "Status", converter: ::JSON::ArrayConverter(AWS::PartnerCentralBenefits::Converters::BenefitAllocationStatus)

    # The maximum number of benefit allocations to return in a single
    # response.
    member max_results : ::Int32, "MaxResults"

    # A pagination token to retrieve the next set of results from a previous
    # request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBenefitAllocationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of benefit allocation summaries matching the specified
    # criteria.
    member benefit_allocation_summaries : ::Array(AWS::PartnerCentralBenefits::BenefitAllocationSummary), "BenefitAllocationSummaries"

    # A pagination token to retrieve the next set of results, if more
    # results are available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBenefitApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier to filter benefit applications by catalog.
    member catalog : ::String, "Catalog", required: true

    # Filter benefit applications by specific AWS partner programs.
    member programs : ::Array(::String), "Programs"

    # Filter benefit applications by specific fulfillment types.
    member fulfillment_types : ::Array((AWS::PartnerCentralBenefits::FulfillmentType | ::String)), "FulfillmentTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralBenefits::Converters::FulfillmentType)

    # Filter benefit applications by specific benefit identifiers.
    member benefit_identifiers : ::Array(::String), "BenefitIdentifiers"

    # Filter benefit applications by their current processing status.
    member status : ::Array((AWS::PartnerCentralBenefits::BenefitApplicationStatus | ::String)), "Status", converter: ::JSON::ArrayConverter(AWS::PartnerCentralBenefits::Converters::BenefitApplicationStatus)

    # Filter benefit applications by their current processing stage.
    member stages : ::Array(::String), "Stages"

    # **Deprecated since Oct 08 2025.** This field is no longer used.
    #
    # Filter benefit applications by associated AWS resources.
    member associated_resources : ::Array(AWS::PartnerCentralBenefits::AssociatedResource), "AssociatedResources"

    # Filter benefit applications by specific AWS resource ARNs.
    member associated_resource_arns : ::Array(::String), "AssociatedResourceArns"

    # The maximum number of benefit applications to return in a single
    # response.
    member max_results : ::Int32, "MaxResults"

    # A pagination token to retrieve the next set of results from a previous
    # request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBenefitApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of benefit application summaries matching the specified
    # criteria.
    member benefit_application_summaries : ::Array(AWS::PartnerCentralBenefits::BenefitApplicationSummary), "BenefitApplicationSummaries"

    # A pagination token to retrieve the next set of results, if more
    # results are available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBenefitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier to filter benefits by catalog.
    member catalog : ::String, "Catalog", required: true

    # Filter benefits by specific AWS partner programs.
    member programs : ::Array(::String), "Programs"

    # Filter benefits by specific fulfillment types.
    member fulfillment_types : ::Array((AWS::PartnerCentralBenefits::FulfillmentType | ::String)), "FulfillmentTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralBenefits::Converters::FulfillmentType)

    # Filter benefits by their current status.
    member status : ::Array((AWS::PartnerCentralBenefits::BenefitStatus | ::String)), "Status", converter: ::JSON::ArrayConverter(AWS::PartnerCentralBenefits::Converters::BenefitStatus)

    # The maximum number of benefits to return in a single response.
    member max_results : ::Int32, "MaxResults"

    # A pagination token to retrieve the next set of results from a previous
    # request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBenefitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of benefit summaries matching the specified criteria.
    member benefit_summaries : ::Array(AWS::PartnerCentralBenefits::BenefitSummary), "BenefitSummaries"

    # A pagination token to retrieve the next set of results, if more
    # results are available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to list tags for.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of key-value pairs representing the tags associated with the
    # resource.
    member tags : ::Array(AWS::PartnerCentralBenefits::Tag), "tags"

    define_shape_methods
  end

  # Represents a monetary amount with its associated currency.
  class MonetaryValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The numeric amount of the monetary value.
    member amount : ::String, "Amount", required: true

    # **Required.**
    # The ISO 4217 currency code (e.g., USD, EUR) for the monetary amount.
    member currency_code : (AWS::PartnerCentralBenefits::CurrencyCode | ::String), "CurrencyCode", converter: AWS::PartnerCentralBenefits::Converters::CurrencyCode, required: true

    define_shape_methods
  end

  class RecallBenefitApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier that specifies which benefit catalog the
    # application belongs to.
    member catalog : ::String, "Catalog", required: true

    # A unique, case-sensitive identifier to ensure idempotent processing of
    # the recall request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The unique identifier of the benefit application to recall.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # A descriptive reason explaining why the benefit application is being
    # recalled.
    member reason : ::String, "Reason", required: true

    define_shape_methods
  end

  class RecallBenefitApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the resource not found error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Thrown when the requested resource cannot be found or does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralBenefits::ResourceType, ResourceType,
    {Opportunity, "OPPORTUNITY", ""},
    {BenefitAllocation, "BENEFIT_ALLOCATION", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the service quota exceeded error.
    member message : ::String, "Message"

    # **Required.**
    # The identifier of the resource that would exceed the quota.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The type of the resource that would exceed the quota.
    member resource_type : ::String, "ResourceType"

    # **Required.**
    # The code identifying the specific quota that would be exceeded.
    member quota_code : ::String, "QuotaCode"

    define_shape_methods
  end

  # Thrown when the request would exceed the service quotas or limits for
  # the account.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  class SubmitBenefitApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier that specifies which benefit catalog the
    # application belongs to.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the benefit application to submit.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class SubmitBenefitApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a key-value pair used for categorizing and organizing AWS
  # resources.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tag key, which acts as a category or label for the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The tag value, which provides additional information or context for
    # the tag key.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to add tags to.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of key-value pairs to add as tags to the resource.
    member tags : ::Array(AWS::PartnerCentralBenefits::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the throttling error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Thrown when the request rate exceeds the allowed limits and the request
  # is being throttled.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove tags from.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateBenefitApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier that specifies which benefit catalog the
    # application belongs to.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # A unique, case-sensitive identifier to ensure idempotent processing of
    # the update request.
    member client_token : ::String, "ClientToken", required: true

    # The updated human-readable name for the benefit application.
    member name : ::String, "Name"

    # The updated detailed description of the benefit application.
    member description : ::String, "Description"

    # **Required.**
    # The unique identifier of the benefit application to update.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # The current revision number of the benefit application to ensure
    # optimistic concurrency control.
    member revision : ::String, "Revision", required: true

    # Updated detailed information and requirements specific to the benefit
    # being requested.
    member benefit_application_details : ::AWS::Document, "BenefitApplicationDetails"

    # Updated contact information for partner representatives responsible
    # for this benefit application.
    member partner_contacts : ::Array(AWS::PartnerCentralBenefits::Contact), "PartnerContacts"

    # Updated supporting documents and files attached to the benefit
    # application.
    member file_details : ::Array(AWS::PartnerCentralBenefits::FileInput), "FileDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", identifier="
      @identifier.inspect(io)
      io << ", revision="
      @revision.inspect(io)
      io << ", benefit_application_details="
      @benefit_application_details.inspect(io)
      io << ", partner_contacts="
      io << "[REDACTED]"
      io << ", file_details="
      @file_details.inspect(io)
      io << ">"
    end
  end

  class UpdateBenefitApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the updated benefit application.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the updated benefit application.
    member arn : ::String, "Arn"

    # The new revision number of the benefit application after the update.
    member revision : ::String, "Revision"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the validation error.
    member message : ::String, "Message"

    # **Required.**
    # The reason for the validation failure.
    member reason : (AWS::PartnerCentralBenefits::ValidationExceptionReason | ::String), "Reason", converter: AWS::PartnerCentralBenefits::Converters::ValidationExceptionReason

    # A list of fields that failed validation.
    member field_list : ::Array(AWS::PartnerCentralBenefits::ValidationExceptionField), "FieldList"

    define_shape_methods
  end

  # Thrown when the request contains invalid parameters or fails input
  # validation requirements.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralBenefits::ValidationExceptionErrorCode, ValidationExceptionErrorCode,
    {RequiredFieldMissing, "REQUIRED_FIELD_MISSING", ""},
    {InvalidEnumValue, "INVALID_ENUM_VALUE", ""},
    {InvalidStringFormat, "INVALID_STRING_FORMAT", ""},
    {InvalidValue, "INVALID_VALUE", ""},
    {NotEnoughValues, "NOT_ENOUGH_VALUES", ""},
    {TooManyValues, "TOO_MANY_VALUES", ""},
    {InvalidResourceState, "INVALID_RESOURCE_STATE", ""},
    {DuplicateKeyValue, "DUPLICATE_KEY_VALUE", ""},
    {ValueOutOfRange, "VALUE_OUT_OF_RANGE", ""},
    {ActionNotPermitted, "ACTION_NOT_PERMITTED", ""},
  )

  # Represents a field-specific validation error with detailed information.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that failed validation.
    member name : ::String, "Name", required: true

    # **Required.**
    # A detailed message explaining why the field validation failed.
    member message : ::String, "Message", required: true

    # An error code explaining why the field validation failed.
    member code : (AWS::PartnerCentralBenefits::ValidationExceptionErrorCode | ::String), "Code", converter: AWS::PartnerCentralBenefits::Converters::ValidationExceptionErrorCode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralBenefits::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
    {BusinessValidationFailed, "BUSINESS_VALIDATION_FAILED", ""},
  )
end
