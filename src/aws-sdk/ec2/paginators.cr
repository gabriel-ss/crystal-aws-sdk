module AWS::EC2::Paginators
  class DescribeAddressesAttribute
    include ::Iterator(::AWS::EC2::DescribeAddressesAttributeResponse)

    @input : ::AWS::EC2::DescribeAddressesAttributeRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeAddressesAttributeRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_addresses_attribute(@input)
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

  class DescribeAddressTransfers
    include ::Iterator(::AWS::EC2::DescribeAddressTransfersResponse)

    @input : ::AWS::EC2::DescribeAddressTransfersRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeAddressTransfersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_address_transfers(@input)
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

  class DescribeAwsNetworkPerformanceMetricSubscriptions
    include ::Iterator(::AWS::EC2::DescribeAwsNetworkPerformanceMetricSubscriptionsResponse)

    @input : ::AWS::EC2::DescribeAwsNetworkPerformanceMetricSubscriptionsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeAwsNetworkPerformanceMetricSubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_aws_network_performance_metric_subscriptions(@input)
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

  class DescribeByoipCidrs
    include ::Iterator(::AWS::EC2::DescribeByoipCidrsResponse)

    @input : ::AWS::EC2::DescribeByoipCidrsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeByoipCidrsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_byoip_cidrs(@input)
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

  class DescribeCapacityBlockExtensionHistory
    include ::Iterator(::AWS::EC2::DescribeCapacityBlockExtensionHistoryResponse)

    @input : ::AWS::EC2::DescribeCapacityBlockExtensionHistoryRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeCapacityBlockExtensionHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_capacity_block_extension_history(@input)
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

  class DescribeCapacityBlockExtensionOfferings
    include ::Iterator(::AWS::EC2::DescribeCapacityBlockExtensionOfferingsResponse)

    @input : ::AWS::EC2::DescribeCapacityBlockExtensionOfferingsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeCapacityBlockExtensionOfferingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_capacity_block_extension_offerings(@input)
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

  class DescribeCapacityBlockOfferings
    include ::Iterator(::AWS::EC2::DescribeCapacityBlockOfferingsResponse)

    @input : ::AWS::EC2::DescribeCapacityBlockOfferingsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeCapacityBlockOfferingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_capacity_block_offerings(@input)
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

  class DescribeCapacityBlocks
    include ::Iterator(::AWS::EC2::DescribeCapacityBlocksResponse)

    @input : ::AWS::EC2::DescribeCapacityBlocksRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeCapacityBlocksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_capacity_blocks(@input)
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

  class DescribeCapacityBlockStatus
    include ::Iterator(::AWS::EC2::DescribeCapacityBlockStatusResponse)

    @input : ::AWS::EC2::DescribeCapacityBlockStatusRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeCapacityBlockStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_capacity_block_status(@input)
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

  class DescribeCapacityManagerDataExports
    include ::Iterator(::AWS::EC2::DescribeCapacityManagerDataExportsResponse)

    @input : ::AWS::EC2::DescribeCapacityManagerDataExportsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeCapacityManagerDataExportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_capacity_manager_data_exports(@input)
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

  class DescribeCapacityReservationBillingRequests
    include ::Iterator(::AWS::EC2::DescribeCapacityReservationBillingRequestsResponse)

    @input : ::AWS::EC2::DescribeCapacityReservationBillingRequestsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeCapacityReservationBillingRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_capacity_reservation_billing_requests(@input)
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

  class DescribeCapacityReservationDateChangeQuotes
    include ::Iterator(::AWS::EC2::DescribeCapacityReservationDateChangeQuotesResponse)

    @input : ::AWS::EC2::DescribeCapacityReservationDateChangeQuotesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeCapacityReservationDateChangeQuotesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_capacity_reservation_date_change_quotes(@input)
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

  class DescribeCapacityReservationFleets
    include ::Iterator(::AWS::EC2::DescribeCapacityReservationFleetsResponse)

    @input : ::AWS::EC2::DescribeCapacityReservationFleetsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeCapacityReservationFleetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_capacity_reservation_fleets(@input)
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

  class DescribeCapacityReservations
    include ::Iterator(::AWS::EC2::DescribeCapacityReservationsResponse)

    @input : ::AWS::EC2::DescribeCapacityReservationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeCapacityReservationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_capacity_reservations(@input)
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

  class DescribeCarrierGateways
    include ::Iterator(::AWS::EC2::DescribeCarrierGatewaysResponse)

    @input : ::AWS::EC2::DescribeCarrierGatewaysRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeCarrierGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_carrier_gateways(@input)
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

  class DescribeClassicLinkInstances
    include ::Iterator(::AWS::EC2::DescribeClassicLinkInstancesResponse)

    @input : ::AWS::EC2::DescribeClassicLinkInstancesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeClassicLinkInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_classic_link_instances(@input)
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

  class DescribeClientVpnAuthorizationRules
    include ::Iterator(::AWS::EC2::DescribeClientVpnAuthorizationRulesResponse)

    @input : ::AWS::EC2::DescribeClientVpnAuthorizationRulesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeClientVpnAuthorizationRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_client_vpn_authorization_rules(@input)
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

  class DescribeClientVpnConnections
    include ::Iterator(::AWS::EC2::DescribeClientVpnConnectionsResponse)

    @input : ::AWS::EC2::DescribeClientVpnConnectionsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeClientVpnConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_client_vpn_connections(@input)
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

  class DescribeClientVpnEndpoints
    include ::Iterator(::AWS::EC2::DescribeClientVpnEndpointsResponse)

    @input : ::AWS::EC2::DescribeClientVpnEndpointsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeClientVpnEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_client_vpn_endpoints(@input)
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

  class DescribeClientVpnRoutes
    include ::Iterator(::AWS::EC2::DescribeClientVpnRoutesResponse)

    @input : ::AWS::EC2::DescribeClientVpnRoutesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeClientVpnRoutesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_client_vpn_routes(@input)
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

  class DescribeClientVpnTargetNetworks
    include ::Iterator(::AWS::EC2::DescribeClientVpnTargetNetworksResponse)

    @input : ::AWS::EC2::DescribeClientVpnTargetNetworksRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeClientVpnTargetNetworksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_client_vpn_target_networks(@input)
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

  class DescribeCoipPools
    include ::Iterator(::AWS::EC2::DescribeCoipPoolsResponse)

    @input : ::AWS::EC2::DescribeCoipPoolsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeCoipPoolsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_coip_pools(@input)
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

  class DescribeDhcpOptions
    include ::Iterator(::AWS::EC2::DescribeDhcpOptionsResponse)

    @input : ::AWS::EC2::DescribeDhcpOptionsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeDhcpOptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_dhcp_options(@input)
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

  class DescribeEgressOnlyInternetGateways
    include ::Iterator(::AWS::EC2::DescribeEgressOnlyInternetGatewaysResponse)

    @input : ::AWS::EC2::DescribeEgressOnlyInternetGatewaysRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeEgressOnlyInternetGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_egress_only_internet_gateways(@input)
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

  class DescribeExportImageTasks
    include ::Iterator(::AWS::EC2::DescribeExportImageTasksResponse)

    @input : ::AWS::EC2::DescribeExportImageTasksRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeExportImageTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_export_image_tasks(@input)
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

  class DescribeFastLaunchImages
    include ::Iterator(::AWS::EC2::DescribeFastLaunchImagesResponse)

    @input : ::AWS::EC2::DescribeFastLaunchImagesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeFastLaunchImagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_fast_launch_images(@input)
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

  class DescribeFastSnapshotRestores
    include ::Iterator(::AWS::EC2::DescribeFastSnapshotRestoresResponse)

    @input : ::AWS::EC2::DescribeFastSnapshotRestoresRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeFastSnapshotRestoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_fast_snapshot_restores(@input)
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

  class DescribeFleets
    include ::Iterator(::AWS::EC2::DescribeFleetsResponse)

    @input : ::AWS::EC2::DescribeFleetsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeFleetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_fleets(@input)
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

  class DescribeFlowLogs
    include ::Iterator(::AWS::EC2::DescribeFlowLogsResponse)

    @input : ::AWS::EC2::DescribeFlowLogsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeFlowLogsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_flow_logs(@input)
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

  class DescribeFpgaImages
    include ::Iterator(::AWS::EC2::DescribeFpgaImagesResponse)

    @input : ::AWS::EC2::DescribeFpgaImagesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeFpgaImagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_fpga_images(@input)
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

  class DescribeHostReservationOfferings
    include ::Iterator(::AWS::EC2::DescribeHostReservationOfferingsResponse)

    @input : ::AWS::EC2::DescribeHostReservationOfferingsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeHostReservationOfferingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_host_reservation_offerings(@input)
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

  class DescribeHostReservations
    include ::Iterator(::AWS::EC2::DescribeHostReservationsResponse)

    @input : ::AWS::EC2::DescribeHostReservationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeHostReservationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_host_reservations(@input)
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

  class DescribeHosts
    include ::Iterator(::AWS::EC2::DescribeHostsResponse)

    @input : ::AWS::EC2::DescribeHostsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeHostsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_hosts(@input)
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

  class DescribeIamInstanceProfileAssociations
    include ::Iterator(::AWS::EC2::DescribeIamInstanceProfileAssociationsResponse)

    @input : ::AWS::EC2::DescribeIamInstanceProfileAssociationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeIamInstanceProfileAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_iam_instance_profile_associations(@input)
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

  class DescribeImageReferences
    include ::Iterator(::AWS::EC2::DescribeImageReferencesResponse)

    @input : ::AWS::EC2::DescribeImageReferencesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeImageReferencesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_image_references(@input)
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

  class DescribeImages
    include ::Iterator(::AWS::EC2::DescribeImagesResponse)

    @input : ::AWS::EC2::DescribeImagesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeImagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_images(@input)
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

  class DescribeImageUsageReportEntries
    include ::Iterator(::AWS::EC2::DescribeImageUsageReportEntriesResponse)

    @input : ::AWS::EC2::DescribeImageUsageReportEntriesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeImageUsageReportEntriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_image_usage_report_entries(@input)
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

  class DescribeImageUsageReports
    include ::Iterator(::AWS::EC2::DescribeImageUsageReportsResponse)

    @input : ::AWS::EC2::DescribeImageUsageReportsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeImageUsageReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_image_usage_reports(@input)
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

  class DescribeImportImageTasks
    include ::Iterator(::AWS::EC2::DescribeImportImageTasksResponse)

    @input : ::AWS::EC2::DescribeImportImageTasksRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeImportImageTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_import_image_tasks(@input)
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

  class DescribeImportSnapshotTasks
    include ::Iterator(::AWS::EC2::DescribeImportSnapshotTasksResponse)

    @input : ::AWS::EC2::DescribeImportSnapshotTasksRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeImportSnapshotTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_import_snapshot_tasks(@input)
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

  class DescribeInstanceConnectEndpoints
    include ::Iterator(::AWS::EC2::DescribeInstanceConnectEndpointsResponse)

    @input : ::AWS::EC2::DescribeInstanceConnectEndpointsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeInstanceConnectEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_connect_endpoints(@input)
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

  class DescribeInstanceCreditSpecifications
    include ::Iterator(::AWS::EC2::DescribeInstanceCreditSpecificationsResponse)

    @input : ::AWS::EC2::DescribeInstanceCreditSpecificationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeInstanceCreditSpecificationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_credit_specifications(@input)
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

  class DescribeInstanceEventWindows
    include ::Iterator(::AWS::EC2::DescribeInstanceEventWindowsResponse)

    @input : ::AWS::EC2::DescribeInstanceEventWindowsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeInstanceEventWindowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_event_windows(@input)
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

  class DescribeInstanceImageMetadata
    include ::Iterator(::AWS::EC2::DescribeInstanceImageMetadataResponse)

    @input : ::AWS::EC2::DescribeInstanceImageMetadataRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeInstanceImageMetadataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_image_metadata(@input)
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

  class DescribeInstances
    include ::Iterator(::AWS::EC2::DescribeInstancesResponse)

    @input : ::AWS::EC2::DescribeInstancesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instances(@input)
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

  class DescribeInstanceStatus
    include ::Iterator(::AWS::EC2::DescribeInstanceStatusResponse)

    @input : ::AWS::EC2::DescribeInstanceStatusRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeInstanceStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_status(@input)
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

  class DescribeInstanceTopology
    include ::Iterator(::AWS::EC2::DescribeInstanceTopologyResponse)

    @input : ::AWS::EC2::DescribeInstanceTopologyRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeInstanceTopologyRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_topology(@input)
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

  class DescribeInstanceTypeOfferings
    include ::Iterator(::AWS::EC2::DescribeInstanceTypeOfferingsResponse)

    @input : ::AWS::EC2::DescribeInstanceTypeOfferingsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeInstanceTypeOfferingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_type_offerings(@input)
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

  class DescribeInstanceTypes
    include ::Iterator(::AWS::EC2::DescribeInstanceTypesResponse)

    @input : ::AWS::EC2::DescribeInstanceTypesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeInstanceTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_types(@input)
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

  class DescribeInternetGateways
    include ::Iterator(::AWS::EC2::DescribeInternetGatewaysResponse)

    @input : ::AWS::EC2::DescribeInternetGatewaysRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeInternetGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_internet_gateways(@input)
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

  class DescribeIpamPoolAllocations
    include ::Iterator(::AWS::EC2::DescribeIpamPoolAllocationsResponse)

    @input : ::AWS::EC2::DescribeIpamPoolAllocationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeIpamPoolAllocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_ipam_pool_allocations(@input)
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

  class DescribeIpamPools
    include ::Iterator(::AWS::EC2::DescribeIpamPoolsResponse)

    @input : ::AWS::EC2::DescribeIpamPoolsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeIpamPoolsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_ipam_pools(@input)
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

  class DescribeIpamPrefixListResolvers
    include ::Iterator(::AWS::EC2::DescribeIpamPrefixListResolversResponse)

    @input : ::AWS::EC2::DescribeIpamPrefixListResolversRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeIpamPrefixListResolversRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_ipam_prefix_list_resolvers(@input)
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

  class DescribeIpamPrefixListResolverTargets
    include ::Iterator(::AWS::EC2::DescribeIpamPrefixListResolverTargetsResponse)

    @input : ::AWS::EC2::DescribeIpamPrefixListResolverTargetsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeIpamPrefixListResolverTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_ipam_prefix_list_resolver_targets(@input)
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

  class DescribeIpamResourceDiscoveries
    include ::Iterator(::AWS::EC2::DescribeIpamResourceDiscoveriesResponse)

    @input : ::AWS::EC2::DescribeIpamResourceDiscoveriesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeIpamResourceDiscoveriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_ipam_resource_discoveries(@input)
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

  class DescribeIpamResourceDiscoveryAssociations
    include ::Iterator(::AWS::EC2::DescribeIpamResourceDiscoveryAssociationsResponse)

    @input : ::AWS::EC2::DescribeIpamResourceDiscoveryAssociationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeIpamResourceDiscoveryAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_ipam_resource_discovery_associations(@input)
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

  class DescribeIpams
    include ::Iterator(::AWS::EC2::DescribeIpamsResponse)

    @input : ::AWS::EC2::DescribeIpamsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeIpamsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_ipams(@input)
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

  class DescribeIpamScopes
    include ::Iterator(::AWS::EC2::DescribeIpamScopesResponse)

    @input : ::AWS::EC2::DescribeIpamScopesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeIpamScopesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_ipam_scopes(@input)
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

  class DescribeIpv6Pools
    include ::Iterator(::AWS::EC2::DescribeIpv6PoolsResponse)

    @input : ::AWS::EC2::DescribeIpv6PoolsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeIpv6PoolsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_ipv6_pools(@input)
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

  class DescribeLaunchTemplates
    include ::Iterator(::AWS::EC2::DescribeLaunchTemplatesResponse)

    @input : ::AWS::EC2::DescribeLaunchTemplatesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeLaunchTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_launch_templates(@input)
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

  class DescribeLaunchTemplateVersions
    include ::Iterator(::AWS::EC2::DescribeLaunchTemplateVersionsResponse)

    @input : ::AWS::EC2::DescribeLaunchTemplateVersionsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeLaunchTemplateVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_launch_template_versions(@input)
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

  class DescribeLocalGatewayRouteTables
    include ::Iterator(::AWS::EC2::DescribeLocalGatewayRouteTablesResponse)

    @input : ::AWS::EC2::DescribeLocalGatewayRouteTablesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeLocalGatewayRouteTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_local_gateway_route_tables(@input)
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

  class DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociations
    include ::Iterator(::AWS::EC2::DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociationsResponse)

    @input : ::AWS::EC2::DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_local_gateway_route_table_virtual_interface_group_associations(@input)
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

  class DescribeLocalGatewayRouteTableVpcAssociations
    include ::Iterator(::AWS::EC2::DescribeLocalGatewayRouteTableVpcAssociationsResponse)

    @input : ::AWS::EC2::DescribeLocalGatewayRouteTableVpcAssociationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeLocalGatewayRouteTableVpcAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_local_gateway_route_table_vpc_associations(@input)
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

  class DescribeLocalGateways
    include ::Iterator(::AWS::EC2::DescribeLocalGatewaysResponse)

    @input : ::AWS::EC2::DescribeLocalGatewaysRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeLocalGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_local_gateways(@input)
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

  class DescribeLocalGatewayVirtualInterfaceGroups
    include ::Iterator(::AWS::EC2::DescribeLocalGatewayVirtualInterfaceGroupsResponse)

    @input : ::AWS::EC2::DescribeLocalGatewayVirtualInterfaceGroupsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeLocalGatewayVirtualInterfaceGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_local_gateway_virtual_interface_groups(@input)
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

  class DescribeLocalGatewayVirtualInterfaces
    include ::Iterator(::AWS::EC2::DescribeLocalGatewayVirtualInterfacesResponse)

    @input : ::AWS::EC2::DescribeLocalGatewayVirtualInterfacesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeLocalGatewayVirtualInterfacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_local_gateway_virtual_interfaces(@input)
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

  class DescribeMacHosts
    include ::Iterator(::AWS::EC2::DescribeMacHostsResponse)

    @input : ::AWS::EC2::DescribeMacHostsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeMacHostsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_mac_hosts(@input)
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

  class DescribeMacModificationTasks
    include ::Iterator(::AWS::EC2::DescribeMacModificationTasksResponse)

    @input : ::AWS::EC2::DescribeMacModificationTasksRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeMacModificationTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_mac_modification_tasks(@input)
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

  class DescribeManagedPrefixLists
    include ::Iterator(::AWS::EC2::DescribeManagedPrefixListsResponse)

    @input : ::AWS::EC2::DescribeManagedPrefixListsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeManagedPrefixListsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_managed_prefix_lists(@input)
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

  class DescribeMetricCategories
    include ::Iterator(::AWS::EC2::DescribeMetricCategoriesResponse)

    @input : ::AWS::EC2::DescribeMetricCategoriesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeMetricCategoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_metric_categories(@input)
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

  class DescribeMovingAddresses
    include ::Iterator(::AWS::EC2::DescribeMovingAddressesResponse)

    @input : ::AWS::EC2::DescribeMovingAddressesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeMovingAddressesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_moving_addresses(@input)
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

  class DescribeNatGateways
    include ::Iterator(::AWS::EC2::DescribeNatGatewaysResponse)

    @input : ::AWS::EC2::DescribeNatGatewaysRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeNatGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_nat_gateways(@input)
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

  class DescribeNetworkAcls
    include ::Iterator(::AWS::EC2::DescribeNetworkAclsResponse)

    @input : ::AWS::EC2::DescribeNetworkAclsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeNetworkAclsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_network_acls(@input)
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

  class DescribeNetworkingFlexCostAllocationPolicies
    include ::Iterator(::AWS::EC2::DescribeNetworkingFlexCostAllocationPoliciesResponse)

    @input : ::AWS::EC2::DescribeNetworkingFlexCostAllocationPoliciesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeNetworkingFlexCostAllocationPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_networking_flex_cost_allocation_policies(@input)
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

  class DescribeNetworkingFlexCostAllocationPolicyAssociations
    include ::Iterator(::AWS::EC2::DescribeNetworkingFlexCostAllocationPolicyAssociationsResponse)

    @input : ::AWS::EC2::DescribeNetworkingFlexCostAllocationPolicyAssociationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeNetworkingFlexCostAllocationPolicyAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_networking_flex_cost_allocation_policy_associations(@input)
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

  class DescribeNetworkInsightsAccessScopeAnalyses
    include ::Iterator(::AWS::EC2::DescribeNetworkInsightsAccessScopeAnalysesResponse)

    @input : ::AWS::EC2::DescribeNetworkInsightsAccessScopeAnalysesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeNetworkInsightsAccessScopeAnalysesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_network_insights_access_scope_analyses(@input)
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

  class DescribeNetworkInsightsAccessScopes
    include ::Iterator(::AWS::EC2::DescribeNetworkInsightsAccessScopesResponse)

    @input : ::AWS::EC2::DescribeNetworkInsightsAccessScopesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeNetworkInsightsAccessScopesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_network_insights_access_scopes(@input)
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

  class DescribeNetworkInsightsAnalyses
    include ::Iterator(::AWS::EC2::DescribeNetworkInsightsAnalysesResponse)

    @input : ::AWS::EC2::DescribeNetworkInsightsAnalysesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeNetworkInsightsAnalysesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_network_insights_analyses(@input)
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

  class DescribeNetworkInsightsPaths
    include ::Iterator(::AWS::EC2::DescribeNetworkInsightsPathsResponse)

    @input : ::AWS::EC2::DescribeNetworkInsightsPathsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeNetworkInsightsPathsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_network_insights_paths(@input)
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

  class DescribeNetworkInterfacePermissions
    include ::Iterator(::AWS::EC2::DescribeNetworkInterfacePermissionsResponse)

    @input : ::AWS::EC2::DescribeNetworkInterfacePermissionsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeNetworkInterfacePermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_network_interface_permissions(@input)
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

  class DescribeNetworkInterfaces
    include ::Iterator(::AWS::EC2::DescribeNetworkInterfacesResponse)

    @input : ::AWS::EC2::DescribeNetworkInterfacesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeNetworkInterfacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_network_interfaces(@input)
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

  class DescribePrefixLists
    include ::Iterator(::AWS::EC2::DescribePrefixListsResponse)

    @input : ::AWS::EC2::DescribePrefixListsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribePrefixListsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_prefix_lists(@input)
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

  class DescribePrincipalIdFormat
    include ::Iterator(::AWS::EC2::DescribePrincipalIdFormatResponse)

    @input : ::AWS::EC2::DescribePrincipalIdFormatRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribePrincipalIdFormatRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_principal_id_format(@input)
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

  class DescribePublicIpv4Pools
    include ::Iterator(::AWS::EC2::DescribePublicIpv4PoolsResponse)

    @input : ::AWS::EC2::DescribePublicIpv4PoolsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribePublicIpv4PoolsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_public_ipv4_pools(@input)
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

  class DescribeReplaceRootVolumeTasks
    include ::Iterator(::AWS::EC2::DescribeReplaceRootVolumeTasksResponse)

    @input : ::AWS::EC2::DescribeReplaceRootVolumeTasksRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeReplaceRootVolumeTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_replace_root_volume_tasks(@input)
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

  class DescribeReservedInstancesModifications
    include ::Iterator(::AWS::EC2::DescribeReservedInstancesModificationsResponse)

    @input : ::AWS::EC2::DescribeReservedInstancesModificationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeReservedInstancesModificationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_reserved_instances_modifications(@input)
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

  class DescribeReservedInstancesOfferings
    include ::Iterator(::AWS::EC2::DescribeReservedInstancesOfferingsResponse)

    @input : ::AWS::EC2::DescribeReservedInstancesOfferingsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeReservedInstancesOfferingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_reserved_instances_offerings(@input)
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

  class DescribeRouteServerEndpoints
    include ::Iterator(::AWS::EC2::DescribeRouteServerEndpointsResponse)

    @input : ::AWS::EC2::DescribeRouteServerEndpointsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeRouteServerEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_route_server_endpoints(@input)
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

  class DescribeRouteServerPeers
    include ::Iterator(::AWS::EC2::DescribeRouteServerPeersResponse)

    @input : ::AWS::EC2::DescribeRouteServerPeersRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeRouteServerPeersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_route_server_peers(@input)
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

  class DescribeRouteServers
    include ::Iterator(::AWS::EC2::DescribeRouteServersResponse)

    @input : ::AWS::EC2::DescribeRouteServersRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeRouteServersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_route_servers(@input)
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

  class DescribeRouteTables
    include ::Iterator(::AWS::EC2::DescribeRouteTablesResponse)

    @input : ::AWS::EC2::DescribeRouteTablesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeRouteTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_route_tables(@input)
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

  class DescribeScheduledInstanceAvailability
    include ::Iterator(::AWS::EC2::DescribeScheduledInstanceAvailabilityResponse)

    @input : ::AWS::EC2::DescribeScheduledInstanceAvailabilityRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeScheduledInstanceAvailabilityRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_scheduled_instance_availability(@input)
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

  class DescribeScheduledInstances
    include ::Iterator(::AWS::EC2::DescribeScheduledInstancesResponse)

    @input : ::AWS::EC2::DescribeScheduledInstancesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeScheduledInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_scheduled_instances(@input)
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

  class DescribeSecondaryInterfaces
    include ::Iterator(::AWS::EC2::DescribeSecondaryInterfacesResponse)

    @input : ::AWS::EC2::DescribeSecondaryInterfacesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSecondaryInterfacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_secondary_interfaces(@input)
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

  class DescribeSecondaryNetworkAclAssociations
    include ::Iterator(::AWS::EC2::DescribeSecondaryNetworkAclAssociationsResponse)

    @input : ::AWS::EC2::DescribeSecondaryNetworkAclAssociationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSecondaryNetworkAclAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_secondary_network_acl_associations(@input)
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

  class DescribeSecondaryNetworkAclEntries
    include ::Iterator(::AWS::EC2::DescribeSecondaryNetworkAclEntriesResponse)

    @input : ::AWS::EC2::DescribeSecondaryNetworkAclEntriesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSecondaryNetworkAclEntriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_secondary_network_acl_entries(@input)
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

  class DescribeSecondaryNetworkAcls
    include ::Iterator(::AWS::EC2::DescribeSecondaryNetworkAclsResponse)

    @input : ::AWS::EC2::DescribeSecondaryNetworkAclsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSecondaryNetworkAclsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_secondary_network_acls(@input)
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

  class DescribeSecondaryNetworks
    include ::Iterator(::AWS::EC2::DescribeSecondaryNetworksResponse)

    @input : ::AWS::EC2::DescribeSecondaryNetworksRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSecondaryNetworksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_secondary_networks(@input)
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

  class DescribeSecondarySubnets
    include ::Iterator(::AWS::EC2::DescribeSecondarySubnetsResponse)

    @input : ::AWS::EC2::DescribeSecondarySubnetsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSecondarySubnetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_secondary_subnets(@input)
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

  class DescribeSecurityGroupRules
    include ::Iterator(::AWS::EC2::DescribeSecurityGroupRulesResponse)

    @input : ::AWS::EC2::DescribeSecurityGroupRulesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSecurityGroupRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_security_group_rules(@input)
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

  class DescribeSecurityGroups
    include ::Iterator(::AWS::EC2::DescribeSecurityGroupsResponse)

    @input : ::AWS::EC2::DescribeSecurityGroupsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSecurityGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_security_groups(@input)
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

  class DescribeSecurityGroupVpcAssociations
    include ::Iterator(::AWS::EC2::DescribeSecurityGroupVpcAssociationsResponse)

    @input : ::AWS::EC2::DescribeSecurityGroupVpcAssociationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSecurityGroupVpcAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_security_group_vpc_associations(@input)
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

  class DescribeSnapshots
    include ::Iterator(::AWS::EC2::DescribeSnapshotsResponse)

    @input : ::AWS::EC2::DescribeSnapshotsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_snapshots(@input)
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

  class DescribeSnapshotTierStatus
    include ::Iterator(::AWS::EC2::DescribeSnapshotTierStatusResponse)

    @input : ::AWS::EC2::DescribeSnapshotTierStatusRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSnapshotTierStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_snapshot_tier_status(@input)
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

  class DescribeSpotFleetRequests
    include ::Iterator(::AWS::EC2::DescribeSpotFleetRequestsResponse)

    @input : ::AWS::EC2::DescribeSpotFleetRequestsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSpotFleetRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_spot_fleet_requests(@input)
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

  class DescribeSpotInstanceRequests
    include ::Iterator(::AWS::EC2::DescribeSpotInstanceRequestsResponse)

    @input : ::AWS::EC2::DescribeSpotInstanceRequestsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSpotInstanceRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_spot_instance_requests(@input)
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

  class DescribeSpotPriceHistory
    include ::Iterator(::AWS::EC2::DescribeSpotPriceHistoryResponse)

    @input : ::AWS::EC2::DescribeSpotPriceHistoryRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSpotPriceHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_spot_price_history(@input)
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

  class DescribeStaleSecurityGroups
    include ::Iterator(::AWS::EC2::DescribeStaleSecurityGroupsResponse)

    @input : ::AWS::EC2::DescribeStaleSecurityGroupsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeStaleSecurityGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_stale_security_groups(@input)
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

  class DescribeStoreImageTasks
    include ::Iterator(::AWS::EC2::DescribeStoreImageTasksResponse)

    @input : ::AWS::EC2::DescribeStoreImageTasksRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeStoreImageTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_store_image_tasks(@input)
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

  class DescribeSubnets
    include ::Iterator(::AWS::EC2::DescribeSubnetsResponse)

    @input : ::AWS::EC2::DescribeSubnetsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeSubnetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_subnets(@input)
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

  class DescribeTags
    include ::Iterator(::AWS::EC2::DescribeTagsResponse)

    @input : ::AWS::EC2::DescribeTagsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_tags(@input)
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

  class DescribeTrafficMirrorFilters
    include ::Iterator(::AWS::EC2::DescribeTrafficMirrorFiltersResponse)

    @input : ::AWS::EC2::DescribeTrafficMirrorFiltersRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTrafficMirrorFiltersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_traffic_mirror_filters(@input)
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

  class DescribeTrafficMirrorSessions
    include ::Iterator(::AWS::EC2::DescribeTrafficMirrorSessionsResponse)

    @input : ::AWS::EC2::DescribeTrafficMirrorSessionsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTrafficMirrorSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_traffic_mirror_sessions(@input)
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

  class DescribeTrafficMirrorTargets
    include ::Iterator(::AWS::EC2::DescribeTrafficMirrorTargetsResponse)

    @input : ::AWS::EC2::DescribeTrafficMirrorTargetsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTrafficMirrorTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_traffic_mirror_targets(@input)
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

  class DescribeTransitGatewayAttachments
    include ::Iterator(::AWS::EC2::DescribeTransitGatewayAttachmentsResponse)

    @input : ::AWS::EC2::DescribeTransitGatewayAttachmentsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTransitGatewayAttachmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_transit_gateway_attachments(@input)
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

  class DescribeTransitGatewayConnectPeers
    include ::Iterator(::AWS::EC2::DescribeTransitGatewayConnectPeersResponse)

    @input : ::AWS::EC2::DescribeTransitGatewayConnectPeersRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTransitGatewayConnectPeersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_transit_gateway_connect_peers(@input)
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

  class DescribeTransitGatewayConnects
    include ::Iterator(::AWS::EC2::DescribeTransitGatewayConnectsResponse)

    @input : ::AWS::EC2::DescribeTransitGatewayConnectsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTransitGatewayConnectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_transit_gateway_connects(@input)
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

  class DescribeTransitGatewayMulticastDomains
    include ::Iterator(::AWS::EC2::DescribeTransitGatewayMulticastDomainsResponse)

    @input : ::AWS::EC2::DescribeTransitGatewayMulticastDomainsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTransitGatewayMulticastDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_transit_gateway_multicast_domains(@input)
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

  class DescribeTransitGatewayPeeringAttachments
    include ::Iterator(::AWS::EC2::DescribeTransitGatewayPeeringAttachmentsResponse)

    @input : ::AWS::EC2::DescribeTransitGatewayPeeringAttachmentsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTransitGatewayPeeringAttachmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_transit_gateway_peering_attachments(@input)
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

  class DescribeTransitGatewayPolicyTables
    include ::Iterator(::AWS::EC2::DescribeTransitGatewayPolicyTablesResponse)

    @input : ::AWS::EC2::DescribeTransitGatewayPolicyTablesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTransitGatewayPolicyTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_transit_gateway_policy_tables(@input)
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

  class DescribeTransitGatewayRouteTableAnnouncements
    include ::Iterator(::AWS::EC2::DescribeTransitGatewayRouteTableAnnouncementsResponse)

    @input : ::AWS::EC2::DescribeTransitGatewayRouteTableAnnouncementsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTransitGatewayRouteTableAnnouncementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_transit_gateway_route_table_announcements(@input)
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

  class DescribeTransitGatewayRouteTables
    include ::Iterator(::AWS::EC2::DescribeTransitGatewayRouteTablesResponse)

    @input : ::AWS::EC2::DescribeTransitGatewayRouteTablesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTransitGatewayRouteTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_transit_gateway_route_tables(@input)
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

  class DescribeTransitGateways
    include ::Iterator(::AWS::EC2::DescribeTransitGatewaysResponse)

    @input : ::AWS::EC2::DescribeTransitGatewaysRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTransitGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_transit_gateways(@input)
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

  class DescribeTransitGatewayVpcAttachments
    include ::Iterator(::AWS::EC2::DescribeTransitGatewayVpcAttachmentsResponse)

    @input : ::AWS::EC2::DescribeTransitGatewayVpcAttachmentsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTransitGatewayVpcAttachmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_transit_gateway_vpc_attachments(@input)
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

  class DescribeTrunkInterfaceAssociations
    include ::Iterator(::AWS::EC2::DescribeTrunkInterfaceAssociationsResponse)

    @input : ::AWS::EC2::DescribeTrunkInterfaceAssociationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeTrunkInterfaceAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_trunk_interface_associations(@input)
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

  class DescribeVerifiedAccessEndpoints
    include ::Iterator(::AWS::EC2::DescribeVerifiedAccessEndpointsResponse)

    @input : ::AWS::EC2::DescribeVerifiedAccessEndpointsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVerifiedAccessEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_verified_access_endpoints(@input)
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

  class DescribeVerifiedAccessGroups
    include ::Iterator(::AWS::EC2::DescribeVerifiedAccessGroupsResponse)

    @input : ::AWS::EC2::DescribeVerifiedAccessGroupsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVerifiedAccessGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_verified_access_groups(@input)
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

  class DescribeVerifiedAccessInstanceLoggingConfigurations
    include ::Iterator(::AWS::EC2::DescribeVerifiedAccessInstanceLoggingConfigurationsResponse)

    @input : ::AWS::EC2::DescribeVerifiedAccessInstanceLoggingConfigurationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVerifiedAccessInstanceLoggingConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_verified_access_instance_logging_configurations(@input)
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

  class DescribeVerifiedAccessInstances
    include ::Iterator(::AWS::EC2::DescribeVerifiedAccessInstancesResponse)

    @input : ::AWS::EC2::DescribeVerifiedAccessInstancesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVerifiedAccessInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_verified_access_instances(@input)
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

  class DescribeVerifiedAccessTrustProviders
    include ::Iterator(::AWS::EC2::DescribeVerifiedAccessTrustProvidersResponse)

    @input : ::AWS::EC2::DescribeVerifiedAccessTrustProvidersRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVerifiedAccessTrustProvidersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_verified_access_trust_providers(@input)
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

  class DescribeVirtualEdgeNetworkGatewayAllowedAdvertisements
    include ::Iterator(::AWS::EC2::DescribeVirtualEdgeNetworkGatewayAllowedAdvertisementsResponse)

    @input : ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayAllowedAdvertisementsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayAllowedAdvertisementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_virtual_edge_network_gateway_allowed_advertisements(@input)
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

  class DescribeVirtualEdgeNetworkGatewayRoutes
    include ::Iterator(::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRoutesResponse)

    @input : ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRoutesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRoutesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_virtual_edge_network_gateway_routes(@input)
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

  class DescribeVirtualEdgeNetworkGatewayRouteTableAssociations
    include ::Iterator(::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsResponse)

    @input : ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_virtual_edge_network_gateway_route_table_associations(@input)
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

  class DescribeVirtualEdgeNetworkGatewayRouteTableFib
    include ::Iterator(::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableFibResponse)

    @input : ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableFibRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableFibRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_virtual_edge_network_gateway_route_table_fib(@input)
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

  class DescribeVirtualEdgeNetworkGatewayRouteTableRib
    include ::Iterator(::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableRibResponse)

    @input : ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableRibRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableRibRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_virtual_edge_network_gateway_route_table_rib(@input)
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

  class DescribeVirtualEdgeNetworkGatewayRouteTables
    include ::Iterator(::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTablesResponse)

    @input : ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTablesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_virtual_edge_network_gateway_route_tables(@input)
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

  class DescribeVirtualEdgeNetworkGateways
    include ::Iterator(::AWS::EC2::DescribeVirtualEdgeNetworkGatewaysResponse)

    @input : ::AWS::EC2::DescribeVirtualEdgeNetworkGatewaysRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVirtualEdgeNetworkGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_virtual_edge_network_gateways(@input)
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

  class DescribeVirtualEdgeNetworkRouteServerPeers
    include ::Iterator(::AWS::EC2::DescribeVirtualEdgeNetworkRouteServerPeersResponse)

    @input : ::AWS::EC2::DescribeVirtualEdgeNetworkRouteServerPeersRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVirtualEdgeNetworkRouteServerPeersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_virtual_edge_network_route_server_peers(@input)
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

  class DescribeVolumes
    include ::Iterator(::AWS::EC2::DescribeVolumesResponse)

    @input : ::AWS::EC2::DescribeVolumesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVolumesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_volumes(@input)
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

  class DescribeVolumesModifications
    include ::Iterator(::AWS::EC2::DescribeVolumesModificationsResponse)

    @input : ::AWS::EC2::DescribeVolumesModificationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVolumesModificationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_volumes_modifications(@input)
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

  class DescribeVolumeStatus
    include ::Iterator(::AWS::EC2::DescribeVolumeStatusResponse)

    @input : ::AWS::EC2::DescribeVolumeStatusRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVolumeStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_volume_status(@input)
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

  class DescribeVpcClassicLinkDnsSupport
    include ::Iterator(::AWS::EC2::DescribeVpcClassicLinkDnsSupportResponse)

    @input : ::AWS::EC2::DescribeVpcClassicLinkDnsSupportRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVpcClassicLinkDnsSupportRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_vpc_classic_link_dns_support(@input)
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

  class DescribeVpcEndpointConnectionNotifications
    include ::Iterator(::AWS::EC2::DescribeVpcEndpointConnectionNotificationsResponse)

    @input : ::AWS::EC2::DescribeVpcEndpointConnectionNotificationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVpcEndpointConnectionNotificationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_vpc_endpoint_connection_notifications(@input)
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

  class DescribeVpcEndpointConnections
    include ::Iterator(::AWS::EC2::DescribeVpcEndpointConnectionsResponse)

    @input : ::AWS::EC2::DescribeVpcEndpointConnectionsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVpcEndpointConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_vpc_endpoint_connections(@input)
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

  class DescribeVpcEndpoints
    include ::Iterator(::AWS::EC2::DescribeVpcEndpointsResponse)

    @input : ::AWS::EC2::DescribeVpcEndpointsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVpcEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_vpc_endpoints(@input)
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

  class DescribeVpcEndpointServiceConfigurations
    include ::Iterator(::AWS::EC2::DescribeVpcEndpointServiceConfigurationsResponse)

    @input : ::AWS::EC2::DescribeVpcEndpointServiceConfigurationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVpcEndpointServiceConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_vpc_endpoint_service_configurations(@input)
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

  class DescribeVpcEndpointServicePermissions
    include ::Iterator(::AWS::EC2::DescribeVpcEndpointServicePermissionsResponse)

    @input : ::AWS::EC2::DescribeVpcEndpointServicePermissionsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVpcEndpointServicePermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_vpc_endpoint_service_permissions(@input)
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

  class DescribeVpcPeeringConnections
    include ::Iterator(::AWS::EC2::DescribeVpcPeeringConnectionsResponse)

    @input : ::AWS::EC2::DescribeVpcPeeringConnectionsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVpcPeeringConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_vpc_peering_connections(@input)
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

  class DescribeVpcs
    include ::Iterator(::AWS::EC2::DescribeVpcsResponse)

    @input : ::AWS::EC2::DescribeVpcsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVpcsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_vpcs(@input)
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

  class DescribeVpnConcentrators
    include ::Iterator(::AWS::EC2::DescribeVpnConcentratorsResponse)

    @input : ::AWS::EC2::DescribeVpnConcentratorsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::DescribeVpnConcentratorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_vpn_concentrators(@input)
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

  class GetAssociatedIpv6PoolCidrs
    include ::Iterator(::AWS::EC2::GetAssociatedIpv6PoolCidrsResponse)

    @input : ::AWS::EC2::GetAssociatedIpv6PoolCidrsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetAssociatedIpv6PoolCidrsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_associated_ipv6_pool_cidrs(@input)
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

  class GetAwsNetworkPerformanceData
    include ::Iterator(::AWS::EC2::GetAwsNetworkPerformanceDataResponse)

    @input : ::AWS::EC2::GetAwsNetworkPerformanceDataRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetAwsNetworkPerformanceDataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_aws_network_performance_data(@input)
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

  class GetCapacityManagerMetricData
    include ::Iterator(::AWS::EC2::GetCapacityManagerMetricDataResponse)

    @input : ::AWS::EC2::GetCapacityManagerMetricDataRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetCapacityManagerMetricDataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_capacity_manager_metric_data(@input)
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

  class GetCapacityManagerMetricDimensions
    include ::Iterator(::AWS::EC2::GetCapacityManagerMetricDimensionsResponse)

    @input : ::AWS::EC2::GetCapacityManagerMetricDimensionsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetCapacityManagerMetricDimensionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_capacity_manager_metric_dimensions(@input)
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

  class GetCapacityManagerMonitoredTagKeys
    include ::Iterator(::AWS::EC2::GetCapacityManagerMonitoredTagKeysResponse)

    @input : ::AWS::EC2::GetCapacityManagerMonitoredTagKeysRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetCapacityManagerMonitoredTagKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_capacity_manager_monitored_tag_keys(@input)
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

  class GetGroupsForCapacityReservation
    include ::Iterator(::AWS::EC2::GetGroupsForCapacityReservationResponse)

    @input : ::AWS::EC2::GetGroupsForCapacityReservationRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetGroupsForCapacityReservationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_groups_for_capacity_reservation(@input)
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

  class GetImageFindings
    include ::Iterator(::AWS::EC2::GetImageFindingsResponse)

    @input : ::AWS::EC2::GetImageFindingsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetImageFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_image_findings(@input)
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

  class GetInstanceTypesFromInstanceRequirements
    include ::Iterator(::AWS::EC2::GetInstanceTypesFromInstanceRequirementsResponse)

    @input : ::AWS::EC2::GetInstanceTypesFromInstanceRequirementsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetInstanceTypesFromInstanceRequirementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_instance_types_from_instance_requirements(@input)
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

  class GetIpamAddressHistory
    include ::Iterator(::AWS::EC2::GetIpamAddressHistoryResponse)

    @input : ::AWS::EC2::GetIpamAddressHistoryRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetIpamAddressHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_ipam_address_history(@input)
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

  class GetIpamDiscoveredAccounts
    include ::Iterator(::AWS::EC2::GetIpamDiscoveredAccountsResponse)

    @input : ::AWS::EC2::GetIpamDiscoveredAccountsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetIpamDiscoveredAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_ipam_discovered_accounts(@input)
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

  class GetIpamDiscoveredResourceCidrs
    include ::Iterator(::AWS::EC2::GetIpamDiscoveredResourceCidrsResponse)

    @input : ::AWS::EC2::GetIpamDiscoveredResourceCidrsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetIpamDiscoveredResourceCidrsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_ipam_discovered_resource_cidrs(@input)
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

  class GetIpamPoolAllocations
    include ::Iterator(::AWS::EC2::GetIpamPoolAllocationsResponse)

    @input : ::AWS::EC2::GetIpamPoolAllocationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetIpamPoolAllocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_ipam_pool_allocations(@input)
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

  class GetIpamPoolCidrs
    include ::Iterator(::AWS::EC2::GetIpamPoolCidrsResponse)

    @input : ::AWS::EC2::GetIpamPoolCidrsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetIpamPoolCidrsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_ipam_pool_cidrs(@input)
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

  class GetIpamPrefixListResolverRules
    include ::Iterator(::AWS::EC2::GetIpamPrefixListResolverRulesResponse)

    @input : ::AWS::EC2::GetIpamPrefixListResolverRulesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetIpamPrefixListResolverRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_ipam_prefix_list_resolver_rules(@input)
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

  class GetIpamPrefixListResolverVersionEntries
    include ::Iterator(::AWS::EC2::GetIpamPrefixListResolverVersionEntriesResponse)

    @input : ::AWS::EC2::GetIpamPrefixListResolverVersionEntriesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetIpamPrefixListResolverVersionEntriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_ipam_prefix_list_resolver_version_entries(@input)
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

  class GetIpamPrefixListResolverVersions
    include ::Iterator(::AWS::EC2::GetIpamPrefixListResolverVersionsResponse)

    @input : ::AWS::EC2::GetIpamPrefixListResolverVersionsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetIpamPrefixListResolverVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_ipam_prefix_list_resolver_versions(@input)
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

  class GetIpamResourceCidrs
    include ::Iterator(::AWS::EC2::GetIpamResourceCidrsResponse)

    @input : ::AWS::EC2::GetIpamResourceCidrsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetIpamResourceCidrsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_ipam_resource_cidrs(@input)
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

  class GetManagedPrefixListAssociations
    include ::Iterator(::AWS::EC2::GetManagedPrefixListAssociationsResponse)

    @input : ::AWS::EC2::GetManagedPrefixListAssociationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetManagedPrefixListAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_managed_prefix_list_associations(@input)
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

  class GetManagedPrefixListEntries
    include ::Iterator(::AWS::EC2::GetManagedPrefixListEntriesResponse)

    @input : ::AWS::EC2::GetManagedPrefixListEntriesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetManagedPrefixListEntriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_managed_prefix_list_entries(@input)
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

  class GetNetworkInsightsAccessScopeAnalysisFindings
    include ::Iterator(::AWS::EC2::GetNetworkInsightsAccessScopeAnalysisFindingsResponse)

    @input : ::AWS::EC2::GetNetworkInsightsAccessScopeAnalysisFindingsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetNetworkInsightsAccessScopeAnalysisFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_network_insights_access_scope_analysis_findings(@input)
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

  class GetSecurityGroupsForVpc
    include ::Iterator(::AWS::EC2::GetSecurityGroupsForVpcResponse)

    @input : ::AWS::EC2::GetSecurityGroupsForVpcRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetSecurityGroupsForVpcRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_security_groups_for_vpc(@input)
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

  class GetSpotPlacementScores
    include ::Iterator(::AWS::EC2::GetSpotPlacementScoresResponse)

    @input : ::AWS::EC2::GetSpotPlacementScoresRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetSpotPlacementScoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_spot_placement_scores(@input)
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

  class GetTransitGatewayAttachmentPropagations
    include ::Iterator(::AWS::EC2::GetTransitGatewayAttachmentPropagationsResponse)

    @input : ::AWS::EC2::GetTransitGatewayAttachmentPropagationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetTransitGatewayAttachmentPropagationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_transit_gateway_attachment_propagations(@input)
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

  class GetTransitGatewayMulticastDomainAssociations
    include ::Iterator(::AWS::EC2::GetTransitGatewayMulticastDomainAssociationsResponse)

    @input : ::AWS::EC2::GetTransitGatewayMulticastDomainAssociationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetTransitGatewayMulticastDomainAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_transit_gateway_multicast_domain_associations(@input)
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

  class GetTransitGatewayPolicyTableAssociations
    include ::Iterator(::AWS::EC2::GetTransitGatewayPolicyTableAssociationsResponse)

    @input : ::AWS::EC2::GetTransitGatewayPolicyTableAssociationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetTransitGatewayPolicyTableAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_transit_gateway_policy_table_associations(@input)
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

  class GetTransitGatewayPolicyTableEntries
    include ::Iterator(::AWS::EC2::GetTransitGatewayPolicyTableEntriesResponse)

    @input : ::AWS::EC2::GetTransitGatewayPolicyTableEntriesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetTransitGatewayPolicyTableEntriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_transit_gateway_policy_table_entries(@input)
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

  class GetTransitGatewayPrefixListReferences
    include ::Iterator(::AWS::EC2::GetTransitGatewayPrefixListReferencesResponse)

    @input : ::AWS::EC2::GetTransitGatewayPrefixListReferencesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetTransitGatewayPrefixListReferencesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_transit_gateway_prefix_list_references(@input)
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

  class GetTransitGatewayRouteTableAssociations
    include ::Iterator(::AWS::EC2::GetTransitGatewayRouteTableAssociationsResponse)

    @input : ::AWS::EC2::GetTransitGatewayRouteTableAssociationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetTransitGatewayRouteTableAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_transit_gateway_route_table_associations(@input)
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

  class GetTransitGatewayRouteTablePropagations
    include ::Iterator(::AWS::EC2::GetTransitGatewayRouteTablePropagationsResponse)

    @input : ::AWS::EC2::GetTransitGatewayRouteTablePropagationsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetTransitGatewayRouteTablePropagationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_transit_gateway_route_table_propagations(@input)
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

  class GetVpnConnectionDeviceTypes
    include ::Iterator(::AWS::EC2::GetVpnConnectionDeviceTypesResponse)

    @input : ::AWS::EC2::GetVpnConnectionDeviceTypesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::GetVpnConnectionDeviceTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_vpn_connection_device_types(@input)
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

  class ListImagesInRecycleBin
    include ::Iterator(::AWS::EC2::ListImagesInRecycleBinResponse)

    @input : ::AWS::EC2::ListImagesInRecycleBinRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::ListImagesInRecycleBinRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_images_in_recycle_bin(@input)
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

  class ListSnapshotsInRecycleBin
    include ::Iterator(::AWS::EC2::ListSnapshotsInRecycleBinResponse)

    @input : ::AWS::EC2::ListSnapshotsInRecycleBinRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::ListSnapshotsInRecycleBinRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_snapshots_in_recycle_bin(@input)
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

  class SearchLocalGatewayRoutes
    include ::Iterator(::AWS::EC2::SearchLocalGatewayRoutesResponse)

    @input : ::AWS::EC2::SearchLocalGatewayRoutesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::SearchLocalGatewayRoutesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_local_gateway_routes(@input)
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

  class SearchTransitGatewayMulticastGroups
    include ::Iterator(::AWS::EC2::SearchTransitGatewayMulticastGroupsResponse)

    @input : ::AWS::EC2::SearchTransitGatewayMulticastGroupsRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::SearchTransitGatewayMulticastGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_transit_gateway_multicast_groups(@input)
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

  class SearchTransitGatewayRoutes
    include ::Iterator(::AWS::EC2::SearchTransitGatewayRoutesResponse)

    @input : ::AWS::EC2::SearchTransitGatewayRoutesRequest

    def initialize(@client : ::AWS::EC2::Client, input : ::AWS::EC2::SearchTransitGatewayRoutesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_transit_gateway_routes(@input)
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

class AWS::EC2::DescribeAddressesAttributeRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeAddressTransfersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeAwsNetworkPerformanceMetricSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeByoipCidrsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeCapacityBlockExtensionHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeCapacityBlockExtensionOfferingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeCapacityBlockOfferingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeCapacityBlocksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeCapacityBlockStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeCapacityManagerDataExportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeCapacityReservationBillingRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeCapacityReservationDateChangeQuotesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeCapacityReservationFleetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeCapacityReservationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeCarrierGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeClassicLinkInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeClientVpnAuthorizationRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeClientVpnConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeClientVpnEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeClientVpnRoutesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeClientVpnTargetNetworksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeCoipPoolsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeDhcpOptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeEgressOnlyInternetGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeExportImageTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeFastLaunchImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeFastSnapshotRestoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeFleetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeFlowLogsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeFpgaImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeHostReservationOfferingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeHostReservationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeHostsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeIamInstanceProfileAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeImageReferencesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeImageUsageReportEntriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeImageUsageReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeImportImageTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeImportSnapshotTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeInstanceConnectEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeInstanceCreditSpecificationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeInstanceEventWindowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeInstanceImageMetadataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeInstanceStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeInstanceTopologyRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeInstanceTypeOfferingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeInstanceTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeInternetGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeIpamPoolAllocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeIpamPoolsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeIpamPrefixListResolversRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeIpamPrefixListResolverTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeIpamResourceDiscoveriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeIpamResourceDiscoveryAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeIpamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeIpamScopesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeIpv6PoolsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeLaunchTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeLaunchTemplateVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeLocalGatewayRouteTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeLocalGatewayRouteTableVpcAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeLocalGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeLocalGatewayVirtualInterfaceGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeLocalGatewayVirtualInterfacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeMacHostsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeMacModificationTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeManagedPrefixListsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeMetricCategoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeMovingAddressesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeNatGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeNetworkAclsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeNetworkingFlexCostAllocationPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeNetworkingFlexCostAllocationPolicyAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeNetworkInsightsAccessScopeAnalysesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeNetworkInsightsAccessScopesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeNetworkInsightsAnalysesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeNetworkInsightsPathsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeNetworkInterfacePermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeNetworkInterfacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribePrefixListsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribePrincipalIdFormatRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribePublicIpv4PoolsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeReplaceRootVolumeTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeReservedInstancesModificationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeReservedInstancesOfferingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeRouteServerEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeRouteServerPeersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeRouteServersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeRouteTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeScheduledInstanceAvailabilityRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeScheduledInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSecondaryInterfacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSecondaryNetworkAclAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSecondaryNetworkAclEntriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSecondaryNetworkAclsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSecondaryNetworksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSecondarySubnetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSecurityGroupRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSecurityGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSecurityGroupVpcAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSnapshotTierStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSpotFleetRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSpotInstanceRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSpotPriceHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeStaleSecurityGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeStoreImageTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeSubnetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTrafficMirrorFiltersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTrafficMirrorSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTrafficMirrorTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTransitGatewayAttachmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTransitGatewayConnectPeersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTransitGatewayConnectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTransitGatewayMulticastDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTransitGatewayPeeringAttachmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTransitGatewayPolicyTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTransitGatewayRouteTableAnnouncementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTransitGatewayRouteTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTransitGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTransitGatewayVpcAttachmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeTrunkInterfaceAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVerifiedAccessEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVerifiedAccessGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVerifiedAccessInstanceLoggingConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVerifiedAccessInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVerifiedAccessTrustProvidersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVirtualEdgeNetworkGatewayAllowedAdvertisementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVirtualEdgeNetworkGatewayRoutesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableFibRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableRibRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVirtualEdgeNetworkGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVirtualEdgeNetworkRouteServerPeersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVolumesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVolumesModificationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVolumeStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVpcClassicLinkDnsSupportRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVpcEndpointConnectionNotificationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVpcEndpointConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVpcEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVpcEndpointServiceConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVpcEndpointServicePermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVpcPeeringConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVpcsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::DescribeVpnConcentratorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetAssociatedIpv6PoolCidrsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetAwsNetworkPerformanceDataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetCapacityManagerMetricDataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetCapacityManagerMetricDimensionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetCapacityManagerMonitoredTagKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetGroupsForCapacityReservationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetImageFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetInstanceTypesFromInstanceRequirementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetIpamAddressHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetIpamDiscoveredAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetIpamDiscoveredResourceCidrsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetIpamPoolAllocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetIpamPoolCidrsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetIpamPrefixListResolverRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetIpamPrefixListResolverVersionEntriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetIpamPrefixListResolverVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetIpamResourceCidrsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetManagedPrefixListAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetManagedPrefixListEntriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetNetworkInsightsAccessScopeAnalysisFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetSecurityGroupsForVpcRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetSpotPlacementScoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetTransitGatewayAttachmentPropagationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetTransitGatewayMulticastDomainAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetTransitGatewayPolicyTableAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetTransitGatewayPolicyTableEntriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetTransitGatewayPrefixListReferencesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetTransitGatewayRouteTableAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetTransitGatewayRouteTablePropagationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::GetVpnConnectionDeviceTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::ListImagesInRecycleBinRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::ListSnapshotsInRecycleBinRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::SearchLocalGatewayRoutesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::SearchTransitGatewayMulticastGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EC2::SearchTransitGatewayRoutesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
