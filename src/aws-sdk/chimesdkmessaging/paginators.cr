module AWS::ChimeSDKMessaging::Paginators
  class ListChannelBans
    include ::Iterator(::AWS::ChimeSDKMessaging::ListChannelBansResponse)

    @input : ::AWS::ChimeSDKMessaging::ListChannelBansRequest

    def initialize(@client : ::AWS::ChimeSDKMessaging::Client, input : ::AWS::ChimeSDKMessaging::ListChannelBansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channel_bans(@input)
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

  class ListChannelFlows
    include ::Iterator(::AWS::ChimeSDKMessaging::ListChannelFlowsResponse)

    @input : ::AWS::ChimeSDKMessaging::ListChannelFlowsRequest

    def initialize(@client : ::AWS::ChimeSDKMessaging::Client, input : ::AWS::ChimeSDKMessaging::ListChannelFlowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channel_flows(@input)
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

  class ListChannelMemberships
    include ::Iterator(::AWS::ChimeSDKMessaging::ListChannelMembershipsResponse)

    @input : ::AWS::ChimeSDKMessaging::ListChannelMembershipsRequest

    def initialize(@client : ::AWS::ChimeSDKMessaging::Client, input : ::AWS::ChimeSDKMessaging::ListChannelMembershipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channel_memberships(@input)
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

  class ListChannelMembershipsForAppInstanceUser
    include ::Iterator(::AWS::ChimeSDKMessaging::ListChannelMembershipsForAppInstanceUserResponse)

    @input : ::AWS::ChimeSDKMessaging::ListChannelMembershipsForAppInstanceUserRequest

    def initialize(@client : ::AWS::ChimeSDKMessaging::Client, input : ::AWS::ChimeSDKMessaging::ListChannelMembershipsForAppInstanceUserRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channel_memberships_for_app_instance_user(@input)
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

  class ListChannelMessages
    include ::Iterator(::AWS::ChimeSDKMessaging::ListChannelMessagesResponse)

    @input : ::AWS::ChimeSDKMessaging::ListChannelMessagesRequest

    def initialize(@client : ::AWS::ChimeSDKMessaging::Client, input : ::AWS::ChimeSDKMessaging::ListChannelMessagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channel_messages(@input)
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

  class ListChannelModerators
    include ::Iterator(::AWS::ChimeSDKMessaging::ListChannelModeratorsResponse)

    @input : ::AWS::ChimeSDKMessaging::ListChannelModeratorsRequest

    def initialize(@client : ::AWS::ChimeSDKMessaging::Client, input : ::AWS::ChimeSDKMessaging::ListChannelModeratorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channel_moderators(@input)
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

  class ListChannels
    include ::Iterator(::AWS::ChimeSDKMessaging::ListChannelsResponse)

    @input : ::AWS::ChimeSDKMessaging::ListChannelsRequest

    def initialize(@client : ::AWS::ChimeSDKMessaging::Client, input : ::AWS::ChimeSDKMessaging::ListChannelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channels(@input)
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

  class ListChannelsAssociatedWithChannelFlow
    include ::Iterator(::AWS::ChimeSDKMessaging::ListChannelsAssociatedWithChannelFlowResponse)

    @input : ::AWS::ChimeSDKMessaging::ListChannelsAssociatedWithChannelFlowRequest

    def initialize(@client : ::AWS::ChimeSDKMessaging::Client, input : ::AWS::ChimeSDKMessaging::ListChannelsAssociatedWithChannelFlowRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channels_associated_with_channel_flow(@input)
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

  class ListChannelsModeratedByAppInstanceUser
    include ::Iterator(::AWS::ChimeSDKMessaging::ListChannelsModeratedByAppInstanceUserResponse)

    @input : ::AWS::ChimeSDKMessaging::ListChannelsModeratedByAppInstanceUserRequest

    def initialize(@client : ::AWS::ChimeSDKMessaging::Client, input : ::AWS::ChimeSDKMessaging::ListChannelsModeratedByAppInstanceUserRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channels_moderated_by_app_instance_user(@input)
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

  class ListSubChannels
    include ::Iterator(::AWS::ChimeSDKMessaging::ListSubChannelsResponse)

    @input : ::AWS::ChimeSDKMessaging::ListSubChannelsRequest

    def initialize(@client : ::AWS::ChimeSDKMessaging::Client, input : ::AWS::ChimeSDKMessaging::ListSubChannelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sub_channels(@input)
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

  class SearchChannels
    include ::Iterator(::AWS::ChimeSDKMessaging::SearchChannelsResponse)

    @input : ::AWS::ChimeSDKMessaging::SearchChannelsRequest

    def initialize(@client : ::AWS::ChimeSDKMessaging::Client, input : ::AWS::ChimeSDKMessaging::SearchChannelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_channels(@input)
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

class AWS::ChimeSDKMessaging::ListChannelBansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKMessaging::ListChannelFlowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKMessaging::ListChannelMembershipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKMessaging::ListChannelMembershipsForAppInstanceUserRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKMessaging::ListChannelMessagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKMessaging::ListChannelModeratorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKMessaging::ListChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKMessaging::ListChannelsAssociatedWithChannelFlowRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKMessaging::ListChannelsModeratedByAppInstanceUserRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKMessaging::ListSubChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKMessaging::SearchChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
