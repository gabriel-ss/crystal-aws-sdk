module AWS::InternetMonitor::Paginators
  class ListInternetEvents
    include ::Iterator(::AWS::InternetMonitor::ListInternetEventsResponse)

    @input : ::AWS::InternetMonitor::ListInternetEventsRequest

    def initialize(@client : ::AWS::InternetMonitor::Client, input : ::AWS::InternetMonitor::ListInternetEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_internet_events(@input)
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
    include ::Iterator(::AWS::InternetMonitor::ListMonitorsResponse)

    @input : ::AWS::InternetMonitor::ListMonitorsRequest

    def initialize(@client : ::AWS::InternetMonitor::Client, input : ::AWS::InternetMonitor::ListMonitorsRequest)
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

  class GetQueryResults
    include ::Iterator(::AWS::InternetMonitor::GetQueryResultsResponse)

    @input : ::AWS::InternetMonitor::GetQueryResultsRequest

    def initialize(@client : ::AWS::InternetMonitor::Client, input : ::AWS::InternetMonitor::GetQueryResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_query_results(@input)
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

  class ListHealthEvents
    include ::Iterator(::AWS::InternetMonitor::ListHealthEventsResponse)

    @input : ::AWS::InternetMonitor::ListHealthEventsRequest

    def initialize(@client : ::AWS::InternetMonitor::Client, input : ::AWS::InternetMonitor::ListHealthEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_health_events(@input)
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

class AWS::InternetMonitor::ListInternetEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::InternetMonitor::ListMonitorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::InternetMonitor::GetQueryResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::InternetMonitor::ListHealthEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
