module AWS::SSOAdmin::Paginators
  class ListAccountAssignmentCreationStatus
    include ::Iterator(::AWS::SSOAdmin::ListAccountAssignmentCreationStatusResponse)

    @input : ::AWS::SSOAdmin::ListAccountAssignmentCreationStatusRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListAccountAssignmentCreationStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_account_assignment_creation_status(@input)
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

  class ListAccountAssignmentDeletionStatus
    include ::Iterator(::AWS::SSOAdmin::ListAccountAssignmentDeletionStatusResponse)

    @input : ::AWS::SSOAdmin::ListAccountAssignmentDeletionStatusRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListAccountAssignmentDeletionStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_account_assignment_deletion_status(@input)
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

  class ListAccountAssignments
    include ::Iterator(::AWS::SSOAdmin::ListAccountAssignmentsResponse)

    @input : ::AWS::SSOAdmin::ListAccountAssignmentsRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListAccountAssignmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_account_assignments(@input)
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

  class ListAccountAssignmentsForPrincipal
    include ::Iterator(::AWS::SSOAdmin::ListAccountAssignmentsForPrincipalResponse)

    @input : ::AWS::SSOAdmin::ListAccountAssignmentsForPrincipalRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListAccountAssignmentsForPrincipalRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_account_assignments_for_principal(@input)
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

  class ListAccountsForProvisionedPermissionSet
    include ::Iterator(::AWS::SSOAdmin::ListAccountsForProvisionedPermissionSetResponse)

    @input : ::AWS::SSOAdmin::ListAccountsForProvisionedPermissionSetRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListAccountsForProvisionedPermissionSetRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_accounts_for_provisioned_permission_set(@input)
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

  class ListApplicationAssignments
    include ::Iterator(::AWS::SSOAdmin::ListApplicationAssignmentsResponse)

    @input : ::AWS::SSOAdmin::ListApplicationAssignmentsRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListApplicationAssignmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_assignments(@input)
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

  class ListApplicationAssignmentsForPrincipal
    include ::Iterator(::AWS::SSOAdmin::ListApplicationAssignmentsForPrincipalResponse)

    @input : ::AWS::SSOAdmin::ListApplicationAssignmentsForPrincipalRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListApplicationAssignmentsForPrincipalRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_assignments_for_principal(@input)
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

  class ListApplicationProviders
    include ::Iterator(::AWS::SSOAdmin::ListApplicationProvidersResponse)

    @input : ::AWS::SSOAdmin::ListApplicationProvidersRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListApplicationProvidersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_providers(@input)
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

  class ListApplications
    include ::Iterator(::AWS::SSOAdmin::ListApplicationsResponse)

    @input : ::AWS::SSOAdmin::ListApplicationsRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListApplicationsRequest)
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

  class ListCustomerManagedPolicyReferencesInPermissionSet
    include ::Iterator(::AWS::SSOAdmin::ListCustomerManagedPolicyReferencesInPermissionSetResponse)

    @input : ::AWS::SSOAdmin::ListCustomerManagedPolicyReferencesInPermissionSetRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListCustomerManagedPolicyReferencesInPermissionSetRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_customer_managed_policy_references_in_permission_set(@input)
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

  class ListInstances
    include ::Iterator(::AWS::SSOAdmin::ListInstancesResponse)

    @input : ::AWS::SSOAdmin::ListInstancesRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_instances(@input)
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

  class ListManagedPoliciesInPermissionSet
    include ::Iterator(::AWS::SSOAdmin::ListManagedPoliciesInPermissionSetResponse)

    @input : ::AWS::SSOAdmin::ListManagedPoliciesInPermissionSetRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListManagedPoliciesInPermissionSetRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_policies_in_permission_set(@input)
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

  class ListPermissionSetProvisioningStatus
    include ::Iterator(::AWS::SSOAdmin::ListPermissionSetProvisioningStatusResponse)

    @input : ::AWS::SSOAdmin::ListPermissionSetProvisioningStatusRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListPermissionSetProvisioningStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_permission_set_provisioning_status(@input)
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

  class ListPermissionSets
    include ::Iterator(::AWS::SSOAdmin::ListPermissionSetsResponse)

    @input : ::AWS::SSOAdmin::ListPermissionSetsRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListPermissionSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_permission_sets(@input)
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

  class ListPermissionSetsProvisionedToAccount
    include ::Iterator(::AWS::SSOAdmin::ListPermissionSetsProvisionedToAccountResponse)

    @input : ::AWS::SSOAdmin::ListPermissionSetsProvisionedToAccountRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListPermissionSetsProvisionedToAccountRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_permission_sets_provisioned_to_account(@input)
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

  class ListRegions
    include ::Iterator(::AWS::SSOAdmin::ListRegionsResponse)

    @input : ::AWS::SSOAdmin::ListRegionsRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListRegionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_regions(@input)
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
    include ::Iterator(::AWS::SSOAdmin::ListTagsForResourceResponse)

    @input : ::AWS::SSOAdmin::ListTagsForResourceRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListTagsForResourceRequest)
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

  class ListTrustedTokenIssuers
    include ::Iterator(::AWS::SSOAdmin::ListTrustedTokenIssuersResponse)

    @input : ::AWS::SSOAdmin::ListTrustedTokenIssuersRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListTrustedTokenIssuersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_trusted_token_issuers(@input)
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

  class ListApplicationAccessScopes
    include ::Iterator(::AWS::SSOAdmin::ListApplicationAccessScopesResponse)

    @input : ::AWS::SSOAdmin::ListApplicationAccessScopesRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListApplicationAccessScopesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_access_scopes(@input)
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

  class ListApplicationAuthenticationMethods
    include ::Iterator(::AWS::SSOAdmin::ListApplicationAuthenticationMethodsResponse)

    @input : ::AWS::SSOAdmin::ListApplicationAuthenticationMethodsRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListApplicationAuthenticationMethodsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_authentication_methods(@input)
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

  class ListApplicationGrants
    include ::Iterator(::AWS::SSOAdmin::ListApplicationGrantsResponse)

    @input : ::AWS::SSOAdmin::ListApplicationGrantsRequest

    def initialize(@client : ::AWS::SSOAdmin::Client, input : ::AWS::SSOAdmin::ListApplicationGrantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_grants(@input)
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

class AWS::SSOAdmin::ListAccountAssignmentCreationStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListAccountAssignmentDeletionStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListAccountAssignmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListAccountAssignmentsForPrincipalRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListAccountsForProvisionedPermissionSetRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListApplicationAssignmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListApplicationAssignmentsForPrincipalRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListApplicationProvidersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListCustomerManagedPolicyReferencesInPermissionSetRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListManagedPoliciesInPermissionSetRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListPermissionSetProvisioningStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListPermissionSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListPermissionSetsProvisionedToAccountRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListRegionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListTrustedTokenIssuersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListApplicationAccessScopesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListApplicationAuthenticationMethodsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSOAdmin::ListApplicationGrantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
