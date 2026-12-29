module AWS::ChimeSDKVoice::Paginators
  class ListPhoneNumberOrders
    include ::Iterator(::AWS::ChimeSDKVoice::ListPhoneNumberOrdersResponse)

    @input : ::AWS::ChimeSDKVoice::ListPhoneNumberOrdersRequest

    def initialize(@client : ::AWS::ChimeSDKVoice::Client, input : ::AWS::ChimeSDKVoice::ListPhoneNumberOrdersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_phone_number_orders(@input)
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

  class ListPhoneNumbers
    include ::Iterator(::AWS::ChimeSDKVoice::ListPhoneNumbersResponse)

    @input : ::AWS::ChimeSDKVoice::ListPhoneNumbersRequest

    def initialize(@client : ::AWS::ChimeSDKVoice::Client, input : ::AWS::ChimeSDKVoice::ListPhoneNumbersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_phone_numbers(@input)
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

  class ListProxySessions
    include ::Iterator(::AWS::ChimeSDKVoice::ListProxySessionsResponse)

    @input : ::AWS::ChimeSDKVoice::ListProxySessionsRequest

    def initialize(@client : ::AWS::ChimeSDKVoice::Client, input : ::AWS::ChimeSDKVoice::ListProxySessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_proxy_sessions(@input)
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

  class ListSipMediaApplications
    include ::Iterator(::AWS::ChimeSDKVoice::ListSipMediaApplicationsResponse)

    @input : ::AWS::ChimeSDKVoice::ListSipMediaApplicationsRequest

    def initialize(@client : ::AWS::ChimeSDKVoice::Client, input : ::AWS::ChimeSDKVoice::ListSipMediaApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sip_media_applications(@input)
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

  class ListSipRules
    include ::Iterator(::AWS::ChimeSDKVoice::ListSipRulesResponse)

    @input : ::AWS::ChimeSDKVoice::ListSipRulesRequest

    def initialize(@client : ::AWS::ChimeSDKVoice::Client, input : ::AWS::ChimeSDKVoice::ListSipRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sip_rules(@input)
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

  class ListVoiceConnectorGroups
    include ::Iterator(::AWS::ChimeSDKVoice::ListVoiceConnectorGroupsResponse)

    @input : ::AWS::ChimeSDKVoice::ListVoiceConnectorGroupsRequest

    def initialize(@client : ::AWS::ChimeSDKVoice::Client, input : ::AWS::ChimeSDKVoice::ListVoiceConnectorGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_voice_connector_groups(@input)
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

  class ListVoiceConnectors
    include ::Iterator(::AWS::ChimeSDKVoice::ListVoiceConnectorsResponse)

    @input : ::AWS::ChimeSDKVoice::ListVoiceConnectorsRequest

    def initialize(@client : ::AWS::ChimeSDKVoice::Client, input : ::AWS::ChimeSDKVoice::ListVoiceConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_voice_connectors(@input)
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

  class ListVoiceProfileDomains
    include ::Iterator(::AWS::ChimeSDKVoice::ListVoiceProfileDomainsResponse)

    @input : ::AWS::ChimeSDKVoice::ListVoiceProfileDomainsRequest

    def initialize(@client : ::AWS::ChimeSDKVoice::Client, input : ::AWS::ChimeSDKVoice::ListVoiceProfileDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_voice_profile_domains(@input)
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

  class ListVoiceProfiles
    include ::Iterator(::AWS::ChimeSDKVoice::ListVoiceProfilesResponse)

    @input : ::AWS::ChimeSDKVoice::ListVoiceProfilesRequest

    def initialize(@client : ::AWS::ChimeSDKVoice::Client, input : ::AWS::ChimeSDKVoice::ListVoiceProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_voice_profiles(@input)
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

  class SearchAvailablePhoneNumbers
    include ::Iterator(::AWS::ChimeSDKVoice::SearchAvailablePhoneNumbersResponse)

    @input : ::AWS::ChimeSDKVoice::SearchAvailablePhoneNumbersRequest

    def initialize(@client : ::AWS::ChimeSDKVoice::Client, input : ::AWS::ChimeSDKVoice::SearchAvailablePhoneNumbersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_available_phone_numbers(@input)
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

class AWS::ChimeSDKVoice::ListPhoneNumberOrdersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKVoice::ListPhoneNumbersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKVoice::ListProxySessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKVoice::ListSipMediaApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKVoice::ListSipRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKVoice::ListVoiceConnectorGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKVoice::ListVoiceConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKVoice::ListVoiceProfileDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKVoice::ListVoiceProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKVoice::SearchAvailablePhoneNumbersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
