module AWS::DirectoryServiceData::Paginators
  class ListGroupMembers
    include ::Iterator(::AWS::DirectoryServiceData::ListGroupMembersResponse)

    @input : ::AWS::DirectoryServiceData::ListGroupMembersRequest

    def initialize(@client : ::AWS::DirectoryServiceData::Client, input : ::AWS::DirectoryServiceData::ListGroupMembersRequest)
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
    include ::Iterator(::AWS::DirectoryServiceData::ListGroupsResponse)

    @input : ::AWS::DirectoryServiceData::ListGroupsRequest

    def initialize(@client : ::AWS::DirectoryServiceData::Client, input : ::AWS::DirectoryServiceData::ListGroupsRequest)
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

  class ListGroupsForMember
    include ::Iterator(::AWS::DirectoryServiceData::ListGroupsForMemberResponse)

    @input : ::AWS::DirectoryServiceData::ListGroupsForMemberRequest

    def initialize(@client : ::AWS::DirectoryServiceData::Client, input : ::AWS::DirectoryServiceData::ListGroupsForMemberRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_groups_for_member(@input)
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
    include ::Iterator(::AWS::DirectoryServiceData::ListUsersResponse)

    @input : ::AWS::DirectoryServiceData::ListUsersRequest

    def initialize(@client : ::AWS::DirectoryServiceData::Client, input : ::AWS::DirectoryServiceData::ListUsersRequest)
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

  class SearchGroups
    include ::Iterator(::AWS::DirectoryServiceData::SearchGroupsResponse)

    @input : ::AWS::DirectoryServiceData::SearchGroupsRequest

    def initialize(@client : ::AWS::DirectoryServiceData::Client, input : ::AWS::DirectoryServiceData::SearchGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_groups(@input)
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

  class SearchUsers
    include ::Iterator(::AWS::DirectoryServiceData::SearchUsersResponse)

    @input : ::AWS::DirectoryServiceData::SearchUsersRequest

    def initialize(@client : ::AWS::DirectoryServiceData::Client, input : ::AWS::DirectoryServiceData::SearchUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_users(@input)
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

class AWS::DirectoryServiceData::ListGroupMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryServiceData::ListGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryServiceData::ListGroupsForMemberRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryServiceData::ListUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryServiceData::SearchGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryServiceData::SearchUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
