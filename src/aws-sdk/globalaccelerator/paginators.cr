module AWS::GlobalAccelerator::Paginators
  class ListAccelerators
    include ::Iterator(::AWS::GlobalAccelerator::ListAcceleratorsResponse)

    @input : ::AWS::GlobalAccelerator::ListAcceleratorsRequest

    def initialize(@client : ::AWS::GlobalAccelerator::Client, input : ::AWS::GlobalAccelerator::ListAcceleratorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_accelerators(@input)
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

  class ListByoipCidrs
    include ::Iterator(::AWS::GlobalAccelerator::ListByoipCidrsResponse)

    @input : ::AWS::GlobalAccelerator::ListByoipCidrsRequest

    def initialize(@client : ::AWS::GlobalAccelerator::Client, input : ::AWS::GlobalAccelerator::ListByoipCidrsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_byoip_cidrs(@input)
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

  class ListCrossAccountAttachments
    include ::Iterator(::AWS::GlobalAccelerator::ListCrossAccountAttachmentsResponse)

    @input : ::AWS::GlobalAccelerator::ListCrossAccountAttachmentsRequest

    def initialize(@client : ::AWS::GlobalAccelerator::Client, input : ::AWS::GlobalAccelerator::ListCrossAccountAttachmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cross_account_attachments(@input)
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

  class ListCrossAccountResources
    include ::Iterator(::AWS::GlobalAccelerator::ListCrossAccountResourcesResponse)

    @input : ::AWS::GlobalAccelerator::ListCrossAccountResourcesRequest

    def initialize(@client : ::AWS::GlobalAccelerator::Client, input : ::AWS::GlobalAccelerator::ListCrossAccountResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cross_account_resources(@input)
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

  class ListCustomRoutingAccelerators
    include ::Iterator(::AWS::GlobalAccelerator::ListCustomRoutingAcceleratorsResponse)

    @input : ::AWS::GlobalAccelerator::ListCustomRoutingAcceleratorsRequest

    def initialize(@client : ::AWS::GlobalAccelerator::Client, input : ::AWS::GlobalAccelerator::ListCustomRoutingAcceleratorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_routing_accelerators(@input)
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

  class ListCustomRoutingEndpointGroups
    include ::Iterator(::AWS::GlobalAccelerator::ListCustomRoutingEndpointGroupsResponse)

    @input : ::AWS::GlobalAccelerator::ListCustomRoutingEndpointGroupsRequest

    def initialize(@client : ::AWS::GlobalAccelerator::Client, input : ::AWS::GlobalAccelerator::ListCustomRoutingEndpointGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_routing_endpoint_groups(@input)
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

  class ListCustomRoutingListeners
    include ::Iterator(::AWS::GlobalAccelerator::ListCustomRoutingListenersResponse)

    @input : ::AWS::GlobalAccelerator::ListCustomRoutingListenersRequest

    def initialize(@client : ::AWS::GlobalAccelerator::Client, input : ::AWS::GlobalAccelerator::ListCustomRoutingListenersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_routing_listeners(@input)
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

  class ListCustomRoutingPortMappings
    include ::Iterator(::AWS::GlobalAccelerator::ListCustomRoutingPortMappingsResponse)

    @input : ::AWS::GlobalAccelerator::ListCustomRoutingPortMappingsRequest

    def initialize(@client : ::AWS::GlobalAccelerator::Client, input : ::AWS::GlobalAccelerator::ListCustomRoutingPortMappingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_routing_port_mappings(@input)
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

  class ListCustomRoutingPortMappingsByDestination
    include ::Iterator(::AWS::GlobalAccelerator::ListCustomRoutingPortMappingsByDestinationResponse)

    @input : ::AWS::GlobalAccelerator::ListCustomRoutingPortMappingsByDestinationRequest

    def initialize(@client : ::AWS::GlobalAccelerator::Client, input : ::AWS::GlobalAccelerator::ListCustomRoutingPortMappingsByDestinationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_routing_port_mappings_by_destination(@input)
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

  class ListEndpointGroups
    include ::Iterator(::AWS::GlobalAccelerator::ListEndpointGroupsResponse)

    @input : ::AWS::GlobalAccelerator::ListEndpointGroupsRequest

    def initialize(@client : ::AWS::GlobalAccelerator::Client, input : ::AWS::GlobalAccelerator::ListEndpointGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_endpoint_groups(@input)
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

  class ListListeners
    include ::Iterator(::AWS::GlobalAccelerator::ListListenersResponse)

    @input : ::AWS::GlobalAccelerator::ListListenersRequest

    def initialize(@client : ::AWS::GlobalAccelerator::Client, input : ::AWS::GlobalAccelerator::ListListenersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_listeners(@input)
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

class AWS::GlobalAccelerator::ListAcceleratorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GlobalAccelerator::ListByoipCidrsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GlobalAccelerator::ListCrossAccountAttachmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GlobalAccelerator::ListCrossAccountResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GlobalAccelerator::ListCustomRoutingAcceleratorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GlobalAccelerator::ListCustomRoutingEndpointGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GlobalAccelerator::ListCustomRoutingListenersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GlobalAccelerator::ListCustomRoutingPortMappingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GlobalAccelerator::ListCustomRoutingPortMappingsByDestinationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GlobalAccelerator::ListEndpointGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GlobalAccelerator::ListListenersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
