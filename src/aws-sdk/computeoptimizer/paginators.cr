module AWS::ComputeOptimizer::Paginators
  class DescribeRecommendationExportJobs
    include ::Iterator(::AWS::ComputeOptimizer::DescribeRecommendationExportJobsResponse)

    @input : ::AWS::ComputeOptimizer::DescribeRecommendationExportJobsRequest

    def initialize(@client : ::AWS::ComputeOptimizer::Client, input : ::AWS::ComputeOptimizer::DescribeRecommendationExportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_recommendation_export_jobs(@input)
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

  class GetEnrollmentStatusesForOrganization
    include ::Iterator(::AWS::ComputeOptimizer::GetEnrollmentStatusesForOrganizationResponse)

    @input : ::AWS::ComputeOptimizer::GetEnrollmentStatusesForOrganizationRequest

    def initialize(@client : ::AWS::ComputeOptimizer::Client, input : ::AWS::ComputeOptimizer::GetEnrollmentStatusesForOrganizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_enrollment_statuses_for_organization(@input)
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

  class GetLambdaFunctionRecommendations
    include ::Iterator(::AWS::ComputeOptimizer::GetLambdaFunctionRecommendationsResponse)

    @input : ::AWS::ComputeOptimizer::GetLambdaFunctionRecommendationsRequest

    def initialize(@client : ::AWS::ComputeOptimizer::Client, input : ::AWS::ComputeOptimizer::GetLambdaFunctionRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_lambda_function_recommendations(@input)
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

  class GetRecommendationPreferences
    include ::Iterator(::AWS::ComputeOptimizer::GetRecommendationPreferencesResponse)

    @input : ::AWS::ComputeOptimizer::GetRecommendationPreferencesRequest

    def initialize(@client : ::AWS::ComputeOptimizer::Client, input : ::AWS::ComputeOptimizer::GetRecommendationPreferencesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_recommendation_preferences(@input)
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

  class GetRecommendationSummaries
    include ::Iterator(::AWS::ComputeOptimizer::GetRecommendationSummariesResponse)

    @input : ::AWS::ComputeOptimizer::GetRecommendationSummariesRequest

    def initialize(@client : ::AWS::ComputeOptimizer::Client, input : ::AWS::ComputeOptimizer::GetRecommendationSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_recommendation_summaries(@input)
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

class AWS::ComputeOptimizer::DescribeRecommendationExportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ComputeOptimizer::GetEnrollmentStatusesForOrganizationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ComputeOptimizer::GetLambdaFunctionRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ComputeOptimizer::GetRecommendationPreferencesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ComputeOptimizer::GetRecommendationSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
