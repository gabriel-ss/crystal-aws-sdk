module AWS::PI::Paginators
  class DescribeDimensionKeys
    include ::Iterator(::AWS::PI::DescribeDimensionKeysResponse)

    @input : ::AWS::PI::DescribeDimensionKeysRequest

    def initialize(@client : ::AWS::PI::Client, input : ::AWS::PI::DescribeDimensionKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_dimension_keys(@input)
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

  class GetResourceMetrics
    include ::Iterator(::AWS::PI::GetResourceMetricsResponse)

    @input : ::AWS::PI::GetResourceMetricsRequest

    def initialize(@client : ::AWS::PI::Client, input : ::AWS::PI::GetResourceMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_resource_metrics(@input)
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

  class ListAvailableResourceDimensions
    include ::Iterator(::AWS::PI::ListAvailableResourceDimensionsResponse)

    @input : ::AWS::PI::ListAvailableResourceDimensionsRequest

    def initialize(@client : ::AWS::PI::Client, input : ::AWS::PI::ListAvailableResourceDimensionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_available_resource_dimensions(@input)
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

  class ListAvailableResourceMetrics
    include ::Iterator(::AWS::PI::ListAvailableResourceMetricsResponse)

    @input : ::AWS::PI::ListAvailableResourceMetricsRequest

    def initialize(@client : ::AWS::PI::Client, input : ::AWS::PI::ListAvailableResourceMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_available_resource_metrics(@input)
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

  class ListPerformanceAnalysisReportRecommendations
    include ::Iterator(::AWS::PI::ListPerformanceAnalysisReportRecommendationsResponse)

    @input : ::AWS::PI::ListPerformanceAnalysisReportRecommendationsRequest

    def initialize(@client : ::AWS::PI::Client, input : ::AWS::PI::ListPerformanceAnalysisReportRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_performance_analysis_report_recommendations(@input)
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

  class ListPerformanceAnalysisReports
    include ::Iterator(::AWS::PI::ListPerformanceAnalysisReportsResponse)

    @input : ::AWS::PI::ListPerformanceAnalysisReportsRequest

    def initialize(@client : ::AWS::PI::Client, input : ::AWS::PI::ListPerformanceAnalysisReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_performance_analysis_reports(@input)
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

class AWS::PI::DescribeDimensionKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PI::GetResourceMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PI::ListAvailableResourceDimensionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PI::ListAvailableResourceMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PI::ListPerformanceAnalysisReportRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PI::ListPerformanceAnalysisReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
