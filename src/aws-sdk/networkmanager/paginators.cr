module AWS::NetworkManager::Paginators
  class DescribeGlobalNetworks
    include ::Iterator(::AWS::NetworkManager::DescribeGlobalNetworksResponse)

    @input : ::AWS::NetworkManager::DescribeGlobalNetworksRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::DescribeGlobalNetworksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_global_networks(@input)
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

  class GetConnections
    include ::Iterator(::AWS::NetworkManager::GetConnectionsResponse)

    @input : ::AWS::NetworkManager::GetConnectionsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_connections(@input)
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

  class GetConnectPeerAssociations
    include ::Iterator(::AWS::NetworkManager::GetConnectPeerAssociationsResponse)

    @input : ::AWS::NetworkManager::GetConnectPeerAssociationsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetConnectPeerAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_connect_peer_associations(@input)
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

  class GetCoreNetworkChangeEvents
    include ::Iterator(::AWS::NetworkManager::GetCoreNetworkChangeEventsResponse)

    @input : ::AWS::NetworkManager::GetCoreNetworkChangeEventsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetCoreNetworkChangeEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_core_network_change_events(@input)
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

  class GetCoreNetworkChangeSet
    include ::Iterator(::AWS::NetworkManager::GetCoreNetworkChangeSetResponse)

    @input : ::AWS::NetworkManager::GetCoreNetworkChangeSetRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetCoreNetworkChangeSetRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_core_network_change_set(@input)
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

  class GetCustomerGatewayAssociations
    include ::Iterator(::AWS::NetworkManager::GetCustomerGatewayAssociationsResponse)

    @input : ::AWS::NetworkManager::GetCustomerGatewayAssociationsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetCustomerGatewayAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_customer_gateway_associations(@input)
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

  class GetDevices
    include ::Iterator(::AWS::NetworkManager::GetDevicesResponse)

    @input : ::AWS::NetworkManager::GetDevicesRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetDevicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_devices(@input)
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

  class GetLinkAssociations
    include ::Iterator(::AWS::NetworkManager::GetLinkAssociationsResponse)

    @input : ::AWS::NetworkManager::GetLinkAssociationsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetLinkAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_link_associations(@input)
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

  class GetLinks
    include ::Iterator(::AWS::NetworkManager::GetLinksResponse)

    @input : ::AWS::NetworkManager::GetLinksRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetLinksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_links(@input)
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

  class GetNetworkResourceCounts
    include ::Iterator(::AWS::NetworkManager::GetNetworkResourceCountsResponse)

    @input : ::AWS::NetworkManager::GetNetworkResourceCountsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetNetworkResourceCountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_network_resource_counts(@input)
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

  class GetNetworkResourceRelationships
    include ::Iterator(::AWS::NetworkManager::GetNetworkResourceRelationshipsResponse)

    @input : ::AWS::NetworkManager::GetNetworkResourceRelationshipsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetNetworkResourceRelationshipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_network_resource_relationships(@input)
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

  class GetNetworkResources
    include ::Iterator(::AWS::NetworkManager::GetNetworkResourcesResponse)

    @input : ::AWS::NetworkManager::GetNetworkResourcesRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetNetworkResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_network_resources(@input)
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

  class GetNetworkRoutes
    include ::Iterator(::AWS::NetworkManager::GetNetworkRoutesResponse)

    @input : ::AWS::NetworkManager::GetNetworkRoutesRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetNetworkRoutesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_network_routes(@input)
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

  class GetNetworkTelemetry
    include ::Iterator(::AWS::NetworkManager::GetNetworkTelemetryResponse)

    @input : ::AWS::NetworkManager::GetNetworkTelemetryRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetNetworkTelemetryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_network_telemetry(@input)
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

  class GetSites
    include ::Iterator(::AWS::NetworkManager::GetSitesResponse)

    @input : ::AWS::NetworkManager::GetSitesRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetSitesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_sites(@input)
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

  class GetSseConnectRoutes
    include ::Iterator(::AWS::NetworkManager::GetSseConnectRoutesResponse)

    @input : ::AWS::NetworkManager::GetSseConnectRoutesRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetSseConnectRoutesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_sse_connect_routes(@input)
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

  class GetTransitGatewayConnectPeerAssociations
    include ::Iterator(::AWS::NetworkManager::GetTransitGatewayConnectPeerAssociationsResponse)

    @input : ::AWS::NetworkManager::GetTransitGatewayConnectPeerAssociationsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetTransitGatewayConnectPeerAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_transit_gateway_connect_peer_associations(@input)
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

  class GetTransitGatewayRegistrations
    include ::Iterator(::AWS::NetworkManager::GetTransitGatewayRegistrationsResponse)

    @input : ::AWS::NetworkManager::GetTransitGatewayRegistrationsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::GetTransitGatewayRegistrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_transit_gateway_registrations(@input)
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

  class ListAttachmentNatConfigurations
    include ::Iterator(::AWS::NetworkManager::ListAttachmentNatConfigurationsResponse)

    @input : ::AWS::NetworkManager::ListAttachmentNatConfigurationsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListAttachmentNatConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_attachment_nat_configurations(@input)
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

  class ListAttachmentRoutingPolicyAssociations
    include ::Iterator(::AWS::NetworkManager::ListAttachmentRoutingPolicyAssociationsResponse)

    @input : ::AWS::NetworkManager::ListAttachmentRoutingPolicyAssociationsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListAttachmentRoutingPolicyAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_attachment_routing_policy_associations(@input)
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

  class ListAttachments
    include ::Iterator(::AWS::NetworkManager::ListAttachmentsResponse)

    @input : ::AWS::NetworkManager::ListAttachmentsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListAttachmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_attachments(@input)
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

  class ListConnectPeers
    include ::Iterator(::AWS::NetworkManager::ListConnectPeersResponse)

    @input : ::AWS::NetworkManager::ListConnectPeersRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListConnectPeersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connect_peers(@input)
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

  class ListContextChanges
    include ::Iterator(::AWS::NetworkManager::ListContextChangesResponse)

    @input : ::AWS::NetworkManager::ListContextChangesRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListContextChangesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_context_changes(@input)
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

  class ListContexts
    include ::Iterator(::AWS::NetworkManager::ListContextsResponse)

    @input : ::AWS::NetworkManager::ListContextsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListContextsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contexts(@input)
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

  class ListContextStoreAssociations
    include ::Iterator(::AWS::NetworkManager::ListContextStoreAssociationsResponse)

    @input : ::AWS::NetworkManager::ListContextStoreAssociationsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListContextStoreAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_context_store_associations(@input)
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

  class ListContextStores
    include ::Iterator(::AWS::NetworkManager::ListContextStoresResponse)

    @input : ::AWS::NetworkManager::ListContextStoresRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListContextStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_context_stores(@input)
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

  class ListCoreNetworkDryRunRoutes
    include ::Iterator(::AWS::NetworkManager::ListCoreNetworkDryRunRoutesResponse)

    @input : ::AWS::NetworkManager::ListCoreNetworkDryRunRoutesRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListCoreNetworkDryRunRoutesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_core_network_dry_run_routes(@input)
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

  class ListCoreNetworkPolicyVersions
    include ::Iterator(::AWS::NetworkManager::ListCoreNetworkPolicyVersionsResponse)

    @input : ::AWS::NetworkManager::ListCoreNetworkPolicyVersionsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListCoreNetworkPolicyVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_core_network_policy_versions(@input)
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

  class ListCoreNetworkPrefixListAssociations
    include ::Iterator(::AWS::NetworkManager::ListCoreNetworkPrefixListAssociationsResponse)

    @input : ::AWS::NetworkManager::ListCoreNetworkPrefixListAssociationsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListCoreNetworkPrefixListAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_core_network_prefix_list_associations(@input)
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

  class ListCoreNetworkRoutingInformation
    include ::Iterator(::AWS::NetworkManager::ListCoreNetworkRoutingInformationResponse)

    @input : ::AWS::NetworkManager::ListCoreNetworkRoutingInformationRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListCoreNetworkRoutingInformationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_core_network_routing_information(@input)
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

  class ListCoreNetworks
    include ::Iterator(::AWS::NetworkManager::ListCoreNetworksResponse)

    @input : ::AWS::NetworkManager::ListCoreNetworksRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListCoreNetworksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_core_networks(@input)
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

  class ListNetworkScopePrincipals
    include ::Iterator(::AWS::NetworkManager::ListNetworkScopePrincipalsResponse)

    @input : ::AWS::NetworkManager::ListNetworkScopePrincipalsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListNetworkScopePrincipalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_scope_principals(@input)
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

  class ListNetworkScopes
    include ::Iterator(::AWS::NetworkManager::ListNetworkScopesResponse)

    @input : ::AWS::NetworkManager::ListNetworkScopesRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListNetworkScopesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_scopes(@input)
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

  class ListPeerings
    include ::Iterator(::AWS::NetworkManager::ListPeeringsResponse)

    @input : ::AWS::NetworkManager::ListPeeringsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListPeeringsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_peerings(@input)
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

  class ListSseConnects
    include ::Iterator(::AWS::NetworkManager::ListSseConnectsResponse)

    @input : ::AWS::NetworkManager::ListSseConnectsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListSseConnectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sse_connects(@input)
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

  class ListSseConnectTransitGatewayAttachments
    include ::Iterator(::AWS::NetworkManager::ListSseConnectTransitGatewayAttachmentsResponse)

    @input : ::AWS::NetworkManager::ListSseConnectTransitGatewayAttachmentsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListSseConnectTransitGatewayAttachmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sse_connect_transit_gateway_attachments(@input)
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

  class ListSSERegions
    include ::Iterator(::AWS::NetworkManager::ListSSERegionsResponse)

    @input : ::AWS::NetworkManager::ListSSERegionsRequest

    def initialize(@client : ::AWS::NetworkManager::Client, input : ::AWS::NetworkManager::ListSSERegionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sse_regions(@input)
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

class AWS::NetworkManager::DescribeGlobalNetworksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetConnectPeerAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetCoreNetworkChangeEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetCoreNetworkChangeSetRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetCustomerGatewayAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetDevicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetLinkAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetLinksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetNetworkResourceCountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetNetworkResourceRelationshipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetNetworkResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetNetworkRoutesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetNetworkTelemetryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetSitesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetSseConnectRoutesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetTransitGatewayConnectPeerAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::GetTransitGatewayRegistrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListAttachmentNatConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListAttachmentRoutingPolicyAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListAttachmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListConnectPeersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListContextChangesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListContextsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListContextStoreAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListContextStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListCoreNetworkDryRunRoutesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListCoreNetworkPolicyVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListCoreNetworkPrefixListAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListCoreNetworkRoutingInformationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListCoreNetworksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListNetworkScopePrincipalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListNetworkScopesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListPeeringsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListSseConnectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListSseConnectTransitGatewayAttachmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkManager::ListSSERegionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
