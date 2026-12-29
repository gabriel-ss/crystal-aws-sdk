module AWS::KiroAdmin::Paginators
  class ListAssignments
    include ::Iterator(::AWS::KiroAdmin::ListAssignmentsResponse)

    @input : ::AWS::KiroAdmin::ListAssignmentsRequest

    def initialize(@client : ::AWS::KiroAdmin::Client, input : ::AWS::KiroAdmin::ListAssignmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assignments(@input)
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

  class ListCreditPurchases
    include ::Iterator(::AWS::KiroAdmin::ListCreditPurchasesResponse)

    @input : ::AWS::KiroAdmin::ListCreditPurchasesRequest

    def initialize(@client : ::AWS::KiroAdmin::Client, input : ::AWS::KiroAdmin::ListCreditPurchasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_credit_purchases(@input)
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

  class ListUsageLimits
    include ::Iterator(::AWS::KiroAdmin::ListUsageLimitsResponse)

    @input : ::AWS::KiroAdmin::ListUsageLimitsRequest

    def initialize(@client : ::AWS::KiroAdmin::Client, input : ::AWS::KiroAdmin::ListUsageLimitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_usage_limits(@input)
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

  class ListGroups
    include ::Iterator(::AWS::KiroAdmin::ListGroupsResponse)

    @input : ::AWS::KiroAdmin::ListGroupsRequest

    def initialize(@client : ::AWS::KiroAdmin::Client, input : ::AWS::KiroAdmin::ListGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_groups(@input)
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

  class ListProfiles
    include ::Iterator(::AWS::KiroAdmin::ListProfilesResponse)

    @input : ::AWS::KiroAdmin::ListProfilesRequest

    def initialize(@client : ::AWS::KiroAdmin::Client, input : ::AWS::KiroAdmin::ListProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_profiles(@input)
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

  class ListUsers
    include ::Iterator(::AWS::KiroAdmin::ListUsersResponse)

    @input : ::AWS::KiroAdmin::ListUsersRequest

    def initialize(@client : ::AWS::KiroAdmin::Client, input : ::AWS::KiroAdmin::ListUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_users(@input)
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

class AWS::KiroAdmin::ListAssignmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KiroAdmin::ListCreditPurchasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KiroAdmin::ListUsageLimitsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KiroAdmin::ListGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KiroAdmin::ListProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KiroAdmin::ListUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
