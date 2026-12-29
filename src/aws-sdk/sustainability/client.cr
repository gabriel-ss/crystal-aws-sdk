require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Sustainability
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "sustainability", sdk_id: "Sustainability")
    end

    private RETRYABLE_ERRORS_GETESTIMATEDCARBONEMISSIONS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETESTIMATEDCARBONEMISSIONSDIMENSIONVALUES = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETESTIMATEDWATERALLOCATION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETESTIMATEDWATERALLOCATIONDIMENSIONVALUES = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # Returns estimated carbon emission values based on customer grouping
    # and filtering parameters. We recommend using pagination to ensure that
    # the operation returns quickly and successfully.
    rest_operation get_estimated_carbon_emissions, "GetEstimatedCarbonEmissions", ::AWS::Sustainability::GetEstimatedCarbonEmissionsRequest, ::AWS::Sustainability::GetEstimatedCarbonEmissionsResponse, "POST", "/v1/estimated-carbon-emissions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETESTIMATEDCARBONEMISSIONS}

    # Returns the possible dimension values available for a customer's
    # account. We recommend using pagination to ensure that the operation
    # returns quickly and successfully.
    rest_operation get_estimated_carbon_emissions_dimension_values, "GetEstimatedCarbonEmissionsDimensionValues", ::AWS::Sustainability::GetEstimatedCarbonEmissionsDimensionValuesRequest, ::AWS::Sustainability::GetEstimatedCarbonEmissionsDimensionValuesResponse, "POST", "/v1/estimated-carbon-emissions-dimension-values",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETESTIMATEDCARBONEMISSIONSDIMENSIONVALUES}

    # Returns estimated water allocation values based on customer grouping
    # and filtering parameters. We recommend using pagination to ensure that
    # the operation returns quickly and successfully.
    rest_operation get_estimated_water_allocation, "GetEstimatedWaterAllocation", ::AWS::Sustainability::GetEstimatedWaterAllocationRequest, ::AWS::Sustainability::GetEstimatedWaterAllocationResponse, "POST", "/v1/estimated-water-allocation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETESTIMATEDWATERALLOCATION}

    # Returns the possible dimension values available for a customer's
    # account. We recommend using pagination to ensure that the operation
    # returns quickly and successfully.
    rest_operation get_estimated_water_allocation_dimension_values, "GetEstimatedWaterAllocationDimensionValues", ::AWS::Sustainability::GetEstimatedWaterAllocationDimensionValuesRequest, ::AWS::Sustainability::GetEstimatedWaterAllocationDimensionValuesResponse, "POST", "/v1/estimated-water-allocation-dimension-values",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETESTIMATEDWATERALLOCATIONDIMENSIONVALUES}

    def get_estimated_carbon_emissions_pages(input : GetEstimatedCarbonEmissionsRequest) : ::Iterator(GetEstimatedCarbonEmissionsResponse)
      Paginators::GetEstimatedCarbonEmissions.new(self, input)
    end

    define_kwargs_overload(:get_estimated_carbon_emissions_pages, GetEstimatedCarbonEmissionsRequest, ::Iterator(GetEstimatedCarbonEmissionsResponse))

    def get_estimated_carbon_emissions_each_item(input : GetEstimatedCarbonEmissionsRequest) : ::Iterator(EstimatedCarbonEmissions)
      get_estimated_carbon_emissions_pages(input).flat_map do |page|
        page.results || ::Array(EstimatedCarbonEmissions?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_estimated_carbon_emissions_each_item, GetEstimatedCarbonEmissionsRequest, ::Iterator(EstimatedCarbonEmissions))

    def get_estimated_carbon_emissions_dimension_values_pages(input : GetEstimatedCarbonEmissionsDimensionValuesRequest) : ::Iterator(GetEstimatedCarbonEmissionsDimensionValuesResponse)
      Paginators::GetEstimatedCarbonEmissionsDimensionValues.new(self, input)
    end

    define_kwargs_overload(:get_estimated_carbon_emissions_dimension_values_pages, GetEstimatedCarbonEmissionsDimensionValuesRequest, ::Iterator(GetEstimatedCarbonEmissionsDimensionValuesResponse))

    def get_estimated_carbon_emissions_dimension_values_each_item(input : GetEstimatedCarbonEmissionsDimensionValuesRequest) : ::Iterator(DimensionEntry)
      get_estimated_carbon_emissions_dimension_values_pages(input).flat_map do |page|
        page.results || ::Array(DimensionEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_estimated_carbon_emissions_dimension_values_each_item, GetEstimatedCarbonEmissionsDimensionValuesRequest, ::Iterator(DimensionEntry))

    def get_estimated_water_allocation_pages(input : GetEstimatedWaterAllocationRequest) : ::Iterator(GetEstimatedWaterAllocationResponse)
      Paginators::GetEstimatedWaterAllocation.new(self, input)
    end

    define_kwargs_overload(:get_estimated_water_allocation_pages, GetEstimatedWaterAllocationRequest, ::Iterator(GetEstimatedWaterAllocationResponse))

    def get_estimated_water_allocation_each_item(input : GetEstimatedWaterAllocationRequest) : ::Iterator(EstimatedWaterAllocation)
      get_estimated_water_allocation_pages(input).flat_map do |page|
        page.results || ::Array(EstimatedWaterAllocation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_estimated_water_allocation_each_item, GetEstimatedWaterAllocationRequest, ::Iterator(EstimatedWaterAllocation))

    def get_estimated_water_allocation_dimension_values_pages(input : GetEstimatedWaterAllocationDimensionValuesRequest) : ::Iterator(GetEstimatedWaterAllocationDimensionValuesResponse)
      Paginators::GetEstimatedWaterAllocationDimensionValues.new(self, input)
    end

    define_kwargs_overload(:get_estimated_water_allocation_dimension_values_pages, GetEstimatedWaterAllocationDimensionValuesRequest, ::Iterator(GetEstimatedWaterAllocationDimensionValuesResponse))

    def get_estimated_water_allocation_dimension_values_each_item(input : GetEstimatedWaterAllocationDimensionValuesRequest) : ::Iterator(DimensionEntry)
      get_estimated_water_allocation_dimension_values_pages(input).flat_map do |page|
        page.results || ::Array(DimensionEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_estimated_water_allocation_dimension_values_each_item, GetEstimatedWaterAllocationDimensionValuesRequest, ::Iterator(DimensionEntry))
    OPERATIONS = {
      {name: :get_estimated_carbon_emissions, input: GetEstimatedCarbonEmissionsRequest, output: GetEstimatedCarbonEmissionsResponse, kind: :request},
      {name: :get_estimated_carbon_emissions_dimension_values, input: GetEstimatedCarbonEmissionsDimensionValuesRequest, output: GetEstimatedCarbonEmissionsDimensionValuesResponse, kind: :request},
      {name: :get_estimated_water_allocation, input: GetEstimatedWaterAllocationRequest, output: GetEstimatedWaterAllocationResponse, kind: :request},
      {name: :get_estimated_water_allocation_dimension_values, input: GetEstimatedWaterAllocationDimensionValuesRequest, output: GetEstimatedWaterAllocationDimensionValuesResponse, kind: :request},
    }
  end
end
