module AWS::RUM::Paginators
  class ListAppMonitors
    include ::Iterator(::AWS::RUM::ListAppMonitorsResponse)

    @input : ::AWS::RUM::ListAppMonitorsRequest

    def initialize(@client : ::AWS::RUM::Client, input : ::AWS::RUM::ListAppMonitorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_monitors(@input)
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

  class BatchGetRumMetricDefinitions
    include ::Iterator(::AWS::RUM::BatchGetRumMetricDefinitionsResponse)

    @input : ::AWS::RUM::BatchGetRumMetricDefinitionsRequest

    def initialize(@client : ::AWS::RUM::Client, input : ::AWS::RUM::BatchGetRumMetricDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.batch_get_rum_metric_definitions(@input)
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

  class GetAppMonitorData
    include ::Iterator(::AWS::RUM::GetAppMonitorDataResponse)

    @input : ::AWS::RUM::GetAppMonitorDataRequest

    def initialize(@client : ::AWS::RUM::Client, input : ::AWS::RUM::GetAppMonitorDataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_app_monitor_data(@input)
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

  class ListRumMetricsDestinations
    include ::Iterator(::AWS::RUM::ListRumMetricsDestinationsResponse)

    @input : ::AWS::RUM::ListRumMetricsDestinationsRequest

    def initialize(@client : ::AWS::RUM::Client, input : ::AWS::RUM::ListRumMetricsDestinationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rum_metrics_destinations(@input)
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

class AWS::RUM::ListAppMonitorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RUM::BatchGetRumMetricDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RUM::GetAppMonitorDataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RUM::ListRumMetricsDestinationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
