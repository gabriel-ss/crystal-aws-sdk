module AWS::AccountAccess::Paginators
  class ListApplications
    include ::Iterator(::AWS::AccountAccess::ListApplicationsResponse)

    @input : ::AWS::AccountAccess::ListApplicationsRequest

    def initialize(@client : ::AWS::AccountAccess::Client, input : ::AWS::AccountAccess::ListApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_applications(@input)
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

  class ListEntitlements
    include ::Iterator(::AWS::AccountAccess::ListEntitlementsResponse)

    @input : ::AWS::AccountAccess::ListEntitlementsRequest

    def initialize(@client : ::AWS::AccountAccess::Client, input : ::AWS::AccountAccess::ListEntitlementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_entitlements(@input)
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

class AWS::AccountAccess::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AccountAccess::ListEntitlementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
