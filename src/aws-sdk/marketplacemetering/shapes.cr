require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MarketplaceMetering
  # A `BatchMeterUsageRequest` contains `UsageRecords`, which indicate
  # quantities of usage within your application.
  class BatchMeterUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The set of `UsageRecords` to submit. `BatchMeterUsage` accepts up to
    # 25 `UsageRecords` at a time.
    member usage_records : ::Array(AWS::MarketplaceMetering::UsageRecord), "UsageRecords", required: true

    # Product code is used to uniquely identify a product in Amazon Web
    # Services Marketplace. The product code should be the same as the one
    # used during the publishing of a new product.
    #
    # **Important:**
    #
    # `ProductCode` is required only for legacy integrations that use
    # `CustomerIdentifier`. For new integrations using `LicenseArn`
    # (Concurrent Agreements), do NOT include `ProductCode` at the request
    # level. The `LicenseArn` in each `UsageRecord` identifies both the
    # product and the specific agreement.
    #
    # Sending metering records with both `ProductCode` and `LicenseArn` for
    # the same customer within the same hour will result in duplicate
    # billing. If you are migrating from product-based metering to
    # license-based metering, stop sending `ProductCode` before you start
    # sending `LicenseArn`.
    member product_code : ::String, "ProductCode"

    define_shape_methods
  end

  # Contains the `UsageRecords` processed by `BatchMeterUsage` and any
  # records that have failed due to transient error.
  class BatchMeterUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains all `UsageRecords` processed by `BatchMeterUsage`. These
    # records were either honored by Amazon Web Services Marketplace
    # Metering Service or were invalid. Invalid records should be fixed
    # before being resubmitted.
    member results : ::Array(AWS::MarketplaceMetering::UsageRecordResult), "Results"

    # Contains all `UsageRecords` that were not processed by
    # `BatchMeterUsage`. This is a list of `UsageRecords`. You can retry the
    # failed request by making another `BatchMeterUsage` call with this list
    # as input in the `BatchMeterUsageRequest`.
    member unprocessed_records : ::Array(AWS::MarketplaceMetering::UsageRecord), "UnprocessedRecords"

    define_shape_methods
  end

  struct CustomerNotEntitledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Exception thrown when the customer does not have a valid subscription
  # for the product.
  class CustomerNotEntitledException < ServiceError
    json_error CustomerNotEntitledExceptionPayload, message: message, message_key: "message"
  end

  struct DisabledApiExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The API is disabled in the Region.
  class DisabledApiException < ServiceError
    json_error DisabledApiExceptionPayload, message: message, message_key: "message"
  end

  struct DuplicateRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A metering record has already been emitted by the same EC2 instance, ECS
  # task, or EKS pod for the given {`usageDimension`, `timestamp`} with a
  # different `usageQuantity`. Quantities are compared by value, so a
  # whole-number and a decimal quantity with the same value (for example,
  # `17` and `17.00`) are not different.
  class DuplicateRequestException < ServiceError
    json_error DuplicateRequestExceptionPayload, message: message, message_key: "message"
  end

  struct ExpiredTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The submitted registration token has expired. This can happen if the
  # buyer's browser takes too long to redirect to your page, the buyer has
  # resubmitted the registration token, or your application has held on to
  # the registration token for too long. Your SaaS registration website
  # should redeem this token as soon as it is submitted by the buyer's
  # browser.
  class ExpiredTokenException < ServiceError
    json_error ExpiredTokenExceptionPayload, message: message, message_key: "message"
  end

  struct IdempotencyConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The `ClientToken` is being used for multiple requests.
  class IdempotencyConflictException < ServiceError
    json_error IdempotencyConflictExceptionPayload, message: message, message_key: "message"
  end

  struct InternalServiceErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal error has occurred. Retry your request. If the problem
  # persists, post a message with details on the Amazon Web Services forums.
  class InternalServiceErrorException < ServiceError
    json_error InternalServiceErrorExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidCustomerIdentifierExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have metered usage for a `CustomerIdentifier` that does not exist.
  class InvalidCustomerIdentifierException < ServiceError
    json_error InvalidCustomerIdentifierExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidEndpointRegionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The endpoint being called is in a Amazon Web Services Region different
  # from your EC2 instance, ECS task, or EKS pod. The Region of the Metering
  # Service endpoint and the Amazon Web Services Region of the resource must
  # match.
  class InvalidEndpointRegionException < ServiceError
    json_error InvalidEndpointRegionExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidLicenseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Ensure the `LicenseArn` is valid, matches the customer, and usage is
  # within the license activation period.
  class InvalidLicenseException < ServiceError
    json_error InvalidLicenseExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidProductCodeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The product code passed does not match the product code used for
  # publishing the product.
  class InvalidProductCodeException < ServiceError
    json_error InvalidProductCodeExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidPublicKeyVersionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Public Key version is invalid.
  class InvalidPublicKeyVersionException < ServiceError
    json_error InvalidPublicKeyVersionExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRegionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # `RegisterUsage` must be called in the same Amazon Web Services Region
  # the ECS task was launched in. This prevents a container from hardcoding
  # a Region (e.g. withRegion(“us-east-1”) when calling `RegisterUsage`.
  class InvalidRegionException < ServiceError
    json_error InvalidRegionExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTagExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The tag is invalid, or the number of tags is greater than 5.
  class InvalidTagException < ServiceError
    json_error InvalidTagExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Registration token is invalid.
  class InvalidTokenException < ServiceError
    json_error InvalidTokenExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidUsageAllocationsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Sum of allocated usage quantities is not equal to the usage quantity, or
  # the allocations don't use the same type of quantity (whole number or
  # decimal) as the usage quantity.
  class InvalidUsageAllocationsException < ServiceError
    json_error InvalidUsageAllocationsExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidUsageDimensionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The usage dimension does not match one of the `UsageDimensions`
  # associated with products.
  class InvalidUsageDimensionException < ServiceError
    json_error InvalidUsageDimensionExceptionPayload, message: message, message_key: "message"
  end

  # Metadata associated with a resolved customer. Includes the `AgreementId`
  # of the Amazon Web Services Marketplace agreement the customer accepted.
  class Metadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the Amazon Web Services Marketplace agreement
    # the customer accepted. Use it to call Amazon Web Services Marketplace
    # Agreement APIs.
    member agreement_id : ::String, "AgreementId"

    define_shape_methods
  end

  class MeterUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Product code is used to uniquely identify a product in Amazon Web
    # Services Marketplace. The product code should be the same as the one
    # used during the publishing of a new product.
    member product_code : ::String, "ProductCode", required: true

    # **Required.**
    # Timestamp, in UTC, for which the usage is being reported. Your
    # application can meter usage for up to six hours in the past. Make sure
    # the `timestamp` value is not before the start of the software usage.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # It will be one of the fcp dimension name provided during the
    # publishing of the product.
    member usage_dimension : ::String, "UsageDimension", required: true

    # **Deprecated since 2026-10-20.** Use UsageQuantityAsDecimal instead.
    #
    # The consumption value for the hour, as a whole number. Defaults to `0`
    # if neither `UsageQuantity` nor `UsageQuantityAsDecimal` is specified.
    #
    # Use `UsageQuantityAsDecimal` instead. You can't specify both
    # `UsageQuantity` and `UsageQuantityAsDecimal`.
    member usage_quantity : ::Int32, "UsageQuantity"

    # The consumption value for the hour, as a decimal string. Use this
    # instead of `UsageQuantity` to report fractional usage.
    #
    # A non-negative decimal number, for example `17.42`.
    #
    # You can't specify both `UsageQuantity` and `UsageQuantityAsDecimal`.
    # If you provide `UsageAllocations`, each allocation must use
    # `AllocatedUsageQuantityAsDecimal`.
    #
    # Quantities are compared by value when checking for duplicate or
    # retried requests, so `17`, `17.0`, and `17.00` are the same quantity,
    # whether you send it in `UsageQuantity` or `UsageQuantityAsDecimal`.
    member usage_quantity_as_decimal : ::String, "UsageQuantityAsDecimal"

    # Checks whether you have the permissions required for the action, but
    # does not make the request. If you have the permissions, the request
    # returns `DryRunOperation`; otherwise, it returns
    # `UnauthorizedException`. Defaults to `false` if not specified.
    member dry_run : ::Bool, "DryRun"

    # The set of `UsageAllocations` to submit.
    #
    # The sum of all `UsageAllocation` quantities must equal the usage
    # quantity of the `MeterUsage` request (`UsageQuantity` or
    # `UsageQuantityAsDecimal`), and each `UsageAllocation` must have a
    # unique set of tags (include no tags). Allocations must use the same
    # type of quantity as the request: `AllocatedUsageQuantity` with
    # `UsageQuantity`, or `AllocatedUsageQuantityAsDecimal` with
    # `UsageQuantityAsDecimal`.
    member usage_allocations : ::Array(AWS::MarketplaceMetering::UsageAllocation), "UsageAllocations"

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotencyConflictException` error.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class MeterUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Metering record id.
    member metering_record_id : ::String, "MeteringRecordId"

    define_shape_methods
  end

  struct PlatformNotSupportedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Amazon Web Services Marketplace does not support metering usage from the
  # underlying platform. Currently, Amazon ECS, Amazon EKS, and Fargate are
  # supported.
  class PlatformNotSupportedException < ServiceError
    json_error PlatformNotSupportedExceptionPayload, message: message, message_key: "message"
  end

  class RegisterUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Product code is used to uniquely identify a product in Amazon Web
    # Services Marketplace. The product code should be the same as the one
    # used during the publishing of a new product.
    member product_code : ::String, "ProductCode", required: true

    # **Required.**
    # Public Key Version provided by Amazon Web Services Marketplace
    member public_key_version : ::Int32, "PublicKeyVersion", required: true

    # (Optional) To scope down the registration to a specific running
    # software instance and guard against replay attacks.
    member nonce : ::String, "Nonce"

    define_shape_methods
  end

  class RegisterUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # (Optional) Only included when public key version has expired
    member public_key_rotation_timestamp : ::Time, "PublicKeyRotationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # JWT Token
    member signature : ::String, "Signature"

    define_shape_methods
  end

  # Contains input to the `ResolveCustomer` operation.
  class ResolveCustomerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # When a buyer visits your website during the registration process, the
    # buyer submits a registration token through the browser. The
    # registration token is resolved to obtain a `CustomerIdentifier` along
    # with the `CustomerAWSAccountId`, `ProductCode`, and `LicenseArn`.
    #
    # **Note:**
    #
    # For new SaaS product integrations, the `CustomerIdentifier` field is
    # not populated. Use `CustomerAWSAccountId` and `LicenseArn` for
    # customer identification.
    member registration_token : ::String, "RegistrationToken", required: true

    define_shape_methods
  end

  # The result of the `ResolveCustomer` operation. Contains the
  # `CustomerIdentifier` along with the `CustomerAWSAccountId`,
  # `ProductCode`, `LicenseArn`, and `Metadata`.
  class ResolveCustomerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `CustomerIdentifier` is used to identify an individual customer in
    # your application.
    #
    # **Important:**
    #
    # For new SaaS product integrations, this field is not populated. Use
    # `CustomerAWSAccountId` and `LicenseArn` to identify customers instead.
    member customer_identifier : ::String, "CustomerIdentifier"

    # The product code is returned to confirm that the buyer is registering
    # for your product. Subsequent `BatchMeterUsage` calls should be made
    # using this product code.
    member product_code : ::String, "ProductCode"

    # The `CustomerAWSAccountId` provides the Amazon Web Services account ID
    # associated with the `CustomerIdentifier` for the individual customer.
    # Calls to `BatchMeterUsage` require `CustomerAWSAccountId` for each
    # `UsageRecord`.
    member customer_aws_account_id : ::String, "CustomerAWSAccountId"

    # The `LicenseArn` is a unique identifier for a specific granted
    # license. These are typically used for software purchased through
    # Amazon Web Services Marketplace. Calls to `BatchMeterUsage` require
    # `LicenseArn` for each `UsageRecord`.
    #
    # **Note:**
    #
    # Once you receive the `CustomerAWSAccountId` and `LicenseArn` in the
    # response, store that for future purposes/API calls/integrations.
    member license_arn : ::String, "LicenseArn"

    # The metadata associated with the resolved customer, including the
    # `AgreementId` of the Amazon Web Services Marketplace agreement the
    # customer accepted.
    member metadata : AWS::MarketplaceMetering::Metadata, "Metadata"

    define_shape_methods
  end

  # Metadata assigned to an allocation. Each tag is made up of a `key` and a
  # `value`.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One part of a key-value pair that makes up a `tag`. A `key` is a label
    # that acts like a category for the specific tag values.
    member key : ::String, "Key", required: true

    # **Required.**
    # One part of a key-value pair that makes up a `tag`. A `value` acts as
    # a descriptor within a tag category (key). The value can be empty or
    # null.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The calls to the API are throttled.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct TimestampOutOfBoundsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The `timestamp` value passed in the `UsageRecord` is out of allowed
  # range.
  #
  # For `BatchMeterUsage`, if any of the records are outside of the allowed
  # range, the entire batch is not processed. You must remove invalid
  # records and try again.
  class TimestampOutOfBoundsException < ServiceError
    json_error TimestampOutOfBoundsExceptionPayload, message: message, message_key: "message"
  end

  # Usage allocations allow you to split usage into buckets by tags.
  #
  # Each `UsageAllocation` indicates the usage quantity for a specific set
  # of tags.
  class UsageAllocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated since 2026-10-20.** Use AllocatedUsageQuantityAsDecimal
    # instead.
    #
    # The total quantity allocated to this bucket of usage, as a whole
    # number.
    #
    # Use `AllocatedUsageQuantityAsDecimal` instead. Each allocation must
    # specify exactly one of `AllocatedUsageQuantity` or
    # `AllocatedUsageQuantityAsDecimal`.
    member allocated_usage_quantity : ::Int32, "AllocatedUsageQuantity", default: 0

    # The total quantity allocated to this bucket of usage, as a decimal
    # string. Use this when the usage quantity of the request or usage
    # record is specified as a decimal (`UsageQuantityAsDecimal` or
    # `QuantityAsDecimal`).
    #
    # A non-negative decimal number, for example `17.42`.
    #
    # Each allocation must specify exactly one of `AllocatedUsageQuantity`
    # or `AllocatedUsageQuantityAsDecimal`.
    member allocated_usage_quantity_as_decimal : ::String, "AllocatedUsageQuantityAsDecimal"

    # The set of tags that define the bucket of usage. For the bucket of
    # items with no tags, this parameter can be left out.
    member tags : ::Array(AWS::MarketplaceMetering::Tag), "Tags"

    define_shape_methods
  end

  # A `UsageRecord` indicates a quantity of usage for a given product,
  # customer, dimension and time.
  #
  # Multiple requests with the same `UsageRecords` as input will be
  # de-duplicated to prevent double charges.
  class UsageRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Timestamp, in UTC, for which the usage is being reported.
    #
    # Your application can meter usage for up to 24 hours in the past. Make
    # sure the `timestamp` value is not before the start of the software
    # usage.
    #
    # At the end of each billing cycle, you have a 6-hour grace period to
    # submit usage records for the previous billing month before 06:00 UTC
    # on the first day of the next month.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # During the process of registering a product on Amazon Web Services
    # Marketplace, dimensions are specified. These represent different units
    # of value in your application.
    member dimension : ::String, "Dimension", required: true

    # The `CustomerIdentifier` is obtained through the `ResolveCustomer`
    # operation and represents an individual buyer in your application.
    #
    # **Important:**
    #
    # `CustomerIdentifier` is not supported for new SaaS product
    # integrations. Use `CustomerAWSAccountId` to identify the buyer.
    member customer_identifier : ::String, "CustomerIdentifier", default: ""

    # **Deprecated since 2026-10-20.** Use QuantityAsDecimal instead.
    #
    # The quantity of usage consumed by the customer for the given dimension
    # and time, as a whole number. Defaults to `0` if neither `Quantity` nor
    # `QuantityAsDecimal` is specified.
    #
    # Use `QuantityAsDecimal` instead. You can't specify both `Quantity` and
    # `QuantityAsDecimal` in a usage record.
    member quantity : ::Int32, "Quantity"

    # The quantity of usage consumed by the customer for the given dimension
    # and time, as a decimal string. Use this instead of `Quantity` to
    # report fractional usage.
    #
    # A non-negative decimal number, for example `17.42`.
    #
    # You can't specify both `Quantity` and `QuantityAsDecimal` in a usage
    # record. If you provide `UsageAllocations`, each allocation must use
    # `AllocatedUsageQuantityAsDecimal`. If any usage record fails these
    # checks, the entire `BatchMeterUsage` request fails and no records are
    # processed.
    #
    # Quantities are compared by value when checking for duplicate records,
    # so `17`, `17.0`, and `17.00` are the same quantity, whether you send
    # it in `Quantity` or `QuantityAsDecimal`.
    member quantity_as_decimal : ::String, "QuantityAsDecimal"

    # The set of `UsageAllocations` to submit. The sum of all
    # `UsageAllocation` quantities must equal the quantity of the
    # `UsageRecord` (`Quantity` or `QuantityAsDecimal`). Allocations must
    # use the same type of quantity as the usage record:
    # `AllocatedUsageQuantity` with `Quantity`, or
    # `AllocatedUsageQuantityAsDecimal` with `QuantityAsDecimal`.
    member usage_allocations : ::Array(AWS::MarketplaceMetering::UsageAllocation), "UsageAllocations"

    # The `CustomerAWSAccountId` parameter specifies the AWS account ID of
    # the buyer.
    #
    # **Important:**
    #
    # If you have an existing integration and need the
    # `CustomerAWSAccountId` that corresponds to a `CustomerIdentifier`,
    # contact [AWS Marketplace Seller
    # Operations](https://aws.amazon.com/marketplace/management/contact-us/)
    # to obtain the mapping. Do not request the `CustomerAWSAccountId`
    # directly from buyers. We cannot verify that a buyer-provided account
    # ID is authentic, which can result in incorrect metering or billing.
    member customer_aws_account_id : ::String, "CustomerAWSAccountId"

    # The `LicenseArn` is a unique identifier for a specific granted
    # license. These are used for software purchased through Amazon Web
    # Services Marketplace.
    #
    # **Note:**
    #
    # To access your `CustomerAWSAccountId` and `LicenseArn` mapping, visit
    # [Agreements
    # Feeds](https://docs.aws.amazon.com/marketplace/latest/userguide/data-feed-agreements.html).
    member license_arn : ::String, "LicenseArn"

    define_shape_methods
  end

  # A `UsageRecordResult` indicates the status of a given `UsageRecord`
  # processed by `BatchMeterUsage`.
  class UsageRecordResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `UsageRecord` that was part of the `BatchMeterUsage` request.
    member usage_record : AWS::MarketplaceMetering::UsageRecord, "UsageRecord"

    # The `MeteringRecordId` is a unique identifier for this metering event.
    member metering_record_id : ::String, "MeteringRecordId"

    # The `UsageRecordResult` `Status` indicates the status of an individual
    # `UsageRecord` processed by `BatchMeterUsage`.
    #
    # - *Success*- The `UsageRecord` was accepted and honored by
    #   `BatchMeterUsage`.
    # - *CustomerNotSubscribed*- The `CustomerIdentifier` specified is not
    #   able to use your product. The `UsageRecord` was not honored. There
    #   are three causes for this result: The customer identifier is
    #   invalid.
    # - The customer identifier provided in the metering record does not
    #   have an active agreement or subscription with this product. Future
    #   `UsageRecords` for this customer will fail until the customer
    #   subscribes to your product.
    # - The customer's Amazon Web Services account was suspended.
    #
    # *DuplicateRecord*- Indicates that the `UsageRecord` was invalid and
    # not honored. A previously metered `UsageRecord` had the same customer,
    # dimension, and time, but a different quantity.
    member status : (AWS::MarketplaceMetering::UsageRecordResultStatus | ::String), "Status", converter: AWS::MarketplaceMetering::Converters::UsageRecordResultStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceMetering::UsageRecordResultStatus, UsageRecordResultStatus,
    {Success, "Success", ""},
    {CustomerNotSubscribed, "CustomerNotSubscribed", ""},
    {DuplicateRecord, "DuplicateRecord", ""},
  )
end
