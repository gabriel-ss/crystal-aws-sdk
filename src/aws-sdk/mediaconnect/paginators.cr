module AWS::MediaConnect::Paginators
  class ListEntitlements
    include ::Iterator(::AWS::MediaConnect::ListEntitlementsResponse)

    @input : ::AWS::MediaConnect::ListEntitlementsRequest

    def initialize(@client : ::AWS::MediaConnect::Client, input : ::AWS::MediaConnect::ListEntitlementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_entitlements(@input)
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

  class ListBridges
    include ::Iterator(::AWS::MediaConnect::ListBridgesResponse)

    @input : ::AWS::MediaConnect::ListBridgesRequest

    def initialize(@client : ::AWS::MediaConnect::Client, input : ::AWS::MediaConnect::ListBridgesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bridges(@input)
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

  class ListDestinationEndpoints
    include ::Iterator(::AWS::MediaConnect::ListDestinationEndpointsResponse)

    @input : ::AWS::MediaConnect::ListDestinationEndpointsRequest

    def initialize(@client : ::AWS::MediaConnect::Client, input : ::AWS::MediaConnect::ListDestinationEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_destination_endpoints(@input)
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

  class ListFlows
    include ::Iterator(::AWS::MediaConnect::ListFlowsResponse)

    @input : ::AWS::MediaConnect::ListFlowsRequest

    def initialize(@client : ::AWS::MediaConnect::Client, input : ::AWS::MediaConnect::ListFlowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flows(@input)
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

  class ListGatewayInstances
    include ::Iterator(::AWS::MediaConnect::ListGatewayInstancesResponse)

    @input : ::AWS::MediaConnect::ListGatewayInstancesRequest

    def initialize(@client : ::AWS::MediaConnect::Client, input : ::AWS::MediaConnect::ListGatewayInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_gateway_instances(@input)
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

  class ListGateways
    include ::Iterator(::AWS::MediaConnect::ListGatewaysResponse)

    @input : ::AWS::MediaConnect::ListGatewaysRequest

    def initialize(@client : ::AWS::MediaConnect::Client, input : ::AWS::MediaConnect::ListGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_gateways(@input)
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

  class ListOfferings
    include ::Iterator(::AWS::MediaConnect::ListOfferingsResponse)

    @input : ::AWS::MediaConnect::ListOfferingsRequest

    def initialize(@client : ::AWS::MediaConnect::Client, input : ::AWS::MediaConnect::ListOfferingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_offerings(@input)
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

  class ListReservations
    include ::Iterator(::AWS::MediaConnect::ListReservationsResponse)

    @input : ::AWS::MediaConnect::ListReservationsRequest

    def initialize(@client : ::AWS::MediaConnect::Client, input : ::AWS::MediaConnect::ListReservationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_reservations(@input)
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

  class ListRouterInputs
    include ::Iterator(::AWS::MediaConnect::ListRouterInputsResponse)

    @input : ::AWS::MediaConnect::ListRouterInputsRequest

    def initialize(@client : ::AWS::MediaConnect::Client, input : ::AWS::MediaConnect::ListRouterInputsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_router_inputs(@input)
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

  class ListRouterNetworkInterfaces
    include ::Iterator(::AWS::MediaConnect::ListRouterNetworkInterfacesResponse)

    @input : ::AWS::MediaConnect::ListRouterNetworkInterfacesRequest

    def initialize(@client : ::AWS::MediaConnect::Client, input : ::AWS::MediaConnect::ListRouterNetworkInterfacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_router_network_interfaces(@input)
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

  class ListRouterOutputs
    include ::Iterator(::AWS::MediaConnect::ListRouterOutputsResponse)

    @input : ::AWS::MediaConnect::ListRouterOutputsRequest

    def initialize(@client : ::AWS::MediaConnect::Client, input : ::AWS::MediaConnect::ListRouterOutputsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_router_outputs(@input)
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

  class ListSourceEndpoints
    include ::Iterator(::AWS::MediaConnect::ListSourceEndpointsResponse)

    @input : ::AWS::MediaConnect::ListSourceEndpointsRequest

    def initialize(@client : ::AWS::MediaConnect::Client, input : ::AWS::MediaConnect::ListSourceEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_source_endpoints(@input)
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

class AWS::MediaConnect::ListEntitlementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConnect::ListBridgesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConnect::ListDestinationEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConnect::ListFlowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConnect::ListGatewayInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConnect::ListGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConnect::ListOfferingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConnect::ListReservationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConnect::ListRouterInputsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConnect::ListRouterNetworkInterfacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConnect::ListRouterOutputsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConnect::ListSourceEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
