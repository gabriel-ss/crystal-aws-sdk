module AWS::RAM::Paginators
  class GetResourcePolicies
    include ::Iterator(::AWS::RAM::GetResourcePoliciesResponse)

    @input : ::AWS::RAM::GetResourcePoliciesRequest

    def initialize(@client : ::AWS::RAM::Client, input : ::AWS::RAM::GetResourcePoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_resource_policies(@input)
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

  class GetResourceShareAssociations
    include ::Iterator(::AWS::RAM::GetResourceShareAssociationsResponse)

    @input : ::AWS::RAM::GetResourceShareAssociationsRequest

    def initialize(@client : ::AWS::RAM::Client, input : ::AWS::RAM::GetResourceShareAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_resource_share_associations(@input)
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

  class GetResourceShareInvitations
    include ::Iterator(::AWS::RAM::GetResourceShareInvitationsResponse)

    @input : ::AWS::RAM::GetResourceShareInvitationsRequest

    def initialize(@client : ::AWS::RAM::Client, input : ::AWS::RAM::GetResourceShareInvitationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_resource_share_invitations(@input)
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

  class GetResourceShares
    include ::Iterator(::AWS::RAM::GetResourceSharesResponse)

    @input : ::AWS::RAM::GetResourceSharesRequest

    def initialize(@client : ::AWS::RAM::Client, input : ::AWS::RAM::GetResourceSharesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_resource_shares(@input)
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

  class ListPendingInvitationResources
    include ::Iterator(::AWS::RAM::ListPendingInvitationResourcesResponse)

    @input : ::AWS::RAM::ListPendingInvitationResourcesRequest

    def initialize(@client : ::AWS::RAM::Client, input : ::AWS::RAM::ListPendingInvitationResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pending_invitation_resources(@input)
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

  class ListPermissionAssociations
    include ::Iterator(::AWS::RAM::ListPermissionAssociationsResponse)

    @input : ::AWS::RAM::ListPermissionAssociationsRequest

    def initialize(@client : ::AWS::RAM::Client, input : ::AWS::RAM::ListPermissionAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_permission_associations(@input)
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

  class ListPermissions
    include ::Iterator(::AWS::RAM::ListPermissionsResponse)

    @input : ::AWS::RAM::ListPermissionsRequest

    def initialize(@client : ::AWS::RAM::Client, input : ::AWS::RAM::ListPermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_permissions(@input)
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

  class ListPermissionVersions
    include ::Iterator(::AWS::RAM::ListPermissionVersionsResponse)

    @input : ::AWS::RAM::ListPermissionVersionsRequest

    def initialize(@client : ::AWS::RAM::Client, input : ::AWS::RAM::ListPermissionVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_permission_versions(@input)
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

  class ListPrincipals
    include ::Iterator(::AWS::RAM::ListPrincipalsResponse)

    @input : ::AWS::RAM::ListPrincipalsRequest

    def initialize(@client : ::AWS::RAM::Client, input : ::AWS::RAM::ListPrincipalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_principals(@input)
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

  class ListReplacePermissionAssociationsWork
    include ::Iterator(::AWS::RAM::ListReplacePermissionAssociationsWorkResponse)

    @input : ::AWS::RAM::ListReplacePermissionAssociationsWorkRequest

    def initialize(@client : ::AWS::RAM::Client, input : ::AWS::RAM::ListReplacePermissionAssociationsWorkRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_replace_permission_associations_work(@input)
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
    include ::Iterator(::AWS::RAM::ListResourcesResponse)

    @input : ::AWS::RAM::ListResourcesRequest

    def initialize(@client : ::AWS::RAM::Client, input : ::AWS::RAM::ListResourcesRequest)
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

  class ListResourceSharePermissions
    include ::Iterator(::AWS::RAM::ListResourceSharePermissionsResponse)

    @input : ::AWS::RAM::ListResourceSharePermissionsRequest

    def initialize(@client : ::AWS::RAM::Client, input : ::AWS::RAM::ListResourceSharePermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_share_permissions(@input)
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

  class ListResourceTypes
    include ::Iterator(::AWS::RAM::ListResourceTypesResponse)

    @input : ::AWS::RAM::ListResourceTypesRequest

    def initialize(@client : ::AWS::RAM::Client, input : ::AWS::RAM::ListResourceTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_types(@input)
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

  class ListSourceAssociations
    include ::Iterator(::AWS::RAM::ListSourceAssociationsResponse)

    @input : ::AWS::RAM::ListSourceAssociationsRequest

    def initialize(@client : ::AWS::RAM::Client, input : ::AWS::RAM::ListSourceAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_source_associations(@input)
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

class AWS::RAM::GetResourcePoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RAM::GetResourceShareAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RAM::GetResourceShareInvitationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RAM::GetResourceSharesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RAM::ListPendingInvitationResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RAM::ListPermissionAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RAM::ListPermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RAM::ListPermissionVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RAM::ListPrincipalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RAM::ListReplacePermissionAssociationsWorkRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RAM::ListResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RAM::ListResourceSharePermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RAM::ListResourceTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RAM::ListSourceAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
