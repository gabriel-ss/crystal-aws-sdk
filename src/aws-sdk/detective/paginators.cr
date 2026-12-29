module AWS::Detective::Paginators
  class ListDatasourcePackages
    include ::Iterator(::AWS::Detective::ListDatasourcePackagesResponse)

    @input : ::AWS::Detective::ListDatasourcePackagesRequest

    def initialize(@client : ::AWS::Detective::Client, input : ::AWS::Detective::ListDatasourcePackagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_datasource_packages(@input)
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

  class ListGraphs
    include ::Iterator(::AWS::Detective::ListGraphsResponse)

    @input : ::AWS::Detective::ListGraphsRequest

    def initialize(@client : ::AWS::Detective::Client, input : ::AWS::Detective::ListGraphsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_graphs(@input)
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

  class ListInvitations
    include ::Iterator(::AWS::Detective::ListInvitationsResponse)

    @input : ::AWS::Detective::ListInvitationsRequest

    def initialize(@client : ::AWS::Detective::Client, input : ::AWS::Detective::ListInvitationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_invitations(@input)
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

  class ListMembers
    include ::Iterator(::AWS::Detective::ListMembersResponse)

    @input : ::AWS::Detective::ListMembersRequest

    def initialize(@client : ::AWS::Detective::Client, input : ::AWS::Detective::ListMembersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_members(@input)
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

  class ListOrganizationAdminAccounts
    include ::Iterator(::AWS::Detective::ListOrganizationAdminAccountsResponse)

    @input : ::AWS::Detective::ListOrganizationAdminAccountsRequest

    def initialize(@client : ::AWS::Detective::Client, input : ::AWS::Detective::ListOrganizationAdminAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_organization_admin_accounts(@input)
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

class AWS::Detective::ListDatasourcePackagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Detective::ListGraphsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Detective::ListInvitationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Detective::ListMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Detective::ListOrganizationAdminAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
