module AWS::IVS::Paginators
  class ListAdConfigurations
    include ::Iterator(::AWS::IVS::ListAdConfigurationsResponse)

    @input : ::AWS::IVS::ListAdConfigurationsRequest

    def initialize(@client : ::AWS::IVS::Client, input : ::AWS::IVS::ListAdConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ad_configurations(@input)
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
    include ::Iterator(::AWS::IVS::ListChannelsResponse)

    @input : ::AWS::IVS::ListChannelsRequest

    def initialize(@client : ::AWS::IVS::Client, input : ::AWS::IVS::ListChannelsRequest)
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

  class ListFailoverSlateConfigurations
    include ::Iterator(::AWS::IVS::ListFailoverSlateConfigurationsResponse)

    @input : ::AWS::IVS::ListFailoverSlateConfigurationsRequest

    def initialize(@client : ::AWS::IVS::Client, input : ::AWS::IVS::ListFailoverSlateConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_failover_slate_configurations(@input)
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

  class ListPlaybackKeyPairs
    include ::Iterator(::AWS::IVS::ListPlaybackKeyPairsResponse)

    @input : ::AWS::IVS::ListPlaybackKeyPairsRequest

    def initialize(@client : ::AWS::IVS::Client, input : ::AWS::IVS::ListPlaybackKeyPairsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_playback_key_pairs(@input)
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

  class ListPlaybackRestrictionPolicies
    include ::Iterator(::AWS::IVS::ListPlaybackRestrictionPoliciesResponse)

    @input : ::AWS::IVS::ListPlaybackRestrictionPoliciesRequest

    def initialize(@client : ::AWS::IVS::Client, input : ::AWS::IVS::ListPlaybackRestrictionPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_playback_restriction_policies(@input)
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

  class ListRecordingConfigurations
    include ::Iterator(::AWS::IVS::ListRecordingConfigurationsResponse)

    @input : ::AWS::IVS::ListRecordingConfigurationsRequest

    def initialize(@client : ::AWS::IVS::Client, input : ::AWS::IVS::ListRecordingConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recording_configurations(@input)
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

  class ListStreamKeys
    include ::Iterator(::AWS::IVS::ListStreamKeysResponse)

    @input : ::AWS::IVS::ListStreamKeysRequest

    def initialize(@client : ::AWS::IVS::Client, input : ::AWS::IVS::ListStreamKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stream_keys(@input)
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

  class ListStreams
    include ::Iterator(::AWS::IVS::ListStreamsResponse)

    @input : ::AWS::IVS::ListStreamsRequest

    def initialize(@client : ::AWS::IVS::Client, input : ::AWS::IVS::ListStreamsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_streams(@input)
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

  class ListStreamSessions
    include ::Iterator(::AWS::IVS::ListStreamSessionsResponse)

    @input : ::AWS::IVS::ListStreamSessionsRequest

    def initialize(@client : ::AWS::IVS::Client, input : ::AWS::IVS::ListStreamSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stream_sessions(@input)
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

class AWS::IVS::ListAdConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVS::ListChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVS::ListFailoverSlateConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVS::ListPlaybackKeyPairsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVS::ListPlaybackRestrictionPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVS::ListRecordingConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVS::ListStreamKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVS::ListStreamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVS::ListStreamSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
