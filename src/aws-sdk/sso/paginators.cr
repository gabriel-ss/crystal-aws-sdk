module AWS::SSO::Paginators
  class ListAccountRoles
    include ::Iterator(::AWS::SSO::ListAccountRolesResponse)

    @input : ::AWS::SSO::ListAccountRolesRequest

    def initialize(@client : ::AWS::SSO::Client, input : ::AWS::SSO::ListAccountRolesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_account_roles(@input)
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

  class ListAccounts
    include ::Iterator(::AWS::SSO::ListAccountsResponse)

    @input : ::AWS::SSO::ListAccountsRequest

    def initialize(@client : ::AWS::SSO::Client, input : ::AWS::SSO::ListAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_accounts(@input)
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

class AWS::SSO::ListAccountRolesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSO::ListAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
