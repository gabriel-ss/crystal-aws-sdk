module AWS::Wickr::Paginators
  class ListBlockedGuestUsers
    include ::Iterator(::AWS::Wickr::ListBlockedGuestUsersResponse)

    @input : ::AWS::Wickr::ListBlockedGuestUsersRequest

    def initialize(@client : ::AWS::Wickr::Client, input : ::AWS::Wickr::ListBlockedGuestUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_blocked_guest_users(@input)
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

  class ListBots
    include ::Iterator(::AWS::Wickr::ListBotsResponse)

    @input : ::AWS::Wickr::ListBotsRequest

    def initialize(@client : ::AWS::Wickr::Client, input : ::AWS::Wickr::ListBotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bots(@input)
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

  class ListDevicesForUser
    include ::Iterator(::AWS::Wickr::ListDevicesForUserResponse)

    @input : ::AWS::Wickr::ListDevicesForUserRequest

    def initialize(@client : ::AWS::Wickr::Client, input : ::AWS::Wickr::ListDevicesForUserRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_devices_for_user(@input)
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

  class ListGuestUsers
    include ::Iterator(::AWS::Wickr::ListGuestUsersResponse)

    @input : ::AWS::Wickr::ListGuestUsersRequest

    def initialize(@client : ::AWS::Wickr::Client, input : ::AWS::Wickr::ListGuestUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_guest_users(@input)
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

  class ListSecurityGroups
    include ::Iterator(::AWS::Wickr::ListSecurityGroupsResponse)

    @input : ::AWS::Wickr::ListSecurityGroupsRequest

    def initialize(@client : ::AWS::Wickr::Client, input : ::AWS::Wickr::ListSecurityGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_groups(@input)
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

  class ListSecurityGroupUsers
    include ::Iterator(::AWS::Wickr::ListSecurityGroupUsersResponse)

    @input : ::AWS::Wickr::ListSecurityGroupUsersRequest

    def initialize(@client : ::AWS::Wickr::Client, input : ::AWS::Wickr::ListSecurityGroupUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_group_users(@input)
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
    include ::Iterator(::AWS::Wickr::ListUsersResponse)

    @input : ::AWS::Wickr::ListUsersRequest

    def initialize(@client : ::AWS::Wickr::Client, input : ::AWS::Wickr::ListUsersRequest)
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

  class ListNetworks
    include ::Iterator(::AWS::Wickr::ListNetworksResponse)

    @input : ::AWS::Wickr::ListNetworksRequest

    def initialize(@client : ::AWS::Wickr::Client, input : ::AWS::Wickr::ListNetworksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_networks(@input)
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

class AWS::Wickr::ListBlockedGuestUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wickr::ListBotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wickr::ListDevicesForUserRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wickr::ListGuestUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wickr::ListSecurityGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wickr::ListSecurityGroupUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wickr::ListUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wickr::ListNetworksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
