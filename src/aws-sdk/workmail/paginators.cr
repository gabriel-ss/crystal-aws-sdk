module AWS::WorkMail::Paginators
  class ListAliases
    include ::Iterator(::AWS::WorkMail::ListAliasesResponse)

    @input : ::AWS::WorkMail::ListAliasesRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_aliases(@input)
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

  class ListAvailabilityConfigurations
    include ::Iterator(::AWS::WorkMail::ListAvailabilityConfigurationsResponse)

    @input : ::AWS::WorkMail::ListAvailabilityConfigurationsRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListAvailabilityConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_availability_configurations(@input)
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

  class ListGroupMembers
    include ::Iterator(::AWS::WorkMail::ListGroupMembersResponse)

    @input : ::AWS::WorkMail::ListGroupMembersRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListGroupMembersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_group_members(@input)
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

  class ListGroups
    include ::Iterator(::AWS::WorkMail::ListGroupsResponse)

    @input : ::AWS::WorkMail::ListGroupsRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_groups(@input)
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

  class ListGroupsForEntity
    include ::Iterator(::AWS::WorkMail::ListGroupsForEntityResponse)

    @input : ::AWS::WorkMail::ListGroupsForEntityRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListGroupsForEntityRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_groups_for_entity(@input)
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

  class ListImpersonationRoles
    include ::Iterator(::AWS::WorkMail::ListImpersonationRolesResponse)

    @input : ::AWS::WorkMail::ListImpersonationRolesRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListImpersonationRolesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_impersonation_roles(@input)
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

  class ListMailboxExportJobs
    include ::Iterator(::AWS::WorkMail::ListMailboxExportJobsResponse)

    @input : ::AWS::WorkMail::ListMailboxExportJobsRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListMailboxExportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_mailbox_export_jobs(@input)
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

  class ListMailboxPermissions
    include ::Iterator(::AWS::WorkMail::ListMailboxPermissionsResponse)

    @input : ::AWS::WorkMail::ListMailboxPermissionsRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListMailboxPermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_mailbox_permissions(@input)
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

  class ListMailDomains
    include ::Iterator(::AWS::WorkMail::ListMailDomainsResponse)

    @input : ::AWS::WorkMail::ListMailDomainsRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListMailDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_mail_domains(@input)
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

  class ListMobileDeviceAccessOverrides
    include ::Iterator(::AWS::WorkMail::ListMobileDeviceAccessOverridesResponse)

    @input : ::AWS::WorkMail::ListMobileDeviceAccessOverridesRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListMobileDeviceAccessOverridesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_mobile_device_access_overrides(@input)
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

  class ListOrganizations
    include ::Iterator(::AWS::WorkMail::ListOrganizationsResponse)

    @input : ::AWS::WorkMail::ListOrganizationsRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListOrganizationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_organizations(@input)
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

  class ListPersonalAccessTokens
    include ::Iterator(::AWS::WorkMail::ListPersonalAccessTokensResponse)

    @input : ::AWS::WorkMail::ListPersonalAccessTokensRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListPersonalAccessTokensRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_personal_access_tokens(@input)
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

  class ListResourceDelegates
    include ::Iterator(::AWS::WorkMail::ListResourceDelegatesResponse)

    @input : ::AWS::WorkMail::ListResourceDelegatesRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListResourceDelegatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_delegates(@input)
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

  class ListResources
    include ::Iterator(::AWS::WorkMail::ListResourcesResponse)

    @input : ::AWS::WorkMail::ListResourcesRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resources(@input)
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

  class ListUsers
    include ::Iterator(::AWS::WorkMail::ListUsersResponse)

    @input : ::AWS::WorkMail::ListUsersRequest

    def initialize(@client : ::AWS::WorkMail::Client, input : ::AWS::WorkMail::ListUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_users(@input)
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

class AWS::WorkMail::ListAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkMail::ListAvailabilityConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkMail::ListGroupMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkMail::ListGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkMail::ListGroupsForEntityRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkMail::ListImpersonationRolesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkMail::ListMailboxExportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkMail::ListMailboxPermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkMail::ListMailDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkMail::ListMobileDeviceAccessOverridesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkMail::ListOrganizationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkMail::ListPersonalAccessTokensRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkMail::ListResourceDelegatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkMail::ListResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkMail::ListUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
