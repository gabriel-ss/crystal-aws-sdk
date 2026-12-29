module AWS::FreeTier::Paginators
  class GetFreeTierUsage
    include ::Iterator(::AWS::FreeTier::GetFreeTierUsageResponse)

    @input : ::AWS::FreeTier::GetFreeTierUsageRequest

    def initialize(@client : ::AWS::FreeTier::Client, input : ::AWS::FreeTier::GetFreeTierUsageRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_free_tier_usage(@input)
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

  class ListAccountActivities
    include ::Iterator(::AWS::FreeTier::ListAccountActivitiesResponse)

    @input : ::AWS::FreeTier::ListAccountActivitiesRequest

    def initialize(@client : ::AWS::FreeTier::Client, input : ::AWS::FreeTier::ListAccountActivitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_account_activities(@input)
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

class AWS::FreeTier::GetFreeTierUsageRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FreeTier::ListAccountActivitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
