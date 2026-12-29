module AWS::Organizations::Paginators
  class ListAccounts
    include ::Iterator(::AWS::Organizations::ListAccountsResponse)

    @input : ::AWS::Organizations::ListAccountsRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListAccountsRequest)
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

  class ListAccountsForParent
    include ::Iterator(::AWS::Organizations::ListAccountsForParentResponse)

    @input : ::AWS::Organizations::ListAccountsForParentRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListAccountsForParentRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_accounts_for_parent(@input)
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

  class ListAccountsWithInvalidEffectivePolicy
    include ::Iterator(::AWS::Organizations::ListAccountsWithInvalidEffectivePolicyResponse)

    @input : ::AWS::Organizations::ListAccountsWithInvalidEffectivePolicyRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListAccountsWithInvalidEffectivePolicyRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_accounts_with_invalid_effective_policy(@input)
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

  class ListAWSServiceAccessForOrganization
    include ::Iterator(::AWS::Organizations::ListAWSServiceAccessForOrganizationResponse)

    @input : ::AWS::Organizations::ListAWSServiceAccessForOrganizationRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListAWSServiceAccessForOrganizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_aws_service_access_for_organization(@input)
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

  class ListChildren
    include ::Iterator(::AWS::Organizations::ListChildrenResponse)

    @input : ::AWS::Organizations::ListChildrenRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListChildrenRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_children(@input)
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

  class ListCreateAccountStatus
    include ::Iterator(::AWS::Organizations::ListCreateAccountStatusResponse)

    @input : ::AWS::Organizations::ListCreateAccountStatusRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListCreateAccountStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_create_account_status(@input)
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

  class ListDelegatedAdministrators
    include ::Iterator(::AWS::Organizations::ListDelegatedAdministratorsResponse)

    @input : ::AWS::Organizations::ListDelegatedAdministratorsRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListDelegatedAdministratorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_delegated_administrators(@input)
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

  class ListDelegatedServicesForAccount
    include ::Iterator(::AWS::Organizations::ListDelegatedServicesForAccountResponse)

    @input : ::AWS::Organizations::ListDelegatedServicesForAccountRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListDelegatedServicesForAccountRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_delegated_services_for_account(@input)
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

  class ListEffectivePolicyValidationErrors
    include ::Iterator(::AWS::Organizations::ListEffectivePolicyValidationErrorsResponse)

    @input : ::AWS::Organizations::ListEffectivePolicyValidationErrorsRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListEffectivePolicyValidationErrorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_effective_policy_validation_errors(@input)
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

  class ListHandshakesForAccount
    include ::Iterator(::AWS::Organizations::ListHandshakesForAccountResponse)

    @input : ::AWS::Organizations::ListHandshakesForAccountRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListHandshakesForAccountRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_handshakes_for_account(@input)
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

  class ListHandshakesForOrganization
    include ::Iterator(::AWS::Organizations::ListHandshakesForOrganizationResponse)

    @input : ::AWS::Organizations::ListHandshakesForOrganizationRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListHandshakesForOrganizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_handshakes_for_organization(@input)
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

  class ListOrganizationalUnitsForParent
    include ::Iterator(::AWS::Organizations::ListOrganizationalUnitsForParentResponse)

    @input : ::AWS::Organizations::ListOrganizationalUnitsForParentRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListOrganizationalUnitsForParentRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_organizational_units_for_parent(@input)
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

  class ListParents
    include ::Iterator(::AWS::Organizations::ListParentsResponse)

    @input : ::AWS::Organizations::ListParentsRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListParentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_parents(@input)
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
    include ::Iterator(::AWS::Organizations::ListPoliciesResponse)

    @input : ::AWS::Organizations::ListPoliciesRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListPoliciesRequest)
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

  class ListPoliciesForTarget
    include ::Iterator(::AWS::Organizations::ListPoliciesForTargetResponse)

    @input : ::AWS::Organizations::ListPoliciesForTargetRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListPoliciesForTargetRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policies_for_target(@input)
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

  class ListRoots
    include ::Iterator(::AWS::Organizations::ListRootsResponse)

    @input : ::AWS::Organizations::ListRootsRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListRootsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_roots(@input)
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

  class ListTagsForResource
    include ::Iterator(::AWS::Organizations::ListTagsForResourceResponse)

    @input : ::AWS::Organizations::ListTagsForResourceRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListTagsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags_for_resource(@input)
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

  class ListTargetsForPolicy
    include ::Iterator(::AWS::Organizations::ListTargetsForPolicyResponse)

    @input : ::AWS::Organizations::ListTargetsForPolicyRequest

    def initialize(@client : ::AWS::Organizations::Client, input : ::AWS::Organizations::ListTargetsForPolicyRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_targets_for_policy(@input)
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

class AWS::Organizations::ListAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListAccountsForParentRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListAccountsWithInvalidEffectivePolicyRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListAWSServiceAccessForOrganizationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListChildrenRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListCreateAccountStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListDelegatedAdministratorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListDelegatedServicesForAccountRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListEffectivePolicyValidationErrorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListHandshakesForAccountRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListHandshakesForOrganizationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListOrganizationalUnitsForParentRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListParentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListPoliciesForTargetRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListRootsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Organizations::ListTargetsForPolicyRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
