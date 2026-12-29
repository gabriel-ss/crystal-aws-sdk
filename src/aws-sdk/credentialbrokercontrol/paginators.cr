module AWS::CredentialBrokerControl::Paginators
  class ListCredentialProviderPools
    include ::Iterator(::AWS::CredentialBrokerControl::ListCredentialProviderPoolsResponse)

    @input : ::AWS::CredentialBrokerControl::ListCredentialProviderPoolsRequest

    def initialize(@client : ::AWS::CredentialBrokerControl::Client, input : ::AWS::CredentialBrokerControl::ListCredentialProviderPoolsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_credential_provider_pools(@input)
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

  class ListCredentialProviders
    include ::Iterator(::AWS::CredentialBrokerControl::ListCredentialProvidersResponse)

    @input : ::AWS::CredentialBrokerControl::ListCredentialProvidersRequest

    def initialize(@client : ::AWS::CredentialBrokerControl::Client, input : ::AWS::CredentialBrokerControl::ListCredentialProvidersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_credential_providers(@input)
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

class AWS::CredentialBrokerControl::ListCredentialProviderPoolsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CredentialBrokerControl::ListCredentialProvidersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
