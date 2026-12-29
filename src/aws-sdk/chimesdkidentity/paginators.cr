module AWS::ChimeSDKIdentity::Paginators
  class ListAppInstanceAdmins
    include ::Iterator(::AWS::ChimeSDKIdentity::ListAppInstanceAdminsResponse)

    @input : ::AWS::ChimeSDKIdentity::ListAppInstanceAdminsRequest

    def initialize(@client : ::AWS::ChimeSDKIdentity::Client, input : ::AWS::ChimeSDKIdentity::ListAppInstanceAdminsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_instance_admins(@input)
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

  class ListAppInstanceBots
    include ::Iterator(::AWS::ChimeSDKIdentity::ListAppInstanceBotsResponse)

    @input : ::AWS::ChimeSDKIdentity::ListAppInstanceBotsRequest

    def initialize(@client : ::AWS::ChimeSDKIdentity::Client, input : ::AWS::ChimeSDKIdentity::ListAppInstanceBotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_instance_bots(@input)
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

  class ListAppInstances
    include ::Iterator(::AWS::ChimeSDKIdentity::ListAppInstancesResponse)

    @input : ::AWS::ChimeSDKIdentity::ListAppInstancesRequest

    def initialize(@client : ::AWS::ChimeSDKIdentity::Client, input : ::AWS::ChimeSDKIdentity::ListAppInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_instances(@input)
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

  class ListAppInstanceUserEndpoints
    include ::Iterator(::AWS::ChimeSDKIdentity::ListAppInstanceUserEndpointsResponse)

    @input : ::AWS::ChimeSDKIdentity::ListAppInstanceUserEndpointsRequest

    def initialize(@client : ::AWS::ChimeSDKIdentity::Client, input : ::AWS::ChimeSDKIdentity::ListAppInstanceUserEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_instance_user_endpoints(@input)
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

  class ListAppInstanceUsers
    include ::Iterator(::AWS::ChimeSDKIdentity::ListAppInstanceUsersResponse)

    @input : ::AWS::ChimeSDKIdentity::ListAppInstanceUsersRequest

    def initialize(@client : ::AWS::ChimeSDKIdentity::Client, input : ::AWS::ChimeSDKIdentity::ListAppInstanceUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_instance_users(@input)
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

class AWS::ChimeSDKIdentity::ListAppInstanceAdminsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKIdentity::ListAppInstanceBotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKIdentity::ListAppInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKIdentity::ListAppInstanceUserEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKIdentity::ListAppInstanceUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
