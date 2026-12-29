module AWS::CostOptimizationHub::Paginators
  class ListEfficiencyMetrics
    include ::Iterator(::AWS::CostOptimizationHub::ListEfficiencyMetricsResponse)

    @input : ::AWS::CostOptimizationHub::ListEfficiencyMetricsRequest

    def initialize(@client : ::AWS::CostOptimizationHub::Client, input : ::AWS::CostOptimizationHub::ListEfficiencyMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_efficiency_metrics(@input)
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

  class ListEnrollmentStatuses
    include ::Iterator(::AWS::CostOptimizationHub::ListEnrollmentStatusesResponse)

    @input : ::AWS::CostOptimizationHub::ListEnrollmentStatusesRequest

    def initialize(@client : ::AWS::CostOptimizationHub::Client, input : ::AWS::CostOptimizationHub::ListEnrollmentStatusesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_enrollment_statuses(@input)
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

  class ListRecommendations
    include ::Iterator(::AWS::CostOptimizationHub::ListRecommendationsResponse)

    @input : ::AWS::CostOptimizationHub::ListRecommendationsRequest

    def initialize(@client : ::AWS::CostOptimizationHub::Client, input : ::AWS::CostOptimizationHub::ListRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommendations(@input)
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

  class ListRecommendationSummaries
    include ::Iterator(::AWS::CostOptimizationHub::ListRecommendationSummariesResponse)

    @input : ::AWS::CostOptimizationHub::ListRecommendationSummariesRequest

    def initialize(@client : ::AWS::CostOptimizationHub::Client, input : ::AWS::CostOptimizationHub::ListRecommendationSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommendation_summaries(@input)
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

class AWS::CostOptimizationHub::ListEfficiencyMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CostOptimizationHub::ListEnrollmentStatusesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CostOptimizationHub::ListRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CostOptimizationHub::ListRecommendationSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
