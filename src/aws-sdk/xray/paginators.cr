module AWS::XRay::Paginators
  class BatchGetTraces
    include ::Iterator(::AWS::XRay::BatchGetTracesResponse)

    @input : ::AWS::XRay::BatchGetTracesRequest

    def initialize(@client : ::AWS::XRay::Client, input : ::AWS::XRay::BatchGetTracesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.batch_get_traces(@input)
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

  class GetGroups
    include ::Iterator(::AWS::XRay::GetGroupsResponse)

    @input : ::AWS::XRay::GetGroupsRequest

    def initialize(@client : ::AWS::XRay::Client, input : ::AWS::XRay::GetGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_groups(@input)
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

  class GetInsightEvents
    include ::Iterator(::AWS::XRay::GetInsightEventsResponse)

    @input : ::AWS::XRay::GetInsightEventsRequest

    def initialize(@client : ::AWS::XRay::Client, input : ::AWS::XRay::GetInsightEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_insight_events(@input)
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

  class GetInsightSummaries
    include ::Iterator(::AWS::XRay::GetInsightSummariesResponse)

    @input : ::AWS::XRay::GetInsightSummariesRequest

    def initialize(@client : ::AWS::XRay::Client, input : ::AWS::XRay::GetInsightSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_insight_summaries(@input)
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

  class GetSamplingRules
    include ::Iterator(::AWS::XRay::GetSamplingRulesResponse)

    @input : ::AWS::XRay::GetSamplingRulesRequest

    def initialize(@client : ::AWS::XRay::Client, input : ::AWS::XRay::GetSamplingRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_sampling_rules(@input)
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

  class GetSamplingStatisticSummaries
    include ::Iterator(::AWS::XRay::GetSamplingStatisticSummariesResponse)

    @input : ::AWS::XRay::GetSamplingStatisticSummariesRequest

    def initialize(@client : ::AWS::XRay::Client, input : ::AWS::XRay::GetSamplingStatisticSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_sampling_statistic_summaries(@input)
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

  class GetServiceGraph
    include ::Iterator(::AWS::XRay::GetServiceGraphResponse)

    @input : ::AWS::XRay::GetServiceGraphRequest

    def initialize(@client : ::AWS::XRay::Client, input : ::AWS::XRay::GetServiceGraphRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_service_graph(@input)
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

  class GetTimeSeriesServiceStatistics
    include ::Iterator(::AWS::XRay::GetTimeSeriesServiceStatisticsResponse)

    @input : ::AWS::XRay::GetTimeSeriesServiceStatisticsRequest

    def initialize(@client : ::AWS::XRay::Client, input : ::AWS::XRay::GetTimeSeriesServiceStatisticsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_time_series_service_statistics(@input)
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

  class GetTraceGraph
    include ::Iterator(::AWS::XRay::GetTraceGraphResponse)

    @input : ::AWS::XRay::GetTraceGraphRequest

    def initialize(@client : ::AWS::XRay::Client, input : ::AWS::XRay::GetTraceGraphRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_trace_graph(@input)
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

  class GetTraceSummaries
    include ::Iterator(::AWS::XRay::GetTraceSummariesResponse)

    @input : ::AWS::XRay::GetTraceSummariesRequest

    def initialize(@client : ::AWS::XRay::Client, input : ::AWS::XRay::GetTraceSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_trace_summaries(@input)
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

  class ListResourcePolicies
    include ::Iterator(::AWS::XRay::ListResourcePoliciesResponse)

    @input : ::AWS::XRay::ListResourcePoliciesRequest

    def initialize(@client : ::AWS::XRay::Client, input : ::AWS::XRay::ListResourcePoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_policies(@input)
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

  class ListTagsForResource
    include ::Iterator(::AWS::XRay::ListTagsForResourceResponse)

    @input : ::AWS::XRay::ListTagsForResourceRequest

    def initialize(@client : ::AWS::XRay::Client, input : ::AWS::XRay::ListTagsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags_for_resource(@input)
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

class AWS::XRay::BatchGetTracesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::XRay::GetGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::XRay::GetInsightEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::XRay::GetInsightSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::XRay::GetSamplingRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::XRay::GetSamplingStatisticSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::XRay::GetServiceGraphRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::XRay::GetTimeSeriesServiceStatisticsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::XRay::GetTraceGraphRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::XRay::GetTraceSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::XRay::ListResourcePoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::XRay::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
