module AWS::NetworkFlowMonitor::Paginators
  class GetMonitorScopeSuggestions
    include ::Iterator(::AWS::NetworkFlowMonitor::GetMonitorScopeSuggestionsResponse)

    @input : ::AWS::NetworkFlowMonitor::GetMonitorScopeSuggestionsRequest

    def initialize(@client : ::AWS::NetworkFlowMonitor::Client, input : ::AWS::NetworkFlowMonitor::GetMonitorScopeSuggestionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_monitor_scope_suggestions(@input)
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

  class ListMonitors
    include ::Iterator(::AWS::NetworkFlowMonitor::ListMonitorsResponse)

    @input : ::AWS::NetworkFlowMonitor::ListMonitorsRequest

    def initialize(@client : ::AWS::NetworkFlowMonitor::Client, input : ::AWS::NetworkFlowMonitor::ListMonitorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_monitors(@input)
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

  class GetQueryResultsMonitorTopContributors
    include ::Iterator(::AWS::NetworkFlowMonitor::GetQueryResultsMonitorTopContributorsResponse)

    @input : ::AWS::NetworkFlowMonitor::GetQueryResultsMonitorTopContributorsRequest

    def initialize(@client : ::AWS::NetworkFlowMonitor::Client, input : ::AWS::NetworkFlowMonitor::GetQueryResultsMonitorTopContributorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_query_results_monitor_top_contributors(@input)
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

  class ListPerformanceMonitors
    include ::Iterator(::AWS::NetworkFlowMonitor::ListPerformanceMonitorsResponse)

    @input : ::AWS::NetworkFlowMonitor::ListPerformanceMonitorsRequest

    def initialize(@client : ::AWS::NetworkFlowMonitor::Client, input : ::AWS::NetworkFlowMonitor::ListPerformanceMonitorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_performance_monitors(@input)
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

  class GetQueryResultsPerformanceMonitor
    include ::Iterator(::AWS::NetworkFlowMonitor::GetQueryResultsPerformanceMonitorResponse)

    @input : ::AWS::NetworkFlowMonitor::GetQueryResultsPerformanceMonitorRequest

    def initialize(@client : ::AWS::NetworkFlowMonitor::Client, input : ::AWS::NetworkFlowMonitor::GetQueryResultsPerformanceMonitorRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_query_results_performance_monitor(@input)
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

  class ListScopes
    include ::Iterator(::AWS::NetworkFlowMonitor::ListScopesResponse)

    @input : ::AWS::NetworkFlowMonitor::ListScopesRequest

    def initialize(@client : ::AWS::NetworkFlowMonitor::Client, input : ::AWS::NetworkFlowMonitor::ListScopesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scopes(@input)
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

  class GetQueryResultsWorkloadInsightsTopContributors
    include ::Iterator(::AWS::NetworkFlowMonitor::GetQueryResultsWorkloadInsightsTopContributorsResponse)

    @input : ::AWS::NetworkFlowMonitor::GetQueryResultsWorkloadInsightsTopContributorsRequest

    def initialize(@client : ::AWS::NetworkFlowMonitor::Client, input : ::AWS::NetworkFlowMonitor::GetQueryResultsWorkloadInsightsTopContributorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_query_results_workload_insights_top_contributors(@input)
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

  class GetQueryResultsWorkloadInsightsTopContributorsData
    include ::Iterator(::AWS::NetworkFlowMonitor::GetQueryResultsWorkloadInsightsTopContributorsDataResponse)

    @input : ::AWS::NetworkFlowMonitor::GetQueryResultsWorkloadInsightsTopContributorsDataRequest

    def initialize(@client : ::AWS::NetworkFlowMonitor::Client, input : ::AWS::NetworkFlowMonitor::GetQueryResultsWorkloadInsightsTopContributorsDataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_query_results_workload_insights_top_contributors_data(@input)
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

class AWS::NetworkFlowMonitor::GetMonitorScopeSuggestionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFlowMonitor::ListMonitorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFlowMonitor::GetQueryResultsMonitorTopContributorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFlowMonitor::ListPerformanceMonitorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFlowMonitor::GetQueryResultsPerformanceMonitorRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFlowMonitor::ListScopesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFlowMonitor::GetQueryResultsWorkloadInsightsTopContributorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFlowMonitor::GetQueryResultsWorkloadInsightsTopContributorsDataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
