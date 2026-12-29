module AWS::WorkSpacesWeb::Paginators
  class ListSessions
    include ::Iterator(::AWS::WorkSpacesWeb::ListSessionsResponse)

    @input : ::AWS::WorkSpacesWeb::ListSessionsRequest

    def initialize(@client : ::AWS::WorkSpacesWeb::Client, input : ::AWS::WorkSpacesWeb::ListSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sessions(@input)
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

  class ListBrowserSettings
    include ::Iterator(::AWS::WorkSpacesWeb::ListBrowserSettingsResponse)

    @input : ::AWS::WorkSpacesWeb::ListBrowserSettingsRequest

    def initialize(@client : ::AWS::WorkSpacesWeb::Client, input : ::AWS::WorkSpacesWeb::ListBrowserSettingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_browser_settings(@input)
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

  class ListDataProtectionSettings
    include ::Iterator(::AWS::WorkSpacesWeb::ListDataProtectionSettingsResponse)

    @input : ::AWS::WorkSpacesWeb::ListDataProtectionSettingsRequest

    def initialize(@client : ::AWS::WorkSpacesWeb::Client, input : ::AWS::WorkSpacesWeb::ListDataProtectionSettingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_protection_settings(@input)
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
    include ::Iterator(::AWS::WorkSpacesWeb::ListIdentityProvidersResponse)

    @input : ::AWS::WorkSpacesWeb::ListIdentityProvidersRequest

    def initialize(@client : ::AWS::WorkSpacesWeb::Client, input : ::AWS::WorkSpacesWeb::ListIdentityProvidersRequest)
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

  class ListIpAccessSettings
    include ::Iterator(::AWS::WorkSpacesWeb::ListIpAccessSettingsResponse)

    @input : ::AWS::WorkSpacesWeb::ListIpAccessSettingsRequest

    def initialize(@client : ::AWS::WorkSpacesWeb::Client, input : ::AWS::WorkSpacesWeb::ListIpAccessSettingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ip_access_settings(@input)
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

  class ListNetworkSettings
    include ::Iterator(::AWS::WorkSpacesWeb::ListNetworkSettingsResponse)

    @input : ::AWS::WorkSpacesWeb::ListNetworkSettingsRequest

    def initialize(@client : ::AWS::WorkSpacesWeb::Client, input : ::AWS::WorkSpacesWeb::ListNetworkSettingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_settings(@input)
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

  class ListPortals
    include ::Iterator(::AWS::WorkSpacesWeb::ListPortalsResponse)

    @input : ::AWS::WorkSpacesWeb::ListPortalsRequest

    def initialize(@client : ::AWS::WorkSpacesWeb::Client, input : ::AWS::WorkSpacesWeb::ListPortalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_portals(@input)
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

  class ListSessionLoggers
    include ::Iterator(::AWS::WorkSpacesWeb::ListSessionLoggersResponse)

    @input : ::AWS::WorkSpacesWeb::ListSessionLoggersRequest

    def initialize(@client : ::AWS::WorkSpacesWeb::Client, input : ::AWS::WorkSpacesWeb::ListSessionLoggersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_session_loggers(@input)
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

  class ListTrustStores
    include ::Iterator(::AWS::WorkSpacesWeb::ListTrustStoresResponse)

    @input : ::AWS::WorkSpacesWeb::ListTrustStoresRequest

    def initialize(@client : ::AWS::WorkSpacesWeb::Client, input : ::AWS::WorkSpacesWeb::ListTrustStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_trust_stores(@input)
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

  class ListTrustStoreCertificates
    include ::Iterator(::AWS::WorkSpacesWeb::ListTrustStoreCertificatesResponse)

    @input : ::AWS::WorkSpacesWeb::ListTrustStoreCertificatesRequest

    def initialize(@client : ::AWS::WorkSpacesWeb::Client, input : ::AWS::WorkSpacesWeb::ListTrustStoreCertificatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_trust_store_certificates(@input)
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

  class ListUserAccessLoggingSettings
    include ::Iterator(::AWS::WorkSpacesWeb::ListUserAccessLoggingSettingsResponse)

    @input : ::AWS::WorkSpacesWeb::ListUserAccessLoggingSettingsRequest

    def initialize(@client : ::AWS::WorkSpacesWeb::Client, input : ::AWS::WorkSpacesWeb::ListUserAccessLoggingSettingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_user_access_logging_settings(@input)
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

  class ListUserSettings
    include ::Iterator(::AWS::WorkSpacesWeb::ListUserSettingsResponse)

    @input : ::AWS::WorkSpacesWeb::ListUserSettingsRequest

    def initialize(@client : ::AWS::WorkSpacesWeb::Client, input : ::AWS::WorkSpacesWeb::ListUserSettingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_user_settings(@input)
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

class AWS::WorkSpacesWeb::ListSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpacesWeb::ListBrowserSettingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpacesWeb::ListDataProtectionSettingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpacesWeb::ListIdentityProvidersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpacesWeb::ListIpAccessSettingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpacesWeb::ListNetworkSettingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpacesWeb::ListPortalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpacesWeb::ListSessionLoggersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpacesWeb::ListTrustStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpacesWeb::ListTrustStoreCertificatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpacesWeb::ListUserAccessLoggingSettingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpacesWeb::ListUserSettingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
