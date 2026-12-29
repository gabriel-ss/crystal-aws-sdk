require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Sustainability
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Specifies the dimensions available for grouping and filtering
  # environmental impact data.
  ::AWS::Core.define_aws_enum(::AWS::Sustainability::Dimension, Dimension,
    {UsageAccountId, "USAGE_ACCOUNT_ID", "The account ID whose Amazon Web Services usage is associated with the\nestimated environmental impact data."},
    {Region, "REGION", "The geographical area containing data center clusters where Amazon Web\nServices services are hosted."},
    {Service, "SERVICE", "The cloud computing product and solution offered by Amazon Web Services."},
  )

  # Represents a dimension and its corresponding value.
  class DimensionEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The dimension type that categorizes this entry.
    member dimension : (AWS::Sustainability::Dimension | ::String), "Dimension", converter: AWS::Sustainability::Converters::Dimension, required: true

    # **Required.**
    # The value for the specified dimension. Valid values vary based on the
    # dimension type (e.g., `us-east-1` for the `REGION` dimension,
    # `AmazonEC2` for the `SERVICE` dimension).
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Represents a carbon emissions quantity with its value and unit of
  # measurement.
  class Emissions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The numeric value of the emissions quantity.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The unit of measurement for the emissions value.
    member unit : (AWS::Sustainability::EmissionsUnit | ::String), "Unit", converter: AWS::Sustainability::Converters::EmissionsUnit, required: true

    define_shape_methods
  end

  # Specifies the types of carbon emissions calculations available.
  ::AWS::Core.define_aws_enum(::AWS::Sustainability::EmissionsType, EmissionsType,
    {TotalLbmCarbonEmissions, "TOTAL_LBM_CARBON_EMISSIONS", "Total direct, indirect, and value chain emissions, calculated using GHG\nProtocol's Location-based method (LBM)."},
    {TotalMbmCarbonEmissions, "TOTAL_MBM_CARBON_EMISSIONS", "Total direct, indirect, and value chain emissions, calculated using GHG\nProtocol's Market-based method (MBM)."},
    {TotalScope1CarbonEmissions, "TOTAL_SCOPE_1_CARBON_EMISSIONS", "Total direct emissions from Amazon Web Services owned or controlled\nsources."},
    {TotalScope2LbmCarbonEmissions, "TOTAL_SCOPE_2_LBM_CARBON_EMISSIONS", "Total indirect emissions from the production of purchased energy,\ncalculated using GHG Protocol's Location-based method (LBM)."},
    {TotalScope2MbmCarbonEmissions, "TOTAL_SCOPE_2_MBM_CARBON_EMISSIONS", "Total indirect emissions from the production of purchased energy,\ncalculated using GHG Protocol's Market-based method (MBM)."},
    {TotalScope3LbmCarbonEmissions, "TOTAL_SCOPE_3_LBM_CARBON_EMISSIONS", "Total value chain emissions, calculated using GHG Protocol's\nLocation-based method (LBM)."},
    {TotalScope3MbmCarbonEmissions, "TOTAL_SCOPE_3_MBM_CARBON_EMISSIONS", "Total value chain emissions, calculated using GHG Protocol's Market-based\nmethod (MBM)."},
  )

  # Specifies the unit of measurement for emissions.
  ::AWS::Core.define_aws_enum(::AWS::Sustainability::EmissionsUnit, EmissionsUnit,
    {MtCo2E, "MTCO2e", "Metric tons of carbon dioxide-equivalent (MTCO2e)."},
  )

  # Contains estimated carbon emissions data for a specific time period and
  # dimension grouping.
  class EstimatedCarbonEmissions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reporting period for emission values.
    member time_period : AWS::Sustainability::TimePeriod, "TimePeriod", required: true

    # **Required.**
    # The dimensions used to group emissions values.
    member dimensions_values : ::Hash((AWS::Sustainability::Dimension | ::String), ::String), "DimensionsValues", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Sustainability::Dimension, AWS::JSON::IdentityConverter(::String)), required: true

    # **Required.**
    # The semantic version-formatted string that indicates the methodology
    # version used to calculate the emission values.
    #
    # **Note:**
    #
    # The AWS Sustainability service reflects the most recent model version
    # for every month. You will not see two entries for the same month with
    # different `ModelVersion` values. To track the evolution of the
    # methodology and compare emission values from previous versions, we
    # recommend creating a [Data
    # Export](https://docs.aws.amazon.com/cur/latest/userguide/what-is-data-exports.html).
    member model_version : ::String, "ModelVersion", required: true

    # **Required.**
    # The emissions values for the requested emissions types.
    member emissions_values : ::Hash((AWS::Sustainability::EmissionsType | ::String), AWS::Sustainability::Emissions), "EmissionsValues", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Sustainability::EmissionsType, AWS::JSON::IdentityConverter(AWS::Sustainability::Emissions)), required: true

    define_shape_methods
  end

  # Contains estimated water allocation data for a specific time period and
  # dimension grouping.
  class EstimatedWaterAllocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reporting period for water allocation values.
    member time_period : AWS::Sustainability::TimePeriod, "TimePeriod", required: true

    # **Required.**
    # The dimensions used to group water allocation values.
    member dimensions_values : ::Hash((AWS::Sustainability::Dimension | ::String), ::String), "DimensionsValues", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Sustainability::Dimension, AWS::JSON::IdentityConverter(::String)), required: true

    # **Required.**
    # The semantic version-formatted string that indicates the methodology
    # version used to calculate the water allocation values.
    #
    # **Note:**
    #
    # The AWS Sustainability service reflects the most recent model version
    # for every month. You will not see two entries for the same month with
    # different `ModelVersion` values.
    member model_version : ::String, "ModelVersion", required: true

    # **Required.**
    # The allocation values for the requested water allocation types.
    member allocation_values : ::Hash((AWS::Sustainability::WaterAllocationType | ::String), AWS::Sustainability::WaterAllocation), "AllocationValues", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Sustainability::WaterAllocationType, AWS::JSON::IdentityConverter(AWS::Sustainability::WaterAllocation)), required: true

    define_shape_methods
  end

  # Filters environmental impact values by specific dimension values.
  class FilterExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters environmental impact values by specific dimension values.
    member dimensions : ::Hash((AWS::Sustainability::Dimension | ::String), ::Array(::String)), "Dimensions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Sustainability::Dimension, AWS::JSON::IdentityConverter(::Array(::String)))

    define_shape_methods
  end

  class GetEstimatedCarbonEmissionsDimensionValuesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The date range for fetching the dimension values. The range must
    # include the start date of a month for that month's dimensions to be
    # included in the response.
    member time_period : AWS::Sustainability::TimePeriod, "TimePeriod", required: true

    # **Required.**
    # The dimensions available for grouping estimated carbon emissions.
    member dimensions : ::Array((AWS::Sustainability::Dimension | ::String)), "Dimensions", converter: ::JSON::ArrayConverter(AWS::Sustainability::Converters::Dimension), required: true

    # The maximum number of results to return in a single call. Default is
    # 1000.
    member max_results : ::Int32, "MaxResults"

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetEstimatedCarbonEmissionsDimensionValuesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of possible dimensions over which the emissions data is
    # aggregated.
    member results : ::Array(AWS::Sustainability::DimensionEntry), "Results"

    # The pagination token indicating there are additional pages available.
    # You can use the token in a following request to fetch the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetEstimatedCarbonEmissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The date range for fetching estimated carbon emissions. The range must
    # include the start date of a month for that month's data to be included
    # in the response.
    member time_period : AWS::Sustainability::TimePeriod, "TimePeriod", required: true

    # The dimensions available for grouping estimated carbon emissions.
    member group_by : ::Array((AWS::Sustainability::Dimension | ::String)), "GroupBy", converter: ::JSON::ArrayConverter(AWS::Sustainability::Converters::Dimension)

    # The criteria for filtering estimated carbon emissions. To determine
    # which dimensions are available to be filtered by, you can first call
    # GetEstimatedCarbonEmissionsDimensionValues
    member filter_by : AWS::Sustainability::FilterExpression, "FilterBy"

    # The emission types to include in the results. If absent, returns
    # `TOTAL_LBM_CARBON_EMISSIONS` and `TOTAL_MBM_CARBON_EMISSIONS`
    # emissions types.
    member emissions_types : ::Array((AWS::Sustainability::EmissionsType | ::String)), "EmissionsTypes", converter: ::JSON::ArrayConverter(AWS::Sustainability::Converters::EmissionsType)

    # The time granularity for the results. If absent, uses `MONTHLY` time
    # granularity. The smallest supported granularity for carbon emissions
    # is `MONTHLY`.
    #
    # If requesting partial time periods, data will be returned based on the
    # smallest supported granularity. For example, requesting
    # `2025-04-01T00:00:00Z` to `2026-04-01T00:00:00Z` with
    # `YEARLY_CALENDAR` granularity will return the last 9 months for 2025
    # and the first 3 months of 2026.
    member granularity : (AWS::Sustainability::TimeGranularity | ::String), "Granularity", converter: AWS::Sustainability::Converters::TimeGranularity

    # Configuration for fiscal year calculations when using `YEARLY_FISCAL`
    # or `QUARTERLY_FISCAL` granularity.
    member granularity_configuration : AWS::Sustainability::GranularityConfiguration, "GranularityConfiguration"

    # The maximum number of results to return in a single call. Default is
    # 1000.
    member max_results : ::Int32, "MaxResults"

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetEstimatedCarbonEmissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The result of the requested inputs.
    member results : ::Array(AWS::Sustainability::EstimatedCarbonEmissions), "Results", required: true

    # The pagination token indicating there are additional pages available.
    # You can use the token in a following request to fetch the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetEstimatedWaterAllocationDimensionValuesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The date range for fetching the dimension values. The range must
    # include the start date of a year for that year's data to be included
    # in the response.
    member time_period : AWS::Sustainability::TimePeriod, "TimePeriod", required: true

    # **Required.**
    # The dimensions available for grouping estimated water allocation.
    member dimensions : ::Array((AWS::Sustainability::Dimension | ::String)), "Dimensions", converter: ::JSON::ArrayConverter(AWS::Sustainability::Converters::Dimension), required: true

    # The maximum number of results to return in a single call. Default is
    # 1000.
    member max_results : ::Int32, "MaxResults"

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetEstimatedWaterAllocationDimensionValuesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of possible dimensions over which the allocation data is
    # aggregated.
    member results : ::Array(AWS::Sustainability::DimensionEntry), "Results", required: true

    # The pagination token indicating there are additional pages available.
    # You can use the token in a following request to fetch the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetEstimatedWaterAllocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The date range for fetching estimated water allocation. The range must
    # include the start date of a year for that year's data to be included
    # in the response.
    member time_period : AWS::Sustainability::TimePeriod, "TimePeriod", required: true

    # The dimensions available for grouping estimated water allocation.
    member group_by : ::Array((AWS::Sustainability::Dimension | ::String)), "GroupBy", converter: ::JSON::ArrayConverter(AWS::Sustainability::Converters::Dimension)

    # The criteria for filtering estimated water allocation. To determine
    # which dimensions are available to be filtered by, you can first call
    # GetEstimatedWaterAllocationDimensionValues
    member filter_by : AWS::Sustainability::FilterExpression, "FilterBy"

    # The allocation types to include in the results. If absent, returns
    # `TOTAL_WATER_WITHDRAWALS` allocation types.
    member allocation_types : ::Array((AWS::Sustainability::WaterAllocationType | ::String)), "AllocationTypes", converter: ::JSON::ArrayConverter(AWS::Sustainability::Converters::WaterAllocationType)

    # The time granularity for the results. Only `YEARLY_CALENDAR` time
    # granularity is currently supported for water allocation. Defaults to
    # `YEARLY_CALENDAR` if absent.
    #
    # If requesting partial time periods, data will be returned based on the
    # smallest supported granularity. For example, requesting
    # `2025-04-01T00:00:00Z` to `2026-04-01T00:00:00Z` with
    # `YEARLY_CALENDAR` will return all the data for 2026 only.
    member granularity : (AWS::Sustainability::TimeGranularity | ::String), "Granularity", converter: AWS::Sustainability::Converters::TimeGranularity

    # The maximum number of results to return in a single call. Default is
    # 1000.
    member max_results : ::Int32, "MaxResults"

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetEstimatedWaterAllocationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The result of the requested inputs.
    member results : ::Array(AWS::Sustainability::EstimatedWaterAllocation), "Results", required: true

    # The pagination token indicating there are additional pages available.
    # You can use the token in a following request to fetch the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains configuration for the fiscal year granularities (e.g.,
  # `YEARLY_FISCAL`, `QUARTERLY_FISCAL`.
  class GranularityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The month (1-12) when the fiscal year begins. Used for `YEARLY_FISCAL`
    # and `QUARTERLY_FISCAL` granularity. Defaults to 1 (January).
    member fiscal_year_start_month : ::Int32, "FiscalYearStartMonth", default: 1

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error,
  # exception, or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Specifies the time period over which environmental impact data is
  # aggregated.
  ::AWS::Core.define_aws_enum(::AWS::Sustainability::TimeGranularity, TimeGranularity,
    {YearlyCalendar, "YEARLY_CALENDAR", "Environmental impact data aggregated over calendar year periods\n(January-December)."},
    {YearlyFiscal, "YEARLY_FISCAL", "Environmental impact data aggregated over fiscal year periods starting\nfrom the month specified in GranularityConfiguration.FiscalYearStartMonth."},
    {QuarterlyCalendar, "QUARTERLY_CALENDAR", "Environmental impact data aggregated over calendar quarter periods (Q1:\nJan-Mar, Q2: Apr-Jun, Q3: Jul-Sep, Q4: Oct-Dec)."},
    {QuarterlyFiscal, "QUARTERLY_FISCAL", "Environmental impact data aggregated over fiscal quarter periods based on\nthe fiscal year start month specified in\nGranularityConfiguration.FiscalYearStartMonth."},
    {Monthly, "MONTHLY", "Environmental impact data aggregated by calendar month."},
  )

  # Represents a duration of time defined by start and end timestamps.
  class TimePeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start (inclusive) of the time period. ISO-8601 formatted
    # timestamp, for example: `YYYY-MM-DDThh:mm:ss.sssZ`
    member start : ::Time, "Start", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The end (exclusive) of the time period. ISO-8601 formatted timestamp,
    # for example: `YYYY-MM-DDThh:mm:ss.sssZ`
    member end_ : ::Time, "End", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Represents a water allocation quantity with its value and unit of
  # measurement.
  class WaterAllocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The numeric value of the allocation quantity.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The unit of measurement for the allocation value.
    member unit : (AWS::Sustainability::WaterAllocationUnit | ::String), "Unit", converter: AWS::Sustainability::Converters::WaterAllocationUnit, required: true

    define_shape_methods
  end

  # Specifies the types of water allocation calculations available.
  ::AWS::Core.define_aws_enum(::AWS::Sustainability::WaterAllocationType, WaterAllocationType,
    {TotalWaterWithdrawals, "TOTAL_WATER_WITHDRAWALS", "Total water drawn from surface water, groundwater, seawater, or a third\nparty associated with Amazon Web Services account usage."},
  )

  # Specifies the unit of measurement for allocation.
  ::AWS::Core.define_aws_enum(::AWS::Sustainability::WaterAllocationUnit, WaterAllocationUnit,
    {CubicMeters, "m3", "Cubic meters of water."},
  )
end
