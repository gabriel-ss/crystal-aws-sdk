module AWS::Cloud9::Paginators
  class DescribeEnvironmentMemberships
    include ::Iterator(::AWS::Cloud9::DescribeEnvironmentMembershipsResponse)

    @input : ::AWS::Cloud9::DescribeEnvironmentMembershipsRequest

    def initialize(@client : ::AWS::Cloud9::Client, input : ::AWS::Cloud9::DescribeEnvironmentMembershipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_environment_memberships(@input)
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

  class ListEnvironments
    include ::Iterator(::AWS::Cloud9::ListEnvironmentsResponse)

    @input : ::AWS::Cloud9::ListEnvironmentsRequest

    def initialize(@client : ::AWS::Cloud9::Client, input : ::AWS::Cloud9::ListEnvironmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environments(@input)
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

class AWS::Cloud9::DescribeEnvironmentMembershipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Cloud9::ListEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
