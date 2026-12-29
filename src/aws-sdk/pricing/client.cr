require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Pricing
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSPriceListService", "api.pricing", "1.1", config, signing_name: "pricing", sdk_id: "Pricing")
    end

    private RETRYABLE_ERRORS_DESCRIBESERVICES     = ::Set(::String){"InternalErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBESERVICES    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETATTRIBUTEVALUES   = ::Set(::String){"InternalErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETATTRIBUTEVALUES  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPRICELISTFILEURL  = ::Set(::String){"InternalErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPRICELISTFILEURL = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPRODUCTS          = ::Set(::String){"InternalErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPRODUCTS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPRICELISTS       = ::Set(::String){"InternalErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPRICELISTS      = ::Set(::String){"ThrottlingException"}
    # Returns the metadata for one service or a list of the metadata for all
    # services. Use this without a service code to get the service codes for
    # all services. Use it with a service code, such as `AmazonEC2`, to get
    # information specific to that service, such as the attribute names
    # available for that service. For example, some of the attribute names
    # available for EC2 are `volumeType`, `maxIopsVolume`, `operation`,
    # `locationType`, and `instanceCapacity10xlarge`.
    json_operation describe_services, "DescribeServices", ::AWS::Pricing::DescribeServicesRequest, ::AWS::Pricing::DescribeServicesResponse,
      errors: [AccessDeniedException, ExpiredNextTokenException, InternalErrorException, InvalidNextTokenException, InvalidParameterException, NotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBESERVICES, throttling_error_codes: THROTTLING_ERRORS_DESCRIBESERVICES}

    # Returns a list of attribute values. Attributes are similar to the
    # details in a Price List API offer file. For a list of available
    # attributes, see [Offer File
    # Definitions](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/reading-an-offer.html#pps-defs)
    # in the [Billing and Cost Management User
    # Guide](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/billing-what-is.html).
    json_operation get_attribute_values, "GetAttributeValues", ::AWS::Pricing::GetAttributeValuesRequest, ::AWS::Pricing::GetAttributeValuesResponse,
      errors: [AccessDeniedException, ExpiredNextTokenException, InternalErrorException, InvalidNextTokenException, InvalidParameterException, NotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETATTRIBUTEVALUES, throttling_error_codes: THROTTLING_ERRORS_GETATTRIBUTEVALUES}

    # ***This feature is in preview release and is subject to change. Your
    # use of Amazon Web Services Price List API is subject to the Beta
    # Service Participation terms of the [Amazon Web Services Service
    # Terms](https://aws.amazon.com/service-terms/) (Section 1.10).***
    #
    # This returns the URL that you can retrieve your Price List file from.
    # This URL is based on the `PriceListArn` and `FileFormat` that you
    # retrieve from the
    # [ListPriceLists](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_pricing_ListPriceLists.html)
    # response.
    json_operation get_price_list_file_url, "GetPriceListFileUrl", ::AWS::Pricing::GetPriceListFileUrlRequest, ::AWS::Pricing::GetPriceListFileUrlResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidParameterException, NotFoundException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPRICELISTFILEURL, throttling_error_codes: THROTTLING_ERRORS_GETPRICELISTFILEURL}

    # Returns a list of all products that match the filter criteria.
    json_operation get_products, "GetProducts", ::AWS::Pricing::GetProductsRequest, ::AWS::Pricing::GetProductsResponse,
      errors: [AccessDeniedException, ExpiredNextTokenException, InternalErrorException, InvalidNextTokenException, InvalidParameterException, NotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPRODUCTS, throttling_error_codes: THROTTLING_ERRORS_GETPRODUCTS}

    # ***This feature is in preview release and is subject to change. Your
    # use of Amazon Web Services Price List API is subject to the Beta
    # Service Participation terms of the [Amazon Web Services Service
    # Terms](https://aws.amazon.com/service-terms/) (Section 1.10).***
    #
    # This returns a list of Price List references that the requester if
    # authorized to view, given a `ServiceCode`, `CurrencyCode`, and an
    # `EffectiveDate`. Use without a `RegionCode` filter to list Price List
    # references from all available Amazon Web Services Regions. Use with a
    # `RegionCode` filter to get the Price List reference that's specific to
    # a specific Amazon Web Services Region. You can use the `PriceListArn`
    # from the response to get your preferred Price List files through the
    # [GetPriceListFileUrl](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_pricing_GetPriceListFileUrl.html)
    # API.
    json_operation list_price_lists, "ListPriceLists", ::AWS::Pricing::ListPriceListsRequest, ::AWS::Pricing::ListPriceListsResponse,
      errors: [AccessDeniedException, ExpiredNextTokenException, InternalErrorException, InvalidNextTokenException, InvalidParameterException, NotFoundException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPRICELISTS, throttling_error_codes: THROTTLING_ERRORS_LISTPRICELISTS}

    def describe_services_pages(input : DescribeServicesRequest) : ::Iterator(DescribeServicesResponse)
      Paginators::DescribeServices.new(self, input)
    end

    define_kwargs_overload(:describe_services_pages, DescribeServicesRequest, ::Iterator(DescribeServicesResponse))

    def describe_services_each_item(input : DescribeServicesRequest) : ::Iterator(Service)
      describe_services_pages(input).flat_map do |page|
        page.services || ::Array(Service?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_services_each_item, DescribeServicesRequest, ::Iterator(Service))

    def get_attribute_values_pages(input : GetAttributeValuesRequest) : ::Iterator(GetAttributeValuesResponse)
      Paginators::GetAttributeValues.new(self, input)
    end

    define_kwargs_overload(:get_attribute_values_pages, GetAttributeValuesRequest, ::Iterator(GetAttributeValuesResponse))

    def get_attribute_values_each_item(input : GetAttributeValuesRequest) : ::Iterator(AttributeValue)
      get_attribute_values_pages(input).flat_map do |page|
        page.attribute_values || ::Array(AttributeValue?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_attribute_values_each_item, GetAttributeValuesRequest, ::Iterator(AttributeValue))

    def get_products_pages(input : GetProductsRequest) : ::Iterator(GetProductsResponse)
      Paginators::GetProducts.new(self, input)
    end

    define_kwargs_overload(:get_products_pages, GetProductsRequest, ::Iterator(GetProductsResponse))

    def get_products_each_item(input : GetProductsRequest) : ::Iterator(::String)
      get_products_pages(input).flat_map do |page|
        page.price_list || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_products_each_item, GetProductsRequest, ::Iterator(::String))

    def list_price_lists_pages(input : ListPriceListsRequest) : ::Iterator(ListPriceListsResponse)
      Paginators::ListPriceLists.new(self, input)
    end

    define_kwargs_overload(:list_price_lists_pages, ListPriceListsRequest, ::Iterator(ListPriceListsResponse))

    def list_price_lists_each_item(input : ListPriceListsRequest) : ::Iterator(PriceList)
      list_price_lists_pages(input).flat_map do |page|
        page.price_lists || ::Array(PriceList?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_price_lists_each_item, ListPriceListsRequest, ::Iterator(PriceList))
    OPERATIONS = {
      {name: :describe_services, input: DescribeServicesRequest, output: DescribeServicesResponse, kind: :request},
      {name: :get_attribute_values, input: GetAttributeValuesRequest, output: GetAttributeValuesResponse, kind: :request},
      {name: :get_price_list_file_url, input: GetPriceListFileUrlRequest, output: GetPriceListFileUrlResponse, kind: :request},
      {name: :get_products, input: GetProductsRequest, output: GetProductsResponse, kind: :request},
      {name: :list_price_lists, input: ListPriceListsRequest, output: ListPriceListsResponse, kind: :request},
    }
  end
end
