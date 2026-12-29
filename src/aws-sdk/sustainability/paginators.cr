module AWS::Sustainability::Paginators
  class GetEstimatedCarbonEmissions
    include ::Iterator(::AWS::Sustainability::GetEstimatedCarbonEmissionsResponse)

    @input : ::AWS::Sustainability::GetEstimatedCarbonEmissionsRequest

    def initialize(@client : ::AWS::Sustainability::Client, input : ::AWS::Sustainability::GetEstimatedCarbonEmissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_estimated_carbon_emissions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class GetEstimatedCarbonEmissionsDimensionValues
    include ::Iterator(::AWS::Sustainability::GetEstimatedCarbonEmissionsDimensionValuesResponse)

    @input : ::AWS::Sustainability::GetEstimatedCarbonEmissionsDimensionValuesRequest

    def initialize(@client : ::AWS::Sustainability::Client, input : ::AWS::Sustainability::GetEstimatedCarbonEmissionsDimensionValuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_estimated_carbon_emissions_dimension_values(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class GetEstimatedWaterAllocation
    include ::Iterator(::AWS::Sustainability::GetEstimatedWaterAllocationResponse)

    @input : ::AWS::Sustainability::GetEstimatedWaterAllocationRequest

    def initialize(@client : ::AWS::Sustainability::Client, input : ::AWS::Sustainability::GetEstimatedWaterAllocationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_estimated_water_allocation(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class GetEstimatedWaterAllocationDimensionValues
    include ::Iterator(::AWS::Sustainability::GetEstimatedWaterAllocationDimensionValuesResponse)

    @input : ::AWS::Sustainability::GetEstimatedWaterAllocationDimensionValuesRequest

    def initialize(@client : ::AWS::Sustainability::Client, input : ::AWS::Sustainability::GetEstimatedWaterAllocationDimensionValuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_estimated_water_allocation_dimension_values(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end
end

class AWS::Sustainability::GetEstimatedCarbonEmissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Sustainability::GetEstimatedCarbonEmissionsDimensionValuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Sustainability::GetEstimatedWaterAllocationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Sustainability::GetEstimatedWaterAllocationDimensionValuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
