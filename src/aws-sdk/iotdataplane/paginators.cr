module AWS::IoTDataPlane::Paginators
  class ListRetainedMessages
    include ::Iterator(::AWS::IoTDataPlane::ListRetainedMessagesResponse)

    @input : ::AWS::IoTDataPlane::ListRetainedMessagesRequest

    def initialize(@client : ::AWS::IoTDataPlane::Client, input : ::AWS::IoTDataPlane::ListRetainedMessagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_retained_messages(@input)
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
    include ::Iterator(::AWS::IoTDataPlane::ListSubscriptionsResponse)

    @input : ::AWS::IoTDataPlane::ListSubscriptionsRequest

    def initialize(@client : ::AWS::IoTDataPlane::Client, input : ::AWS::IoTDataPlane::ListSubscriptionsRequest)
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
end

class AWS::IoTDataPlane::ListRetainedMessagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTDataPlane::ListSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
