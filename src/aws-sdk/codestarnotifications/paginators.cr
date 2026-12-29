module AWS::CodeStarNotifications::Paginators
  class ListEventTypes
    include ::Iterator(::AWS::CodeStarNotifications::ListEventTypesResponse)

    @input : ::AWS::CodeStarNotifications::ListEventTypesRequest

    def initialize(@client : ::AWS::CodeStarNotifications::Client, input : ::AWS::CodeStarNotifications::ListEventTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_types(@input)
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

  class ListNotificationRules
    include ::Iterator(::AWS::CodeStarNotifications::ListNotificationRulesResponse)

    @input : ::AWS::CodeStarNotifications::ListNotificationRulesRequest

    def initialize(@client : ::AWS::CodeStarNotifications::Client, input : ::AWS::CodeStarNotifications::ListNotificationRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_notification_rules(@input)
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

  class ListTargets
    include ::Iterator(::AWS::CodeStarNotifications::ListTargetsResponse)

    @input : ::AWS::CodeStarNotifications::ListTargetsRequest

    def initialize(@client : ::AWS::CodeStarNotifications::Client, input : ::AWS::CodeStarNotifications::ListTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_targets(@input)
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

class AWS::CodeStarNotifications::ListEventTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeStarNotifications::ListNotificationRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeStarNotifications::ListTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
