module AWS::AppMonetization::Paginators
  class GetMetricUsage
    include ::Iterator(::AWS::AppMonetization::GetMetricUsageResponse)

    @input : ::AWS::AppMonetization::GetMetricUsageRequest

    def initialize(@client : ::AWS::AppMonetization::Client, input : ::AWS::AppMonetization::GetMetricUsageRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_metric_usage(@input)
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

  class GetSubscriptionHistory
    include ::Iterator(::AWS::AppMonetization::GetSubscriptionHistoryResponse)

    @input : ::AWS::AppMonetization::GetSubscriptionHistoryRequest

    def initialize(@client : ::AWS::AppMonetization::Client, input : ::AWS::AppMonetization::GetSubscriptionHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_subscription_history(@input)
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

  class ListApps
    include ::Iterator(::AWS::AppMonetization::ListAppsResponse)

    @input : ::AWS::AppMonetization::ListAppsRequest

    def initialize(@client : ::AWS::AppMonetization::Client, input : ::AWS::AppMonetization::ListAppsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_apps(@input)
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
    include ::Iterator(::AWS::AppMonetization::ListMetricsResponse)

    @input : ::AWS::AppMonetization::ListMetricsRequest

    def initialize(@client : ::AWS::AppMonetization::Client, input : ::AWS::AppMonetization::ListMetricsRequest)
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

  class ListOneTimePrices
    include ::Iterator(::AWS::AppMonetization::ListOneTimePricesResponse)

    @input : ::AWS::AppMonetization::ListOneTimePricesRequest

    def initialize(@client : ::AWS::AppMonetization::Client, input : ::AWS::AppMonetization::ListOneTimePricesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_one_time_prices(@input)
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

  class ListPlans
    include ::Iterator(::AWS::AppMonetization::ListPlansResponse)

    @input : ::AWS::AppMonetization::ListPlansRequest

    def initialize(@client : ::AWS::AppMonetization::Client, input : ::AWS::AppMonetization::ListPlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_plans(@input)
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

  class ListSubscriptions
    include ::Iterator(::AWS::AppMonetization::ListSubscriptionsResponse)

    @input : ::AWS::AppMonetization::ListSubscriptionsRequest

    def initialize(@client : ::AWS::AppMonetization::Client, input : ::AWS::AppMonetization::ListSubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_subscriptions(@input)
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

  class ListThirdPartyCosts
    include ::Iterator(::AWS::AppMonetization::ListThirdPartyCostsResponse)

    @input : ::AWS::AppMonetization::ListThirdPartyCostsRequest

    def initialize(@client : ::AWS::AppMonetization::Client, input : ::AWS::AppMonetization::ListThirdPartyCostsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_third_party_costs(@input)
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

class AWS::AppMonetization::GetMetricUsageRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppMonetization::GetSubscriptionHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppMonetization::ListAppsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppMonetization::ListMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppMonetization::ListOneTimePricesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppMonetization::ListPlansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppMonetization::ListSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppMonetization::ListThirdPartyCostsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
