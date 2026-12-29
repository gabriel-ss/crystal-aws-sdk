module AWS::CognitoIdentityProvider::Paginators
  class AdminListGroupsForUser
    include ::Iterator(::AWS::CognitoIdentityProvider::AdminListGroupsForUserResponse)

    @input : ::AWS::CognitoIdentityProvider::AdminListGroupsForUserRequest

    def initialize(@client : ::AWS::CognitoIdentityProvider::Client, input : ::AWS::CognitoIdentityProvider::AdminListGroupsForUserRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.admin_list_groups_for_user(@input)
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

  class AdminListUserAuthEvents
    include ::Iterator(::AWS::CognitoIdentityProvider::AdminListUserAuthEventsResponse)

    @input : ::AWS::CognitoIdentityProvider::AdminListUserAuthEventsRequest

    def initialize(@client : ::AWS::CognitoIdentityProvider::Client, input : ::AWS::CognitoIdentityProvider::AdminListUserAuthEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.admin_list_user_auth_events(@input)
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

  class ListCIMDPolicies
    include ::Iterator(::AWS::CognitoIdentityProvider::ListCIMDPoliciesResponse)

    @input : ::AWS::CognitoIdentityProvider::ListCIMDPoliciesRequest

    def initialize(@client : ::AWS::CognitoIdentityProvider::Client, input : ::AWS::CognitoIdentityProvider::ListCIMDPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cimd_policies(@input)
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

  class ListClientMetadataURLs
    include ::Iterator(::AWS::CognitoIdentityProvider::ListClientMetadataURLsResponse)

    @input : ::AWS::CognitoIdentityProvider::ListClientMetadataURLsRequest

    def initialize(@client : ::AWS::CognitoIdentityProvider::Client, input : ::AWS::CognitoIdentityProvider::ListClientMetadataURLsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_client_metadata_ur_ls(@input)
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
    include ::Iterator(::AWS::CognitoIdentityProvider::ListGroupsResponse)

    @input : ::AWS::CognitoIdentityProvider::ListGroupsRequest

    def initialize(@client : ::AWS::CognitoIdentityProvider::Client, input : ::AWS::CognitoIdentityProvider::ListGroupsRequest)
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

  class ListIdentityProviders
    include ::Iterator(::AWS::CognitoIdentityProvider::ListIdentityProvidersResponse)

    @input : ::AWS::CognitoIdentityProvider::ListIdentityProvidersRequest

    def initialize(@client : ::AWS::CognitoIdentityProvider::Client, input : ::AWS::CognitoIdentityProvider::ListIdentityProvidersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_identity_providers(@input)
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

  class ListResourceServers
    include ::Iterator(::AWS::CognitoIdentityProvider::ListResourceServersResponse)

    @input : ::AWS::CognitoIdentityProvider::ListResourceServersRequest

    def initialize(@client : ::AWS::CognitoIdentityProvider::Client, input : ::AWS::CognitoIdentityProvider::ListResourceServersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_servers(@input)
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

  class ListUserPoolClients
    include ::Iterator(::AWS::CognitoIdentityProvider::ListUserPoolClientsResponse)

    @input : ::AWS::CognitoIdentityProvider::ListUserPoolClientsRequest

    def initialize(@client : ::AWS::CognitoIdentityProvider::Client, input : ::AWS::CognitoIdentityProvider::ListUserPoolClientsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_user_pool_clients(@input)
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

  class ListUserPools
    include ::Iterator(::AWS::CognitoIdentityProvider::ListUserPoolsResponse)

    @input : ::AWS::CognitoIdentityProvider::ListUserPoolsRequest

    def initialize(@client : ::AWS::CognitoIdentityProvider::Client, input : ::AWS::CognitoIdentityProvider::ListUserPoolsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_user_pools(@input)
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
    include ::Iterator(::AWS::CognitoIdentityProvider::ListUsersResponse)

    @input : ::AWS::CognitoIdentityProvider::ListUsersRequest

    def initialize(@client : ::AWS::CognitoIdentityProvider::Client, input : ::AWS::CognitoIdentityProvider::ListUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.pagination_token
      output = @client.list_users(@input)
      next_token = output.pagination_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.pagination_token = next_token
      end
      output
    end
  end

  class ListUsersInGroup
    include ::Iterator(::AWS::CognitoIdentityProvider::ListUsersInGroupResponse)

    @input : ::AWS::CognitoIdentityProvider::ListUsersInGroupRequest

    def initialize(@client : ::AWS::CognitoIdentityProvider::Client, input : ::AWS::CognitoIdentityProvider::ListUsersInGroupRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_users_in_group(@input)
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

class AWS::CognitoIdentityProvider::AdminListGroupsForUserRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CognitoIdentityProvider::AdminListUserAuthEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CognitoIdentityProvider::ListCIMDPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CognitoIdentityProvider::ListClientMetadataURLsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CognitoIdentityProvider::ListGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CognitoIdentityProvider::ListIdentityProvidersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CognitoIdentityProvider::ListResourceServersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CognitoIdentityProvider::ListUserPoolClientsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CognitoIdentityProvider::ListUserPoolsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CognitoIdentityProvider::ListUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def pagination_token=(value : ::String?)
    @pagination_token = value
  end
end

class AWS::CognitoIdentityProvider::ListUsersInGroupRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
