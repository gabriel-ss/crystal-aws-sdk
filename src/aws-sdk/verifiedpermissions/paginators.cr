module AWS::VerifiedPermissions::Paginators
  class ListPolicyStores
    include ::Iterator(::AWS::VerifiedPermissions::ListPolicyStoresResponse)

    @input : ::AWS::VerifiedPermissions::ListPolicyStoresRequest

    def initialize(@client : ::AWS::VerifiedPermissions::Client, input : ::AWS::VerifiedPermissions::ListPolicyStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policy_stores(@input)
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

  class ListIdentitySources
    include ::Iterator(::AWS::VerifiedPermissions::ListIdentitySourcesResponse)

    @input : ::AWS::VerifiedPermissions::ListIdentitySourcesRequest

    def initialize(@client : ::AWS::VerifiedPermissions::Client, input : ::AWS::VerifiedPermissions::ListIdentitySourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_identity_sources(@input)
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

  class ListPolicies
    include ::Iterator(::AWS::VerifiedPermissions::ListPoliciesResponse)

    @input : ::AWS::VerifiedPermissions::ListPoliciesRequest

    def initialize(@client : ::AWS::VerifiedPermissions::Client, input : ::AWS::VerifiedPermissions::ListPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policies(@input)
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

  class ListPolicyTemplates
    include ::Iterator(::AWS::VerifiedPermissions::ListPolicyTemplatesResponse)

    @input : ::AWS::VerifiedPermissions::ListPolicyTemplatesRequest

    def initialize(@client : ::AWS::VerifiedPermissions::Client, input : ::AWS::VerifiedPermissions::ListPolicyTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policy_templates(@input)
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

  class ListPolicyStoreAliases
    include ::Iterator(::AWS::VerifiedPermissions::ListPolicyStoreAliasesResponse)

    @input : ::AWS::VerifiedPermissions::ListPolicyStoreAliasesRequest

    def initialize(@client : ::AWS::VerifiedPermissions::Client, input : ::AWS::VerifiedPermissions::ListPolicyStoreAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policy_store_aliases(@input)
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

class AWS::VerifiedPermissions::ListPolicyStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VerifiedPermissions::ListIdentitySourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VerifiedPermissions::ListPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VerifiedPermissions::ListPolicyTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VerifiedPermissions::ListPolicyStoreAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
