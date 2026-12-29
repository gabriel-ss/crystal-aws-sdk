module AWS::NetworkSecurityManager::Paginators
  class ListAdminAccounts
    include ::Iterator(::AWS::NetworkSecurityManager::ListAdminAccountsResponse)

    @input : ::AWS::NetworkSecurityManager::ListAdminAccountsRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListAdminAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_admin_accounts(@input)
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

  class ListAggregateResourceSynchronizationStatuses
    include ::Iterator(::AWS::NetworkSecurityManager::ListAggregateResourceSynchronizationStatusesResponse)

    @input : ::AWS::NetworkSecurityManager::ListAggregateResourceSynchronizationStatusesRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListAggregateResourceSynchronizationStatusesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_aggregate_resource_synchronization_statuses(@input)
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

  class ListEntityCoverages
    include ::Iterator(::AWS::NetworkSecurityManager::ListEntityCoveragesResponse)

    @input : ::AWS::NetworkSecurityManager::ListEntityCoveragesRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListEntityCoveragesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_entity_coverages(@input)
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

  class ListProtectedResourceCoverages
    include ::Iterator(::AWS::NetworkSecurityManager::ListProtectedResourceCoveragesResponse)

    @input : ::AWS::NetworkSecurityManager::ListProtectedResourceCoveragesRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListProtectedResourceCoveragesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_protected_resource_coverages(@input)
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

  class ListResourceAssociations
    include ::Iterator(::AWS::NetworkSecurityManager::ListResourceAssociationsResponse)

    @input : ::AWS::NetworkSecurityManager::ListResourceAssociationsRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListResourceAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_associations(@input)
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

  class ListDeployments
    include ::Iterator(::AWS::NetworkSecurityManager::ListDeploymentsResponse)

    @input : ::AWS::NetworkSecurityManager::ListDeploymentsRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListDeploymentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_deployments(@input)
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

  class ListDeploymentSnapshots
    include ::Iterator(::AWS::NetworkSecurityManager::ListDeploymentSnapshotsResponse)

    @input : ::AWS::NetworkSecurityManager::ListDeploymentSnapshotsRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListDeploymentSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_deployment_snapshots(@input)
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

  class ListResourceSynchronizationStatuses
    include ::Iterator(::AWS::NetworkSecurityManager::ListResourceSynchronizationStatusesResponse)

    @input : ::AWS::NetworkSecurityManager::ListResourceSynchronizationStatusesRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListResourceSynchronizationStatusesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_synchronization_statuses(@input)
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
    include ::Iterator(::AWS::NetworkSecurityManager::ListPoliciesResponse)

    @input : ::AWS::NetworkSecurityManager::ListPoliciesRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListPoliciesRequest)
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

  class ListPolicySnapshots
    include ::Iterator(::AWS::NetworkSecurityManager::ListPolicySnapshotsResponse)

    @input : ::AWS::NetworkSecurityManager::ListPolicySnapshotsRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListPolicySnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policy_snapshots(@input)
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

  class ListRules
    include ::Iterator(::AWS::NetworkSecurityManager::ListRulesResponse)

    @input : ::AWS::NetworkSecurityManager::ListRulesRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rules(@input)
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

  class ListRuleSnapshots
    include ::Iterator(::AWS::NetworkSecurityManager::ListRuleSnapshotsResponse)

    @input : ::AWS::NetworkSecurityManager::ListRuleSnapshotsRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListRuleSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rule_snapshots(@input)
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

  class ListScopes
    include ::Iterator(::AWS::NetworkSecurityManager::ListScopesResponse)

    @input : ::AWS::NetworkSecurityManager::ListScopesRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListScopesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scopes(@input)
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

  class ListScopeSnapshots
    include ::Iterator(::AWS::NetworkSecurityManager::ListScopeSnapshotsResponse)

    @input : ::AWS::NetworkSecurityManager::ListScopeSnapshotsRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListScopeSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scope_snapshots(@input)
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

  class ListTemplates
    include ::Iterator(::AWS::NetworkSecurityManager::ListTemplatesResponse)

    @input : ::AWS::NetworkSecurityManager::ListTemplatesRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_templates(@input)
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

  class ListTemplateSnapshots
    include ::Iterator(::AWS::NetworkSecurityManager::ListTemplateSnapshotsResponse)

    @input : ::AWS::NetworkSecurityManager::ListTemplateSnapshotsRequest

    def initialize(@client : ::AWS::NetworkSecurityManager::Client, input : ::AWS::NetworkSecurityManager::ListTemplateSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_template_snapshots(@input)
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

class AWS::NetworkSecurityManager::ListAdminAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListAggregateResourceSynchronizationStatusesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListEntityCoveragesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListProtectedResourceCoveragesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListResourceAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListDeploymentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListDeploymentSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListResourceSynchronizationStatusesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListPolicySnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListRuleSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListScopesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListScopeSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkSecurityManager::ListTemplateSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
