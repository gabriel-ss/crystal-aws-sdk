module AWS::PcaConnectorAd::Paginators
  class ListConnectors
    include ::Iterator(::AWS::PcaConnectorAd::ListConnectorsResponse)

    @input : ::AWS::PcaConnectorAd::ListConnectorsRequest

    def initialize(@client : ::AWS::PcaConnectorAd::Client, input : ::AWS::PcaConnectorAd::ListConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connectors(@input)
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

  class ListDirectoryRegistrations
    include ::Iterator(::AWS::PcaConnectorAd::ListDirectoryRegistrationsResponse)

    @input : ::AWS::PcaConnectorAd::ListDirectoryRegistrationsRequest

    def initialize(@client : ::AWS::PcaConnectorAd::Client, input : ::AWS::PcaConnectorAd::ListDirectoryRegistrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_directory_registrations(@input)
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

  class ListServicePrincipalNames
    include ::Iterator(::AWS::PcaConnectorAd::ListServicePrincipalNamesResponse)

    @input : ::AWS::PcaConnectorAd::ListServicePrincipalNamesRequest

    def initialize(@client : ::AWS::PcaConnectorAd::Client, input : ::AWS::PcaConnectorAd::ListServicePrincipalNamesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_principal_names(@input)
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

  class ListTemplateGroupAccessControlEntries
    include ::Iterator(::AWS::PcaConnectorAd::ListTemplateGroupAccessControlEntriesResponse)

    @input : ::AWS::PcaConnectorAd::ListTemplateGroupAccessControlEntriesRequest

    def initialize(@client : ::AWS::PcaConnectorAd::Client, input : ::AWS::PcaConnectorAd::ListTemplateGroupAccessControlEntriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_template_group_access_control_entries(@input)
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

  class ListTemplates
    include ::Iterator(::AWS::PcaConnectorAd::ListTemplatesResponse)

    @input : ::AWS::PcaConnectorAd::ListTemplatesRequest

    def initialize(@client : ::AWS::PcaConnectorAd::Client, input : ::AWS::PcaConnectorAd::ListTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_templates(@input)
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

class AWS::PcaConnectorAd::ListConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PcaConnectorAd::ListDirectoryRegistrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PcaConnectorAd::ListServicePrincipalNamesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PcaConnectorAd::ListTemplateGroupAccessControlEntriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PcaConnectorAd::ListTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
