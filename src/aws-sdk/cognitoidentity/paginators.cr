module AWS::CognitoIdentity::Paginators
  class ListIdentityPools
    include ::Iterator(::AWS::CognitoIdentity::ListIdentityPoolsResponse)

    @input : ::AWS::CognitoIdentity::ListIdentityPoolsRequest

    def initialize(@client : ::AWS::CognitoIdentity::Client, input : ::AWS::CognitoIdentity::ListIdentityPoolsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_identity_pools(@input)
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

class AWS::CognitoIdentity::ListIdentityPoolsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
