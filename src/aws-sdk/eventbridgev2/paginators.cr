module AWS::EventBridgeV2::Paginators
  class ListEventBuses
    include ::Iterator(::AWS::EventBridgeV2::ListEventBusesResponse)

    @input : ::AWS::EventBridgeV2::ListEventBusesRequest

    def initialize(@client : ::AWS::EventBridgeV2::Client, input : ::AWS::EventBridgeV2::ListEventBusesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_buses(@input)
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

  class ListEventSources
    include ::Iterator(::AWS::EventBridgeV2::ListEventSourcesResponse)

    @input : ::AWS::EventBridgeV2::ListEventSourcesRequest

    def initialize(@client : ::AWS::EventBridgeV2::Client, input : ::AWS::EventBridgeV2::ListEventSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_sources(@input)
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
    include ::Iterator(::AWS::EventBridgeV2::ListResourcePoliciesResponse)

    @input : ::AWS::EventBridgeV2::ListResourcePoliciesRequest

    def initialize(@client : ::AWS::EventBridgeV2::Client, input : ::AWS::EventBridgeV2::ListResourcePoliciesRequest)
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

  class ListSubscribers
    include ::Iterator(::AWS::EventBridgeV2::ListSubscribersResponse)

    @input : ::AWS::EventBridgeV2::ListSubscribersRequest

    def initialize(@client : ::AWS::EventBridgeV2::Client, input : ::AWS::EventBridgeV2::ListSubscribersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_subscribers(@input)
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

class AWS::EventBridgeV2::ListEventBusesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EventBridgeV2::ListEventSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EventBridgeV2::ListResourcePoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EventBridgeV2::ListSubscribersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
