module AWS::CODA::Paginators
  class ListAccessGroups
    include ::Iterator(::AWS::CODA::ListAccessGroupsResponse)

    @input : ::AWS::CODA::ListAccessGroupsRequest

    def initialize(@client : ::AWS::CODA::Client, input : ::AWS::CODA::ListAccessGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_groups(@input)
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

  class ListCapabilities
    include ::Iterator(::AWS::CODA::ListCapabilitiesResponse)

    @input : ::AWS::CODA::ListCapabilitiesRequest

    def initialize(@client : ::AWS::CODA::Client, input : ::AWS::CODA::ListCapabilitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_capabilities(@input)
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

  class ListCapabilityGrants
    include ::Iterator(::AWS::CODA::ListCapabilityGrantsResponse)

    @input : ::AWS::CODA::ListCapabilityGrantsRequest

    def initialize(@client : ::AWS::CODA::Client, input : ::AWS::CODA::ListCapabilityGrantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_capability_grants(@input)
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

  class ListDelegations
    include ::Iterator(::AWS::CODA::ListDelegationsResponse)

    @input : ::AWS::CODA::ListDelegationsRequest

    def initialize(@client : ::AWS::CODA::Client, input : ::AWS::CODA::ListDelegationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_delegations(@input)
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

  class ListLinkedAccounts
    include ::Iterator(::AWS::CODA::ListLinkedAccountsResponse)

    @input : ::AWS::CODA::ListLinkedAccountsRequest

    def initialize(@client : ::AWS::CODA::Client, input : ::AWS::CODA::ListLinkedAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_linked_accounts(@input)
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

  class ListPackages
    include ::Iterator(::AWS::CODA::ListPackagesResponse)

    @input : ::AWS::CODA::ListPackagesRequest

    def initialize(@client : ::AWS::CODA::Client, input : ::AWS::CODA::ListPackagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_packages(@input)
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

class AWS::CODA::ListAccessGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CODA::ListCapabilitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CODA::ListCapabilityGrantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CODA::ListDelegationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CODA::ListLinkedAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CODA::ListPackagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
