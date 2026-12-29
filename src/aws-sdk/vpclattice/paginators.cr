module AWS::VPCLattice::Paginators
  class ListServiceNetworkVpcEndpointAssociations
    include ::Iterator(::AWS::VPCLattice::ListServiceNetworkVpcEndpointAssociationsResponse)

    @input : ::AWS::VPCLattice::ListServiceNetworkVpcEndpointAssociationsRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListServiceNetworkVpcEndpointAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_network_vpc_endpoint_associations(@input)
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

  class ListAccessLogSubscriptions
    include ::Iterator(::AWS::VPCLattice::ListAccessLogSubscriptionsResponse)

    @input : ::AWS::VPCLattice::ListAccessLogSubscriptionsRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListAccessLogSubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_log_subscriptions(@input)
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

  class ListDomainVerifications
    include ::Iterator(::AWS::VPCLattice::ListDomainVerificationsResponse)

    @input : ::AWS::VPCLattice::ListDomainVerificationsRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListDomainVerificationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domain_verifications(@input)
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
    include ::Iterator(::AWS::VPCLattice::ListListenersResponse)

    @input : ::AWS::VPCLattice::ListListenersRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListListenersRequest)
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

  class ListResourceConfigurations
    include ::Iterator(::AWS::VPCLattice::ListResourceConfigurationsResponse)

    @input : ::AWS::VPCLattice::ListResourceConfigurationsRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListResourceConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_configurations(@input)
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

  class ListResourceEndpointAssociations
    include ::Iterator(::AWS::VPCLattice::ListResourceEndpointAssociationsResponse)

    @input : ::AWS::VPCLattice::ListResourceEndpointAssociationsRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListResourceEndpointAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_endpoint_associations(@input)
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

  class ListResourceGateways
    include ::Iterator(::AWS::VPCLattice::ListResourceGatewaysResponse)

    @input : ::AWS::VPCLattice::ListResourceGatewaysRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListResourceGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_gateways(@input)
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

  class ListRules
    include ::Iterator(::AWS::VPCLattice::ListRulesResponse)

    @input : ::AWS::VPCLattice::ListRulesRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rules(@input)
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

  class ListServices
    include ::Iterator(::AWS::VPCLattice::ListServicesResponse)

    @input : ::AWS::VPCLattice::ListServicesRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListServicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_services(@input)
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

  class ListServiceNetworks
    include ::Iterator(::AWS::VPCLattice::ListServiceNetworksResponse)

    @input : ::AWS::VPCLattice::ListServiceNetworksRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListServiceNetworksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_networks(@input)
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

  class ListServiceNetworkResourceAssociations
    include ::Iterator(::AWS::VPCLattice::ListServiceNetworkResourceAssociationsResponse)

    @input : ::AWS::VPCLattice::ListServiceNetworkResourceAssociationsRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListServiceNetworkResourceAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_network_resource_associations(@input)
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

  class ListServiceNetworkServiceAssociations
    include ::Iterator(::AWS::VPCLattice::ListServiceNetworkServiceAssociationsResponse)

    @input : ::AWS::VPCLattice::ListServiceNetworkServiceAssociationsRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListServiceNetworkServiceAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_network_service_associations(@input)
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

  class ListServiceNetworkVpcAssociations
    include ::Iterator(::AWS::VPCLattice::ListServiceNetworkVpcAssociationsResponse)

    @input : ::AWS::VPCLattice::ListServiceNetworkVpcAssociationsRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListServiceNetworkVpcAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_network_vpc_associations(@input)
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

  class ListTargetGroups
    include ::Iterator(::AWS::VPCLattice::ListTargetGroupsResponse)

    @input : ::AWS::VPCLattice::ListTargetGroupsRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListTargetGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_target_groups(@input)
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

  class ListTargets
    include ::Iterator(::AWS::VPCLattice::ListTargetsResponse)

    @input : ::AWS::VPCLattice::ListTargetsRequest

    def initialize(@client : ::AWS::VPCLattice::Client, input : ::AWS::VPCLattice::ListTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_targets(@input)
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

class AWS::VPCLattice::ListServiceNetworkVpcEndpointAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VPCLattice::ListAccessLogSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VPCLattice::ListDomainVerificationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VPCLattice::ListListenersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VPCLattice::ListResourceConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VPCLattice::ListResourceEndpointAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VPCLattice::ListResourceGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VPCLattice::ListRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VPCLattice::ListServicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VPCLattice::ListServiceNetworksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VPCLattice::ListServiceNetworkResourceAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VPCLattice::ListServiceNetworkServiceAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VPCLattice::ListServiceNetworkVpcAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VPCLattice::ListTargetGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VPCLattice::ListTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
