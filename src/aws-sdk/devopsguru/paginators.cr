module AWS::DevOpsGuru::Paginators
  class DescribeOrganizationResourceCollectionHealth
    include ::Iterator(::AWS::DevOpsGuru::DescribeOrganizationResourceCollectionHealthResponse)

    @input : ::AWS::DevOpsGuru::DescribeOrganizationResourceCollectionHealthRequest

    def initialize(@client : ::AWS::DevOpsGuru::Client, input : ::AWS::DevOpsGuru::DescribeOrganizationResourceCollectionHealthRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_organization_resource_collection_health(@input)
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

  class DescribeResourceCollectionHealth
    include ::Iterator(::AWS::DevOpsGuru::DescribeResourceCollectionHealthResponse)

    @input : ::AWS::DevOpsGuru::DescribeResourceCollectionHealthRequest

    def initialize(@client : ::AWS::DevOpsGuru::Client, input : ::AWS::DevOpsGuru::DescribeResourceCollectionHealthRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_resource_collection_health(@input)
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

  class GetCostEstimation
    include ::Iterator(::AWS::DevOpsGuru::GetCostEstimationResponse)

    @input : ::AWS::DevOpsGuru::GetCostEstimationRequest

    def initialize(@client : ::AWS::DevOpsGuru::Client, input : ::AWS::DevOpsGuru::GetCostEstimationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_cost_estimation(@input)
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

  class GetResourceCollection
    include ::Iterator(::AWS::DevOpsGuru::GetResourceCollectionResponse)

    @input : ::AWS::DevOpsGuru::GetResourceCollectionRequest

    def initialize(@client : ::AWS::DevOpsGuru::Client, input : ::AWS::DevOpsGuru::GetResourceCollectionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_resource_collection(@input)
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

  class ListAnomaliesForInsight
    include ::Iterator(::AWS::DevOpsGuru::ListAnomaliesForInsightResponse)

    @input : ::AWS::DevOpsGuru::ListAnomaliesForInsightRequest

    def initialize(@client : ::AWS::DevOpsGuru::Client, input : ::AWS::DevOpsGuru::ListAnomaliesForInsightRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_anomalies_for_insight(@input)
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

  class ListAnomalousLogGroups
    include ::Iterator(::AWS::DevOpsGuru::ListAnomalousLogGroupsResponse)

    @input : ::AWS::DevOpsGuru::ListAnomalousLogGroupsRequest

    def initialize(@client : ::AWS::DevOpsGuru::Client, input : ::AWS::DevOpsGuru::ListAnomalousLogGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_anomalous_log_groups(@input)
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

  class ListEvents
    include ::Iterator(::AWS::DevOpsGuru::ListEventsResponse)

    @input : ::AWS::DevOpsGuru::ListEventsRequest

    def initialize(@client : ::AWS::DevOpsGuru::Client, input : ::AWS::DevOpsGuru::ListEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_events(@input)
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

  class ListInsights
    include ::Iterator(::AWS::DevOpsGuru::ListInsightsResponse)

    @input : ::AWS::DevOpsGuru::ListInsightsRequest

    def initialize(@client : ::AWS::DevOpsGuru::Client, input : ::AWS::DevOpsGuru::ListInsightsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_insights(@input)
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

  class ListMonitoredResources
    include ::Iterator(::AWS::DevOpsGuru::ListMonitoredResourcesResponse)

    @input : ::AWS::DevOpsGuru::ListMonitoredResourcesRequest

    def initialize(@client : ::AWS::DevOpsGuru::Client, input : ::AWS::DevOpsGuru::ListMonitoredResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_monitored_resources(@input)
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

  class ListNotificationChannels
    include ::Iterator(::AWS::DevOpsGuru::ListNotificationChannelsResponse)

    @input : ::AWS::DevOpsGuru::ListNotificationChannelsRequest

    def initialize(@client : ::AWS::DevOpsGuru::Client, input : ::AWS::DevOpsGuru::ListNotificationChannelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_notification_channels(@input)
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

  class ListOrganizationInsights
    include ::Iterator(::AWS::DevOpsGuru::ListOrganizationInsightsResponse)

    @input : ::AWS::DevOpsGuru::ListOrganizationInsightsRequest

    def initialize(@client : ::AWS::DevOpsGuru::Client, input : ::AWS::DevOpsGuru::ListOrganizationInsightsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_organization_insights(@input)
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
    include ::Iterator(::AWS::DevOpsGuru::ListRecommendationsResponse)

    @input : ::AWS::DevOpsGuru::ListRecommendationsRequest

    def initialize(@client : ::AWS::DevOpsGuru::Client, input : ::AWS::DevOpsGuru::ListRecommendationsRequest)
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

  class SearchInsights
    include ::Iterator(::AWS::DevOpsGuru::SearchInsightsResponse)

    @input : ::AWS::DevOpsGuru::SearchInsightsRequest

    def initialize(@client : ::AWS::DevOpsGuru::Client, input : ::AWS::DevOpsGuru::SearchInsightsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_insights(@input)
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

  class SearchOrganizationInsights
    include ::Iterator(::AWS::DevOpsGuru::SearchOrganizationInsightsResponse)

    @input : ::AWS::DevOpsGuru::SearchOrganizationInsightsRequest

    def initialize(@client : ::AWS::DevOpsGuru::Client, input : ::AWS::DevOpsGuru::SearchOrganizationInsightsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_organization_insights(@input)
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

class AWS::DevOpsGuru::DescribeOrganizationResourceCollectionHealthRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsGuru::DescribeResourceCollectionHealthRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsGuru::GetCostEstimationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsGuru::GetResourceCollectionRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsGuru::ListAnomaliesForInsightRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsGuru::ListAnomalousLogGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsGuru::ListEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsGuru::ListInsightsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsGuru::ListMonitoredResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsGuru::ListNotificationChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsGuru::ListOrganizationInsightsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsGuru::ListRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsGuru::SearchInsightsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsGuru::SearchOrganizationInsightsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
