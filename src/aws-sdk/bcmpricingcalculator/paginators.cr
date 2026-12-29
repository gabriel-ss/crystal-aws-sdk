module AWS::BCMPricingCalculator::Paginators
  class ListBillEstimates
    include ::Iterator(::AWS::BCMPricingCalculator::ListBillEstimatesResponse)

    @input : ::AWS::BCMPricingCalculator::ListBillEstimatesRequest

    def initialize(@client : ::AWS::BCMPricingCalculator::Client, input : ::AWS::BCMPricingCalculator::ListBillEstimatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bill_estimates(@input)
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

  class ListBillEstimateCommitments
    include ::Iterator(::AWS::BCMPricingCalculator::ListBillEstimateCommitmentsResponse)

    @input : ::AWS::BCMPricingCalculator::ListBillEstimateCommitmentsRequest

    def initialize(@client : ::AWS::BCMPricingCalculator::Client, input : ::AWS::BCMPricingCalculator::ListBillEstimateCommitmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bill_estimate_commitments(@input)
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

  class ListBillEstimateInputCommitmentModifications
    include ::Iterator(::AWS::BCMPricingCalculator::ListBillEstimateInputCommitmentModificationsResponse)

    @input : ::AWS::BCMPricingCalculator::ListBillEstimateInputCommitmentModificationsRequest

    def initialize(@client : ::AWS::BCMPricingCalculator::Client, input : ::AWS::BCMPricingCalculator::ListBillEstimateInputCommitmentModificationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bill_estimate_input_commitment_modifications(@input)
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

  class ListBillEstimateInputUsageModifications
    include ::Iterator(::AWS::BCMPricingCalculator::ListBillEstimateInputUsageModificationsResponse)

    @input : ::AWS::BCMPricingCalculator::ListBillEstimateInputUsageModificationsRequest

    def initialize(@client : ::AWS::BCMPricingCalculator::Client, input : ::AWS::BCMPricingCalculator::ListBillEstimateInputUsageModificationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bill_estimate_input_usage_modifications(@input)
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

  class ListBillEstimateLineItems
    include ::Iterator(::AWS::BCMPricingCalculator::ListBillEstimateLineItemsResponse)

    @input : ::AWS::BCMPricingCalculator::ListBillEstimateLineItemsRequest

    def initialize(@client : ::AWS::BCMPricingCalculator::Client, input : ::AWS::BCMPricingCalculator::ListBillEstimateLineItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bill_estimate_line_items(@input)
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

  class ListBillScenarios
    include ::Iterator(::AWS::BCMPricingCalculator::ListBillScenariosResponse)

    @input : ::AWS::BCMPricingCalculator::ListBillScenariosRequest

    def initialize(@client : ::AWS::BCMPricingCalculator::Client, input : ::AWS::BCMPricingCalculator::ListBillScenariosRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bill_scenarios(@input)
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

  class ListBillScenarioCommitmentModifications
    include ::Iterator(::AWS::BCMPricingCalculator::ListBillScenarioCommitmentModificationsResponse)

    @input : ::AWS::BCMPricingCalculator::ListBillScenarioCommitmentModificationsRequest

    def initialize(@client : ::AWS::BCMPricingCalculator::Client, input : ::AWS::BCMPricingCalculator::ListBillScenarioCommitmentModificationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bill_scenario_commitment_modifications(@input)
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

  class ListBillScenarioUsageModifications
    include ::Iterator(::AWS::BCMPricingCalculator::ListBillScenarioUsageModificationsResponse)

    @input : ::AWS::BCMPricingCalculator::ListBillScenarioUsageModificationsRequest

    def initialize(@client : ::AWS::BCMPricingCalculator::Client, input : ::AWS::BCMPricingCalculator::ListBillScenarioUsageModificationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bill_scenario_usage_modifications(@input)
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

  class ListWorkloadEstimates
    include ::Iterator(::AWS::BCMPricingCalculator::ListWorkloadEstimatesResponse)

    @input : ::AWS::BCMPricingCalculator::ListWorkloadEstimatesRequest

    def initialize(@client : ::AWS::BCMPricingCalculator::Client, input : ::AWS::BCMPricingCalculator::ListWorkloadEstimatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workload_estimates(@input)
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

  class ListWorkloadEstimateUsage
    include ::Iterator(::AWS::BCMPricingCalculator::ListWorkloadEstimateUsageResponse)

    @input : ::AWS::BCMPricingCalculator::ListWorkloadEstimateUsageRequest

    def initialize(@client : ::AWS::BCMPricingCalculator::Client, input : ::AWS::BCMPricingCalculator::ListWorkloadEstimateUsageRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workload_estimate_usage(@input)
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

class AWS::BCMPricingCalculator::ListBillEstimatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BCMPricingCalculator::ListBillEstimateCommitmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BCMPricingCalculator::ListBillEstimateInputCommitmentModificationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BCMPricingCalculator::ListBillEstimateInputUsageModificationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BCMPricingCalculator::ListBillEstimateLineItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BCMPricingCalculator::ListBillScenariosRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BCMPricingCalculator::ListBillScenarioCommitmentModificationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BCMPricingCalculator::ListBillScenarioUsageModificationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BCMPricingCalculator::ListWorkloadEstimatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BCMPricingCalculator::ListWorkloadEstimateUsageRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
