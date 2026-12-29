module AWS::CloudWatch::Paginators
  class DescribeAlarmHistory
    include ::Iterator(::AWS::CloudWatch::DescribeAlarmHistoryResponse)

    @input : ::AWS::CloudWatch::DescribeAlarmHistoryRequest

    def initialize(@client : ::AWS::CloudWatch::Client, input : ::AWS::CloudWatch::DescribeAlarmHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_alarm_history(@input)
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

  class DescribeAlarms
    include ::Iterator(::AWS::CloudWatch::DescribeAlarmsResponse)

    @input : ::AWS::CloudWatch::DescribeAlarmsRequest

    def initialize(@client : ::AWS::CloudWatch::Client, input : ::AWS::CloudWatch::DescribeAlarmsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_alarms(@input)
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

  class DescribeAnomalyDetectors
    include ::Iterator(::AWS::CloudWatch::DescribeAnomalyDetectorsResponse)

    @input : ::AWS::CloudWatch::DescribeAnomalyDetectorsRequest

    def initialize(@client : ::AWS::CloudWatch::Client, input : ::AWS::CloudWatch::DescribeAnomalyDetectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_anomaly_detectors(@input)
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

  class DescribeInsightRules
    include ::Iterator(::AWS::CloudWatch::DescribeInsightRulesResponse)

    @input : ::AWS::CloudWatch::DescribeInsightRulesRequest

    def initialize(@client : ::AWS::CloudWatch::Client, input : ::AWS::CloudWatch::DescribeInsightRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_insight_rules(@input)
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

  class GetMetricData
    include ::Iterator(::AWS::CloudWatch::GetMetricDataResponse)

    @input : ::AWS::CloudWatch::GetMetricDataRequest

    def initialize(@client : ::AWS::CloudWatch::Client, input : ::AWS::CloudWatch::GetMetricDataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_metric_data(@input)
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

  class ListAlarmMuteRules
    include ::Iterator(::AWS::CloudWatch::ListAlarmMuteRulesResponse)

    @input : ::AWS::CloudWatch::ListAlarmMuteRulesRequest

    def initialize(@client : ::AWS::CloudWatch::Client, input : ::AWS::CloudWatch::ListAlarmMuteRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_alarm_mute_rules(@input)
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

  class ListDashboards
    include ::Iterator(::AWS::CloudWatch::ListDashboardsResponse)

    @input : ::AWS::CloudWatch::ListDashboardsRequest

    def initialize(@client : ::AWS::CloudWatch::Client, input : ::AWS::CloudWatch::ListDashboardsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dashboards(@input)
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

  class ListManagedInsightRules
    include ::Iterator(::AWS::CloudWatch::ListManagedInsightRulesResponse)

    @input : ::AWS::CloudWatch::ListManagedInsightRulesRequest

    def initialize(@client : ::AWS::CloudWatch::Client, input : ::AWS::CloudWatch::ListManagedInsightRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_insight_rules(@input)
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

  class ListMetricDataQueryDefinitions
    include ::Iterator(::AWS::CloudWatch::ListMetricDataQueryDefinitionsResponse)

    @input : ::AWS::CloudWatch::ListMetricDataQueryDefinitionsRequest

    def initialize(@client : ::AWS::CloudWatch::Client, input : ::AWS::CloudWatch::ListMetricDataQueryDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_metric_data_query_definitions(@input)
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

  class ListMetrics
    include ::Iterator(::AWS::CloudWatch::ListMetricsResponse)

    @input : ::AWS::CloudWatch::ListMetricsRequest

    def initialize(@client : ::AWS::CloudWatch::Client, input : ::AWS::CloudWatch::ListMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_metrics(@input)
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

  class ListMetricStreams
    include ::Iterator(::AWS::CloudWatch::ListMetricStreamsResponse)

    @input : ::AWS::CloudWatch::ListMetricStreamsRequest

    def initialize(@client : ::AWS::CloudWatch::Client, input : ::AWS::CloudWatch::ListMetricStreamsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_metric_streams(@input)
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

class AWS::CloudWatch::DescribeAlarmHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatch::DescribeAlarmsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatch::DescribeAnomalyDetectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatch::DescribeInsightRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatch::GetMetricDataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatch::ListAlarmMuteRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatch::ListDashboardsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatch::ListManagedInsightRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatch::ListMetricDataQueryDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatch::ListMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatch::ListMetricStreamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
