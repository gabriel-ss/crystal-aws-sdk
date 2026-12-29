module AWS::RTBFabric::Paginators
  class ListAvailableModules
    include ::Iterator(::AWS::RTBFabric::ListAvailableModulesResponse)

    @input : ::AWS::RTBFabric::ListAvailableModulesRequest

    def initialize(@client : ::AWS::RTBFabric::Client, input : ::AWS::RTBFabric::ListAvailableModulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_available_modules(@input)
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

  class ListAvailableModuleVersions
    include ::Iterator(::AWS::RTBFabric::ListAvailableModuleVersionsResponse)

    @input : ::AWS::RTBFabric::ListAvailableModuleVersionsRequest

    def initialize(@client : ::AWS::RTBFabric::Client, input : ::AWS::RTBFabric::ListAvailableModuleVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_available_module_versions(@input)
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

  class ListRequesterGateways
    include ::Iterator(::AWS::RTBFabric::ListRequesterGatewaysResponse)

    @input : ::AWS::RTBFabric::ListRequesterGatewaysRequest

    def initialize(@client : ::AWS::RTBFabric::Client, input : ::AWS::RTBFabric::ListRequesterGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_requester_gateways(@input)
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

  class ListResponderGateways
    include ::Iterator(::AWS::RTBFabric::ListResponderGatewaysResponse)

    @input : ::AWS::RTBFabric::ListResponderGatewaysRequest

    def initialize(@client : ::AWS::RTBFabric::Client, input : ::AWS::RTBFabric::ListResponderGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_responder_gateways(@input)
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

  class ListLinks
    include ::Iterator(::AWS::RTBFabric::ListLinksResponse)

    @input : ::AWS::RTBFabric::ListLinksRequest

    def initialize(@client : ::AWS::RTBFabric::Client, input : ::AWS::RTBFabric::ListLinksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_links(@input)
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

  class ListLinkRoutingRules
    include ::Iterator(::AWS::RTBFabric::ListLinkRoutingRulesResponse)

    @input : ::AWS::RTBFabric::ListLinkRoutingRulesRequest

    def initialize(@client : ::AWS::RTBFabric::Client, input : ::AWS::RTBFabric::ListLinkRoutingRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_link_routing_rules(@input)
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

  class ListUpdates
    include ::Iterator(::AWS::RTBFabric::ListUpdatesResponse)

    @input : ::AWS::RTBFabric::ListUpdatesRequest

    def initialize(@client : ::AWS::RTBFabric::Client, input : ::AWS::RTBFabric::ListUpdatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_updates(@input)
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

  class ListCertificateAssociations
    include ::Iterator(::AWS::RTBFabric::ListCertificateAssociationsResponse)

    @input : ::AWS::RTBFabric::ListCertificateAssociationsRequest

    def initialize(@client : ::AWS::RTBFabric::Client, input : ::AWS::RTBFabric::ListCertificateAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_certificate_associations(@input)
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

class AWS::RTBFabric::ListAvailableModulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RTBFabric::ListAvailableModuleVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RTBFabric::ListRequesterGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RTBFabric::ListResponderGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RTBFabric::ListLinksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RTBFabric::ListLinkRoutingRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RTBFabric::ListUpdatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RTBFabric::ListCertificateAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
