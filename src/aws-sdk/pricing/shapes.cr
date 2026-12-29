require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Pricing
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # General authentication failure. The request wasn't signed correctly.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # The values of a given attribute, such as `Throughput Optimized HDD` or
  # `Provisioned IOPS` for the `Amazon EC2` `volumeType` attribute.
  class AttributeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The specific value of an `attributeName`.
    member value : ::String, "Value"

    define_shape_methods
  end

  class DescribeServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code for the service whose information you want to retrieve, such
    # as `AmazonEC2`. You can use the `ServiceCode` to filter the results in
    # a `GetProducts` call. To retrieve a list of all services, leave this
    # blank.
    member service_code : ::String, "ServiceCode"

    # The format version that you want the response to be in.
    #
    # Valid values are: `aws_v1`
    member format_version : ::String, "FormatVersion"

    # The pagination token that indicates the next set of results that you
    # want to retrieve.
    member next_token : ::String, "NextToken"

    # The maximum number of results that you want returned in the response.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service metadata for the service or services in the response.
    member services : ::Array(AWS::Pricing::Service), "Services"

    # The format version of the response. For example, `aws_v1`.
    member format_version : ::String, "FormatVersion"

    # The pagination token for the next set of retrievable results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct ExpiredNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The pagination token expired. Try again without a pagination token.
  class ExpiredNextTokenException < ServiceError
    json_error ExpiredNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  # The constraints that you want all returned products to match.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of filter that you want to use.
    #
    # Valid values are:
    #
    # - `TERM_MATCH`: Returns only products that match both the given filter
    #   field and the given value.
    # - `EQUALS`: Returns products that have a field value exactly matching
    #   the provided value.
    # - `CONTAINS`: Returns products where the field value contains the
    #   provided value as a substring.
    # - `ANY_OF`: Returns products where the field value is any of the
    #   provided values.
    # - `NONE_OF`: Returns products where the field value is not any of the
    #   provided values.
    member type_ : (AWS::Pricing::FilterType | ::String), "Type", converter: AWS::Pricing::Converters::FilterType, required: true

    # **Required.**
    # The product metadata field that you want to filter on. You can filter
    # by just the service code to see all products for a specific service,
    # filter by just the attribute name to see a specific attribute for
    # multiple services, or use both a service code and an attribute name to
    # retrieve only products that match both fields.
    #
    # Valid values include: `ServiceCode`, and all attribute names
    #
    # For example, you can filter by the `AmazonEC2` service code and the
    # `volumeType` attribute name to get the prices for only Amazon EC2
    # volumes.
    member field : ::String, "Field", required: true

    # **Required.**
    # The service code or attribute value that you want to filter by. If
    # you're filtering by service code this is the actual service code, such
    # as `AmazonEC2`. If you're filtering by attribute name, this is the
    # attribute value that you want the returned products to match, such as
    # a `Provisioned IOPS` volume.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pricing::FilterType, FilterType,
    {TermMatch, "TERM_MATCH", ""},
    {Equals, "EQUALS", ""},
    {Contains, "CONTAINS", ""},
    {AnyOf, "ANY_OF", ""},
    {NoneOf, "NONE_OF", ""},
  )

  class GetAttributeValuesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service code for the service whose attributes you want to
    # retrieve. For example, if you want the retrieve an EC2 attribute, use
    # `AmazonEC2`.
    member service_code : ::String, "ServiceCode", required: true

    # **Required.**
    # The name of the attribute that you want to retrieve the values for,
    # such as `volumeType`.
    member attribute_name : ::String, "AttributeName", required: true

    # The pagination token that indicates the next set of results that you
    # want to retrieve.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in response.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetAttributeValuesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of values for an attribute. For example, `Throughput
    # Optimized HDD` and `Provisioned IOPS` are two available values for the
    # `AmazonEC2` `volumeType`.
    member attribute_values : ::Array(AWS::Pricing::AttributeValue), "AttributeValues"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetPriceListFileUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier that maps to where your Price List files are
    # located. `PriceListArn` can be obtained from the
    # [ListPriceLists](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_pricing_ListPriceLists.html)
    # response.
    member price_list_arn : ::String, "PriceListArn", required: true

    # **Required.**
    # The format that you want to retrieve your Price List files in. The
    # `FileFormat` can be obtained from the
    # [ListPriceLists](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_pricing_ListPriceLists.html)
    # response.
    member file_format : ::String, "FileFormat", required: true

    define_shape_methods
  end

  class GetPriceListFileUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL to download your Price List file from.
    member url : ::String, "Url"

    define_shape_methods
  end

  class GetProductsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The code for the service whose products you want to retrieve.
    member service_code : ::String, "ServiceCode", required: true

    # The list of filters that limit the returned products. only products
    # that match all filters are returned.
    member filters : ::Array(AWS::Pricing::Filter), "Filters"

    # The format version that you want the response to be in.
    #
    # Valid values are: `aws_v1`
    member format_version : ::String, "FormatVersion"

    # The pagination token that indicates the next set of results that you
    # want to retrieve.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetProductsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The format version of the response. For example, aws_v1.
    member format_version : ::String, "FormatVersion"

    # The list of products that match your filters. The list contains both
    # the product metadata and the price information.
    member price_list : ::Array(::String), "PriceList"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct InternalErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An error on the server occurred during the processing of your request.
  # Try again later.
  class InternalErrorException < ServiceError
    json_error InternalErrorExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The pagination token is invalid. Try again without a pagination token.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more parameters had an invalid value.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "Message"
  end

  class ListPriceListsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service code or the Savings Plans service code for the attributes
    # that you want to retrieve. For example, to get the list of applicable
    # Amazon EC2 price lists, use `AmazonEC2`. For a full list of service
    # codes containing On-Demand and Reserved Instance (RI) pricing, use the
    # [DescribeServices](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_pricing_DescribeServices.html#awscostmanagement-pricing_DescribeServices-request-FormatVersion)
    # API.
    #
    # To retrieve the Reserved Instance and Compute Savings Plans price
    # lists, use `ComputeSavingsPlans`.
    #
    # To retrieve Machine Learning Savings Plans price lists, use
    # `MachineLearningSavingsPlans`.
    member service_code : ::String, "ServiceCode", required: true

    # **Required.**
    # The date that the Price List file prices are effective from.
    member effective_date : ::Time, "EffectiveDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # This is used to filter the Price List by Amazon Web Services Region.
    # For example, to get the price list only for the `US East (N.
    # Virginia)` Region, use `us-east-1`. If nothing is specified, you
    # retrieve price lists for all applicable Regions. The available
    # `RegionCode` list can be retrieved from
    # [GetAttributeValues](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_pricing_GetAttributeValues.html)
    # API.
    member region_code : ::String, "RegionCode"

    # **Required.**
    # The three alphabetical character ISO-4217 currency code that the Price
    # List files are denominated in.
    member currency_code : ::String, "CurrencyCode", required: true

    # The pagination token that indicates the next set of results that you
    # want to retrieve.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPriceListsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of price list references that match your request.
    member price_lists : ::Array(AWS::Pricing::PriceList), "PriceLists"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested resource can't be found.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # ***This feature is in preview release and is subject to change. Your use
  # of Amazon Web Services Price List API is subject to the Beta Service
  # Participation terms of the [Amazon Web Services Service
  # Terms](https://aws.amazon.com/service-terms/) (Section 1.10).***
  #
  # This is the type of price list references that match your request.
  class PriceList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier that maps to where your Price List files are
    # located. `PriceListArn` can be obtained from the
    # [`ListPriceList`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_pricing_ListPriceLists.html)
    # response.
    member price_list_arn : ::String, "PriceListArn"

    # This is used to filter the Price List by Amazon Web Services Region.
    # For example, to get the price list only for the `US East (N.
    # Virginia)` Region, use `us-east-1`. If nothing is specified, you
    # retrieve price lists for all applicable Regions. The available
    # `RegionCode` list can be retrieved from
    # [`GetAttributeValues`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_pricing_GetAttributeValues.html)
    # API.
    member region_code : ::String, "RegionCode"

    # The three alphabetical character ISO-4217 currency code the Price List
    # files are denominated in.
    member currency_code : ::String, "CurrencyCode"

    # The format you want to retrieve your Price List files. The
    # `FileFormat` can be obtained from the
    # [`ListPriceList`](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_pricing_ListPriceLists.html)
    # response.
    member file_formats : ::Array(::String), "FileFormats"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested resource can't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The metadata for a service, such as the service code and available
  # attribute names.
  class Service
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The code for the Amazon Web Services service.
    member service_code : ::String, "ServiceCode", required: true

    # The attributes that are available for this service.
    member attribute_names : ::Array(::String), "AttributeNames"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You've made too many requests exceeding service quotas.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end
end
