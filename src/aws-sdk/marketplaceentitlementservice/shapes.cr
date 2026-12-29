require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MarketplaceEntitlementService
  # An entitlement represents capacity in a product owned by the customer.
  # For example, a customer might own some number of users or seats in an
  # SaaS application or some amount of data capacity in a multi-tenant
  # database.
  class Entitlement
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The product code for which the given entitlement applies. Product
    # codes are provided by AWS Marketplace when the product listing is
    # created.
    member product_code : ::String, "ProductCode"

    # The dimension for which the given entitlement applies. Dimensions
    # represent categories of capacity in a product and are specified when
    # the product is listed in AWS Marketplace.
    member dimension : ::String, "Dimension"

    # The customer identifier is a handle to each unique customer in an
    # application. Customer identifiers are obtained through the
    # ResolveCustomer operation in AWS Marketplace Metering Service.
    member customer_identifier : ::String, "CustomerIdentifier"

    # The `CustomerAWSAccountId` parameter specifies the AWS account ID of
    # the buyer.
    member customer_aws_account_id : ::String, "CustomerAWSAccountId"

    # The EntitlementValue represents the amount of capacity that the
    # customer is entitled to for the product.
    member value : AWS::MarketplaceEntitlementService::EntitlementValue, "Value"

    # The expiration date represents the minimum date through which this
    # entitlement is expected to remain valid. For contractual products
    # listed on AWS Marketplace, the expiration date is the date at which
    # the customer will renew or cancel their contract. Customers who are
    # opting to renew their contract will still have entitlements with an
    # expiration date.
    member expiration_date : ::Time, "ExpirationDate", converter: AWS::JSON::EpochSecondsConverter

    # The `LicenseArn` is a unique identifier for a specific granted
    # license. These are used for software purchased through AWS
    # Marketplace.
    member license_arn : ::String, "LicenseArn"

    define_shape_methods
  end

  # The EntitlementValue represents the amount of capacity that the customer
  # is entitled to for the product.
  class EntitlementValue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IntegerValue field will be populated with an integer value when
    # the entitlement is an integer type. Otherwise, the field will not be
    # set.
    member integer_value : ::Int32, "IntegerValue"

    # The DoubleValue field will be populated with a double value when the
    # entitlement is a double type. Otherwise, the field will not be set.
    member double_value : ::Float64, "DoubleValue", converter: AWS::JSON::Float64Converter

    # The BooleanValue field will be populated with a boolean value when the
    # entitlement is a boolean type. Otherwise, the field will not be set.
    member boolean_value : ::Bool, "BooleanValue"

    # The StringValue field will be populated with a string value when the
    # entitlement is a string type. Otherwise, the field will not be set.
    member string_value : ::String, "StringValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceEntitlementService::GetEntitlementFilterName, GetEntitlementFilterName,
    {CustomerIdentifier, "CUSTOMER_IDENTIFIER", ""},
    {Dimension, "DIMENSION", ""},
    {CustomerAwsAccountId, "CUSTOMER_AWS_ACCOUNT_ID", ""},
    {LicenseArn, "LICENSE_ARN", ""},
  )

  # The GetEntitlementsRequest contains parameters for the GetEntitlements
  # operation.
  class GetEntitlementsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Product code is used to uniquely identify a product in AWS
    # Marketplace. The product code will be provided by AWS Marketplace when
    # the product listing is created.
    member product_code : ::String, "ProductCode", required: true

    # Filter is used to return entitlements for a specific customer or for a
    # specific dimension. Filters are described as keys mapped to a lists of
    # values. Filtered requests are *unioned* for each value in the value
    # list, and then *intersected* for each filter key.
    #
    # `CustomerIdentifier` and `CustomerAWSAccountId` are mutually exclusive
    # parameters. You must use one or the other, but not both in the same
    # request.
    #
    # **Note:**
    #
    # If you're migrating an existing integration, use [Account
    # Feeds](https://docs.aws.amazon.com/marketplace/latest/userguide/data-feed-account.html)
    # to map `CustomerIdentifier` to `CustomerAWSAccountId`, and [Agreements
    # Feeds](https://docs.aws.amazon.com/marketplace/latest/userguide/data-feed-agreements.html)
    # to map `CustomerAWSAccountId` and `LicenseArn`.
    member filter : ::Hash((AWS::MarketplaceEntitlementService::GetEntitlementFilterName | ::String), ::Array(::String)), "Filter", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::MarketplaceEntitlementService::GetEntitlementFilterName, AWS::JSON::IdentityConverter(::Array(::String)))

    # For paginated calls to GetEntitlements, pass the NextToken from the
    # previous GetEntitlementsResult.
    member next_token : ::String, "NextToken"

    # The maximum number of items to retrieve from the GetEntitlements
    # operation. For pagination, use the NextToken field in subsequent calls
    # to GetEntitlements.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  # The GetEntitlementsRequest contains results from the GetEntitlements
  # operation.
  class GetEntitlementsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The set of entitlements found through the GetEntitlements operation.
    # If the result contains an empty set of entitlements, NextToken might
    # still be present and should be used.
    member entitlements : ::Array(AWS::MarketplaceEntitlementService::Entitlement), "Entitlements"

    # For paginated results, use NextToken in subsequent calls to
    # GetEntitlements. If the result contains an empty set of entitlements,
    # NextToken might still be present and should be used.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct InternalServiceErrorExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal error has occurred. Retry your request. If the problem
  # persists, post a message with details on the AWS forums.
  class InternalServiceErrorException < ServiceError
    cbor_error InternalServiceErrorExceptionPayload, message: message
  end

  struct InvalidParameterExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # One or more parameters in your request was invalid.
  class InvalidParameterException < ServiceError
    cbor_error InvalidParameterExceptionPayload, message: message
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The calls to the GetEntitlements API are throttled.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end
end
