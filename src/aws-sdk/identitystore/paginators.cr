module AWS::IdentityStore::Paginators
  class ListGroupMemberships
    include ::Iterator(::AWS::IdentityStore::ListGroupMembershipsResponse)

    @input : ::AWS::IdentityStore::ListGroupMembershipsRequest

    def initialize(@client : ::AWS::IdentityStore::Client, input : ::AWS::IdentityStore::ListGroupMembershipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_group_memberships(@input)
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

  class ListGroupMembershipsForMember
    include ::Iterator(::AWS::IdentityStore::ListGroupMembershipsForMemberResponse)

    @input : ::AWS::IdentityStore::ListGroupMembershipsForMemberRequest

    def initialize(@client : ::AWS::IdentityStore::Client, input : ::AWS::IdentityStore::ListGroupMembershipsForMemberRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_group_memberships_for_member(@input)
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
    include ::Iterator(::AWS::IdentityStore::ListGroupsResponse)

    @input : ::AWS::IdentityStore::ListGroupsRequest

    def initialize(@client : ::AWS::IdentityStore::Client, input : ::AWS::IdentityStore::ListGroupsRequest)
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

  class ListIdentityStores
    include ::Iterator(::AWS::IdentityStore::ListIdentityStoresResponse)

    @input : ::AWS::IdentityStore::ListIdentityStoresRequest

    def initialize(@client : ::AWS::IdentityStore::Client, input : ::AWS::IdentityStore::ListIdentityStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_identity_stores(@input)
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
    include ::Iterator(::AWS::IdentityStore::ListUsersResponse)

    @input : ::AWS::IdentityStore::ListUsersRequest

    def initialize(@client : ::AWS::IdentityStore::Client, input : ::AWS::IdentityStore::ListUsersRequest)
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

class AWS::IdentityStore::ListGroupMembershipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IdentityStore::ListGroupMembershipsForMemberRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IdentityStore::ListGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IdentityStore::ListIdentityStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IdentityStore::ListUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
