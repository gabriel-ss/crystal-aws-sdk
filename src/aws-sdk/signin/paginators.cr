module AWS::Signin::Paginators
  class ListResourcePermissionStatements
    include ::Iterator(::AWS::Signin::ListResourcePermissionStatementsResponse)

    @input : ::AWS::Signin::ListResourcePermissionStatementsRequest

    def initialize(@client : ::AWS::Signin::Client, input : ::AWS::Signin::ListResourcePermissionStatementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_permission_statements(@input)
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

  class ListSessions
    include ::Iterator(::AWS::Signin::ListSessionsResponse)

    @input : ::AWS::Signin::ListSessionsRequest

    def initialize(@client : ::AWS::Signin::Client, input : ::AWS::Signin::ListSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sessions(@input)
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

class AWS::Signin::ListResourcePermissionStatementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Signin::ListSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
