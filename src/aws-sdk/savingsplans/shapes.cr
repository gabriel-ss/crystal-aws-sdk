require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SavingsPlans
  class CreateSavingsPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the offering.
    member savings_plan_offering_id : ::String, "savingsPlanOfferingId", required: true

    # **Required.**
    # The hourly commitment, in the same currency of the
    # `savingsPlanOfferingId`. This is a value between 0.001 and 1 million.
    # You cannot specify more than five digits after the decimal point.
    member commitment : ::String, "commitment", required: true

    # The up-front payment amount. This is a whole number between 50 and 99
    # percent of the total value of the Savings Plan. This parameter is only
    # supported if the payment option is `Partial Upfront`.
    member upfront_payment_amount : ::String, "upfrontPaymentAmount"

    # The purchase time of the Savings Plan in UTC format
    # (YYYY-MM-DDTHH:MM:SSZ).
    member purchase_time : ::Time, "purchaseTime", converter: AWS::JSON::EpochSecondsConverter

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # One or more tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSavingsPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Savings Plan.
    member savings_plan_id : ::String, "savingsPlanId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SavingsPlans::CurrencyCode, CurrencyCode,
    {Cny, "CNY", ""},
    {Usd, "USD", ""},
    {Eur, "EUR", ""},
  )

  class DeleteQueuedSavingsPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Savings Plan.
    member savings_plan_id : ::String, "savingsPlanId", required: true

    define_shape_methods
  end

  class DeleteQueuedSavingsPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeSavingsPlanRatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Savings Plan.
    member savings_plan_id : ::String, "savingsPlanId", required: true

    # The filters.
    member filters : ::Array(AWS::SavingsPlans::SavingsPlanRateFilter), "filters"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return with a single call. To
    # retrieve additional results, make another call with the returned token
    # value.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeSavingsPlanRatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Savings Plan.
    member savings_plan_id : ::String, "savingsPlanId"

    # Information about the Savings Plan rates.
    member search_results : ::Array(AWS::SavingsPlans::SavingsPlanRate), "searchResults"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeSavingsPlansOfferingRatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IDs of the offerings.
    member savings_plan_offering_ids : ::Array(::String), "savingsPlanOfferingIds"

    # The payment options.
    member savings_plan_payment_options : ::Array((AWS::SavingsPlans::SavingsPlanPaymentOption | ::String)), "savingsPlanPaymentOptions", converter: ::JSON::ArrayConverter(AWS::SavingsPlans::Converters::SavingsPlanPaymentOption)

    # The plan types.
    member savings_plan_types : ::Array((AWS::SavingsPlans::SavingsPlanType | ::String)), "savingsPlanTypes", converter: ::JSON::ArrayConverter(AWS::SavingsPlans::Converters::SavingsPlanType)

    # The Amazon Web Services products.
    member products : ::Array((AWS::SavingsPlans::SavingsPlanProductType | ::String)), "products", converter: ::JSON::ArrayConverter(AWS::SavingsPlans::Converters::SavingsPlanProductType)

    # The services.
    member service_codes : ::Array((AWS::SavingsPlans::SavingsPlanRateServiceCode | ::String)), "serviceCodes", converter: ::JSON::ArrayConverter(AWS::SavingsPlans::Converters::SavingsPlanRateServiceCode)

    # The usage details of the line item in the billing report.
    member usage_types : ::Array(::String), "usageTypes"

    # The specific Amazon Web Services operation for the line item in the
    # billing report.
    member operations : ::Array(::String), "operations"

    # The filters.
    member filters : ::Array(AWS::SavingsPlans::SavingsPlanOfferingRateFilterElement), "filters"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return with a single call. To
    # retrieve additional results, make another call with the returned token
    # value.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeSavingsPlansOfferingRatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the Savings Plans offering rates.
    member search_results : ::Array(AWS::SavingsPlans::SavingsPlanOfferingRate), "searchResults"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeSavingsPlansOfferingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IDs of the offerings.
    member offering_ids : ::Array(::String), "offeringIds"

    # The payment options.
    member payment_options : ::Array((AWS::SavingsPlans::SavingsPlanPaymentOption | ::String)), "paymentOptions", converter: ::JSON::ArrayConverter(AWS::SavingsPlans::Converters::SavingsPlanPaymentOption)

    # The product type.
    member product_type : (AWS::SavingsPlans::SavingsPlanProductType | ::String), "productType", converter: AWS::SavingsPlans::Converters::SavingsPlanProductType

    # The plan types.
    member plan_types : ::Array((AWS::SavingsPlans::SavingsPlanType | ::String)), "planTypes", converter: ::JSON::ArrayConverter(AWS::SavingsPlans::Converters::SavingsPlanType)

    # The duration, in seconds.
    member durations : ::Array(::Int64), "durations"

    # The currencies.
    member currencies : ::Array((AWS::SavingsPlans::CurrencyCode | ::String)), "currencies", converter: ::JSON::ArrayConverter(AWS::SavingsPlans::Converters::CurrencyCode)

    # The descriptions.
    member descriptions : ::Array(::String), "descriptions"

    # The services.
    member service_codes : ::Array(::String), "serviceCodes"

    # The usage details of the line item in the billing report.
    member usage_types : ::Array(::String), "usageTypes"

    # The specific Amazon Web Services operation for the line item in the
    # billing report.
    member operations : ::Array(::String), "operations"

    # The filters.
    member filters : ::Array(AWS::SavingsPlans::SavingsPlanOfferingFilterElement), "filters"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return with a single call. To
    # retrieve additional results, make another call with the returned token
    # value.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeSavingsPlansOfferingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the Savings Plans offerings.
    member search_results : ::Array(AWS::SavingsPlans::SavingsPlanOffering), "searchResults"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeSavingsPlansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Names (ARN) of the Savings Plans.
    member savings_plan_arns : ::Array(::String), "savingsPlanArns"

    # The IDs of the Savings Plans.
    member savings_plan_ids : ::Array(::String), "savingsPlanIds"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return with a single call. To
    # retrieve additional results, make another call with the returned token
    # value.
    member max_results : ::Int32, "maxResults"

    # The current states of the Savings Plans.
    member states : ::Array((AWS::SavingsPlans::SavingsPlanState | ::String)), "states", converter: ::JSON::ArrayConverter(AWS::SavingsPlans::Converters::SavingsPlanState)

    # The filters.
    member filters : ::Array(AWS::SavingsPlans::SavingsPlanFilter), "filters"

    define_shape_methods
  end

  class DescribeSavingsPlansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the Savings Plans.
    member savings_plans : ::Array(AWS::SavingsPlans::SavingsPlan), "savingsPlans"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Information about a Savings Plan offering.
  class ParentSavingsPlanOffering
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the offering.
    member offering_id : ::String, "offeringId"

    # The payment option.
    member payment_option : (AWS::SavingsPlans::SavingsPlanPaymentOption | ::String), "paymentOption", converter: AWS::SavingsPlans::Converters::SavingsPlanPaymentOption

    # The plan type.
    member plan_type : (AWS::SavingsPlans::SavingsPlanType | ::String), "planType", converter: AWS::SavingsPlans::Converters::SavingsPlanType

    # The duration, in seconds.
    member duration_seconds : ::Int64, "durationSeconds", default: 0_i64

    # The currency.
    member currency : (AWS::SavingsPlans::CurrencyCode | ::String), "currency", converter: AWS::SavingsPlans::Converters::CurrencyCode

    # The description.
    member plan_description : ::String, "planDescription"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class ReturnSavingsPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Savings Plan.
    member savings_plan_id : ::String, "savingsPlanId", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ReturnSavingsPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Savings Plan.
    member savings_plan_id : ::String, "savingsPlanId"

    define_shape_methods
  end

  # Information about a Savings Plan.
  class SavingsPlan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the offering.
    member offering_id : ::String, "offeringId"

    # The ID of the Savings Plan.
    member savings_plan_id : ::String, "savingsPlanId"

    # The Amazon Resource Name (ARN) of the Savings Plan.
    member savings_plan_arn : ::String, "savingsPlanArn"

    # The description.
    member description : ::String, "description"

    # The start time.
    member start : ::String, "start"

    # The end time.
    member end_ : ::String, "end"

    # The current state.
    member state : (AWS::SavingsPlans::SavingsPlanState | ::String), "state", converter: AWS::SavingsPlans::Converters::SavingsPlanState

    # The Amazon Web Services Region.
    member region : ::String, "region"

    # The EC2 instance family.
    member ec2_instance_family : ::String, "ec2InstanceFamily"

    # The plan type.
    member savings_plan_type : (AWS::SavingsPlans::SavingsPlanType | ::String), "savingsPlanType", converter: AWS::SavingsPlans::Converters::SavingsPlanType

    # The payment option.
    member payment_option : (AWS::SavingsPlans::SavingsPlanPaymentOption | ::String), "paymentOption", converter: AWS::SavingsPlans::Converters::SavingsPlanPaymentOption

    # The product types.
    member product_types : ::Array((AWS::SavingsPlans::SavingsPlanProductType | ::String)), "productTypes", converter: ::JSON::ArrayConverter(AWS::SavingsPlans::Converters::SavingsPlanProductType)

    # The currency.
    member currency : (AWS::SavingsPlans::CurrencyCode | ::String), "currency", converter: AWS::SavingsPlans::Converters::CurrencyCode

    # The hourly commitment amount in the specified currency.
    member commitment : ::String, "commitment"

    # The up-front payment amount.
    member upfront_payment_amount : ::String, "upfrontPaymentAmount"

    # The recurring payment amount.
    member recurring_payment_amount : ::String, "recurringPaymentAmount"

    # The duration of the term, in seconds.
    member term_duration_in_seconds : ::Int64, "termDurationInSeconds", default: 0_i64

    # One or more tags.
    member tags : ::Hash(::String, ::String), "tags"

    # The time until when a return for the Savings Plan can be requested. If
    # the Savings Plan is not returnable, the field reflects the Savings
    # Plans start time.
    member returnable_until : ::String, "returnableUntil"

    define_shape_methods
  end

  # Information about a Savings Plan filter.
  class SavingsPlanFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter name.
    member name : (AWS::SavingsPlans::SavingsPlansFilterName | ::String), "name", converter: AWS::SavingsPlans::Converters::SavingsPlansFilterName

    # The filter value.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # Information about a Savings Plan offering.
  class SavingsPlanOffering
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the offering.
    member offering_id : ::String, "offeringId"

    # The product type.
    member product_types : ::Array((AWS::SavingsPlans::SavingsPlanProductType | ::String)), "productTypes", converter: ::JSON::ArrayConverter(AWS::SavingsPlans::Converters::SavingsPlanProductType)

    # The plan type.
    member plan_type : (AWS::SavingsPlans::SavingsPlanType | ::String), "planType", converter: AWS::SavingsPlans::Converters::SavingsPlanType

    # The description.
    member description : ::String, "description"

    # The payment option.
    member payment_option : (AWS::SavingsPlans::SavingsPlanPaymentOption | ::String), "paymentOption", converter: AWS::SavingsPlans::Converters::SavingsPlanPaymentOption

    # The duration, in seconds.
    member duration_seconds : ::Int64, "durationSeconds", default: 0_i64

    # The currency.
    member currency : (AWS::SavingsPlans::CurrencyCode | ::String), "currency", converter: AWS::SavingsPlans::Converters::CurrencyCode

    # The service.
    member service_code : ::String, "serviceCode"

    # The usage details of the line item in the billing report.
    member usage_type : ::String, "usageType"

    # The specific Amazon Web Services operation for the line item in the
    # billing report.
    member operation : ::String, "operation"

    # The properties.
    member properties : ::Array(AWS::SavingsPlans::SavingsPlanOfferingProperty), "properties"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SavingsPlans::SavingsPlanOfferingFilterAttribute, SavingsPlanOfferingFilterAttribute,
    {Region, "region", ""},
    {InstanceFamily, "instanceFamily", ""},
  )

  # Information about a Savings Plan offering filter.
  class SavingsPlanOfferingFilterElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter name.
    member name : (AWS::SavingsPlans::SavingsPlanOfferingFilterAttribute | ::String), "name", converter: AWS::SavingsPlans::Converters::SavingsPlanOfferingFilterAttribute

    # The filter values.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # Information about a Savings Plan offering property.
  class SavingsPlanOfferingProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The property name.
    member name : (AWS::SavingsPlans::SavingsPlanOfferingPropertyKey | ::String), "name", converter: AWS::SavingsPlans::Converters::SavingsPlanOfferingPropertyKey

    # The property value.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SavingsPlans::SavingsPlanOfferingPropertyKey, SavingsPlanOfferingPropertyKey,
    {Region, "region", ""},
    {InstanceFamily, "instanceFamily", ""},
  )

  # Information about a Savings Plan offering rate.
  class SavingsPlanOfferingRate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Savings Plan offering.
    member savings_plan_offering : AWS::SavingsPlans::ParentSavingsPlanOffering, "savingsPlanOffering"

    # The Savings Plan rate.
    member rate : ::String, "rate"

    # The unit.
    member unit : (AWS::SavingsPlans::SavingsPlanRateUnit | ::String), "unit", converter: AWS::SavingsPlans::Converters::SavingsPlanRateUnit

    # The product type.
    member product_type : (AWS::SavingsPlans::SavingsPlanProductType | ::String), "productType", converter: AWS::SavingsPlans::Converters::SavingsPlanProductType

    # The service.
    member service_code : (AWS::SavingsPlans::SavingsPlanRateServiceCode | ::String), "serviceCode", converter: AWS::SavingsPlans::Converters::SavingsPlanRateServiceCode

    # The usage details of the line item in the billing report.
    member usage_type : ::String, "usageType"

    # The specific Amazon Web Services operation for the line item in the
    # billing report.
    member operation : ::String, "operation"

    # The properties.
    member properties : ::Array(AWS::SavingsPlans::SavingsPlanOfferingRateProperty), "properties"

    define_shape_methods
  end

  # Information about a Savings Plan offering rate filter.
  class SavingsPlanOfferingRateFilterElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter name.
    member name : (AWS::SavingsPlans::SavingsPlanRateFilterAttribute | ::String), "name", converter: AWS::SavingsPlans::Converters::SavingsPlanRateFilterAttribute

    # The filter values.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # Information about a Savings Plan offering rate property.
  class SavingsPlanOfferingRateProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The property name.
    member name : ::String, "name"

    # The property value.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SavingsPlans::SavingsPlanPaymentOption, SavingsPlanPaymentOption,
    {AllUpfront, "All Upfront", ""},
    {PartialUpfront, "Partial Upfront", ""},
    {NoUpfront, "No Upfront", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SavingsPlans::SavingsPlanProductType, SavingsPlanProductType,
    {Ec2, "EC2", ""},
    {Fargate, "Fargate", ""},
    {Lambda, "Lambda", ""},
    {Sagemaker, "SageMaker", ""},
    {Rds, "RDS", ""},
    {Dsql, "DSQL", ""},
    {Dynamodb, "DynamoDB", ""},
    {Elasticache, "ElastiCache", ""},
    {Docdb, "DocDB", ""},
    {Neptune, "Neptune", ""},
    {Timestream, "Timestream", ""},
    {Keyspaces, "Keyspaces", ""},
    {Dms, "DMS", ""},
    {Opensearch, "OpenSearch", ""},
  )

  # Information about a Savings Plan rate.
  class SavingsPlanRate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rate.
    member rate : ::String, "rate"

    # The currency.
    member currency : (AWS::SavingsPlans::CurrencyCode | ::String), "currency", converter: AWS::SavingsPlans::Converters::CurrencyCode

    # The unit.
    member unit : (AWS::SavingsPlans::SavingsPlanRateUnit | ::String), "unit", converter: AWS::SavingsPlans::Converters::SavingsPlanRateUnit

    # The product type.
    member product_type : (AWS::SavingsPlans::SavingsPlanProductType | ::String), "productType", converter: AWS::SavingsPlans::Converters::SavingsPlanProductType

    # The service.
    member service_code : (AWS::SavingsPlans::SavingsPlanRateServiceCode | ::String), "serviceCode", converter: AWS::SavingsPlans::Converters::SavingsPlanRateServiceCode

    # The usage details of the line item in the billing report.
    member usage_type : ::String, "usageType"

    # The specific Amazon Web Services operation for the line item in the
    # billing report.
    member operation : ::String, "operation"

    # The properties.
    member properties : ::Array(AWS::SavingsPlans::SavingsPlanRateProperty), "properties"

    define_shape_methods
  end

  # Information about a Savings Plan rate filter.
  class SavingsPlanRateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter name.
    member name : (AWS::SavingsPlans::SavingsPlanRateFilterName | ::String), "name", converter: AWS::SavingsPlans::Converters::SavingsPlanRateFilterName

    # The filter values.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SavingsPlans::SavingsPlanRateFilterAttribute, SavingsPlanRateFilterAttribute,
    {Region, "region", ""},
    {InstanceFamily, "instanceFamily", ""},
    {InstanceType, "instanceType", ""},
    {ProductDescription, "productDescription", ""},
    {Tenancy, "tenancy", ""},
    {ProductId, "productId", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SavingsPlans::SavingsPlanRateFilterName, SavingsPlanRateFilterName,
    {Region, "region", ""},
    {InstanceType, "instanceType", ""},
    {ProductDescription, "productDescription", ""},
    {Tenancy, "tenancy", ""},
    {ProductType, "productType", ""},
    {ServiceCode, "serviceCode", ""},
    {UsageType, "usageType", ""},
    {Operation, "operation", ""},
  )

  # Information about a Savings Plan rate property.
  class SavingsPlanRateProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The property name.
    member name : (AWS::SavingsPlans::SavingsPlanRatePropertyKey | ::String), "name", converter: AWS::SavingsPlans::Converters::SavingsPlanRatePropertyKey

    # The property value.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SavingsPlans::SavingsPlanRatePropertyKey, SavingsPlanRatePropertyKey,
    {Region, "region", ""},
    {InstanceType, "instanceType", ""},
    {InstanceFamily, "instanceFamily", ""},
    {ProductDescription, "productDescription", ""},
    {Tenancy, "tenancy", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SavingsPlans::SavingsPlanRateServiceCode, SavingsPlanRateServiceCode,
    {Ec2, "AmazonEC2", ""},
    {Fargate, "AmazonECS", ""},
    {FargateEks, "AmazonEKS", ""},
    {Lambda, "AWSLambda", ""},
    {Sagemaker, "AmazonSageMaker", ""},
    {Rds, "AmazonRDS", ""},
    {Aurora, "AuroraDSQL", ""},
    {Dynamodb, "AmazonDynamoDB", ""},
    {Elasticache, "AmazonElastiCache", ""},
    {Docdb, "AmazonDocDB", ""},
    {Neptune, "AmazonNeptune", ""},
    {Timestream, "AmazonTimestream", ""},
    {Mcs, "AmazonMCS", ""},
    {Dms, "AWSDatabaseMigrationSvc", ""},
    {Es, "AmazonES", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SavingsPlans::SavingsPlanRateUnit, SavingsPlanRateUnit,
    {Hours, "Hrs", ""},
    {LambdaGbSecond, "Lambda-GB-Second", ""},
    {Request, "Request", ""},
    {AcuHr, "ACU-Hr", ""},
    {ReadRequestUnits, "ReadRequestUnits", ""},
    {WriteRequestUnits, "WriteRequestUnits", ""},
    {ReadCapacityUnitHrs, "ReadCapacityUnit-Hrs", ""},
    {WriteCapacityUnitHrs, "WriteCapacityUnit-Hrs", ""},
    {ReplicatedWriteRequestUnits, "ReplicatedWriteRequestUnits", ""},
    {ReplicatedWriteCapacityUnitHrs, "ReplicatedWriteCapacityUnit-Hrs", ""},
    {GbHours, "GB-Hours", ""},
    {Dpu, "DPU", ""},
    {ElastiCacheProcessingUnit, "ElastiCacheProcessingUnit", ""},
    {DcuHr, "DCU-Hr", ""},
    {NcuHr, "NCU-hr", ""},
    {OcuHrs, "OCU-hours", ""},
    {Jobs, "Jobs", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SavingsPlans::SavingsPlanState, SavingsPlanState,
    {PaymentPending, "payment-pending", ""},
    {PaymentFailed, "payment-failed", ""},
    {Active, "active", ""},
    {Retired, "retired", ""},
    {Queued, "queued", ""},
    {QueuedDeleted, "queued-deleted", ""},
    {PendingReturn, "pending-return", ""},
    {Returned, "returned", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SavingsPlans::SavingsPlanType, SavingsPlanType,
    {Compute, "Compute", ""},
    {Ec2Instance, "EC2Instance", ""},
    {Sagemaker, "SageMaker", ""},
    {Database, "Database", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SavingsPlans::SavingsPlansFilterName, SavingsPlansFilterName,
    {Region, "region", ""},
    {Ec2InstanceFamily, "ec2-instance-family", ""},
    {Commitment, "commitment", ""},
    {Upfront, "upfront", ""},
    {Term, "term", ""},
    {SavingsPlanType, "savings-plan-type", ""},
    {PaymentOption, "payment-option", ""},
    {Start, "start", ""},
    {End, "end", ""},
    {InstanceFamily, "instance-family", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # A service quota has been exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # One or more tags. For example, { "tags": {"key1":"value1",
    # "key2":"value2"} }.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tag keys.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # One of the input parameters is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
