module AWS::FMS::Paginators
  class ListAdminAccountsForOrganization
    include ::Iterator(::AWS::FMS::ListAdminAccountsForOrganizationResponse)

    @input : ::AWS::FMS::ListAdminAccountsForOrganizationRequest

    def initialize(@client : ::AWS::FMS::Client, input : ::AWS::FMS::ListAdminAccountsForOrganizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_admin_accounts_for_organization(@input)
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

  class ListAdminsManagingAccount
    include ::Iterator(::AWS::FMS::ListAdminsManagingAccountResponse)

    @input : ::AWS::FMS::ListAdminsManagingAccountRequest

    def initialize(@client : ::AWS::FMS::Client, input : ::AWS::FMS::ListAdminsManagingAccountRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_admins_managing_account(@input)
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

  class ListAppsLists
    include ::Iterator(::AWS::FMS::ListAppsListsResponse)

    @input : ::AWS::FMS::ListAppsListsRequest

    def initialize(@client : ::AWS::FMS::Client, input : ::AWS::FMS::ListAppsListsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_apps_lists(@input)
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

  class ListComplianceStatus
    include ::Iterator(::AWS::FMS::ListComplianceStatusResponse)

    @input : ::AWS::FMS::ListComplianceStatusRequest

    def initialize(@client : ::AWS::FMS::Client, input : ::AWS::FMS::ListComplianceStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_compliance_status(@input)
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

  class ListMemberAccounts
    include ::Iterator(::AWS::FMS::ListMemberAccountsResponse)

    @input : ::AWS::FMS::ListMemberAccountsRequest

    def initialize(@client : ::AWS::FMS::Client, input : ::AWS::FMS::ListMemberAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_member_accounts(@input)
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
    include ::Iterator(::AWS::FMS::ListPoliciesResponse)

    @input : ::AWS::FMS::ListPoliciesRequest

    def initialize(@client : ::AWS::FMS::Client, input : ::AWS::FMS::ListPoliciesRequest)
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

  class ListProtocolsLists
    include ::Iterator(::AWS::FMS::ListProtocolsListsResponse)

    @input : ::AWS::FMS::ListProtocolsListsRequest

    def initialize(@client : ::AWS::FMS::Client, input : ::AWS::FMS::ListProtocolsListsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_protocols_lists(@input)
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

  class ListThirdPartyFirewallFirewallPolicies
    include ::Iterator(::AWS::FMS::ListThirdPartyFirewallFirewallPoliciesResponse)

    @input : ::AWS::FMS::ListThirdPartyFirewallFirewallPoliciesRequest

    def initialize(@client : ::AWS::FMS::Client, input : ::AWS::FMS::ListThirdPartyFirewallFirewallPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_third_party_firewall_firewall_policies(@input)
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

class AWS::FMS::ListAdminAccountsForOrganizationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FMS::ListAdminsManagingAccountRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FMS::ListAppsListsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FMS::ListComplianceStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FMS::ListMemberAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FMS::ListPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FMS::ListProtocolsListsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FMS::ListThirdPartyFirewallFirewallPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
