module AWS::SupportAuthZ::Paginators
  class ListActions
    include ::Iterator(::AWS::SupportAuthZ::ListActionsResponse)

    @input : ::AWS::SupportAuthZ::ListActionsRequest

    def initialize(@client : ::AWS::SupportAuthZ::Client, input : ::AWS::SupportAuthZ::ListActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_actions(@input)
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

  class ListSupportPermitRequests
    include ::Iterator(::AWS::SupportAuthZ::ListSupportPermitRequestsResponse)

    @input : ::AWS::SupportAuthZ::ListSupportPermitRequestsRequest

    def initialize(@client : ::AWS::SupportAuthZ::Client, input : ::AWS::SupportAuthZ::ListSupportPermitRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_support_permit_requests(@input)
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

  class ListSupportPermits
    include ::Iterator(::AWS::SupportAuthZ::ListSupportPermitsResponse)

    @input : ::AWS::SupportAuthZ::ListSupportPermitsRequest

    def initialize(@client : ::AWS::SupportAuthZ::Client, input : ::AWS::SupportAuthZ::ListSupportPermitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_support_permits(@input)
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

class AWS::SupportAuthZ::ListActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SupportAuthZ::ListSupportPermitRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SupportAuthZ::ListSupportPermitsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
