module AWS::CloudWatchLogs::Paginators
  class DescribeConfigurationTemplates
    include ::Iterator(::AWS::CloudWatchLogs::DescribeConfigurationTemplatesResponse)

    @input : ::AWS::CloudWatchLogs::DescribeConfigurationTemplatesRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::DescribeConfigurationTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_configuration_templates(@input)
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

  class DescribeDeliveries
    include ::Iterator(::AWS::CloudWatchLogs::DescribeDeliveriesResponse)

    @input : ::AWS::CloudWatchLogs::DescribeDeliveriesRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::DescribeDeliveriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_deliveries(@input)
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

  class DescribeDeliveryDestinations
    include ::Iterator(::AWS::CloudWatchLogs::DescribeDeliveryDestinationsResponse)

    @input : ::AWS::CloudWatchLogs::DescribeDeliveryDestinationsRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::DescribeDeliveryDestinationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_delivery_destinations(@input)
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

  class DescribeDeliverySources
    include ::Iterator(::AWS::CloudWatchLogs::DescribeDeliverySourcesResponse)

    @input : ::AWS::CloudWatchLogs::DescribeDeliverySourcesRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::DescribeDeliverySourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_delivery_sources(@input)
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

  class DescribeDestinations
    include ::Iterator(::AWS::CloudWatchLogs::DescribeDestinationsResponse)

    @input : ::AWS::CloudWatchLogs::DescribeDestinationsRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::DescribeDestinationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_destinations(@input)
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

  class DescribeLogGroups
    include ::Iterator(::AWS::CloudWatchLogs::DescribeLogGroupsResponse)

    @input : ::AWS::CloudWatchLogs::DescribeLogGroupsRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::DescribeLogGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_log_groups(@input)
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

  class DescribeLogStreams
    include ::Iterator(::AWS::CloudWatchLogs::DescribeLogStreamsResponse)

    @input : ::AWS::CloudWatchLogs::DescribeLogStreamsRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::DescribeLogStreamsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_log_streams(@input)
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

  class DescribeMetricFilters
    include ::Iterator(::AWS::CloudWatchLogs::DescribeMetricFiltersResponse)

    @input : ::AWS::CloudWatchLogs::DescribeMetricFiltersRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::DescribeMetricFiltersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_metric_filters(@input)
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

  class DescribeSubscriptionFilters
    include ::Iterator(::AWS::CloudWatchLogs::DescribeSubscriptionFiltersResponse)

    @input : ::AWS::CloudWatchLogs::DescribeSubscriptionFiltersRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::DescribeSubscriptionFiltersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_subscription_filters(@input)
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

  class FilterLogEvents
    include ::Iterator(::AWS::CloudWatchLogs::FilterLogEventsResponse)

    @input : ::AWS::CloudWatchLogs::FilterLogEventsRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::FilterLogEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.filter_log_events(@input)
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

  class GetLogEvents
    include ::Iterator(::AWS::CloudWatchLogs::GetLogEventsResponse)

    @input : ::AWS::CloudWatchLogs::GetLogEventsRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::GetLogEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_log_events(@input)
      next_token = output.next_forward_token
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

  class GetScheduledQueryHistory
    include ::Iterator(::AWS::CloudWatchLogs::GetScheduledQueryHistoryResponse)

    @input : ::AWS::CloudWatchLogs::GetScheduledQueryHistoryRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::GetScheduledQueryHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_scheduled_query_history(@input)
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

  class ListAggregateLogGroupSummaries
    include ::Iterator(::AWS::CloudWatchLogs::ListAggregateLogGroupSummariesResponse)

    @input : ::AWS::CloudWatchLogs::ListAggregateLogGroupSummariesRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::ListAggregateLogGroupSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_aggregate_log_group_summaries(@input)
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

  class ListAnomalies
    include ::Iterator(::AWS::CloudWatchLogs::ListAnomaliesResponse)

    @input : ::AWS::CloudWatchLogs::ListAnomaliesRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::ListAnomaliesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_anomalies(@input)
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

  class ListLogAnomalyDetectors
    include ::Iterator(::AWS::CloudWatchLogs::ListLogAnomalyDetectorsResponse)

    @input : ::AWS::CloudWatchLogs::ListLogAnomalyDetectorsRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::ListLogAnomalyDetectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_log_anomaly_detectors(@input)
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

  class ListLogGroupsForQuery
    include ::Iterator(::AWS::CloudWatchLogs::ListLogGroupsForQueryResponse)

    @input : ::AWS::CloudWatchLogs::ListLogGroupsForQueryRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::ListLogGroupsForQueryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_log_groups_for_query(@input)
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

  class ListScheduledQueries
    include ::Iterator(::AWS::CloudWatchLogs::ListScheduledQueriesResponse)

    @input : ::AWS::CloudWatchLogs::ListScheduledQueriesRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::ListScheduledQueriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scheduled_queries(@input)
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

  class ListSourcesForS3TableIntegration
    include ::Iterator(::AWS::CloudWatchLogs::ListSourcesForS3TableIntegrationResponse)

    @input : ::AWS::CloudWatchLogs::ListSourcesForS3TableIntegrationRequest

    def initialize(@client : ::AWS::CloudWatchLogs::Client, input : ::AWS::CloudWatchLogs::ListSourcesForS3TableIntegrationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sources_for_s3_table_integration(@input)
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

class AWS::CloudWatchLogs::DescribeConfigurationTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::DescribeDeliveriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::DescribeDeliveryDestinationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::DescribeDeliverySourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::DescribeDestinationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::DescribeLogGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::DescribeLogStreamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::DescribeMetricFiltersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::DescribeSubscriptionFiltersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::FilterLogEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::GetLogEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::GetScheduledQueryHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::ListAggregateLogGroupSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::ListAnomaliesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::ListLogAnomalyDetectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::ListLogGroupsForQueryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::ListScheduledQueriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchLogs::ListSourcesForS3TableIntegrationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
