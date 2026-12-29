require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::EC2
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("ec2", "2016-11-15", config, sdk_id: "EC2")
    end

    # Accepts an Elastic IP address transfer. For more information, see
    # [Accept a transferred Elastic IP
    # address](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-eips.html#using-instance-addressing-eips-transfer-accept)
    # in the *Amazon VPC User Guide*.
    query_operation accept_address_transfer, "AcceptAddressTransfer", ::AWS::EC2::AcceptAddressTransferRequest, ::AWS::EC2::AcceptAddressTransferResponse, ec2: true

    # Accepts a request to assign billing of the available capacity of a
    # shared Capacity 			Reservation to your account. For more information,
    # see [Billing assignment for shared 					Amazon EC2 Capacity
    # Reservations](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/assign-billing.html).
    query_operation accept_capacity_reservation_billing_ownership, "AcceptCapacityReservationBillingOwnership", ::AWS::EC2::AcceptCapacityReservationBillingOwnershipRequest, ::AWS::EC2::AcceptCapacityReservationBillingOwnershipResponse, ec2: true

    # Accepts the Convertible Reserved Instance exchange quote described in
    # the GetReservedInstancesExchangeQuote call.
    query_operation accept_reserved_instances_exchange_quote, "AcceptReservedInstancesExchangeQuote", ::AWS::EC2::AcceptReservedInstancesExchangeQuoteRequest, ::AWS::EC2::AcceptReservedInstancesExchangeQuoteResponse, ec2: true

    # Accepts a Transit Gateway attachment request for a Client VPN
    # endpoint. The Transit Gateway owner must accept the attachment request
    # before the Client VPN endpoint can route traffic through the Transit
    # Gateway.
    query_operation accept_transit_gateway_client_vpn_attachment, "AcceptTransitGatewayClientVpnAttachment", ::AWS::EC2::AcceptTransitGatewayClientVpnAttachmentRequest, ::AWS::EC2::AcceptTransitGatewayClientVpnAttachmentResponse, ec2: true

    # Accepts a request to associate subnets with a transit gateway
    # multicast domain.
    query_operation accept_transit_gateway_multicast_domain_associations, "AcceptTransitGatewayMulticastDomainAssociations", ::AWS::EC2::AcceptTransitGatewayMulticastDomainAssociationsRequest, ::AWS::EC2::AcceptTransitGatewayMulticastDomainAssociationsResponse, ec2: true

    # Accepts a transit gateway peering attachment request. The peering
    # attachment must be in the `pendingAcceptance` state.
    query_operation accept_transit_gateway_peering_attachment, "AcceptTransitGatewayPeeringAttachment", ::AWS::EC2::AcceptTransitGatewayPeeringAttachmentRequest, ::AWS::EC2::AcceptTransitGatewayPeeringAttachmentResponse, ec2: true

    # Accepts an SSE Connect attachment to a transit gateway. To use this
    # operation, you must have ownership of the transit gateway and must
    # have shared it with the SSE Connect owner using Amazon Web Services
    # Resource Access Manager (Amazon Web Services RAM).
    #
    # The attachment must be in the `pendingAcceptance` state. To reject the
    # attachment, use RejectTransitGatewaySseConnectAttachment.
    query_operation accept_transit_gateway_sse_connect_attachment, "AcceptTransitGatewaySseConnectAttachment", ::AWS::EC2::AcceptTransitGatewaySseConnectAttachmentRequest, ::AWS::EC2::AcceptTransitGatewaySseConnectAttachmentResponse, ec2: true

    # Accepts a request to attach a VPC to a transit gateway.
    #
    # The VPC attachment must be in the `pendingAcceptance` state. Use
    # DescribeTransitGatewayVpcAttachments to view your pending VPC
    # attachment requests. Use RejectTransitGatewayVpcAttachment to reject a
    # VPC attachment request.
    query_operation accept_transit_gateway_vpc_attachment, "AcceptTransitGatewayVpcAttachment", ::AWS::EC2::AcceptTransitGatewayVpcAttachmentRequest, ::AWS::EC2::AcceptTransitGatewayVpcAttachmentResponse, ec2: true

    # Accepts connection requests to your VPC endpoint service.
    query_operation accept_vpc_endpoint_connections, "AcceptVpcEndpointConnections", ::AWS::EC2::AcceptVpcEndpointConnectionsRequest, ::AWS::EC2::AcceptVpcEndpointConnectionsResponse, ec2: true

    # Accept a VPC peering connection request. To accept a request, the VPC
    # peering connection must be in the `pending-acceptance` state, and you
    # must be the owner of the peer VPC. Use DescribeVpcPeeringConnections
    # to view your outstanding VPC peering connection requests.
    #
    # For an inter-Region VPC peering connection request, you must accept
    # the VPC peering connection in the Region of the accepter VPC.
    #
    # If the requester allows multipath resilience, accepting the request
    # also allows multipath resilience for the accepter VPC, and the
    # `multipathResilienceStatus` of the VPC peering connection becomes
    # `enabled`. Additional charges apply. For more information, see [Amazon
    # VPC pricing](http://aws.amazon.com/vpc/pricing/). To stop allowing
    # multipath resilience for the accepter VPC, use
    # ModifyVpcPeeringConnectionOptions and set `AllowMultipathResilience`
    # to `false`.
    query_operation accept_vpc_peering_connection, "AcceptVpcPeeringConnection", ::AWS::EC2::AcceptVpcPeeringConnectionRequest, ::AWS::EC2::AcceptVpcPeeringConnectionResponse, ec2: true

    # Advertises an IPv4 or IPv6 address range that is provisioned for use
    # with your Amazon Web Services resources through bring your own IP
    # addresses (BYOIP).
    #
    # You can perform this operation at most once every 10 seconds, even if
    # you specify different address ranges each time.
    #
    # We recommend that you stop advertising the BYOIP CIDR from other
    # locations when you advertise it from Amazon Web Services. To minimize
    # down time, you can configure your Amazon Web Services resources to use
    # an address from a BYOIP CIDR before it is advertised, and then
    # simultaneously stop advertising it from the current location and start
    # advertising it through Amazon Web Services.
    #
    # It can take a few minutes before traffic to the specified addresses
    # starts routing to Amazon Web Services because of BGP propagation
    # delays.
    query_operation advertise_byoip_cidr, "AdvertiseByoipCidr", ::AWS::EC2::AdvertiseByoipCidrRequest, ::AWS::EC2::AdvertiseByoipCidrResponse, ec2: true

    # Allocates an Elastic IP address to your Amazon Web Services account.
    # After you allocate the Elastic IP address you can associate it with an
    # instance or network interface. After you release an Elastic IP
    # address, it is released to the IP address pool and can be allocated to
    # a different Amazon Web Services account.
    #
    # You can allocate an Elastic IP address from one of the following
    # address pools:
    #
    # - Amazon's pool of IPv4 addresses
    # - Public IPv4 address range that you own and bring to your Amazon Web
    #   Services account using [Bring Your Own IP Addresses
    #   (BYOIP)](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-byoip.html)
    # - An IPv4 IPAM pool with an Amazon-provided or BYOIP public IPv4
    #   address range
    # - IPv4 addresses from your on-premises network made available for use
    #   with an Outpost using a [customer-owned IP address
    #   pool](https://docs.aws.amazon.com/outposts/latest/userguide/routing.html#ip-addressing)
    #   (CoIP pool)
    #
    # For more information, see [Elastic IP
    # Addresses](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/elastic-ip-addresses-eip.html)
    # in the *Amazon EC2 User Guide*.
    #
    # If you release an Elastic IP address, you might be able to recover it.
    # You cannot recover an Elastic IP address that you released after it is
    # allocated to another Amazon Web Services account. To attempt to
    # recover an Elastic IP address that you released, specify it in this
    # operation.
    #
    # You can allocate a carrier IP address which is a public IP address
    # from a telecommunication carrier, to a network interface which resides
    # in a subnet in a Wavelength Zone (for example an EC2 instance).
    query_operation allocate_address, "AllocateAddress", ::AWS::EC2::AllocateAddressRequest, ::AWS::EC2::AllocateAddressResponse, ec2: true

    # Allocates a Dedicated Host to your account. At a minimum, specify the
    # supported instance type or instance family, the Availability Zone in
    # which to allocate the host, and the number of hosts to allocate.
    query_operation allocate_hosts, "AllocateHosts", ::AWS::EC2::AllocateHostsRequest, ::AWS::EC2::AllocateHostsResponse, ec2: true

    # Allocate a CIDR from an IPAM pool. The Region you use should be the
    # IPAM pool locale. The locale is the Amazon Web Services Region where
    # this IPAM pool is available for allocations.
    #
    # In IPAM, an allocation is a CIDR assignment from an IPAM pool to
    # another IPAM pool or to a resource. For more information, see
    # [Allocate
    # CIDRs](https://docs.aws.amazon.com/vpc/latest/ipam/allocate-cidrs-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    #
    # **Note:**
    #
    # This action creates an allocation with strong consistency. The
    # returned CIDR will not overlap with any other allocations from the
    # same pool.
    query_operation allocate_ipam_pool_cidr, "AllocateIpamPoolCidr", ::AWS::EC2::AllocateIpamPoolCidrRequest, ::AWS::EC2::AllocateIpamPoolCidrResponse, ec2: true,
      idempotency_token: true

    # Applies a security group to the association between the target network
    # and the Client VPN endpoint. This action replaces the existing
    # 			security groups with the specified security groups.
    query_operation apply_security_groups_to_client_vpn_target_network, "ApplySecurityGroupsToClientVpnTargetNetwork", ::AWS::EC2::ApplySecurityGroupsToClientVpnTargetNetworkRequest, ::AWS::EC2::ApplySecurityGroupsToClientVpnTargetNetworkResponse, ec2: true

    # Assigns the specified IPv6 addresses to the specified network
    # interface. You can specify specific IPv6 addresses, or you can specify
    # the number of IPv6 addresses to be automatically assigned from the
    # subnet's IPv6 CIDR block range. You can assign as many IPv6 addresses
    # to a network interface as you can assign private IPv4 addresses, and
    # the limit varies by instance type.
    #
    # You must specify either the IPv6 addresses or the IPv6 address count
    # in the request.
    #
    # You can optionally use Prefix Delegation on the network interface. You
    # must specify either the IPV6 Prefix Delegation prefixes, or the IPv6
    # Prefix Delegation count. For information, see [Assigning prefixes to
    # network
    # interfaces](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-prefix-eni.html)
    # in the *Amazon EC2 User Guide*.
    query_operation assign_ipv6_addresses, "AssignIpv6Addresses", ::AWS::EC2::AssignIpv6AddressesRequest, ::AWS::EC2::AssignIpv6AddressesResponse, ec2: true

    # Assigns the specified secondary private IP addresses to the specified
    # network interface.
    #
    # You can specify specific secondary IP addresses, or you can specify
    # the number of secondary IP addresses to be automatically assigned from
    # the subnet's CIDR block range. The number of secondary IP addresses
    # that you can assign to an instance varies by instance type. For more
    # information about Elastic IP addresses, see [Elastic IP
    # Addresses](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/elastic-ip-addresses-eip.html)
    # in the *Amazon EC2 User Guide*.
    #
    # When you move a secondary private IP address to another network
    # interface, any Elastic IP address that is associated with the IP
    # address is also moved.
    #
    # Remapping an IP address is an asynchronous operation. When you move an
    # IP address from one network interface to another, check
    # `network/interfaces/macs/mac/local-ipv4s` in the instance metadata to
    # confirm that the remapping is complete.
    #
    # You must specify either the IP addresses or the IP address count in
    # the request.
    #
    # You can optionally use Prefix Delegation on the network interface. You
    # must specify either the IPv4 Prefix Delegation prefixes, or the IPv4
    # Prefix Delegation count. For information, see [Assigning prefixes to
    # network
    # interfaces](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-prefix-eni.html)
    # in the *Amazon EC2 User Guide*.
    query_operation assign_private_ip_addresses, "AssignPrivateIpAddresses", ::AWS::EC2::AssignPrivateIpAddressesRequest, ::AWS::EC2::AssignPrivateIpAddressesResponse, ec2: true

    # Assigns private IPv4 addresses to a private NAT gateway. For more
    # information, see [Work with NAT
    # gateways](https://docs.aws.amazon.com/vpc/latest/userguide/nat-gateway-working-with.html)
    # in the *Amazon VPC User Guide*.
    query_operation assign_private_nat_gateway_address, "AssignPrivateNatGatewayAddress", ::AWS::EC2::AssignPrivateNatGatewayAddressRequest, ::AWS::EC2::AssignPrivateNatGatewayAddressResponse, ec2: true

    # Associates an Elastic IP address, or carrier IP address (for instances
    # that are in subnets in Wavelength Zones) with an instance or a network
    # interface. Before you can use an Elastic IP address, you must allocate
    # it to your account.
    #
    # If the Elastic IP address is already associated with a different
    # instance, it is disassociated from that instance and associated with
    # the specified instance. If you associate an Elastic IP address with an
    # instance that has an existing Elastic IP address, the existing address
    # is disassociated from the instance, but remains allocated to your
    # account.
    #
    # [Subnets in Wavelength Zones] You can associate an IP address from the
    # telecommunication carrier to the instance or network interface.
    #
    # You cannot associate an Elastic IP address with an interface in a
    # different network border group.
    #
    # **Important:**
    #
    # This is an idempotent operation. If you perform the operation more
    # than once, Amazon EC2 doesn't return an error, and you may be charged
    # for each time the Elastic IP address is remapped to the same instance.
    # For more information, see the *Elastic IP Addresses* section of
    # [Amazon EC2 Pricing](http://aws.amazon.com/ec2/pricing/).
    query_operation associate_address, "AssociateAddress", ::AWS::EC2::AssociateAddressRequest, ::AWS::EC2::AssociateAddressResponse, ec2: true

    # Associates an application status check with instances or
    # [tags](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_Tags.html).
    # Once you create an association, health monitoring automatically begins
    # for the specified instances or for instances that match the specified
    # tags. The following rules apply:
    #
    # - You must specify either `TargetTagAssociations` or `InstanceIds`,
    #   but not both. Specifying both results in an
    #   `InvalidParameterCombination` error.
    # - You must own the application status check. The check must already
    #   exist in your account.
    # - You must not leave tag keys blank.
    # - You can create a maximum of 50 tag associations for each application
    #   status check.
    # - You can use `DisassociateApplicationStatusCheck` to remove
    #   associations.
    # - You can associate
    #   [tags](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_Tags.html)
    #   so that the application status check automatically monitors all
    #   current and future instances that have the specified tags.
    query_operation associate_application_status_check, "AssociateApplicationStatusCheck", ::AWS::EC2::AssociateApplicationStatusCheckRequest, ::AWS::EC2::AssociateApplicationStatusCheckResponse, ec2: true,
      idempotency_token: true

    # Initiates a request to assign billing of the unused capacity of a
    # shared Capacity 			Reservation to a consumer account that is
    # consolidated under the same Amazon Web Services 			organizations payer
    # account. For more information, see [Billing assignment for shared
    # 					Amazon EC2 Capacity
    # Reservations](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/assign-billing.html).
    query_operation associate_capacity_reservation_billing_owner, "AssociateCapacityReservationBillingOwner", ::AWS::EC2::AssociateCapacityReservationBillingOwnerRequest, ::AWS::EC2::AssociateCapacityReservationBillingOwnerResponse, ec2: true

    # Associates a target network with a Client VPN endpoint. A target
    # network is a subnet in a VPC. You can associate multiple subnets from
    # the same VPC with a Client VPN endpoint. You can associate only one
    # subnet in each Availability Zone. We recommend that you associate at
    # least two subnets to provide Availability Zone redundancy.
    #
    # If you specified a VPC when you created the Client VPN endpoint or if
    # you have previous subnet associations, the specified subnet must be in
    # the same VPC. To specify a subnet that's in a different VPC, you must
    # first modify the Client VPN endpoint (ModifyClientVpnEndpoint) and
    # change the VPC that's associated with it.
    query_operation associate_client_vpn_target_network, "AssociateClientVpnTargetNetwork", ::AWS::EC2::AssociateClientVpnTargetNetworkRequest, ::AWS::EC2::AssociateClientVpnTargetNetworkResponse, ec2: true,
      idempotency_token: true

    # Associates a set of DHCP options (that you've previously created) with
    # the specified VPC, or associates no DHCP options with the VPC.
    #
    # After you associate the options with the VPC, any existing instances
    # and all new instances that you launch in that VPC use the options. You
    # don't need to restart or relaunch the instances. They automatically
    # pick up the changes within a few hours, depending on how frequently
    # the instance renews its DHCP lease. You can explicitly renew the lease
    # using the operating system on the instance.
    #
    # For more information, see [DHCP option
    # sets](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_DHCP_Options.html)
    # in the *Amazon VPC User Guide*.
    query_operation associate_dhcp_options, "AssociateDhcpOptions", ::AWS::EC2::AssociateDhcpOptionsRequest, nil, return_type: Nil, ec2: true

    # Associates an Identity and Access Management (IAM) role with an
    # Certificate Manager (ACM) certificate. 			This enables the certificate
    # to be used by the ACM for Nitro Enclaves application inside an
    # enclave. For more 			information, see [Certificate Manager for Nitro
    # Enclaves](https://docs.aws.amazon.com/enclaves/latest/user/nitro-enclave-refapp.html)
    # in the *Amazon Web Services Nitro Enclaves 					User Guide*.
    #
    # When the IAM role is associated with the ACM certificate, the
    # certificate, certificate chain, and encrypted 			private key are
    # placed in an Amazon S3 location that only the associated IAM role can
    # access. The private key of the certificate 			is encrypted with an
    # Amazon Web Services managed key that has an attached attestation-based
    # key policy.
    #
    # To enable the IAM role to access the Amazon S3 object, you must grant
    # it permission to call `s3:GetObject` 			on the Amazon S3 bucket
    # returned by the command. To enable the IAM role to access the KMS key,
    # 			you must grant it permission to call `kms:Decrypt` on the KMS key
    # returned by the command. 			For more information, see [Grant the role
    # permission to access the certificate and encryption
    # key](https://docs.aws.amazon.com/enclaves/latest/user/nitro-enclave-refapp.html#add-policy)
    # in the 			*Amazon Web Services Nitro Enclaves User Guide*.
    query_operation associate_enclave_certificate_iam_role, "AssociateEnclaveCertificateIamRole", ::AWS::EC2::AssociateEnclaveCertificateIamRoleRequest, ::AWS::EC2::AssociateEnclaveCertificateIamRoleResponse, ec2: true

    # Associates an IAM instance profile with a running or stopped instance.
    # You cannot associate more than one IAM instance profile with an
    # instance.
    query_operation associate_iam_instance_profile, "AssociateIamInstanceProfile", ::AWS::EC2::AssociateIamInstanceProfileRequest, ::AWS::EC2::AssociateIamInstanceProfileResponse, ec2: true

    # Associates one or more targets with an event window. Only one type of
    # target (instance IDs, Dedicated Host IDs, or tags) can be specified
    # with an event window.
    #
    # For more information, see [Define event windows for scheduled
    # events](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/event-windows.html)
    # in the *Amazon EC2 User Guide*.
    query_operation associate_instance_event_window, "AssociateInstanceEventWindow", ::AWS::EC2::AssociateInstanceEventWindowRequest, ::AWS::EC2::AssociateInstanceEventWindowResponse, ec2: true

    # Associates your Autonomous System Number (ASN) with a BYOIP CIDR that
    # you own in the same Amazon Web Services Region. For more information,
    # see [Tutorial: Bring your ASN to
    # IPAM](https://docs.aws.amazon.com/vpc/latest/ipam/tutorials-byoasn.html)
    # in the *Amazon VPC IPAM guide*.
    #
    # After the association succeeds, the ASN is eligible for advertisement.
    # You can view the association with
    # [DescribeByoipCidrs](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeByoipCidrs.html).
    # You can advertise the CIDR with
    # [AdvertiseByoipCidr](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_AdvertiseByoipCidr.html).
    query_operation associate_ipam_byoasn, "AssociateIpamByoasn", ::AWS::EC2::AssociateIpamByoasnRequest, ::AWS::EC2::AssociateIpamByoasnResponse, ec2: true

    # Associates an IPAM resource discovery with an Amazon VPC IPAM. A
    # resource discovery is an IPAM component that enables IPAM to manage
    # and monitor resources that belong to the owning account.
    query_operation associate_ipam_resource_discovery, "AssociateIpamResourceDiscovery", ::AWS::EC2::AssociateIpamResourceDiscoveryRequest, ::AWS::EC2::AssociateIpamResourceDiscoveryResponse, ec2: true,
      idempotency_token: true

    # Associates an additional KMS key with an encrypted Amazon EBS
    # snapshot. With the associated key, you have a second, independent way
    # to access the snapshot's data, in addition to the key the snapshot is
    # already encrypted under. Associating a key doesn't re-encrypt the
    # snapshot or grant access to its original key.
    #
    # For more information, see [Associated KMS
    # keys](https://docs.aws.amazon.com/ebs/latest/userguide/associated-kms-keys.html)
    # in the *Amazon EBS User Guide*.
    query_operation associate_kms_key_id, "AssociateKmsKeyId", ::AWS::EC2::AssociateKmsKeyIdRequest, ::AWS::EC2::AssociateKmsKeyIdResponse, ec2: true

    # Associates Elastic IP addresses (EIPs) and private IPv4 addresses with
    # a public NAT gateway. For more information, see [Work with NAT
    # gateways](https://docs.aws.amazon.com/vpc/latest/userguide/nat-gateway-working-with.html)
    # in the *Amazon VPC User Guide*.
    #
    # By default, you can associate up to 2 Elastic IP addresses per public
    # NAT gateway. You can increase the limit by requesting a quota
    # adjustment. For more information, see [Elastic IP address
    # quotas](https://docs.aws.amazon.com/vpc/latest/userguide/amazon-vpc-limits.html#vpc-limits-eips)
    # in the *Amazon VPC User Guide*.
    #
    # **Important:**
    #
    # When you associate an EIP or secondary EIPs with a public NAT gateway,
    # the network border group of the EIPs must match the network border
    # group of the Availability Zone (AZ) that the public NAT gateway is in.
    # If it's not the same, the EIP will fail to associate. You can see the
    # network border group for the subnet's AZ by viewing the details of the
    # subnet. Similarly, you can view the network border group of an EIP by
    # viewing the details of the EIP address. For more information about
    # network border groups and EIPs, see [Allocate an Elastic IP
    # address](https://docs.aws.amazon.com/vpc/latest/userguide/WorkWithEIPs.html)
    # in the *Amazon VPC User Guide*.
    query_operation associate_nat_gateway_address, "AssociateNatGatewayAddress", ::AWS::EC2::AssociateNatGatewayAddressRequest, ::AWS::EC2::AssociateNatGatewayAddressResponse, ec2: true

    # Associates a flex cost allocation policy with one or more network
    # resources. You can associate the policy directly with specific
    # resources by resource ID, or you can associate it with a scope of
    # resources in an account, Amazon VPC, or subnet.
    #
    # The following limits apply:
    #
    # - A request can associate up to 20 resources.
    # - A policy can have up to 100 active associations.
    # - A network resource can have only one active association, across all
    #   policies. If a resource is already associated, the response includes
    #   it in the failures with the code `ResourceAlreadyAssociated`.
    query_operation associate_networking_flex_cost_allocation_policy, "AssociateNetworkingFlexCostAllocationPolicy", ::AWS::EC2::AssociateNetworkingFlexCostAllocationPolicyRequest, ::AWS::EC2::AssociateNetworkingFlexCostAllocationPolicyResponse, ec2: true,
      idempotency_token: true

    # Associates a route server with a VPC to enable dynamic route updates.
    #
    # A route server association is the connection established between a
    # route server and a VPC.
    #
    # For more information see [Dynamic routing in your VPC with VPC Route
    # Server](https://docs.aws.amazon.com/vpc/latest/userguide/dynamic-routing-route-server.html)
    # in the *Amazon VPC User Guide*.
    query_operation associate_route_server, "AssociateRouteServer", ::AWS::EC2::AssociateRouteServerRequest, ::AWS::EC2::AssociateRouteServerResponse, ec2: true

    # Associates a subnet in your VPC or an internet gateway or virtual
    # private gateway attached to your VPC with a route table in your VPC.
    # This association causes traffic from the subnet or gateway to be
    # routed according to the routes in the route table. The action returns
    # an association ID, which you need in order to disassociate the route
    # table later. A route table can be associated with multiple subnets.
    #
    # For more information, see [Route
    # tables](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Route_Tables.html)
    # in the *Amazon VPC User Guide*.
    query_operation associate_route_table, "AssociateRouteTable", ::AWS::EC2::AssociateRouteTableRequest, ::AWS::EC2::AssociateRouteTableResponse, ec2: true

    # Associates a security group with another VPC in the same Region. This
    # enables you to use the same security group with network interfaces and
    # instances in the specified VPC.
    #
    # **Note:**
    #
    # - The VPC you want to associate the security group with must be in the
    #   same Region.
    # - You can associate the security group with another VPC if your
    #   account owns the VPC or if the VPC was shared with you.
    # - You must own the security group.
    # - You cannot use this feature with default security groups.
    # - You cannot use this feature with the default VPC.
    query_operation associate_security_group_vpc, "AssociateSecurityGroupVpc", ::AWS::EC2::AssociateSecurityGroupVpcRequest, ::AWS::EC2::AssociateSecurityGroupVpcResponse, ec2: true

    # Associates a CIDR block with your subnet. You can only associate a
    # single IPv6 CIDR block with your subnet.
    query_operation associate_subnet_cidr_block, "AssociateSubnetCidrBlock", ::AWS::EC2::AssociateSubnetCidrBlockRequest, ::AWS::EC2::AssociateSubnetCidrBlockResponse, ec2: true

    # Associates the specified subnets and transit gateway attachments with
    # the specified transit gateway multicast domain.
    #
    # The transit gateway attachment must be in the available state before
    # you can add a resource. Use
    # [DescribeTransitGatewayAttachments](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeTransitGatewayAttachments.html)
    # to see the state of the attachment.
    query_operation associate_transit_gateway_multicast_domain, "AssociateTransitGatewayMulticastDomain", ::AWS::EC2::AssociateTransitGatewayMulticastDomainRequest, ::AWS::EC2::AssociateTransitGatewayMulticastDomainResponse, ec2: true

    # Associates the specified transit gateway attachment with a transit
    # gateway policy table.
    query_operation associate_transit_gateway_policy_table, "AssociateTransitGatewayPolicyTable", ::AWS::EC2::AssociateTransitGatewayPolicyTableRequest, ::AWS::EC2::AssociateTransitGatewayPolicyTableResponse, ec2: true

    # Associates the specified attachment with the specified transit gateway
    # route table. You can associate only one route table with an
    # attachment.
    query_operation associate_transit_gateway_route_table, "AssociateTransitGatewayRouteTable", ::AWS::EC2::AssociateTransitGatewayRouteTableRequest, ::AWS::EC2::AssociateTransitGatewayRouteTableResponse, ec2: true

    # Associates a branch network interface with a trunk network interface.
    #
    # Before you create the association, use
    # [CreateNetworkInterface](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateNetworkInterface.html)
    # command and set the interface type to `trunk`. You must also create a
    # network interface for each branch network interface that you want to
    # associate with the trunk network interface.
    query_operation associate_trunk_interface, "AssociateTrunkInterface", ::AWS::EC2::AssociateTrunkInterfaceRequest, ::AWS::EC2::AssociateTrunkInterfaceResponse, ec2: true,
      idempotency_token: true

    # Associates a CIDR block with your VPC. You can associate a secondary
    # IPv4 CIDR block, an Amazon-provided IPv6 CIDR block, or an IPv6 CIDR
    # block from an IPv6 address pool that you provisioned through bring
    # your own IP addresses
    # ([BYOIP](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-byoip.html)).
    #
    # You must specify one of the following in the request: an IPv4 CIDR
    # block, an IPv6 pool, or an Amazon-provided IPv6 CIDR block.
    #
    # For more information about associating CIDR blocks with your VPC and
    # applicable restrictions, see [IP addressing for your VPCs and
    # subnets](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-ip-addressing.html)
    # in the *Amazon VPC User Guide*.
    query_operation associate_vpc_cidr_block, "AssociateVpcCidrBlock", ::AWS::EC2::AssociateVpcCidrBlockRequest, ::AWS::EC2::AssociateVpcCidrBlockResponse, ec2: true

    # **Note:**
    #
    # This action is deprecated.
    #
    # Links an EC2-Classic instance to a ClassicLink-enabled VPC through one
    # or more of the VPC 			security groups. You cannot link an EC2-Classic
    # instance to more than one VPC at a time. You 			can only link an
    # instance that's in the `running` state. An instance is
    # 			automatically unlinked from a VPC when it's stopped - you can link
    # it to the VPC again when 			you restart it.
    #
    # After you've linked an instance, you cannot change the VPC security
    # groups that are associated with it. To change the security groups, you
    # must first unlink the instance, and then link it again.
    #
    # Linking your instance to a VPC is sometimes referred to as *attaching*
    # your instance.
    query_operation attach_classic_link_vpc, "AttachClassicLinkVpc", ::AWS::EC2::AttachClassicLinkVpcRequest, ::AWS::EC2::AttachClassicLinkVpcResponse, ec2: true

    # Attaches a watermark to a non-public AMI. The watermark is a
    # structured identifier that automatically propagates to all derivative
    # images created through
    # [CreateImage](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateImage.html),
    # and
    # [CopyImage](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CopyImage.html).
    #
    # Only the AMI owner can attach watermarks. Watermarks cannot be added
    # to public AMIs.
    query_operation attach_image_watermark, "AttachImageWatermark", ::AWS::EC2::AttachImageWatermarkRequest, ::AWS::EC2::AttachImageWatermarkResponse, ec2: true

    # Attaches an internet gateway or a virtual private gateway to a VPC,
    # enabling connectivity 		 between the internet and the VPC. For more
    # information, see [Internet
    # gateways](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Internet_Gateway.html)
    # in the 		 *Amazon VPC User Guide*.
    query_operation attach_internet_gateway, "AttachInternetGateway", ::AWS::EC2::AttachInternetGatewayRequest, nil, return_type: Nil, ec2: true

    # Attaches a network interface to an instance.
    query_operation attach_network_interface, "AttachNetworkInterface", ::AWS::EC2::AttachNetworkInterfaceRequest, ::AWS::EC2::AttachNetworkInterfaceResponse, ec2: true

    # Attaches the specified Amazon Web Services Verified Access trust
    # provider to the specified Amazon Web Services Verified Access
    # instance.
    query_operation attach_verified_access_trust_provider, "AttachVerifiedAccessTrustProvider", ::AWS::EC2::AttachVerifiedAccessTrustProviderRequest, ::AWS::EC2::AttachVerifiedAccessTrustProviderResponse, ec2: true,
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Attaches an Amazon EBS volume to a `running` or `stopped` instance,
    # and exposes it to the instance with the specified device name.
    #
    # **Note:**
    #
    # The maximum number of Amazon EBS volumes that you can attach to an
    # instance depends on the instance type. If you exceed the volume
    # attachment limit for an instance type, the attachment request fails
    # with the `AttachmentLimitExceeded` error. For more information, see
    # [Instance volume
    # limits](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/volume_limits.html).
    #
    # After you attach an EBS volume, you must make it available for use.
    # For more information, see [Make an EBS volume available for
    # use](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-using-volumes.html).
    #
    # If a volume has an Amazon Web Services Marketplace product code:
    #
    # - The volume can be attached only to a stopped instance.
    # - Amazon Web Services Marketplace product codes are copied from the
    #   volume to the instance.
    # - You must be subscribed to the product.
    # - The instance type and operating system of the instance must support
    #   the product. For example, you can't detach a volume from a Windows
    #   instance and attach it to a Linux instance.
    #
    # For more information, see [Attach an Amazon EBS volume to an
    # instance](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-attaching-volume.html)
    # in the *Amazon EBS User Guide*.
    query_operation attach_volume, "AttachVolume", ::AWS::EC2::AttachVolumeRequest, ::AWS::EC2::VolumeAttachment, ec2: true

    # Attaches an available virtual private gateway to a VPC. You can attach
    # one virtual private gateway to one VPC at a time.
    #
    # For more information, see [Amazon Web Services Site-to-Site
    # VPN](https://docs.aws.amazon.com/vpn/latest/s2svpn/VPC_VPN.html) in
    # the *Amazon Web Services Site-to-Site VPN User Guide*.
    query_operation attach_vpn_gateway, "AttachVpnGateway", ::AWS::EC2::AttachVpnGatewayRequest, ::AWS::EC2::AttachVpnGatewayResponse, ec2: true

    # Adds an ingress authorization rule to a Client VPN endpoint. Ingress
    # authorization rules act as 			firewall rules that grant access to
    # networks. You must configure ingress authorization rules to 			enable
    # clients to access resources in Amazon Web Services or on-premises
    # networks.
    query_operation authorize_client_vpn_ingress, "AuthorizeClientVpnIngress", ::AWS::EC2::AuthorizeClientVpnIngressRequest, ::AWS::EC2::AuthorizeClientVpnIngressResponse, ec2: true,
      idempotency_token: true

    # Adds the specified outbound (egress) rules to a security group.
    #
    # An outbound rule permits instances to send traffic to the specified
    # IPv4 or IPv6 address ranges, the IP address ranges specified by a
    # prefix list, or the instances that are associated with a source
    # security group. For more information, see [Security group
    # rules](https://docs.aws.amazon.com/vpc/latest/userguide/security-group-rules.html).
    #
    # You must specify exactly one of the following destinations: an IPv4 or
    # IPv6 address range, a prefix list, or a security group. You must
    # specify a protocol for each rule (for example, TCP). If the protocol
    # is TCP or UDP, you must also specify a port or port range. If the
    # protocol is ICMP or ICMPv6, you must also specify the ICMP type and
    # code.
    #
    # Rule changes are propagated to instances associated with the security
    # group as quickly as possible. However, a small delay might occur.
    #
    # For examples of rules that you can add to security groups for specific
    # access scenarios, see [Security group rules for different use
    # cases](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/security-group-rules-reference.html)
    # in the *Amazon EC2 User Guide*.
    #
    # For information about security group quotas, see [Amazon VPC
    # quotas](https://docs.aws.amazon.com/vpc/latest/userguide/amazon-vpc-limits.html)
    # in the *Amazon VPC User Guide*.
    query_operation authorize_security_group_egress, "AuthorizeSecurityGroupEgress", ::AWS::EC2::AuthorizeSecurityGroupEgressRequest, ::AWS::EC2::AuthorizeSecurityGroupEgressResponse, ec2: true

    # Adds the specified inbound (ingress) rules to a security group.
    #
    # An inbound rule permits instances to receive traffic from the
    # specified IPv4 or IPv6 address range, the IP address ranges that are
    # specified by a prefix list, or the instances that are associated with
    # a destination security group. For more information, see [Security
    # group
    # rules](https://docs.aws.amazon.com/vpc/latest/userguide/security-group-rules.html).
    #
    # You must specify exactly one of the following sources: an IPv4 or IPv6
    # address range, a prefix list, or a security group. You must specify a
    # protocol for each rule (for example, TCP). If the protocol is TCP or
    # UDP, you must also specify a port or port range. If the protocol is
    # ICMP or ICMPv6, you must also specify the ICMP/ICMPv6 type and code.
    #
    # Rule changes are propagated to instances associated with the security
    # group as quickly as possible. However, a small delay might occur.
    #
    # For examples of rules that you can add to security groups for specific
    # access scenarios, see [Security group rules for different use
    # cases](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/security-group-rules-reference.html)
    # in the *Amazon EC2 User Guide*.
    #
    # For more information about security group quotas, see [Amazon VPC
    # quotas](https://docs.aws.amazon.com/vpc/latest/userguide/amazon-vpc-limits.html)
    # in the *Amazon VPC User Guide*.
    query_operation authorize_security_group_ingress, "AuthorizeSecurityGroupIngress", ::AWS::EC2::AuthorizeSecurityGroupIngressRequest, ::AWS::EC2::AuthorizeSecurityGroupIngressResponse, ec2: true

    # Modifies multiple routing policy registrations in a single operation.
    # You can create, update, or delete Route Origin Authorizations (ROAs)
    # in batch.
    query_operation batch_modify_ipam_routing_policy_registrations, "BatchModifyIpamRoutingPolicyRegistrations", ::AWS::EC2::BatchModifyIpamRoutingPolicyRegistrationsRequest, ::AWS::EC2::BatchModifyIpamRoutingPolicyRegistrationsResponse, ec2: true,
      idempotency_token: true

    # Bundles an Amazon instance store-backed Windows instance.
    #
    # During bundling, only the root device volume (C:\) is bundled. Data on
    # other instance store volumes is not preserved.
    #
    # **Note:**
    #
    # BundleInstance is no longer supported. To create an AMI, use
    # [CreateImage](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateImage.html)
    # instead. For more information about creating an Amazon EBS-backed AMI,
    # see [Create an Amazon EBS-backed
    # AMI](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/creating-an-ami-ebs.html)
    # in the *Amazon EC2 User Guide*.
    query_operation bundle_instance, "BundleInstance", ::AWS::EC2::BundleInstanceRequest, ::AWS::EC2::BundleInstanceResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Cancels a bundling operation for an instance store-backed Windows
    # instance.
    #
    # **Note:**
    #
    # CancelBundleTask is no longer supported because
    # [BundleInstance](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_BundleInstance.html),
    # the operation it cancels, is no longer supported.
    query_operation cancel_bundle_task, "CancelBundleTask", ::AWS::EC2::CancelBundleTaskRequest, ::AWS::EC2::CancelBundleTaskResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Cancels the specified Capacity Reservation, releases the reserved
    # capacity, and 			changes the Capacity Reservation's state to
    # `cancelled`.
    #
    # You can cancel a Capacity Reservation that is in the following states:
    #
    # - `assessing`
    # - `scheduled` — requires a cancellation quote. Use
    #   `CreateCapacityReservationCancellationQuote` to generate a quote,
    #   then pass the quote ID with `ApplyCancellationCharges` set to
    #   `commitment-wind-down`. The cancellation charge depends on how close
    #   the reservation is to its start date.
    # - `active` and there is no commitment duration or the commitment
    #   duration has elapsed.
    # - `active` during the commitment duration — requires a cancellation
    #   quote. Use `CreateCapacityReservationCancellationQuote` to generate
    #   a quote, then pass the quote ID with `ApplyCancellationCharges` set
    #   to `commitment-wind-down`. The Capacity Reservation transitions to
    #   `cancelling` while charges are applied.
    # - `delayed` — the commitment duration is waived, so no cancellation
    #   charge applies.
    #
    # **Note:**
    #
    # You can't modify or cancel a Capacity Block. For more information, see
    # [Capacity Blocks for
    # ML](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-capacity-blocks.html).
    #
    # Instances running in the reserved capacity continue running until you
    # stop them. 			Stopped instances that target the Capacity Reservation
    # can no longer launch. Modify 			these instances to either target a
    # different Capacity Reservation, launch On-Demand 			Instance capacity,
    # or run in any open Capacity Reservation that has matching attributes
    # 			and sufficient capacity.
    query_operation cancel_capacity_reservation, "CancelCapacityReservation", ::AWS::EC2::CancelCapacityReservationRequest, ::AWS::EC2::CancelCapacityReservationResponse, ec2: true

    # Cancels one or more Capacity Reservation Fleets. When you cancel a
    # Capacity 			Reservation Fleet, the following happens:
    #
    # - The Capacity Reservation Fleet's status changes to `cancelled`.
    # - The individual Capacity Reservations in the Fleet are cancelled.
    #   Instances running in the Capacity Reservations at the time of
    #   cancelling the Fleet continue to run in shared capacity.
    # - The Fleet stops creating new Capacity Reservations.
    query_operation cancel_capacity_reservation_fleets, "CancelCapacityReservationFleets", ::AWS::EC2::CancelCapacityReservationFleetsRequest, ::AWS::EC2::CancelCapacityReservationFleetsResponse, ec2: true

    # Cancels an active conversion task. The task can be the import of an
    # instance or volume. The action removes all artifacts of the
    # conversion, including a partially uploaded volume or instance. If the
    # conversion is complete or is in the process of transferring the final
    # disk image, the command fails and returns an exception.
    query_operation cancel_conversion_task, "CancelConversionTask", ::AWS::EC2::CancelConversionRequest, nil, return_type: Nil, ec2: true

    # Cancels the generation of an account status report.
    #
    # You can only cancel a report while it has the `running` status.
    # Reports with other statuses (`complete`, `cancelled`, or `error`)
    # can't be canceled.
    #
    # For more information, see [Generating the account status report for
    # declarative
    # policies](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative_status-report.html)
    # in the *Amazon Web Services Organizations User Guide*.
    query_operation cancel_declarative_policies_report, "CancelDeclarativePoliciesReport", ::AWS::EC2::CancelDeclarativePoliciesReportRequest, ::AWS::EC2::CancelDeclarativePoliciesReportResponse, ec2: true

    # Cancels an active export task. The request removes all artifacts of
    # the export, including any partially-created Amazon S3 objects. If the
    # export task is complete or is in the process of transferring the final
    # disk image, the command fails and returns an error.
    query_operation cancel_export_task, "CancelExportTask", ::AWS::EC2::CancelExportTaskRequest, nil, return_type: Nil, ec2: true

    # Removes your Amazon Web Services account from the launch permissions
    # for the specified AMI. For more information, see [Cancel having an AMI
    # shared with your Amazon Web Services
    # account](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/cancel-sharing-an-AMI.html)
    # in the *Amazon EC2 User Guide*.
    query_operation cancel_image_launch_permission, "CancelImageLaunchPermission", ::AWS::EC2::CancelImageLaunchPermissionRequest, ::AWS::EC2::CancelImageLaunchPermissionResponse, ec2: true

    # Cancels an in-process import virtual machine or import snapshot task.
    query_operation cancel_import_task, "CancelImportTask", ::AWS::EC2::CancelImportTaskRequest, ::AWS::EC2::CancelImportTaskResponse, ec2: true

    # Cancels the specified Reserved Instance listing in the Reserved
    # Instance Marketplace.
    #
    # For more information, see [Sell in the Reserved Instance
    # Marketplace](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ri-market-general.html)
    # in the *Amazon EC2 User Guide*.
    query_operation cancel_reserved_instances_listing, "CancelReservedInstancesListing", ::AWS::EC2::CancelReservedInstancesListingRequest, ::AWS::EC2::CancelReservedInstancesListingResponse, ec2: true

    # Cancels the specified Spot Fleet requests.
    #
    # After you cancel a Spot Fleet request, the Spot Fleet launches no new
    # instances.
    #
    # You must also specify whether a canceled Spot Fleet request should
    # terminate its instances. If you choose to terminate the instances, the
    # Spot Fleet request enters the `cancelled_terminating` state.
    # Otherwise, the Spot Fleet request enters the `cancelled_running` state
    # and the instances continue to run until they are interrupted or you
    # terminate them manually.
    #
    # **Important:**
    #
    # **Terminating an instance is permanent and irreversible.**
    #
    # After you terminate an instance, you can no longer connect to it, and
    # it can't be recovered. All attached Amazon EBS volumes that are
    # configured to be deleted on termination are also permanently deleted
    # and can't be recovered. All data stored on instance store volumes is
    # permanently lost. For more information, see [How instance termination
    # works](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/how-ec2-instance-termination-works.html).
    #
    # Before you terminate an instance, ensure that you have backed up all
    # data that you need to retain after the termination to persistent
    # storage.
    #
    # **Restrictions**
    #
    # - You can delete up to 100 fleets in a single request. If you exceed
    #   the specified number, no fleets are deleted.
    query_operation cancel_spot_fleet_requests, "CancelSpotFleetRequests", ::AWS::EC2::CancelSpotFleetRequestsRequest, ::AWS::EC2::CancelSpotFleetRequestsResponse, ec2: true

    # Cancels one or more Spot Instance requests.
    #
    # **Important:**
    #
    # Canceling a Spot Instance request does not terminate running Spot
    # Instances associated with the request.
    query_operation cancel_spot_instance_requests, "CancelSpotInstanceRequests", ::AWS::EC2::CancelSpotInstanceRequestsRequest, ::AWS::EC2::CancelSpotInstanceRequestsResponse, ec2: true

    # Determines whether a product code is associated with an instance. This
    # action can only be used by the owner of the product code. It is useful
    # when a product code owner must verify whether another user's instance
    # is eligible for support.
    query_operation confirm_product_instance, "ConfirmProductInstance", ::AWS::EC2::ConfirmProductInstanceRequest, ::AWS::EC2::ConfirmProductInstanceResponse, ec2: true

    # Copies the specified Amazon FPGA Image (AFI) to the current Region.
    query_operation copy_fpga_image, "CopyFpgaImage", ::AWS::EC2::CopyFpgaImageRequest, ::AWS::EC2::CopyFpgaImageResponse, ec2: true

    # Initiates an AMI copy operation. You must specify the source AMI ID
    # and both the source and destination locations. The copy operation must
    # be initiated in the destination Region.
    #
    # **CopyImage supports the following source to destination copies:**
    #
    # - Region to Region
    # - Region to Outpost
    # - Parent Region to Local Zone
    # - Local Zone to parent Region
    # - Between Local Zones with the same parent Region (only supported for
    #   certain Local Zones)
    #
    # **CopyImage does not support the following source to destination
    # copies:**
    #
    # - Local Zone to non-parent Regions
    # - Between Local Zones with different parent Regions
    # - Local Zone to Outpost
    # - Outpost to Local Zone
    # - Outpost to Region
    # - Between Outposts
    # - Within same Outpost
    # - Cross-partition copies (use
    #   [CreateStoreImageTask](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateStoreImageTask.html)
    #   instead)
    #
    # **Destination specification**
    #
    # - Region to Region: The destination Region is the Region in which you
    #   initiate the copy operation.
    # - Region to Outpost: Specify the destination using the
    #   `DestinationOutpostArn` parameter (the ARN of the Outpost)
    # - Region to Local Zone, and Local Zone to Local Zone copies: Specify
    #   the destination using the `DestinationAvailabilityZone` parameter
    #   (the name of the destination Local Zone) or
    #   `DestinationAvailabilityZoneId` parameter (the ID of the destination
    #   Local Zone).
    #
    # **Snapshot encryption**
    #
    # - Region to Outpost: Backing snapshots copied to an Outpost are
    #   encrypted by default using the default encryption key for the Region
    #   or the key that you specify. Outposts do not support unencrypted
    #   snapshots.
    # - Region to Local Zone, and Local Zone to Local Zone: Not all Local
    #   Zones require encrypted snapshots. In Local Zones that require
    #   encrypted snapshots, backing snapshots are automatically encrypted
    #   during copy. In Local Zones where encryption is not required,
    #   snapshots retain their original encryption state (encrypted or
    #   unencrypted) by default.
    #
    # For more information, including the required permissions for copying
    # an AMI, see [Copy an Amazon EC2
    # AMI](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/CopyingAMIs.html)
    # in the *Amazon EC2 User Guide*.
    query_operation copy_image, "CopyImage", ::AWS::EC2::CopyImageRequest, ::AWS::EC2::CopyImageResponse, ec2: true,
      idempotency_token: true

    # Creates an exact copy of an Amazon EBS snapshot.
    #
    # The location of the source snapshot determines whether you can copy it
    # or not, and the allowed destinations for the snapshot copy.
    #
    # - If the source snapshot is in a Region, you can copy it within that
    #   Region, to another Region, to an Outpost associated with that
    #   Region, or to a Local Zone in that Region.
    # - If the source snapshot is in a Local Zone, you can copy it within
    #   that Local Zone, to another Local Zone in the same zone group, or to
    #   the parent Region of the Local Zone.
    # - If the source snapshot is on an Outpost, you can't copy it.
    #
    # When copying snapshots to a Region, the encryption outcome for the
    # snapshot copy depends on the Amazon EBS encryption by default setting
    # for the destination Region, the encryption status of the source
    # snapshot, and the encryption parameters you specify in the request.
    # For more information, see [Encryption and snapshot
    # copying](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-copy-snapshot.html#creating-encrypted-snapshots).
    #
    # Snapshots copied to an Outpost must be encrypted. Unencrypted
    # snapshots are not supported on Outposts. For more information, [Amazon
    # EBS local snapshots on
    # Outposts](https://docs.aws.amazon.com/ebs/latest/userguide/snapshots-outposts.html#considerations).
    #
    # **Note:**
    #
    # Snapshots copies have an arbitrary source volume ID. Do not use this
    # volume ID for any purpose.
    #
    # For more information, see [Copy an Amazon EBS
    # snapshot](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-copy-snapshot.html)
    # in the *Amazon EBS User Guide*.
    query_operation copy_snapshot, "CopySnapshot", ::AWS::EC2::CopySnapshotRequest, ::AWS::EC2::CopySnapshotResponse, ec2: true

    # Creates a crash-consistent, point-in-time copy of an existing Amazon
    # EBS volume within the same Availability Zone. The volume copy can be
    # attached to an Amazon EC2 instance once it reaches the `available`
    # state. For more information, see [Copy an Amazon EBS
    # volume](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-copying-volume.html).
    query_operation copy_volumes, "CopyVolumes", ::AWS::EC2::CopyVolumesRequest, ::AWS::EC2::CopyVolumesResponse, ec2: true,
      idempotency_token: true

    # Creates an application status check for monitoring the health of
    # applications running on your instances. You can configure the
    # protocol, port, path, and thresholds for the health check. The
    # following rules apply:
    #
    # - You can create a maximum of 50 application status checks for each
    #   account.
    # - You must associate the check with instances or tags using
    #   `AssociateApplicationStatusCheck` before health checks start.
    # - You must set the `Timeout` value to less than the `Interval` value.
    # - You must start the `Path` with a forward slash (`/`). Default: `/`.
    # - You can specify `Aggregation` as `included` or `excluded`. If you do
    #   not specify a value, it defaults to `included`, which means the
    #   check contributes to the instance-level application status.
    # - You can use the following default values: `Interval` is 60 seconds,
    #   `Timeout` is 6 seconds, `FailureThreshold` is 2, `SuccessThreshold`
    #   is 2, `StatusCodeMatcher` is `200`,
    #   `InitializationGracePeriodSeconds` is 300 seconds.
    # - You can tag the application status check during creation. For more
    #   information, see [Tag your Amazon EC2
    #   resources](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_Tags.html).
    query_operation create_application_status_check, "CreateApplicationStatusCheck", ::AWS::EC2::CreateApplicationStatusCheckRequest, ::AWS::EC2::CreateApplicationStatusCheckResponse, ec2: true,
      idempotency_token: true

    # Creates a new data export configuration for EC2 Capacity Manager. This
    # allows you to automatically export capacity usage data to an S3 bucket
    # on a scheduled basis. The exported data includes metrics for
    # On-Demand, Spot, and Capacity Reservations usage across your
    # organization.
    query_operation create_capacity_manager_data_export, "CreateCapacityManagerDataExport", ::AWS::EC2::CreateCapacityManagerDataExportRequest, ::AWS::EC2::CreateCapacityManagerDataExportResponse, ec2: true,
      idempotency_token: true

    # Creates a new Capacity Reservation with the specified attributes.
    # Capacity 			Reservations enable you to reserve capacity for your
    # Amazon EC2 instances in a specific 			Availability Zone for any
    # duration.
    #
    # You can create a Capacity Reservation at any time, and you can choose
    # when it starts. 			You can create a Capacity Reservation for immediate
    # use or you can request a Capacity 			Reservation for a future date.
    #
    # For more information, see [Reserve compute 				capacity with On-Demand
    # Capacity
    # Reservations](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-capacity-reservations.html)
    # in the 				*Amazon EC2 User Guide*.
    #
    # Your request to create a Capacity Reservation could fail if:
    #
    # - Amazon EC2 does not have sufficient capacity. In this case, try
    #   again at a later time, try in a different Availability Zone, or
    #   request a smaller Capacity Reservation. If your workload is flexible
    #   across instance types and sizes, try with different instance
    #   attributes.
    # - The requested quantity exceeds your On-Demand Instance quota. In
    #   this case, increase your On-Demand Instance quota for the requested
    #   instance type and try again. For more information, see [Amazon EC2
    #   Service
    #   Quotas](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-resource-limits.html)
    #   in the *Amazon EC2 User Guide*.
    query_operation create_capacity_reservation, "CreateCapacityReservation", ::AWS::EC2::CreateCapacityReservationRequest, ::AWS::EC2::CreateCapacityReservationResponse, ec2: true

    # Create a new Capacity Reservation by splitting the capacity of the
    # source Capacity 			Reservation. The new Capacity Reservation will have
    # the same attributes as the source 			Capacity Reservation except for
    # tags. The source Capacity Reservation must be 				`active` and owned
    # by your Amazon Web Services account.
    query_operation create_capacity_reservation_by_splitting, "CreateCapacityReservationBySplitting", ::AWS::EC2::CreateCapacityReservationBySplittingRequest, ::AWS::EC2::CreateCapacityReservationBySplittingResponse, ec2: true,
      idempotency_token: true

    # Generates a cancellation quote for a future-dated Capacity Reservation
    # that is 			within its commitment duration. The quote includes the
    # cancellation terms and a quote ID 			that you can pass to the
    # `CancelCapacityReservation` action. Cancellation 			quotes are valid
    # for 24 hours.
    query_operation create_capacity_reservation_cancellation_quote, "CreateCapacityReservationCancellationQuote", ::AWS::EC2::CreateCapacityReservationCancellationQuoteRequest, ::AWS::EC2::CreateCapacityReservationCancellationQuoteResponse, ec2: true,
      idempotency_token: true

    # Generates a quote for changing the start date of a future-dated
    # Capacity Reservation 			that has not yet been delivered. The quote
    # includes the new start date, the resulting 			commitment end date, and
    # a quote ID. Pass the quote ID to 			`ModifyCapacityReservation` to
    # apply the change.
    #
    # The cumulative pushout across all changes is limited to 30 days from
    # the Capacity 			Reservation's original start date. Quotes are valid
    # for 24 hours, and always expire at 			least one hour before the start
    # date.
    query_operation create_capacity_reservation_date_change_quote, "CreateCapacityReservationDateChangeQuote", ::AWS::EC2::CreateCapacityReservationDateChangeQuoteRequest, ::AWS::EC2::CreateCapacityReservationDateChangeQuoteResponse, ec2: true,
      idempotency_token: true

    # Creates a Capacity Reservation Fleet. For more information, see
    # [Create a 				Capacity Reservation
    # Fleet](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/work-with-cr-fleets.html#create-crfleet)
    # in the 			*Amazon EC2 User Guide*.
    query_operation create_capacity_reservation_fleet, "CreateCapacityReservationFleet", ::AWS::EC2::CreateCapacityReservationFleetRequest, ::AWS::EC2::CreateCapacityReservationFleetResponse, ec2: true,
      idempotency_token: true

    # Creates a carrier gateway. For more information about carrier
    # gateways, see [Carrier
    # gateways](https://docs.aws.amazon.com/wavelength/latest/developerguide/how-wavelengths-work.html#wavelength-carrier-gateway)
    # in the *Amazon Web Services Wavelength Developer Guide*.
    query_operation create_carrier_gateway, "CreateCarrierGateway", ::AWS::EC2::CreateCarrierGatewayRequest, ::AWS::EC2::CreateCarrierGatewayResponse, ec2: true,
      idempotency_token: true

    # Creates a Client VPN endpoint. A Client VPN endpoint is the resource
    # you create and configure to 			enable and manage client VPN sessions.
    # It is the destination endpoint at which all client VPN sessions 			are
    # terminated.
    query_operation create_client_vpn_endpoint, "CreateClientVpnEndpoint", ::AWS::EC2::CreateClientVpnEndpointRequest, ::AWS::EC2::CreateClientVpnEndpointResponse, ec2: true,
      idempotency_token: true

    # Adds a route to a network to a Client VPN endpoint. Each Client VPN
    # endpoint has a route table that describes the 			available destination
    # network routes. Each route in the route table specifies the path for
    # traﬃc to speciﬁc resources or networks.
    query_operation create_client_vpn_route, "CreateClientVpnRoute", ::AWS::EC2::CreateClientVpnRouteRequest, ::AWS::EC2::CreateClientVpnRouteResponse, ec2: true,
      idempotency_token: true

    # Creates a range of customer-owned IP addresses.
    query_operation create_coip_cidr, "CreateCoipCidr", ::AWS::EC2::CreateCoipCidrRequest, ::AWS::EC2::CreateCoipCidrResponse, ec2: true

    # Creates a pool of customer-owned IP (CoIP) addresses.
    query_operation create_coip_pool, "CreateCoipPool", ::AWS::EC2::CreateCoipPoolRequest, ::AWS::EC2::CreateCoipPoolResponse, ec2: true

    # Provides information to Amazon Web Services about your customer
    # gateway device. The customer gateway device is the appliance at your
    # end of the VPN connection. You must provide the IP address of the
    # customer gateway device’s external interface. The IP address must be
    # static and can be behind a device performing network address
    # translation (NAT).
    #
    # For devices that use Border Gateway Protocol (BGP), you can also
    # provide the device's BGP Autonomous System Number (ASN). You can use
    # an existing ASN assigned to your network. If you don't have an ASN
    # already, you can use a private ASN. For more information, see
    # [Customer gateway options for your Site-to-Site VPN
    # connection](https://docs.aws.amazon.com/vpn/latest/s2svpn/cgw-options.html)
    # in the *Amazon Web Services Site-to-Site VPN User Guide*.
    #
    # To create more than one customer gateway with the same VPN type, IP
    # address, and BGP ASN, specify a unique device name for each customer
    # gateway. An identical request returns information about the existing
    # customer gateway; it doesn't create a new customer gateway.
    query_operation create_customer_gateway, "CreateCustomerGateway", ::AWS::EC2::CreateCustomerGatewayRequest, ::AWS::EC2::CreateCustomerGatewayResponse, ec2: true

    # Creates a default subnet with a size `/20` IPv4 CIDR block in the
    # specified Availability Zone in your default VPC. You can have only one
    # default subnet per Availability Zone. For more information, see
    # [Create a default
    # subnet](https://docs.aws.amazon.com/vpc/latest/userguide/work-with-default-vpc.html#create-default-subnet)
    # in the *Amazon VPC User Guide*.
    query_operation create_default_subnet, "CreateDefaultSubnet", ::AWS::EC2::CreateDefaultSubnetRequest, ::AWS::EC2::CreateDefaultSubnetResponse, ec2: true

    # Creates a default VPC with a size `/16` IPv4 CIDR block and a default
    # subnet 			in each Availability Zone. For more information about the
    # components of a default VPC, 			see [Default
    # VPCs](https://docs.aws.amazon.com/vpc/latest/userguide/default-vpc.html)
    # 		 in the *Amazon VPC User Guide*. You cannot specify the components
    # of the 		 default VPC yourself.
    #
    # If you deleted your previous default VPC, you can create a default
    # VPC. You cannot have 			more than one default VPC per Region.
    query_operation create_default_vpc, "CreateDefaultVpc", ::AWS::EC2::CreateDefaultVpcRequest, ::AWS::EC2::CreateDefaultVpcResponse, ec2: true

    # Delegates ownership of the Amazon EBS root volume for an Apple silicon
    # Mac instance to an administrative user.
    query_operation create_delegate_mac_volume_ownership_task, "CreateDelegateMacVolumeOwnershipTask", ::AWS::EC2::CreateDelegateMacVolumeOwnershipTaskRequest, ::AWS::EC2::CreateDelegateMacVolumeOwnershipTaskResponse, ec2: true,
      idempotency_token: true

    # Creates a custom set of DHCP options. After you create a DHCP option
    # set, you associate 	 it with a VPC. After you associate a DHCP option
    # set with a VPC, all existing and newly 	 launched instances in the VPC
    # use this set of DHCP options.
    #
    # The following are the individual DHCP options you can specify. For
    # more information, see [DHCP option
    # sets](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_DHCP_Options.html)
    # in the *Amazon VPC User Guide*.
    #
    # - `domain-name` - If you're using AmazonProvidedDNS in `us-east-1`,
    #   specify `ec2.internal`. If you're using AmazonProvidedDNS in any
    #   other Region, specify `region.compute.internal`. Otherwise, specify
    #   a custom domain name. This value is used to complete unqualified DNS
    #   hostnames. Some Linux operating systems accept multiple domain names
    #   separated by spaces. However, Windows and other Linux operating
    #   systems treat the value as a single domain, which results in
    #   unexpected behavior. If your DHCP option set is associated with a
    #   VPC that has instances running operating systems that treat the
    #   value as a single domain, specify only one domain name.
    # - `domain-name-servers` - The IP addresses of up to four DNS servers,
    #   or AmazonProvidedDNS. To specify multiple domain name servers in a
    #   single parameter, separate the IP addresses using commas. To have
    #   your instances receive custom DNS hostnames as specified in
    #   `domain-name`, you must specify a custom DNS server.
    # - `ntp-servers` - The IP addresses of up to eight Network Time
    #   Protocol (NTP) servers (four IPv4 addresses and four IPv6
    #   addresses).
    # - `netbios-name-servers` - The IP addresses of up to four NetBIOS name
    #   servers.
    # - `netbios-node-type` - The NetBIOS node type (1, 2, 4, or 8). We
    #   recommend that you specify 2. Broadcast and multicast are not
    #   supported. For more information about NetBIOS node types, see [RFC
    #   2132](https://www.ietf.org/rfc/rfc2132.txt).
    # - `ipv6-address-preferred-lease-time` - A value (in seconds, minutes,
    #   hours, or years) for how frequently a running instance with an IPv6
    #   assigned to it goes through DHCPv6 lease renewal. Acceptable values
    #   are between 140 and 2147483647 seconds (approximately 68 years). If
    #   no value is entered, the default lease time is 140 seconds. If you
    #   use long-term addressing for EC2 instances, you can increase the
    #   lease time and avoid frequent lease renewal requests. Lease renewal
    #   typically occurs when half of the lease time has elapsed.
    query_operation create_dhcp_options, "CreateDhcpOptions", ::AWS::EC2::CreateDhcpOptionsRequest, ::AWS::EC2::CreateDhcpOptionsResponse, ec2: true

    # [IPv6 only] Creates an egress-only internet gateway for your VPC. An
    # egress-only 			internet gateway is used to enable outbound
    # communication over IPv6 from instances in 			your VPC to the internet,
    # and prevents hosts outside of your VPC from initiating an IPv6
    # 			connection with your instance.
    query_operation create_egress_only_internet_gateway, "CreateEgressOnlyInternetGateway", ::AWS::EC2::CreateEgressOnlyInternetGatewayRequest, ::AWS::EC2::CreateEgressOnlyInternetGatewayResponse, ec2: true

    # Creates an EC2 Fleet that contains the configuration information for
    # On-Demand Instances and Spot Instances. Instances are launched
    # immediately if there is available capacity.
    #
    # A single EC2 Fleet can include multiple launch specifications that
    # vary by instance type, AMI, Availability Zone, or subnet.
    #
    # For more information, see [EC2
    # Fleet](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-fleet.html)
    # in the *Amazon EC2 User Guide*.
    query_operation create_fleet, "CreateFleet", ::AWS::EC2::CreateFleetRequest, ::AWS::EC2::CreateFleetResponse, ec2: true,
      idempotency_token: true

    # Creates one or more flow logs to capture information about IP traffic
    # for a specific network interface, subnet, or VPC.
    #
    # Flow log data for a monitored network interface is recorded as flow
    # log records, which are log events consisting of fields that describe
    # the traffic flow. For more information, see [Flow log
    # records](https://docs.aws.amazon.com/vpc/latest/userguide/flow-log-records.html)
    # in the *Amazon VPC User Guide*.
    #
    # When publishing to CloudWatch Logs, flow log records are published to
    # a log group, and each network interface has a unique log stream in the
    # log group. When publishing to Amazon S3, flow log records for all of
    # the monitored network interfaces are published to a single log file
    # object that is stored in the specified bucket.
    #
    # For more information, see [VPC Flow
    # Logs](https://docs.aws.amazon.com/vpc/latest/userguide/flow-logs.html)
    # in the *Amazon VPC User Guide*.
    query_operation create_flow_logs, "CreateFlowLogs", ::AWS::EC2::CreateFlowLogsRequest, ::AWS::EC2::CreateFlowLogsResponse, ec2: true

    # Creates an Amazon FPGA Image (AFI) from the specified design
    # checkpoint (DCP).
    #
    # The create operation is asynchronous. To verify that the AFI was
    # successfully created and is ready for use, check the output logs.
    #
    # An AFI contains the FPGA bitstream that is ready to download to an
    # FPGA. You can securely deploy an AFI on multiple FPGA-accelerated
    # instances. For more information, see the [Amazon Web Services FPGA
    # Hardware Development Kit](https://github.com/aws/aws-fpga/).
    query_operation create_fpga_image, "CreateFpgaImage", ::AWS::EC2::CreateFpgaImageRequest, ::AWS::EC2::CreateFpgaImageResponse, ec2: true

    # Creates an Amazon EBS-backed AMI from an Amazon EBS-backed instance
    # that is either running or stopped.
    #
    # If you customized your instance with instance store volumes or Amazon
    # EBS volumes in addition to the root device volume, the new AMI
    # contains block device mapping information for those volumes. When you
    # launch an instance from this new AMI, the instance automatically
    # launches with those additional volumes.
    #
    # The location of the source instance determines where you can create
    # the snapshots of the AMI:
    #
    # - If the source instance is in a Region, you must create the snapshots
    #   in the same Region as the instance.
    # - If the source instance is in a Local Zone, you can create the
    #   snapshots in the same Local Zone or in its parent Region.
    # - If the source instance is on an Outpost that supports local
    #   snapshots, you can create the snapshots on the same Outpost or in
    #   the parent Region of that Outpost. In this case, you must use the
    #   `SnapshotLocation` parameter to specify where to create the
    #   snapshots.
    #
    # For more information, see [Create an Amazon EBS-backed
    # AMI](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/creating-an-ami-ebs.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    query_operation create_image, "CreateImage", ::AWS::EC2::CreateImageRequest, ::AWS::EC2::CreateImageResponse, ec2: true

    # Creates a report that shows how your image is used across other Amazon
    # Web Services accounts. The report provides visibility into which
    # accounts are using the specified image, and how many resources (EC2
    # instances, EC2 launch templates, Image Builder image recipes, or Image
    # Builder container recipes) are referencing it.
    #
    # For more information, see [View your AMI
    # usage](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/your-ec2-ami-usage.html)
    # in the *Amazon EC2 User Guide*.
    query_operation create_image_usage_report, "CreateImageUsageReport", ::AWS::EC2::CreateImageUsageReportRequest, ::AWS::EC2::CreateImageUsageReportResponse, ec2: true,
      idempotency_token: true

    # Creates an EC2 Instance Connect Endpoint.
    #
    # An EC2 Instance Connect Endpoint allows you to connect to an instance,
    # without requiring the instance to have a public IPv4 or public IPv6
    # address. For more information, see [Connect to your instances using
    # EC2 Instance Connect
    # Endpoint](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Connect-using-EC2-Instance-Connect-Endpoint.html)
    # in the *Amazon EC2 User Guide*.
    query_operation create_instance_connect_endpoint, "CreateInstanceConnectEndpoint", ::AWS::EC2::CreateInstanceConnectEndpointRequest, ::AWS::EC2::CreateInstanceConnectEndpointResponse, ec2: true,
      idempotency_token: true

    # Creates an event window in which scheduled events for the associated
    # Amazon EC2 instances can run.
    #
    # You can define either a set of time ranges or a cron expression when
    # creating the event window, but not both. All event window times are in
    # UTC.
    #
    # You can create up to 200 event windows per Amazon Web Services Region.
    #
    # When you create the event window, targets (instance IDs, Dedicated
    # Host IDs, or tags) are not yet associated with it. To ensure that the
    # event window can be used, you must associate one or more targets with
    # it by using the AssociateInstanceEventWindow API.
    #
    # **Important:**
    #
    # Event windows are applicable only for scheduled events that stop,
    # reboot, or terminate instances.
    #
    # Event windows are *not* applicable for:
    #
    # - Expedited scheduled events and network maintenance events.
    # - Unscheduled maintenance such as AutoRecovery and unplanned reboots.
    #
    # For more information, see [Define event windows for scheduled
    # events](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/event-windows.html)
    # in the *Amazon EC2 User Guide*.
    query_operation create_instance_event_window, "CreateInstanceEventWindow", ::AWS::EC2::CreateInstanceEventWindowRequest, ::AWS::EC2::CreateInstanceEventWindowResponse, ec2: true

    # Exports a running or stopped instance to an Amazon S3 bucket.
    #
    # For information about the prerequisites for your Amazon S3 bucket,
    # supported operating systems, image formats, and known limitations for
    # the types of instances you can export, see [Exporting an instance as a
    # VM Using VM
    # Import/Export](https://docs.aws.amazon.com/vm-import/latest/userguide/vmexport.html)
    # in the *VM Import/Export User Guide*.
    query_operation create_instance_export_task, "CreateInstanceExportTask", ::AWS::EC2::CreateInstanceExportTaskRequest, ::AWS::EC2::CreateInstanceExportTaskResponse, ec2: true

    # Creates an internet gateway for use with a VPC. After creating the
    # internet gateway, 			you attach it to a VPC using
    # AttachInternetGateway.
    #
    # For more information, see [Internet
    # gateways](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Internet_Gateway.html)
    # in the *Amazon VPC User Guide*.
    query_operation create_internet_gateway, "CreateInternetGateway", ::AWS::EC2::CreateInternetGatewayRequest, ::AWS::EC2::CreateInternetGatewayResponse, ec2: true

    # Creates an interruptible Capacity Reservation by specifying the number
    # of unused instances you want to allocate from your source reservation.
    # This helps you make unused capacity available for other workloads
    # within your account while maintaining control to reclaim it.
    query_operation create_interruptible_capacity_reservation_allocation, "CreateInterruptibleCapacityReservationAllocation", ::AWS::EC2::CreateInterruptibleCapacityReservationAllocationRequest, ::AWS::EC2::CreateInterruptibleCapacityReservationAllocationResponse, ec2: true,
      idempotency_token: true

    # Create an IPAM. Amazon VPC IP Address Manager (IPAM) is a VPC feature
    # that you can use to automate your IP address management workflows
    # including assigning, tracking, troubleshooting, and auditing IP
    # addresses across Amazon Web Services Regions and accounts throughout
    # your Amazon Web Services Organization.
    #
    # For more information, see [Create an
    # IPAM](https://docs.aws.amazon.com/vpc/latest/ipam/create-ipam.html) in
    # the *Amazon VPC IPAM User Guide*.
    query_operation create_ipam, "CreateIpam", ::AWS::EC2::CreateIpamRequest, ::AWS::EC2::CreateIpamResponse, ec2: true,
      idempotency_token: true

    # Create a verification token.
    #
    # A verification token is an Amazon Web Services-generated random value
    # that you can use to prove ownership of an external resource. For
    # example, you can use a verification token to validate that you control
    # a public IP address range when you bring an IP address range to Amazon
    # Web Services (BYOIP).
    query_operation create_ipam_external_resource_verification_token, "CreateIpamExternalResourceVerificationToken", ::AWS::EC2::CreateIpamExternalResourceVerificationTokenRequest, ::AWS::EC2::CreateIpamExternalResourceVerificationTokenResponse, ec2: true,
      idempotency_token: true

    # Creates an association between an IPAM and a Regional Internet
    # Registry (RIR) for Resource Public Key Infrastructure (RPKI)
    # management. You can use this association to create Route Origin
    # Authorizations (ROAs) for IP address prefixes registered with the
    # internet registry. Your IPAM must be in the Advanced tier to use this
    # feature.
    query_operation create_ipam_internet_registry_association, "CreateIpamInternetRegistryAssociation", ::AWS::EC2::CreateIpamInternetRegistryAssociationRequest, ::AWS::EC2::CreateIpamInternetRegistryAssociationResponse, ec2: true,
      idempotency_token: true

    # Creates an IPAM policy.
    #
    # An IPAM policy is a set of rules that define how public IPv4 addresses
    # from IPAM pools are allocated to Amazon Web Services resources. Each
    # rule maps an Amazon Web Services service to IPAM pools that the
    # service will use to get IP addresses. A single policy can have
    # multiple rules and be applied to multiple Amazon Web Services Regions.
    # If the IPAM pool run out of addresses then the services fallback to
    # Amazon-provided IP addresses. A policy can be applied to an individual
    # Amazon Web Services account or an entity within Amazon Web Services
    # Organizations.
    #
    # For more information, see [Define public IPv4 allocation strategy with
    # IPAM
    # policies](https://docs.aws.amazon.com/vpc/latest/ipam/define-public-ipv4-allocation-strategy-with-ipam-policies.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation create_ipam_policy, "CreateIpamPolicy", ::AWS::EC2::CreateIpamPolicyRequest, ::AWS::EC2::CreateIpamPolicyResponse, ec2: true,
      idempotency_token: true

    # Create an IP address pool for Amazon VPC IP Address Manager (IPAM). In
    # IPAM, a pool is a collection of contiguous IP addresses CIDRs. Pools
    # enable you to organize your IP addresses according to your routing and
    # security needs. For example, if you have separate routing and security
    # needs for development and production applications, you can create a
    # pool for each.
    #
    # For more information, see [Create a top-level
    # pool](https://docs.aws.amazon.com/vpc/latest/ipam/create-top-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation create_ipam_pool, "CreateIpamPool", ::AWS::EC2::CreateIpamPoolRequest, ::AWS::EC2::CreateIpamPoolResponse, ec2: true,
      idempotency_token: true

    # Creates an IPAM prefix list resolver.
    #
    # An IPAM prefix list resolver is a component that manages the
    # synchronization between IPAM's CIDR selection rules and
    # customer-managed prefix lists. It automates connectivity
    # configurations by selecting CIDRs from IPAM's database based on your
    # business logic and synchronizing them with prefix lists used in
    # resources such as VPC route tables and security groups.
    #
    # For more information about IPAM prefix list resolver, see [Automate
    # prefix list updates with
    # IPAM](https://docs.aws.amazon.com/vpc/latest/ipam/automate-prefix-list-updates.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation create_ipam_prefix_list_resolver, "CreateIpamPrefixListResolver", ::AWS::EC2::CreateIpamPrefixListResolverRequest, ::AWS::EC2::CreateIpamPrefixListResolverResponse, ec2: true,
      idempotency_token: true

    # Creates an IPAM prefix list resolver target.
    #
    # An IPAM prefix list resolver target is an association between a
    # specific customer-managed prefix list and an IPAM prefix list
    # resolver. The target enables the resolver to synchronize CIDRs
    # selected by its rules into the specified prefix list, which can then
    # be referenced in Amazon Web Services resources.
    #
    # For more information about IPAM prefix list resolver, see [Automate
    # prefix list updates with
    # IPAM](https://docs.aws.amazon.com/vpc/latest/ipam/automate-prefix-list-updates.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation create_ipam_prefix_list_resolver_target, "CreateIpamPrefixListResolverTarget", ::AWS::EC2::CreateIpamPrefixListResolverTargetRequest, ::AWS::EC2::CreateIpamPrefixListResolverTargetResponse, ec2: true,
      idempotency_token: true

    # Creates an IPAM resource discovery. A resource discovery is an IPAM
    # component that enables IPAM to manage and monitor resources that
    # belong to the owning account.
    query_operation create_ipam_resource_discovery, "CreateIpamResourceDiscovery", ::AWS::EC2::CreateIpamResourceDiscoveryRequest, ::AWS::EC2::CreateIpamResourceDiscoveryResponse, ec2: true,
      idempotency_token: true

    # Creates a routing policy registration and publishes Route Origin
    # Authorizations (ROAs) to the RPKI for the specified CIDR prefix and
    # ASNs.
    query_operation create_ipam_routing_policy_registration, "CreateIpamRoutingPolicyRegistration", ::AWS::EC2::CreateIpamRoutingPolicyRegistrationRequest, ::AWS::EC2::CreateIpamRoutingPolicyRegistrationResponse, ec2: true,
      idempotency_token: true

    # Create an IPAM scope. In IPAM, a scope is the highest-level container
    # within IPAM. An IPAM contains two default scopes. Each scope
    # represents the IP space for a single network. The private scope is
    # intended for all private IP address space. The public scope is
    # intended for all public IP address space. Scopes enable you to reuse
    # IP addresses across multiple unconnected networks without causing IP
    # address overlap or conflict.
    #
    # For more information, see [Add a
    # scope](https://docs.aws.amazon.com/vpc/latest/ipam/add-scope-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation create_ipam_scope, "CreateIpamScope", ::AWS::EC2::CreateIpamScopeRequest, ::AWS::EC2::CreateIpamScopeResponse, ec2: true,
      idempotency_token: true

    # Creates an ED25519 or 2048-bit RSA key pair with the specified name
    # and in the specified format. Amazon EC2 stores the public key and
    # displays the private key for you to save to a file. The private key is
    # returned as an unencrypted PEM encoded PKCS#1 private key or an
    # unencrypted PPK formatted private key for use with PuTTY. If a key
    # with the specified name already exists, Amazon EC2 returns an error.
    #
    # The key pair returned to you is available only in the Amazon Web
    # Services Region in which you create it. If you prefer, you can create
    # your own key pair using a third-party tool and upload it to any Region
    # using ImportKeyPair.
    #
    # You can have up to 5,000 key pairs per Amazon Web Services Region.
    #
    # For more information, see [Amazon EC2 key
    # pairs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-key-pairs.html)
    # in the *Amazon EC2 User Guide*.
    query_operation create_key_pair, "CreateKeyPair", ::AWS::EC2::CreateKeyPairRequest, ::AWS::EC2::KeyPair, ec2: true,
      traits: {response_contains_sensitive: true}

    # Creates a launch template.
    #
    # A launch template contains the parameters to launch an instance. When
    # you launch an instance using RunInstances, you can specify a launch
    # template instead of providing the launch parameters in the request.
    # For more information, see [Store instance launch parameters in Amazon
    # EC2 launch
    # templates](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-launch-templates.html)
    # in the *Amazon EC2 User Guide*.
    #
    # To clone an existing launch template as the basis for a new launch
    # template, use the Amazon EC2 console. The API, SDKs, and CLI do not
    # support cloning a template. For more information, see [Create a launch
    # template from an existing launch
    # template](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/create-launch-template.html#create-launch-template-from-existing-launch-template)
    # in the *Amazon EC2 User Guide*.
    query_operation create_launch_template, "CreateLaunchTemplate", ::AWS::EC2::CreateLaunchTemplateRequest, ::AWS::EC2::CreateLaunchTemplateResponse, ec2: true,
      idempotency_token: true

    # Creates a new version of a launch template. You must specify an
    # existing launch template, either by name or ID. You can determine
    # whether the new version inherits parameters from a source version, and
    # add or overwrite parameters as needed.
    #
    # Launch template versions are numbered in the order in which they are
    # created. You can't specify, change, or replace the numbering of launch
    # template versions.
    #
    # Launch templates are immutable; after you create a launch template,
    # you can't modify it. Instead, you can create a new version of the
    # launch template that includes the changes that you require.
    #
    # For more information, see [Modify a launch template (manage launch
    # template
    # versions)](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/manage-launch-template-versions.html)
    # in the *Amazon EC2 User Guide*.
    query_operation create_launch_template_version, "CreateLaunchTemplateVersion", ::AWS::EC2::CreateLaunchTemplateVersionRequest, ::AWS::EC2::CreateLaunchTemplateVersionResponse, ec2: true,
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a static route for the specified local gateway route table.
    # You must specify one of the following targets:
    #
    # - `LocalGatewayVirtualInterfaceGroupId`
    # - `NetworkInterfaceId`
    query_operation create_local_gateway_route, "CreateLocalGatewayRoute", ::AWS::EC2::CreateLocalGatewayRouteRequest, ::AWS::EC2::CreateLocalGatewayRouteResponse, ec2: true

    # Creates a local gateway route table.
    query_operation create_local_gateway_route_table, "CreateLocalGatewayRouteTable", ::AWS::EC2::CreateLocalGatewayRouteTableRequest, ::AWS::EC2::CreateLocalGatewayRouteTableResponse, ec2: true

    # Creates a local gateway route table virtual interface group
    # association.
    query_operation create_local_gateway_route_table_virtual_interface_group_association, "CreateLocalGatewayRouteTableVirtualInterfaceGroupAssociation", ::AWS::EC2::CreateLocalGatewayRouteTableVirtualInterfaceGroupAssociationRequest, ::AWS::EC2::CreateLocalGatewayRouteTableVirtualInterfaceGroupAssociationResponse, ec2: true

    # Associates the specified VPC with the specified local gateway route
    # table.
    query_operation create_local_gateway_route_table_vpc_association, "CreateLocalGatewayRouteTableVpcAssociation", ::AWS::EC2::CreateLocalGatewayRouteTableVpcAssociationRequest, ::AWS::EC2::CreateLocalGatewayRouteTableVpcAssociationResponse, ec2: true

    # Create a virtual interface for a local gateway.
    query_operation create_local_gateway_virtual_interface, "CreateLocalGatewayVirtualInterface", ::AWS::EC2::CreateLocalGatewayVirtualInterfaceRequest, ::AWS::EC2::CreateLocalGatewayVirtualInterfaceResponse, ec2: true

    # Create a local gateway virtual interface group.
    query_operation create_local_gateway_virtual_interface_group, "CreateLocalGatewayVirtualInterfaceGroup", ::AWS::EC2::CreateLocalGatewayVirtualInterfaceGroupRequest, ::AWS::EC2::CreateLocalGatewayVirtualInterfaceGroupResponse, ec2: true

    # Creates a System Integrity Protection (SIP) modification task to
    # configure the SIP settings for an x86 Mac instance or Apple silicon
    # Mac instance. For more information, see [Configure SIP for Amazon EC2
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/mac-sip-settings.html#mac-sip-configure)
    # in the *Amazon EC2 User Guide*.
    #
    # When you configure the SIP settings for your instance, you can either
    # enable or disable all SIP settings, or you can specify a custom SIP
    # configuration that selectively enables or disables specific SIP
    # settings.
    #
    # **Note:**
    #
    # If you implement a custom configuration, [connect to the instance and
    # verify the
    # settings](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/mac-sip-settings.html#mac-sip-check-settings)
    # to ensure that your requirements are properly implemented and
    # functioning as intended.
    #
    # SIP configurations might change with macOS updates. We recommend that
    # you review custom SIP settings after any macOS version upgrade to
    # ensure continued compatibility and proper functionality of your
    # security configurations.
    #
    # To enable or disable all SIP settings, use the
    # **MacSystemIntegrityProtectionStatus** parameter only. For example, to
    # enable all SIP settings, specify the following:
    #
    # - `MacSystemIntegrityProtectionStatus=enabled`
    #
    # To specify a custom configuration that selectively enables or disables
    # specific SIP settings, use the **MacSystemIntegrityProtectionStatus**
    # parameter to enable or disable all SIP settings, and then use the
    # **MacSystemIntegrityProtectionConfiguration** parameter to specify
    # exceptions. In this case, the exceptions you specify for
    # **MacSystemIntegrityProtectionConfiguration** override the value you
    # specify for **MacSystemIntegrityProtectionStatus**. For example, to
    # enable all SIP settings, except `NvramProtections`, specify the
    # following:
    #
    # - `MacSystemIntegrityProtectionStatus=enabled`
    # - `MacSystemIntegrityProtectionConfigurationRequest
    #   "NvramProtections=disabled"`
    query_operation create_mac_system_integrity_protection_modification_task, "CreateMacSystemIntegrityProtectionModificationTask", ::AWS::EC2::CreateMacSystemIntegrityProtectionModificationTaskRequest, ::AWS::EC2::CreateMacSystemIntegrityProtectionModificationTaskResponse, ec2: true,
      idempotency_token: true

    # Creates a managed prefix list. You can specify entries for the prefix
    # list. Each entry consists of a CIDR block and an optional description.
    query_operation create_managed_prefix_list, "CreateManagedPrefixList", ::AWS::EC2::CreateManagedPrefixListRequest, ::AWS::EC2::CreateManagedPrefixListResponse, ec2: true,
      idempotency_token: true

    # Creates a metric category. A metric category is a set of additional
    # metrics that you can associate with an instance that has detailed
    # monitoring enabled.
    #
    # For more information, see [Use metric categories for additional
    # metrics](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/manage-detailed-monitoring.html#detailed-monitoring-metric-categories)
    # in the *Amazon EC2 User Guide*.
    query_operation create_metric_category, "CreateMetricCategory", ::AWS::EC2::CreateMetricCategoryRequest, ::AWS::EC2::CreateMetricCategoryResponse, ec2: true,
      idempotency_token: true

    # Creates a NAT gateway in the specified subnet. This action creates a
    # network interface in the specified subnet with a private IP address
    # from the IP address range of the subnet. You can create either a
    # public NAT gateway or a private NAT gateway.
    #
    # With a public NAT gateway, internet-bound traffic from a private
    # subnet can be routed to the NAT gateway, so that instances in a
    # private subnet can connect to the internet.
    #
    # With a private NAT gateway, private communication is routed across
    # VPCs and on-premises networks through a transit gateway or virtual
    # private gateway. Common use cases include running large workloads
    # behind a small pool of allowlisted IPv4 addresses, preserving private
    # IPv4 addresses, and communicating between overlapping networks.
    #
    # For more information, see [NAT
    # gateways](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-nat-gateway.html)
    # in the *Amazon VPC User Guide*.
    #
    # **Important:**
    #
    # When you create a public NAT gateway and assign it an EIP or secondary
    # EIPs, the network border group of the EIPs must match the network
    # border group of the Availability Zone (AZ) that the public NAT gateway
    # is in. If it's not the same, the NAT gateway will fail to launch. You
    # can see the network border group for the subnet's AZ by viewing the
    # details of the subnet. Similarly, you can view the network border
    # group of an EIP by viewing the details of the EIP address. For more
    # information about network border groups and EIPs, see [Allocate an
    # Elastic IP
    # address](https://docs.aws.amazon.com/vpc/latest/userguide/WorkWithEIPs.html)
    # in the *Amazon VPC User Guide*.
    query_operation create_nat_gateway, "CreateNatGateway", ::AWS::EC2::CreateNatGatewayRequest, ::AWS::EC2::CreateNatGatewayResponse, ec2: true,
      idempotency_token: true

    # Creates a network ACL in a VPC. Network ACLs provide an optional layer
    # of security (in addition to security groups) for the instances in your
    # VPC.
    #
    # For more information, see [Network
    # ACLs](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-network-acls.html)
    # in the 				*Amazon VPC User Guide*.
    query_operation create_network_acl, "CreateNetworkAcl", ::AWS::EC2::CreateNetworkAclRequest, ::AWS::EC2::CreateNetworkAclResponse, ec2: true,
      idempotency_token: true

    # Creates an entry (a rule) in a network ACL with the specified rule
    # number. Each network ACL has a set of numbered ingress rules 		 and a
    # separate set of numbered egress rules. When determining whether a
    # packet should be allowed in or out of a subnet associated 		 with the
    # ACL, we process the entries in the ACL according to the rule numbers,
    # in ascending order. Each network ACL has a set of 		 ingress rules and
    # a separate set of egress rules.
    #
    # We recommend that you leave room between the rule numbers (for
    # example, 100, 110, 120, ...), and not number them one right after the
    # 		 other (for example, 101, 102, 103, ...). This makes it easier to
    # add a rule between existing ones without having to renumber the rules.
    #
    # After you add an entry, you can't modify it; you must either replace
    # it, or create an entry and delete the old one.
    #
    # For more information about network ACLs, see [Network
    # ACLs](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-network-acls.html)
    # in the *Amazon VPC User Guide*.
    query_operation create_network_acl_entry, "CreateNetworkAclEntry", ::AWS::EC2::CreateNetworkAclEntryRequest, nil, return_type: Nil, ec2: true

    # Creates a flex cost allocation policy for Networking Flexible Cost
    # Allocation (FCA), a feature of Amazon Virtual Private Cloud (Amazon
    # VPC). The policy allocates the charges of a shared networking resource
    # at the reporting granularity that you specify. You can create a policy
    # for one of the following resource types: NAT gateways, Amazon VPC
    # peering connections, or EC2 instances. Policies can allocate data
    # transfer charges for all three types, and data processing charges for
    # NAT gateways.
    #
    # You can have up to 100 policies per account in each Amazon Web
    # Services Region, plus one additional policy per network resource type
    # created by a declarative policy, for a maximum of 103 policies in an
    # Amazon Web Services Region.
    query_operation create_networking_flex_cost_allocation_policy, "CreateNetworkingFlexCostAllocationPolicy", ::AWS::EC2::CreateNetworkingFlexCostAllocationPolicyRequest, ::AWS::EC2::CreateNetworkingFlexCostAllocationPolicyResponse, ec2: true,
      idempotency_token: true

    # Creates a Network Access Scope.
    #
    # Amazon Web Services Network Access Analyzer enables cloud networking
    # and cloud operations teams to verify that their networks on Amazon Web
    # Services conform to their network security and governance objectives.
    # For more information, see the [Amazon Web Services Network Access
    # Analyzer
    # Guide](https://docs.aws.amazon.com/vpc/latest/network-access-analyzer/).
    query_operation create_network_insights_access_scope, "CreateNetworkInsightsAccessScope", ::AWS::EC2::CreateNetworkInsightsAccessScopeRequest, ::AWS::EC2::CreateNetworkInsightsAccessScopeResponse, ec2: true,
      idempotency_token: true

    # Creates a path to analyze for reachability.
    #
    # Reachability Analyzer enables you to analyze and debug network
    # reachability between two resources in your virtual private cloud
    # (VPC). For more information, see the [Reachability Analyzer
    # Guide](https://docs.aws.amazon.com/vpc/latest/reachability/).
    query_operation create_network_insights_path, "CreateNetworkInsightsPath", ::AWS::EC2::CreateNetworkInsightsPathRequest, ::AWS::EC2::CreateNetworkInsightsPathResponse, ec2: true,
      idempotency_token: true

    # Creates a network interface in the specified subnet.
    #
    # The number of IP addresses you can assign to a network interface
    # varies by instance type.
    #
    # For more information about network interfaces, see [Elastic network
    # interfaces](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-eni.html)
    # in the *Amazon EC2 User Guide*.
    query_operation create_network_interface, "CreateNetworkInterface", ::AWS::EC2::CreateNetworkInterfaceRequest, ::AWS::EC2::CreateNetworkInterfaceResponse, ec2: true,
      idempotency_token: true

    # Grants an Amazon Web Services-authorized account permission to attach
    # the specified network interface to an instance in their account.
    #
    # You can grant permission to a single Amazon Web Services account only,
    # and only one account at a time.
    query_operation create_network_interface_permission, "CreateNetworkInterfacePermission", ::AWS::EC2::CreateNetworkInterfacePermissionRequest, ::AWS::EC2::CreateNetworkInterfacePermissionResponse, ec2: true

    # Creates a placement group in which to launch instances. The strategy
    # of the placement group determines how the instances are organized
    # within the group.
    #
    # A `cluster` placement group is a logical grouping of instances within
    # a single Availability Zone that benefit from low network latency, high
    # network throughput. A `spread` placement group places instances on
    # distinct hardware. A `partition` placement group places groups of
    # instances in different partitions, where instances in one partition do
    # not share the same hardware with instances in another partition. A
    # `precision-time` placement group places instances on supported
    # hardware with direct access to high-precision time sources in Amazon
    # Web Services infrastructure.
    #
    # For more information, see [Placement
    # groups](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/placement-groups.html)
    # in the *Amazon EC2 User Guide*.
    query_operation create_placement_group, "CreatePlacementGroup", ::AWS::EC2::CreatePlacementGroupRequest, ::AWS::EC2::CreatePlacementGroupResponse, ec2: true

    # Creates a public IPv4 address pool. A public IPv4 pool is an EC2 IP
    # address pool required for the public IPv4 CIDRs that you own and bring
    # to Amazon Web Services to manage with IPAM. IPv6 addresses you bring
    # to Amazon Web Services, however, use IPAM pools only. To monitor the
    # status of pool creation, use
    # [DescribePublicIpv4Pools](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribePublicIpv4Pools.html).
    query_operation create_public_ipv4_pool, "CreatePublicIpv4Pool", ::AWS::EC2::CreatePublicIpv4PoolRequest, ::AWS::EC2::CreatePublicIpv4PoolResponse, ec2: true

    # Replaces the EBS-backed root volume for a `running` instance with a
    # new volume that is restored to the original root volume's launch
    # state, that is restored to a specific snapshot taken from the original
    # root volume, that is restored from an AMI that has the same key
    # characteristics as that of the instance, or that is replaced by a
    # specified volume.
    #
    # For more information, see [Replace a root
    # volume](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/replace-root.html)
    # in the *Amazon EC2 User Guide*.
    query_operation create_replace_root_volume_task, "CreateReplaceRootVolumeTask", ::AWS::EC2::CreateReplaceRootVolumeTaskRequest, ::AWS::EC2::CreateReplaceRootVolumeTaskResponse, ec2: true,
      idempotency_token: true

    # Creates a listing for Amazon EC2 Standard Reserved Instances to be
    # sold in the Reserved Instance Marketplace. You can submit one Standard
    # Reserved Instance listing at a time. To get a list of your Standard
    # Reserved Instances, you can use the DescribeReservedInstances
    # operation.
    #
    # **Note:**
    #
    # Only Standard Reserved Instances can be sold in the Reserved Instance
    # Marketplace. Convertible Reserved Instances cannot be sold.
    #
    # The Reserved Instance Marketplace matches sellers who want to resell
    # Standard Reserved Instance capacity that they no longer need with
    # buyers who want to purchase additional capacity. Reserved Instances
    # bought and sold through the Reserved Instance Marketplace work like
    # any other Reserved Instances.
    #
    # To sell your Standard Reserved Instances, you must first register as a
    # seller in the Reserved Instance Marketplace. After completing the
    # registration process, you can create a Reserved Instance Marketplace
    # listing of some or all of your Standard Reserved Instances, and
    # specify the upfront price to receive for them. Your Standard Reserved
    # Instance listings then become available for purchase. To view the
    # details of your Standard Reserved Instance listing, you can use the
    # DescribeReservedInstancesListings operation.
    #
    # For more information, see [Sell in the Reserved Instance
    # Marketplace](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ri-market-general.html)
    # in the *Amazon EC2 User Guide*.
    query_operation create_reserved_instances_listing, "CreateReservedInstancesListing", ::AWS::EC2::CreateReservedInstancesListingRequest, ::AWS::EC2::CreateReservedInstancesListingResponse, ec2: true

    # Starts a task that restores an AMI from an Amazon S3 object that was
    # previously created by using
    # [CreateStoreImageTask](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateStoreImageTask.html).
    #
    # To use this API, you must have the required permissions. For more
    # information, see [Permissions for storing and restoring AMIs using
    # S3](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/work-with-ami-store-restore.html#ami-s3-permissions)
    # in the *Amazon EC2 User Guide*.
    #
    # For more information, see [Store and restore an AMI using
    # S3](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-store-restore.html)
    # in the *Amazon EC2 User Guide*.
    query_operation create_restore_image_task, "CreateRestoreImageTask", ::AWS::EC2::CreateRestoreImageTaskRequest, ::AWS::EC2::CreateRestoreImageTaskResponse, ec2: true

    # Creates a route in a route table within a VPC.
    #
    # You must specify either a destination CIDR block or a prefix list ID.
    # You must also specify exactly one of the resources from the parameter
    # list.
    #
    # When determining how to route traffic, we use the route with the most
    # specific match. For example, traffic is destined for the IPv4 address
    # `192.0.2.3`, and the route table includes the following two IPv4
    # routes:
    #
    # - `192.0.2.0/24` (goes to some target A)
    # - `192.0.2.0/28` (goes to some target B)
    #
    # Both routes apply to the traffic destined for `192.0.2.3`. However,
    # the second route 				in the list covers a smaller number of IP
    # addresses and is therefore more specific, 				so we use that route to
    # determine where to target the traffic.
    #
    # For more information about route tables, see [Route
    # tables](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Route_Tables.html)
    # in the *Amazon VPC User Guide*.
    query_operation create_route, "CreateRoute", ::AWS::EC2::CreateRouteRequest, ::AWS::EC2::CreateRouteResponse, ec2: true

    # Creates a new route server to manage dynamic routing in a VPC.
    #
    # Amazon VPC Route Server simplifies routing for traffic between
    # workloads that are deployed within a VPC and its internet gateways.
    # With this feature, VPC Route Server dynamically updates VPC and
    # internet gateway route tables with your preferred IPv4 or IPv6 routes
    # to achieve routing fault tolerance for those workloads. This enables
    # you to automatically reroute traffic within a VPC, which increases the
    # manageability of VPC routing and interoperability with third-party
    # workloads.
    #
    # Route server supports the follow route table types:
    #
    # - VPC route tables not associated with subnets
    # - Subnet route tables
    # - Internet gateway route tables
    #
    # Route server does not support route tables associated with virtual
    # private gateways. To propagate routes into a transit gateway route
    # table, use [Transit Gateway
    # Connect](https://docs.aws.amazon.com/vpc/latest/tgw/tgw-connect.html).
    #
    # For more information see [Dynamic routing in your VPC with VPC Route
    # Server](https://docs.aws.amazon.com/vpc/latest/userguide/dynamic-routing-route-server.html)
    # in the *Amazon VPC User Guide*.
    query_operation create_route_server, "CreateRouteServer", ::AWS::EC2::CreateRouteServerRequest, ::AWS::EC2::CreateRouteServerResponse, ec2: true,
      idempotency_token: true

    # Creates a new endpoint for a route server in a specified subnet.
    #
    # A route server endpoint is an Amazon Web Services-managed component
    # inside a subnet that facilitates [BGP (Border Gateway
    # Protocol)](https://en.wikipedia.org/wiki/Border_Gateway_Protocol)
    # connections between your route server and your BGP peers.
    #
    # For more information see [Dynamic routing in your VPC with VPC Route
    # Server](https://docs.aws.amazon.com/vpc/latest/userguide/dynamic-routing-route-server.html)
    # in the *Amazon VPC User Guide*.
    query_operation create_route_server_endpoint, "CreateRouteServerEndpoint", ::AWS::EC2::CreateRouteServerEndpointRequest, ::AWS::EC2::CreateRouteServerEndpointResponse, ec2: true,
      idempotency_token: true

    # Creates a new BGP peer for a specified route server endpoint.
    #
    # A route server peer is a session between a route server endpoint and
    # the device deployed in Amazon Web Services (such as a firewall
    # appliance or other network security function running on an EC2
    # instance). The device must meet these requirements:
    #
    # - Have an elastic network interface in the VPC
    # - Support BGP (Border Gateway Protocol)
    # - Can initiate BGP sessions
    #
    # For more information see [Dynamic routing in your VPC with VPC Route
    # Server](https://docs.aws.amazon.com/vpc/latest/userguide/dynamic-routing-route-server.html)
    # in the *Amazon VPC User Guide*.
    query_operation create_route_server_peer, "CreateRouteServerPeer", ::AWS::EC2::CreateRouteServerPeerRequest, ::AWS::EC2::CreateRouteServerPeerResponse, ec2: true

    # Creates a route table for the specified VPC. After you create a route
    # table, you can add routes and associate the table with a subnet.
    #
    # For more information, see [Route
    # tables](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Route_Tables.html)
    # in the 				*Amazon VPC User Guide*.
    query_operation create_route_table, "CreateRouteTable", ::AWS::EC2::CreateRouteTableRequest, ::AWS::EC2::CreateRouteTableResponse, ec2: true,
      idempotency_token: true

    # Creates a secondary network.
    query_operation create_secondary_network, "CreateSecondaryNetwork", ::AWS::EC2::CreateSecondaryNetworkRequest, ::AWS::EC2::CreateSecondaryNetworkResponse, ec2: true,
      idempotency_token: true

    # Creates a secondary network ACL in a secondary network.
    #
    # A secondary network ACL provides stateless filtering of inbound and
    # outbound traffic for the secondary subnets that it is associated with.
    #
    # A secondary network ACL doesn't filter traffic between instances in
    # the same secondary subnet. Traffic that matches no entry is denied.
    # This operation is supported only for `virtual-edge` secondary
    # networks.
    query_operation create_secondary_network_acl, "CreateSecondaryNetworkAcl", ::AWS::EC2::CreateSecondaryNetworkAclRequest, ::AWS::EC2::CreateSecondaryNetworkAclResponse, ec2: true,
      idempotency_token: true

    # Associates a secondary network ACL with a secondary subnet. The
    # secondary network ACL and the secondary subnet must belong to the same
    # secondary network. The address family of the secondary network ACL
    # must match the address family of the secondary subnet's CIDR block.
    # This operation is supported only for secondary subnets in
    # `virtual-edge` secondary networks.
    query_operation create_secondary_network_acl_association, "CreateSecondaryNetworkAclAssociation", ::AWS::EC2::CreateSecondaryNetworkAclAssociationRequest, ::AWS::EC2::CreateSecondaryNetworkAclAssociationResponse, ec2: true,
      idempotency_token: true

    # Creates one or more entries in a secondary network ACL.
    #
    # Each secondary network ACL has a set of numbered ingress entries and a
    # separate set of numbered egress entries. When determining whether a
    # packet is allowed in or out of a secondary subnet that is associated
    # with the secondary network ACL, we process the entries in ascending
    # order by rule number. Each entry must have a unique combination of
    # direction and rule number in the secondary network ACL.
    query_operation create_secondary_network_acl_entries, "CreateSecondaryNetworkAclEntries", ::AWS::EC2::CreateSecondaryNetworkAclEntriesRequest, ::AWS::EC2::CreateSecondaryNetworkAclEntriesResponse, ec2: true

    # Creates a secondary subnet in a secondary network.
    #
    # A secondary subnet CIDR block must not overlap with the CIDR block of
    # an existing secondary subnet in the secondary network. After you
    # create a secondary subnet, you can't change its CIDR block.
    #
    # For an IPv4 CIDR block, the allowed size is between /28 netmask and
    # /12 netmask. For an IPv6 CIDR block, the allowed size is between /44
    # netmask and /64 netmask. Amazon Web Services reserves IP addresses in
    # each secondary subnet for internal use. In an `rdma` secondary subnet,
    # Amazon Web Services reserves the first four IP addresses and the last
    # IP address. In a `virtual-edge` secondary subnet, Amazon Web Services
    # reserves the first five IP addresses and the last IP address.
    query_operation create_secondary_subnet, "CreateSecondarySubnet", ::AWS::EC2::CreateSecondarySubnetRequest, ::AWS::EC2::CreateSecondarySubnetResponse, ec2: true,
      idempotency_token: true

    # Creates a security group.
    #
    # A security group acts as a virtual firewall for your instance to
    # control inbound and outbound traffic. For more information, see
    # 				[Amazon EC2 security
    # groups](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-network-security.html)
    # in 				the *Amazon EC2 User Guide* and 				[Security groups for your
    # VPC](https://docs.aws.amazon.com/AmazonVPC/latest/UserGuide/VPC_SecurityGroups.html)
    # in the 				*Amazon VPC User Guide*.
    #
    # When you create a security group, you specify a friendly name of your
    # choice. You can't have two security groups for the same VPC with the
    # same name.
    #
    # You have a default security group for use in your VPC. If you don't
    # specify a security group when you launch an instance, the instance is
    # launched into the appropriate default security group. A default
    # security group includes a default rule that grants instances
    # unrestricted network access to each other.
    #
    # You can add or remove rules from your security groups using
    # 					AuthorizeSecurityGroupIngress, 					AuthorizeSecurityGroupEgress,
    # 					RevokeSecurityGroupIngress, and 					RevokeSecurityGroupEgress.
    #
    # For more information about VPC security group limits, see [Amazon VPC
    # Limits](https://docs.aws.amazon.com/vpc/latest/userguide/amazon-vpc-limits.html).
    query_operation create_security_group, "CreateSecurityGroup", ::AWS::EC2::CreateSecurityGroupRequest, ::AWS::EC2::CreateSecurityGroupResponse, ec2: true

    # Creates a snapshot of an EBS volume and stores it in Amazon S3. You
    # can use snapshots for 	backups, to make copies of EBS volumes, and to
    # save data before shutting down an 	instance.
    #
    # The location of the source EBS volume determines where you can create
    # the snapshot.
    #
    # - If the source volume is in a Region, you must create the snapshot in
    #   the same Region as the volume.
    # - If the source volume is in a Local Zone, you can create the snapshot
    #   in the same Local Zone or in its parent Amazon Web Services Region.
    # - If the source volume is on an Outpost, you can create the snapshot
    #   on the same Outpost or in its parent Amazon Web Services Region.
    #
    # When a snapshot is created, any Amazon Web Services Marketplace
    # product codes that are associated with the source volume are
    # propagated to the snapshot.
    #
    # You can take a snapshot of an attached volume that is in use. However,
    # snapshots only capture data that has been written to your Amazon EBS
    # volume at the time the snapshot command is issued; this might exclude
    # any data that has been cached by any applications or the operating
    # system. If you can pause any file systems on the volume long enough to
    # take a snapshot, your snapshot should be complete. However, if you
    # cannot pause all file writes to the volume, you should unmount the
    # volume from within the instance, issue the snapshot command, and then
    # remount the volume to ensure a consistent and complete snapshot. You
    # may remount and use your volume while the snapshot status is
    # `pending`.
    #
    # When you create a snapshot for an EBS volume that serves as a root
    # device, we recommend that you stop the instance before taking the
    # snapshot.
    #
    # Snapshots that are taken from encrypted volumes are automatically
    # encrypted. Volumes that are created from encrypted snapshots are also
    # automatically encrypted. Your encrypted volumes and any associated
    # snapshots always remain protected. For more information, see [Amazon
    # EBS
    # encryption](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-encryption.html)
    # in the *Amazon EBS User Guide*.
    query_operation create_snapshot, "CreateSnapshot", ::AWS::EC2::CreateSnapshotRequest, ::AWS::EC2::Snapshot, ec2: true

    # Creates crash-consistent snapshots of multiple EBS volumes attached to
    # an Amazon EC2 instance. Volumes are chosen by specifying an instance.
    # Each volume attached to the specified instance will produce one
    # snapshot that is crash-consistent across the instance. You can include
    # all of the volumes currently attached to the instance, or you can
    # exclude the root volume or specific data (non-root) volumes from the
    # multi-volume snapshot set.
    #
    # The location of the source instance determines where you can create
    # the snapshots.
    #
    # - If the source instance is in a Region, you must create the snapshots
    #   in the same Region as the instance.
    # - If the source instance is in a Local Zone, you can create the
    #   snapshots in the same Local Zone or in its parent Amazon Web
    #   Services Region.
    # - If the source instance is on an Outpost, you can create the
    #   snapshots on the same Outpost or in its parent Amazon Web Services
    #   Region.
    query_operation create_snapshots, "CreateSnapshots", ::AWS::EC2::CreateSnapshotsRequest, ::AWS::EC2::CreateSnapshotsResponse, ec2: true

    # Creates a data feed for Spot Instances, enabling you to view Spot
    # Instance usage logs. You can create one data feed per Amazon Web
    # Services account. For more information, see [Spot Instance data
    # feed](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/spot-data-feeds.html)
    # in the *Amazon EC2 User Guide*.
    query_operation create_spot_datafeed_subscription, "CreateSpotDatafeedSubscription", ::AWS::EC2::CreateSpotDatafeedSubscriptionRequest, ::AWS::EC2::CreateSpotDatafeedSubscriptionResponse, ec2: true

    # Stores an AMI as a single object in an Amazon S3 bucket.
    #
    # To use this API, you must have the required permissions. For more
    # information, see [Permissions for storing and restoring AMIs using
    # S3](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/work-with-ami-store-restore.html#ami-s3-permissions)
    # in the *Amazon EC2 User Guide*.
    #
    # For more information, see [Store and restore an AMI using
    # S3](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-store-restore.html)
    # in the *Amazon EC2 User Guide*.
    query_operation create_store_image_task, "CreateStoreImageTask", ::AWS::EC2::CreateStoreImageTaskRequest, ::AWS::EC2::CreateStoreImageTaskResponse, ec2: true

    # Creates a subnet in the specified VPC. For an IPv4 only subnet,
    # specify an IPv4 CIDR block. If the VPC has an IPv6 CIDR block, you can
    # create an IPv6 only subnet or a dual stack subnet instead. For an IPv6
    # only subnet, specify an IPv6 CIDR block. For a dual stack subnet,
    # specify both an IPv4 CIDR block and an IPv6 CIDR block.
    #
    # A subnet CIDR block must not overlap the CIDR block of an existing
    # subnet in the VPC. After you create a subnet, you can't change its
    # CIDR block.
    #
    # The allowed size for an IPv4 subnet is between a /28 netmask (16 IP
    # addresses) and a /16 netmask (65,536 IP addresses). Amazon Web
    # Services reserves both the first four and the last IPv4 address in
    # each subnet's CIDR block. They're not available for your use.
    #
    # If you've associated an IPv6 CIDR block with your VPC, you can
    # associate an IPv6 CIDR block with a subnet when you create it.
    #
    # If you add more than one subnet to a VPC, they're set up in a star
    # topology with a logical router in the middle.
    #
    # When you stop an instance in a subnet, it retains its private IPv4
    # address. It's therefore possible to have a subnet with no running
    # instances (they're all stopped), but no remaining IP addresses
    # available.
    #
    # For more information, see
    # [Subnets](https://docs.aws.amazon.com/vpc/latest/userguide/configure-subnets.html)
    # in the *Amazon VPC User Guide*.
    query_operation create_subnet, "CreateSubnet", ::AWS::EC2::CreateSubnetRequest, ::AWS::EC2::CreateSubnetResponse, ec2: true

    # Creates a subnet CIDR reservation. For more information, see [Subnet
    # CIDR
    # reservations](https://docs.aws.amazon.com/vpc/latest/userguide/subnet-cidr-reservation.html)
    # in the *Amazon VPC User Guide* and [Manage prefixes for your network
    # interfaces](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/work-with-prefixes.html)
    # in the *Amazon EC2 User Guide*.
    query_operation create_subnet_cidr_reservation, "CreateSubnetCidrReservation", ::AWS::EC2::CreateSubnetCidrReservationRequest, ::AWS::EC2::CreateSubnetCidrReservationResponse, ec2: true

    # Adds or overwrites only the specified tags for the specified Amazon
    # EC2 resource or resources. When you specify an existing tag key, the
    # value is overwritten with the new value. Each resource can have a
    # maximum of 50 tags. Each tag consists of a key and optional value. Tag
    # keys must be unique per resource.
    #
    # For more information about tags, see [Tag your Amazon EC2
    # resources](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_Tags.html)
    # in the *Amazon Elastic Compute Cloud User Guide*. For more information
    # about creating IAM policies that control users' access to resources
    # based on tags, see [Supported resource-level permissions for Amazon
    # EC2 API
    # actions](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-supported-iam-actions-resources.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    query_operation create_tags, "CreateTags", ::AWS::EC2::CreateTagsRequest, nil, return_type: Nil, ec2: true

    # Creates a Traffic Mirror filter.
    #
    # A Traffic Mirror filter is a set of rules that defines the traffic to
    # mirror.
    #
    # By default, no traffic is mirrored. To mirror traffic, use
    # [CreateTrafficMirrorFilterRule](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateTrafficMirrorFilterRule.htm)
    # to add Traffic Mirror rules to the filter. The rules you add define
    # what traffic gets mirrored. You can also use
    # [ModifyTrafficMirrorFilterNetworkServices](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_ModifyTrafficMirrorFilterNetworkServices.html)
    # to mirror supported network services.
    query_operation create_traffic_mirror_filter, "CreateTrafficMirrorFilter", ::AWS::EC2::CreateTrafficMirrorFilterRequest, ::AWS::EC2::CreateTrafficMirrorFilterResponse, ec2: true,
      idempotency_token: true

    # Creates a Traffic Mirror filter rule.
    #
    # A Traffic Mirror rule defines the Traffic Mirror source traffic to
    # mirror.
    #
    # You need the Traffic Mirror filter ID when you create the rule.
    query_operation create_traffic_mirror_filter_rule, "CreateTrafficMirrorFilterRule", ::AWS::EC2::CreateTrafficMirrorFilterRuleRequest, ::AWS::EC2::CreateTrafficMirrorFilterRuleResponse, ec2: true,
      idempotency_token: true

    # Creates a Traffic Mirror session.
    #
    # A Traffic Mirror session actively copies packets from a Traffic Mirror
    # source to a Traffic Mirror target. Create a filter, and then assign it
    # to the session to define a subset of the traffic to mirror, for
    # example all TCP traffic.
    #
    # The Traffic Mirror source and the Traffic Mirror target (monitoring
    # appliances) can be in the same VPC, or in a different VPC connected
    # via VPC peering or a transit gateway.
    #
    # By default, no traffic is mirrored. Use
    # [CreateTrafficMirrorFilter](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateTrafficMirrorFilter.html)
    # to create filter rules that specify the traffic to mirror.
    query_operation create_traffic_mirror_session, "CreateTrafficMirrorSession", ::AWS::EC2::CreateTrafficMirrorSessionRequest, ::AWS::EC2::CreateTrafficMirrorSessionResponse, ec2: true,
      idempotency_token: true

    # Creates a target for your Traffic Mirror session.
    #
    # A Traffic Mirror target is the destination for mirrored traffic. The
    # Traffic Mirror source and the Traffic Mirror target (monitoring
    # appliances) can be in the same VPC, or in different VPCs connected via
    # VPC peering or a transit gateway.
    #
    # A Traffic Mirror target can be a network interface, a Network Load
    # Balancer, or a Gateway Load Balancer endpoint.
    #
    # To use the target in a Traffic Mirror session, use
    # [CreateTrafficMirrorSession](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateTrafficMirrorSession.htm).
    query_operation create_traffic_mirror_target, "CreateTrafficMirrorTarget", ::AWS::EC2::CreateTrafficMirrorTargetRequest, ::AWS::EC2::CreateTrafficMirrorTargetResponse, ec2: true,
      idempotency_token: true

    # Creates a transit gateway.
    #
    # You can use a transit gateway to interconnect your virtual private
    # clouds (VPC) and on-premises networks. After the transit gateway
    # enters the `available` state, you can attach your VPCs and VPN
    # connections to the transit gateway.
    #
    # To attach your VPCs, use CreateTransitGatewayVpcAttachment.
    #
    # To attach a VPN connection, use CreateCustomerGateway to create a
    # customer gateway and specify the ID of the customer gateway and the ID
    # of the transit gateway in a call to CreateVpnConnection.
    #
    # When you create a transit gateway, we create a default transit gateway
    # route table and use it as the default association route table and the
    # default propagation route table. You can use
    # CreateTransitGatewayRouteTable to create additional transit gateway
    # route tables. If you disable automatic route propagation, we do not
    # create a default transit gateway route table. You can use
    # EnableTransitGatewayRouteTablePropagation to propagate routes from a
    # resource attachment to a transit gateway route table. If you disable
    # automatic associations, you can use AssociateTransitGatewayRouteTable
    # to associate a resource attachment with a transit gateway route table.
    query_operation create_transit_gateway, "CreateTransitGateway", ::AWS::EC2::CreateTransitGatewayRequest, ::AWS::EC2::CreateTransitGatewayResponse, ec2: true

    # Creates a Connect attachment from a specified transit gateway
    # attachment. A Connect attachment is a GRE-based tunnel attachment that
    # you can use to establish a connection between a transit gateway and an
    # appliance.
    #
    # A Connect attachment uses an existing VPC or Amazon Web Services
    # Direct Connect attachment as the underlying transport mechanism.
    query_operation create_transit_gateway_connect, "CreateTransitGatewayConnect", ::AWS::EC2::CreateTransitGatewayConnectRequest, ::AWS::EC2::CreateTransitGatewayConnectResponse, ec2: true

    # Creates a Connect peer for a specified transit gateway Connect
    # attachment between a transit gateway and an appliance.
    #
    # The peer address and transit gateway address must be the same IP
    # address family (IPv4 or IPv6).
    #
    # For more information, see [Connect
    # peers](https://docs.aws.amazon.com/vpc/latest/tgw/tgw-connect.html#tgw-connect-peer)
    # in the *Amazon Web Services Transit Gateways Guide*.
    query_operation create_transit_gateway_connect_peer, "CreateTransitGatewayConnectPeer", ::AWS::EC2::CreateTransitGatewayConnectPeerRequest, ::AWS::EC2::CreateTransitGatewayConnectPeerResponse, ec2: true

    # Creates a metering policy for a transit gateway to track and measure
    # network traffic.
    query_operation create_transit_gateway_metering_policy, "CreateTransitGatewayMeteringPolicy", ::AWS::EC2::CreateTransitGatewayMeteringPolicyRequest, ::AWS::EC2::CreateTransitGatewayMeteringPolicyResponse, ec2: true

    # Creates an entry in a transit gateway metering policy to define
    # traffic measurement rules.
    query_operation create_transit_gateway_metering_policy_entry, "CreateTransitGatewayMeteringPolicyEntry", ::AWS::EC2::CreateTransitGatewayMeteringPolicyEntryRequest, ::AWS::EC2::CreateTransitGatewayMeteringPolicyEntryResponse, ec2: true

    # Creates a multicast domain using the specified transit gateway.
    #
    # The transit gateway must be in the available state before you create a
    # domain. Use
    # [DescribeTransitGateways](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeTransitGateways.html)
    # to see the state of transit gateway.
    query_operation create_transit_gateway_multicast_domain, "CreateTransitGatewayMulticastDomain", ::AWS::EC2::CreateTransitGatewayMulticastDomainRequest, ::AWS::EC2::CreateTransitGatewayMulticastDomainResponse, ec2: true

    # Creates a network function attachment that connects the specified
    # transit gateway to a Gateway Load Balancer endpoint service. Traffic
    # that you route to the attachment is sent to the network function
    # appliances behind the endpoint service. To use this operation, you
    # must be the owner of the transit gateway.
    #
    # You can create one network function attachment for each combination of
    # transit gateway and endpoint service. The attachment remains in the
    # `pendingAcceptance` state until the endpoint service owner accepts the
    # endpoint connection.
    query_operation create_transit_gateway_network_function_attachment, "CreateTransitGatewayNetworkFunctionAttachment", ::AWS::EC2::CreateTransitGatewayNetworkFunctionAttachmentRequest, ::AWS::EC2::CreateTransitGatewayNetworkFunctionAttachmentResponse, ec2: true

    # Requests a transit gateway peering attachment between the specified
    # transit gateway (requester) and a peer transit gateway (accepter). The
    # peer transit gateway can be in your account or a different Amazon Web
    # Services account.
    #
    # After you create the peering attachment, the owner of the accepter
    # transit gateway must accept the attachment request.
    query_operation create_transit_gateway_peering_attachment, "CreateTransitGatewayPeeringAttachment", ::AWS::EC2::CreateTransitGatewayPeeringAttachmentRequest, ::AWS::EC2::CreateTransitGatewayPeeringAttachmentResponse, ec2: true

    # Creates a transit gateway policy table.
    query_operation create_transit_gateway_policy_table, "CreateTransitGatewayPolicyTable", ::AWS::EC2::CreateTransitGatewayPolicyTableRequest, ::AWS::EC2::CreateTransitGatewayPolicyTableResponse, ec2: true

    # Creates an entry in a transit gateway policy table to route matching
    # traffic to a specified route table.
    query_operation create_transit_gateway_policy_table_entry, "CreateTransitGatewayPolicyTableEntry", ::AWS::EC2::CreateTransitGatewayPolicyTableEntryRequest, ::AWS::EC2::CreateTransitGatewayPolicyTableEntryResponse, ec2: true

    # Creates a reference (route) to a prefix list in a specified transit
    # gateway route table.
    query_operation create_transit_gateway_prefix_list_reference, "CreateTransitGatewayPrefixListReference", ::AWS::EC2::CreateTransitGatewayPrefixListReferenceRequest, ::AWS::EC2::CreateTransitGatewayPrefixListReferenceResponse, ec2: true

    # Creates a static route for the specified transit gateway route table.
    query_operation create_transit_gateway_route, "CreateTransitGatewayRoute", ::AWS::EC2::CreateTransitGatewayRouteRequest, ::AWS::EC2::CreateTransitGatewayRouteResponse, ec2: true

    # Creates a route table for the specified transit gateway.
    query_operation create_transit_gateway_route_table, "CreateTransitGatewayRouteTable", ::AWS::EC2::CreateTransitGatewayRouteTableRequest, ::AWS::EC2::CreateTransitGatewayRouteTableResponse, ec2: true

    # Advertises a new transit gateway route table.
    query_operation create_transit_gateway_route_table_announcement, "CreateTransitGatewayRouteTableAnnouncement", ::AWS::EC2::CreateTransitGatewayRouteTableAnnouncementRequest, ::AWS::EC2::CreateTransitGatewayRouteTableAnnouncementResponse, ec2: true

    # Attaches the specified VPC to the specified transit gateway.
    #
    # If you attach a VPC with a CIDR range that overlaps the CIDR range of
    # a VPC that is already attached, the new VPC CIDR range is not
    # propagated to the default propagation route table.
    #
    # To send VPC traffic to an attached transit gateway, add a route to the
    # VPC route table using CreateRoute.
    query_operation create_transit_gateway_vpc_attachment, "CreateTransitGatewayVpcAttachment", ::AWS::EC2::CreateTransitGatewayVpcAttachmentRequest, ::AWS::EC2::CreateTransitGatewayVpcAttachmentResponse, ec2: true

    # An Amazon Web Services Verified Access endpoint is where you define
    # your application along with an optional endpoint-level access policy.
    query_operation create_verified_access_endpoint, "CreateVerifiedAccessEndpoint", ::AWS::EC2::CreateVerifiedAccessEndpointRequest, ::AWS::EC2::CreateVerifiedAccessEndpointResponse, ec2: true,
      idempotency_token: true

    # An Amazon Web Services Verified Access group is a collection of Amazon
    # Web Services Verified Access endpoints who's associated applications
    # have similar security requirements. Each instance within a Verified
    # Access group shares an Verified Access policy. For example, you can
    # group all Verified Access instances associated with "sales"
    # applications together and use one common Verified Access policy.
    query_operation create_verified_access_group, "CreateVerifiedAccessGroup", ::AWS::EC2::CreateVerifiedAccessGroupRequest, ::AWS::EC2::CreateVerifiedAccessGroupResponse, ec2: true,
      idempotency_token: true

    # An Amazon Web Services Verified Access instance is a regional entity
    # that evaluates application requests and grants access only when your
    # security requirements are met.
    query_operation create_verified_access_instance, "CreateVerifiedAccessInstance", ::AWS::EC2::CreateVerifiedAccessInstanceRequest, ::AWS::EC2::CreateVerifiedAccessInstanceResponse, ec2: true,
      idempotency_token: true

    # A trust provider is a third-party entity that creates, maintains, and
    # manages identity information for users and devices. When an
    # application request is made, the identity information sent by the
    # trust provider is evaluated by Verified Access before allowing or
    # denying the application request.
    query_operation create_verified_access_trust_provider, "CreateVerifiedAccessTrustProvider", ::AWS::EC2::CreateVerifiedAccessTrustProviderRequest, ::AWS::EC2::CreateVerifiedAccessTrustProviderResponse, ec2: true,
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a virtual edge network gateway in a secondary network.
    #
    # The secondary network must have the network type `virtual-edge`. The
    # virtual edge network gateway is in the same Availability Zone as the
    # secondary network.
    query_operation create_virtual_edge_network_gateway, "CreateVirtualEdgeNetworkGateway", ::AWS::EC2::CreateVirtualEdgeNetworkGatewayRequest, ::AWS::EC2::CreateVirtualEdgeNetworkGatewayResponse, ec2: true,
      idempotency_token: true

    # Creates an allowed advertisement for a virtual edge network gateway.
    #
    # An allowed advertisement specifies a CIDR block that the virtual edge
    # network gateway is allowed to advertise, and where the CIDR block can
    # be advertised.
    #
    # Specify one of the following combinations:
    #
    # - `IpamPoolId` and exactly one of `Ipv4CidrBlock` or `Ipv6CidrBlock`,
    #   to allow a CIDR block from an IPAM pool.
    # - Exactly one of `Ipv4NetmaskLength` or `Ipv6NetmaskLength`, without
    #   `IpamPoolId` or a CIDR block, to have Amazon allocate a CIDR block
    #   of that size for you.
    query_operation create_virtual_edge_network_gateway_allowed_advertisement, "CreateVirtualEdgeNetworkGatewayAllowedAdvertisement", ::AWS::EC2::CreateVirtualEdgeNetworkGatewayAllowedAdvertisementRequest, ::AWS::EC2::CreateVirtualEdgeNetworkGatewayAllowedAdvertisementResponse, ec2: true

    # Creates one or more static routes in a virtual edge network gateway
    # route table.
    #
    # The request creates all of the specified routes or none of them. Each
    # destination CIDR block must be unique in the request and must not
    # already exist in the route table.
    query_operation create_virtual_edge_network_gateway_routes, "CreateVirtualEdgeNetworkGatewayRoutes", ::AWS::EC2::CreateVirtualEdgeNetworkGatewayRoutesRequest, ::AWS::EC2::CreateVirtualEdgeNetworkGatewayRoutesResponse, ec2: true

    # Creates a route table for a virtual edge network gateway.
    query_operation create_virtual_edge_network_gateway_route_table, "CreateVirtualEdgeNetworkGatewayRouteTable", ::AWS::EC2::CreateVirtualEdgeNetworkGatewayRouteTableRequest, ::AWS::EC2::CreateVirtualEdgeNetworkGatewayRouteTableResponse, ec2: true,
      idempotency_token: true

    # Associates a virtual edge network gateway route table with a secondary
    # subnet.
    #
    # The secondary subnet must be in the same secondary network as the
    # route table. The address family of the route table must match the
    # address family of the secondary subnet CIDR block.
    query_operation create_virtual_edge_network_gateway_route_table_association, "CreateVirtualEdgeNetworkGatewayRouteTableAssociation", ::AWS::EC2::CreateVirtualEdgeNetworkGatewayRouteTableAssociationRequest, ::AWS::EC2::CreateVirtualEdgeNetworkGatewayRouteTableAssociationResponse, ec2: true,
      idempotency_token: true

    # Creates a virtual edge network route server peer in a secondary
    # subnet.
    #
    # A route server peer authorizes Border Gateway Protocol (BGP) sessions
    # between a route server endpoint and your instances that run a BGP
    # daemon in the secondary subnet.
    #
    # Each secondary subnet has two route server endpoints, `endpoint-1` and
    # `endpoint-2`. Each route server peer connects to one endpoint, so for
    # redundancy, create a route server peer for each endpoint with the same
    # settings.
    query_operation create_virtual_edge_network_route_server_peer, "CreateVirtualEdgeNetworkRouteServerPeer", ::AWS::EC2::CreateVirtualEdgeNetworkRouteServerPeerRequest, ::AWS::EC2::CreateVirtualEdgeNetworkRouteServerPeerResponse, ec2: true,
      idempotency_token: true

    # Creates an EBS volume that can be attached to an instance in the same
    # Availability Zone.
    #
    # You can create a new empty volume or restore a volume from an EBS
    # snapshot. Any Amazon Web Services Marketplace product codes from the
    # snapshot are propagated to the volume.
    #
    # You can create encrypted volumes. Encrypted volumes must be attached
    # to instances that support Amazon EBS encryption. Volumes that are
    # created from encrypted snapshots are also automatically encrypted. For
    # more information, see [Amazon EBS
    # encryption](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-encryption.html)
    # in the *Amazon EBS User Guide*.
    #
    # You can tag your volumes during creation. For more information, see
    # [Tag your Amazon EC2
    # resources](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_Tags.html)
    # in the *Amazon EC2 User Guide*.
    #
    # For more information, see [Create an Amazon EBS
    # volume](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-creating-volume.html)
    # in the *Amazon EBS User Guide*.
    query_operation create_volume, "CreateVolume", ::AWS::EC2::CreateVolumeRequest, ::AWS::EC2::Volume, ec2: true,
      idempotency_token: true

    # Creates a VPC with the specified CIDR blocks.
    #
    # A VPC must have an associated IPv4 CIDR block. You can choose an IPv4
    # CIDR block or an IPAM-allocated IPv4 CIDR block. You can optionally
    # associate an IPv6 CIDR block with a VPC. You can choose an IPv6 CIDR
    # block, an Amazon-provided IPv6 CIDR block, an IPAM-allocated IPv6 CIDR
    # block, or an IPv6 CIDR block that you brought to Amazon Web Services.
    # For more information, see [IP addressing for your VPCs and
    # subnets](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-ip-addressing.html)
    # in the *Amazon VPC User Guide*.
    #
    # By default, each instance that you launch in the VPC has the default
    # DHCP options, which 			include only a default DNS server that we
    # provide (AmazonProvidedDNS). For more 			information, see [DHCP option
    # sets](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_DHCP_Options.html)
    # in the *Amazon VPC User Guide*.
    #
    # You can specify DNS options and tenancy for a VPC when you create it.
    # You can't change the tenancy of a VPC after you create it. For more
    # information, see [VPC configuration
    # options](https://docs.aws.amazon.com/vpc/latest/userguide/create-vpc-options.html)
    # in the *Amazon VPC User Guide*.
    query_operation create_vpc, "CreateVpc", ::AWS::EC2::CreateVpcRequest, ::AWS::EC2::CreateVpcResponse, ec2: true

    # Create a VPC Block Public Access (BPA) exclusion. A VPC BPA exclusion
    # is a mode that can be applied to a single VPC or subnet that exempts
    # it from the account’s BPA mode and will allow bidirectional or
    # egress-only access. You can create BPA exclusions for VPCs and subnets
    # even when BPA is not enabled on the account to ensure that there is no
    # traffic disruption to the exclusions when VPC BPA is turned on. To
    # learn more about VPC BPA, see [Block public access to VPCs and
    # subnets](https://docs.aws.amazon.com/vpc/latest/userguide/security-vpc-bpa.html)
    # in the *Amazon VPC User Guide*.
    query_operation create_vpc_block_public_access_exclusion, "CreateVpcBlockPublicAccessExclusion", ::AWS::EC2::CreateVpcBlockPublicAccessExclusionRequest, ::AWS::EC2::CreateVpcBlockPublicAccessExclusionResponse, ec2: true

    # Creates a VPC Encryption Control configuration for a specified VPC.
    # VPC Encryption Control enables you to enforce encryption for all data
    # in transit within and between VPCs to meet compliance requirements for
    # standards like HIPAA, FedRAMP, and PCI DSS.
    #
    # For more information, see [Enforce VPC encryption in
    # transit](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-encryption-controls.html)
    # in the *Amazon VPC User Guide*.
    query_operation create_vpc_encryption_control, "CreateVpcEncryptionControl", ::AWS::EC2::CreateVpcEncryptionControlRequest, ::AWS::EC2::CreateVpcEncryptionControlResponse, ec2: true

    # Creates a VPC endpoint. A VPC endpoint provides a private connection
    # between the specified VPC and the specified endpoint service. You can
    # use an endpoint service provided by Amazon Web Services, an Amazon Web
    # Services Marketplace Partner, or another Amazon Web Services account.
    # For more information, see the [Amazon Web Services PrivateLink User
    # Guide](https://docs.aws.amazon.com/vpc/latest/privatelink/).
    query_operation create_vpc_endpoint, "CreateVpcEndpoint", ::AWS::EC2::CreateVpcEndpointRequest, ::AWS::EC2::CreateVpcEndpointResponse, ec2: true

    # Creates a connection notification for a specified VPC endpoint or VPC
    # endpoint service. A connection notification notifies you of specific
    # endpoint events. You must create an SNS topic to receive
    # notifications. For more information, see [Creating an Amazon SNS
    # topic](https://docs.aws.amazon.com/sns/latest/dg/CreateTopic.html) in
    # the *Amazon SNS Developer Guide*.
    #
    # You can create a connection notification for interface endpoints only.
    query_operation create_vpc_endpoint_connection_notification, "CreateVpcEndpointConnectionNotification", ::AWS::EC2::CreateVpcEndpointConnectionNotificationRequest, ::AWS::EC2::CreateVpcEndpointConnectionNotificationResponse, ec2: true

    # Creates a VPC endpoint service to which service consumers (Amazon Web
    # Services accounts, users, and IAM roles) can connect.
    #
    # Before you create an endpoint service, you must create one of the
    # following for your service:
    #
    # - A [Network Load
    #   Balancer](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/).
    #   Service consumers connect to your service using an interface
    #   endpoint.
    # - A [Gateway Load
    #   Balancer](https://docs.aws.amazon.com/elasticloadbalancing/latest/gateway/).
    #   Service consumers connect to your service using a Gateway Load
    #   Balancer endpoint.
    #
    # If you set the private DNS name, you must prove that you own the
    # private DNS domain name.
    #
    # For more information, see the [Amazon Web Services PrivateLink
    # Guide](https://docs.aws.amazon.com/vpc/latest/privatelink/).
    query_operation create_vpc_endpoint_service_configuration, "CreateVpcEndpointServiceConfiguration", ::AWS::EC2::CreateVpcEndpointServiceConfigurationRequest, ::AWS::EC2::CreateVpcEndpointServiceConfigurationResponse, ec2: true

    # Requests a VPC peering connection between two VPCs: a requester VPC
    # that you own and 		 an accepter VPC with which to create the
    # connection. The accepter VPC can belong to 		 another Amazon Web
    # Services account and can be in a different Region to the requester
    # VPC. The requester VPC and accepter VPC cannot have overlapping CIDR
    # blocks.
    #
    # **Note:**
    #
    # Limitations and rules apply to a VPC peering connection. For more
    # information, see the [VPC peering
    # limitations](https://docs.aws.amazon.com/vpc/latest/peering/vpc-peering-basics.html#vpc-peering-limitations)
    # in the *VPC Peering Guide*.
    #
    # The owner of the accepter VPC must accept the peering request to
    # activate the peering connection. The VPC peering connection request
    # expires after 7 days, after which it cannot be accepted or rejected.
    #
    # Multipath resilience replicates the traffic of an inter-Region VPC
    # peering connection across multiple network paths.
    #
    # If you create a VPC peering connection request between VPCs with
    # overlapping CIDR blocks, the VPC peering connection has a status of
    # `failed`.
    query_operation create_vpc_peering_connection, "CreateVpcPeeringConnection", ::AWS::EC2::CreateVpcPeeringConnectionRequest, ::AWS::EC2::CreateVpcPeeringConnectionResponse, ec2: true

    # Creates a VPN concentrator that aggregates multiple VPN connections to
    # a transit gateway.
    query_operation create_vpn_concentrator, "CreateVpnConcentrator", ::AWS::EC2::CreateVpnConcentratorRequest, ::AWS::EC2::CreateVpnConcentratorResponse, ec2: true

    # Creates a VPN connection between an existing virtual private gateway
    # or transit gateway and a customer gateway. The supported connection
    # type is `ipsec.1`.
    #
    # The response includes information that you need to give to your
    # network administrator to configure your customer gateway.
    #
    # **Important:**
    #
    # We strongly recommend that you use HTTPS when calling this operation
    # because the response contains sensitive cryptographic information for
    # configuring your customer gateway device.
    #
    # If you decide to shut down your VPN connection for any reason and
    # later create a new VPN connection, you must reconfigure your customer
    # gateway with the new information returned from this call.
    #
    # This is an idempotent operation. If you perform the operation more
    # than once, Amazon EC2 doesn't return an error.
    #
    # For more information, see [Amazon Web Services Site-to-Site
    # VPN](https://docs.aws.amazon.com/vpn/latest/s2svpn/VPC_VPN.html) in
    # the *Amazon Web Services Site-to-Site VPN User Guide*.
    query_operation create_vpn_connection, "CreateVpnConnection", ::AWS::EC2::CreateVpnConnectionRequest, ::AWS::EC2::CreateVpnConnectionResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Creates a static route associated with a VPN connection between an
    # existing virtual private gateway and a VPN customer gateway. The
    # static route allows traffic to be routed from the virtual private
    # gateway to the VPN customer gateway.
    #
    # For more information, see [Amazon Web Services Site-to-Site
    # VPN](https://docs.aws.amazon.com/vpn/latest/s2svpn/VPC_VPN.html) in
    # the *Amazon Web Services Site-to-Site VPN User Guide*.
    query_operation create_vpn_connection_route, "CreateVpnConnectionRoute", ::AWS::EC2::CreateVpnConnectionRouteRequest, nil, return_type: Nil, ec2: true

    # Creates a virtual private gateway. A virtual private gateway is the
    # endpoint on the VPC side of your VPN connection. You can create a
    # virtual private gateway before creating the VPC itself.
    #
    # For more information, see [Amazon Web Services Site-to-Site
    # VPN](https://docs.aws.amazon.com/vpn/latest/s2svpn/VPC_VPN.html) in
    # the *Amazon Web Services Site-to-Site VPN User Guide*.
    query_operation create_vpn_gateway, "CreateVpnGateway", ::AWS::EC2::CreateVpnGatewayRequest, ::AWS::EC2::CreateVpnGatewayResponse, ec2: true

    # Deletes an application status check. The following rules apply:
    #
    # - Deleting a check automatically removes all of its associations.
    # - Use `DescribeApplicationStatusChecks` to view existing checks before
    #   deleting.
    query_operation delete_application_status_check, "DeleteApplicationStatusCheck", ::AWS::EC2::DeleteApplicationStatusCheckRequest, ::AWS::EC2::DeleteApplicationStatusCheckResponse, ec2: true,
      idempotency_token: true

    # Deletes an existing Capacity Manager data export configuration. This
    # stops future scheduled exports but does not delete previously exported
    # files from S3.
    query_operation delete_capacity_manager_data_export, "DeleteCapacityManagerDataExport", ::AWS::EC2::DeleteCapacityManagerDataExportRequest, ::AWS::EC2::DeleteCapacityManagerDataExportResponse, ec2: true

    # Deletes a carrier gateway.
    #
    # **Important:**
    #
    # If you do not delete the route that contains the carrier gateway as
    # the Target, the route is a blackhole route. For information about how
    # to delete a route, see
    # [DeleteRoute](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DeleteRoute.html).
    query_operation delete_carrier_gateway, "DeleteCarrierGateway", ::AWS::EC2::DeleteCarrierGatewayRequest, ::AWS::EC2::DeleteCarrierGatewayResponse, ec2: true

    # Deletes the specified Client VPN endpoint. You must disassociate all
    # target networks before you 			can delete a Client VPN endpoint.
    query_operation delete_client_vpn_endpoint, "DeleteClientVpnEndpoint", ::AWS::EC2::DeleteClientVpnEndpointRequest, ::AWS::EC2::DeleteClientVpnEndpointResponse, ec2: true

    # Deletes the authorization policy for a Client VPN endpoint.
    query_operation delete_client_vpn_endpoint_authorization_policy, "DeleteClientVpnEndpointAuthorizationPolicy", ::AWS::EC2::DeleteClientVpnEndpointAuthorizationPolicyRequest, ::AWS::EC2::DeleteClientVpnEndpointAuthorizationPolicyResponse, ec2: true

    # Deletes a route from a Client VPN endpoint. You can only delete routes
    # that you manually added using 			the **CreateClientVpnRoute** action.
    # You cannot delete routes that were 			automatically added when
    # associating a subnet. To remove routes that have been automatically
    # added, 			disassociate the target subnet from the Client VPN endpoint.
    query_operation delete_client_vpn_route, "DeleteClientVpnRoute", ::AWS::EC2::DeleteClientVpnRouteRequest, ::AWS::EC2::DeleteClientVpnRouteResponse, ec2: true

    # Deletes a range of customer-owned IP addresses.
    query_operation delete_coip_cidr, "DeleteCoipCidr", ::AWS::EC2::DeleteCoipCidrRequest, ::AWS::EC2::DeleteCoipCidrResponse, ec2: true

    # Deletes a pool of customer-owned IP (CoIP) addresses.
    query_operation delete_coip_pool, "DeleteCoipPool", ::AWS::EC2::DeleteCoipPoolRequest, ::AWS::EC2::DeleteCoipPoolResponse, ec2: true

    # Deletes the specified customer gateway. You must delete the VPN
    # connection before you can delete the customer gateway.
    query_operation delete_customer_gateway, "DeleteCustomerGateway", ::AWS::EC2::DeleteCustomerGatewayRequest, nil, return_type: Nil, ec2: true

    # Deletes the specified set of DHCP options. You must disassociate the
    # set of DHCP options before you can delete it. You can disassociate the
    # set of DHCP options by associating either a new set of options or the
    # default set of options with the VPC.
    query_operation delete_dhcp_options, "DeleteDhcpOptions", ::AWS::EC2::DeleteDhcpOptionsRequest, nil, return_type: Nil, ec2: true

    # Deletes an egress-only internet gateway.
    query_operation delete_egress_only_internet_gateway, "DeleteEgressOnlyInternetGateway", ::AWS::EC2::DeleteEgressOnlyInternetGatewayRequest, ::AWS::EC2::DeleteEgressOnlyInternetGatewayResponse, ec2: true

    # Deletes the specified EC2 Fleet request.
    #
    # After you delete an EC2 Fleet request, it launches no new instances.
    #
    # You must also specify whether a deleted EC2 Fleet request should
    # terminate its instances. If you choose to terminate the instances, the
    # EC2 Fleet request enters the `deleted_terminating` state. Otherwise,
    # it enters the `deleted_running` state, and the instances continue to
    # run until they are interrupted or you terminate them manually.
    #
    # A deleted `instant` fleet with running instances is not supported.
    # When you delete an `instant` fleet, Amazon EC2 automatically
    # terminates all its instances. For fleets with more than 1000
    # instances, the deletion request might fail. If your fleet has more
    # than 1000 instances, first terminate most of the instances manually,
    # leaving 1000 or fewer. Then delete the fleet, and the remaining
    # instances will be terminated automatically.
    #
    # **Important:**
    #
    # **Terminating an instance is permanent and irreversible.**
    #
    # After you terminate an instance, you can no longer connect to it, and
    # it can't be recovered. All attached Amazon EBS volumes that are
    # configured to be deleted on termination are also permanently deleted
    # and can't be recovered. All data stored on instance store volumes is
    # permanently lost. For more information, see [How instance termination
    # works](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/how-ec2-instance-termination-works.html).
    #
    # Before you terminate an instance, ensure that you have backed up all
    # data that you need to retain after the termination to persistent
    # storage.
    #
    # **Restrictions**
    #
    # - You can delete up to 25 fleets of type `instant` in a single
    #   request.
    # - You can delete up to 100 fleets of type `maintain` or `request` in a
    #   single request.
    # - You can delete up to 125 fleets in a single request, provided you do
    #   not exceed the quota for each fleet type, as specified above.
    # - If you exceed the specified number of fleets to delete, no fleets
    #   are deleted.
    #
    # For more information, see [Delete an EC2 Fleet request and the
    # instances in the
    # fleet](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/delete-fleet.html)
    # in the *Amazon EC2 User Guide*.
    query_operation delete_fleets, "DeleteFleets", ::AWS::EC2::DeleteFleetsRequest, ::AWS::EC2::DeleteFleetsResponse, ec2: true

    # Deletes one or more flow logs.
    query_operation delete_flow_logs, "DeleteFlowLogs", ::AWS::EC2::DeleteFlowLogsRequest, ::AWS::EC2::DeleteFlowLogsResponse, ec2: true

    # Deletes the specified Amazon FPGA Image (AFI).
    query_operation delete_fpga_image, "DeleteFpgaImage", ::AWS::EC2::DeleteFpgaImageRequest, ::AWS::EC2::DeleteFpgaImageResponse, ec2: true

    # Deletes the specified image usage report.
    #
    # For more information, see [View your AMI
    # usage](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/your-ec2-ami-usage.html)
    # in the *Amazon EC2 User Guide*.
    query_operation delete_image_usage_report, "DeleteImageUsageReport", ::AWS::EC2::DeleteImageUsageReportRequest, ::AWS::EC2::DeleteImageUsageReportResponse, ec2: true

    # Deletes the specified EC2 Instance Connect Endpoint.
    query_operation delete_instance_connect_endpoint, "DeleteInstanceConnectEndpoint", ::AWS::EC2::DeleteInstanceConnectEndpointRequest, ::AWS::EC2::DeleteInstanceConnectEndpointResponse, ec2: true

    # Deletes the specified event window.
    #
    # For more information, see [Define event windows for scheduled
    # events](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/event-windows.html)
    # in the *Amazon EC2 User Guide*.
    query_operation delete_instance_event_window, "DeleteInstanceEventWindow", ::AWS::EC2::DeleteInstanceEventWindowRequest, ::AWS::EC2::DeleteInstanceEventWindowResponse, ec2: true

    # Deletes the specified internet gateway. You must detach the internet
    # gateway from the 			VPC before you can delete it.
    query_operation delete_internet_gateway, "DeleteInternetGateway", ::AWS::EC2::DeleteInternetGatewayRequest, nil, return_type: Nil, ec2: true

    # Delete an IPAM. Deleting an IPAM removes all monitored data associated
    # with the IPAM including the historical data for CIDRs.
    #
    # For more information, see [Delete an
    # IPAM](https://docs.aws.amazon.com/vpc/latest/ipam/delete-ipam.html) in
    # the *Amazon VPC IPAM User Guide*.
    query_operation delete_ipam, "DeleteIpam", ::AWS::EC2::DeleteIpamRequest, ::AWS::EC2::DeleteIpamResponse, ec2: true

    # Delete a verification token.
    #
    # A verification token is an Amazon Web Services-generated random value
    # that you can use to prove ownership of an external resource. For
    # example, you can use a verification token to validate that you control
    # a public IP address range when you bring an IP address range to Amazon
    # Web Services (BYOIP).
    query_operation delete_ipam_external_resource_verification_token, "DeleteIpamExternalResourceVerificationToken", ::AWS::EC2::DeleteIpamExternalResourceVerificationTokenRequest, ::AWS::EC2::DeleteIpamExternalResourceVerificationTokenResponse, ec2: true

    # Deletes an IPAM internet registry association. Before deleting, you
    # must remove all routing policy registrations associated with the
    # internet registry.
    query_operation delete_ipam_internet_registry_association, "DeleteIpamInternetRegistryAssociation", ::AWS::EC2::DeleteIpamInternetRegistryAssociationRequest, ::AWS::EC2::DeleteIpamInternetRegistryAssociationResponse, ec2: true

    # Deletes an IPAM policy.
    #
    # An IPAM policy is a set of rules that define how public IPv4 addresses
    # from IPAM pools are allocated to Amazon Web Services resources. Each
    # rule maps an Amazon Web Services service to IPAM pools that the
    # service will use to get IP addresses. A single policy can have
    # multiple rules and be applied to multiple Amazon Web Services Regions.
    # If the IPAM pool run out of addresses then the services fallback to
    # Amazon-provided IP addresses. A policy can be applied to an individual
    # Amazon Web Services account or an entity within Amazon Web Services
    # Organizations.
    query_operation delete_ipam_policy, "DeleteIpamPolicy", ::AWS::EC2::DeleteIpamPolicyRequest, ::AWS::EC2::DeleteIpamPolicyResponse, ec2: true

    # Delete an IPAM pool.
    #
    # **Note:**
    #
    # You cannot delete an IPAM pool if there are allocations in it or CIDRs
    # provisioned to it. To release allocations, see
    # [ReleaseIpamPoolAllocation](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_ReleaseIpamPoolAllocation.html).
    # To deprovision pool CIDRs, see
    # [DeprovisionIpamPoolCidr](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DeprovisionIpamPoolCidr.html).
    #
    # For more information, see [Delete a
    # pool](https://docs.aws.amazon.com/vpc/latest/ipam/delete-pool-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation delete_ipam_pool, "DeleteIpamPool", ::AWS::EC2::DeleteIpamPoolRequest, ::AWS::EC2::DeleteIpamPoolResponse, ec2: true

    # Deletes an IPAM prefix list resolver. Before deleting a resolver, you
    # must first delete all resolver targets associated with it.
    query_operation delete_ipam_prefix_list_resolver, "DeleteIpamPrefixListResolver", ::AWS::EC2::DeleteIpamPrefixListResolverRequest, ::AWS::EC2::DeleteIpamPrefixListResolverResponse, ec2: true

    # Deletes an IPAM prefix list resolver target. This removes the
    # association between the resolver and the managed prefix list, stopping
    # automatic CIDR synchronization.
    #
    # For more information about IPAM prefix list resolver, see [Automate
    # prefix list updates with
    # IPAM](https://docs.aws.amazon.com/vpc/latest/ipam/automate-prefix-list-updates.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation delete_ipam_prefix_list_resolver_target, "DeleteIpamPrefixListResolverTarget", ::AWS::EC2::DeleteIpamPrefixListResolverTargetRequest, ::AWS::EC2::DeleteIpamPrefixListResolverTargetResponse, ec2: true

    # Deletes an IPAM resource discovery. A resource discovery is an IPAM
    # component that enables IPAM to manage and monitor resources that
    # belong to the owning account.
    query_operation delete_ipam_resource_discovery, "DeleteIpamResourceDiscovery", ::AWS::EC2::DeleteIpamResourceDiscoveryRequest, ::AWS::EC2::DeleteIpamResourceDiscoveryResponse, ec2: true

    # Deletes a routing policy registration for a specified CIDR prefix.
    query_operation delete_ipam_routing_policy_registration, "DeleteIpamRoutingPolicyRegistration", ::AWS::EC2::DeleteIpamRoutingPolicyRegistrationRequest, ::AWS::EC2::DeleteIpamRoutingPolicyRegistrationResponse, ec2: true,
      idempotency_token: true

    # Delete the scope for an IPAM. You cannot delete the default scopes.
    #
    # For more information, see [Delete a
    # scope](https://docs.aws.amazon.com/vpc/latest/ipam/delete-scope-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation delete_ipam_scope, "DeleteIpamScope", ::AWS::EC2::DeleteIpamScopeRequest, ::AWS::EC2::DeleteIpamScopeResponse, ec2: true

    # Deletes the specified key pair, by removing the public key from Amazon
    # EC2.
    query_operation delete_key_pair, "DeleteKeyPair", ::AWS::EC2::DeleteKeyPairRequest, ::AWS::EC2::DeleteKeyPairResponse, ec2: true

    # Deletes a launch template. Deleting a launch template deletes all of
    # its versions.
    query_operation delete_launch_template, "DeleteLaunchTemplate", ::AWS::EC2::DeleteLaunchTemplateRequest, ::AWS::EC2::DeleteLaunchTemplateResponse, ec2: true

    # Deletes one or more versions of a launch template.
    #
    # You can't delete the default version of a launch template; you must
    # first assign a different version as the default. If the default
    # version is the only version for the launch template, you must delete
    # the entire launch template using DeleteLaunchTemplate.
    #
    # You can delete up to 200 launch template versions in a single request.
    # To delete more than 200 versions in a single request, use
    # DeleteLaunchTemplate, which deletes the launch template and all of its
    # versions.
    #
    # For more information, see [Delete a launch template
    # version](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/delete-launch-template.html#delete-launch-template-version)
    # in the *Amazon EC2 User Guide*.
    query_operation delete_launch_template_versions, "DeleteLaunchTemplateVersions", ::AWS::EC2::DeleteLaunchTemplateVersionsRequest, ::AWS::EC2::DeleteLaunchTemplateVersionsResponse, ec2: true

    # Deletes the specified route from the specified local gateway route
    # table.
    query_operation delete_local_gateway_route, "DeleteLocalGatewayRoute", ::AWS::EC2::DeleteLocalGatewayRouteRequest, ::AWS::EC2::DeleteLocalGatewayRouteResponse, ec2: true

    # Deletes a local gateway route table.
    query_operation delete_local_gateway_route_table, "DeleteLocalGatewayRouteTable", ::AWS::EC2::DeleteLocalGatewayRouteTableRequest, ::AWS::EC2::DeleteLocalGatewayRouteTableResponse, ec2: true

    # Deletes a local gateway route table virtual interface group
    # association.
    query_operation delete_local_gateway_route_table_virtual_interface_group_association, "DeleteLocalGatewayRouteTableVirtualInterfaceGroupAssociation", ::AWS::EC2::DeleteLocalGatewayRouteTableVirtualInterfaceGroupAssociationRequest, ::AWS::EC2::DeleteLocalGatewayRouteTableVirtualInterfaceGroupAssociationResponse, ec2: true

    # Deletes the specified association between a VPC and local gateway
    # route table.
    query_operation delete_local_gateway_route_table_vpc_association, "DeleteLocalGatewayRouteTableVpcAssociation", ::AWS::EC2::DeleteLocalGatewayRouteTableVpcAssociationRequest, ::AWS::EC2::DeleteLocalGatewayRouteTableVpcAssociationResponse, ec2: true

    # Deletes the specified local gateway virtual interface.
    query_operation delete_local_gateway_virtual_interface, "DeleteLocalGatewayVirtualInterface", ::AWS::EC2::DeleteLocalGatewayVirtualInterfaceRequest, ::AWS::EC2::DeleteLocalGatewayVirtualInterfaceResponse, ec2: true

    # Delete the specified local gateway interface group.
    query_operation delete_local_gateway_virtual_interface_group, "DeleteLocalGatewayVirtualInterfaceGroup", ::AWS::EC2::DeleteLocalGatewayVirtualInterfaceGroupRequest, ::AWS::EC2::DeleteLocalGatewayVirtualInterfaceGroupResponse, ec2: true

    # Deletes the specified managed prefix list. You must first remove all
    # references to the prefix list in your resources.
    query_operation delete_managed_prefix_list, "DeleteManagedPrefixList", ::AWS::EC2::DeleteManagedPrefixListRequest, ::AWS::EC2::DeleteManagedPrefixListResponse, ec2: true

    # Deletes the specified metric category. Associations between the metric
    # category and your instances are removed asynchronously.
    #
    # For more information, see [Use metric categories for additional
    # metrics](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/manage-detailed-monitoring.html#detailed-monitoring-metric-categories)
    # in the *Amazon EC2 User Guide*.
    query_operation delete_metric_category, "DeleteMetricCategory", ::AWS::EC2::DeleteMetricCategoryRequest, ::AWS::EC2::DeleteMetricCategoryResponse, ec2: true

    # Deletes the specified NAT gateway. Deleting a public NAT gateway
    # disassociates its Elastic IP address, but does not release the address
    # from your account. Deleting a NAT gateway does not delete any NAT
    # gateway routes in your route tables.
    query_operation delete_nat_gateway, "DeleteNatGateway", ::AWS::EC2::DeleteNatGatewayRequest, ::AWS::EC2::DeleteNatGatewayResponse, ec2: true

    # Deletes the specified network ACL. You can't delete the ACL if it's
    # associated with any subnets. You can't delete the default network ACL.
    query_operation delete_network_acl, "DeleteNetworkAcl", ::AWS::EC2::DeleteNetworkAclRequest, nil, return_type: Nil, ec2: true

    # Deletes the specified ingress or egress entry (rule) from the
    # specified network ACL.
    query_operation delete_network_acl_entry, "DeleteNetworkAclEntry", ::AWS::EC2::DeleteNetworkAclEntryRequest, nil, return_type: Nil, ec2: true

    # Deletes one or more flex cost allocation policies.
    query_operation delete_networking_flex_cost_allocation_policies, "DeleteNetworkingFlexCostAllocationPolicies", ::AWS::EC2::DeleteNetworkingFlexCostAllocationPoliciesRequest, ::AWS::EC2::DeleteNetworkingFlexCostAllocationPoliciesResponse, ec2: true

    # Deletes the specified Network Access Scope.
    query_operation delete_network_insights_access_scope, "DeleteNetworkInsightsAccessScope", ::AWS::EC2::DeleteNetworkInsightsAccessScopeRequest, ::AWS::EC2::DeleteNetworkInsightsAccessScopeResponse, ec2: true

    # Deletes the specified Network Access Scope analysis.
    query_operation delete_network_insights_access_scope_analysis, "DeleteNetworkInsightsAccessScopeAnalysis", ::AWS::EC2::DeleteNetworkInsightsAccessScopeAnalysisRequest, ::AWS::EC2::DeleteNetworkInsightsAccessScopeAnalysisResponse, ec2: true

    # Deletes the specified network insights analysis.
    query_operation delete_network_insights_analysis, "DeleteNetworkInsightsAnalysis", ::AWS::EC2::DeleteNetworkInsightsAnalysisRequest, ::AWS::EC2::DeleteNetworkInsightsAnalysisResponse, ec2: true

    # Deletes the specified path.
    query_operation delete_network_insights_path, "DeleteNetworkInsightsPath", ::AWS::EC2::DeleteNetworkInsightsPathRequest, ::AWS::EC2::DeleteNetworkInsightsPathResponse, ec2: true

    # Deletes the specified network interface. You must detach the network
    # interface before you can delete it.
    query_operation delete_network_interface, "DeleteNetworkInterface", ::AWS::EC2::DeleteNetworkInterfaceRequest, nil, return_type: Nil, ec2: true

    # Deletes a permission for a network interface. By default, you cannot
    # delete the permission if the account for which you're removing the
    # permission has attached the network interface to an instance. However,
    # you can force delete the permission, regardless of any attachment.
    query_operation delete_network_interface_permission, "DeleteNetworkInterfacePermission", ::AWS::EC2::DeleteNetworkInterfacePermissionRequest, ::AWS::EC2::DeleteNetworkInterfacePermissionResponse, ec2: true

    # Deletes the specified placement group. You must terminate all
    # instances in the placement group before you can delete the placement
    # group. You cannot delete a placement group that is a parent of a
    # cluster placement group. Delete the cluster placement groups first.
    # For more information, see [Placement
    # groups](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/placement-groups.html)
    # in the *Amazon EC2 User Guide*.
    query_operation delete_placement_group, "DeletePlacementGroup", ::AWS::EC2::DeletePlacementGroupRequest, nil, return_type: Nil, ec2: true

    # Delete a public IPv4 pool. A public IPv4 pool is an EC2 IP address
    # pool required for the public IPv4 CIDRs that you own and bring to
    # Amazon Web Services to manage with IPAM. IPv6 addresses you bring to
    # Amazon Web Services, however, use IPAM pools only.
    query_operation delete_public_ipv4_pool, "DeletePublicIpv4Pool", ::AWS::EC2::DeletePublicIpv4PoolRequest, ::AWS::EC2::DeletePublicIpv4PoolResponse, ec2: true

    # Deletes the queued purchases for the specified Reserved Instances.
    query_operation delete_queued_reserved_instances, "DeleteQueuedReservedInstances", ::AWS::EC2::DeleteQueuedReservedInstancesRequest, ::AWS::EC2::DeleteQueuedReservedInstancesResponse, ec2: true

    # Deletes the specified route from the specified route table.
    query_operation delete_route, "DeleteRoute", ::AWS::EC2::DeleteRouteRequest, nil, return_type: Nil, ec2: true

    # Deletes the specified route server.
    #
    # Amazon VPC Route Server simplifies routing for traffic between
    # workloads that are deployed within a VPC and its internet gateways.
    # With this feature, VPC Route Server dynamically updates VPC and
    # internet gateway route tables with your preferred IPv4 or IPv6 routes
    # to achieve routing fault tolerance for those workloads. This enables
    # you to automatically reroute traffic within a VPC, which increases the
    # manageability of VPC routing and interoperability with third-party
    # workloads.
    #
    # Route server supports the follow route table types:
    #
    # - VPC route tables not associated with subnets
    # - Subnet route tables
    # - Internet gateway route tables
    #
    # Route server does not support route tables associated with virtual
    # private gateways. To propagate routes into a transit gateway route
    # table, use [Transit Gateway
    # Connect](https://docs.aws.amazon.com/vpc/latest/tgw/tgw-connect.html).
    #
    # For more information see [Dynamic routing in your VPC with VPC Route
    # Server](https://docs.aws.amazon.com/vpc/latest/userguide/dynamic-routing-route-server.html)
    # in the *Amazon VPC User Guide*.
    query_operation delete_route_server, "DeleteRouteServer", ::AWS::EC2::DeleteRouteServerRequest, ::AWS::EC2::DeleteRouteServerResponse, ec2: true

    # Deletes the specified route server endpoint.
    #
    # A route server endpoint is an Amazon Web Services-managed component
    # inside a subnet that facilitates [BGP (Border Gateway
    # Protocol)](https://en.wikipedia.org/wiki/Border_Gateway_Protocol)
    # connections between your route server and your BGP peers.
    query_operation delete_route_server_endpoint, "DeleteRouteServerEndpoint", ::AWS::EC2::DeleteRouteServerEndpointRequest, ::AWS::EC2::DeleteRouteServerEndpointResponse, ec2: true

    # Deletes the specified BGP peer from a route server.
    #
    # A route server peer is a session between a route server endpoint and
    # the device deployed in Amazon Web Services (such as a firewall
    # appliance or other network security function running on an EC2
    # instance). The device must meet these requirements:
    #
    # - Have an elastic network interface in the VPC
    # - Support BGP (Border Gateway Protocol)
    # - Can initiate BGP sessions
    query_operation delete_route_server_peer, "DeleteRouteServerPeer", ::AWS::EC2::DeleteRouteServerPeerRequest, ::AWS::EC2::DeleteRouteServerPeerResponse, ec2: true

    # Deletes the specified route table. You must disassociate the route
    # table from any subnets before you can delete it. You can't delete the
    # main route table.
    query_operation delete_route_table, "DeleteRouteTable", ::AWS::EC2::DeleteRouteTableRequest, nil, return_type: Nil, ec2: true

    # Deletes a secondary network. You must delete all secondary subnets,
    # virtual edge network gateways, and secondary network ACLs in the
    # secondary network before you can delete the secondary network.
    query_operation delete_secondary_network, "DeleteSecondaryNetwork", ::AWS::EC2::DeleteSecondaryNetworkRequest, ::AWS::EC2::DeleteSecondaryNetworkResponse, ec2: true,
      idempotency_token: true

    # Deletes a secondary network ACL. You must delete all associations for
    # the secondary network ACL before you can delete it. You don't need to
    # delete its entries first.
    query_operation delete_secondary_network_acl, "DeleteSecondaryNetworkAcl", ::AWS::EC2::DeleteSecondaryNetworkAclRequest, ::AWS::EC2::DeleteSecondaryNetworkAclResponse, ec2: true,
      idempotency_token: true

    # Deletes an association between a secondary network ACL and a secondary
    # subnet.
    #
    # A secondary subnet that isn't associated with a secondary network ACL
    # denies all inbound and outbound traffic.
    query_operation delete_secondary_network_acl_association, "DeleteSecondaryNetworkAclAssociation", ::AWS::EC2::DeleteSecondaryNetworkAclAssociationRequest, ::AWS::EC2::DeleteSecondaryNetworkAclAssociationResponse, ec2: true,
      idempotency_token: true

    # Deletes one or more entries from a secondary network ACL.
    #
    # You identify each entry by its direction and rule number.
    query_operation delete_secondary_network_acl_entries, "DeleteSecondaryNetworkAclEntries", ::AWS::EC2::DeleteSecondaryNetworkAclEntriesRequest, ::AWS::EC2::DeleteSecondaryNetworkAclEntriesResponse, ec2: true

    # Deletes a secondary subnet. A secondary subnet must not contain any
    # secondary interfaces prior to deletion.
    #
    # A `virtual-edge` secondary subnet also must not have a route table
    # association, route server peers, or a secondary network ACL
    # association prior to deletion.
    query_operation delete_secondary_subnet, "DeleteSecondarySubnet", ::AWS::EC2::DeleteSecondarySubnetRequest, ::AWS::EC2::DeleteSecondarySubnetResponse, ec2: true,
      idempotency_token: true

    # Deletes a security group.
    #
    # If you attempt to delete a security group that is associated with an
    # instance or network interface, is 			 referenced by another security
    # group in the same VPC, or has a VPC association, the operation fails
    # with 				`DependencyViolation`.
    query_operation delete_security_group, "DeleteSecurityGroup", ::AWS::EC2::DeleteSecurityGroupRequest, ::AWS::EC2::DeleteSecurityGroupResponse, ec2: true

    # Deletes the specified snapshot.
    #
    # When you make periodic snapshots of a volume, the snapshots are
    # incremental, and only the blocks on the device that have changed since
    # your last snapshot are saved in the new snapshot. When you delete a
    # snapshot, only the data not needed for any other snapshot is removed.
    # So regardless of which prior snapshots have been deleted, all active
    # snapshots will have access to all the information needed to restore
    # the volume.
    #
    # You cannot delete a snapshot of the root device of an EBS volume used
    # by a registered AMI. You must first deregister the AMI before you can
    # delete the snapshot.
    #
    # For more information, see [Delete an Amazon EBS
    # snapshot](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-deleting-snapshot.html)
    # in the *Amazon EBS User Guide*.
    query_operation delete_snapshot, "DeleteSnapshot", ::AWS::EC2::DeleteSnapshotRequest, nil, return_type: Nil, ec2: true

    # Deletes the data feed for Spot Instances.
    query_operation delete_spot_datafeed_subscription, "DeleteSpotDatafeedSubscription", ::AWS::EC2::DeleteSpotDatafeedSubscriptionRequest, nil, return_type: Nil, ec2: true

    # Deletes the specified subnet. You must terminate all running instances
    # in the subnet before you can delete the subnet.
    query_operation delete_subnet, "DeleteSubnet", ::AWS::EC2::DeleteSubnetRequest, nil, return_type: Nil, ec2: true

    # Deletes a subnet CIDR reservation.
    query_operation delete_subnet_cidr_reservation, "DeleteSubnetCidrReservation", ::AWS::EC2::DeleteSubnetCidrReservationRequest, ::AWS::EC2::DeleteSubnetCidrReservationResponse, ec2: true

    # Deletes the specified set of tags from the specified set of resources.
    #
    # To list the current tags, use DescribeTags. For more information about
    # tags, see [Tag your Amazon EC2
    # resources](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_Tags.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    query_operation delete_tags, "DeleteTags", ::AWS::EC2::DeleteTagsRequest, nil, return_type: Nil, ec2: true

    # Deletes the specified Traffic Mirror filter.
    #
    # You cannot delete a Traffic Mirror filter that is in use by a Traffic
    # Mirror session.
    query_operation delete_traffic_mirror_filter, "DeleteTrafficMirrorFilter", ::AWS::EC2::DeleteTrafficMirrorFilterRequest, ::AWS::EC2::DeleteTrafficMirrorFilterResponse, ec2: true

    # Deletes the specified Traffic Mirror rule.
    query_operation delete_traffic_mirror_filter_rule, "DeleteTrafficMirrorFilterRule", ::AWS::EC2::DeleteTrafficMirrorFilterRuleRequest, ::AWS::EC2::DeleteTrafficMirrorFilterRuleResponse, ec2: true

    # Deletes the specified Traffic Mirror session.
    query_operation delete_traffic_mirror_session, "DeleteTrafficMirrorSession", ::AWS::EC2::DeleteTrafficMirrorSessionRequest, ::AWS::EC2::DeleteTrafficMirrorSessionResponse, ec2: true

    # Deletes the specified Traffic Mirror target.
    #
    # You cannot delete a Traffic Mirror target that is in use by a Traffic
    # Mirror session.
    query_operation delete_traffic_mirror_target, "DeleteTrafficMirrorTarget", ::AWS::EC2::DeleteTrafficMirrorTargetRequest, ::AWS::EC2::DeleteTrafficMirrorTargetResponse, ec2: true

    # Deletes the specified transit gateway.
    query_operation delete_transit_gateway, "DeleteTransitGateway", ::AWS::EC2::DeleteTransitGatewayRequest, ::AWS::EC2::DeleteTransitGatewayResponse, ec2: true

    # Deletes a Transit Gateway attachment for a Client VPN endpoint. The
    # Transit Gateway owner can delete the attachment to remove the
    # association between the Client VPN endpoint and the Transit Gateway.
    query_operation delete_transit_gateway_client_vpn_attachment, "DeleteTransitGatewayClientVpnAttachment", ::AWS::EC2::DeleteTransitGatewayClientVpnAttachmentRequest, ::AWS::EC2::DeleteTransitGatewayClientVpnAttachmentResponse, ec2: true

    # Deletes the specified Connect attachment. You must first delete any
    # Connect peers for the attachment.
    query_operation delete_transit_gateway_connect, "DeleteTransitGatewayConnect", ::AWS::EC2::DeleteTransitGatewayConnectRequest, ::AWS::EC2::DeleteTransitGatewayConnectResponse, ec2: true

    # Deletes the specified Connect peer.
    query_operation delete_transit_gateway_connect_peer, "DeleteTransitGatewayConnectPeer", ::AWS::EC2::DeleteTransitGatewayConnectPeerRequest, ::AWS::EC2::DeleteTransitGatewayConnectPeerResponse, ec2: true

    # Deletes a transit gateway metering policy.
    query_operation delete_transit_gateway_metering_policy, "DeleteTransitGatewayMeteringPolicy", ::AWS::EC2::DeleteTransitGatewayMeteringPolicyRequest, ::AWS::EC2::DeleteTransitGatewayMeteringPolicyResponse, ec2: true

    # Deletes an entry from a transit gateway metering policy.
    query_operation delete_transit_gateway_metering_policy_entry, "DeleteTransitGatewayMeteringPolicyEntry", ::AWS::EC2::DeleteTransitGatewayMeteringPolicyEntryRequest, ::AWS::EC2::DeleteTransitGatewayMeteringPolicyEntryResponse, ec2: true

    # Deletes the specified transit gateway multicast domain.
    query_operation delete_transit_gateway_multicast_domain, "DeleteTransitGatewayMulticastDomain", ::AWS::EC2::DeleteTransitGatewayMulticastDomainRequest, ::AWS::EC2::DeleteTransitGatewayMulticastDomainResponse, ec2: true

    # Deletes the specified network function attachment. The attachment must
    # be in the `available` or `pendingAcceptance` state.
    query_operation delete_transit_gateway_network_function_attachment, "DeleteTransitGatewayNetworkFunctionAttachment", ::AWS::EC2::DeleteTransitGatewayNetworkFunctionAttachmentRequest, ::AWS::EC2::DeleteTransitGatewayNetworkFunctionAttachmentResponse, ec2: true

    # Deletes a transit gateway peering attachment.
    query_operation delete_transit_gateway_peering_attachment, "DeleteTransitGatewayPeeringAttachment", ::AWS::EC2::DeleteTransitGatewayPeeringAttachmentRequest, ::AWS::EC2::DeleteTransitGatewayPeeringAttachmentResponse, ec2: true

    # Deletes the specified transit gateway policy table.
    query_operation delete_transit_gateway_policy_table, "DeleteTransitGatewayPolicyTable", ::AWS::EC2::DeleteTransitGatewayPolicyTableRequest, ::AWS::EC2::DeleteTransitGatewayPolicyTableResponse, ec2: true

    # Deletes the specified transit gateway policy table entry.
    query_operation delete_transit_gateway_policy_table_entry, "DeleteTransitGatewayPolicyTableEntry", ::AWS::EC2::DeleteTransitGatewayPolicyTableEntryRequest, ::AWS::EC2::DeleteTransitGatewayPolicyTableEntryResponse, ec2: true

    # Deletes a reference (route) to a prefix list in a specified transit
    # gateway route table.
    query_operation delete_transit_gateway_prefix_list_reference, "DeleteTransitGatewayPrefixListReference", ::AWS::EC2::DeleteTransitGatewayPrefixListReferenceRequest, ::AWS::EC2::DeleteTransitGatewayPrefixListReferenceResponse, ec2: true

    # Deletes the specified route from the specified transit gateway route
    # table.
    query_operation delete_transit_gateway_route, "DeleteTransitGatewayRoute", ::AWS::EC2::DeleteTransitGatewayRouteRequest, ::AWS::EC2::DeleteTransitGatewayRouteResponse, ec2: true

    # Deletes the specified transit gateway route table. Before you can
    # delete a transit gateway route table, you must disassociate all
    # attachments from it by using DisassociateTransitGatewayRouteTable and
    # wait for the disassociations to complete. You can't delete a transit
    # gateway route table that is the default association route table or
    # default propagation route table for the transit gateway. To change the
    # default route tables, use ModifyTransitGateway.
    query_operation delete_transit_gateway_route_table, "DeleteTransitGatewayRouteTable", ::AWS::EC2::DeleteTransitGatewayRouteTableRequest, ::AWS::EC2::DeleteTransitGatewayRouteTableResponse, ec2: true

    # Advertises to the transit gateway that a transit gateway route table
    # is deleted.
    query_operation delete_transit_gateway_route_table_announcement, "DeleteTransitGatewayRouteTableAnnouncement", ::AWS::EC2::DeleteTransitGatewayRouteTableAnnouncementRequest, ::AWS::EC2::DeleteTransitGatewayRouteTableAnnouncementResponse, ec2: true

    # Deletes the specified VPC attachment.
    query_operation delete_transit_gateway_vpc_attachment, "DeleteTransitGatewayVpcAttachment", ::AWS::EC2::DeleteTransitGatewayVpcAttachmentRequest, ::AWS::EC2::DeleteTransitGatewayVpcAttachmentResponse, ec2: true

    # Delete an Amazon Web Services Verified Access endpoint.
    query_operation delete_verified_access_endpoint, "DeleteVerifiedAccessEndpoint", ::AWS::EC2::DeleteVerifiedAccessEndpointRequest, ::AWS::EC2::DeleteVerifiedAccessEndpointResponse, ec2: true,
      idempotency_token: true

    # Delete an Amazon Web Services Verified Access group.
    query_operation delete_verified_access_group, "DeleteVerifiedAccessGroup", ::AWS::EC2::DeleteVerifiedAccessGroupRequest, ::AWS::EC2::DeleteVerifiedAccessGroupResponse, ec2: true,
      idempotency_token: true

    # Delete an Amazon Web Services Verified Access instance.
    query_operation delete_verified_access_instance, "DeleteVerifiedAccessInstance", ::AWS::EC2::DeleteVerifiedAccessInstanceRequest, ::AWS::EC2::DeleteVerifiedAccessInstanceResponse, ec2: true,
      idempotency_token: true

    # Delete an Amazon Web Services Verified Access trust provider.
    query_operation delete_verified_access_trust_provider, "DeleteVerifiedAccessTrustProvider", ::AWS::EC2::DeleteVerifiedAccessTrustProviderRequest, ::AWS::EC2::DeleteVerifiedAccessTrustProviderResponse, ec2: true,
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes a virtual edge network gateway. A virtual edge network gateway
    # must not have any route tables or allowed advertisements prior to
    # deletion.
    query_operation delete_virtual_edge_network_gateway, "DeleteVirtualEdgeNetworkGateway", ::AWS::EC2::DeleteVirtualEdgeNetworkGatewayRequest, ::AWS::EC2::DeleteVirtualEdgeNetworkGatewayResponse, ec2: true,
      idempotency_token: true

    # Deletes an allowed advertisement from a virtual edge network gateway.
    #
    # An allowed advertisement is identified by the ID of the virtual edge
    # network gateway and its CIDR block.
    #
    # An allowed advertisement must not be used by a secondary subnet, and
    # must not cover an advertised route, prior to deletion.
    query_operation delete_virtual_edge_network_gateway_allowed_advertisement, "DeleteVirtualEdgeNetworkGatewayAllowedAdvertisement", ::AWS::EC2::DeleteVirtualEdgeNetworkGatewayAllowedAdvertisementRequest, ::AWS::EC2::DeleteVirtualEdgeNetworkGatewayAllowedAdvertisementResponse, ec2: true

    # Deletes one or more static routes from a virtual edge network gateway
    # route table.
    #
    # You identify each route by its destination CIDR block. Route deletions
    # are atomic: either all of the specified routes are deleted or none of
    # them are.
    query_operation delete_virtual_edge_network_gateway_routes, "DeleteVirtualEdgeNetworkGatewayRoutes", ::AWS::EC2::DeleteVirtualEdgeNetworkGatewayRoutesRequest, ::AWS::EC2::DeleteVirtualEdgeNetworkGatewayRoutesResponse, ec2: true

    # Deletes a virtual edge network gateway route table. A route table must
    # not have any route table associations prior to deletion. You don't
    # need to delete the routes in the route table first.
    query_operation delete_virtual_edge_network_gateway_route_table, "DeleteVirtualEdgeNetworkGatewayRouteTable", ::AWS::EC2::DeleteVirtualEdgeNetworkGatewayRouteTableRequest, ::AWS::EC2::DeleteVirtualEdgeNetworkGatewayRouteTableResponse, ec2: true,
      idempotency_token: true

    # Deletes an association between a virtual edge network gateway route
    # table and a secondary subnet.
    query_operation delete_virtual_edge_network_gateway_route_table_association, "DeleteVirtualEdgeNetworkGatewayRouteTableAssociation", ::AWS::EC2::DeleteVirtualEdgeNetworkGatewayRouteTableAssociationRequest, ::AWS::EC2::DeleteVirtualEdgeNetworkGatewayRouteTableAssociationResponse, ec2: true,
      idempotency_token: true

    # Deletes a virtual edge network route server peer.
    query_operation delete_virtual_edge_network_route_server_peer, "DeleteVirtualEdgeNetworkRouteServerPeer", ::AWS::EC2::DeleteVirtualEdgeNetworkRouteServerPeerRequest, ::AWS::EC2::DeleteVirtualEdgeNetworkRouteServerPeerResponse, ec2: true,
      idempotency_token: true

    # Deletes the specified EBS volume. The volume must be in the
    # `available` state (not attached to an instance).
    #
    # The volume can remain in the `deleting` state for several minutes.
    #
    # For more information, see [Delete an Amazon EBS
    # volume](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-deleting-volume.html)
    # in the *Amazon EBS User Guide*.
    query_operation delete_volume, "DeleteVolume", ::AWS::EC2::DeleteVolumeRequest, nil, return_type: Nil, ec2: true

    # Deletes the specified VPC. You must detach or delete all gateways and
    # resources that are associated 		 with the VPC before you can delete
    # it. For example, you must terminate all instances running in the VPC,
    # 		 delete all security groups associated with the VPC (except the
    # default one), delete all route tables 		 associated with the VPC
    # (except the default one), and so on. When you delete the VPC, it
    # deletes the 		 default security group, network ACL, and route table
    # for the VPC.
    #
    # If you created a flow log for the VPC that you are deleting, note that
    # flow logs for deleted VPCs are eventually automatically removed.
    query_operation delete_vpc, "DeleteVpc", ::AWS::EC2::DeleteVpcRequest, nil, return_type: Nil, ec2: true

    # Delete a VPC Block Public Access (BPA) exclusion. A VPC BPA exclusion
    # is a mode that can be applied to a single VPC or subnet that exempts
    # it from the account’s BPA mode and will allow bidirectional or
    # egress-only access. You can create BPA exclusions for VPCs and subnets
    # even when BPA is not enabled on the account to ensure that there is no
    # traffic disruption to the exclusions when VPC BPA is turned on. To
    # learn more about VPC BPA, see [Block public access to VPCs and
    # subnets](https://docs.aws.amazon.com/vpc/latest/userguide/security-vpc-bpa.html)
    # in the *Amazon VPC User Guide*.
    query_operation delete_vpc_block_public_access_exclusion, "DeleteVpcBlockPublicAccessExclusion", ::AWS::EC2::DeleteVpcBlockPublicAccessExclusionRequest, ::AWS::EC2::DeleteVpcBlockPublicAccessExclusionResponse, ec2: true

    # Deletes a VPC Encryption Control configuration. This removes the
    # encryption policy enforcement from the specified VPC.
    #
    # For more information, see [Enforce VPC encryption in
    # transit](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-encryption-controls.html)
    # in the *Amazon VPC User Guide*.
    query_operation delete_vpc_encryption_control, "DeleteVpcEncryptionControl", ::AWS::EC2::DeleteVpcEncryptionControlRequest, ::AWS::EC2::DeleteVpcEncryptionControlResponse, ec2: true

    # Deletes the specified VPC endpoint connection notifications.
    query_operation delete_vpc_endpoint_connection_notifications, "DeleteVpcEndpointConnectionNotifications", ::AWS::EC2::DeleteVpcEndpointConnectionNotificationsRequest, ::AWS::EC2::DeleteVpcEndpointConnectionNotificationsResponse, ec2: true

    # Deletes the specified VPC endpoints.
    #
    # When you delete a gateway endpoint, we delete the endpoint routes in
    # the route tables for the endpoint.
    #
    # When you delete a Gateway Load Balancer endpoint, we delete its
    # endpoint network interfaces. You can only delete Gateway Load Balancer
    # endpoints when the routes that are associated with the endpoint are
    # deleted.
    #
    # When you delete an interface endpoint, we delete its endpoint network
    # interfaces.
    query_operation delete_vpc_endpoints, "DeleteVpcEndpoints", ::AWS::EC2::DeleteVpcEndpointsRequest, ::AWS::EC2::DeleteVpcEndpointsResponse, ec2: true

    # Deletes the specified VPC endpoint service configurations. Before you
    # can delete an endpoint service configuration, you must reject any
    # `Available` or `PendingAcceptance` interface endpoint connections that
    # are attached to the service.
    query_operation delete_vpc_endpoint_service_configurations, "DeleteVpcEndpointServiceConfigurations", ::AWS::EC2::DeleteVpcEndpointServiceConfigurationsRequest, ::AWS::EC2::DeleteVpcEndpointServiceConfigurationsResponse, ec2: true

    # Deletes a VPC peering connection. Either the owner of the requester
    # VPC or the owner of the accepter VPC can delete the VPC peering
    # connection if it's in the `active` state. The owner of the requester
    # VPC can delete a VPC peering connection in the `pending-acceptance`
    # state. You cannot delete a VPC peering connection that's in the
    # `failed` or `rejected` state.
    query_operation delete_vpc_peering_connection, "DeleteVpcPeeringConnection", ::AWS::EC2::DeleteVpcPeeringConnectionRequest, ::AWS::EC2::DeleteVpcPeeringConnectionResponse, ec2: true

    # Deletes the specified VPN concentrator.
    query_operation delete_vpn_concentrator, "DeleteVpnConcentrator", ::AWS::EC2::DeleteVpnConcentratorRequest, ::AWS::EC2::DeleteVpnConcentratorResponse, ec2: true

    # Deletes the specified VPN connection.
    #
    # If you're deleting the VPC and its associated components, we recommend
    # that you detach the virtual private gateway from the VPC and delete
    # the VPC before deleting the VPN connection. If you believe that the
    # tunnel credentials for your VPN connection have been compromised, you
    # can delete the VPN connection and create a new one that has new keys,
    # without needing to delete the VPC or virtual private gateway. If you
    # create a new VPN connection, you must reconfigure the customer gateway
    # device using the new configuration information returned with the new
    # VPN connection ID.
    #
    # For certificate-based authentication, delete all Certificate Manager
    # (ACM) private certificates used for the Amazon Web Services-side
    # tunnel endpoints for the VPN connection before deleting the VPN
    # connection.
    query_operation delete_vpn_connection, "DeleteVpnConnection", ::AWS::EC2::DeleteVpnConnectionRequest, nil, return_type: Nil, ec2: true

    # Deletes the specified static route associated with a VPN connection
    # between an existing virtual private gateway and a VPN customer
    # gateway. The static route allows traffic to be routed from the virtual
    # private gateway to the VPN customer gateway.
    query_operation delete_vpn_connection_route, "DeleteVpnConnectionRoute", ::AWS::EC2::DeleteVpnConnectionRouteRequest, nil, return_type: Nil, ec2: true

    # Deletes the specified virtual private gateway. You must first detach
    # the virtual private gateway from the VPC. Note that you don't need to
    # delete the virtual private gateway if you plan to delete and recreate
    # the VPN connection between your VPC and your network.
    query_operation delete_vpn_gateway, "DeleteVpnGateway", ::AWS::EC2::DeleteVpnGatewayRequest, nil, return_type: Nil, ec2: true

    # Releases the specified address range that you provisioned for use with
    # your Amazon Web Services resources through bring your own IP addresses
    # (BYOIP) and deletes the corresponding address pool.
    #
    # Before you can release an address range, you must stop advertising it
    # and you must not have any IP addresses allocated from its address
    # range.
    query_operation deprovision_byoip_cidr, "DeprovisionByoipCidr", ::AWS::EC2::DeprovisionByoipCidrRequest, ::AWS::EC2::DeprovisionByoipCidrResponse, ec2: true

    # Deprovisions your Autonomous System Number (ASN) from your Amazon Web
    # Services account. This action can only be called after any BYOIP CIDR
    # associations are removed from your Amazon Web Services account with
    # [DisassociateIpamByoasn](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DisassociateIpamByoasn.html).
    # For more information, see [Tutorial: Bring your ASN to
    # IPAM](https://docs.aws.amazon.com/vpc/latest/ipam/tutorials-byoasn.html)
    # in the *Amazon VPC IPAM guide*.
    query_operation deprovision_ipam_byoasn, "DeprovisionIpamByoasn", ::AWS::EC2::DeprovisionIpamByoasnRequest, ::AWS::EC2::DeprovisionIpamByoasnResponse, ec2: true

    # Deprovision a CIDR provisioned from an IPAM pool. If you deprovision a
    # CIDR from a pool that has a source pool, the CIDR is recycled back
    # into the source pool. For more information, see [Deprovision pool
    # CIDRs](https://docs.aws.amazon.com/vpc/latest/ipam/depro-pool-cidr-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation deprovision_ipam_pool_cidr, "DeprovisionIpamPoolCidr", ::AWS::EC2::DeprovisionIpamPoolCidrRequest, ::AWS::EC2::DeprovisionIpamPoolCidrResponse, ec2: true

    # Deprovision a CIDR from a public IPv4 pool.
    query_operation deprovision_public_ipv4_pool_cidr, "DeprovisionPublicIpv4PoolCidr", ::AWS::EC2::DeprovisionPublicIpv4PoolCidrRequest, ::AWS::EC2::DeprovisionPublicIpv4PoolCidrResponse, ec2: true

    # Deregisters the specified AMI. A deregistered AMI can't be used to
    # launch new instances.
    #
    # If a deregistered EBS-backed AMI matches a Recycle Bin retention rule,
    # it moves to the Recycle Bin for the specified retention period. It can
    # be restored before its retention period expires, after which it is
    # permanently deleted. If the deregistered AMI doesn't match a retention
    # rule, it is permanently deleted immediately. For more information, see
    # [Recover deleted Amazon EBS snapshots and EBS-backed AMIs with Recycle
    # Bin](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/recycle-bin.html)
    # in the *Amazon EBS User Guide*.
    #
    # When deregistering an EBS-backed AMI, you can optionally delete its
    # associated snapshots at the same time. However, if a snapshot is
    # associated with multiple AMIs, it won't be deleted even if specified
    # for deletion, although the AMI will still be deregistered.
    #
    # Deregistering an AMI does not delete the following:
    #
    # - Instances already launched from the AMI. You'll continue to incur
    #   usage costs for the instances until you terminate them.
    # - For EBS-backed AMIs: Snapshots that are associated with multiple
    #   AMIs. You'll continue to incur snapshot storage costs.
    # - For instance store-backed AMIs: The files uploaded to Amazon S3
    #   during AMI creation. You'll continue to incur S3 storage costs.
    #
    # For more information, see [Deregister an Amazon EC2
    # AMI](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/deregister-ami.html)
    # in the *Amazon EC2 User Guide*.
    query_operation deregister_image, "DeregisterImage", ::AWS::EC2::DeregisterImageRequest, ::AWS::EC2::DeregisterImageResponse, ec2: true

    # Deregisters tag keys to prevent tags that have the specified tag keys
    # from being included in scheduled event notifications for resources in
    # the Region.
    query_operation deregister_instance_event_notification_attributes, "DeregisterInstanceEventNotificationAttributes", ::AWS::EC2::DeregisterInstanceEventNotificationAttributesRequest, ::AWS::EC2::DeregisterInstanceEventNotificationAttributesResponse, ec2: true

    # Deregisters the specified members (network interfaces) from the
    # transit gateway multicast group.
    query_operation deregister_transit_gateway_multicast_group_members, "DeregisterTransitGatewayMulticastGroupMembers", ::AWS::EC2::DeregisterTransitGatewayMulticastGroupMembersRequest, ::AWS::EC2::DeregisterTransitGatewayMulticastGroupMembersResponse, ec2: true

    # Deregisters the specified sources (network interfaces) from the
    # transit gateway multicast group.
    query_operation deregister_transit_gateway_multicast_group_sources, "DeregisterTransitGatewayMulticastGroupSources", ::AWS::EC2::DeregisterTransitGatewayMulticastGroupSourcesRequest, ::AWS::EC2::DeregisterTransitGatewayMulticastGroupSourcesResponse, ec2: true

    # Describes attributes of your Amazon Web Services account. The
    # following are the supported account attributes:
    #
    # - `default-vpc`: The ID of the default VPC for your account, or
    #   `none`.
    # - `max-instances`: This attribute is no longer supported. The returned
    #   value does not reflect your actual vCPU limit for running On-Demand
    #   Instances. For more information, see [On-Demand Instance
    #   Limits](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-on-demand-instances.html#ec2-on-demand-instances-limits)
    #   in the *Amazon Elastic Compute Cloud User Guide*.
    # - `max-elastic-ips`: The maximum number of Elastic IP addresses that
    #   you can allocate.
    # - `supported-platforms`: This attribute is deprecated.
    # - `vpc-max-elastic-ips`: The maximum number of Elastic IP addresses
    #   that you can allocate.
    # - `vpc-max-security-groups-per-interface`: The maximum number of
    #   security groups that you can assign to a network interface.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_account_attributes, "DescribeAccountAttributes", ::AWS::EC2::DescribeAccountAttributesRequest, ::AWS::EC2::DescribeAccountAttributesResponse, ec2: true

    # Describes the account-level VPC Encryption Control configuration for
    # your account. VPC Encryption Control enables you to enforce encryption
    # for all data in transit within and between VPCs to meet compliance
    # requirements.
    #
    # For more information, see [Enforce VPC encryption in
    # transit](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-encryption-controls.html)
    # in the *Amazon VPC User Guide*.
    query_operation describe_account_vpc_encryption_control, "DescribeAccountVpcEncryptionControl", ::AWS::EC2::DescribeAccountVpcEncryptionControlRequest, ::AWS::EC2::DescribeAccountVpcEncryptionControlResponse, ec2: true

    # Describes the specified Elastic IP addresses or all of your Elastic IP
    # addresses.
    query_operation describe_addresses, "DescribeAddresses", ::AWS::EC2::DescribeAddressesRequest, ::AWS::EC2::DescribeAddressesResponse, ec2: true

    # Describes the attributes of the specified Elastic IP addresses. For
    # requirements, see [Using reverse DNS for email
    # applications](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/elastic-ip-addresses-eip.html#Using_Elastic_Addressing_Reverse_DNS).
    query_operation describe_addresses_attribute, "DescribeAddressesAttribute", ::AWS::EC2::DescribeAddressesAttributeRequest, ::AWS::EC2::DescribeAddressesAttributeResponse, ec2: true

    # Describes an Elastic IP address transfer. For more information, see
    # [Transfer Elastic IP
    # addresses](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-eips.html#transfer-EIPs-intro)
    # in the *Amazon VPC User Guide*.
    #
    # When you transfer an Elastic IP address, there is a two-step handshake
    # between the source and transfer Amazon Web Services accounts. When the
    # source account starts the transfer, the transfer account has seven
    # days to accept the Elastic IP address transfer. During those seven
    # days, the source account can view the pending transfer by using this
    # action. After seven days, the transfer expires and ownership of the
    # Elastic IP address returns to the source account. Accepted transfers
    # are visible to the source account for 14 days after the transfers have
    # been accepted.
    query_operation describe_address_transfers, "DescribeAddressTransfers", ::AWS::EC2::DescribeAddressTransfersRequest, ::AWS::EC2::DescribeAddressTransfersResponse, ec2: true

    # Describes the longer ID format settings for all resource types in a
    # specific Region. This request is useful for performing a quick audit
    # to determine whether a specific Region is fully opted in for longer
    # IDs (17-character IDs).
    #
    # This request only returns information about resource types that
    # support longer IDs.
    #
    # The following resource types support longer IDs: `bundle` |
    # `conversion-task` | `customer-gateway` | `dhcp-options` |
    # `elastic-ip-allocation` | `elastic-ip-association` | `export-task` |
    # `flow-log` | `image` | `import-task` | `instance` | `internet-gateway`
    # | `network-acl` | `network-acl-association` | `network-interface` |
    # `network-interface-attachment` | `prefix-list` | `reservation` |
    # `route-table` | `route-table-association` | `security-group` |
    # `snapshot` | `subnet` | `subnet-cidr-block-association` | `volume` |
    # `vpc` | `vpc-cidr-block-association` | `vpc-endpoint` |
    # `vpc-peering-connection` | `vpn-connection` | `vpn-gateway`.
    query_operation describe_aggregate_id_format, "DescribeAggregateIdFormat", ::AWS::EC2::DescribeAggregateIdFormatRequest, ::AWS::EC2::DescribeAggregateIdFormatResponse, ec2: true

    # Describes the aggregated application health status for the specified
    # instances. The following rules apply:
    #
    # - The instance-level status is derived from all application status
    #   checks with the aggregation setting set to `included`.
    # - Use `DescribeApplicationStatusChecks` to view the configuration of
    #   individual checks.
    # - Use `EnableApplicationStatusCheckSuppression` to temporarily
    #   suppress health check results from affecting the instance-level
    #   status.
    query_operation describe_application_status, "DescribeApplicationStatus", ::AWS::EC2::DescribeApplicationStatusRequest, ::AWS::EC2::DescribeApplicationStatusResponse, ec2: true

    # Describes the associations for one or more application status checks.
    # For more information, see [Application status
    # checks](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/monitoring-application-status-checks.html).
    # To avoid timeouts and retrieve complete results, use the pagination
    # parameters.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary.
    query_operation describe_application_status_check_associations, "DescribeApplicationStatusCheckAssociations", ::AWS::EC2::DescribeApplicationStatusCheckAssociationsRequest, ::AWS::EC2::DescribeApplicationStatusCheckAssociationsResponse, ec2: true

    # Describes application status checks, including configuration details
    # such as protocol, port, path, thresholds, and associations. Results
    # are paginated. Use the `NextToken` parameter to retrieve additional
    # results. The following rules apply:
    #
    # - If you do not specify any application status check IDs, all checks
    #   in your account are returned.
    # - Use `DescribeApplicationStatus` to see the actual health status of
    #   instances.
    query_operation describe_application_status_checks, "DescribeApplicationStatusChecks", ::AWS::EC2::DescribeApplicationStatusChecksRequest, ::AWS::EC2::DescribeApplicationStatusChecksResponse, ec2: true

    # Describes the Availability Zones, Local Zones, and Wavelength Zones
    # that are available to you.
    #
    # For more information about Availability Zones, Local Zones, and
    # Wavelength Zones, see [Regions and
    # zones](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-regions-availability-zones.html)
    # in the *Amazon EC2 User Guide*.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_availability_zones, "DescribeAvailabilityZones", ::AWS::EC2::DescribeAvailabilityZonesRequest, ::AWS::EC2::DescribeAvailabilityZonesResponse, ec2: true

    # Describes the current Infrastructure Performance metric subscriptions.
    query_operation describe_aws_network_performance_metric_subscriptions, "DescribeAwsNetworkPerformanceMetricSubscriptions", ::AWS::EC2::DescribeAwsNetworkPerformanceMetricSubscriptionsRequest, ::AWS::EC2::DescribeAwsNetworkPerformanceMetricSubscriptionsResponse, ec2: true

    # Describes the specified bundle tasks or all of your bundle tasks.
    #
    # **Note:**
    #
    # Completed bundle tasks are listed for only a limited time. If your
    # bundle task is no longer in the list, you can still register an AMI
    # from it. Just use `RegisterImage` with the Amazon S3 bucket name and
    # image manifest name you provided to the bundle task.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_bundle_tasks, "DescribeBundleTasks", ::AWS::EC2::DescribeBundleTasksRequest, ::AWS::EC2::DescribeBundleTasksResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Describes the IP address ranges that were provisioned for use with
    # Amazon Web Services resources through through bring your own IP
    # addresses (BYOIP).
    query_operation describe_byoip_cidrs, "DescribeByoipCidrs", ::AWS::EC2::DescribeByoipCidrsRequest, ::AWS::EC2::DescribeByoipCidrsResponse, ec2: true

    # Describes the events for the specified Capacity Block extension during
    # the specified 			time.
    query_operation describe_capacity_block_extension_history, "DescribeCapacityBlockExtensionHistory", ::AWS::EC2::DescribeCapacityBlockExtensionHistoryRequest, ::AWS::EC2::DescribeCapacityBlockExtensionHistoryResponse, ec2: true

    # Describes Capacity Block extension offerings available for purchase in
    # the Amazon Web Services 			Region that you're currently using.
    query_operation describe_capacity_block_extension_offerings, "DescribeCapacityBlockExtensionOfferings", ::AWS::EC2::DescribeCapacityBlockExtensionOfferingsRequest, ::AWS::EC2::DescribeCapacityBlockExtensionOfferingsResponse, ec2: true

    # Describes Capacity Block offerings available for purchase in the
    # Amazon Web Services Region that you're currently using. With Capacity
    # Blocks, you can 			purchase a specific GPU instance type or EC2
    # UltraServer for a period of time.
    #
    # To search for an available Capacity Block offering, you specify a
    # reservation duration 			and instance count.
    query_operation describe_capacity_block_offerings, "DescribeCapacityBlockOfferings", ::AWS::EC2::DescribeCapacityBlockOfferingsRequest, ::AWS::EC2::DescribeCapacityBlockOfferingsResponse, ec2: true

    # Describes details about Capacity Blocks in the Amazon Web Services
    # Region that you're currently using.
    query_operation describe_capacity_blocks, "DescribeCapacityBlocks", ::AWS::EC2::DescribeCapacityBlocksRequest, ::AWS::EC2::DescribeCapacityBlocksResponse, ec2: true

    # Describes the availability of capacity for the specified Capacity
    # blocks, or all of your Capacity Blocks.
    query_operation describe_capacity_block_status, "DescribeCapacityBlockStatus", ::AWS::EC2::DescribeCapacityBlockStatusRequest, ::AWS::EC2::DescribeCapacityBlockStatusResponse, ec2: true

    # Describes one or more Capacity Manager data export configurations.
    # Returns information about export settings, delivery status, and recent
    # export activity.
    query_operation describe_capacity_manager_data_exports, "DescribeCapacityManagerDataExports", ::AWS::EC2::DescribeCapacityManagerDataExportsRequest, ::AWS::EC2::DescribeCapacityManagerDataExportsResponse, ec2: true

    # Describes a request to assign the billing of the unused capacity of a
    # Capacity 			Reservation. For more information, see [Billing assignment
    # for shared 					Amazon EC2 Capacity
    # Reservations](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/transfer-billing.html).
    query_operation describe_capacity_reservation_billing_requests, "DescribeCapacityReservationBillingRequests", ::AWS::EC2::DescribeCapacityReservationBillingRequestsRequest, ::AWS::EC2::DescribeCapacityReservationBillingRequestsResponse, ec2: true

    # Describes one or more Capacity Reservation cancellation quotes. The
    # results describe 			only the quotes that you have previously generated
    # by using the 			`CreateCapacityReservationCancellationQuote` action.
    query_operation describe_capacity_reservation_cancellation_quotes, "DescribeCapacityReservationCancellationQuotes", ::AWS::EC2::DescribeCapacityReservationCancellationQuotesRequest, ::AWS::EC2::DescribeCapacityReservationCancellationQuotesResponse, ec2: true

    # Describes one or more Capacity Reservation date change quotes that you
    # generated by using 			the `CreateCapacityReservationDateChangeQuote`
    # operation.
    query_operation describe_capacity_reservation_date_change_quotes, "DescribeCapacityReservationDateChangeQuotes", ::AWS::EC2::DescribeCapacityReservationDateChangeQuotesRequest, ::AWS::EC2::DescribeCapacityReservationDateChangeQuotesResponse, ec2: true

    # Describes one or more Capacity Reservation Fleets.
    query_operation describe_capacity_reservation_fleets, "DescribeCapacityReservationFleets", ::AWS::EC2::DescribeCapacityReservationFleetsRequest, ::AWS::EC2::DescribeCapacityReservationFleetsResponse, ec2: true

    # Describes one or more of your Capacity Reservations. The results
    # describe only the 			Capacity Reservations in the Amazon Web Services
    # Region that you're currently 			using.
    query_operation describe_capacity_reservations, "DescribeCapacityReservations", ::AWS::EC2::DescribeCapacityReservationsRequest, ::AWS::EC2::DescribeCapacityReservationsResponse, ec2: true

    # Describes a tree-based hierarchy that represents the physical host
    # placement of your pending or active Capacity Reservations within an
    # Availability Zone or Local Zone. You can use this information to
    # determine the relative proximity of your capacity within the Amazon
    # Web Services network before it is launched and use this information to
    # allocate capacity together to support your tightly coupled workloads.
    #
    # Capacity Reservation topology is supported for specific instance types
    # only. For more information, see [Prerequisites for Amazon EC2 instance
    # topology](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-topology-prerequisites.html)
    # in the *Amazon EC2 User Guide*.
    #
    # **Note:**
    #
    # The Amazon EC2 API follows an eventual consistency model due to the
    # distributed nature of the system supporting it. As a result, when you
    # call the DescribeCapacityReservationTopology API command immediately
    # after launching instances, the response might return a `null` value
    # for `capacityBlockId` because the data might not have fully propagated
    # across all subsystems. For more information, see [Eventual consistency
    # in the Amazon EC2
    # API](https://docs.aws.amazon.com/ec2/latest/devguide/eventual-consistency.html)
    # in the *Amazon EC2 Developer Guide*.
    #
    # For more information, see [Amazon EC2
    # topology](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-topology.html)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_capacity_reservation_topology, "DescribeCapacityReservationTopology", ::AWS::EC2::DescribeCapacityReservationTopologyRequest, ::AWS::EC2::DescribeCapacityReservationTopologyResponse, ec2: true

    # Describes one or more of your carrier gateways.
    query_operation describe_carrier_gateways, "DescribeCarrierGateways", ::AWS::EC2::DescribeCarrierGatewaysRequest, ::AWS::EC2::DescribeCarrierGatewaysResponse, ec2: true

    # **Note:**
    #
    # This action is deprecated.
    #
    # Describes your linked EC2-Classic instances. This request only returns
    # 			information about EC2-Classic instances linked to a VPC through
    # ClassicLink. You cannot 			use this request to return information
    # about other instances.
    query_operation describe_classic_link_instances, "DescribeClassicLinkInstances", ::AWS::EC2::DescribeClassicLinkInstancesRequest, ::AWS::EC2::DescribeClassicLinkInstancesResponse, ec2: true

    # Describes the authorization rules for a specified Client VPN endpoint.
    query_operation describe_client_vpn_authorization_rules, "DescribeClientVpnAuthorizationRules", ::AWS::EC2::DescribeClientVpnAuthorizationRulesRequest, ::AWS::EC2::DescribeClientVpnAuthorizationRulesResponse, ec2: true

    # Describes active client connections and connections that have been
    # terminated within the last 60 			minutes for the specified Client VPN
    # endpoint.
    query_operation describe_client_vpn_connections, "DescribeClientVpnConnections", ::AWS::EC2::DescribeClientVpnConnectionsRequest, ::AWS::EC2::DescribeClientVpnConnectionsResponse, ec2: true

    # Describes one or more Client VPN endpoints in the account.
    query_operation describe_client_vpn_endpoints, "DescribeClientVpnEndpoints", ::AWS::EC2::DescribeClientVpnEndpointsRequest, ::AWS::EC2::DescribeClientVpnEndpointsResponse, ec2: true

    # Describes the routes for the specified Client VPN endpoint.
    query_operation describe_client_vpn_routes, "DescribeClientVpnRoutes", ::AWS::EC2::DescribeClientVpnRoutesRequest, ::AWS::EC2::DescribeClientVpnRoutesResponse, ec2: true

    # Describes the target networks associated with the specified Client VPN
    # endpoint.
    query_operation describe_client_vpn_target_networks, "DescribeClientVpnTargetNetworks", ::AWS::EC2::DescribeClientVpnTargetNetworksRequest, ::AWS::EC2::DescribeClientVpnTargetNetworksResponse, ec2: true

    # Describes the specified customer-owned address pools or all of your
    # customer-owned address pools.
    query_operation describe_coip_pools, "DescribeCoipPools", ::AWS::EC2::DescribeCoipPoolsRequest, ::AWS::EC2::DescribeCoipPoolsResponse, ec2: true

    # Describes the specified conversion tasks or all your conversion tasks.
    # For more information, see the [VM Import/Export User
    # Guide](https://docs.aws.amazon.com/vm-import/latest/userguide/).
    #
    # For information about the import manifest referenced by this API
    # action, see [VM Import
    # Manifest](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/manifest.html).
    query_operation describe_conversion_tasks, "DescribeConversionTasks", ::AWS::EC2::DescribeConversionTasksRequest, ::AWS::EC2::DescribeConversionTasksResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Describes one or more of your VPN customer gateways.
    #
    # For more information, see [Amazon Web Services Site-to-Site
    # VPN](https://docs.aws.amazon.com/vpn/latest/s2svpn/VPC_VPN.html) in
    # the *Amazon Web Services Site-to-Site VPN User Guide*.
    query_operation describe_customer_gateways, "DescribeCustomerGateways", ::AWS::EC2::DescribeCustomerGatewaysRequest, ::AWS::EC2::DescribeCustomerGatewaysResponse, ec2: true

    # Describes the metadata of an account status report, including the
    # status of the report.
    #
    # To view the full report, download it from the Amazon S3 bucket where
    # it was saved. Reports are accessible only when they have the
    # `complete` status. Reports with other statuses (`running`,
    # `cancelled`, or `error`) are not available in the S3 bucket. For more
    # information about downloading objects from an S3 bucket, see
    # [Downloading
    # objects](https://docs.aws.amazon.com/AmazonS3/latest/userguide/download-objects.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # For more information, see [Generating the account status report for
    # declarative
    # policies](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative_status-report.html)
    # in the *Amazon Web Services Organizations User Guide*.
    query_operation describe_declarative_policies_reports, "DescribeDeclarativePoliciesReports", ::AWS::EC2::DescribeDeclarativePoliciesReportsRequest, ::AWS::EC2::DescribeDeclarativePoliciesReportsResponse, ec2: true

    # Describes your DHCP option sets. The default is to describe all your
    # DHCP option sets. 		 Alternatively, you can specify specific DHCP
    # option set IDs or filter the results to 		 include only the DHCP
    # option sets that match specific criteria.
    #
    # For more information, see [DHCP option
    # sets](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_DHCP_Options.html)
    # in the 				*Amazon VPC User Guide*.
    query_operation describe_dhcp_options, "DescribeDhcpOptions", ::AWS::EC2::DescribeDhcpOptionsRequest, ::AWS::EC2::DescribeDhcpOptionsResponse, ec2: true

    # Describes your egress-only internet gateways. The default is to
    # describe all your egress-only internet gateways. Alternatively, you
    # can specify specific egress-only internet gateway IDs or filter the
    # results to include only the egress-only internet gateways that match
    # specific criteria.
    query_operation describe_egress_only_internet_gateways, "DescribeEgressOnlyInternetGateways", ::AWS::EC2::DescribeEgressOnlyInternetGatewaysRequest, ::AWS::EC2::DescribeEgressOnlyInternetGatewaysResponse, ec2: true

    # **Note:**
    #
    # Amazon Elastic Graphics reached end of life on January 8, 2024.
    #
    # Describes the Elastic Graphics accelerator associated with your
    # instances.
    query_operation describe_elastic_gpus, "DescribeElasticGpus", ::AWS::EC2::DescribeElasticGpusRequest, ::AWS::EC2::DescribeElasticGpusResponse, ec2: true

    # Describes the specified export image tasks or all of your export image
    # tasks.
    query_operation describe_export_image_tasks, "DescribeExportImageTasks", ::AWS::EC2::DescribeExportImageTasksRequest, ::AWS::EC2::DescribeExportImageTasksResponse, ec2: true

    # Describes the specified export instance tasks or all of your export
    # instance tasks.
    query_operation describe_export_tasks, "DescribeExportTasks", ::AWS::EC2::DescribeExportTasksRequest, ::AWS::EC2::DescribeExportTasksResponse, ec2: true

    # Describe details for Windows AMIs that are configured for Windows fast
    # launch.
    query_operation describe_fast_launch_images, "DescribeFastLaunchImages", ::AWS::EC2::DescribeFastLaunchImagesRequest, ::AWS::EC2::DescribeFastLaunchImagesResponse, ec2: true

    # Describes the state of fast snapshot restores for your snapshots.
    query_operation describe_fast_snapshot_restores, "DescribeFastSnapshotRestores", ::AWS::EC2::DescribeFastSnapshotRestoresRequest, ::AWS::EC2::DescribeFastSnapshotRestoresResponse, ec2: true

    # Describes the events for the specified EC2 Fleet during the specified
    # time.
    #
    # EC2 Fleet events are delayed by up to 30 seconds before they can be
    # described. This ensures that you can query by the last evaluated time
    # and not miss a recorded event. EC2 Fleet events are available for 48
    # hours.
    #
    # For more information, see [Monitor fleet events using Amazon
    # EventBridge](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/fleet-monitor.html)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_fleet_history, "DescribeFleetHistory", ::AWS::EC2::DescribeFleetHistoryRequest, ::AWS::EC2::DescribeFleetHistoryResponse, ec2: true

    # Describes the running instances for the specified EC2 Fleet.
    #
    # **Note:**
    #
    # Currently, `DescribeFleetInstances` does not support fleets of type
    # `instant`. Instead, use `DescribeFleets`, specifying the `instant`
    # fleet ID in the request.
    #
    # For more information, see [Describe your EC2
    # Fleet](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/manage-ec2-fleet.html#monitor-ec2-fleet)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_fleet_instances, "DescribeFleetInstances", ::AWS::EC2::DescribeFleetInstancesRequest, ::AWS::EC2::DescribeFleetInstancesResponse, ec2: true

    # Describes the specified EC2 Fleet or all of your EC2 Fleets.
    #
    # **Important:**
    #
    # If a fleet is of type `instant`, you must specify the fleet ID in the
    # request, otherwise the fleet does not appear in the response.
    #
    # For more information, see [Describe your EC2
    # Fleet](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/manage-ec2-fleet.html#monitor-ec2-fleet)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_fleets, "DescribeFleets", ::AWS::EC2::DescribeFleetsRequest, ::AWS::EC2::DescribeFleetsResponse, ec2: true

    # Describes one or more flow logs.
    #
    # To view the published flow log records, you must view the log
    # destination. For example, the CloudWatch Logs log group, the Amazon S3
    # bucket, or the Kinesis Data Firehose delivery stream.
    query_operation describe_flow_logs, "DescribeFlowLogs", ::AWS::EC2::DescribeFlowLogsRequest, ::AWS::EC2::DescribeFlowLogsResponse, ec2: true

    # Describes the specified attribute of the specified Amazon FPGA Image
    # (AFI).
    query_operation describe_fpga_image_attribute, "DescribeFpgaImageAttribute", ::AWS::EC2::DescribeFpgaImageAttributeRequest, ::AWS::EC2::DescribeFpgaImageAttributeResponse, ec2: true

    # Describes the Amazon FPGA Images (AFIs) available to you. These
    # include public AFIs, 			private AFIs that you own, and AFIs owned by
    # other Amazon Web Services accounts for which you have load
    # 			permissions.
    query_operation describe_fpga_images, "DescribeFpgaImages", ::AWS::EC2::DescribeFpgaImagesRequest, ::AWS::EC2::DescribeFpgaImagesResponse, ec2: true

    # Describes the Dedicated Host reservations that are available to
    # purchase.
    #
    # The results describe all of the Dedicated Host reservation offerings,
    # including offerings that might not match the instance family and
    # Region of your Dedicated Hosts. When purchasing an offering, ensure
    # that the instance family and Region of the offering matches that of
    # the Dedicated Hosts with which it is to be associated. For more
    # information about supported instance types, see [Dedicated
    # Hosts](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/dedicated-hosts-overview.html)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_host_reservation_offerings, "DescribeHostReservationOfferings", ::AWS::EC2::DescribeHostReservationOfferingsRequest, ::AWS::EC2::DescribeHostReservationOfferingsResponse, ec2: true

    # Describes reservations that are associated with Dedicated Hosts in
    # your account.
    query_operation describe_host_reservations, "DescribeHostReservations", ::AWS::EC2::DescribeHostReservationsRequest, ::AWS::EC2::DescribeHostReservationsResponse, ec2: true

    # Describes the specified Dedicated Hosts or all your Dedicated Hosts.
    #
    # The results describe only the Dedicated Hosts in the Region you're
    # currently using. All listed instances consume capacity on your
    # Dedicated Host. Dedicated Hosts that have recently been released are
    # listed with the state `released`.
    query_operation describe_hosts, "DescribeHosts", ::AWS::EC2::DescribeHostsRequest, ::AWS::EC2::DescribeHostsResponse, ec2: true

    # Describes your IAM instance profile associations.
    query_operation describe_iam_instance_profile_associations, "DescribeIamInstanceProfileAssociations", ::AWS::EC2::DescribeIamInstanceProfileAssociationsRequest, ::AWS::EC2::DescribeIamInstanceProfileAssociationsResponse, ec2: true

    # Describes the ID format settings for resources for the specified IAM
    # user, IAM role, or root user. For example, you can view the resource
    # types that are enabled for longer IDs. This request only returns
    # information about resource types whose ID formats can be modified; it
    # does not return information about other resource types. For more
    # information, see [Resource
    # IDs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/resource-ids.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    #
    # The following resource types support longer IDs: `bundle` |
    # `conversion-task` | `customer-gateway` | `dhcp-options` |
    # `elastic-ip-allocation` | `elastic-ip-association` | `export-task` |
    # `flow-log` | `image` | `import-task` | `instance` | `internet-gateway`
    # | `network-acl` | `network-acl-association` | `network-interface` |
    # `network-interface-attachment` | `prefix-list` | `reservation` |
    # `route-table` | `route-table-association` | `security-group` |
    # `snapshot` | `subnet` | `subnet-cidr-block-association` | `volume` |
    # `vpc` | `vpc-cidr-block-association` | `vpc-endpoint` |
    # `vpc-peering-connection` | `vpn-connection` | `vpn-gateway`.
    #
    # These settings apply to the principal specified in the request. They
    # do not apply to the principal that makes the request.
    query_operation describe_identity_id_format, "DescribeIdentityIdFormat", ::AWS::EC2::DescribeIdentityIdFormatRequest, ::AWS::EC2::DescribeIdentityIdFormatResponse, ec2: true

    # Describes the ID format settings for your resources on a per-Region
    # basis, for example, to view which resource types are enabled for
    # longer IDs. This request only returns information about resource types
    # whose ID formats can be modified; it does not return information about
    # other resource types.
    #
    # The following resource types support longer IDs: `bundle` |
    # `conversion-task` | `customer-gateway` | `dhcp-options` |
    # `elastic-ip-allocation` | `elastic-ip-association` | `export-task` |
    # `flow-log` | `image` | `import-task` | `instance` | `internet-gateway`
    # | `network-acl` | `network-acl-association` | `network-interface` |
    # `network-interface-attachment` | `prefix-list` | `reservation` |
    # `route-table` | `route-table-association` | `security-group` |
    # `snapshot` | `subnet` | `subnet-cidr-block-association` | `volume` |
    # `vpc` | `vpc-cidr-block-association` | `vpc-endpoint` |
    # `vpc-peering-connection` | `vpn-connection` | `vpn-gateway`.
    #
    # These settings apply to the IAM user who makes the request; they do
    # not apply to the entire Amazon Web Services account. By default, an
    # IAM user defaults to the same settings as the root user, unless they
    # explicitly override the settings by running the ModifyIdFormat
    # command. Resources created with longer IDs are visible to all IAM
    # users, regardless of these settings and provided that they have
    # permission to use the relevant `Describe` command for the resource
    # type.
    query_operation describe_id_format, "DescribeIdFormat", ::AWS::EC2::DescribeIdFormatRequest, ::AWS::EC2::DescribeIdFormatResponse, ec2: true

    # Describes the specified attribute of the specified AMI. You can
    # specify only one attribute at a time.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_image_attribute, "DescribeImageAttribute", ::AWS::EC2::DescribeImageAttributeRequest, ::AWS::EC2::ImageAttribute, ec2: true

    # Describes your Amazon Web Services resources that are referencing the
    # specified images.
    #
    # For more information, see [Identify your resources referencing
    # specified
    # AMIs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-ami-references.html)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_image_references, "DescribeImageReferences", ::AWS::EC2::DescribeImageReferencesRequest, ::AWS::EC2::DescribeImageReferencesResponse, ec2: true

    # Describes the specified images (AMIs, AKIs, and ARIs) available to you
    # or all of the images available to you.
    #
    # The images available to you include public images, private images that
    # you own, and private images owned by other Amazon Web Services
    # accounts for which you have explicit launch permissions.
    #
    # Recently deregistered images appear in the returned results for a
    # short interval and then return empty results. After all instances that
    # reference a deregistered AMI are terminated, specifying the ID of the
    # image will eventually return an error indicating that the AMI ID
    # cannot be found.
    #
    # When Allowed AMIs is set to `enabled`, only allowed images are
    # returned in the results, with the `imageAllowed` field set to `true`
    # for each image. In `audit-mode`, the `imageAllowed` field is set to
    # `true` for images that meet the account's Allowed AMIs criteria, and
    # `false` for images that don't meet the criteria. For more information,
    # see [Allowed
    # AMIs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-allowed-amis.html).
    #
    # The Amazon EC2 API follows an eventual consistency model. This means
    # that the result of an API command you run that creates or modifies
    # resources might not be immediately available to all subsequent
    # commands you run. For guidance on how to manage eventual consistency,
    # see [Eventual consistency in the Amazon EC2
    # API](https://docs.aws.amazon.com/ec2/latest/devguide/eventual-consistency.html)
    # in the *Amazon EC2 Developer Guide*.
    #
    # **Important:**
    #
    # We strongly recommend using only paginated requests. Unpaginated
    # requests are susceptible to throttling and timeouts.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_images, "DescribeImages", ::AWS::EC2::DescribeImagesRequest, ::AWS::EC2::DescribeImagesResponse, ec2: true

    # Describes the entries in image usage reports, showing how your images
    # are used across other Amazon Web Services accounts.
    #
    # For more information, see [View your AMI
    # usage](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/your-ec2-ami-usage.html)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_image_usage_report_entries, "DescribeImageUsageReportEntries", ::AWS::EC2::DescribeImageUsageReportEntriesRequest, ::AWS::EC2::DescribeImageUsageReportEntriesResponse, ec2: true

    # Describes the configuration and status of image usage reports,
    # filtered by report IDs or image IDs.
    #
    # For more information, see [View your AMI
    # usage](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/your-ec2-ami-usage.html)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_image_usage_reports, "DescribeImageUsageReports", ::AWS::EC2::DescribeImageUsageReportsRequest, ::AWS::EC2::DescribeImageUsageReportsResponse, ec2: true

    # Displays details about an import virtual machine or import snapshot
    # tasks that are already created.
    query_operation describe_import_image_tasks, "DescribeImportImageTasks", ::AWS::EC2::DescribeImportImageTasksRequest, ::AWS::EC2::DescribeImportImageTasksResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Describes your import snapshot tasks.
    query_operation describe_import_snapshot_tasks, "DescribeImportSnapshotTasks", ::AWS::EC2::DescribeImportSnapshotTasksRequest, ::AWS::EC2::DescribeImportSnapshotTasksResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Describes the specified attribute of the specified instance. You can
    # specify only one attribute at a time. Available attributes include SQL
    # license exemption configuration for instances registered with the SQL
    # LE service.
    query_operation describe_instance_attribute, "DescribeInstanceAttribute", ::AWS::EC2::DescribeInstanceAttributeRequest, ::AWS::EC2::InstanceAttribute, ec2: true

    # Describes the specified EC2 Instance Connect Endpoints or all EC2
    # Instance Connect Endpoints.
    query_operation describe_instance_connect_endpoints, "DescribeInstanceConnectEndpoints", ::AWS::EC2::DescribeInstanceConnectEndpointsRequest, ::AWS::EC2::DescribeInstanceConnectEndpointsResponse, ec2: true

    # Describes the credit option for CPU usage of the specified burstable
    # performance instances. The credit options are `standard` and
    # `unlimited`.
    #
    # If you do not specify an instance ID, Amazon EC2 returns burstable
    # performance instances with the `unlimited` credit option, as well as
    # instances that were previously configured as T2, T3, and T3a with the
    # `unlimited` credit option. For example, if you resize a T2 instance,
    # while it is configured as `unlimited`, to an M4 instance, Amazon EC2
    # returns the M4 instance.
    #
    # If you specify one or more instance IDs, Amazon EC2 returns the credit
    # option (`standard` or `unlimited`) of those instances. If you specify
    # an instance ID that is not a burstable performance instance, Amazon
    # EC2 returns the `standard` credit option.
    #
    # Recently terminated instances might appear in the returned results.
    # This interval is usually less than one hour.
    #
    # If an Availability Zone is experiencing a service disruption and you
    # specify instance IDs in the affected zone, or do not specify any
    # instance IDs at all, the call fails. If you specify only instance IDs
    # in an unaffected zone, the call works normally.
    #
    # For more information, see [Burstable performance
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/burstable-performance-instances.html)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_instance_credit_specifications, "DescribeInstanceCreditSpecifications", ::AWS::EC2::DescribeInstanceCreditSpecificationsRequest, ::AWS::EC2::DescribeInstanceCreditSpecificationsResponse, ec2: true

    # Describes the tag keys that are registered to appear in scheduled
    # event notifications for resources in the current Region.
    query_operation describe_instance_event_notification_attributes, "DescribeInstanceEventNotificationAttributes", ::AWS::EC2::DescribeInstanceEventNotificationAttributesRequest, ::AWS::EC2::DescribeInstanceEventNotificationAttributesResponse, ec2: true

    # Describes the specified event windows or all event windows.
    #
    # If you specify event window IDs, the output includes information for
    # only the specified event windows. If you specify filters, the output
    # includes information for only those event windows that meet the filter
    # criteria. If you do not specify event windows IDs or filters, the
    # output includes information for all event windows, which can affect
    # performance. We recommend that you use pagination to ensure that the
    # operation returns quickly and successfully.
    #
    # For more information, see [Define event windows for scheduled
    # events](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/event-windows.html)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_instance_event_windows, "DescribeInstanceEventWindows", ::AWS::EC2::DescribeInstanceEventWindowsRequest, ::AWS::EC2::DescribeInstanceEventWindowsResponse, ec2: true

    # Describes the AMI that was used to launch an instance, even if the AMI
    # is deprecated, deregistered, made private (no longer public or shared
    # with your account), or not allowed.
    #
    # If you specify instance IDs, the output includes information for only
    # the specified instances. If you specify filters, the output includes
    # information for only those instances that meet the filter criteria. If
    # you do not specify instance IDs or filters, the output includes
    # information for all instances, which can affect performance.
    #
    # If you specify an instance ID that is not valid, an instance that
    # doesn't exist, or an instance that you do not own, an error
    # (`InvalidInstanceID.NotFound`) is returned.
    #
    # Recently terminated instances might appear in the returned results.
    # This interval is usually less than one hour.
    #
    # In the rare case where an Availability Zone is experiencing a service
    # disruption and you specify instance IDs that are in the affected
    # Availability Zone, or do not specify any instance IDs at all, the call
    # fails. If you specify only instance IDs that are in an unaffected
    # Availability Zone, the call works normally.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_instance_image_metadata, "DescribeInstanceImageMetadata", ::AWS::EC2::DescribeInstanceImageMetadataRequest, ::AWS::EC2::DescribeInstanceImageMetadataResponse, ec2: true

    # Describes the specified instances or all instances.
    #
    # If you specify instance IDs, the output includes information for only
    # the specified instances. If you specify filters, the output includes
    # information for only those instances that meet the filter criteria. If
    # you do not specify instance IDs or filters, the output includes
    # information for all instances, which can affect performance. We
    # recommend that you use pagination to ensure that the operation returns
    # quickly and successfully.
    #
    # The response includes SQL license exemption status information for
    # instances registered with the SQL LE service, providing visibility
    # into license exemption configuration and status.
    #
    # If you specify an instance ID that is not valid, an error is returned.
    # If you specify an instance that you do not own, it is not included in
    # the output.
    #
    # Recently terminated instances might appear in the returned results.
    # This interval is usually less than one hour.
    #
    # If you describe instances in the rare case where an Availability Zone
    # is experiencing a service disruption and you specify instance IDs that
    # are in the affected zone, or do not specify any instance IDs at all,
    # the call fails. If you describe instances and specify only instance
    # IDs that are in an unaffected zone, the call works normally.
    #
    # The Amazon EC2 API follows an eventual consistency model. This means
    # that the result of an API command you run that creates or modifies
    # resources might not be immediately available to all subsequent
    # commands you run. For guidance on how to manage eventual consistency,
    # see [Eventual consistency in the Amazon EC2
    # API](https://docs.aws.amazon.com/ec2/latest/devguide/eventual-consistency.html)
    # in the *Amazon EC2 Developer Guide*.
    #
    # **Important:**
    #
    # We strongly recommend using only paginated requests. Unpaginated
    # requests are susceptible to throttling and timeouts.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_instances, "DescribeInstances", ::AWS::EC2::DescribeInstancesRequest, ::AWS::EC2::DescribeInstancesResponse, ec2: true

    # Describes the historical SQL Server High Availability states for
    # Amazon EC2 instances that are enabled for Amazon EC2 High Availability
    # for SQL Server monitoring.
    query_operation describe_instance_sql_ha_history_states, "DescribeInstanceSqlHaHistoryStates", ::AWS::EC2::DescribeInstanceSqlHaHistoryStatesRequest, ::AWS::EC2::DescribeInstanceSqlHaHistoryStatesResponse, ec2: true

    # Describes the SQL Server High Availability states for Amazon EC2
    # instances that are enabled for Amazon EC2 High Availability for SQL
    # Server monitoring.
    query_operation describe_instance_sql_ha_states, "DescribeInstanceSqlHaStates", ::AWS::EC2::DescribeInstanceSqlHaStatesRequest, ::AWS::EC2::DescribeInstanceSqlHaStatesResponse, ec2: true

    # Describes the status of the specified instances or all of your
    # instances. By default, only running instances are described, unless
    # you specifically indicate to return the status of all instances.
    #
    # Instance status includes the following components:
    #
    # - **Status checks** - Amazon EC2 performs status checks on running EC2
    #   instances to identify hardware and software issues. For more
    #   information, see [Status checks for your
    #   instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/monitoring-system-instance-status-check.html)
    #   and [Troubleshoot instances with failed status
    #   checks](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/TroubleshootingInstances.html)
    #   in the *Amazon EC2 User Guide*.
    # - **Application status checks** - Amazon EC2 reports application-level
    #   health status for instances, indicating whether applications running
    #   on the instance are functioning properly.
    # - **Performance status checks** - Amazon EC2 monitors for hardware
    #   issues that affect the performance of accelerated computing
    #   instances without making the instance unreachable. Performance
    #   status checks run only on supported accelerated instance types. For
    #   more information, see [Status checks for your
    #   instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/monitoring-system-instance-status-check.html)
    #   in the *Amazon EC2 User Guide*.
    # - **Scheduled events** - Amazon EC2 can schedule events (such as
    #   reboot, stop, or terminate) for your instances related to hardware
    #   issues, software updates, or system maintenance. For more
    #   information, see [Scheduled events for your
    #   instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/monitoring-instances-status-check_sched.html)
    #   in the *Amazon EC2 User Guide*.
    # - **Instance state** - You can manage your instances from the moment
    #   you launch them through their termination. For more information, see
    #   [Instance
    #   lifecycle](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-lifecycle.html)
    #   in the *Amazon EC2 User Guide*.
    #
    # The Amazon EC2 API follows an eventual consistency model. This means
    # that the result of an API command you run that creates or modifies
    # resources might not be immediately available to all subsequent
    # commands you run. For guidance on how to manage eventual consistency,
    # see [Eventual consistency in the Amazon EC2
    # API](https://docs.aws.amazon.com/ec2/latest/devguide/eventual-consistency.html)
    # in the *Amazon EC2 Developer Guide*.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_instance_status, "DescribeInstanceStatus", ::AWS::EC2::DescribeInstanceStatusRequest, ::AWS::EC2::DescribeInstanceStatusResponse, ec2: true

    # Describes a tree-based hierarchy that represents the physical host
    # placement of your EC2 instances within an Availability Zone or Local
    # Zone. You can use this information to determine the relative proximity
    # of your EC2 instances within the Amazon Web Services network to
    # support your tightly coupled workloads.
    #
    # Instance topology is supported for specific instance types only. For
    # more information, see [Prerequisites for Amazon EC2 instance
    # topology](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-topology-prerequisites.html)
    # in the *Amazon EC2 User Guide*.
    #
    # **Note:**
    #
    # The Amazon EC2 API follows an eventual consistency model due to the
    # distributed nature of the system supporting it. As a result, when you
    # call the DescribeInstanceTopology API command immediately after
    # launching instances, the response might return a `null` value for
    # `capacityBlockId` because the data might not have fully propagated
    # across all subsystems. For more information, see [Eventual consistency
    # in the Amazon EC2
    # API](https://docs.aws.amazon.com/ec2/latest/devguide/eventual-consistency.html)
    # in the *Amazon EC2 Developer Guide*.
    #
    # For more information, see [Amazon EC2
    # topology](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-topology.html)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_instance_topology, "DescribeInstanceTopology", ::AWS::EC2::DescribeInstanceTopologyRequest, ::AWS::EC2::DescribeInstanceTopologyResponse, ec2: true

    # Lists the instance types that are offered for the specified location.
    # If no location is specified, the default is to list the instance types
    # that are offered in the current Region.
    query_operation describe_instance_type_offerings, "DescribeInstanceTypeOfferings", ::AWS::EC2::DescribeInstanceTypeOfferingsRequest, ::AWS::EC2::DescribeInstanceTypeOfferingsResponse, ec2: true

    # Describes the specified instance types. By default, all instance types
    # for the current Region are described. Alternatively, you can filter
    # the results. To include instance types that are not supported in the
    # current Region, set `IncludeUnsupportedInRegion` to `true`.
    query_operation describe_instance_types, "DescribeInstanceTypes", ::AWS::EC2::DescribeInstanceTypesRequest, ::AWS::EC2::DescribeInstanceTypesResponse, ec2: true

    # Describes your internet gateways. The default is to describe all your
    # internet gateways. Alternatively, you can specify specific internet
    # gateway IDs or filter the results to include only the internet
    # gateways that match specific criteria.
    query_operation describe_internet_gateways, "DescribeInternetGateways", ::AWS::EC2::DescribeInternetGatewaysRequest, ::AWS::EC2::DescribeInternetGatewaysResponse, ec2: true

    # Describes your Autonomous System Numbers (ASNs), their provisioning
    # statuses, and the BYOIP CIDRs with which they are associated. For more
    # information, see [Tutorial: Bring your ASN to
    # IPAM](https://docs.aws.amazon.com/vpc/latest/ipam/tutorials-byoasn.html)
    # in the *Amazon VPC IPAM guide*.
    query_operation describe_ipam_byoasn, "DescribeIpamByoasn", ::AWS::EC2::DescribeIpamByoasnRequest, ::AWS::EC2::DescribeIpamByoasnResponse, ec2: true

    # Describe verification tokens.
    #
    # A verification token is an Amazon Web Services-generated random value
    # that you can use to prove ownership of an external resource. For
    # example, you can use a verification token to validate that you control
    # a public IP address range when you bring an IP address range to Amazon
    # Web Services (BYOIP).
    query_operation describe_ipam_external_resource_verification_tokens, "DescribeIpamExternalResourceVerificationTokens", ::AWS::EC2::DescribeIpamExternalResourceVerificationTokensRequest, ::AWS::EC2::DescribeIpamExternalResourceVerificationTokensResponse, ec2: true

    # Describes one or more IPAM internet registry associations. We
    # recommend using pagination to ensure that the operation returns
    # quickly and successfully.
    query_operation describe_ipam_internet_registry_associations, "DescribeIpamInternetRegistryAssociations", ::AWS::EC2::DescribeIpamInternetRegistryAssociationsRequest, ::AWS::EC2::DescribeIpamInternetRegistryAssociationsResponse, ec2: true

    # Describes one or more IPAM policies.
    #
    # An IPAM policy is a set of rules that define how public IPv4 addresses
    # from IPAM pools are allocated to Amazon Web Services resources. Each
    # rule maps an Amazon Web Services service to IPAM pools that the
    # service will use to get IP addresses. A single policy can have
    # multiple rules and be applied to multiple Amazon Web Services Regions.
    # If the IPAM pool run out of addresses then the services fallback to
    # Amazon-provided IP addresses. A policy can be applied to an individual
    # Amazon Web Services account or an entity within Amazon Web Services
    # Organizations.
    query_operation describe_ipam_policies, "DescribeIpamPolicies", ::AWS::EC2::DescribeIpamPoliciesRequest, ::AWS::EC2::DescribeIpamPoliciesResponse, ec2: true

    # Describes IPAM pool allocations. You can describe all allocations
    # owned by you across all pools, or you can describe specific
    # allocations by ID.
    #
    # If you specify `IpamPoolAllocationIds`, the results include only the
    # specified allocations. If you do not specify `IpamPoolAllocationIds`,
    # the results include all allocations owned by you. You can use
    # `Filters` to narrow the results.
    #
    # **Note:**
    #
    # This action returns only allocations directly owned by you. To view
    # all allocations in a pool you own or that has been shared with you,
    # including allocations owned by other accounts, use
    # [GetIpamPoolAllocations](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_GetIpamPoolAllocations.html).
    query_operation describe_ipam_pool_allocations, "DescribeIpamPoolAllocations", ::AWS::EC2::DescribeIpamPoolAllocationsRequest, ::AWS::EC2::DescribeIpamPoolAllocationsResponse, ec2: true

    # Get information about your IPAM pools.
    query_operation describe_ipam_pools, "DescribeIpamPools", ::AWS::EC2::DescribeIpamPoolsRequest, ::AWS::EC2::DescribeIpamPoolsResponse, ec2: true

    # Describes one or more IPAM prefix list resolvers. Use this operation
    # to view the configuration, status, and properties of your resolvers.
    query_operation describe_ipam_prefix_list_resolvers, "DescribeIpamPrefixListResolvers", ::AWS::EC2::DescribeIpamPrefixListResolversRequest, ::AWS::EC2::DescribeIpamPrefixListResolversResponse, ec2: true

    # Describes one or more IPAM prefix list resolver Targets. Use this
    # operation to view the configuration and status of resolver targets.
    query_operation describe_ipam_prefix_list_resolver_targets, "DescribeIpamPrefixListResolverTargets", ::AWS::EC2::DescribeIpamPrefixListResolverTargetsRequest, ::AWS::EC2::DescribeIpamPrefixListResolverTargetsResponse, ec2: true

    # Describes IPAM resource discoveries. A resource discovery is an IPAM
    # component that enables IPAM to manage and monitor resources that
    # belong to the owning account.
    query_operation describe_ipam_resource_discoveries, "DescribeIpamResourceDiscoveries", ::AWS::EC2::DescribeIpamResourceDiscoveriesRequest, ::AWS::EC2::DescribeIpamResourceDiscoveriesResponse, ec2: true

    # Describes resource discovery association with an Amazon VPC IPAM. An
    # associated resource discovery is a resource discovery that has been
    # associated with an IPAM..
    query_operation describe_ipam_resource_discovery_associations, "DescribeIpamResourceDiscoveryAssociations", ::AWS::EC2::DescribeIpamResourceDiscoveryAssociationsRequest, ::AWS::EC2::DescribeIpamResourceDiscoveryAssociationsResponse, ec2: true

    # Get information about your IPAM pools.
    #
    # For more information, see [What is
    # IPAM?](https://docs.aws.amazon.com/vpc/latest/ipam/what-is-it-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation describe_ipams, "DescribeIpams", ::AWS::EC2::DescribeIpamsRequest, ::AWS::EC2::DescribeIpamsResponse, ec2: true

    # Get information about your IPAM scopes.
    query_operation describe_ipam_scopes, "DescribeIpamScopes", ::AWS::EC2::DescribeIpamScopesRequest, ::AWS::EC2::DescribeIpamScopesResponse, ec2: true

    # Describes your IPv6 address pools.
    query_operation describe_ipv6_pools, "DescribeIpv6Pools", ::AWS::EC2::DescribeIpv6PoolsRequest, ::AWS::EC2::DescribeIpv6PoolsResponse, ec2: true

    # Describes the specified key pairs or all of your key pairs.
    #
    # For more information about key pairs, see [Amazon EC2 key
    # pairs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-key-pairs.html)
    # 				in the *Amazon EC2 User Guide*.
    query_operation describe_key_pairs, "DescribeKeyPairs", ::AWS::EC2::DescribeKeyPairsRequest, ::AWS::EC2::DescribeKeyPairsResponse, ec2: true

    # Describes one or more launch templates.
    query_operation describe_launch_templates, "DescribeLaunchTemplates", ::AWS::EC2::DescribeLaunchTemplatesRequest, ::AWS::EC2::DescribeLaunchTemplatesResponse, ec2: true

    # Describes one or more versions of a specified launch template. You can
    # describe all versions, individual versions, or a range of versions.
    # You can also describe all the latest versions or all the default
    # versions of all the launch templates in your account.
    query_operation describe_launch_template_versions, "DescribeLaunchTemplateVersions", ::AWS::EC2::DescribeLaunchTemplateVersionsRequest, ::AWS::EC2::DescribeLaunchTemplateVersionsResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Describes one or more local gateway route tables. By default, all
    # local gateway route tables are described. Alternatively, you can
    # filter the results.
    query_operation describe_local_gateway_route_tables, "DescribeLocalGatewayRouteTables", ::AWS::EC2::DescribeLocalGatewayRouteTablesRequest, ::AWS::EC2::DescribeLocalGatewayRouteTablesResponse, ec2: true

    # Describes the associations between virtual interface groups and local
    # gateway route tables.
    query_operation describe_local_gateway_route_table_virtual_interface_group_associations, "DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociations", ::AWS::EC2::DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociationsRequest, ::AWS::EC2::DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociationsResponse, ec2: true

    # Describes the specified associations between VPCs and local gateway
    # route tables.
    query_operation describe_local_gateway_route_table_vpc_associations, "DescribeLocalGatewayRouteTableVpcAssociations", ::AWS::EC2::DescribeLocalGatewayRouteTableVpcAssociationsRequest, ::AWS::EC2::DescribeLocalGatewayRouteTableVpcAssociationsResponse, ec2: true

    # Describes one or more local gateways. By default, all local gateways
    # are described. Alternatively, you can filter the results.
    query_operation describe_local_gateways, "DescribeLocalGateways", ::AWS::EC2::DescribeLocalGatewaysRequest, ::AWS::EC2::DescribeLocalGatewaysResponse, ec2: true

    # Describes the specified local gateway virtual interface groups.
    query_operation describe_local_gateway_virtual_interface_groups, "DescribeLocalGatewayVirtualInterfaceGroups", ::AWS::EC2::DescribeLocalGatewayVirtualInterfaceGroupsRequest, ::AWS::EC2::DescribeLocalGatewayVirtualInterfaceGroupsResponse, ec2: true

    # Describes the specified local gateway virtual interfaces.
    query_operation describe_local_gateway_virtual_interfaces, "DescribeLocalGatewayVirtualInterfaces", ::AWS::EC2::DescribeLocalGatewayVirtualInterfacesRequest, ::AWS::EC2::DescribeLocalGatewayVirtualInterfacesResponse, ec2: true

    # Describes the lock status for a snapshot.
    query_operation describe_locked_snapshots, "DescribeLockedSnapshots", ::AWS::EC2::DescribeLockedSnapshotsRequest, ::AWS::EC2::DescribeLockedSnapshotsResponse, ec2: true

    # Describes the specified EC2 Mac Dedicated Host or all of your EC2 Mac
    # Dedicated Hosts.
    query_operation describe_mac_hosts, "DescribeMacHosts", ::AWS::EC2::DescribeMacHostsRequest, ::AWS::EC2::DescribeMacHostsResponse, ec2: true

    # Describes a System Integrity Protection (SIP) modification task or
    # volume ownership delegation task for an Amazon EC2 Mac instance. For
    # more information, see [Configure SIP for Amazon EC2
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/mac-sip-settings.html#mac-sip-configure)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_mac_modification_tasks, "DescribeMacModificationTasks", ::AWS::EC2::DescribeMacModificationTasksRequest, ::AWS::EC2::DescribeMacModificationTasksResponse, ec2: true

    # Describes your managed prefix lists and any Amazon Web
    # Services-managed prefix lists.
    query_operation describe_managed_prefix_lists, "DescribeManagedPrefixLists", ::AWS::EC2::DescribeManagedPrefixListsRequest, ::AWS::EC2::DescribeManagedPrefixListsResponse, ec2: true

    # Describes the specified metric categories, or all of your metric
    # categories.
    #
    # For more information, see [Use metric categories for additional
    # metrics](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/manage-detailed-monitoring.html#detailed-monitoring-metric-categories)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_metric_categories, "DescribeMetricCategories", ::AWS::EC2::DescribeMetricCategoriesRequest, ::AWS::EC2::DescribeMetricCategoriesResponse, ec2: true

    # **Note:**
    #
    # This action is deprecated.
    #
    # Describes your Elastic IP addresses that are being moved from or being
    # restored to the EC2-Classic platform. This request does not return
    # information about any other Elastic IP addresses in your account.
    query_operation describe_moving_addresses, "DescribeMovingAddresses", ::AWS::EC2::DescribeMovingAddressesRequest, ::AWS::EC2::DescribeMovingAddressesResponse, ec2: true

    # Describes your NAT gateways. The default is to describe all your NAT
    # gateways. Alternatively, you can specify specific NAT gateway IDs or
    # filter the results to include only the NAT gateways that match
    # specific criteria.
    query_operation describe_nat_gateways, "DescribeNatGateways", ::AWS::EC2::DescribeNatGatewaysRequest, ::AWS::EC2::DescribeNatGatewaysResponse, ec2: true

    # Describes your network ACLs. The default is to describe all your
    # network ACLs. Alternatively, you can specify specific network ACL IDs
    # or filter the results to include only the network ACLs that match
    # specific criteria.
    #
    # For more information, see [Network
    # ACLs](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-network-acls.html)
    # in the 				*Amazon VPC User Guide*.
    query_operation describe_network_acls, "DescribeNetworkAcls", ::AWS::EC2::DescribeNetworkAclsRequest, ::AWS::EC2::DescribeNetworkAclsResponse, ec2: true

    # Describes one or more of your flex cost allocation policies. We
    # recommend using pagination to ensure that the operation returns
    # quickly and successfully.
    query_operation describe_networking_flex_cost_allocation_policies, "DescribeNetworkingFlexCostAllocationPolicies", ::AWS::EC2::DescribeNetworkingFlexCostAllocationPoliciesRequest, ::AWS::EC2::DescribeNetworkingFlexCostAllocationPoliciesResponse, ec2: true

    # Describes the associations between your flex cost allocation policies
    # and network resources. We recommend using pagination to ensure that
    # the operation returns quickly and successfully.
    query_operation describe_networking_flex_cost_allocation_policy_associations, "DescribeNetworkingFlexCostAllocationPolicyAssociations", ::AWS::EC2::DescribeNetworkingFlexCostAllocationPolicyAssociationsRequest, ::AWS::EC2::DescribeNetworkingFlexCostAllocationPolicyAssociationsResponse, ec2: true

    # Describes the specified Network Access Scope analyses.
    query_operation describe_network_insights_access_scope_analyses, "DescribeNetworkInsightsAccessScopeAnalyses", ::AWS::EC2::DescribeNetworkInsightsAccessScopeAnalysesRequest, ::AWS::EC2::DescribeNetworkInsightsAccessScopeAnalysesResponse, ec2: true

    # Describes the specified Network Access Scopes.
    query_operation describe_network_insights_access_scopes, "DescribeNetworkInsightsAccessScopes", ::AWS::EC2::DescribeNetworkInsightsAccessScopesRequest, ::AWS::EC2::DescribeNetworkInsightsAccessScopesResponse, ec2: true

    # Describes one or more of your network insights analyses.
    query_operation describe_network_insights_analyses, "DescribeNetworkInsightsAnalyses", ::AWS::EC2::DescribeNetworkInsightsAnalysesRequest, ::AWS::EC2::DescribeNetworkInsightsAnalysesResponse, ec2: true

    # Describes one or more of your paths.
    query_operation describe_network_insights_paths, "DescribeNetworkInsightsPaths", ::AWS::EC2::DescribeNetworkInsightsPathsRequest, ::AWS::EC2::DescribeNetworkInsightsPathsResponse, ec2: true

    # Describes a network interface attribute. You can specify only one
    # attribute at a time.
    query_operation describe_network_interface_attribute, "DescribeNetworkInterfaceAttribute", ::AWS::EC2::DescribeNetworkInterfaceAttributeRequest, ::AWS::EC2::DescribeNetworkInterfaceAttributeResponse, ec2: true

    # Describes the permissions for your network interfaces.
    query_operation describe_network_interface_permissions, "DescribeNetworkInterfacePermissions", ::AWS::EC2::DescribeNetworkInterfacePermissionsRequest, ::AWS::EC2::DescribeNetworkInterfacePermissionsResponse, ec2: true

    # Describes the specified network interfaces or all your network
    # interfaces.
    #
    # If you have a large number of network interfaces, the operation fails
    # unless you use pagination or one of the following filters:
    # `attachment.instance-id`, `group-id`, `mac-address`,
    # `private-dns-name`, `private-ip-address`, `subnet-id`, or `vpc-id`.
    #
    # **Important:**
    #
    # We strongly recommend using only paginated requests. Unpaginated
    # requests are susceptible to throttling and timeouts.
    query_operation describe_network_interfaces, "DescribeNetworkInterfaces", ::AWS::EC2::DescribeNetworkInterfacesRequest, ::AWS::EC2::DescribeNetworkInterfacesResponse, ec2: true

    # Describes the Outposts link aggregation groups (LAGs).
    #
    # **Note:**
    #
    # LAGs are only available for second-generation Outposts racks at this
    # time.
    query_operation describe_outpost_lags, "DescribeOutpostLags", ::AWS::EC2::DescribeOutpostLagsRequest, ::AWS::EC2::DescribeOutpostLagsResponse, ec2: true

    # Describes the specified placement groups or all of your placement
    # groups.
    #
    # **Note:**
    #
    # To describe a specific placement group that is *shared* with your
    # account, you must specify the ID of the placement group using the
    # `GroupId` parameter. Specifying the name of a *shared* placement group
    # using the `GroupNames` parameter will result in an error.
    #
    # For more information, see [Placement
    # groups](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/placement-groups.html)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_placement_groups, "DescribePlacementGroups", ::AWS::EC2::DescribePlacementGroupsRequest, ::AWS::EC2::DescribePlacementGroupsResponse, ec2: true

    # Describes available Amazon Web Services services in a prefix list
    # format, which includes the prefix list name and prefix list ID of the
    # service and the IP address range for the service.
    query_operation describe_prefix_lists, "DescribePrefixLists", ::AWS::EC2::DescribePrefixListsRequest, ::AWS::EC2::DescribePrefixListsResponse, ec2: true

    # Describes the ID format settings for the root user and all IAM roles
    # and IAM users that have explicitly specified a longer ID (17-character
    # ID) preference.
    #
    # By default, all IAM roles and IAM users default to the same ID
    # settings as the root user, unless they explicitly override the
    # settings. This request is useful for identifying those IAM users and
    # IAM roles that have overridden the default ID settings.
    #
    # The following resource types support longer IDs: `bundle` |
    # `conversion-task` | `customer-gateway` | `dhcp-options` |
    # `elastic-ip-allocation` | `elastic-ip-association` | `export-task` |
    # `flow-log` | `image` | `import-task` | `instance` | `internet-gateway`
    # | `network-acl` | `network-acl-association` | `network-interface` |
    # `network-interface-attachment` | `prefix-list` | `reservation` |
    # `route-table` | `route-table-association` | `security-group` |
    # `snapshot` | `subnet` | `subnet-cidr-block-association` | `volume` |
    # `vpc` | `vpc-cidr-block-association` | `vpc-endpoint` |
    # `vpc-peering-connection` | `vpn-connection` | `vpn-gateway`.
    query_operation describe_principal_id_format, "DescribePrincipalIdFormat", ::AWS::EC2::DescribePrincipalIdFormatRequest, ::AWS::EC2::DescribePrincipalIdFormatResponse, ec2: true

    # Describes the specified IPv4 address pools.
    query_operation describe_public_ipv4_pools, "DescribePublicIpv4Pools", ::AWS::EC2::DescribePublicIpv4PoolsRequest, ::AWS::EC2::DescribePublicIpv4PoolsResponse, ec2: true

    # Describes the Regions that are enabled for your account, or all
    # Regions.
    #
    # For a list of the Regions supported by Amazon EC2, see [Amazon EC2
    # service
    # endpoints](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-endpoints.html).
    #
    # For information about enabling and disabling Regions for your account,
    # see [Specify which Amazon Web Services Regions your account can
    # use](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-regions.html)
    # in the *Amazon Web Services Account Management Reference Guide*.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_regions, "DescribeRegions", ::AWS::EC2::DescribeRegionsRequest, ::AWS::EC2::DescribeRegionsResponse, ec2: true

    # Describes a root volume replacement task. For more information, see
    # [Replace a root
    # volume](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/replace-root.html)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_replace_root_volume_tasks, "DescribeReplaceRootVolumeTasks", ::AWS::EC2::DescribeReplaceRootVolumeTasksRequest, ::AWS::EC2::DescribeReplaceRootVolumeTasksResponse, ec2: true

    # Describes one or more of the Reserved Instances that you purchased.
    #
    # For more information about Reserved Instances, see [Reserved
    # Instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/concepts-on-demand-reserved-instances.html)
    # in the *Amazon EC2 User Guide*.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_reserved_instances, "DescribeReservedInstances", ::AWS::EC2::DescribeReservedInstancesRequest, ::AWS::EC2::DescribeReservedInstancesResponse, ec2: true

    # Describes your account's Reserved Instance listings in the Reserved
    # Instance Marketplace.
    #
    # The Reserved Instance Marketplace matches sellers who want to resell
    # Reserved Instance capacity that they no longer need with buyers who
    # want to purchase additional capacity. Reserved Instances bought and
    # sold through the Reserved Instance Marketplace work like any other
    # Reserved Instances.
    #
    # As a seller, you choose to list some or all of your Reserved
    # Instances, and you specify the upfront price to receive for them. Your
    # Reserved Instances are then listed in the Reserved Instance
    # Marketplace and are available for purchase.
    #
    # As a buyer, you specify the configuration of the Reserved Instance to
    # purchase, and the Marketplace matches what you're searching for with
    # what's available. The Marketplace first sells the lowest priced
    # Reserved Instances to you, and continues to sell available Reserved
    # Instance listings to you until your demand is met. You are charged
    # based on the total price of all of the listings that you purchase.
    #
    # For more information, see [Sell in the Reserved Instance
    # Marketplace](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ri-market-general.html)
    # in the *Amazon EC2 User Guide*.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_reserved_instances_listings, "DescribeReservedInstancesListings", ::AWS::EC2::DescribeReservedInstancesListingsRequest, ::AWS::EC2::DescribeReservedInstancesListingsResponse, ec2: true

    # Describes the modifications made to your Reserved Instances. If no
    # parameter is specified, information about all your Reserved Instances
    # modification requests is returned. If a modification ID is specified,
    # only information about the specific modification is returned.
    #
    # For more information, see [Modify Reserved
    # Instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ri-modifying.html)
    # in the *Amazon EC2 User Guide*.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_reserved_instances_modifications, "DescribeReservedInstancesModifications", ::AWS::EC2::DescribeReservedInstancesModificationsRequest, ::AWS::EC2::DescribeReservedInstancesModificationsResponse, ec2: true

    # Describes Reserved Instance offerings that are available for purchase.
    # With Reserved Instances, you purchase the right to launch instances
    # for a period of time. During that time period, you do not receive
    # insufficient capacity errors, and you pay a lower usage rate than the
    # rate charged for On-Demand instances for the actual time used.
    #
    # If you have listed your own Reserved Instances for sale in the
    # Reserved Instance Marketplace, they will be excluded from these
    # results. This is to ensure that you do not purchase your own Reserved
    # Instances.
    #
    # For more information, see [Sell in the Reserved Instance
    # Marketplace](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ri-market-general.html)
    # in the *Amazon EC2 User Guide*.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_reserved_instances_offerings, "DescribeReservedInstancesOfferings", ::AWS::EC2::DescribeReservedInstancesOfferingsRequest, ::AWS::EC2::DescribeReservedInstancesOfferingsResponse, ec2: true

    # Describes one or more route server endpoints.
    #
    # A route server endpoint is an Amazon Web Services-managed component
    # inside a subnet that facilitates [BGP (Border Gateway
    # Protocol)](https://en.wikipedia.org/wiki/Border_Gateway_Protocol)
    # connections between your route server and your BGP peers.
    #
    # For more information see [Dynamic routing in your VPC with VPC Route
    # Server](https://docs.aws.amazon.com/vpc/latest/userguide/dynamic-routing-route-server.html)
    # in the *Amazon VPC User Guide*.
    query_operation describe_route_server_endpoints, "DescribeRouteServerEndpoints", ::AWS::EC2::DescribeRouteServerEndpointsRequest, ::AWS::EC2::DescribeRouteServerEndpointsResponse, ec2: true

    # Describes one or more route server peers.
    #
    # A route server peer is a session between a route server endpoint and
    # the device deployed in Amazon Web Services (such as a firewall
    # appliance or other network security function running on an EC2
    # instance). The device must meet these requirements:
    #
    # - Have an elastic network interface in the VPC
    # - Support BGP (Border Gateway Protocol)
    # - Can initiate BGP sessions
    #
    # For more information see [Dynamic routing in your VPC with VPC Route
    # Server](https://docs.aws.amazon.com/vpc/latest/userguide/dynamic-routing-route-server.html)
    # in the *Amazon VPC User Guide*.
    query_operation describe_route_server_peers, "DescribeRouteServerPeers", ::AWS::EC2::DescribeRouteServerPeersRequest, ::AWS::EC2::DescribeRouteServerPeersResponse, ec2: true

    # Describes one or more route servers.
    #
    # Amazon VPC Route Server simplifies routing for traffic between
    # workloads that are deployed within a VPC and its internet gateways.
    # With this feature, VPC Route Server dynamically updates VPC and
    # internet gateway route tables with your preferred IPv4 or IPv6 routes
    # to achieve routing fault tolerance for those workloads. This enables
    # you to automatically reroute traffic within a VPC, which increases the
    # manageability of VPC routing and interoperability with third-party
    # workloads.
    #
    # Route server supports the follow route table types:
    #
    # - VPC route tables not associated with subnets
    # - Subnet route tables
    # - Internet gateway route tables
    #
    # Route server does not support route tables associated with virtual
    # private gateways. To propagate routes into a transit gateway route
    # table, use [Transit Gateway
    # Connect](https://docs.aws.amazon.com/vpc/latest/tgw/tgw-connect.html).
    #
    # For more information see [Dynamic routing in your VPC with VPC Route
    # Server](https://docs.aws.amazon.com/vpc/latest/userguide/dynamic-routing-route-server.html)
    # in the *Amazon VPC User Guide*.
    query_operation describe_route_servers, "DescribeRouteServers", ::AWS::EC2::DescribeRouteServersRequest, ::AWS::EC2::DescribeRouteServersResponse, ec2: true

    # Describes your route tables. The default is to describe all your route
    # tables. Alternatively, you can specify specific route table IDs or
    # filter the results to include only the route tables that match
    # specific criteria.
    #
    # Each subnet in your VPC must be associated with a route table. If a
    # subnet is not explicitly associated with any route table, it is
    # implicitly associated with the main route table. This command does not
    # return the subnet ID for implicit associations.
    #
    # For more information, see [Route
    # tables](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Route_Tables.html)
    # in the 				*Amazon VPC User Guide*.
    query_operation describe_route_tables, "DescribeRouteTables", ::AWS::EC2::DescribeRouteTablesRequest, ::AWS::EC2::DescribeRouteTablesResponse, ec2: true

    # Finds available schedules that meet the specified criteria.
    #
    # You can search for an available schedule no more than 3 months in
    # advance. You must meet the minimum required duration of 1,200 hours
    # per year. For example, the minimum daily schedule is 4 hours, the
    # minimum weekly schedule is 24 hours, and the minimum monthly schedule
    # is 100 hours.
    #
    # After you find a schedule that meets your needs, call
    # PurchaseScheduledInstances to purchase Scheduled Instances with that
    # schedule.
    query_operation describe_scheduled_instance_availability, "DescribeScheduledInstanceAvailability", ::AWS::EC2::DescribeScheduledInstanceAvailabilityRequest, ::AWS::EC2::DescribeScheduledInstanceAvailabilityResponse, ec2: true

    # Describes the specified Scheduled Instances or all your Scheduled
    # Instances.
    query_operation describe_scheduled_instances, "DescribeScheduledInstances", ::AWS::EC2::DescribeScheduledInstancesRequest, ::AWS::EC2::DescribeScheduledInstancesResponse, ec2: true

    # Describes one or more of your secondary interfaces.
    query_operation describe_secondary_interfaces, "DescribeSecondaryInterfaces", ::AWS::EC2::DescribeSecondaryInterfacesRequest, ::AWS::EC2::DescribeSecondaryInterfacesResponse, ec2: true

    # Describes one or more secondary network ACL associations.
    query_operation describe_secondary_network_acl_associations, "DescribeSecondaryNetworkAclAssociations", ::AWS::EC2::DescribeSecondaryNetworkAclAssociationsRequest, ::AWS::EC2::DescribeSecondaryNetworkAclAssociationsResponse, ec2: true

    # Describes the entries in your secondary network ACLs.
    query_operation describe_secondary_network_acl_entries, "DescribeSecondaryNetworkAclEntries", ::AWS::EC2::DescribeSecondaryNetworkAclEntriesRequest, ::AWS::EC2::DescribeSecondaryNetworkAclEntriesResponse, ec2: true

    # Describes one or more secondary network ACLs.
    query_operation describe_secondary_network_acls, "DescribeSecondaryNetworkAcls", ::AWS::EC2::DescribeSecondaryNetworkAclsRequest, ::AWS::EC2::DescribeSecondaryNetworkAclsResponse, ec2: true

    # Describes one or more secondary networks.
    query_operation describe_secondary_networks, "DescribeSecondaryNetworks", ::AWS::EC2::DescribeSecondaryNetworksRequest, ::AWS::EC2::DescribeSecondaryNetworksResponse, ec2: true

    # Describes one or more of your secondary subnets.
    query_operation describe_secondary_subnets, "DescribeSecondarySubnets", ::AWS::EC2::DescribeSecondarySubnetsRequest, ::AWS::EC2::DescribeSecondarySubnetsResponse, ec2: true

    # Describes the VPCs on the other side of a VPC peering or Transit
    # Gateway connection that are referencing the security groups you've
    # specified in this request.
    query_operation describe_security_group_references, "DescribeSecurityGroupReferences", ::AWS::EC2::DescribeSecurityGroupReferencesRequest, ::AWS::EC2::DescribeSecurityGroupReferencesResponse, ec2: true

    # Describes one or more of your security group rules.
    query_operation describe_security_group_rules, "DescribeSecurityGroupRules", ::AWS::EC2::DescribeSecurityGroupRulesRequest, ::AWS::EC2::DescribeSecurityGroupRulesResponse, ec2: true

    # Describes the specified security groups or all of your security
    # groups.
    query_operation describe_security_groups, "DescribeSecurityGroups", ::AWS::EC2::DescribeSecurityGroupsRequest, ::AWS::EC2::DescribeSecurityGroupsResponse, ec2: true

    # Describes security group VPC associations made with
    # [AssociateSecurityGroupVpc](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_AssociateSecurityGroupVpc.html).
    query_operation describe_security_group_vpc_associations, "DescribeSecurityGroupVpcAssociations", ::AWS::EC2::DescribeSecurityGroupVpcAssociationsRequest, ::AWS::EC2::DescribeSecurityGroupVpcAssociationsResponse, ec2: true

    # Describes the Outpost service link virtual interfaces.
    query_operation describe_service_link_virtual_interfaces, "DescribeServiceLinkVirtualInterfaces", ::AWS::EC2::DescribeServiceLinkVirtualInterfacesRequest, ::AWS::EC2::DescribeServiceLinkVirtualInterfacesResponse, ec2: true

    # Describes the specified attribute of the specified snapshot. You can
    # specify only one attribute at a time.
    #
    # For more information about EBS snapshots, see [Amazon EBS
    # snapshots](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-snapshots.html)
    # in the *Amazon EBS User Guide*.
    query_operation describe_snapshot_attribute, "DescribeSnapshotAttribute", ::AWS::EC2::DescribeSnapshotAttributeRequest, ::AWS::EC2::DescribeSnapshotAttributeResponse, ec2: true

    # Describes the specified EBS snapshots available to you or all of the
    # EBS snapshots available to you.
    #
    # The snapshots available to you include public snapshots, private
    # snapshots that you own, and private snapshots owned by other Amazon
    # Web Services accounts for which you have explicit create volume
    # permissions.
    #
    # The create volume permissions fall into the following categories:
    #
    # - *public*: The owner of the snapshot granted create volume
    #   permissions for the snapshot to the `all` group. All Amazon Web
    #   Services accounts have create volume permissions for these
    #   snapshots.
    # - *explicit*: The owner of the snapshot granted create volume
    #   permissions to a specific Amazon Web Services account.
    # - *implicit*: An Amazon Web Services account has implicit create
    #   volume permissions for all snapshots it owns.
    #
    # The list of snapshots returned can be filtered by specifying snapshot
    # IDs, snapshot owners, or Amazon Web Services accounts with create
    # volume permissions. If no options are specified, Amazon EC2 returns
    # all snapshots for which you have create volume permissions.
    #
    # If you specify one or more snapshot IDs, only snapshots that have the
    # specified IDs are returned. If you specify an invalid snapshot ID, an
    # error is returned. If you specify a snapshot ID for which you do not
    # have access, it is not included in the returned results.
    #
    # If you specify one or more snapshot owners using the `OwnerIds`
    # option, only snapshots from the specified owners and for which you
    # have access are returned. The results can include the Amazon Web
    # Services account IDs of the specified owners, `amazon` for snapshots
    # owned by Amazon, or `self` for snapshots that you own.
    #
    # If you specify a list of restorable users, only snapshots with create
    # snapshot permissions for those users are returned. You can specify
    # Amazon Web Services account IDs (if you own the snapshots), `self` for
    # snapshots for which you own or have explicit permissions, or `all` for
    # public snapshots.
    #
    # If you are describing a long list of snapshots, we recommend that you
    # paginate the output to make the list more manageable. For more
    # information, see
    # [Pagination](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Query-Requests.html#api-pagination).
    #
    # For more information about EBS snapshots, see [Amazon EBS
    # snapshots](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-snapshots.html)
    # in the *Amazon EBS User Guide*.
    #
    # **Important:**
    #
    # We strongly recommend using only paginated requests. Unpaginated
    # requests are susceptible to throttling and timeouts.
    query_operation describe_snapshots, "DescribeSnapshots", ::AWS::EC2::DescribeSnapshotsRequest, ::AWS::EC2::DescribeSnapshotsResponse, ec2: true

    # Describes the storage tier status of one or more Amazon EBS snapshots.
    query_operation describe_snapshot_tier_status, "DescribeSnapshotTierStatus", ::AWS::EC2::DescribeSnapshotTierStatusRequest, ::AWS::EC2::DescribeSnapshotTierStatusResponse, ec2: true

    # Describes the data feed for Spot Instances. For more information, see
    # [Spot Instance data
    # feed](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/spot-data-feeds.html)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_spot_datafeed_subscription, "DescribeSpotDatafeedSubscription", ::AWS::EC2::DescribeSpotDatafeedSubscriptionRequest, ::AWS::EC2::DescribeSpotDatafeedSubscriptionResponse, ec2: true

    # Describes the running instances for the specified Spot Fleet.
    query_operation describe_spot_fleet_instances, "DescribeSpotFleetInstances", ::AWS::EC2::DescribeSpotFleetInstancesRequest, ::AWS::EC2::DescribeSpotFleetInstancesResponse, ec2: true

    # Describes the events for the specified Spot Fleet request during the
    # specified time.
    #
    # Spot Fleet events are delayed by up to 30 seconds before they can be
    # described. This ensures that you can query by the last evaluated time
    # and not miss a recorded event. Spot Fleet events are available for 48
    # hours.
    #
    # For more information, see [Monitor fleet events using Amazon
    # EventBridge](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/fleet-monitor.html)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_spot_fleet_request_history, "DescribeSpotFleetRequestHistory", ::AWS::EC2::DescribeSpotFleetRequestHistoryRequest, ::AWS::EC2::DescribeSpotFleetRequestHistoryResponse, ec2: true

    # Describes your Spot Fleet requests.
    #
    # Spot Fleet requests are deleted 48 hours after they are canceled and
    # their instances are terminated.
    query_operation describe_spot_fleet_requests, "DescribeSpotFleetRequests", ::AWS::EC2::DescribeSpotFleetRequestsRequest, ::AWS::EC2::DescribeSpotFleetRequestsResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Describes the specified Spot Instance requests.
    #
    # You can use `DescribeSpotInstanceRequests` to find a running Spot
    # Instance by examining the response. If the status of the Spot Instance
    # is `fulfilled`, the instance ID appears in the response and contains
    # the identifier of the instance. Alternatively, you can use
    # [DescribeInstances](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeInstances)
    # with a filter to look for instances where the instance lifecycle is
    # `spot`.
    #
    # We recommend that you set `MaxResults` to a value between 5 and 1000
    # to limit the number of items returned. This paginates the output,
    # which makes the list more manageable and returns the items faster. If
    # the list of items exceeds your `MaxResults` value, then that number of
    # items is returned along with a `NextToken` value that can be passed to
    # a subsequent `DescribeSpotInstanceRequests` request to retrieve the
    # remaining items.
    #
    # Spot Instance requests are deleted four hours after they are canceled
    # and their instances are terminated.
    query_operation describe_spot_instance_requests, "DescribeSpotInstanceRequests", ::AWS::EC2::DescribeSpotInstanceRequestsRequest, ::AWS::EC2::DescribeSpotInstanceRequestsResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Describes the Spot price history. For more information, see [Spot
    # Instance pricing
    # history](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-spot-instances-history.html)
    # in the *Amazon EC2 User Guide*.
    #
    # When you specify a start and end time, the operation returns the
    # prices of the instance types within that time range. It also returns
    # the last price change before the start time, which is the effective
    # price as of the start time.
    query_operation describe_spot_price_history, "DescribeSpotPriceHistory", ::AWS::EC2::DescribeSpotPriceHistoryRequest, ::AWS::EC2::DescribeSpotPriceHistoryResponse, ec2: true

    # Describes the stale security group rules for security groups
    # referenced across a VPC peering connection, transit gateway
    # connection, or with a security group VPC association. Rules are stale
    # when they reference a deleted security group. Rules can also be stale
    # if they reference a security group in a peer VPC for which the VPC
    # peering connection has been deleted, across a transit gateway where
    # the transit gateway has been deleted (or [the transit gateway security
    # group referencing
    # feature](https://docs.aws.amazon.com/vpc/latest/tgw/tgw-vpc-attachments.html#vpc-attachment-security)
    # has been disabled), or if a security group VPC association has been
    # disassociated.
    query_operation describe_stale_security_groups, "DescribeStaleSecurityGroups", ::AWS::EC2::DescribeStaleSecurityGroupsRequest, ::AWS::EC2::DescribeStaleSecurityGroupsResponse, ec2: true

    # Describes the progress of the AMI store tasks. You can describe the
    # store tasks for specified AMIs. If you don't specify the AMIs, you get
    # a paginated list of store tasks from the last 31 days.
    #
    # For each AMI task, the response indicates if the task is `InProgress`,
    # `Completed`, or `Failed`. For tasks `InProgress`, the response shows
    # the estimated progress as a percentage.
    #
    # Tasks are listed in reverse chronological order. Currently, only tasks
    # from the past 31 days can be viewed.
    #
    # To use this API, you must have the required permissions. For more
    # information, see [Permissions for storing and restoring AMIs using
    # S3](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/work-with-ami-store-restore.html#ami-s3-permissions)
    # in the *Amazon EC2 User Guide*.
    #
    # For more information, see [Store and restore an AMI using
    # S3](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-store-restore.html)
    # in the *Amazon EC2 User Guide*.
    query_operation describe_store_image_tasks, "DescribeStoreImageTasks", ::AWS::EC2::DescribeStoreImageTasksRequest, ::AWS::EC2::DescribeStoreImageTasksResponse, ec2: true

    # Describes your subnets. The default is to describe all your subnets.
    # Alternatively, you can specify specific subnet IDs or filter the
    # results to include only the subnets that match specific criteria.
    #
    # For more information, see
    # [Subnets](https://docs.aws.amazon.com/vpc/latest/userguide/configure-subnets.html)
    # in the 				*Amazon VPC User Guide*.
    query_operation describe_subnets, "DescribeSubnets", ::AWS::EC2::DescribeSubnetsRequest, ::AWS::EC2::DescribeSubnetsResponse, ec2: true

    # Describes the specified tags for your EC2 resources.
    #
    # For more information about tags, see [Tag your Amazon EC2
    # resources](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_Tags.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    #
    # **Important:**
    #
    # We strongly recommend using only paginated requests. Unpaginated
    # requests are susceptible to throttling and timeouts.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_tags, "DescribeTags", ::AWS::EC2::DescribeTagsRequest, ::AWS::EC2::DescribeTagsResponse, ec2: true

    # Describe traffic mirror filters that determine the traffic that is
    # mirrored.
    query_operation describe_traffic_mirror_filter_rules, "DescribeTrafficMirrorFilterRules", ::AWS::EC2::DescribeTrafficMirrorFilterRulesRequest, ::AWS::EC2::DescribeTrafficMirrorFilterRulesResponse, ec2: true

    # Describes one or more Traffic Mirror filters.
    query_operation describe_traffic_mirror_filters, "DescribeTrafficMirrorFilters", ::AWS::EC2::DescribeTrafficMirrorFiltersRequest, ::AWS::EC2::DescribeTrafficMirrorFiltersResponse, ec2: true

    # Describes one or more Traffic Mirror sessions. By default, all Traffic
    # Mirror sessions are described. Alternatively, you can filter the
    # results.
    query_operation describe_traffic_mirror_sessions, "DescribeTrafficMirrorSessions", ::AWS::EC2::DescribeTrafficMirrorSessionsRequest, ::AWS::EC2::DescribeTrafficMirrorSessionsResponse, ec2: true

    # Information about one or more Traffic Mirror targets.
    query_operation describe_traffic_mirror_targets, "DescribeTrafficMirrorTargets", ::AWS::EC2::DescribeTrafficMirrorTargetsRequest, ::AWS::EC2::DescribeTrafficMirrorTargetsResponse, ec2: true

    # Describes one or more attachments between resources and transit
    # gateways. By default, all attachments are described. Alternatively,
    # you can filter the results by attachment ID, attachment state,
    # resource ID, or resource owner.
    query_operation describe_transit_gateway_attachments, "DescribeTransitGatewayAttachments", ::AWS::EC2::DescribeTransitGatewayAttachmentsRequest, ::AWS::EC2::DescribeTransitGatewayAttachmentsResponse, ec2: true

    # Describes one or more Connect peers.
    query_operation describe_transit_gateway_connect_peers, "DescribeTransitGatewayConnectPeers", ::AWS::EC2::DescribeTransitGatewayConnectPeersRequest, ::AWS::EC2::DescribeTransitGatewayConnectPeersResponse, ec2: true

    # Describes one or more Connect attachments.
    query_operation describe_transit_gateway_connects, "DescribeTransitGatewayConnects", ::AWS::EC2::DescribeTransitGatewayConnectsRequest, ::AWS::EC2::DescribeTransitGatewayConnectsResponse, ec2: true

    # Describes one or more transit gateway metering policies.
    query_operation describe_transit_gateway_metering_policies, "DescribeTransitGatewayMeteringPolicies", ::AWS::EC2::DescribeTransitGatewayMeteringPoliciesRequest, ::AWS::EC2::DescribeTransitGatewayMeteringPoliciesResponse, ec2: true

    # Describes one or more transit gateway multicast domains.
    query_operation describe_transit_gateway_multicast_domains, "DescribeTransitGatewayMulticastDomains", ::AWS::EC2::DescribeTransitGatewayMulticastDomainsRequest, ::AWS::EC2::DescribeTransitGatewayMulticastDomainsResponse, ec2: true

    # Describes one or more network function attachments. You can describe
    # attachments that you own or that are attached to a transit gateway
    # that you own.
    query_operation describe_transit_gateway_network_function_attachments, "DescribeTransitGatewayNetworkFunctionAttachments", ::AWS::EC2::DescribeTransitGatewayNetworkFunctionAttachmentsRequest, ::AWS::EC2::DescribeTransitGatewayNetworkFunctionAttachmentsResponse, ec2: true

    # Describes your transit gateway peering attachments.
    query_operation describe_transit_gateway_peering_attachments, "DescribeTransitGatewayPeeringAttachments", ::AWS::EC2::DescribeTransitGatewayPeeringAttachmentsRequest, ::AWS::EC2::DescribeTransitGatewayPeeringAttachmentsResponse, ec2: true

    # Describes one or more transit gateway route policy tables.
    query_operation describe_transit_gateway_policy_tables, "DescribeTransitGatewayPolicyTables", ::AWS::EC2::DescribeTransitGatewayPolicyTablesRequest, ::AWS::EC2::DescribeTransitGatewayPolicyTablesResponse, ec2: true

    # Describes one or more transit gateway route table advertisements.
    query_operation describe_transit_gateway_route_table_announcements, "DescribeTransitGatewayRouteTableAnnouncements", ::AWS::EC2::DescribeTransitGatewayRouteTableAnnouncementsRequest, ::AWS::EC2::DescribeTransitGatewayRouteTableAnnouncementsResponse, ec2: true

    # Describes one or more transit gateway route tables. By default, all
    # transit gateway route tables are described. Alternatively, you can
    # filter the results.
    query_operation describe_transit_gateway_route_tables, "DescribeTransitGatewayRouteTables", ::AWS::EC2::DescribeTransitGatewayRouteTablesRequest, ::AWS::EC2::DescribeTransitGatewayRouteTablesResponse, ec2: true

    # Describes one or more transit gateways. By default, all transit
    # gateways are described. Alternatively, you can filter the results.
    query_operation describe_transit_gateways, "DescribeTransitGateways", ::AWS::EC2::DescribeTransitGatewaysRequest, ::AWS::EC2::DescribeTransitGatewaysResponse, ec2: true

    # Describes one or more VPC attachments. By default, all VPC attachments
    # are described. Alternatively, you can filter the results.
    query_operation describe_transit_gateway_vpc_attachments, "DescribeTransitGatewayVpcAttachments", ::AWS::EC2::DescribeTransitGatewayVpcAttachmentsRequest, ::AWS::EC2::DescribeTransitGatewayVpcAttachmentsResponse, ec2: true

    # Describes one or more network interface trunk associations.
    query_operation describe_trunk_interface_associations, "DescribeTrunkInterfaceAssociations", ::AWS::EC2::DescribeTrunkInterfaceAssociationsRequest, ::AWS::EC2::DescribeTrunkInterfaceAssociationsResponse, ec2: true

    # Describes the specified Amazon Web Services Verified Access endpoints.
    query_operation describe_verified_access_endpoints, "DescribeVerifiedAccessEndpoints", ::AWS::EC2::DescribeVerifiedAccessEndpointsRequest, ::AWS::EC2::DescribeVerifiedAccessEndpointsResponse, ec2: true

    # Describes the specified Verified Access groups.
    query_operation describe_verified_access_groups, "DescribeVerifiedAccessGroups", ::AWS::EC2::DescribeVerifiedAccessGroupsRequest, ::AWS::EC2::DescribeVerifiedAccessGroupsResponse, ec2: true

    # Describes the specified Amazon Web Services Verified Access instances.
    query_operation describe_verified_access_instance_logging_configurations, "DescribeVerifiedAccessInstanceLoggingConfigurations", ::AWS::EC2::DescribeVerifiedAccessInstanceLoggingConfigurationsRequest, ::AWS::EC2::DescribeVerifiedAccessInstanceLoggingConfigurationsResponse, ec2: true

    # Describes the specified Amazon Web Services Verified Access instances.
    query_operation describe_verified_access_instances, "DescribeVerifiedAccessInstances", ::AWS::EC2::DescribeVerifiedAccessInstancesRequest, ::AWS::EC2::DescribeVerifiedAccessInstancesResponse, ec2: true

    # Describes the specified Amazon Web Services Verified Access trust
    # providers.
    query_operation describe_verified_access_trust_providers, "DescribeVerifiedAccessTrustProviders", ::AWS::EC2::DescribeVerifiedAccessTrustProvidersRequest, ::AWS::EC2::DescribeVerifiedAccessTrustProvidersResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Describes the allowed advertisements for your virtual edge network
    # gateways.
    query_operation describe_virtual_edge_network_gateway_allowed_advertisements, "DescribeVirtualEdgeNetworkGatewayAllowedAdvertisements", ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayAllowedAdvertisementsRequest, ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayAllowedAdvertisementsResponse, ec2: true

    # Describes the static routes in your virtual edge network gateway route
    # tables.
    #
    # This operation returns only static routes. For more information about
    # viewing all routes in a route table, including routes learned from
    # route server peers, see
    # DescribeVirtualEdgeNetworkGatewayRouteTableRib.
    query_operation describe_virtual_edge_network_gateway_routes, "DescribeVirtualEdgeNetworkGatewayRoutes", ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRoutesRequest, ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRoutesResponse, ec2: true

    # Describes one or more virtual edge network gateway route table
    # associations.
    query_operation describe_virtual_edge_network_gateway_route_table_associations, "DescribeVirtualEdgeNetworkGatewayRouteTableAssociations", ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsRequest, ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsResponse, ec2: true

    # Describes the forwarding information base (FIB) of a virtual edge
    # network gateway route table.
    #
    # The FIB contains the routes that are applied to traffic. For more
    # information about viewing all candidate routes, including routes that
    # are filtered out of the FIB, see
    # DescribeVirtualEdgeNetworkGatewayRouteTableRib.
    query_operation describe_virtual_edge_network_gateway_route_table_fib, "DescribeVirtualEdgeNetworkGatewayRouteTableFib", ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableFibRequest, ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableFibResponse, ec2: true

    # Describes the routing information base (RIB) of a virtual edge network
    # gateway route table.
    #
    # The RIB contains all candidate routes for the route table, including
    # static routes and routes learned from route server peers. For each
    # route, `filtered` indicates whether the route is filtered out of the
    # forwarding information base (FIB), and `filteredReason` indicates why.
    # To view only the routes that are applied to traffic, use
    # DescribeVirtualEdgeNetworkGatewayRouteTableFib.
    query_operation describe_virtual_edge_network_gateway_route_table_rib, "DescribeVirtualEdgeNetworkGatewayRouteTableRib", ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableRibRequest, ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTableRibResponse, ec2: true

    # Describes one or more virtual edge network gateway route tables.
    #
    # To view the routes in a route table, use
    # DescribeVirtualEdgeNetworkGatewayRoutes,
    # DescribeVirtualEdgeNetworkGatewayRouteTableRib, or
    # DescribeVirtualEdgeNetworkGatewayRouteTableFib.
    query_operation describe_virtual_edge_network_gateway_route_tables, "DescribeVirtualEdgeNetworkGatewayRouteTables", ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTablesRequest, ::AWS::EC2::DescribeVirtualEdgeNetworkGatewayRouteTablesResponse, ec2: true

    # Describes one or more virtual edge network gateways.
    query_operation describe_virtual_edge_network_gateways, "DescribeVirtualEdgeNetworkGateways", ::AWS::EC2::DescribeVirtualEdgeNetworkGatewaysRequest, ::AWS::EC2::DescribeVirtualEdgeNetworkGatewaysResponse, ec2: true

    # Describes one or more virtual edge network route server peers.
    query_operation describe_virtual_edge_network_route_server_peers, "DescribeVirtualEdgeNetworkRouteServerPeers", ::AWS::EC2::DescribeVirtualEdgeNetworkRouteServerPeersRequest, ::AWS::EC2::DescribeVirtualEdgeNetworkRouteServerPeersResponse, ec2: true

    # Describes the specified attribute of the specified volume. You can
    # specify only one attribute at a time.
    #
    # For more information about EBS volumes, see [Amazon EBS
    # volumes](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-volumes.html)
    # in the *Amazon EBS User Guide*.
    query_operation describe_volume_attribute, "DescribeVolumeAttribute", ::AWS::EC2::DescribeVolumeAttributeRequest, ::AWS::EC2::DescribeVolumeAttributeResponse, ec2: true

    # Describes the specified EBS volumes or all of your EBS volumes.
    #
    # If you are describing a long list of volumes, we recommend that you
    # paginate the output to make the list more manageable. For more
    # information, see
    # [Pagination](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Query-Requests.html#api-pagination).
    #
    # For more information about EBS volumes, see [Amazon EBS
    # volumes](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-volumes.html)
    # in the *Amazon EBS User Guide*.
    #
    # **Important:**
    #
    # We strongly recommend using only paginated requests. Unpaginated
    # requests are susceptible to throttling and timeouts.
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_volumes, "DescribeVolumes", ::AWS::EC2::DescribeVolumesRequest, ::AWS::EC2::DescribeVolumesResponse, ec2: true

    # Describes the most recent volume modification request for the
    # specified EBS volumes.
    #
    # For more information, see [Monitor the progress of volume
    # modifications](https://docs.aws.amazon.com/ebs/latest/userguide/monitoring-volume-modifications.html)
    # in the *Amazon EBS User Guide*.
    query_operation describe_volumes_modifications, "DescribeVolumesModifications", ::AWS::EC2::DescribeVolumesModificationsRequest, ::AWS::EC2::DescribeVolumesModificationsResponse, ec2: true

    # Describes the status of the specified volumes. Volume status provides
    # the result of the checks performed on your volumes to determine events
    # that can impair the performance of your volumes. The performance of a
    # volume can be affected if an issue occurs on the volume's underlying
    # host. If the volume's underlying host experiences a power outage or
    # system issue, after the system is restored, there could be data
    # inconsistencies on the volume. Volume events notify you if this
    # occurs. Volume actions notify you if any action needs to be taken in
    # response to the event.
    #
    # The `DescribeVolumeStatus` operation provides the following
    # information about the specified volumes:
    #
    # *Status*: Reflects the current status of the volume. The possible
    # values are `ok`, `impaired` , `warning`, or `insufficient-data`. If
    # all checks pass, the overall status of the volume is `ok`. If the
    # check fails, the overall status is `impaired`. If the status is
    # `insufficient-data`, then the checks might still be taking place on
    # your volume at the time. We recommend that you retry the request. For
    # more information about volume status, see [Monitor the status of your
    # volumes](https://docs.aws.amazon.com/ebs/latest/userguide/monitoring-volume-status.html)
    # in the *Amazon EBS User Guide*.
    #
    # *Events*: Reflect the cause of a volume status and might require you
    # to take action. For example, if your volume returns an `impaired`
    # status, then the volume event might be `potential-data-inconsistency`.
    # This means that your volume has been affected by an issue with the
    # underlying host, has all I/O operations disabled, and might have
    # inconsistent data.
    #
    # *Actions*: Reflect the actions you might have to take in response to
    # an event. For example, if the status of the volume is `impaired` and
    # the volume event shows `potential-data-inconsistency`, then the action
    # shows `enable-volume-io`. This means that you may want to enable the
    # I/O operations for the volume and then check the volume for data
    # consistency. For more information, see [Work with an impaired EBS
    # volume](https://docs.aws.amazon.com/ebs/latest/userguide/work_volumes_impaired.html).
    #
    # Volume status is based on the volume status checks, and does not
    # reflect the volume state. Therefore, volume status does not indicate
    # volumes in the `error` state (for example, when a volume is incapable
    # of accepting I/O.)
    #
    # **Note:**
    #
    # The order of the elements in the response, including those within
    # nested structures, might vary. Applications should not assume the
    # elements appear in a particular order.
    query_operation describe_volume_status, "DescribeVolumeStatus", ::AWS::EC2::DescribeVolumeStatusRequest, ::AWS::EC2::DescribeVolumeStatusResponse, ec2: true

    # Describes the specified attribute of the specified VPC. You can
    # specify only one attribute at a time.
    query_operation describe_vpc_attribute, "DescribeVpcAttribute", ::AWS::EC2::DescribeVpcAttributeRequest, ::AWS::EC2::DescribeVpcAttributeResponse, ec2: true

    # Describe VPC Block Public Access (BPA) exclusions. A VPC BPA exclusion
    # is a mode that can be applied to a single VPC or subnet that exempts
    # it from the account’s BPA mode and will allow bidirectional or
    # egress-only access. You can create BPA exclusions for VPCs and subnets
    # even when BPA is not enabled on the account to ensure that there is no
    # traffic disruption to the exclusions when VPC BPA is turned on. To
    # learn more about VPC BPA, see [Block public access to VPCs and
    # subnets](https://docs.aws.amazon.com/vpc/latest/userguide/security-vpc-bpa.html)
    # in the *Amazon VPC User Guide*.
    query_operation describe_vpc_block_public_access_exclusions, "DescribeVpcBlockPublicAccessExclusions", ::AWS::EC2::DescribeVpcBlockPublicAccessExclusionsRequest, ::AWS::EC2::DescribeVpcBlockPublicAccessExclusionsResponse, ec2: true

    # Describe VPC Block Public Access (BPA) options. VPC Block Public
    # Access (BPA) enables you to block resources in VPCs and subnets that
    # you own in a Region from reaching or being reached from the internet
    # through internet gateways and egress-only internet gateways. To learn
    # more about VPC BPA, see [Block public access to VPCs and
    # subnets](https://docs.aws.amazon.com/vpc/latest/userguide/security-vpc-bpa.html)
    # in the *Amazon VPC User Guide*.
    query_operation describe_vpc_block_public_access_options, "DescribeVpcBlockPublicAccessOptions", ::AWS::EC2::DescribeVpcBlockPublicAccessOptionsRequest, ::AWS::EC2::DescribeVpcBlockPublicAccessOptionsResponse, ec2: true

    # **Note:**
    #
    # This action is deprecated.
    #
    # Describes the ClassicLink status of the specified VPCs.
    query_operation describe_vpc_classic_link, "DescribeVpcClassicLink", ::AWS::EC2::DescribeVpcClassicLinkRequest, ::AWS::EC2::DescribeVpcClassicLinkResponse, ec2: true

    # **Note:**
    #
    # This action is deprecated.
    #
    # Describes the ClassicLink DNS support status of one or more VPCs. If
    # enabled, the DNS hostname of a linked EC2-Classic instance resolves to
    # its private IP address when addressed from an instance in the VPC to
    # which it's linked. Similarly, the DNS hostname of an instance in a VPC
    # resolves to its private IP address when addressed from a linked
    # EC2-Classic instance.
    query_operation describe_vpc_classic_link_dns_support, "DescribeVpcClassicLinkDnsSupport", ::AWS::EC2::DescribeVpcClassicLinkDnsSupportRequest, ::AWS::EC2::DescribeVpcClassicLinkDnsSupportResponse, ec2: true

    # Describes one or more VPC Encryption Control configurations. VPC
    # Encryption Control enables you to enforce encryption for all data in
    # transit within and between VPCs to meet compliance requirements You
    # can filter the results to return information about specific encryption
    # controls or VPCs.
    #
    # For more information, see [Enforce VPC encryption in
    # transit](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-encryption-controls.html)
    # in the *Amazon VPC User Guide*.
    query_operation describe_vpc_encryption_controls, "DescribeVpcEncryptionControls", ::AWS::EC2::DescribeVpcEncryptionControlsRequest, ::AWS::EC2::DescribeVpcEncryptionControlsResponse, ec2: true

    # Describes the VPC resources, VPC endpoint services, Amazon Lattice
    # services, or service networks associated with the VPC endpoint.
    query_operation describe_vpc_endpoint_associations, "DescribeVpcEndpointAssociations", ::AWS::EC2::DescribeVpcEndpointAssociationsRequest, ::AWS::EC2::DescribeVpcEndpointAssociationsResponse, ec2: true

    # Describes the connection notifications for VPC endpoints and VPC
    # endpoint services.
    query_operation describe_vpc_endpoint_connection_notifications, "DescribeVpcEndpointConnectionNotifications", ::AWS::EC2::DescribeVpcEndpointConnectionNotificationsRequest, ::AWS::EC2::DescribeVpcEndpointConnectionNotificationsResponse, ec2: true

    # Describes the VPC endpoint connections to your VPC endpoint services,
    # including any endpoints that are pending your acceptance.
    query_operation describe_vpc_endpoint_connections, "DescribeVpcEndpointConnections", ::AWS::EC2::DescribeVpcEndpointConnectionsRequest, ::AWS::EC2::DescribeVpcEndpointConnectionsResponse, ec2: true

    # Describes your VPC endpoints. The default is to describe all your VPC
    # endpoints. Alternatively, you can specify specific VPC endpoint IDs or
    # filter the results to include only the VPC endpoints that match
    # specific criteria.
    query_operation describe_vpc_endpoints, "DescribeVpcEndpoints", ::AWS::EC2::DescribeVpcEndpointsRequest, ::AWS::EC2::DescribeVpcEndpointsResponse, ec2: true

    # Describes the VPC endpoint service configurations in your account
    # (your services).
    query_operation describe_vpc_endpoint_service_configurations, "DescribeVpcEndpointServiceConfigurations", ::AWS::EC2::DescribeVpcEndpointServiceConfigurationsRequest, ::AWS::EC2::DescribeVpcEndpointServiceConfigurationsResponse, ec2: true

    # Describes the principals (service consumers) that are permitted to
    # discover your VPC endpoint service. Principal ARNs with path
    # components aren't supported.
    query_operation describe_vpc_endpoint_service_permissions, "DescribeVpcEndpointServicePermissions", ::AWS::EC2::DescribeVpcEndpointServicePermissionsRequest, ::AWS::EC2::DescribeVpcEndpointServicePermissionsResponse, ec2: true

    # Describes available services to which you can create a VPC endpoint.
    #
    # When the service provider and the consumer have different accounts in
    # multiple Availability Zones, and the consumer views the VPC endpoint
    # service information, the response only includes the common
    # Availability Zones. For example, when the service provider account
    # uses `us-east-1a` and `us-east-1c` and the consumer uses `us-east-1a`
    # and `us-east-1b`, the response includes the VPC endpoint services in
    # the common Availability Zone, `us-east-1a`.
    query_operation describe_vpc_endpoint_services, "DescribeVpcEndpointServices", ::AWS::EC2::DescribeVpcEndpointServicesRequest, ::AWS::EC2::DescribeVpcEndpointServicesResponse, ec2: true

    # Describes your VPC peering connections. The default is to describe all
    # your VPC peering connections. Alternatively, you can specify specific
    # VPC peering connection IDs or filter the results to include only the
    # VPC peering connections that match specific criteria.
    query_operation describe_vpc_peering_connections, "DescribeVpcPeeringConnections", ::AWS::EC2::DescribeVpcPeeringConnectionsRequest, ::AWS::EC2::DescribeVpcPeeringConnectionsResponse, ec2: true

    # Describes your VPCs. The default is to describe all your VPCs.
    # Alternatively, you can specify specific VPC IDs or filter the results
    # to include only the VPCs that match specific criteria.
    query_operation describe_vpcs, "DescribeVpcs", ::AWS::EC2::DescribeVpcsRequest, ::AWS::EC2::DescribeVpcsResponse, ec2: true

    # Describes one or more of your VPN concentrators.
    query_operation describe_vpn_concentrators, "DescribeVpnConcentrators", ::AWS::EC2::DescribeVpnConcentratorsRequest, ::AWS::EC2::DescribeVpnConcentratorsResponse, ec2: true

    # Describes one or more of your VPN connections.
    #
    # For more information, see [Amazon Web Services Site-to-Site
    # VPN](https://docs.aws.amazon.com/vpn/latest/s2svpn/VPC_VPN.html) in
    # the *Amazon Web Services Site-to-Site VPN User Guide*.
    query_operation describe_vpn_connections, "DescribeVpnConnections", ::AWS::EC2::DescribeVpnConnectionsRequest, ::AWS::EC2::DescribeVpnConnectionsResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Describes one or more of your virtual private gateways.
    #
    # For more information, see [Amazon Web Services Site-to-Site
    # VPN](https://docs.aws.amazon.com/vpn/latest/s2svpn/VPC_VPN.html) in
    # the *Amazon Web Services Site-to-Site VPN User Guide*.
    query_operation describe_vpn_gateways, "DescribeVpnGateways", ::AWS::EC2::DescribeVpnGatewaysRequest, ::AWS::EC2::DescribeVpnGatewaysResponse, ec2: true

    # **Note:**
    #
    # This action is deprecated.
    #
    # Unlinks (detaches) a linked EC2-Classic instance from a VPC. After the
    # instance has been unlinked, 		 the VPC security groups are no longer
    # associated with it. An instance is automatically unlinked from 		 a
    # VPC when it's stopped.
    query_operation detach_classic_link_vpc, "DetachClassicLinkVpc", ::AWS::EC2::DetachClassicLinkVpcRequest, ::AWS::EC2::DetachClassicLinkVpcResponse, ec2: true

    # Removes a watermark from the specified AMI. This is an idempotent
    # operation. It succeeds even if the watermark does not exist on the
    # image.
    #
    # Removing a watermark from an image does not affect derivative images
    # that already carry the watermark.
    #
    # Only the AMI owner can detach watermarks.
    query_operation detach_image_watermark, "DetachImageWatermark", ::AWS::EC2::DetachImageWatermarkRequest, ::AWS::EC2::DetachImageWatermarkResponse, ec2: true

    # Detaches an internet gateway from a VPC, disabling connectivity
    # between the internet 			and the VPC. The VPC must not contain any
    # running instances with Elastic IP addresses or 			public IPv4
    # addresses.
    query_operation detach_internet_gateway, "DetachInternetGateway", ::AWS::EC2::DetachInternetGatewayRequest, nil, return_type: Nil, ec2: true

    # Detaches a network interface from an instance.
    query_operation detach_network_interface, "DetachNetworkInterface", ::AWS::EC2::DetachNetworkInterfaceRequest, nil, return_type: Nil, ec2: true

    # Detaches the specified Amazon Web Services Verified Access trust
    # provider from the specified Amazon Web Services Verified Access
    # instance.
    query_operation detach_verified_access_trust_provider, "DetachVerifiedAccessTrustProvider", ::AWS::EC2::DetachVerifiedAccessTrustProviderRequest, ::AWS::EC2::DetachVerifiedAccessTrustProviderResponse, ec2: true,
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Detaches an EBS volume from an instance. Make sure to unmount any file
    # systems on the device within your operating system before detaching
    # the volume. Failure to do so can result in the volume becoming stuck
    # in the `busy` state while detaching. If this happens, detachment can
    # be delayed indefinitely until you unmount the volume, force
    # detachment, reboot the instance, or all three. If an EBS volume is the
    # root device of an instance, it can't be detached while the instance is
    # running. To detach the root volume, stop the instance first.
    #
    # When a volume with an Amazon Web Services Marketplace product code is
    # detached from an instance, the product code is no longer associated
    # with the instance.
    #
    # You can't detach or force detach volumes that are attached to Amazon
    # Web Services-managed resources. Attempting to do this results in the
    # `UnsupportedOperationException` exception.
    #
    # For more information, see [Detach an Amazon EBS
    # volume](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-detaching-volume.html)
    # in the *Amazon EBS User Guide*.
    query_operation detach_volume, "DetachVolume", ::AWS::EC2::DetachVolumeRequest, ::AWS::EC2::VolumeAttachment, ec2: true

    # Detaches a virtual private gateway from a VPC. You do this if you're
    # planning to turn off the VPC and not use it anymore. You can confirm a
    # virtual private gateway has been completely detached from a VPC by
    # describing the virtual private gateway (any attachments to the virtual
    # private gateway are also described).
    #
    # You must wait for the attachment's state to switch to `detached`
    # before you can delete the VPC or attach a different VPC to the virtual
    # private gateway.
    query_operation detach_vpn_gateway, "DetachVpnGateway", ::AWS::EC2::DetachVpnGatewayRequest, nil, return_type: Nil, ec2: true

    # Disables Elastic IP address transfer. For more information, see
    # [Transfer Elastic IP
    # addresses](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-eips.html#transfer-EIPs-intro)
    # in the *Amazon VPC User Guide*.
    query_operation disable_address_transfer, "DisableAddressTransfer", ::AWS::EC2::DisableAddressTransferRequest, ::AWS::EC2::DisableAddressTransferResponse, ec2: true

    # Disables Allowed AMIs for your account in the specified Amazon Web
    # Services Region. When set to `disabled`, the image criteria in your
    # Allowed AMIs settings do not apply, and no restrictions are placed on
    # AMI discoverability or usage. Users in your account can launch
    # instances using any public AMI or AMI shared with your account.
    #
    # **Note:**
    #
    # The Allowed AMIs feature does not restrict the AMIs owned by your
    # account. Regardless of the criteria you set, the AMIs created by your
    # account will always be discoverable and usable by users in your
    # account.
    #
    # For more information, see [Control the discovery and use of AMIs in
    # Amazon EC2 with Allowed
    # AMIs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-allowed-amis.html)
    # in *Amazon EC2 User Guide*.
    query_operation disable_allowed_images_settings, "DisableAllowedImagesSettings", ::AWS::EC2::DisableAllowedImagesSettingsRequest, ::AWS::EC2::DisableAllowedImagesSettingsResponse, ec2: true

    # Disables suppression of application status checks for the specified
    # instances. After suppression is disabled, health check results resume
    # affecting the instance-level application status. You can specify a
    # maximum of 100 instance IDs for each request.
    query_operation disable_application_status_check_suppression, "DisableApplicationStatusCheckSuppression", ::AWS::EC2::DisableApplicationStatusCheckSuppressionRequest, ::AWS::EC2::DisableApplicationStatusCheckSuppressionResponse, ec2: true,
      idempotency_token: true

    # Disables Infrastructure Performance metric subscriptions.
    query_operation disable_aws_network_performance_metric_subscription, "DisableAwsNetworkPerformanceMetricSubscription", ::AWS::EC2::DisableAwsNetworkPerformanceMetricSubscriptionRequest, ::AWS::EC2::DisableAwsNetworkPerformanceMetricSubscriptionResponse, ec2: true

    # Disables the specified feature of the Amazon EC2 integration with
    # Amazon Web Services Organizations for your organization in the
    # specified Amazon Web Services Region. Call this operation from the
    # management account or the delegated administrator for Amazon EC2.
    #
    # Disabling image organization path stamping stops Amazon EC2 from
    # recording the organization path on new AMIs. AMIs that already have an
    # organization path keep it.
    #
    # For more information, see [Manage image organization path
    # stamping](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-organizations-enable.html#ec2-organizations-manage-features)
    # in the *Amazon EC2 User Guide*.
    query_operation disable_aws_organizations_feature, "DisableAwsOrganizationsFeature", ::AWS::EC2::DisableAwsOrganizationsFeatureRequest, ::AWS::EC2::DisableAwsOrganizationsFeatureResponse, ec2: true

    # Disables the Amazon EC2 integration with Amazon Web Services
    # Organizations for your organization in the specified Amazon Web
    # Services Region. Call this operation from the management account. You
    # must first disable every feature of the integration with
    # [DisableAwsOrganizationsFeature](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DisableAwsOrganizationsFeature.html).
    # While any feature is enabled, this operation returns
    # `OperationNotPermitted`.
    #
    # After you turn off the integration, Amazon EC2 no longer reads your
    # organization's structure in that Region. AMIs that already have an
    # organization path keep it.
    #
    # For more information, see [Turn off the
    # integration](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-organizations-enable.html#ec2-organizations-disable)
    # in the *Amazon EC2 User Guide*.
    query_operation disable_aws_organizations_management, "DisableAwsOrganizationsManagement", ::AWS::EC2::DisableAwsOrganizationsManagementRequest, ::AWS::EC2::DisableAwsOrganizationsManagementResponse, ec2: true

    # Disables EC2 Capacity Manager for your account. This stops data
    # ingestion and removes access to capacity analytics and optimization
    # recommendations. Previously collected data is retained but no new data
    # will be processed.
    query_operation disable_capacity_manager, "DisableCapacityManager", ::AWS::EC2::DisableCapacityManagerRequest, ::AWS::EC2::DisableCapacityManagerResponse, ec2: true,
      idempotency_token: true

    # Disables EBS encryption by default for your account in the current
    # Region.
    #
    # After you disable encryption by default, you can still create
    # encrypted volumes by enabling encryption when you create each volume.
    #
    # Disabling encryption by default does not change the encryption status
    # of your existing volumes.
    #
    # For more information, see [Amazon EBS
    # encryption](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-encryption.html)
    # in the *Amazon EBS User Guide*.
    query_operation disable_ebs_encryption_by_default, "DisableEbsEncryptionByDefault", ::AWS::EC2::DisableEbsEncryptionByDefaultRequest, ::AWS::EC2::DisableEbsEncryptionByDefaultResponse, ec2: true

    # Discontinue Windows fast launch for a Windows AMI, and clean up
    # existing pre-provisioned snapshots. After you disable Windows fast
    # launch, the AMI uses the standard launch process for each new
    # instance. Amazon EC2 must remove all pre-provisioned snapshots before
    # you can enable Windows fast launch again.
    #
    # **Note:**
    #
    # You can only change these settings for Windows AMIs that you own or
    # that have been shared with you.
    query_operation disable_fast_launch, "DisableFastLaunch", ::AWS::EC2::DisableFastLaunchRequest, ::AWS::EC2::DisableFastLaunchResponse, ec2: true

    # Disables fast snapshot restores for the specified snapshots in the
    # specified Availability Zones.
    query_operation disable_fast_snapshot_restores, "DisableFastSnapshotRestores", ::AWS::EC2::DisableFastSnapshotRestoresRequest, ::AWS::EC2::DisableFastSnapshotRestoresResponse, ec2: true

    # Sets the AMI state to `disabled` and removes all launch permissions
    # from the AMI. A disabled AMI can't be used for instance launches.
    #
    # A disabled AMI can't be shared. If an AMI was public or previously
    # shared, it is made private. If an AMI was shared with an Amazon Web
    # Services account, organization, or Organizational Unit, they lose
    # access to the disabled AMI.
    #
    # A disabled AMI does not appear in
    # [DescribeImages](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeImages.html)
    # API calls by default.
    #
    # Only the AMI owner can disable an AMI.
    #
    # You can re-enable a disabled AMI using
    # [EnableImage](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_EnableImage.html).
    #
    # For more information, see [Disable an
    # AMI](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/disable-an-ami.html)
    # in the *Amazon EC2 User Guide*.
    query_operation disable_image, "DisableImage", ::AWS::EC2::DisableImageRequest, ::AWS::EC2::DisableImageResponse, ec2: true

    # Disables *block public access for AMIs* at the account level in the
    # specified Amazon Web Services Region. This removes the *block public
    # access* restriction from your account. With the restriction removed,
    # you can publicly share your AMIs in the specified Amazon Web Services
    # Region.
    #
    # For more information, see [Block public access to your
    # AMIs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/block-public-access-to-amis.html)
    # in the *Amazon EC2 User Guide*.
    query_operation disable_image_block_public_access, "DisableImageBlockPublicAccess", ::AWS::EC2::DisableImageBlockPublicAccessRequest, ::AWS::EC2::DisableImageBlockPublicAccessResponse, ec2: true

    # Cancels the deprecation of the specified AMI.
    #
    # For more information, see [Deprecate an Amazon EC2
    # AMI](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-deprecate.html)
    # in the *Amazon EC2 User Guide*.
    query_operation disable_image_deprecation, "DisableImageDeprecation", ::AWS::EC2::DisableImageDeprecationRequest, ::AWS::EC2::DisableImageDeprecationResponse, ec2: true

    # Disables deregistration protection for an AMI. When deregistration
    # protection is disabled, the AMI can be deregistered.
    #
    # If you chose to include a 24-hour cooldown period when you enabled
    # deregistration protection for the AMI, then, when you disable
    # deregistration protection, you won’t immediately be able to
    # deregister the AMI.
    #
    # For more information, see [Protect an Amazon EC2 AMI from
    # deregistration](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-deregistration-protection.html)
    # in the *Amazon EC2 User Guide*.
    query_operation disable_image_deregistration_protection, "DisableImageDeregistrationProtection", ::AWS::EC2::DisableImageDeregistrationProtectionRequest, ::AWS::EC2::DisableImageDeregistrationProtectionResponse, ec2: true

    # Disable Amazon EC2 instances running in an SQL Server High
    # Availability cluster from SQL Server High Availability instance
    # standby detection monitoring. Once disabled, Amazon Web Services no
    # longer monitors the metadata for the instances to determine whether
    # they are active or standby nodes in the SQL Server High Availability
    # cluster.
    query_operation disable_instance_sql_ha_standby_detections, "DisableInstanceSqlHaStandbyDetections", ::AWS::EC2::DisableInstanceSqlHaStandbyDetectionsRequest, ::AWS::EC2::DisableInstanceSqlHaStandbyDetectionsResponse, ec2: true

    # Disable the IPAM account. For more information, see [Enable
    # integration with
    # Organizations](https://docs.aws.amazon.com/vpc/latest/ipam/enable-integ-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation disable_ipam_organization_admin_account, "DisableIpamOrganizationAdminAccount", ::AWS::EC2::DisableIpamOrganizationAdminAccountRequest, ::AWS::EC2::DisableIpamOrganizationAdminAccountResponse, ec2: true

    # Disables an IPAM policy.
    #
    # An IPAM policy is a set of rules that define how public IPv4 addresses
    # from IPAM pools are allocated to Amazon Web Services resources. Each
    # rule maps an Amazon Web Services service to IPAM pools that the
    # service will use to get IP addresses. A single policy can have
    # multiple rules and be applied to multiple Amazon Web Services Regions.
    # If the IPAM pool run out of addresses then the services fallback to
    # Amazon-provided IP addresses. A policy can be applied to an individual
    # Amazon Web Services account or an entity within Amazon Web Services
    # Organizations.
    query_operation disable_ipam_policy, "DisableIpamPolicy", ::AWS::EC2::DisableIpamPolicyRequest, ::AWS::EC2::DisableIpamPolicyResponse, ec2: true

    # Disables route propagation from a route server to a specified route
    # table.
    #
    # When enabled, route server propagation installs the routes in the FIB
    # on the route table you've specified. Route server supports IPv4 and
    # IPv6 route propagation.
    #
    # Amazon VPC Route Server simplifies routing for traffic between
    # workloads that are deployed within a VPC and its internet gateways.
    # With this feature, VPC Route Server dynamically updates VPC and
    # internet gateway route tables with your preferred IPv4 or IPv6 routes
    # to achieve routing fault tolerance for those workloads. This enables
    # you to automatically reroute traffic within a VPC, which increases the
    # manageability of VPC routing and interoperability with third-party
    # workloads.
    #
    # Route server supports the follow route table types:
    #
    # - VPC route tables not associated with subnets
    # - Subnet route tables
    # - Internet gateway route tables
    #
    # Route server does not support route tables associated with virtual
    # private gateways. To propagate routes into a transit gateway route
    # table, use [Transit Gateway
    # Connect](https://docs.aws.amazon.com/vpc/latest/tgw/tgw-connect.html).
    #
    # For more information see [Dynamic routing in your VPC with VPC Route
    # Server](https://docs.aws.amazon.com/vpc/latest/userguide/dynamic-routing-route-server.html)
    # in the *Amazon VPC User Guide*.
    query_operation disable_route_server_propagation, "DisableRouteServerPropagation", ::AWS::EC2::DisableRouteServerPropagationRequest, ::AWS::EC2::DisableRouteServerPropagationResponse, ec2: true

    # Disables access to the EC2 serial console of all instances for your
    # account. By default, 			access to the EC2 serial console is disabled
    # for your account. For more information, see 				[Manage account access
    # to the EC2 serial
    # console](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configure-access-to-serial-console.html#serial-console-account-access)
    # in the *Amazon EC2 				User Guide*.
    query_operation disable_serial_console_access, "DisableSerialConsoleAccess", ::AWS::EC2::DisableSerialConsoleAccessRequest, ::AWS::EC2::DisableSerialConsoleAccessResponse, ec2: true

    # Disables the *block public access for snapshots* setting at the
    # account level for the specified Amazon Web Services Region. After you
    # disable block public access for snapshots in a Region, users can
    # publicly share snapshots in that Region.
    #
    # **Important:**
    #
    # Enabling block public access for snapshots in *block-all-sharing* mode
    # does not change the permissions for snapshots that are already
    # publicly shared. Instead, it prevents these snapshots from be publicly
    # visible and publicly accessible. Therefore, the attributes for these
    # snapshots still indicate that they are publicly shared, even though
    # they are not publicly available.
    #
    # If you disable block public access , these snapshots will become
    # publicly available again.
    #
    # For more information, see [Block public access for
    # snapshots](https://docs.aws.amazon.com/ebs/latest/userguide/block-public-access-snapshots.html)
    # in the *Amazon EBS User Guide* .
    query_operation disable_snapshot_block_public_access, "DisableSnapshotBlockPublicAccess", ::AWS::EC2::DisableSnapshotBlockPublicAccessRequest, ::AWS::EC2::DisableSnapshotBlockPublicAccessResponse, ec2: true

    # Disables the specified resource attachment from propagating routes to
    # the specified propagation route table.
    query_operation disable_transit_gateway_route_table_propagation, "DisableTransitGatewayRouteTablePropagation", ::AWS::EC2::DisableTransitGatewayRouteTablePropagationRequest, ::AWS::EC2::DisableTransitGatewayRouteTablePropagationResponse, ec2: true

    # Disables a virtual private gateway (VGW) from propagating routes to a
    # specified route table of a VPC.
    query_operation disable_vgw_route_propagation, "DisableVgwRoutePropagation", ::AWS::EC2::DisableVgwRoutePropagationRequest, nil, return_type: Nil, ec2: true

    # **Note:**
    #
    # This action is deprecated.
    #
    # Disables ClassicLink for a VPC. You cannot disable ClassicLink for a
    # VPC that has EC2-Classic instances linked to it.
    query_operation disable_vpc_classic_link, "DisableVpcClassicLink", ::AWS::EC2::DisableVpcClassicLinkRequest, ::AWS::EC2::DisableVpcClassicLinkResponse, ec2: true

    # **Note:**
    #
    # This action is deprecated.
    #
    # Disables ClassicLink DNS support for a VPC. If disabled, DNS hostnames
    # resolve to 			public IP addresses when addressed between a linked
    # EC2-Classic instance and instances 			in the VPC to which it's linked.
    #
    # You must specify a VPC ID in the request.
    query_operation disable_vpc_classic_link_dns_support, "DisableVpcClassicLinkDnsSupport", ::AWS::EC2::DisableVpcClassicLinkDnsSupportRequest, ::AWS::EC2::DisableVpcClassicLinkDnsSupportResponse, ec2: true

    # Disassociates an Elastic IP address from the instance or network
    # interface it's associated with.
    #
    # This is an idempotent operation. If you perform the operation more
    # than once, Amazon EC2 doesn't return an error.
    #
    # An address cannot be disassociated if the all of the following
    # conditions are met:
    #
    # - Network interface has a `publicDualStackDnsName` publicDnsName
    # - Public IPv4 address is the primary public IPv4 address
    # - Network interface only has one remaining public IPv4 address
    query_operation disassociate_address, "DisassociateAddress", ::AWS::EC2::DisassociateAddressRequest, nil, return_type: Nil, ec2: true

    # Disassociates an application status check from instances or
    # [tags](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_Tags.html).
    # After disassociation, health monitoring stops for the affected
    # instances. The following rules apply:
    #
    # - You must specify either `TargetTagAssociations` or `InstanceIds`,
    #   but not both. Specifying both results in an
    #   `InvalidParameterCombination` error.
    # - The application status check must already exist and belong to your
    #   account.
    # - Tag keys must not be blank.
    query_operation disassociate_application_status_check, "DisassociateApplicationStatusCheck", ::AWS::EC2::DisassociateApplicationStatusCheckRequest, ::AWS::EC2::DisassociateApplicationStatusCheckResponse, ec2: true,
      idempotency_token: true

    # Cancels a pending request to assign billing of the unused capacity of
    # a Capacity 			Reservation to a consumer account, or revokes a request
    # that has already been accepted. 			For more information, see [Billing
    # assignment for shared 					Amazon EC2 Capacity
    # Reservations](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/assign-billing.html).
    query_operation disassociate_capacity_reservation_billing_owner, "DisassociateCapacityReservationBillingOwner", ::AWS::EC2::DisassociateCapacityReservationBillingOwnerRequest, ::AWS::EC2::DisassociateCapacityReservationBillingOwnerResponse, ec2: true

    # Disassociates a target network from the specified Client VPN endpoint.
    # When you disassociate the 			last target network from a Client VPN,
    # the following happens:
    #
    # - The route that was automatically added for the VPC is deleted
    # - All active client connections are terminated
    # - New client connections are disallowed
    # - The Client VPN endpoint's status changes to `pending-associate`
    query_operation disassociate_client_vpn_target_network, "DisassociateClientVpnTargetNetwork", ::AWS::EC2::DisassociateClientVpnTargetNetworkRequest, ::AWS::EC2::DisassociateClientVpnTargetNetworkResponse, ec2: true

    # Disassociates an IAM role from an Certificate Manager (ACM)
    # certificate. Disassociating an IAM role 			from an ACM certificate
    # removes the Amazon S3 object that contains the certificate,
    # certificate chain, and 			encrypted private key from the Amazon S3
    # bucket. It also revokes the IAM role's permission to use the 			KMS
    # key used to encrypt the private key. This effectively revokes the
    # role's permission 			to use the certificate.
    query_operation disassociate_enclave_certificate_iam_role, "DisassociateEnclaveCertificateIamRole", ::AWS::EC2::DisassociateEnclaveCertificateIamRoleRequest, ::AWS::EC2::DisassociateEnclaveCertificateIamRoleResponse, ec2: true

    # Disassociates an IAM instance profile from a running or stopped
    # instance.
    #
    # Use DescribeIamInstanceProfileAssociations to get the association ID.
    query_operation disassociate_iam_instance_profile, "DisassociateIamInstanceProfile", ::AWS::EC2::DisassociateIamInstanceProfileRequest, ::AWS::EC2::DisassociateIamInstanceProfileResponse, ec2: true

    # Disassociates one or more targets from an event window.
    #
    # For more information, see [Define event windows for scheduled
    # events](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/event-windows.html)
    # in the *Amazon EC2 User Guide*.
    query_operation disassociate_instance_event_window, "DisassociateInstanceEventWindow", ::AWS::EC2::DisassociateInstanceEventWindowRequest, ::AWS::EC2::DisassociateInstanceEventWindowResponse, ec2: true

    # Remove the association between your Autonomous System Number (ASN) and
    # your BYOIP CIDR. You may want to use this action to disassociate an
    # ASN from a CIDR or if you want to swap ASNs. For more information, see
    # [Tutorial: Bring your ASN to
    # IPAM](https://docs.aws.amazon.com/vpc/latest/ipam/tutorials-byoasn.html)
    # in the *Amazon VPC IPAM guide*.
    query_operation disassociate_ipam_byoasn, "DisassociateIpamByoasn", ::AWS::EC2::DisassociateIpamByoasnRequest, ::AWS::EC2::DisassociateIpamByoasnResponse, ec2: true

    # Disassociates a resource discovery from an Amazon VPC IPAM. A resource
    # discovery is an IPAM component that enables IPAM to manage and monitor
    # resources that belong to the owning account.
    query_operation disassociate_ipam_resource_discovery, "DisassociateIpamResourceDiscovery", ::AWS::EC2::DisassociateIpamResourceDiscoveryRequest, ::AWS::EC2::DisassociateIpamResourceDiscoveryResponse, ec2: true

    # Removes an associated KMS key from an Amazon EBS snapshot. After you
    # disassociate the key, it can no longer be used to access the
    # snapshot's data. The snapshot's original encryption key is unaffected.
    query_operation disassociate_kms_key_id, "DisassociateKmsKeyId", ::AWS::EC2::DisassociateKmsKeyIdRequest, ::AWS::EC2::DisassociateKmsKeyIdResponse, ec2: true

    # Disassociates secondary Elastic IP addresses (EIPs) from a public NAT
    # gateway. You cannot disassociate your primary EIP. For more
    # information, see [Edit secondary IP address
    # associations](https://docs.aws.amazon.com/vpc/latest/userguide/nat-gateway-working-with.html#nat-gateway-edit-secondary)
    # in the *Amazon VPC User Guide*.
    #
    # While disassociating is in progress, you cannot associate/disassociate
    # additional EIPs while the connections are being drained. You are,
    # however, allowed to delete the NAT gateway.
    #
    # An EIP is released only at the end of MaxDrainDurationSeconds. It
    # stays associated and supports the existing connections but does not
    # support any new connections (new connections are distributed across
    # the remaining associated EIPs). As the existing connections drain out,
    # the EIPs (and the corresponding private IP addresses mapped to them)
    # are released.
    query_operation disassociate_nat_gateway_address, "DisassociateNatGatewayAddress", ::AWS::EC2::DisassociateNatGatewayAddressRequest, ::AWS::EC2::DisassociateNatGatewayAddressResponse, ec2: true

    # Disassociates a flex cost allocation policy from one or more network
    # resources.
    query_operation disassociate_networking_flex_cost_allocation_policy, "DisassociateNetworkingFlexCostAllocationPolicy", ::AWS::EC2::DisassociateNetworkingFlexCostAllocationPolicyRequest, ::AWS::EC2::DisassociateNetworkingFlexCostAllocationPolicyResponse, ec2: true

    # Disassociates a route server from a VPC.
    #
    # A route server association is the connection established between a
    # route server and a VPC.
    #
    # For more information see [Dynamic routing in your VPC with VPC Route
    # Server](https://docs.aws.amazon.com/vpc/latest/userguide/dynamic-routing-route-server.html)
    # in the *Amazon VPC User Guide*.
    query_operation disassociate_route_server, "DisassociateRouteServer", ::AWS::EC2::DisassociateRouteServerRequest, ::AWS::EC2::DisassociateRouteServerResponse, ec2: true

    # Disassociates a subnet or gateway from a route table.
    #
    # After you perform this action, the subnet no longer uses the routes in
    # the route table. 				Instead, it uses the routes in the VPC's main
    # route table. For more information 				about route tables, see [Route
    # 				tables](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Route_Tables.html)
    # in the *Amazon VPC User Guide*.
    query_operation disassociate_route_table, "DisassociateRouteTable", ::AWS::EC2::DisassociateRouteTableRequest, nil, return_type: Nil, ec2: true

    # Disassociates a security group from a VPC. You cannot disassociate the
    # security group if any Elastic network interfaces in the associated VPC
    # are still associated with the security group.
    #
    # Note that the disassociation is asynchronous and you can check the
    # status of the request with
    # [DescribeSecurityGroupVpcAssociations](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeSecurityGroupVpcAssociations.html).
    query_operation disassociate_security_group_vpc, "DisassociateSecurityGroupVpc", ::AWS::EC2::DisassociateSecurityGroupVpcRequest, ::AWS::EC2::DisassociateSecurityGroupVpcResponse, ec2: true

    # Disassociates a CIDR block from a subnet. Currently, you can
    # disassociate an IPv6 CIDR block only. You must detach or delete all
    # gateways and resources that are associated with the CIDR block before
    # you can disassociate it.
    query_operation disassociate_subnet_cidr_block, "DisassociateSubnetCidrBlock", ::AWS::EC2::DisassociateSubnetCidrBlockRequest, ::AWS::EC2::DisassociateSubnetCidrBlockResponse, ec2: true

    # Disassociates the specified subnets from the transit gateway multicast
    # domain.
    query_operation disassociate_transit_gateway_multicast_domain, "DisassociateTransitGatewayMulticastDomain", ::AWS::EC2::DisassociateTransitGatewayMulticastDomainRequest, ::AWS::EC2::DisassociateTransitGatewayMulticastDomainResponse, ec2: true

    # Removes the association between an an attachment and a policy table.
    query_operation disassociate_transit_gateway_policy_table, "DisassociateTransitGatewayPolicyTable", ::AWS::EC2::DisassociateTransitGatewayPolicyTableRequest, ::AWS::EC2::DisassociateTransitGatewayPolicyTableResponse, ec2: true

    # Disassociates a resource attachment from a transit gateway route
    # table.
    query_operation disassociate_transit_gateway_route_table, "DisassociateTransitGatewayRouteTable", ::AWS::EC2::DisassociateTransitGatewayRouteTableRequest, ::AWS::EC2::DisassociateTransitGatewayRouteTableResponse, ec2: true

    # Removes an association between a branch network interface with a trunk
    # network interface.
    query_operation disassociate_trunk_interface, "DisassociateTrunkInterface", ::AWS::EC2::DisassociateTrunkInterfaceRequest, ::AWS::EC2::DisassociateTrunkInterfaceResponse, ec2: true,
      idempotency_token: true

    # Disassociates a CIDR block from a VPC. To disassociate the CIDR block,
    # you must specify its association ID. You can get the association ID by
    # using DescribeVpcs. You must detach or delete all gateways and
    # resources that are associated with the CIDR block before you can
    # disassociate it.
    #
    # You cannot disassociate the CIDR block with which you originally
    # created the VPC (the 			primary CIDR block).
    query_operation disassociate_vpc_cidr_block, "DisassociateVpcCidrBlock", ::AWS::EC2::DisassociateVpcCidrBlockRequest, ::AWS::EC2::DisassociateVpcCidrBlockResponse, ec2: true

    # Enables Elastic IP address transfer. For more information, see
    # [Transfer Elastic IP
    # addresses](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-eips.html#transfer-EIPs-intro)
    # in the *Amazon VPC User Guide*.
    query_operation enable_address_transfer, "EnableAddressTransfer", ::AWS::EC2::EnableAddressTransferRequest, ::AWS::EC2::EnableAddressTransferResponse, ec2: true

    # Enables Allowed AMIs for your account in the specified Amazon Web
    # Services Region. Two values are accepted:
    #
    # - `enabled`: The image criteria in your Allowed AMIs settings are
    #   applied. As a result, only AMIs matching these criteria are
    #   discoverable and can be used by your account to launch instances.
    # - `audit-mode`: The image criteria in your Allowed AMIs settings are
    #   not applied. No restrictions are placed on AMI discoverability or
    #   usage. Users in your account can launch instances using any public
    #   AMI or AMI shared with your account. The purpose of `audit-mode` is
    #   to indicate which AMIs will be affected when Allowed AMIs is
    #   `enabled`. In `audit-mode`, each AMI displays either
    #   `"ImageAllowed": true` or `"ImageAllowed": false` to indicate
    #   whether the AMI will be discoverable and available to users in the
    #   account when Allowed AMIs is enabled.
    #
    # **Note:**
    #
    # The Allowed AMIs feature does not restrict the AMIs owned by your
    # account. Regardless of the criteria you set, the AMIs created by your
    # account will always be discoverable and usable by users in your
    # account.
    #
    # For more information, see [Control the discovery and use of AMIs in
    # Amazon EC2 with Allowed
    # AMIs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-allowed-amis.html)
    # in *Amazon EC2 User Guide*.
    query_operation enable_allowed_images_settings, "EnableAllowedImagesSettings", ::AWS::EC2::EnableAllowedImagesSettingsRequest, ::AWS::EC2::EnableAllowedImagesSettingsResponse, ec2: true

    # Suppresses application status checks for the specified instances.
    # While suppressed, health checks continue to run but do not affect the
    # instance-level application status. The following rules apply:
    #
    # - You can specify a maximum of 100 instance IDs for each request.
    # - Use `DisableApplicationStatusCheckSuppression` to resume normal
    #   health check reporting.
    # - If you do not specify `DurationSeconds`, suppression continues
    #   indefinitely until you call
    #   `DisableApplicationStatusCheckSuppression`.
    query_operation enable_application_status_check_suppression, "EnableApplicationStatusCheckSuppression", ::AWS::EC2::EnableApplicationStatusCheckSuppressionRequest, ::AWS::EC2::EnableApplicationStatusCheckSuppressionResponse, ec2: true,
      idempotency_token: true

    # Enables Infrastructure Performance subscriptions.
    query_operation enable_aws_network_performance_metric_subscription, "EnableAwsNetworkPerformanceMetricSubscription", ::AWS::EC2::EnableAwsNetworkPerformanceMetricSubscriptionRequest, ::AWS::EC2::EnableAwsNetworkPerformanceMetricSubscriptionResponse, ec2: true

    # Enables the specified feature of the Amazon EC2 integration with
    # Amazon Web Services Organizations for your organization in the
    # specified Amazon Web Services Region. Feature enablement is per
    # Region, so enable the feature in each Region where you want it to
    # apply. Call this operation from the management account or the
    # delegated administrator for Amazon EC2. You must first turn on the
    # integration with
    # [EnableAwsOrganizationsManagement](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_EnableAwsOrganizationsManagement.html).
    #
    # After you enable image organization path stamping, you can see the
    # organization path of the owning account on AMIs that accounts in your
    # organization create in that Region.
    #
    # For more information, see [Manage image organization path
    # stamping](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-organizations-enable.html#ec2-organizations-manage-features)
    # in the *Amazon EC2 User Guide*.
    query_operation enable_aws_organizations_feature, "EnableAwsOrganizationsFeature", ::AWS::EC2::EnableAwsOrganizationsFeatureRequest, ::AWS::EC2::EnableAwsOrganizationsFeatureResponse, ec2: true

    # Enables the Amazon EC2 integration with Amazon Web Services
    # Organizations for your organization in the specified Amazon Web
    # Services Region. Call this operation from the management account,
    # after you enable trusted access for the service principal
    # `organizations.ec2.amazonaws.com` in Amazon Web Services
    # Organizations.
    #
    # This operation creates the service-linked role
    # `AWSServiceRoleForEC2Organizations` in the management account if it
    # doesn't exist yet. No feature is enabled by default. To enable image
    # organization path stamping in the same call, pass
    # `image-organization-path-stamping` in the `Features` parameter.
    #
    # For more information, see [Set up the Amazon EC2 integration with
    # Amazon Web Services
    # Organizations](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-organizations-enable.html)
    # in the *Amazon EC2 User Guide*.
    query_operation enable_aws_organizations_management, "EnableAwsOrganizationsManagement", ::AWS::EC2::EnableAwsOrganizationsManagementRequest, ::AWS::EC2::EnableAwsOrganizationsManagementResponse, ec2: true

    # Enables EC2 Capacity Manager for your account. This starts data
    # ingestion for your EC2 capacity usage across On-Demand, Spot, and
    # Capacity Reservations. Initial data processing may take several hours
    # to complete.
    query_operation enable_capacity_manager, "EnableCapacityManager", ::AWS::EC2::EnableCapacityManagerRequest, ::AWS::EC2::EnableCapacityManagerResponse, ec2: true,
      idempotency_token: true

    # Enables EBS encryption by default for your account in the current
    # Region.
    #
    # After you enable encryption by default, the EBS volumes that you
    # create are 	always encrypted, either using the default KMS key or the
    # KMS key that you specified when you created each volume. For more
    # information, see [Amazon EBS
    # encryption](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-encryption.html)
    # in the *Amazon EBS User Guide*.
    #
    # Enabling encryption by default has no effect on the encryption status
    # of your existing volumes.
    #
    # After you enable encryption by default, you can no longer launch
    # instances using instance types that do not support encryption. For
    # more information, see [Supported instance
    # types](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-encryption-requirements.html#ebs-encryption_supported_instances).
    query_operation enable_ebs_encryption_by_default, "EnableEbsEncryptionByDefault", ::AWS::EC2::EnableEbsEncryptionByDefaultRequest, ::AWS::EC2::EnableEbsEncryptionByDefaultResponse, ec2: true

    # When you enable Windows fast launch for a Windows AMI, images are
    # pre-provisioned, using snapshots to launch instances up to 65% faster.
    # To create the optimized Windows image, Amazon EC2 launches an instance
    # and runs through Sysprep steps, rebooting as required. Then it creates
    # a set of reserved snapshots that are used for subsequent launches. The
    # reserved snapshots are automatically replenished as they are used,
    # depending on your settings for launch frequency.
    #
    # **Note:**
    #
    # You can only change these settings for Windows AMIs that you own or
    # that have been shared with you.
    query_operation enable_fast_launch, "EnableFastLaunch", ::AWS::EC2::EnableFastLaunchRequest, ::AWS::EC2::EnableFastLaunchResponse, ec2: true

    # Enables fast snapshot restores for the specified snapshots in the
    # specified Availability Zones.
    #
    # You get the full benefit of fast snapshot restores after they enter
    # the `enabled` state.
    #
    # For more information, see [Amazon EBS fast snapshot
    # restore](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-fast-snapshot-restore.html)
    # in the *Amazon EBS User Guide*.
    query_operation enable_fast_snapshot_restores, "EnableFastSnapshotRestores", ::AWS::EC2::EnableFastSnapshotRestoresRequest, ::AWS::EC2::EnableFastSnapshotRestoresResponse, ec2: true

    # Re-enables a disabled AMI. The re-enabled AMI is marked as `available`
    # and can be used for instance launches, appears in describe operations,
    # and can be shared. Amazon Web Services accounts, organizations, and
    # Organizational Units that lost access to the AMI when it was disabled
    # do not regain access automatically. Once the AMI is available, it can
    # be shared with them again.
    #
    # Only the AMI owner can re-enable a disabled AMI.
    #
    # For more information, see [Disable an Amazon EC2
    # AMI](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/disable-an-ami.html)
    # in the *Amazon EC2 User Guide*.
    query_operation enable_image, "EnableImage", ::AWS::EC2::EnableImageRequest, ::AWS::EC2::EnableImageResponse, ec2: true

    # Enables *block public access for AMIs* at the account level in the
    # specified Amazon Web Services Region. This prevents the public sharing
    # of your AMIs. However, if you already have public AMIs, they will
    # remain publicly available.
    #
    # The API can take up to 10 minutes to configure this setting. During
    # this time, if you run
    # [GetImageBlockPublicAccessState](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_GetImageBlockPublicAccessState.html),
    # the response will be `unblocked`. When the API has completed the
    # configuration, the response will be `block-new-sharing`.
    #
    # For more information, see [Block public access to your
    # AMIs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/block-public-access-to-amis.html)
    # in the *Amazon EC2 User Guide*.
    query_operation enable_image_block_public_access, "EnableImageBlockPublicAccess", ::AWS::EC2::EnableImageBlockPublicAccessRequest, ::AWS::EC2::EnableImageBlockPublicAccessResponse, ec2: true

    # Enables deprecation of the specified AMI at the specified date and
    # time.
    #
    # For more information, see [Deprecate an
    # AMI](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-deprecate.html)
    # in the *Amazon EC2 User Guide*.
    query_operation enable_image_deprecation, "EnableImageDeprecation", ::AWS::EC2::EnableImageDeprecationRequest, ::AWS::EC2::EnableImageDeprecationResponse, ec2: true

    # Enables deregistration protection for an AMI. When deregistration
    # protection is enabled, the AMI can't be deregistered.
    #
    # To allow the AMI to be deregistered, you must first disable
    # deregistration protection.
    #
    # For more information, see [Protect an Amazon EC2 AMI from
    # deregistration](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-deregistration-protection.html)
    # in the *Amazon EC2 User Guide*.
    query_operation enable_image_deregistration_protection, "EnableImageDeregistrationProtection", ::AWS::EC2::EnableImageDeregistrationProtectionRequest, ::AWS::EC2::EnableImageDeregistrationProtectionResponse, ec2: true

    # Enable Amazon EC2 instances running in an SQL Server High Availability
    # cluster for SQL Server High Availability instance standby detection
    # monitoring. Once enabled, Amazon Web Services monitors the metadata
    # for the instances to determine whether they are active or standby
    # nodes in the SQL Server High Availability cluster. If the instances
    # are determined to be standby failover nodes, Amazon Web Services
    # automatically applies SQL Server licensing fee waiver for those
    # instances.
    #
    # To register an instance, it must be running a Windows SQL Server
    # license-included AMI and have the Amazon Web Services Systems Manager
    # agent installed and running. Only Windows Server 2019 and later and
    # SQL Server (Standard and Enterprise editions) 2017 and later are
    # supported. For more information, see [Prerequisites for using SQL
    # Server High Availability instance standby
    # detection](https://docs.aws.amazon.com/sql-server-ec2/latest/userguide/prerequisites-and-requirements.html).
    query_operation enable_instance_sql_ha_standby_detections, "EnableInstanceSqlHaStandbyDetections", ::AWS::EC2::EnableInstanceSqlHaStandbyDetectionsRequest, ::AWS::EC2::EnableInstanceSqlHaStandbyDetectionsResponse, ec2: true

    # Enables Resource Public Key Infrastructure (RPKI) on an existing IPAM
    # internet registry association by providing BGP Public Key
    # Infrastructure (BPKI) certificate details. After enabling, you can
    # create Route Origin Authorizations (ROAs) for prefixes registered with
    # the internet registry.
    query_operation enable_ipam_internet_registry_association, "EnableIpamInternetRegistryAssociation", ::AWS::EC2::EnableIpamInternetRegistryAssociationRequest, ::AWS::EC2::EnableIpamInternetRegistryAssociationResponse, ec2: true,
      idempotency_token: true

    # Enable an Organizations member account as the IPAM admin account. You
    # cannot select the Organizations management account as the IPAM admin
    # account. For more information, see [Enable integration with
    # Organizations](https://docs.aws.amazon.com/vpc/latest/ipam/enable-integ-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation enable_ipam_organization_admin_account, "EnableIpamOrganizationAdminAccount", ::AWS::EC2::EnableIpamOrganizationAdminAccountRequest, ::AWS::EC2::EnableIpamOrganizationAdminAccountResponse, ec2: true

    # Enables an IPAM policy.
    #
    # An IPAM policy is a set of rules that define how public IPv4 addresses
    # from IPAM pools are allocated to Amazon Web Services resources. Each
    # rule maps an Amazon Web Services service to IPAM pools that the
    # service will use to get IP addresses. A single policy can have
    # multiple rules and be applied to multiple Amazon Web Services Regions.
    # If the IPAM pool run out of addresses then the services fallback to
    # Amazon-provided IP addresses. A policy can be applied to an individual
    # Amazon Web Services account or an entity within Amazon Web Services
    # Organizations.
    #
    # For more information, see [Define public IPv4 allocation strategy with
    # IPAM
    # policies](https://docs.aws.amazon.com/vpc/latest/ipam/define-public-ipv4-allocation-strategy-with-ipam-policies.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation enable_ipam_policy, "EnableIpamPolicy", ::AWS::EC2::EnableIpamPolicyRequest, ::AWS::EC2::EnableIpamPolicyResponse, ec2: true

    # Establishes a trust relationship between Reachability Analyzer and
    # Organizations. This operation must be performed by the management
    # account for the organization.
    #
    # After you establish a trust relationship, a user in the management
    # account or a delegated administrator account can run a cross-account
    # analysis using resources from the member accounts.
    query_operation enable_reachability_analyzer_organization_sharing, "EnableReachabilityAnalyzerOrganizationSharing", ::AWS::EC2::EnableReachabilityAnalyzerOrganizationSharingRequest, ::AWS::EC2::EnableReachabilityAnalyzerOrganizationSharingResponse, ec2: true

    # Defines which route tables the route server can update with routes.
    #
    # When enabled, route server propagation installs the routes in the FIB
    # on the route table you've specified. Route server supports IPv4 and
    # IPv6 route propagation.
    #
    # For more information see [Dynamic routing in your VPC with VPC Route
    # Server](https://docs.aws.amazon.com/vpc/latest/userguide/dynamic-routing-route-server.html)
    # in the *Amazon VPC User Guide*.
    query_operation enable_route_server_propagation, "EnableRouteServerPropagation", ::AWS::EC2::EnableRouteServerPropagationRequest, ::AWS::EC2::EnableRouteServerPropagationResponse, ec2: true

    # Enables access to the EC2 serial console of all instances for your
    # account. By default, 			access to the EC2 serial console is disabled
    # for your account. For more information, see [Manage account access to
    # the EC2 serial
    # console](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configure-access-to-serial-console.html#serial-console-account-access)
    # 			in the *Amazon EC2 User Guide*.
    query_operation enable_serial_console_access, "EnableSerialConsoleAccess", ::AWS::EC2::EnableSerialConsoleAccessRequest, ::AWS::EC2::EnableSerialConsoleAccessResponse, ec2: true

    # Enables or modifies the *block public access for snapshots* setting at
    # the account level for the specified Amazon Web Services Region. After
    # you enable block public access for snapshots in a Region, users can no
    # longer request public sharing for snapshots in that Region. Snapshots
    # that are already publicly shared are either treated as private or they
    # remain publicly shared, depending on the **State** that you specify.
    #
    # **Important:**
    #
    # Enabling block public access for snapshots in *block all sharing* mode
    # does not change the permissions for snapshots that are already
    # publicly shared. Instead, it prevents these snapshots from be publicly
    # visible and publicly accessible. Therefore, the attributes for these
    # snapshots still indicate that they are publicly shared, even though
    # they are not publicly available.
    #
    # If you later disable block public access or change the mode to *block
    # new sharing*, these snapshots will become publicly available again.
    #
    # For more information, see [Block public access for
    # snapshots](https://docs.aws.amazon.com/ebs/latest/userguide/block-public-access-snapshots.html)
    # in the *Amazon EBS User Guide*.
    query_operation enable_snapshot_block_public_access, "EnableSnapshotBlockPublicAccess", ::AWS::EC2::EnableSnapshotBlockPublicAccessRequest, ::AWS::EC2::EnableSnapshotBlockPublicAccessResponse, ec2: true

    # Enables the specified attachment to propagate routes to the specified
    # propagation route table.
    query_operation enable_transit_gateway_route_table_propagation, "EnableTransitGatewayRouteTablePropagation", ::AWS::EC2::EnableTransitGatewayRouteTablePropagationRequest, ::AWS::EC2::EnableTransitGatewayRouteTablePropagationResponse, ec2: true

    # Enables a virtual private gateway (VGW) to propagate routes to the
    # specified route table of a VPC.
    query_operation enable_vgw_route_propagation, "EnableVgwRoutePropagation", ::AWS::EC2::EnableVgwRoutePropagationRequest, nil, return_type: Nil, ec2: true

    # Enables I/O operations for a volume that had I/O operations disabled
    # because the data on the volume was potentially inconsistent.
    query_operation enable_volume_io, "EnableVolumeIO", ::AWS::EC2::EnableVolumeIORequest, nil, return_type: Nil, ec2: true

    # **Note:**
    #
    # This action is deprecated.
    #
    # Enables a VPC for ClassicLink. You can then link EC2-Classic instances
    # to your 			ClassicLink-enabled VPC to allow communication over private
    # IP addresses. You cannot 			enable your VPC for ClassicLink if any of
    # your VPC route tables have existing routes for 			address ranges
    # within the `10.0.0.0/8` IP address range, excluding local 			routes
    # for VPCs in the `10.0.0.0/16` and `10.1.0.0/16` IP address 			ranges.
    query_operation enable_vpc_classic_link, "EnableVpcClassicLink", ::AWS::EC2::EnableVpcClassicLinkRequest, ::AWS::EC2::EnableVpcClassicLinkResponse, ec2: true

    # **Note:**
    #
    # This action is deprecated.
    #
    # Enables a VPC to support DNS hostname resolution for ClassicLink. If
    # enabled, the DNS 			hostname of a linked EC2-Classic instance resolves
    # to its private IP address when 			addressed from an instance in the
    # VPC to which it's linked. Similarly, the DNS hostname 			of an
    # instance in a VPC resolves to its private IP address when addressed
    # from a linked 			EC2-Classic instance.
    #
    # You must specify a VPC ID in the request.
    query_operation enable_vpc_classic_link_dns_support, "EnableVpcClassicLinkDnsSupport", ::AWS::EC2::EnableVpcClassicLinkDnsSupportRequest, ::AWS::EC2::EnableVpcClassicLinkDnsSupportResponse, ec2: true

    # Downloads the client certificate revocation list for the specified
    # Client VPN endpoint.
    query_operation export_client_vpn_client_certificate_revocation_list, "ExportClientVpnClientCertificateRevocationList", ::AWS::EC2::ExportClientVpnClientCertificateRevocationListRequest, ::AWS::EC2::ExportClientVpnClientCertificateRevocationListResponse, ec2: true

    # Downloads the contents of the Client VPN endpoint configuration file
    # for the specified Client VPN endpoint. The Client VPN endpoint
    # configuration 			file includes the Client VPN endpoint and certificate
    # information clients need to establish a connection 			with the Client
    # VPN endpoint.
    query_operation export_client_vpn_client_configuration, "ExportClientVpnClientConfiguration", ::AWS::EC2::ExportClientVpnClientConfigurationRequest, ::AWS::EC2::ExportClientVpnClientConfigurationResponse, ec2: true

    # Exports an Amazon Machine Image (AMI) to a VM file. For more
    # information, see [Exporting a VM directly from an Amazon Machine Image
    # (AMI)](https://docs.aws.amazon.com/vm-import/latest/userguide/vmexport_image.html)
    # in the *VM Import/Export User Guide*.
    query_operation export_image, "ExportImage", ::AWS::EC2::ExportImageRequest, ::AWS::EC2::ExportImageResponse, ec2: true,
      idempotency_token: true

    # Exports routes from the specified transit gateway route table to the
    # specified S3 bucket. By default, all routes are exported.
    # Alternatively, you can filter by CIDR range.
    #
    # The routes are saved to the specified bucket in a JSON file. For more
    # information, see [Export route tables to Amazon
    # S3](https://docs.aws.amazon.com/vpc/latest/tgw/tgw-route-tables.html#tgw-export-route-tables)
    # in the *Amazon Web Services Transit Gateways Guide*.
    query_operation export_transit_gateway_routes, "ExportTransitGatewayRoutes", ::AWS::EC2::ExportTransitGatewayRoutesRequest, ::AWS::EC2::ExportTransitGatewayRoutesResponse, ec2: true

    # Exports the client configuration for a Verified Access instance.
    query_operation export_verified_access_instance_client_configuration, "ExportVerifiedAccessInstanceClientConfiguration", ::AWS::EC2::ExportVerifiedAccessInstanceClientConfigurationRequest, ::AWS::EC2::ExportVerifiedAccessInstanceClientConfigurationResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Initiates a failover for a single Multi-Availability Zone (Multi-AZ)
    # EBS volume, or fails over all Multi-AZ volumes that are attached to an
    # instance and have their active replica in the instance's Availability
    # Zone. During a failover, EBS promotes the standby replica to the
    # active replica. After the failover, the volume's active and standby
    # Availability Zones are swapped.
    #
    # Specify either a `VolumeId` or an `InstanceId`:
    #
    # - `VolumeId`: Fails over the specified volume.
    # - `InstanceId`: Fails over all Multi-AZ volumes that are attached to
    #   the instance and have their active replica in the instance's
    #   Availability Zone. The following attached volumes are not failed
    #   over: Volumes that are not Multi-AZ volumes.
    # - Multi-AZ volumes whose standby replica is in the instance's
    #   Availability Zone.
    #
    # When you specify `InstanceId`, all of the volumes fail over together,
    # and the failover is crash-consistent across all of the volumes. The
    # failover is atomic: either all of the volumes fail over, or none of
    # them do.
    query_operation failover_volumes, "FailoverVolumes", ::AWS::EC2::FailoverVolumesRequest, ::AWS::EC2::FailoverVolumesResponse, ec2: true

    # Returns the currently negotiated security parameters for an active VPN
    # tunnel, including IKE version, DH groups, encryption algorithms, and
    # integrity algorithms.
    query_operation get_active_vpn_tunnel_status, "GetActiveVpnTunnelStatus", ::AWS::EC2::GetActiveVpnTunnelStatusRequest, ::AWS::EC2::GetActiveVpnTunnelStatusResponse, ec2: true

    # Gets the current state of the Allowed AMIs setting and the list of
    # Allowed AMIs criteria at the account level in the specified Region.
    #
    # **Note:**
    #
    # The Allowed AMIs feature does not restrict the AMIs owned by your
    # account. Regardless of the criteria you set, the AMIs created by your
    # account will always be discoverable and usable by users in your
    # account.
    #
    # For more information, see [Control the discovery and use of AMIs in
    # Amazon EC2 with Allowed
    # AMIs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-allowed-amis.html)
    # in *Amazon EC2 User Guide*.
    query_operation get_allowed_images_settings, "GetAllowedImagesSettings", ::AWS::EC2::GetAllowedImagesSettingsRequest, ::AWS::EC2::GetAllowedImagesSettingsResponse, ec2: true

    # Returns the IAM roles that are associated with the specified ACM (ACM)
    # certificate. 			It also returns the name of the Amazon S3 bucket and
    # the Amazon S3 object key where the certificate, 			certificate chain,
    # and encrypted private key bundle are stored, and the ARN of the KMS
    # key 			that's used to encrypt the private key.
    query_operation get_associated_enclave_certificate_iam_roles, "GetAssociatedEnclaveCertificateIamRoles", ::AWS::EC2::GetAssociatedEnclaveCertificateIamRolesRequest, ::AWS::EC2::GetAssociatedEnclaveCertificateIamRolesResponse, ec2: true

    # Gets information about the IPv6 CIDR block associations for a
    # specified IPv6 address pool.
    query_operation get_associated_ipv6_pool_cidrs, "GetAssociatedIpv6PoolCidrs", ::AWS::EC2::GetAssociatedIpv6PoolCidrsRequest, ::AWS::EC2::GetAssociatedIpv6PoolCidrsResponse, ec2: true

    # Gets network performance data.
    query_operation get_aws_network_performance_data, "GetAwsNetworkPerformanceData", ::AWS::EC2::GetAwsNetworkPerformanceDataRequest, ::AWS::EC2::GetAwsNetworkPerformanceDataResponse, ec2: true

    # Gets the state of the specified feature of the Amazon EC2 integration
    # with Amazon Web Services Organizations for your organization in the
    # specified Amazon Web Services Region. Call this operation from the
    # management account or the delegated administrator for Amazon EC2.
    #
    # For more information, see [Manage image organization path
    # stamping](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-organizations-enable.html#ec2-organizations-manage-features)
    # in the *Amazon EC2 User Guide*.
    query_operation get_aws_organizations_feature_state, "GetAwsOrganizationsFeatureState", ::AWS::EC2::GetAwsOrganizationsFeatureStateRequest, ::AWS::EC2::GetAwsOrganizationsFeatureStateResponse, ec2: true

    # Retrieves the current configuration and status of EC2 Capacity Manager
    # for your account, including enablement status, Organizations access
    # settings, and data ingestion status.
    query_operation get_capacity_manager_attributes, "GetCapacityManagerAttributes", ::AWS::EC2::GetCapacityManagerAttributesRequest, ::AWS::EC2::GetCapacityManagerAttributesResponse, ec2: true

    # Retrieves capacity usage metrics for your EC2 resources. Returns
    # time-series data for metrics like unused capacity, utilization rates,
    # and costs across On-Demand, Spot, and Capacity Reservations. Data can
    # be grouped and filtered by various dimensions such as region, account,
    # and instance family.
    query_operation get_capacity_manager_metric_data, "GetCapacityManagerMetricData", ::AWS::EC2::GetCapacityManagerMetricDataRequest, ::AWS::EC2::GetCapacityManagerMetricDataResponse, ec2: true

    # Retrieves the available dimension values for capacity metrics within a
    # specified time range. This is useful for discovering what accounts,
    # regions, instance families, and other dimensions have data available
    # for filtering and grouping.
    query_operation get_capacity_manager_metric_dimensions, "GetCapacityManagerMetricDimensions", ::AWS::EC2::GetCapacityManagerMetricDimensionsRequest, ::AWS::EC2::GetCapacityManagerMetricDimensionsResponse, ec2: true

    # Retrieves the tag keys that are currently being monitored by EC2
    # Capacity Manager. Monitored tag keys are included as dimensions in
    # capacity metric data, enabling you to group and filter metrics by tag
    # values.
    query_operation get_capacity_manager_monitored_tag_keys, "GetCapacityManagerMonitoredTagKeys", ::AWS::EC2::GetCapacityManagerMonitoredTagKeysRequest, ::AWS::EC2::GetCapacityManagerMonitoredTagKeysResponse, ec2: true

    # Scores how well each instance type and Availability Zone combination
    # can support a capacity request, based on current Amazon EC2 capacity.
    # The response includes a score for each combination and an aggregate
    # score for all combinations in the request. This action doesn't launch
    # or reserve instances, and a score doesn't guarantee that a later
    # launch will succeed.
    #
    # Call this action in the Region where you turned on Capacity Manager. A
    # single request can include Availability Zones in any Region. Real-time
    # supportability checks are available only to Amazon Web Services
    # Support customers on the Unified Operations plan.
    #
    # For more information, see [Check
    # supportability](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/capacity-manager-supportability.html)
    # in the *Amazon EC2 User Guide*.
    query_operation get_capacity_manager_supportability_scores, "GetCapacityManagerSupportabilityScores", ::AWS::EC2::GetCapacityManagerSupportabilityScoresRequest, ::AWS::EC2::GetCapacityManagerSupportabilityScoresResponse, ec2: true

    # Gets usage information about a Capacity Reservation. If the Capacity
    # Reservation is 			shared, it shows usage information for the Capacity
    # Reservation owner and each Amazon Web Services account that is
    # currently using the shared capacity. If the Capacity 			Reservation is
    # not shared, it shows only the Capacity Reservation owner's usage.
    query_operation get_capacity_reservation_usage, "GetCapacityReservationUsage", ::AWS::EC2::GetCapacityReservationUsageRequest, ::AWS::EC2::GetCapacityReservationUsageResponse, ec2: true

    # Describes the authorization policy for a Client VPN endpoint.
    query_operation get_client_vpn_endpoint_authorization_policy, "GetClientVpnEndpointAuthorizationPolicy", ::AWS::EC2::GetClientVpnEndpointAuthorizationPolicyRequest, ::AWS::EC2::GetClientVpnEndpointAuthorizationPolicyResponse, ec2: true

    # Describes the allocations from the specified customer-owned address
    # pool.
    query_operation get_coip_pool_usage, "GetCoipPoolUsage", ::AWS::EC2::GetCoipPoolUsageRequest, ::AWS::EC2::GetCoipPoolUsageResponse, ec2: true

    # Gets the console output for the specified instance. For Linux
    # instances, the instance console output displays the exact console
    # output that would normally be displayed on a physical monitor attached
    # to a computer. For Windows instances, the instance console output
    # includes the last three system event log errors.
    #
    # For more information, see [Instance console
    # output](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-console.html#instance-console-console-output)
    # in the *Amazon EC2 User Guide*.
    query_operation get_console_output, "GetConsoleOutput", ::AWS::EC2::GetConsoleOutputRequest, ::AWS::EC2::GetConsoleOutputResponse, ec2: true

    # Retrieve a JPG-format screenshot of a running instance to help with
    # troubleshooting.
    #
    # The returned content is Base64-encoded.
    #
    # For more information, see [Instance console
    # output](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/troubleshoot-unreachable-instance.html#instance-console-console-output)
    # in the *Amazon EC2 User Guide*.
    query_operation get_console_screenshot, "GetConsoleScreenshot", ::AWS::EC2::GetConsoleScreenshotRequest, ::AWS::EC2::GetConsoleScreenshotResponse, ec2: true

    # Retrieves a summary of the account status report.
    #
    # To view the full report, download it from the Amazon S3 bucket where
    # it was saved. Reports are accessible only when they have the
    # `complete` status. Reports with other statuses (`running`,
    # `cancelled`, or `error`) are not available in the S3 bucket. For more
    # information about downloading objects from an S3 bucket, see
    # [Downloading
    # objects](https://docs.aws.amazon.com/AmazonS3/latest/userguide/download-objects.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # For more information, see [Generating the account status report for
    # declarative
    # policies](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative_status-report.html)
    # in the *Amazon Web Services Organizations User Guide*.
    query_operation get_declarative_policies_report_summary, "GetDeclarativePoliciesReportSummary", ::AWS::EC2::GetDeclarativePoliciesReportSummaryRequest, ::AWS::EC2::GetDeclarativePoliciesReportSummaryResponse, ec2: true

    # Describes the default credit option for CPU usage of a burstable
    # performance instance family.
    #
    # For more information, see [Burstable performance
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/burstable-performance-instances.html)
    # in the *Amazon EC2 User Guide*.
    query_operation get_default_credit_specification, "GetDefaultCreditSpecification", ::AWS::EC2::GetDefaultCreditSpecificationRequest, ::AWS::EC2::GetDefaultCreditSpecificationResponse, ec2: true

    # Describes the default KMS key for EBS encryption by default for your
    # account in this Region.
    #
    # For more information, see [Amazon EBS
    # encryption](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-encryption.html)
    # in the *Amazon EBS User Guide*.
    query_operation get_ebs_default_kms_key_id, "GetEbsDefaultKmsKeyId", ::AWS::EC2::GetEbsDefaultKmsKeyIdRequest, ::AWS::EC2::GetEbsDefaultKmsKeyIdResponse, ec2: true

    # Describes whether EBS encryption by default is enabled for your
    # account in the current Region.
    #
    # For more information, see [Amazon EBS
    # encryption](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-encryption.html)
    # in the *Amazon EBS User Guide*.
    query_operation get_ebs_encryption_by_default, "GetEbsEncryptionByDefault", ::AWS::EC2::GetEbsEncryptionByDefaultRequest, ::AWS::EC2::GetEbsEncryptionByDefaultResponse, ec2: true

    # Gets the enabled IPAM policy.
    #
    # An IPAM policy is a set of rules that define how public IPv4 addresses
    # from IPAM pools are allocated to Amazon Web Services resources. Each
    # rule maps an Amazon Web Services service to IPAM pools that the
    # service will use to get IP addresses. A single policy can have
    # multiple rules and be applied to multiple Amazon Web Services Regions.
    # If the IPAM pool run out of addresses then the services fallback to
    # Amazon-provided IP addresses. A policy can be applied to an individual
    # Amazon Web Services account or an entity within Amazon Web Services
    # Organizations.
    query_operation get_enabled_ipam_policy, "GetEnabledIpamPolicy", ::AWS::EC2::GetEnabledIpamPolicyRequest, ::AWS::EC2::GetEnabledIpamPolicyResponse, ec2: true

    # Generates a CloudFormation template that streamlines and automates the
    # integration of VPC flow logs with Amazon Athena. This make it easier
    # for you to query and gain insights from VPC flow logs data. Based on
    # the information that you provide, we configure resources in the
    # template to do the following:
    #
    # - Create a table in Athena that maps fields to a custom log format
    # - Create a Lambda function that updates the table with new partitions
    #   on a daily, weekly, or monthly basis
    # - Create a table partitioned between two timestamps in the past
    # - Create a set of named queries in Athena that you can use to get
    #   started quickly
    #
    # **Note:**
    #
    # `GetFlowLogsIntegrationTemplate` does not support integration between
    # Amazon Web Services Transit Gateway Flow Logs or Amazon Web Services
    # Cloud WAN Flow Logs and Amazon Athena.
    query_operation get_flow_logs_integration_template, "GetFlowLogsIntegrationTemplate", ::AWS::EC2::GetFlowLogsIntegrationTemplateRequest, ::AWS::EC2::GetFlowLogsIntegrationTemplateResponse, ec2: true

    # Lists the resource groups to which a Capacity Reservation has been
    # added.
    query_operation get_groups_for_capacity_reservation, "GetGroupsForCapacityReservation", ::AWS::EC2::GetGroupsForCapacityReservationRequest, ::AWS::EC2::GetGroupsForCapacityReservationResponse, ec2: true

    # Preview a reservation purchase with configurations that match those of
    # your Dedicated Host. You must have active Dedicated Hosts in your
    # account before you purchase a reservation.
    #
    # This is a preview of the PurchaseHostReservation action and does not
    # result in the offering being purchased.
    query_operation get_host_reservation_purchase_preview, "GetHostReservationPurchasePreview", ::AWS::EC2::GetHostReservationPurchasePreviewRequest, ::AWS::EC2::GetHostReservationPurchasePreviewResponse, ec2: true

    # Retrieves the ancestry chain of the specified AMI, tracing its lineage
    # back to the root AMI. For more information, see [AMI
    # ancestry](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-ancestry.html)
    # in *Amazon EC2 User Guide*.
    query_operation get_image_ancestry, "GetImageAncestry", ::AWS::EC2::GetImageAncestryRequest, ::AWS::EC2::GetImageAncestryResponse, ec2: true

    # Gets the current state of *block public access for AMIs* at the
    # account level in the specified Amazon Web Services Region.
    #
    # For more information, see [Block public access to your
    # AMIs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/block-public-access-to-amis.html)
    # in the *Amazon EC2 User Guide*.
    query_operation get_image_block_public_access_state, "GetImageBlockPublicAccessState", ::AWS::EC2::GetImageBlockPublicAccessStateRequest, ::AWS::EC2::GetImageBlockPublicAccessStateResponse, ec2: true

    # Describes the Amazon Inspector vulnerability findings for the
    # specified AMI.
    #
    # You can get findings for AMIs that you own, AMIs that are shared with
    # you, and public AMIs. Amazon Inspector returns findings only for AMIs
    # that it has scanned.
    query_operation get_image_findings, "GetImageFindings", ::AWS::EC2::GetImageFindingsRequest, ::AWS::EC2::GetImageFindingsResponse, ec2: true

    # Gets the default instance metadata service (IMDS) settings that are
    # set at the account level in the specified Amazon Web Services
    # Region.
    #
    # For more information, see [Order of precedence for instance metadata
    # options](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configuring-instance-metadata-options.html#instance-metadata-options-order-of-precedence)
    # in the *Amazon EC2 User Guide*.
    query_operation get_instance_metadata_defaults, "GetInstanceMetadataDefaults", ::AWS::EC2::GetInstanceMetadataDefaultsRequest, ::AWS::EC2::GetInstanceMetadataDefaultsResponse, ec2: true

    # Gets the public endorsement key associated with the Nitro Trusted
    # Platform Module (NitroTPM) for the specified instance.
    query_operation get_instance_tpm_ek_pub, "GetInstanceTpmEkPub", ::AWS::EC2::GetInstanceTpmEkPubRequest, ::AWS::EC2::GetInstanceTpmEkPubResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Returns a list of instance types with the specified instance
    # attributes. You can use the response to preview the instance types
    # without launching instances. Note that the response does not consider
    # capacity.
    #
    # When you specify multiple parameters, you get instance types that
    # satisfy all of the specified parameters. If you specify multiple
    # values for a parameter, you get instance types that satisfy any of the
    # specified values.
    #
    # For more information, see [Preview instance types with specified
    # attributes](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-fleet-attribute-based-instance-type-selection.html#ec2fleet-get-instance-types-from-instance-requirements),
    # [Specify attributes for instance type selection for EC2 Fleet or Spot
    # Fleet](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-fleet-attribute-based-instance-type-selection.html),
    # and [Spot placement
    # score](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/spot-placement-score.html)
    # in the *Amazon EC2 User Guide*, and [Creating mixed instance groups
    # using attribute-based instance type
    # selection](https://docs.aws.amazon.com/autoscaling/ec2/userguide/create-asg-instance-type-requirements.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation get_instance_types_from_instance_requirements, "GetInstanceTypesFromInstanceRequirements", ::AWS::EC2::GetInstanceTypesFromInstanceRequirementsRequest, ::AWS::EC2::GetInstanceTypesFromInstanceRequirementsResponse, ec2: true

    # A binary representation of the UEFI variable store. Only non-volatile
    # variables are stored. This is a base64 encoded and zlib compressed
    # binary value that must be properly encoded.
    #
    # When you use
    # [register-image](https://docs.aws.amazon.com/cli/latest/reference/ec2/register-image.html)
    # to create an AMI, you can create an exact copy of your variable store
    # by passing the UEFI data in the `UefiData` parameter. You can modify
    # the UEFI data by using the [python-uefivars
    # tool](https://github.com/awslabs/python-uefivars) on GitHub. You can
    # use the tool to convert the UEFI data into a human-readable format
    # (JSON), which you can inspect and modify, and then convert back into
    # the binary format to use with register-image.
    #
    # For more information, see [UEFI Secure
    # Boot](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/uefi-secure-boot.html)
    # in the *Amazon EC2 User Guide*.
    query_operation get_instance_uefi_data, "GetInstanceUefiData", ::AWS::EC2::GetInstanceUefiDataRequest, ::AWS::EC2::GetInstanceUefiDataResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Retrieve historical information about a CIDR within an IPAM scope. For
    # more information, see [View the history of IP
    # addresses](https://docs.aws.amazon.com/vpc/latest/ipam/view-history-cidr-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation get_ipam_address_history, "GetIpamAddressHistory", ::AWS::EC2::GetIpamAddressHistoryRequest, ::AWS::EC2::GetIpamAddressHistoryResponse, ec2: true

    # Gets IPAM discovered accounts. A discovered account is an Amazon Web
    # Services account that is monitored under a resource discovery. If you
    # have integrated IPAM with Amazon Web Services Organizations, all
    # accounts in the organization are discovered accounts. Only the IPAM
    # account can get all discovered accounts in the organization.
    query_operation get_ipam_discovered_accounts, "GetIpamDiscoveredAccounts", ::AWS::EC2::GetIpamDiscoveredAccountsRequest, ::AWS::EC2::GetIpamDiscoveredAccountsResponse, ec2: true

    # Gets the public IP addresses that have been discovered by IPAM.
    query_operation get_ipam_discovered_public_addresses, "GetIpamDiscoveredPublicAddresses", ::AWS::EC2::GetIpamDiscoveredPublicAddressesRequest, ::AWS::EC2::GetIpamDiscoveredPublicAddressesResponse, ec2: true

    # Returns the resource CIDRs that are monitored as part of a resource
    # discovery. A discovered resource is a resource CIDR monitored under a
    # resource discovery. The following resources can be discovered: VPCs,
    # Public IPv4 pools, VPC subnets, and Elastic IP addresses.
    query_operation get_ipam_discovered_resource_cidrs, "GetIpamDiscoveredResourceCidrs", ::AWS::EC2::GetIpamDiscoveredResourceCidrsRequest, ::AWS::EC2::GetIpamDiscoveredResourceCidrsResponse, ec2: true

    # Retrieves Border Gateway Protocol (BGP) routes discovered by IPAM
    # resource discovery for a specified Region. Use this operation to view
    # the Bring Your Own IP (BYOIP) address ranges that are currently
    # advertised through BGP. We recommend using pagination to ensure that
    # the operation returns quickly and successfully.
    query_operation get_ipam_discovered_routes, "GetIpamDiscoveredRoutes", ::AWS::EC2::GetIpamDiscoveredRoutesRequest, ::AWS::EC2::GetIpamDiscoveredRoutesResponse, ec2: true

    # Retrieves Autonomous System Numbers (ASNs) registered with an internet
    # registry for an IPAM internet registry association. We recommend using
    # pagination to ensure that the operation returns quickly and
    # successfully.
    query_operation get_ipam_internet_registry_association_asns, "GetIpamInternetRegistryAssociationAsns", ::AWS::EC2::GetIpamInternetRegistryAssociationAsnsRequest, ::AWS::EC2::GetIpamInternetRegistryAssociationAsnsResponse, ec2: true

    # Retrieves IP address CIDRs registered with an internet registry for an
    # IPAM internet registry association. We recommend using pagination to
    # ensure that the operation returns quickly and successfully.
    query_operation get_ipam_internet_registry_association_cidrs, "GetIpamInternetRegistryAssociationCidrs", ::AWS::EC2::GetIpamInternetRegistryAssociationCidrsRequest, ::AWS::EC2::GetIpamInternetRegistryAssociationCidrsResponse, ec2: true

    # Gets the allocation rules for an IPAM policy.
    #
    # An IPAM policy is a set of rules that define how public IPv4 addresses
    # from IPAM pools are allocated to Amazon Web Services resources. Each
    # rule maps an Amazon Web Services service to IPAM pools that the
    # service will use to get IP addresses. A single policy can have
    # multiple rules and be applied to multiple Amazon Web Services Regions.
    # If the IPAM pool run out of addresses then the services fallback to
    # Amazon-provided IP addresses. A policy can be applied to an individual
    # Amazon Web Services account or an entity within Amazon Web Services
    # Organizations.
    #
    # Allocation rules are optional configurations within an IPAM policy
    # that map Amazon Web Services resource types to specific IPAM pools. If
    # no rules are defined, the resource types default to using
    # Amazon-provided IP addresses.
    query_operation get_ipam_policy_allocation_rules, "GetIpamPolicyAllocationRules", ::AWS::EC2::GetIpamPolicyAllocationRulesRequest, ::AWS::EC2::GetIpamPolicyAllocationRulesResponse, ec2: true

    # Gets the Amazon Web Services Organizations targets for an IPAM policy.
    #
    # An IPAM policy is a set of rules that define how public IPv4 addresses
    # from IPAM pools are allocated to Amazon Web Services resources. Each
    # rule maps an Amazon Web Services service to IPAM pools that the
    # service will use to get IP addresses. A single policy can have
    # multiple rules and be applied to multiple Amazon Web Services Regions.
    # If the IPAM pool run out of addresses then the services fallback to
    # Amazon-provided IP addresses. A policy can be applied to an individual
    # Amazon Web Services account or an entity within Amazon Web Services
    # Organizations.
    #
    # A target can be an individual Amazon Web Services account or an entity
    # within an Amazon Web Services Organization to which an IPAM policy can
    # be applied.
    query_operation get_ipam_policy_organization_targets, "GetIpamPolicyOrganizationTargets", ::AWS::EC2::GetIpamPolicyOrganizationTargetsRequest, ::AWS::EC2::GetIpamPolicyOrganizationTargetsResponse, ec2: true

    # Get a list of all the CIDR allocations in an IPAM pool. The Region you
    # use should be the IPAM pool locale. The locale is the Amazon Web
    # Services Region where this IPAM pool is available for allocations.
    #
    # **Note:**
    #
    # If you use this action after
    # [AllocateIpamPoolCidr](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_AllocateIpamPoolCidr.html)
    # or
    # [ReleaseIpamPoolAllocation](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_ReleaseIpamPoolAllocation.html),
    # note that all EC2 API actions follow an [eventual
    # consistency](https://docs.aws.amazon.com/ec2/latest/devguide/eventual-consistency.html)
    # model.
    query_operation get_ipam_pool_allocations, "GetIpamPoolAllocations", ::AWS::EC2::GetIpamPoolAllocationsRequest, ::AWS::EC2::GetIpamPoolAllocationsResponse, ec2: true

    # Get the CIDRs provisioned to an IPAM pool.
    query_operation get_ipam_pool_cidrs, "GetIpamPoolCidrs", ::AWS::EC2::GetIpamPoolCidrsRequest, ::AWS::EC2::GetIpamPoolCidrsResponse, ec2: true

    # Retrieves the CIDR selection rules for an IPAM prefix list resolver.
    # Use this operation to view the business logic that determines which
    # CIDRs are selected for synchronization with prefix lists.
    query_operation get_ipam_prefix_list_resolver_rules, "GetIpamPrefixListResolverRules", ::AWS::EC2::GetIpamPrefixListResolverRulesRequest, ::AWS::EC2::GetIpamPrefixListResolverRulesResponse, ec2: true

    # Retrieves the CIDR entries for a specific version of an IPAM prefix
    # list resolver. This shows the actual CIDRs that were selected and
    # synchronized at a particular point in time.
    query_operation get_ipam_prefix_list_resolver_version_entries, "GetIpamPrefixListResolverVersionEntries", ::AWS::EC2::GetIpamPrefixListResolverVersionEntriesRequest, ::AWS::EC2::GetIpamPrefixListResolverVersionEntriesResponse, ec2: true

    # Retrieves version information for an IPAM prefix list resolver.
    #
    # Each version is a snapshot of what CIDRs matched your rules at that
    # moment in time. The version number increments every time the CIDR list
    # changes due to infrastructure changes.
    #
    # **Version example:**
    #
    # **Initial State (Version 1)**
    #
    # Production environment:
    #
    # - vpc-prod-web (10.1.0.0/16) - tagged env=prod
    # - vpc-prod-db (10.2.0.0/16) - tagged env=prod
    #
    # Resolver rule: Include all VPCs tagged env=prod
    #
    # **Version 1 CIDRs:** 10.1.0.0/16, 10.2.0.0/16
    #
    # **Infrastructure Change (Version 2)**
    #
    # New VPC added:
    #
    # - vpc-prod-api (10.3.0.0/16) - tagged env=prod
    #
    # IPAM automatically detects the change and creates a new version.
    #
    # **Version 2 CIDRs:** 10.1.0.0/16, 10.2.0.0/16, 10.3.0.0/16
    query_operation get_ipam_prefix_list_resolver_versions, "GetIpamPrefixListResolverVersions", ::AWS::EC2::GetIpamPrefixListResolverVersionsRequest, ::AWS::EC2::GetIpamPrefixListResolverVersionsResponse, ec2: true

    # Returns resource CIDRs managed by IPAM in a given scope. If an IPAM is
    # associated with more than one resource discovery, the resource CIDRs
    # across all of the resource discoveries is returned. A resource
    # discovery is an IPAM component that enables IPAM to manage and monitor
    # resources that belong to the owning account.
    query_operation get_ipam_resource_cidrs, "GetIpamResourceCidrs", ::AWS::EC2::GetIpamResourceCidrsRequest, ::AWS::EC2::GetIpamResourceCidrsResponse, ec2: true

    # Retrieves the current Route Origin Authorizations (ROAs) published to
    # the RPKI for an IPAM internet registry association. We recommend using
    # pagination to ensure that the operation returns quickly and
    # successfully.
    query_operation get_ipam_route_origin_authorizations, "GetIpamRouteOriginAuthorizations", ::AWS::EC2::GetIpamRouteOriginAuthorizationsRequest, ::AWS::EC2::GetIpamRouteOriginAuthorizationsResponse, ec2: true

    # Retrieves route protection findings for an IPAM. Route protection
    # findings show the Resource Public Key Infrastructure (RPKI) validation
    # status of your Bring Your Own IP (BYOIP) routes. Findings identify
    # routes that have valid, invalid, or unknown validation states. We
    # recommend using pagination to ensure that the operation returns
    # quickly and successfully.
    query_operation get_ipam_route_protection_findings, "GetIpamRouteProtectionFindings", ::AWS::EC2::GetIpamRouteProtectionFindingsRequest, ::AWS::EC2::GetIpamRouteProtectionFindingsResponse, ec2: true

    # Retrieves the history of routing policy registration changes for an
    # IPAM internet registry association. We recommend using pagination to
    # ensure that the operation returns quickly and successfully.
    query_operation get_ipam_routing_policy_registration_deltas, "GetIpamRoutingPolicyRegistrationDeltas", ::AWS::EC2::GetIpamRoutingPolicyRegistrationDeltasRequest, ::AWS::EC2::GetIpamRoutingPolicyRegistrationDeltasResponse, ec2: true

    # Retrieves routing policy registrations for an IPAM internet registry
    # association. Each registration represents a Route Origin Authorization
    # (ROA) that has been created or is pending publication to the RPKI. We
    # recommend using pagination to ensure that the operation returns
    # quickly and successfully.
    query_operation get_ipam_routing_policy_registrations, "GetIpamRoutingPolicyRegistrations", ::AWS::EC2::GetIpamRoutingPolicyRegistrationsRequest, ::AWS::EC2::GetIpamRoutingPolicyRegistrationsResponse, ec2: true

    # Retrieves the configuration data of the specified instance. You can
    # use this data to create a launch template.
    #
    # This action calls on other describe actions to get instance
    # information. Depending on your instance configuration, you may need to
    # allow the following actions in your IAM policy:
    # `DescribeSpotInstanceRequests`,
    # `DescribeInstanceCreditSpecifications`, `DescribeVolumes`, and
    # `DescribeInstanceAttribute`. Or, you can allow `describe*` depending
    # on your instance requirements.
    query_operation get_launch_template_data, "GetLaunchTemplateData", ::AWS::EC2::GetLaunchTemplateDataRequest, ::AWS::EC2::GetLaunchTemplateDataResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Gets information about the resources that are associated with the
    # specified managed prefix list.
    query_operation get_managed_prefix_list_associations, "GetManagedPrefixListAssociations", ::AWS::EC2::GetManagedPrefixListAssociationsRequest, ::AWS::EC2::GetManagedPrefixListAssociationsResponse, ec2: true

    # Gets information about the entries for a specified managed prefix
    # list.
    query_operation get_managed_prefix_list_entries, "GetManagedPrefixListEntries", ::AWS::EC2::GetManagedPrefixListEntriesRequest, ::AWS::EC2::GetManagedPrefixListEntriesResponse, ec2: true

    # Retrieves the managed resource visibility configuration for the
    # account. The response indicates whether managed resources are hidden
    # or visible by default.
    query_operation get_managed_resource_visibility, "GetManagedResourceVisibility", ::AWS::EC2::GetManagedResourceVisibilityRequest, ::AWS::EC2::GetManagedResourceVisibilityResponse, ec2: true

    # Retrieves the versions of a flex cost allocation policy.
    query_operation get_networking_flex_cost_allocation_policy_versions, "GetNetworkingFlexCostAllocationPolicyVersions", ::AWS::EC2::GetNetworkingFlexCostAllocationPolicyVersionsRequest, ::AWS::EC2::GetNetworkingFlexCostAllocationPolicyVersionsResponse, ec2: true

    # Gets the findings for the specified Network Access Scope analysis.
    query_operation get_network_insights_access_scope_analysis_findings, "GetNetworkInsightsAccessScopeAnalysisFindings", ::AWS::EC2::GetNetworkInsightsAccessScopeAnalysisFindingsRequest, ::AWS::EC2::GetNetworkInsightsAccessScopeAnalysisFindingsResponse, ec2: true

    # Gets the content for the specified Network Access Scope.
    query_operation get_network_insights_access_scope_content, "GetNetworkInsightsAccessScopeContent", ::AWS::EC2::GetNetworkInsightsAccessScopeContentRequest, ::AWS::EC2::GetNetworkInsightsAccessScopeContentResponse, ec2: true

    # Retrieves the encrypted administrator password for a running Windows
    # instance.
    #
    # The Windows password is generated at boot by the `EC2Config` service
    # or `EC2Launch` scripts (Windows Server 2016 and later). This usually
    # only happens the first time an instance is launched. For more
    # information, see
    # [EC2Config](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/UsingConfig_WinAMI.html)
    # and
    # [EC2Launch](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2launch.html)
    # in the *Amazon EC2 User Guide*.
    #
    # For the `EC2Config` service, the password is not generated for
    # rebundled AMIs unless `Ec2SetPassword` is enabled before bundling.
    #
    # The password is encrypted using the key pair that you specified when
    # you launched the instance. You must provide the corresponding key pair
    # file.
    #
    # When you launch an instance, password generation and encryption may
    # take a few minutes. If you try to retrieve the password before it's
    # available, the output returns an empty string. We recommend that you
    # wait up to 15 minutes after launching an instance before trying to
    # retrieve the generated password.
    query_operation get_password_data, "GetPasswordData", ::AWS::EC2::GetPasswordDataRequest, ::AWS::EC2::GetPasswordDataResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Returns a quote and exchange information for exchanging one or more
    # specified Convertible Reserved Instances for a new Convertible
    # Reserved Instance. If the exchange cannot be performed, the reason is
    # returned in the response. Use AcceptReservedInstancesExchangeQuote to
    # perform the exchange.
    query_operation get_reserved_instances_exchange_quote, "GetReservedInstancesExchangeQuote", ::AWS::EC2::GetReservedInstancesExchangeQuoteRequest, ::AWS::EC2::GetReservedInstancesExchangeQuoteResponse, ec2: true

    # Gets information about the associations for the specified route
    # server.
    #
    # A route server association is the connection established between a
    # route server and a VPC.
    #
    # For more information see [Dynamic routing in your VPC with VPC Route
    # Server](https://docs.aws.amazon.com/vpc/latest/userguide/dynamic-routing-route-server.html)
    # in the *Amazon VPC User Guide*.
    query_operation get_route_server_associations, "GetRouteServerAssociations", ::AWS::EC2::GetRouteServerAssociationsRequest, ::AWS::EC2::GetRouteServerAssociationsResponse, ec2: true

    # Gets information about the route propagations for the specified route
    # server.
    #
    # When enabled, route server propagation installs the routes in the FIB
    # on the route table you've specified. Route server supports IPv4 and
    # IPv6 route propagation.
    #
    # Amazon VPC Route Server simplifies routing for traffic between
    # workloads that are deployed within a VPC and its internet gateways.
    # With this feature, VPC Route Server dynamically updates VPC and
    # internet gateway route tables with your preferred IPv4 or IPv6 routes
    # to achieve routing fault tolerance for those workloads. This enables
    # you to automatically reroute traffic within a VPC, which increases the
    # manageability of VPC routing and interoperability with third-party
    # workloads.
    #
    # Route server supports the follow route table types:
    #
    # - VPC route tables not associated with subnets
    # - Subnet route tables
    # - Internet gateway route tables
    #
    # Route server does not support route tables associated with virtual
    # private gateways. To propagate routes into a transit gateway route
    # table, use [Transit Gateway
    # Connect](https://docs.aws.amazon.com/vpc/latest/tgw/tgw-connect.html).
    query_operation get_route_server_propagations, "GetRouteServerPropagations", ::AWS::EC2::GetRouteServerPropagationsRequest, ::AWS::EC2::GetRouteServerPropagationsResponse, ec2: true

    # Gets the routing database for the specified route server. The [Routing
    # Information Base (RIB)](https://en.wikipedia.org/wiki/Routing_table)
    # serves as a database that stores all the routing information and
    # network topology data collected by a router or routing system, such as
    # routes learned from BGP peers. The RIB is constantly updated as new
    # routing information is received or existing routes change. This
    # ensures that the route server always has the most current view of the
    # network topology and can make optimal routing decisions.
    #
    # Amazon VPC Route Server simplifies routing for traffic between
    # workloads that are deployed within a VPC and its internet gateways.
    # With this feature, VPC Route Server dynamically updates VPC and
    # internet gateway route tables with your preferred IPv4 or IPv6 routes
    # to achieve routing fault tolerance for those workloads. This enables
    # you to automatically reroute traffic within a VPC, which increases the
    # manageability of VPC routing and interoperability with third-party
    # workloads.
    #
    # Route server supports the follow route table types:
    #
    # - VPC route tables not associated with subnets
    # - Subnet route tables
    # - Internet gateway route tables
    #
    # Route server does not support route tables associated with virtual
    # private gateways. To propagate routes into a transit gateway route
    # table, use [Transit Gateway
    # Connect](https://docs.aws.amazon.com/vpc/latest/tgw/tgw-connect.html).
    query_operation get_route_server_routing_database, "GetRouteServerRoutingDatabase", ::AWS::EC2::GetRouteServerRoutingDatabaseRequest, ::AWS::EC2::GetRouteServerRoutingDatabaseResponse, ec2: true

    # Gets security groups that can be associated by the Amazon Web Services
    # account making the request with network interfaces in the specified
    # VPC.
    query_operation get_security_groups_for_vpc, "GetSecurityGroupsForVpc", ::AWS::EC2::GetSecurityGroupsForVpcRequest, ::AWS::EC2::GetSecurityGroupsForVpcResponse, ec2: true

    # Retrieves the access status of your account to the EC2 serial console
    # of all instances. By 			default, access to the EC2 serial console is
    # disabled for your account. For more 			information, see [Manage
    # account access to the EC2 serial
    # console](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configure-access-to-serial-console.html#serial-console-account-access)
    # in the *Amazon EC2 				User Guide*.
    query_operation get_serial_console_access_status, "GetSerialConsoleAccessStatus", ::AWS::EC2::GetSerialConsoleAccessStatusRequest, ::AWS::EC2::GetSerialConsoleAccessStatusResponse, ec2: true

    # Gets the current state of *block public access for snapshots* setting
    # for the account and Region.
    #
    # For more information, see [Block public access for
    # snapshots](https://docs.aws.amazon.com/ebs/latest/userguide/block-public-access-snapshots.html)
    # in the *Amazon EBS User Guide*.
    query_operation get_snapshot_block_public_access_state, "GetSnapshotBlockPublicAccessState", ::AWS::EC2::GetSnapshotBlockPublicAccessStateRequest, ::AWS::EC2::GetSnapshotBlockPublicAccessStateResponse, ec2: true

    # Calculates the Spot placement score for a Region or Availability Zone
    # based on the specified target capacity and compute requirements.
    #
    # You can specify your compute requirements either by using
    # `InstanceRequirementsWithMetadata` and letting Amazon EC2 choose the
    # optimal instance types to fulfill your Spot request, or you can
    # specify the instance types by using `InstanceTypes`.
    #
    # For more information, see [Spot placement
    # score](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/spot-placement-score.html)
    # in the *Amazon EC2 User Guide*.
    query_operation get_spot_placement_scores, "GetSpotPlacementScores", ::AWS::EC2::GetSpotPlacementScoresRequest, ::AWS::EC2::GetSpotPlacementScoresResponse, ec2: true

    # Gets information about the subnet CIDR reservations.
    query_operation get_subnet_cidr_reservations, "GetSubnetCidrReservations", ::AWS::EC2::GetSubnetCidrReservationsRequest, ::AWS::EC2::GetSubnetCidrReservationsResponse, ec2: true

    # Describes the NAT configuration for the specified transit gateway
    # attachment. Only the owner of the transit gateway can describe the NAT
    # configuration.
    query_operation get_transit_gateway_attachment_nat_configuration, "GetTransitGatewayAttachmentNatConfiguration", ::AWS::EC2::GetTransitGatewayAttachmentNatConfigurationRequest, ::AWS::EC2::GetTransitGatewayAttachmentNatConfigurationResponse, ec2: true

    # Lists the route tables to which the specified resource attachment
    # propagates routes.
    query_operation get_transit_gateway_attachment_propagations, "GetTransitGatewayAttachmentPropagations", ::AWS::EC2::GetTransitGatewayAttachmentPropagationsRequest, ::AWS::EC2::GetTransitGatewayAttachmentPropagationsResponse, ec2: true

    # Retrieves the entries for a transit gateway metering policy.
    query_operation get_transit_gateway_metering_policy_entries, "GetTransitGatewayMeteringPolicyEntries", ::AWS::EC2::GetTransitGatewayMeteringPolicyEntriesRequest, ::AWS::EC2::GetTransitGatewayMeteringPolicyEntriesResponse, ec2: true

    # Gets information about the associations for the transit gateway
    # multicast domain.
    query_operation get_transit_gateway_multicast_domain_associations, "GetTransitGatewayMulticastDomainAssociations", ::AWS::EC2::GetTransitGatewayMulticastDomainAssociationsRequest, ::AWS::EC2::GetTransitGatewayMulticastDomainAssociationsResponse, ec2: true

    # Gets a list of the transit gateway policy table associations.
    query_operation get_transit_gateway_policy_table_associations, "GetTransitGatewayPolicyTableAssociations", ::AWS::EC2::GetTransitGatewayPolicyTableAssociationsRequest, ::AWS::EC2::GetTransitGatewayPolicyTableAssociationsResponse, ec2: true

    # Returns a list of transit gateway policy table entries.
    query_operation get_transit_gateway_policy_table_entries, "GetTransitGatewayPolicyTableEntries", ::AWS::EC2::GetTransitGatewayPolicyTableEntriesRequest, ::AWS::EC2::GetTransitGatewayPolicyTableEntriesResponse, ec2: true

    # Gets information about the prefix list references in a specified
    # transit gateway route table.
    query_operation get_transit_gateway_prefix_list_references, "GetTransitGatewayPrefixListReferences", ::AWS::EC2::GetTransitGatewayPrefixListReferencesRequest, ::AWS::EC2::GetTransitGatewayPrefixListReferencesResponse, ec2: true

    # Gets information about the associations for the specified transit
    # gateway route table.
    query_operation get_transit_gateway_route_table_associations, "GetTransitGatewayRouteTableAssociations", ::AWS::EC2::GetTransitGatewayRouteTableAssociationsRequest, ::AWS::EC2::GetTransitGatewayRouteTableAssociationsResponse, ec2: true

    # Gets information about the route table propagations for the specified
    # transit gateway route table.
    query_operation get_transit_gateway_route_table_propagations, "GetTransitGatewayRouteTablePropagations", ::AWS::EC2::GetTransitGatewayRouteTablePropagationsRequest, ::AWS::EC2::GetTransitGatewayRouteTablePropagationsResponse, ec2: true

    # Get the Verified Access policy associated with the endpoint.
    query_operation get_verified_access_endpoint_policy, "GetVerifiedAccessEndpointPolicy", ::AWS::EC2::GetVerifiedAccessEndpointPolicyRequest, ::AWS::EC2::GetVerifiedAccessEndpointPolicyResponse, ec2: true

    # Gets the targets for the specified network CIDR endpoint for Verified
    # Access.
    query_operation get_verified_access_endpoint_targets, "GetVerifiedAccessEndpointTargets", ::AWS::EC2::GetVerifiedAccessEndpointTargetsRequest, ::AWS::EC2::GetVerifiedAccessEndpointTargetsResponse, ec2: true

    # Shows the contents of the Verified Access policy associated with the
    # group.
    query_operation get_verified_access_group_policy, "GetVerifiedAccessGroupPolicy", ::AWS::EC2::GetVerifiedAccessGroupPolicyRequest, ::AWS::EC2::GetVerifiedAccessGroupPolicyResponse, ec2: true

    # Gets information about resources in a VPC that are blocking encryption
    # enforcement.
    #
    # For more information, see [Enforce VPC encryption in
    # transit](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-encryption-controls.html)
    # in the *Amazon VPC User Guide*.
    query_operation get_vpc_resources_blocking_encryption_enforcement, "GetVpcResourcesBlockingEncryptionEnforcement", ::AWS::EC2::GetVpcResourcesBlockingEncryptionEnforcementRequest, ::AWS::EC2::GetVpcResourcesBlockingEncryptionEnforcementResponse, ec2: true

    # Download an Amazon Web Services-provided sample configuration file to
    # be used with the customer gateway device specified for your
    # Site-to-Site VPN connection.
    query_operation get_vpn_connection_device_sample_configuration, "GetVpnConnectionDeviceSampleConfiguration", ::AWS::EC2::GetVpnConnectionDeviceSampleConfigurationRequest, ::AWS::EC2::GetVpnConnectionDeviceSampleConfigurationResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Obtain a list of customer gateway devices for which sample
    # configuration files can be provided. The request has no additional
    # parameters. You can also see the list of device types with sample
    # configuration files available under [Your customer gateway
    # device](https://docs.aws.amazon.com/vpn/latest/s2svpn/your-cgw.html)
    # in the *Amazon Web Services Site-to-Site VPN User Guide*.
    query_operation get_vpn_connection_device_types, "GetVpnConnectionDeviceTypes", ::AWS::EC2::GetVpnConnectionDeviceTypesRequest, ::AWS::EC2::GetVpnConnectionDeviceTypesResponse, ec2: true

    # Get details of available tunnel endpoint maintenance.
    query_operation get_vpn_tunnel_replacement_status, "GetVpnTunnelReplacementStatus", ::AWS::EC2::GetVpnTunnelReplacementStatusRequest, ::AWS::EC2::GetVpnTunnelReplacementStatusResponse, ec2: true

    # Uploads a client certificate revocation list to the specified Client
    # VPN endpoint. Uploading a client certificate revocation list
    # overwrites the existing client certificate revocation list.
    #
    # Uploading a client certificate revocation list resets existing client
    # connections.
    query_operation import_client_vpn_client_certificate_revocation_list, "ImportClientVpnClientCertificateRevocationList", ::AWS::EC2::ImportClientVpnClientCertificateRevocationListRequest, ::AWS::EC2::ImportClientVpnClientCertificateRevocationListResponse, ec2: true

    # **Note:**
    #
    # To import your virtual machines (VMs) with a console-based experience,
    # you can use the *Import virtual machine images to Amazon Web Services*
    # template in the [Migration Hub Orchestrator
    # console](https://console.aws.amazon.com/migrationhub/orchestrator).
    # For more information, see the [Migration Hub Orchestrator User
    # Guide](https://docs.aws.amazon.com/migrationhub-orchestrator/latest/userguide/import-vm-images.html).
    #
    # Import single or multi-volume disk images or EBS snapshots into an
    # Amazon Machine Image (AMI).
    #
    # **Important:**
    #
    # Amazon Web Services VM Import/Export strongly recommends specifying a
    # value for either the `--license-type` or `--usage-operation` parameter
    # when you create a new VM Import task. This ensures your operating
    # system is licensed appropriately and your billing is optimized.
    #
    # For more information, see [Importing a VM as an image using VM
    # Import/Export](https://docs.aws.amazon.com/vm-import/latest/userguide/vmimport-image-import.html)
    # in the *VM Import/Export User Guide*.
    query_operation import_image, "ImportImage", ::AWS::EC2::ImportImageRequest, ::AWS::EC2::ImportImageResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # **Note:**
    #
    # We recommend that you use the
    # [`ImportImage`](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_ImportImage.html)
    # API instead. For more information, see [Importing a VM as an image
    # using VM
    # Import/Export](https://docs.aws.amazon.com/vm-import/latest/userguide/vmimport-image-import.html)
    # in the *VM Import/Export User Guide*.
    #
    # Creates an import instance task using metadata from the specified disk
    # image.
    #
    # This API action supports only single-volume VMs. To import
    # multi-volume VMs, use ImportImage instead.
    #
    # For information about the import manifest referenced by this API
    # action, see [VM Import
    # Manifest](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/manifest.html).
    #
    # This API action is not supported by the Command Line Interface (CLI).
    query_operation import_instance, "ImportInstance", ::AWS::EC2::ImportInstanceRequest, ::AWS::EC2::ImportInstanceResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Imports the public key from an RSA or ED25519 key pair that you
    # created using a third-party tool. You give Amazon Web Services only
    # the public key. The private key is never transferred between you and
    # Amazon Web Services.
    #
    # For more information about the requirements for importing a key pair,
    # see [Create a key pair and import the public key to Amazon
    # EC2](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/create-key-pairs.html#how-to-generate-your-own-key-and-import-it-to-aws)
    # in the *Amazon EC2 User Guide*.
    query_operation import_key_pair, "ImportKeyPair", ::AWS::EC2::ImportKeyPairRequest, ::AWS::EC2::ImportKeyPairResponse, ec2: true

    # Imports a disk into an EBS snapshot.
    #
    # For more information, see [Importing a disk as a snapshot using VM
    # Import/Export](https://docs.aws.amazon.com/vm-import/latest/userguide/vmimport-import-snapshot.html)
    # in the *VM Import/Export User Guide*.
    query_operation import_snapshot, "ImportSnapshot", ::AWS::EC2::ImportSnapshotRequest, ::AWS::EC2::ImportSnapshotResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # **Note:**
    #
    # This API action supports only single-volume VMs. To import
    # multi-volume VMs, use ImportImage instead. To import a disk to a
    # snapshot, use ImportSnapshot instead.
    #
    # Creates an import volume task using metadata from the specified disk
    # image.
    #
    # For information about the import manifest referenced by this API
    # action, see [VM Import
    # Manifest](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/manifest.html).
    #
    # This API action is not supported by the Command Line Interface (CLI).
    query_operation import_volume, "ImportVolume", ::AWS::EC2::ImportVolumeRequest, ::AWS::EC2::ImportVolumeResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Lists one or more AMIs that are currently in the Recycle Bin. For more
    # information, see [Recycle
    # Bin](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/recycle-bin.html)
    # in the *Amazon EC2 User Guide*.
    query_operation list_images_in_recycle_bin, "ListImagesInRecycleBin", ::AWS::EC2::ListImagesInRecycleBinRequest, ::AWS::EC2::ListImagesInRecycleBinResponse, ec2: true

    # Lists one or more snapshots that are currently in the Recycle Bin.
    query_operation list_snapshots_in_recycle_bin, "ListSnapshotsInRecycleBin", ::AWS::EC2::ListSnapshotsInRecycleBinRequest, ::AWS::EC2::ListSnapshotsInRecycleBinResponse, ec2: true

    # Lists one or more volumes that are currently in the Recycle Bin.
    query_operation list_volumes_in_recycle_bin, "ListVolumesInRecycleBin", ::AWS::EC2::ListVolumesInRecycleBinRequest, ::AWS::EC2::ListVolumesInRecycleBinResponse, ec2: true

    # Locks an Amazon EBS snapshot in either *governance* or *compliance*
    # mode to protect it against accidental or malicious deletions for a
    # specific duration. A locked snapshot can't be deleted.
    #
    # You can also use this action to modify the lock settings for a
    # snapshot that is already locked. The allowed modifications depend on
    # the lock mode and lock state:
    #
    # - If the snapshot is locked in governance mode, you can modify the
    #   lock mode and the lock duration or lock expiration date.
    # - If the snapshot is locked in compliance mode and it is in the
    #   cooling-off period, you can modify the lock mode and the lock
    #   duration or lock expiration date.
    # - If the snapshot is locked in compliance mode and the cooling-off
    #   period has lapsed, you can only increase the lock duration or extend
    #   the lock expiration date.
    query_operation lock_snapshot, "LockSnapshot", ::AWS::EC2::LockSnapshotRequest, ::AWS::EC2::LockSnapshotResponse, ec2: true

    # Modifies the account-level VPC Encryption Control configuration. This
    # sets the encryption control mode and resource exclusions that apply to
    # the VPCs in your account. VPC Encryption Control enables you to
    # enforce encryption for all data in transit within and between VPCs to
    # meet compliance requirements.
    #
    # For more information, see [Enforce VPC encryption in
    # transit](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-encryption-controls.html)
    # in the *Amazon VPC User Guide*.
    query_operation modify_account_vpc_encryption_control, "ModifyAccountVpcEncryptionControl", ::AWS::EC2::ModifyAccountVpcEncryptionControlRequest, ::AWS::EC2::ModifyAccountVpcEncryptionControlResponse, ec2: true

    # Modifies an attribute of the specified Elastic IP address. For
    # requirements, see [Using reverse DNS for email
    # applications](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/elastic-ip-addresses-eip.html#Using_Elastic_Addressing_Reverse_DNS).
    query_operation modify_address_attribute, "ModifyAddressAttribute", ::AWS::EC2::ModifyAddressAttributeRequest, ::AWS::EC2::ModifyAddressAttributeResponse, ec2: true

    # Modifies an existing application status check. You can update the
    # protocol, port, path, thresholds, and other configuration settings.
    # The following rules apply:
    #
    # - The application status check must exist and belong to your account.
    # - Changes take effect on the next health check interval.
    query_operation modify_application_status_check, "ModifyApplicationStatusCheck", ::AWS::EC2::ModifyApplicationStatusCheckRequest, ::AWS::EC2::ModifyApplicationStatusCheckResponse, ec2: true,
      idempotency_token: true

    # Changes the opt-in status of the specified zone group for your
    # account.
    query_operation modify_availability_zone_group, "ModifyAvailabilityZoneGroup", ::AWS::EC2::ModifyAvailabilityZoneGroupRequest, ::AWS::EC2::ModifyAvailabilityZoneGroupResponse, ec2: true

    # Modifies a Capacity Reservation's capacity, instance eligibility, and
    # the conditions 			under which it is to be released. You can't modify a
    # Capacity Reservation's instance 			type, EBS optimization, platform,
    # instance store settings, Availability Zone, or 			tenancy. If you need
    # to modify any of these attributes, we recommend that you cancel the
    # 			Capacity Reservation, and then create a new one with the required
    # attributes. For more 			information, see [Modify an active
    # 				Capacity
    # Reservation](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/capacity-reservations-modify.html).
    #
    # The allowed modifications depend on the state of the Capacity
    # Reservation:
    #
    # - `assessing` or `scheduled` state - You can modify the tags only.
    # - `pending` state - You can't modify the Capacity Reservation in any
    #   way.
    # - `active` state but still within the commitment duration - You can't
    #   decrease the instance count or set an end date that is within the
    #   commitment duration. All other modifications are allowed.
    # - `active` state with no commitment duration or elapsed commitment
    #   duration - All modifications are allowed.
    # - `expired`, `cancelled`, `unsupported`, or `failed` state - You can't
    #   modify the Capacity Reservation in any way.
    #
    # For a future-dated Capacity Reservation that has not yet been
    # delivered, pushing out the 			start date requires a quote generated by
    # 			`CreateCapacityReservationDateChangeQuote`. For more information,
    # see [Modify an active 				Capacity
    # Reservation](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/capacity-reservations-modify.html)
    # in the *Amazon EC2 User Guide*.
    query_operation modify_capacity_reservation, "ModifyCapacityReservation", ::AWS::EC2::ModifyCapacityReservationRequest, ::AWS::EC2::ModifyCapacityReservationResponse, ec2: true

    # Modifies a Capacity Reservation Fleet.
    #
    # When you modify the total target capacity of a Capacity Reservation
    # Fleet, the Fleet 			automatically creates new Capacity Reservations,
    # or modifies or cancels existing 			Capacity Reservations in the Fleet
    # to meet the new total target capacity. When you 			modify the end date
    # for the Fleet, the end dates for all of the individual Capacity
    # 			Reservations in the Fleet are updated accordingly.
    query_operation modify_capacity_reservation_fleet, "ModifyCapacityReservationFleet", ::AWS::EC2::ModifyCapacityReservationFleetRequest, ::AWS::EC2::ModifyCapacityReservationFleetResponse, ec2: true

    # Modifies the specified Client VPN endpoint. Modifying the DNS server
    # resets existing client connections.
    query_operation modify_client_vpn_endpoint, "ModifyClientVpnEndpoint", ::AWS::EC2::ModifyClientVpnEndpointRequest, ::AWS::EC2::ModifyClientVpnEndpointResponse, ec2: true

    # Creates or updates the authorization policy for a Client VPN endpoint.
    # A Client VPN endpoint can have one authorization policy. If a policy
    # already exists for the endpoint, the values that you specify replace
    # the corresponding values in the existing policy, and values that you
    # do not specify remain unchanged.
    query_operation modify_client_vpn_endpoint_authorization_policy, "ModifyClientVpnEndpointAuthorizationPolicy", ::AWS::EC2::ModifyClientVpnEndpointAuthorizationPolicyRequest, ::AWS::EC2::ModifyClientVpnEndpointAuthorizationPolicyResponse, ec2: true,
      idempotency_token: true

    # Modifies the default credit option for CPU usage of burstable
    # performance instances. The default credit option is set at the account
    # level per Amazon Web Services Region, and is specified per instance
    # family. All new burstable performance instances in the account launch
    # using the default credit option.
    #
    # `ModifyDefaultCreditSpecification` is an asynchronous operation, which
    # works at an Amazon Web Services Region level and modifies the credit
    # option for each Availability Zone. All zones in a Region are updated
    # within five minutes. But if instances are launched during this
    # operation, they might not get the new credit option until the zone is
    # updated. To verify whether the update has occurred, you can call
    # `GetDefaultCreditSpecification` and check `DefaultCreditSpecification`
    # for updates.
    #
    # For more information, see [Burstable performance
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/burstable-performance-instances.html)
    # in the *Amazon EC2 User Guide*.
    query_operation modify_default_credit_specification, "ModifyDefaultCreditSpecification", ::AWS::EC2::ModifyDefaultCreditSpecificationRequest, ::AWS::EC2::ModifyDefaultCreditSpecificationResponse, ec2: true

    # Changes the default KMS key for EBS encryption by default for your
    # account in this Region.
    #
    # Amazon Web Services creates a unique Amazon Web Services managed KMS
    # key in each Region for use with encryption by default. If you change
    # the default KMS key to a symmetric customer managed KMS key, it is
    # used instead of the Amazon Web Services managed KMS key. Amazon EBS
    # does not support asymmetric KMS keys.
    #
    # If you delete or disable the customer managed KMS key that you
    # specified for use with encryption by default, your instances will fail
    # to launch.
    #
    # For more information, see [Amazon EBS
    # encryption](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-encryption.html)
    # in the *Amazon EBS User Guide*.
    query_operation modify_ebs_default_kms_key_id, "ModifyEbsDefaultKmsKeyId", ::AWS::EC2::ModifyEbsDefaultKmsKeyIdRequest, ::AWS::EC2::ModifyEbsDefaultKmsKeyIdResponse, ec2: true

    # Modifies the specified EC2 Fleet.
    #
    # You can only modify an EC2 Fleet request of type `maintain`.
    #
    # While the EC2 Fleet is being modified, it is in the `modifying` state.
    #
    # To scale up your EC2 Fleet, increase its target capacity. The EC2
    # Fleet launches the additional Spot Instances according to the
    # allocation strategy for the EC2 Fleet request. If the allocation
    # strategy is `lowest-price`, the EC2 Fleet launches instances using the
    # Spot Instance pool with the lowest price. If the allocation strategy
    # is `diversified`, the EC2 Fleet distributes the instances across the
    # Spot Instance pools. If the allocation strategy is
    # `capacity-optimized`, EC2 Fleet launches instances from Spot Instance
    # pools with optimal capacity for the number of instances that are
    # launching.
    #
    # To scale down your EC2 Fleet, decrease its target capacity. First, the
    # EC2 Fleet cancels any open requests that exceed the new target
    # capacity. You can request that the EC2 Fleet terminate Spot Instances
    # until the size of the fleet no longer exceeds the new target capacity.
    # If the allocation strategy is `lowest-price`, the EC2 Fleet terminates
    # the instances with the highest price per unit. If the allocation
    # strategy is `capacity-optimized`, the EC2 Fleet terminates the
    # instances in the Spot Instance pools that have the least available
    # Spot Instance capacity. If the allocation strategy is `diversified`,
    # the EC2 Fleet terminates instances across the Spot Instance pools.
    # Alternatively, you can request that the EC2 Fleet keep the fleet at
    # its current size, but not replace any Spot Instances that are
    # interrupted or that you terminate manually.
    #
    # If you are finished with your EC2 Fleet for now, but will use it again
    # later, you can set the target capacity to 0.
    query_operation modify_fleet, "ModifyFleet", ::AWS::EC2::ModifyFleetRequest, ::AWS::EC2::ModifyFleetResponse, ec2: true

    # Modifies the specified attribute of the specified Amazon FPGA Image
    # (AFI).
    query_operation modify_fpga_image_attribute, "ModifyFpgaImageAttribute", ::AWS::EC2::ModifyFpgaImageAttributeRequest, ::AWS::EC2::ModifyFpgaImageAttributeResponse, ec2: true

    # Modify the auto-placement setting of a Dedicated Host. When
    # auto-placement is enabled, any instances that you launch with a
    # tenancy of `host` but without a specific host ID are placed onto any
    # available Dedicated Host in your account that has auto-placement
    # enabled. When auto-placement is disabled, you need to provide a host
    # ID to have the instance launch onto a specific host. If no host ID is
    # provided, the instance is launched onto a suitable host with
    # auto-placement enabled.
    #
    # You can also use this API action to modify a Dedicated Host to support
    # either multiple instance types in an instance family, or to support a
    # specific instance type only.
    query_operation modify_hosts, "ModifyHosts", ::AWS::EC2::ModifyHostsRequest, ::AWS::EC2::ModifyHostsResponse, ec2: true

    # Modifies the ID format of a resource for a specified IAM user, IAM
    # role, or the root user for an account; or all IAM users, IAM roles,
    # and the root user for an account. You can specify that resources
    # should receive longer IDs (17-character IDs) when they are created.
    #
    # This request can only be used to modify longer ID settings for
    # resource types that are within the opt-in period. Resources currently
    # in their opt-in period include: `bundle` | `conversion-task` |
    # `customer-gateway` | `dhcp-options` | `elastic-ip-allocation` |
    # `elastic-ip-association` | `export-task` | `flow-log` | `image` |
    # `import-task` | `internet-gateway` | `network-acl` |
    # `network-acl-association` | `network-interface` |
    # `network-interface-attachment` | `prefix-list` | `route-table` |
    # `route-table-association` | `security-group` | `subnet` |
    # `subnet-cidr-block-association` | `vpc` | `vpc-cidr-block-association`
    # | `vpc-endpoint` | `vpc-peering-connection` | `vpn-connection` |
    # `vpn-gateway`.
    #
    # For more information, see [Resource
    # IDs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/resource-ids.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    #
    # This setting applies to the principal specified in the request; it
    # does not apply to the principal that makes the request.
    #
    # Resources created with longer IDs are visible to all IAM roles and
    # users, regardless of these settings and provided that they have
    # permission to use the relevant `Describe` command for the resource
    # type.
    query_operation modify_identity_id_format, "ModifyIdentityIdFormat", ::AWS::EC2::ModifyIdentityIdFormatRequest, nil, return_type: Nil, ec2: true

    # Modifies the ID format for the specified resource on a per-Region
    # basis. You can specify that resources should receive longer IDs
    # (17-character IDs) when they are created.
    #
    # This request can only be used to modify longer ID settings for
    # resource types that are within the opt-in period. Resources currently
    # in their opt-in period include: `bundle` | `conversion-task` |
    # `customer-gateway` | `dhcp-options` | `elastic-ip-allocation` |
    # `elastic-ip-association` | `export-task` | `flow-log` | `image` |
    # `import-task` | `internet-gateway` | `network-acl` |
    # `network-acl-association` | `network-interface` |
    # `network-interface-attachment` | `prefix-list` | `route-table` |
    # `route-table-association` | `security-group` | `subnet` |
    # `subnet-cidr-block-association` | `vpc` | `vpc-cidr-block-association`
    # | `vpc-endpoint` | `vpc-peering-connection` | `vpn-connection` |
    # `vpn-gateway`.
    #
    # This setting applies to the IAM user who makes the request; it does
    # not apply to the entire Amazon Web Services account. By default, an
    # IAM user defaults to the same settings as the root user. If you're
    # using this action as the root user, then these settings apply to the
    # entire account, unless an IAM user explicitly overrides these settings
    # for themselves. For more information, see [Resource
    # IDs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/resource-ids.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    #
    # Resources created with longer IDs are visible to all IAM roles and
    # users, regardless of these settings and provided that they have
    # permission to use the relevant `Describe` command for the resource
    # type.
    query_operation modify_id_format, "ModifyIdFormat", ::AWS::EC2::ModifyIdFormatRequest, nil, return_type: Nil, ec2: true

    # Modifies the specified attribute of the specified AMI. You can specify
    # only one attribute at a time.
    #
    # To specify the attribute, you can use the `Attribute` parameter, or
    # one of the following parameters: `Description`, `ImdsSupport`, or
    # `LaunchPermission`.
    #
    # Images with an Amazon Web Services Marketplace product code cannot be
    # made public.
    #
    # To enable the SriovNetSupport enhanced networking attribute of an
    # image, enable SriovNetSupport on an instance and create an AMI from
    # the instance.
    query_operation modify_image_attribute, "ModifyImageAttribute", ::AWS::EC2::ModifyImageAttributeRequest, nil, return_type: Nil, ec2: true

    # Modifies the specified attribute of the specified instance. You can
    # specify only one attribute at a time.
    #
    # **Note:**Using this action to change the security groups associated
    # with an elastic network interface (ENI) attached to an instance can
    # result in an error if the instance has more than one ENI. To change
    # the security groups associated with an ENI attached to an instance
    # that has multiple ENIs, we recommend that you use the
    # ModifyNetworkInterfaceAttribute action.
    #
    # To modify some attributes, the instance must be stopped. For more
    # information, see [Modify a stopped
    # instance](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_ChangingAttributesWhileInstanceStopped.html)
    # in the *Amazon EC2 User Guide*.
    query_operation modify_instance_attribute, "ModifyInstanceAttribute", ::AWS::EC2::ModifyInstanceAttributeRequest, nil, return_type: Nil, ec2: true

    # Modifies the Capacity Reservation settings for a stopped instance. Use
    # this action to 			configure an instance to target a specific Capacity
    # Reservation, run in any 				`open` Capacity Reservation with matching
    # attributes, run in On-Demand 			Instance capacity, or only run in a
    # Capacity Reservation.
    query_operation modify_instance_capacity_reservation_attributes, "ModifyInstanceCapacityReservationAttributes", ::AWS::EC2::ModifyInstanceCapacityReservationAttributesRequest, ::AWS::EC2::ModifyInstanceCapacityReservationAttributesResponse, ec2: true

    # Modifies the specified EC2 Instance Connect Endpoint.
    #
    # For more information, see [Modify an EC2 Instance Connect
    # Endpoint](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/modify-ec2-instance-connect-endpoint.html)
    # in the *Amazon EC2 User Guide*.
    query_operation modify_instance_connect_endpoint, "ModifyInstanceConnectEndpoint", ::AWS::EC2::ModifyInstanceConnectEndpointRequest, ::AWS::EC2::ModifyInstanceConnectEndpointResponse, ec2: true

    # By default, all vCPUs for the instance type are active when you launch
    # an instance. When you 			configure the number of active vCPUs for the
    # instance, it can help you save on licensing costs and 			optimize
    # performance. The base cost of the instance remains unchanged.
    #
    # The number of active vCPUs equals the number of threads per CPU core
    # multiplied by the number 			of cores. The instance must be in a
    # `Stopped` state before you make changes.
    #
    # **Note:**
    #
    # Some instance type options do not support this capability. For more
    # information, see 				[Supported CPU
    # 					options](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/cpu-options-supported-instances-values.html)
    # in the *Amazon EC2 User Guide*.
    query_operation modify_instance_cpu_options, "ModifyInstanceCpuOptions", ::AWS::EC2::ModifyInstanceCpuOptionsRequest, ::AWS::EC2::ModifyInstanceCpuOptionsResponse, ec2: true

    # Modifies the credit option for CPU usage on a running or stopped
    # burstable performance instance. The credit options are `standard` and
    # `unlimited`.
    #
    # For more information, see [Burstable performance
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/burstable-performance-instances.html)
    # in the *Amazon EC2 User Guide*.
    query_operation modify_instance_credit_specification, "ModifyInstanceCreditSpecification", ::AWS::EC2::ModifyInstanceCreditSpecificationRequest, ::AWS::EC2::ModifyInstanceCreditSpecificationResponse, ec2: true

    # Modifies the start time for a scheduled Amazon EC2 instance event.
    query_operation modify_instance_event_start_time, "ModifyInstanceEventStartTime", ::AWS::EC2::ModifyInstanceEventStartTimeRequest, ::AWS::EC2::ModifyInstanceEventStartTimeResponse, ec2: true

    # Modifies the specified event window.
    #
    # You can define either a set of time ranges or a cron expression when
    # modifying the event window, but not both.
    #
    # To modify the targets associated with the event window, use the
    # AssociateInstanceEventWindow and DisassociateInstanceEventWindow API.
    #
    # If Amazon Web Services has already scheduled an event, modifying an
    # event window won't change the time of the scheduled event.
    #
    # For more information, see [Define event windows for scheduled
    # events](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/event-windows.html)
    # in the *Amazon EC2 User Guide*.
    query_operation modify_instance_event_window, "ModifyInstanceEventWindow", ::AWS::EC2::ModifyInstanceEventWindowRequest, ::AWS::EC2::ModifyInstanceEventWindowResponse, ec2: true

    # Modifies the recovery behavior of your instance to disable simplified
    # automatic recovery or set the recovery behavior to default. The
    # default configuration will not enable simplified automatic recovery
    # for an unsupported instance type. For more information, see
    # [Simplified automatic
    # recovery](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-recover.html#instance-configuration-recovery).
    #
    # Modifies the reboot migration behavior during a user-initiated reboot
    # of an instance that has a pending `system-reboot` event. For more
    # information, see [Enable or disable reboot
    # migration](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/schedevents_actions_reboot.html#reboot-migration).
    query_operation modify_instance_maintenance_options, "ModifyInstanceMaintenanceOptions", ::AWS::EC2::ModifyInstanceMaintenanceOptionsRequest, ::AWS::EC2::ModifyInstanceMaintenanceOptionsResponse, ec2: true

    # Modifies the default instance metadata service (IMDS) settings at the
    # account level in the specified Amazon Web Services  Region.
    #
    # **Note:**
    #
    # To remove a parameter's account-level default setting, specify
    # `no-preference`. If an account-level setting is cleared with
    # `no-preference`, then the instance launch considers the other instance
    # metadata settings. For more information, see [Order of precedence for
    # instance metadata
    # options](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configuring-instance-metadata-options.html#instance-metadata-options-order-of-precedence)
    # in the *Amazon EC2 User Guide*.
    query_operation modify_instance_metadata_defaults, "ModifyInstanceMetadataDefaults", ::AWS::EC2::ModifyInstanceMetadataDefaultsRequest, ::AWS::EC2::ModifyInstanceMetadataDefaultsResponse, ec2: true

    # Modify the instance metadata parameters on a running or stopped
    # instance. When you modify the parameters on a stopped instance, they
    # are applied when the instance is started. When you modify the
    # parameters on a running instance, the API responds with a state of
    # “pending”. After the parameter modifications are successfully
    # applied to the instance, the state of the modifications changes from
    # “pending” to “applied” in subsequent describe-instances API
    # calls. For more information, see [Instance metadata and user
    # data](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-metadata.html)
    # in the *Amazon EC2 User Guide*.
    query_operation modify_instance_metadata_options, "ModifyInstanceMetadataOptions", ::AWS::EC2::ModifyInstanceMetadataOptionsRequest, ::AWS::EC2::ModifyInstanceMetadataOptionsResponse, ec2: true

    # Change the configuration of the network performance options for an
    # existing instance.
    query_operation modify_instance_network_performance_options, "ModifyInstanceNetworkPerformanceOptions", ::AWS::EC2::ModifyInstanceNetworkPerformanceRequest, ::AWS::EC2::ModifyInstanceNetworkPerformanceResponse, ec2: true

    # Modifies the placement attributes for a specified instance. You can do
    # the following:
    #
    # - Modify the affinity between an instance and a [Dedicated
    #   Host](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/dedicated-hosts-overview.html).
    #   When affinity is set to `host` and the instance is not associated
    #   with a specific Dedicated Host, the next time the instance is
    #   started, it is automatically associated with the host on which it
    #   lands. If the instance is restarted or rebooted, this relationship
    #   persists.
    # - Change the Dedicated Host with which an instance is associated.
    # - Change the instance tenancy of an instance.
    # - Move an instance to or from a [placement
    #   group](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/placement-groups.html).
    #
    # At least one attribute for affinity, host ID, tenancy, or placement
    # group name must be specified in the request. Affinity and tenancy can
    # be modified in the same request.
    #
    # To modify the host ID, tenancy, placement group, or partition for an
    # instance, the instance must be in the `stopped` state.
    query_operation modify_instance_placement, "ModifyInstancePlacement", ::AWS::EC2::ModifyInstancePlacementRequest, ::AWS::EC2::ModifyInstancePlacementResponse, ec2: true

    # Modify the configurations of an IPAM.
    query_operation modify_ipam, "ModifyIpam", ::AWS::EC2::ModifyIpamRequest, ::AWS::EC2::ModifyIpamResponse, ec2: true

    # Modifies the allocation rules in an IPAM policy.
    #
    # An IPAM policy is a set of rules that define how public IPv4 addresses
    # from IPAM pools are allocated to Amazon Web Services resources. Each
    # rule maps an Amazon Web Services service to IPAM pools that the
    # service will use to get IP addresses. A single policy can have
    # multiple rules and be applied to multiple Amazon Web Services Regions.
    # If the IPAM pool run out of addresses then the services fallback to
    # Amazon-provided IP addresses. A policy can be applied to an individual
    # Amazon Web Services account or an entity within Amazon Web Services
    # Organizations.
    #
    # Allocation rules are optional configurations within an IPAM policy
    # that map Amazon Web Services resource types to specific IPAM pools. If
    # no rules are defined, the resource types default to using
    # Amazon-provided IP addresses.
    query_operation modify_ipam_policy_allocation_rules, "ModifyIpamPolicyAllocationRules", ::AWS::EC2::ModifyIpamPolicyAllocationRulesRequest, ::AWS::EC2::ModifyIpamPolicyAllocationRulesResponse, ec2: true

    # Modify the configurations of an IPAM pool.
    #
    # For more information, see [Modify a
    # pool](https://docs.aws.amazon.com/vpc/latest/ipam/mod-pool-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation modify_ipam_pool, "ModifyIpamPool", ::AWS::EC2::ModifyIpamPoolRequest, ::AWS::EC2::ModifyIpamPoolResponse, ec2: true

    # Modifies the description of an IPAM pool allocation. For more
    # information, see [Modify an IPAM pool
    # allocation](https://docs.aws.amazon.com/vpc/latest/ipam/modify-alloc-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation modify_ipam_pool_allocation, "ModifyIpamPoolAllocation", ::AWS::EC2::ModifyIpamPoolAllocationRequest, ::AWS::EC2::ModifyIpamPoolAllocationResponse, ec2: true

    # Modifies an IPAM prefix list resolver. You can update the description
    # and CIDR selection rules. Changes to rules will trigger re-evaluation
    # and potential updates to associated prefix lists.
    query_operation modify_ipam_prefix_list_resolver, "ModifyIpamPrefixListResolver", ::AWS::EC2::ModifyIpamPrefixListResolverRequest, ::AWS::EC2::ModifyIpamPrefixListResolverResponse, ec2: true

    # Modifies an IPAM prefix list resolver target. You can update version
    # tracking settings and the desired version of the target prefix list.
    query_operation modify_ipam_prefix_list_resolver_target, "ModifyIpamPrefixListResolverTarget", ::AWS::EC2::ModifyIpamPrefixListResolverTargetRequest, ::AWS::EC2::ModifyIpamPrefixListResolverTargetResponse, ec2: true,
      idempotency_token: true

    # Modify a resource CIDR. You can use this action to transfer resource
    # CIDRs between scopes and ignore resource CIDRs that you do not want to
    # manage. If set to false, the resource will not be tracked for overlap,
    # it cannot be auto-imported into a pool, and it will be removed from
    # any pool it has an allocation in.
    #
    # For more information, see [Move resource CIDRs between
    # scopes](https://docs.aws.amazon.com/vpc/latest/ipam/move-resource-ipam.html)
    # and [Change the monitoring state of resource
    # CIDRs](https://docs.aws.amazon.com/vpc/latest/ipam/change-monitoring-state-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation modify_ipam_resource_cidr, "ModifyIpamResourceCidr", ::AWS::EC2::ModifyIpamResourceCidrRequest, ::AWS::EC2::ModifyIpamResourceCidrResponse, ec2: true

    # Modifies a resource discovery. A resource discovery is an IPAM
    # component that enables IPAM to manage and monitor resources that
    # belong to the owning account.
    query_operation modify_ipam_resource_discovery, "ModifyIpamResourceDiscovery", ::AWS::EC2::ModifyIpamResourceDiscoveryRequest, ::AWS::EC2::ModifyIpamResourceDiscoveryResponse, ec2: true

    # Modifies an existing routing policy registration. You can update the
    # authorized ASNs, maximum prefix length, and other properties of a
    # Route Origin Authorization (ROA).
    query_operation modify_ipam_routing_policy_registration, "ModifyIpamRoutingPolicyRegistration", ::AWS::EC2::ModifyIpamRoutingPolicyRegistrationRequest, ::AWS::EC2::ModifyIpamRoutingPolicyRegistrationResponse, ec2: true,
      idempotency_token: true

    # Modify an IPAM scope.
    query_operation modify_ipam_scope, "ModifyIpamScope", ::AWS::EC2::ModifyIpamScopeRequest, ::AWS::EC2::ModifyIpamScopeResponse, ec2: true

    # Modifies a launch template. You can specify which version of the
    # launch template to set as the default version. When launching an
    # instance, the default version applies when a launch template version
    # is not specified.
    query_operation modify_launch_template, "ModifyLaunchTemplate", ::AWS::EC2::ModifyLaunchTemplateRequest, ::AWS::EC2::ModifyLaunchTemplateResponse, ec2: true,
      idempotency_token: true

    # Modifies the specified local gateway route.
    query_operation modify_local_gateway_route, "ModifyLocalGatewayRoute", ::AWS::EC2::ModifyLocalGatewayRouteRequest, ::AWS::EC2::ModifyLocalGatewayRouteResponse, ec2: true

    # Modifies the specified managed prefix list.
    #
    # Adding or removing entries in a prefix list creates a new version of
    # the prefix list. Changing the name of the prefix list does not affect
    # the version.
    #
    # If you specify a current version number that does not match the true
    # current version number, the request fails.
    query_operation modify_managed_prefix_list, "ModifyManagedPrefixList", ::AWS::EC2::ModifyManagedPrefixListRequest, ::AWS::EC2::ModifyManagedPrefixListResponse, ec2: true

    # Modifies the managed resource visibility configuration for the
    # account. Use this operation to control whether managed resources are
    # hidden or visible by default. Visibility settings are account-wide and
    # affect all IAM principals uniformly. Hidden resources remain fully
    # operational and billable.
    query_operation modify_managed_resource_visibility, "ModifyManagedResourceVisibility", ::AWS::EC2::ModifyManagedResourceVisibilityRequest, ::AWS::EC2::ModifyManagedResourceVisibilityResponse, ec2: true

    # Modifies the metrics in the specified metric category. The metrics
    # that you specify replace the existing metrics.
    #
    # Instances that are associated with the metric category are updated
    # asynchronously.
    #
    # For more information, see [Use metric categories for additional
    # metrics](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/manage-detailed-monitoring.html#detailed-monitoring-metric-categories)
    # in the *Amazon EC2 User Guide*.
    query_operation modify_metric_category, "ModifyMetricCategory", ::AWS::EC2::ModifyMetricCategoryRequest, ::AWS::EC2::ModifyMetricCategoryResponse, ec2: true

    # Modifies a flex cost allocation policy. Changing a policy document or
    # `ShowBackEnabled` creates a new version of the policy. Changing only
    # the description doesn't create a new version.
    #
    # A policy can have up to 100 versions. Versions are never removed, so
    # after a policy reaches 100 versions, you can't change its policy
    # document or `ShowBackEnabled`. Policies that are managed by a
    # declarative policy aren't subject to this limit.
    query_operation modify_networking_flex_cost_allocation_policy, "ModifyNetworkingFlexCostAllocationPolicy", ::AWS::EC2::ModifyNetworkingFlexCostAllocationPolicyRequest, ::AWS::EC2::ModifyNetworkingFlexCostAllocationPolicyResponse, ec2: true,
      idempotency_token: true

    # Modifies the specified network interface attribute. You can specify
    # only one attribute at a time. You can use this action to attach and
    # detach security groups from an existing EC2 instance.
    query_operation modify_network_interface_attribute, "ModifyNetworkInterfaceAttribute", ::AWS::EC2::ModifyNetworkInterfaceAttributeRequest, nil, return_type: Nil, ec2: true

    # Modifies the options for instance hostnames for the specified
    # instance.
    query_operation modify_private_dns_name_options, "ModifyPrivateDnsNameOptions", ::AWS::EC2::ModifyPrivateDnsNameOptionsRequest, ::AWS::EC2::ModifyPrivateDnsNameOptionsResponse, ec2: true

    # Modify public hostname options for a network interface. For more
    # information, see [EC2 instance hostnames, DNS names, and
    # domains](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-naming.html)
    # in the *Amazon EC2 User Guide*.
    query_operation modify_public_ip_dns_name_options, "ModifyPublicIpDnsNameOptions", ::AWS::EC2::ModifyPublicIpDnsNameOptionsRequest, ::AWS::EC2::ModifyPublicIpDnsNameOptionsResponse, ec2: true

    # Modifies the configuration of your Reserved Instances, such as the
    # Availability Zone, instance count, or instance type. The Reserved
    # Instances to be modified must be identical, except for Availability
    # Zone, network platform, and instance type.
    #
    # For more information, see [Modify Reserved
    # Instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ri-modifying.html)
    # in the *Amazon EC2 User Guide*.
    query_operation modify_reserved_instances, "ModifyReservedInstances", ::AWS::EC2::ModifyReservedInstancesRequest, ::AWS::EC2::ModifyReservedInstancesResponse, ec2: true

    # Modifies the configuration of an existing route server.
    #
    # Amazon VPC Route Server simplifies routing for traffic between
    # workloads that are deployed within a VPC and its internet gateways.
    # With this feature, VPC Route Server dynamically updates VPC and
    # internet gateway route tables with your preferred IPv4 or IPv6 routes
    # to achieve routing fault tolerance for those workloads. This enables
    # you to automatically reroute traffic within a VPC, which increases the
    # manageability of VPC routing and interoperability with third-party
    # workloads.
    #
    # Route server supports the follow route table types:
    #
    # - VPC route tables not associated with subnets
    # - Subnet route tables
    # - Internet gateway route tables
    #
    # Route server does not support route tables associated with virtual
    # private gateways. To propagate routes into a transit gateway route
    # table, use [Transit Gateway
    # Connect](https://docs.aws.amazon.com/vpc/latest/tgw/tgw-connect.html).
    #
    # For more information see [Dynamic routing in your VPC with VPC Route
    # Server](https://docs.aws.amazon.com/vpc/latest/userguide/dynamic-routing-route-server.html)
    # in the *Amazon VPC User Guide*.
    query_operation modify_route_server, "ModifyRouteServer", ::AWS::EC2::ModifyRouteServerRequest, ::AWS::EC2::ModifyRouteServerResponse, ec2: true

    # Modifies an attribute of the specified security group. To modify the
    # maximum number of inbound or outbound rules, specify `MaxRules`. If
    # you don't specify an attribute, the request fails. Use `MaxRules` to
    # set a limit for one security group that differs from your quota for
    # inbound or outbound rules per security group. The value applies
    # separately to IPv4 inbound, IPv4 outbound, IPv6 inbound, and IPv6
    # outbound rules.
    #
    # The update is asynchronous. The operation returns `maxRulesUpdate`
    # with a status of `modify-in-progress`. To check the result, use
    # DescribeSecurityGroups. The update fails if the security group has
    # more rules than the new value, or if a network interface that uses the
    # security group would exceed its quota for security group rules per
    # network interface. If another update is in progress, the request fails
    # with an `IncorrectState` error. To remove `MaxRules`, use
    # ResetSecurityGroupAttribute.
    #
    # For more information about `MaxRules` and security group quotas, see
    # [Amazon VPC
    # quotas](https://docs.aws.amazon.com/vpc/latest/userguide/amazon-vpc-limits.html#vpc-limits-security-groups)
    # in the *Amazon VPC User Guide*.
    query_operation modify_security_group_attribute, "ModifySecurityGroupAttribute", ::AWS::EC2::ModifySecurityGroupAttributeRequest, ::AWS::EC2::ModifySecurityGroupAttributeResponse, ec2: true

    # Modifies the rules of a security group.
    query_operation modify_security_group_rules, "ModifySecurityGroupRules", ::AWS::EC2::ModifySecurityGroupRulesRequest, ::AWS::EC2::ModifySecurityGroupRulesResponse, ec2: true

    # Adds or removes permission settings for the specified snapshot. You
    # may add or remove specified Amazon Web Services account IDs from a
    # snapshot's list of create volume permissions, but you cannot do both
    # in a single operation. If you need to both add and remove account IDs
    # for a snapshot, you must use multiple operations. You can make up to
    # 500 modifications to a snapshot in a single operation.
    #
    # Encrypted snapshots and snapshots with Amazon Web Services Marketplace
    # product codes cannot be made public. Snapshots encrypted with your
    # default KMS key cannot be shared with other accounts.
    #
    # For more information about modifying snapshot permissions, see [Share
    # a
    # snapshot](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-modifying-snapshot-permissions.html)
    # in the *Amazon EBS User Guide*.
    query_operation modify_snapshot_attribute, "ModifySnapshotAttribute", ::AWS::EC2::ModifySnapshotAttributeRequest, nil, return_type: Nil, ec2: true

    # Archives an Amazon EBS snapshot. When you archive a snapshot, it is
    # converted to a full snapshot that includes all of the blocks of data
    # that were written to the volume at the time the snapshot was created,
    # and moved from the standard tier to the archive tier. For more
    # information, see [Archive Amazon EBS
    # snapshots](https://docs.aws.amazon.com/ebs/latest/userguide/snapshot-archive.html)
    # in the *Amazon EBS User Guide*.
    query_operation modify_snapshot_tier, "ModifySnapshotTier", ::AWS::EC2::ModifySnapshotTierRequest, ::AWS::EC2::ModifySnapshotTierResponse, ec2: true

    # Modifies the specified Spot Fleet request.
    #
    # You can only modify a Spot Fleet request of type `maintain`.
    #
    # While the Spot Fleet request is being modified, it is in the
    # `modifying` state.
    #
    # To scale up your Spot Fleet, increase its target capacity. The Spot
    # Fleet launches the additional Spot Instances according to the
    # allocation strategy for the Spot Fleet request. If the allocation
    # strategy is `lowestPrice`, the Spot Fleet launches instances using the
    # Spot Instance pool with the lowest price. If the allocation strategy
    # is `diversified`, the Spot Fleet distributes the instances across the
    # Spot Instance pools. If the allocation strategy is
    # `capacityOptimized`, Spot Fleet launches instances from Spot Instance
    # pools with optimal capacity for the number of instances that are
    # launching.
    #
    # To scale down your Spot Fleet, decrease its target capacity. First,
    # the Spot Fleet cancels any open requests that exceed the new target
    # capacity. You can request that the Spot Fleet terminate Spot Instances
    # until the size of the fleet no longer exceeds the new target capacity.
    # If the allocation strategy is `lowestPrice`, the Spot Fleet terminates
    # the instances with the highest price per unit. If the allocation
    # strategy is `capacityOptimized`, the Spot Fleet terminates the
    # instances in the Spot Instance pools that have the least available
    # Spot Instance capacity. If the allocation strategy is `diversified`,
    # the Spot Fleet terminates instances across the Spot Instance pools.
    # Alternatively, you can request that the Spot Fleet keep the fleet at
    # its current size, but not replace any Spot Instances that are
    # interrupted or that you terminate manually.
    #
    # If you are finished with your Spot Fleet for now, but will use it
    # again later, you can set the target capacity to 0.
    query_operation modify_spot_fleet_request, "ModifySpotFleetRequest", ::AWS::EC2::ModifySpotFleetRequestRequest, ::AWS::EC2::ModifySpotFleetRequestResponse, ec2: true

    # Modifies a subnet attribute. You can only modify one attribute at a
    # time.
    #
    # Use this action to modify subnets on Amazon Web Services Outposts.
    #
    # - To modify a subnet on an Outpost rack, set both
    #   `MapCustomerOwnedIpOnLaunch` and `CustomerOwnedIpv4Pool`. These two
    #   parameters act as a single attribute.
    # - To modify a subnet on an Outpost server, set either
    #   `EnableLniAtDeviceIndex` or `DisableLniAtDeviceIndex`.
    #
    # For more information about Amazon Web Services Outposts, see the
    # following:
    #
    # - [Outpost
    #   servers](https://docs.aws.amazon.com/outposts/latest/userguide/how-servers-work.html)
    # - [Outpost
    #   racks](https://docs.aws.amazon.com/outposts/latest/userguide/how-racks-work.html)
    query_operation modify_subnet_attribute, "ModifySubnetAttribute", ::AWS::EC2::ModifySubnetAttributeRequest, nil, return_type: Nil, ec2: true

    # Allows or restricts mirroring network services.
    #
    # By default, Amazon DNS network services are not eligible for Traffic
    # Mirror. Use `AddNetworkServices` to add network services to a Traffic
    # Mirror filter. When a network service is added to the Traffic Mirror
    # filter, all traffic related to that network service will be mirrored.
    # When you no longer want to mirror network services, use
    # `RemoveNetworkServices` to remove the network services from the
    # Traffic Mirror filter.
    query_operation modify_traffic_mirror_filter_network_services, "ModifyTrafficMirrorFilterNetworkServices", ::AWS::EC2::ModifyTrafficMirrorFilterNetworkServicesRequest, ::AWS::EC2::ModifyTrafficMirrorFilterNetworkServicesResponse, ec2: true

    # Modifies the specified Traffic Mirror rule.
    #
    # `DestinationCidrBlock` and `SourceCidrBlock` must both be an IPv4
    # range or an IPv6 range.
    query_operation modify_traffic_mirror_filter_rule, "ModifyTrafficMirrorFilterRule", ::AWS::EC2::ModifyTrafficMirrorFilterRuleRequest, ::AWS::EC2::ModifyTrafficMirrorFilterRuleResponse, ec2: true

    # Modifies a Traffic Mirror session.
    query_operation modify_traffic_mirror_session, "ModifyTrafficMirrorSession", ::AWS::EC2::ModifyTrafficMirrorSessionRequest, ::AWS::EC2::ModifyTrafficMirrorSessionResponse, ec2: true

    # Modifies the specified transit gateway. When you modify a transit
    # gateway, the modified options are applied to new transit gateway
    # attachments only. Your existing transit gateway attachments are not
    # modified.
    query_operation modify_transit_gateway, "ModifyTransitGateway", ::AWS::EC2::ModifyTransitGatewayRequest, ::AWS::EC2::ModifyTransitGatewayResponse, ec2: true

    # Modifies the NAT configuration for the specified transit gateway
    # attachment. Use this operation to do the following:
    #
    # - Enable or disable NAT gateway support for the attachment.
    # - Specify whether the transit gateway installs routes for the NAT
    #   CIDRs.
    # - Replace the NAT gateway rules for the attachment.
    #
    # Only the owner of the transit gateway can modify the NAT
    # configuration.
    #
    # With NAT gateway support enabled, the transit gateway translates
    # addresses in each rule's `MatchSourceCidr` range to the corresponding
    # addresses in its `NatCidr` range.
    #
    # The transit gateway applies changes asynchronously. To check the
    # result, use `GetTransitGatewayAttachmentNatConfiguration`.
    query_operation modify_transit_gateway_attachment_nat_configuration, "ModifyTransitGatewayAttachmentNatConfiguration", ::AWS::EC2::ModifyTransitGatewayAttachmentNatConfigurationRequest, ::AWS::EC2::ModifyTransitGatewayAttachmentNatConfigurationResponse, ec2: true

    # Modifies a transit gateway metering policy.
    query_operation modify_transit_gateway_metering_policy, "ModifyTransitGatewayMeteringPolicy", ::AWS::EC2::ModifyTransitGatewayMeteringPolicyRequest, ::AWS::EC2::ModifyTransitGatewayMeteringPolicyResponse, ec2: true

    # Adds Availability Zones to or removes Availability Zones from the
    # specified network function attachment. The attachment must be in the
    # `available` state. You must specify at least one Availability Zone to
    # add or remove, and the attachment must keep at least one Availability
    # Zone.
    #
    # Adding an Availability Zone provisions a new Gateway Load Balancer
    # endpoint in that Availability Zone. If the endpoint service doesn't
    # automatically accept connection requests, the endpoint service owner
    # must accept the endpoint connection for each Availability Zone that
    # you add.
    query_operation modify_transit_gateway_network_function_attachment, "ModifyTransitGatewayNetworkFunctionAttachment", ::AWS::EC2::ModifyTransitGatewayNetworkFunctionAttachmentRequest, ::AWS::EC2::ModifyTransitGatewayNetworkFunctionAttachmentResponse, ec2: true

    # Modifies the options for a transit gateway peering attachment. The
    # peering attachment must be in the `available` state.
    #
    # You can allow multipath resilience for your side of an inter-Region
    # transit gateway peering attachment between supported Regions.
    # Multipath resilience isn't supported for transit gateway peering
    # attachments in the same Region. It takes effect only when both the
    # requester and the accepter allow it. To modify the requester side,
    # send the request in the Region of the requester transit gateway. To
    # modify the accepter side, send the request in the Region of the
    # accepter transit gateway. To check whether multipath resilience is in
    # effect, use DescribeTransitGatewayPeeringAttachments and check
    # `multipathResilienceStatus`.
    query_operation modify_transit_gateway_peering_attachment, "ModifyTransitGatewayPeeringAttachment", ::AWS::EC2::ModifyTransitGatewayPeeringAttachmentRequest, ::AWS::EC2::ModifyTransitGatewayPeeringAttachmentResponse, ec2: true

    # Modifies the specified transit gateway policy table entry.
    query_operation modify_transit_gateway_policy_table_entry, "ModifyTransitGatewayPolicyTableEntry", ::AWS::EC2::ModifyTransitGatewayPolicyTableEntryRequest, ::AWS::EC2::ModifyTransitGatewayPolicyTableEntryResponse, ec2: true

    # Modifies a reference (route) to a prefix list in a specified transit
    # gateway route table.
    query_operation modify_transit_gateway_prefix_list_reference, "ModifyTransitGatewayPrefixListReference", ::AWS::EC2::ModifyTransitGatewayPrefixListReferenceRequest, ::AWS::EC2::ModifyTransitGatewayPrefixListReferenceResponse, ec2: true

    # Modifies the specified VPC attachment.
    query_operation modify_transit_gateway_vpc_attachment, "ModifyTransitGatewayVpcAttachment", ::AWS::EC2::ModifyTransitGatewayVpcAttachmentRequest, ::AWS::EC2::ModifyTransitGatewayVpcAttachmentResponse, ec2: true

    # Modifies the configuration of the specified Amazon Web Services
    # Verified Access endpoint.
    query_operation modify_verified_access_endpoint, "ModifyVerifiedAccessEndpoint", ::AWS::EC2::ModifyVerifiedAccessEndpointRequest, ::AWS::EC2::ModifyVerifiedAccessEndpointResponse, ec2: true,
      idempotency_token: true

    # Modifies the specified Amazon Web Services Verified Access endpoint
    # policy.
    query_operation modify_verified_access_endpoint_policy, "ModifyVerifiedAccessEndpointPolicy", ::AWS::EC2::ModifyVerifiedAccessEndpointPolicyRequest, ::AWS::EC2::ModifyVerifiedAccessEndpointPolicyResponse, ec2: true,
      idempotency_token: true

    # Modifies the specified Amazon Web Services Verified Access group
    # configuration.
    query_operation modify_verified_access_group, "ModifyVerifiedAccessGroup", ::AWS::EC2::ModifyVerifiedAccessGroupRequest, ::AWS::EC2::ModifyVerifiedAccessGroupResponse, ec2: true,
      idempotency_token: true

    # Modifies the specified Amazon Web Services Verified Access group
    # policy.
    query_operation modify_verified_access_group_policy, "ModifyVerifiedAccessGroupPolicy", ::AWS::EC2::ModifyVerifiedAccessGroupPolicyRequest, ::AWS::EC2::ModifyVerifiedAccessGroupPolicyResponse, ec2: true,
      idempotency_token: true

    # Modifies the configuration of the specified Amazon Web Services
    # Verified Access instance.
    query_operation modify_verified_access_instance, "ModifyVerifiedAccessInstance", ::AWS::EC2::ModifyVerifiedAccessInstanceRequest, ::AWS::EC2::ModifyVerifiedAccessInstanceResponse, ec2: true,
      idempotency_token: true

    # Modifies the logging configuration for the specified Amazon Web
    # Services Verified Access instance.
    query_operation modify_verified_access_instance_logging_configuration, "ModifyVerifiedAccessInstanceLoggingConfiguration", ::AWS::EC2::ModifyVerifiedAccessInstanceLoggingConfigurationRequest, ::AWS::EC2::ModifyVerifiedAccessInstanceLoggingConfigurationResponse, ec2: true,
      idempotency_token: true

    # Modifies the configuration of the specified Amazon Web Services
    # Verified Access trust provider.
    query_operation modify_verified_access_trust_provider, "ModifyVerifiedAccessTrustProvider", ::AWS::EC2::ModifyVerifiedAccessTrustProviderRequest, ::AWS::EC2::ModifyVerifiedAccessTrustProviderResponse, ec2: true,
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # You can modify several parameters of an existing EBS volume, including
    # volume size, volume type, and IOPS capacity. If your EBS volume is
    # attached to a current-generation EC2 instance type, you might be able
    # to apply these changes without stopping the instance or detaching the
    # volume from it. For more information about modifying EBS volumes, see
    # [Amazon EBS Elastic
    # Volumes](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-modify-volume.html)
    # in the *Amazon EBS User Guide*.
    #
    # When you complete a resize operation on your volume, you need to
    # extend the volume's file-system size to take advantage of the new
    # storage capacity. For more information, see [Extend the file
    # system](https://docs.aws.amazon.com/ebs/latest/userguide/recognize-expanded-volume-linux.html).
    #
    # For more information, see [Monitor the progress of volume
    # modifications](https://docs.aws.amazon.com/ebs/latest/userguide/monitoring-volume-modifications.html)
    # in the *Amazon EBS User Guide*.
    #
    # With previous-generation instance types, resizing an EBS volume might
    # require detaching and reattaching the volume or stopping and
    # restarting the instance.
    #
    # After you initiate a volume modification, you must wait for that
    # modification to reach the `completed` state before you can initiate
    # another modification for the same volume. You can modify a volume up
    # to four times within a rolling 24-hour period, as long as the volume
    # is in the `in-use` or `available` state, and all previous
    # modifications for that volume are `completed`. If you exceed this
    # limit, you get an error message that indicates when you can perform
    # your next modification.
    query_operation modify_volume, "ModifyVolume", ::AWS::EC2::ModifyVolumeRequest, ::AWS::EC2::ModifyVolumeResponse, ec2: true

    # Modifies a volume attribute.
    #
    # By default, all I/O operations for the volume are suspended when the
    # data on the volume is determined to be potentially inconsistent, to
    # prevent undetectable, latent data corruption. The I/O access to the
    # volume can be resumed by first enabling I/O access and then checking
    # the data consistency on your volume.
    #
    # You can change the default behavior to resume I/O operations. We
    # recommend that you change this only for boot volumes or for volumes
    # that are stateless or disposable.
    query_operation modify_volume_attribute, "ModifyVolumeAttribute", ::AWS::EC2::ModifyVolumeAttributeRequest, nil, return_type: Nil, ec2: true

    # Modifies the specified attribute of the specified VPC.
    query_operation modify_vpc_attribute, "ModifyVpcAttribute", ::AWS::EC2::ModifyVpcAttributeRequest, nil, return_type: Nil, ec2: true

    # Modify VPC Block Public Access (BPA) exclusions. A VPC BPA exclusion
    # is a mode that can be applied to a single VPC or subnet that exempts
    # it from the account’s BPA mode and will allow bidirectional or
    # egress-only access. You can create BPA exclusions for VPCs and subnets
    # even when BPA is not enabled on the account to ensure that there is no
    # traffic disruption to the exclusions when VPC BPA is turned on.
    query_operation modify_vpc_block_public_access_exclusion, "ModifyVpcBlockPublicAccessExclusion", ::AWS::EC2::ModifyVpcBlockPublicAccessExclusionRequest, ::AWS::EC2::ModifyVpcBlockPublicAccessExclusionResponse, ec2: true

    # Modify VPC Block Public Access (BPA) options. VPC Block Public Access
    # (BPA) enables you to block resources in VPCs and subnets that you own
    # in a Region from reaching or being reached from the internet through
    # internet gateways and egress-only internet gateways. To learn more
    # about VPC BPA, see [Block public access to VPCs and
    # subnets](https://docs.aws.amazon.com/vpc/latest/userguide/security-vpc-bpa.html)
    # in the *Amazon VPC User Guide*.
    query_operation modify_vpc_block_public_access_options, "ModifyVpcBlockPublicAccessOptions", ::AWS::EC2::ModifyVpcBlockPublicAccessOptionsRequest, ::AWS::EC2::ModifyVpcBlockPublicAccessOptionsResponse, ec2: true

    # Modifies the encryption control configuration for a VPC. You can
    # update the encryption mode and exclusion settings for various gateway
    # types and peering connections.
    #
    # For more information, see [Enforce VPC encryption in
    # transit](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-encryption-controls.html)
    # in the *Amazon VPC User Guide*.
    query_operation modify_vpc_encryption_control, "ModifyVpcEncryptionControl", ::AWS::EC2::ModifyVpcEncryptionControlRequest, ::AWS::EC2::ModifyVpcEncryptionControlResponse, ec2: true

    # Modifies attributes of a specified VPC endpoint. The attributes that
    # you can modify depend on the type of VPC endpoint (interface, gateway,
    # or Gateway Load Balancer). For more information, see the [Amazon Web
    # Services PrivateLink
    # Guide](https://docs.aws.amazon.com/vpc/latest/privatelink/).
    query_operation modify_vpc_endpoint, "ModifyVpcEndpoint", ::AWS::EC2::ModifyVpcEndpointRequest, ::AWS::EC2::ModifyVpcEndpointResponse, ec2: true

    # Modifies a connection notification for VPC endpoint or VPC endpoint
    # service. You can change the SNS topic for the notification, or the
    # events for which to be notified.
    query_operation modify_vpc_endpoint_connection_notification, "ModifyVpcEndpointConnectionNotification", ::AWS::EC2::ModifyVpcEndpointConnectionNotificationRequest, ::AWS::EC2::ModifyVpcEndpointConnectionNotificationResponse, ec2: true

    # Modifies the billing account for VPC endpoint usage/charges.
    query_operation modify_vpc_endpoint_payer_responsibility, "ModifyVpcEndpointPayerResponsibility", ::AWS::EC2::ModifyVpcEndpointPayerResponsibilityRequest, ::AWS::EC2::ModifyVpcEndpointPayerResponsibilityResponse, ec2: true

    # Modifies the attributes of the specified VPC endpoint service
    # configuration.
    #
    # If you set or modify the private DNS name, you must prove that you own
    # the private DNS domain name.
    query_operation modify_vpc_endpoint_service_configuration, "ModifyVpcEndpointServiceConfiguration", ::AWS::EC2::ModifyVpcEndpointServiceConfigurationRequest, ::AWS::EC2::ModifyVpcEndpointServiceConfigurationResponse, ec2: true

    # Modifies the payer responsibility for your VPC endpoint service.
    query_operation modify_vpc_endpoint_service_payer_responsibility, "ModifyVpcEndpointServicePayerResponsibility", ::AWS::EC2::ModifyVpcEndpointServicePayerResponsibilityRequest, ::AWS::EC2::ModifyVpcEndpointServicePayerResponsibilityResponse, ec2: true

    # Modifies the permissions for your VPC endpoint service. You can add or
    # remove permissions for service consumers (Amazon Web Services
    # accounts, users, and IAM roles) to connect to your endpoint service.
    # Principal ARNs with path components aren't supported.
    #
    # If you grant permissions to all principals, the service is public. Any
    # users who know the name of a 	 public service can send a request to
    # attach an endpoint. If the service does not require manual approval,
    # attachments are automatically approved.
    #
    # By default, principals that you grant permissions to can create VPC
    # endpoints that connect to 	 your endpoint service. For Gateway Load
    # Balancer endpoint services, you can instead grant permissions so that
    # 	 principals can create transit gateway attachments that connect to
    # your endpoint service. To do so, 	 specify
    # `transit-gateway-attachment` for `PermissionType`. The two permission
    # 	 types are independent. A principal can have either or both.
    query_operation modify_vpc_endpoint_service_permissions, "ModifyVpcEndpointServicePermissions", ::AWS::EC2::ModifyVpcEndpointServicePermissionsRequest, ::AWS::EC2::ModifyVpcEndpointServicePermissionsResponse, ec2: true

    # Modifies the VPC peering connection options on one side of a VPC
    # peering connection.
    #
    # If the peered VPCs are in the same Amazon Web Services account, you
    # can enable DNS resolution for queries from the local VPC. This ensures
    # that queries from the local VPC resolve to private IP addresses in the
    # peer VPC. This option is not available if the peered VPCs are in
    # different Amazon Web Services accounts or different Regions. For
    # peered VPCs in different Amazon Web Services accounts, each Amazon Web
    # Services account owner must initiate a separate request to modify the
    # peering connection options. For inter-region peering connections, you
    # must use the Region for the requester VPC to modify the requester VPC
    # peering options and the Region for the accepter VPC to modify the
    # accepter VPC peering options. To verify which VPCs are the accepter
    # and the requester for a VPC peering connection, use the
    # DescribeVpcPeeringConnections command.
    #
    # Multipath resilience replicates the traffic of an inter-Region VPC
    # peering connection across multiple network paths. You can allow
    # multipath resilience for your side of the connection if both of its
    # Regions are supported. It takes effect only when both the requester
    # and the accepter allow it. Additional charges apply when multipath
    # resilience is in effect. For more information, see [Amazon VPC
    # pricing](http://aws.amazon.com/vpc/pricing/). To check whether
    # multipath resilience is in effect, use DescribeVpcPeeringConnections
    # and check `multipathResilienceStatus`.
    query_operation modify_vpc_peering_connection_options, "ModifyVpcPeeringConnectionOptions", ::AWS::EC2::ModifyVpcPeeringConnectionOptionsRequest, ::AWS::EC2::ModifyVpcPeeringConnectionOptionsResponse, ec2: true

    # Modifies the instance tenancy attribute of the specified VPC. You can
    # change the instance tenancy attribute of a VPC to `default` only. You
    # cannot change the instance tenancy attribute to `dedicated`.
    #
    # After you modify the tenancy of the VPC, any new instances that you
    # launch into the VPC have a tenancy of `default`, unless you specify
    # otherwise during launch. The tenancy of any existing instances in the
    # VPC is not affected.
    #
    # For more information, see [Dedicated
    # Instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/dedicated-instance.html)
    # in the 				*Amazon EC2 User Guide*.
    query_operation modify_vpc_tenancy, "ModifyVpcTenancy", ::AWS::EC2::ModifyVpcTenancyRequest, ::AWS::EC2::ModifyVpcTenancyResponse, ec2: true

    # Modifies the customer gateway or the target gateway of an Amazon Web
    # Services Site-to-Site VPN connection. To modify the target gateway,
    # the following migration options are available:
    #
    # - An existing virtual private gateway to a new virtual private gateway
    # - An existing virtual private gateway to a transit gateway
    # - An existing transit gateway to a new transit gateway
    # - An existing transit gateway to a virtual private gateway
    #
    # Before you perform the migration to the new gateway, you must
    # configure the new gateway. Use CreateVpnGateway to create a virtual
    # private gateway, or CreateTransitGateway to create a transit gateway.
    #
    # This step is required when you migrate from a virtual private gateway
    # with static routes to a transit gateway.
    #
    # You must delete the static routes before you migrate to the new
    # gateway.
    #
    # Keep a copy of the static route before you delete it. You will need to
    # add back these routes to the transit gateway after the VPN connection
    # migration is complete.
    #
    # After you migrate to the new gateway, you might need to modify your
    # VPC route table. Use CreateRoute and DeleteRoute to make the changes
    # described in [Update VPC route
    # tables](https://docs.aws.amazon.com/vpn/latest/s2svpn/modify-vpn-target.html#step-update-routing)
    # in the *Amazon Web Services Site-to-Site VPN User Guide*.
    #
    # When the new gateway is a transit gateway, modify the transit gateway
    # route table to allow traffic between the VPC and the Amazon Web
    # Services Site-to-Site VPN connection. Use CreateTransitGatewayRoute to
    # add the routes.
    #
    # If you deleted VPN static routes, you must add the static routes to
    # the transit gateway route table.
    #
    # After you perform this operation, the VPN endpoint's IP addresses on
    # the Amazon Web Services side and the tunnel options remain intact.
    # Your Amazon Web Services Site-to-Site VPN connection will be
    # temporarily unavailable for a brief period while we provision the new
    # endpoints.
    query_operation modify_vpn_connection, "ModifyVpnConnection", ::AWS::EC2::ModifyVpnConnectionRequest, ::AWS::EC2::ModifyVpnConnectionResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Modifies the connection options for your Site-to-Site VPN connection.
    #
    # When you modify the VPN connection options, the VPN endpoint IP
    # addresses on the Amazon Web Services side do not change, and the
    # tunnel options do not change. Your VPN connection will be temporarily
    # unavailable for a brief period while the VPN connection is updated.
    query_operation modify_vpn_connection_options, "ModifyVpnConnectionOptions", ::AWS::EC2::ModifyVpnConnectionOptionsRequest, ::AWS::EC2::ModifyVpnConnectionOptionsResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Modifies the VPN tunnel endpoint certificate.
    query_operation modify_vpn_tunnel_certificate, "ModifyVpnTunnelCertificate", ::AWS::EC2::ModifyVpnTunnelCertificateRequest, ::AWS::EC2::ModifyVpnTunnelCertificateResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Modifies the options for a VPN tunnel in an Amazon Web Services
    # Site-to-Site VPN connection. You can modify multiple options for a
    # tunnel in a single request, but you can only modify one tunnel at a
    # time. For more information, see [Site-to-Site VPN tunnel options for
    # your Site-to-Site VPN
    # connection](https://docs.aws.amazon.com/vpn/latest/s2svpn/VPNTunnels.html)
    # in the *Amazon Web Services Site-to-Site VPN User Guide*.
    query_operation modify_vpn_tunnel_options, "ModifyVpnTunnelOptions", ::AWS::EC2::ModifyVpnTunnelOptionsRequest, ::AWS::EC2::ModifyVpnTunnelOptionsResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Enables detailed monitoring for a running instance. Otherwise, basic
    # monitoring is enabled. For more information, see [Monitor your
    # instances using
    # CloudWatch](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-cloudwatch.html)
    # in the *Amazon EC2 User Guide*.
    #
    # To disable detailed monitoring, see
    # [UnmonitorInstances](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_UnmonitorInstances.html).
    query_operation monitor_instances, "MonitorInstances", ::AWS::EC2::MonitorInstancesRequest, ::AWS::EC2::MonitorInstancesResponse, ec2: true

    # **Note:**
    #
    # This action is deprecated.
    #
    # Moves an Elastic IP address from the EC2-Classic platform to the
    # EC2-VPC platform. The Elastic IP address must be allocated to your
    # account for more than 24 hours, and it must not be associated with an
    # instance. After the Elastic IP address is moved, it is no longer
    # available for use in the EC2-Classic platform. You cannot move an
    # Elastic IP address that was originally allocated for use in the
    # EC2-VPC platform to the EC2-Classic platform.
    query_operation move_address_to_vpc, "MoveAddressToVpc", ::AWS::EC2::MoveAddressToVpcRequest, ::AWS::EC2::MoveAddressToVpcResponse, ec2: true

    # Move a BYOIPv4 CIDR to IPAM from a public IPv4 pool.
    #
    # If you already have a BYOIPv4 CIDR with Amazon Web Services, you can
    # move the CIDR to IPAM from a public IPv4 pool. You cannot move an IPv6
    # CIDR to IPAM. If you are bringing a new IP address to Amazon Web
    # Services for the first time, complete the steps in [Tutorial: BYOIP
    # address CIDRs to
    # IPAM](https://docs.aws.amazon.com/vpc/latest/ipam/tutorials-byoip-ipam.html).
    query_operation move_byoip_cidr_to_ipam, "MoveByoipCidrToIpam", ::AWS::EC2::MoveByoipCidrToIpamRequest, ::AWS::EC2::MoveByoipCidrToIpamResponse, ec2: true

    # Move available capacity from a source Capacity Reservation to a
    # destination Capacity 			Reservation. The source Capacity Reservation
    # and the destination Capacity Reservation 			must be `active`, owned by
    # your Amazon Web Services account, and share the following:
    #
    # - Instance type
    # - Platform
    # - Availability Zone
    # - Tenancy
    # - Placement group
    # - Capacity Reservation end time - `At specific time` or `Manually`.
    query_operation move_capacity_reservation_instances, "MoveCapacityReservationInstances", ::AWS::EC2::MoveCapacityReservationInstancesRequest, ::AWS::EC2::MoveCapacityReservationInstancesResponse, ec2: true,
      idempotency_token: true

    # Provisions an IPv4 or IPv6 address range for use with your Amazon Web
    # Services resources through bring your own IP addresses (BYOIP) and
    # creates a corresponding address pool. After the address range is
    # provisioned, it is ready to be advertised.
    #
    # Amazon Web Services verifies that you own the address range and are
    # authorized to advertise it. You must ensure that the address range is
    # registered to you and that you created an RPKI ROA to authorize Amazon
    # ASNs 16509 and 14618 to advertise the address range. For the Amazon
    # Web Services GovCloud (US) Regions, authorize only ASN 8987. For the
    # Amazon Web Services European Sovereign Cloud, authorize only ASN
    # 214101. For more information, see [Bring your own IP addresses
    # (BYOIP)](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-byoip.html)
    # in the *Amazon EC2 User Guide*.
    #
    # Provisioning an address range is an asynchronous operation, so the
    # call returns immediately, but the address range is not ready to use
    # until its status changes from `pending-provision` to `provisioned`.
    # For more information, see [Onboard your address
    # range](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/byoip-onboard.html).
    query_operation provision_byoip_cidr, "ProvisionByoipCidr", ::AWS::EC2::ProvisionByoipCidrRequest, ::AWS::EC2::ProvisionByoipCidrResponse, ec2: true

    # Provisions your Autonomous System Number (ASN) for use in your Amazon
    # Web Services account. This action requires authorization context for
    # Amazon to bring the ASN to an Amazon Web Services account. For more
    # information, see [Tutorial: Bring your ASN to
    # IPAM](https://docs.aws.amazon.com/vpc/latest/ipam/tutorials-byoasn.html)
    # in the *Amazon VPC IPAM guide*.
    query_operation provision_ipam_byoasn, "ProvisionIpamByoasn", ::AWS::EC2::ProvisionIpamByoasnRequest, ::AWS::EC2::ProvisionIpamByoasnResponse, ec2: true

    # Provision a CIDR to an IPAM pool. You can use this action to provision
    # new CIDRs to a top-level pool or to transfer a CIDR from a top-level
    # pool to a pool within it.
    #
    # For more information, see [Provision CIDRs to
    # pools](https://docs.aws.amazon.com/vpc/latest/ipam/prov-cidr-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation provision_ipam_pool_cidr, "ProvisionIpamPoolCidr", ::AWS::EC2::ProvisionIpamPoolCidrRequest, ::AWS::EC2::ProvisionIpamPoolCidrResponse, ec2: true,
      idempotency_token: true

    # Provision a CIDR to a public IPv4 pool.
    #
    # For more information about IPAM, see [What is
    # IPAM?](https://docs.aws.amazon.com/vpc/latest/ipam/what-is-it-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    query_operation provision_public_ipv4_pool_cidr, "ProvisionPublicIpv4PoolCidr", ::AWS::EC2::ProvisionPublicIpv4PoolCidrRequest, ::AWS::EC2::ProvisionPublicIpv4PoolCidrResponse, ec2: true

    # Purchase the Capacity Block for use with your account. With Capacity
    # Blocks you ensure 			GPU capacity is available for machine learning
    # (ML) workloads. You must specify the ID 			of the Capacity Block
    # offering you are purchasing.
    query_operation purchase_capacity_block, "PurchaseCapacityBlock", ::AWS::EC2::PurchaseCapacityBlockRequest, ::AWS::EC2::PurchaseCapacityBlockResponse, ec2: true

    # Purchase the Capacity Block extension for use with your account. You
    # must specify the 			ID of the Capacity Block extension offering you
    # are purchasing.
    query_operation purchase_capacity_block_extension, "PurchaseCapacityBlockExtension", ::AWS::EC2::PurchaseCapacityBlockExtensionRequest, ::AWS::EC2::PurchaseCapacityBlockExtensionResponse, ec2: true

    # Purchase a reservation with configurations that match those of your
    # Dedicated Host. You must have active Dedicated Hosts in your account
    # before you purchase a reservation. This action results in the
    # specified reservation being purchased and charged to your account.
    query_operation purchase_host_reservation, "PurchaseHostReservation", ::AWS::EC2::PurchaseHostReservationRequest, ::AWS::EC2::PurchaseHostReservationResponse, ec2: true

    # Purchases a Reserved Instance for use with your account. With Reserved
    # Instances, you pay a lower hourly rate compared to On-Demand instance
    # pricing.
    #
    # Use DescribeReservedInstancesOfferings to get a list of Reserved
    # Instance offerings that match your specifications. After you've
    # purchased a Reserved Instance, you can check for your new Reserved
    # Instance with DescribeReservedInstances.
    #
    # To queue a purchase for a future date and time, specify a purchase
    # time. If you do not specify a purchase time, the default is the
    # current time.
    #
    # For more information, see [Reserved
    # Instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/concepts-on-demand-reserved-instances.html)
    # and [Sell in the Reserved Instance
    # Marketplace](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ri-market-general.html)
    # in the *Amazon EC2 User Guide*.
    query_operation purchase_reserved_instances_offering, "PurchaseReservedInstancesOffering", ::AWS::EC2::PurchaseReservedInstancesOfferingRequest, ::AWS::EC2::PurchaseReservedInstancesOfferingResponse, ec2: true

    # **Note:**
    #
    # You can no longer purchase Scheduled Instances.
    #
    # Purchases the Scheduled Instances with the specified schedule.
    #
    # Scheduled Instances enable you to purchase Amazon EC2 compute capacity
    # by the hour for a one-year term. Before you can purchase a Scheduled
    # Instance, you must call DescribeScheduledInstanceAvailability to check
    # for available schedules and obtain a purchase token. After you
    # purchase a Scheduled Instance, you must call RunScheduledInstances
    # during each scheduled time period.
    #
    # After you purchase a Scheduled Instance, you can't cancel, modify, or
    # resell your purchase.
    query_operation purchase_scheduled_instances, "PurchaseScheduledInstances", ::AWS::EC2::PurchaseScheduledInstancesRequest, ::AWS::EC2::PurchaseScheduledInstancesResponse, ec2: true,
      idempotency_token: true

    # Requests a reboot of the specified instances. This operation is
    # asynchronous; it only queues a request to reboot the specified
    # instances. The operation succeeds if the instances are valid and
    # belong to you. Requests to reboot terminated instances are ignored.
    #
    # If an instance does not cleanly shut down within a few minutes, Amazon
    # EC2 performs a hard reboot.
    #
    # For more information about troubleshooting, see [Troubleshoot an
    # unreachable
    # instance](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-console.html)
    # in the *Amazon EC2 User Guide*.
    query_operation reboot_instances, "RebootInstances", ::AWS::EC2::RebootInstancesRequest, nil, return_type: Nil, ec2: true

    # Registers an AMI. When you're creating an instance-store backed AMI,
    # registering the AMI is the final step in the creation process. For
    # more information about creating AMIs, see [Create an AMI from a
    # snapshot](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/creating-an-ami-ebs.html#creating-launching-ami-from-snapshot)
    # and [Create an instance-store backed
    # AMI](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/creating-an-ami-instance-store.html)
    # in the *Amazon EC2 User Guide*.
    #
    # If needed, you can deregister an AMI at any time. Any modifications
    # you make to an AMI backed by an instance store volume invalidates its
    # registration. If you make changes to an image, deregister the previous
    # image and register the new image.
    #
    # **Register a snapshot of a root device volume**
    #
    # You can use `RegisterImage` to create an Amazon EBS-backed Linux AMI
    # from a snapshot of a root device volume. You specify the snapshot
    # using a block device mapping. You can't set the encryption state of
    # the volume using the block device mapping. If the snapshot is
    # encrypted, or encryption by default is enabled, the root volume of an
    # instance launched from the AMI is encrypted.
    #
    # For more information, see [Create an AMI from a
    # snapshot](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/creating-an-ami-ebs.html#creating-launching-ami-from-snapshot)
    # and [Use encryption with EBS-backed
    # AMIs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/AMIEncryption.html)
    # in the *Amazon EC2 User Guide*.
    #
    # **Amazon Web Services Marketplace product codes**
    #
    # If any snapshots have Amazon Web Services Marketplace product codes,
    # they are copied to the new AMI.
    #
    # In most cases, AMIs for Windows, RedHat, SUSE, and SQL Server require
    # correct licensing information to be present on the AMI. For more
    # information, see [Understand AMI billing
    # information](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-billing-info.html)
    # in the *Amazon EC2 User Guide*. When creating an AMI from a snapshot,
    # the `RegisterImage` operation derives the correct billing information
    # from the snapshot's metadata, but this requires the appropriate
    # metadata to be present. To verify if the correct billing information
    # was applied, check the `PlatformDetails` field on the new AMI. If the
    # field is empty or doesn't match the expected operating system code
    # (for example, Windows, RedHat, SUSE, or SQL), the AMI creation was
    # unsuccessful, and you should discard the AMI and instead create the
    # AMI from an instance. For more information, see [Create an AMI from an
    # instance](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/creating-an-ami-ebs.html#how-to-create-ebs-ami)
    # in the *Amazon EC2 User Guide*.
    #
    # If you purchase a Reserved Instance to apply to an On-Demand Instance
    # that was launched from an AMI with a billing product code, make sure
    # that the Reserved Instance has the matching billing product code. If
    # you purchase a Reserved Instance without the matching billing product
    # code, the Reserved Instance is not applied to the On-Demand Instance.
    # For information about how to obtain the platform details and billing
    # information of an AMI, see [Understand AMI billing
    # information](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-billing-info.html)
    # in the *Amazon EC2 User Guide*.
    query_operation register_image, "RegisterImage", ::AWS::EC2::RegisterImageRequest, ::AWS::EC2::RegisterImageResponse, ec2: true

    # Registers a set of tag keys to include in scheduled event
    # notifications for your resources.
    #
    # To remove tags, use
    # [DeregisterInstanceEventNotificationAttributes](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DeregisterInstanceEventNotificationAttributes.html).
    query_operation register_instance_event_notification_attributes, "RegisterInstanceEventNotificationAttributes", ::AWS::EC2::RegisterInstanceEventNotificationAttributesRequest, ::AWS::EC2::RegisterInstanceEventNotificationAttributesResponse, ec2: true

    # Registers members (network interfaces) with the transit gateway
    # multicast group. A member is a network interface associated with a
    # supported EC2 instance that receives multicast traffic. For more
    # information, see [Multicast on transit
    # gateways](https://docs.aws.amazon.com/vpc/latest/tgw/tgw-multicast-overview.html)
    # in the *Amazon Web Services Transit Gateways Guide*.
    #
    # After you add the members, use
    # [SearchTransitGatewayMulticastGroups](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_SearchTransitGatewayMulticastGroups.html)
    # to verify that the members were added to the transit gateway multicast
    # group.
    query_operation register_transit_gateway_multicast_group_members, "RegisterTransitGatewayMulticastGroupMembers", ::AWS::EC2::RegisterTransitGatewayMulticastGroupMembersRequest, ::AWS::EC2::RegisterTransitGatewayMulticastGroupMembersResponse, ec2: true

    # Registers sources (network interfaces) with the specified transit
    # gateway multicast group.
    #
    # A multicast source is a network interface attached to a supported
    # instance that sends multicast traffic. For more information about
    # supported instances, see [Multicast on transit
    # gateways](https://docs.aws.amazon.com/vpc/latest/tgw/tgw-multicast-overview.html)
    # in the *Amazon Web Services Transit Gateways Guide*.
    #
    # After you add the source, use
    # [SearchTransitGatewayMulticastGroups](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_SearchTransitGatewayMulticastGroups.html)
    # to verify that the source was added to the multicast group.
    query_operation register_transit_gateway_multicast_group_sources, "RegisterTransitGatewayMulticastGroupSources", ::AWS::EC2::RegisterTransitGatewayMulticastGroupSourcesRequest, ::AWS::EC2::RegisterTransitGatewayMulticastGroupSourcesResponse, ec2: true

    # Rejects a request to assign billing of the available capacity of a
    # shared Capacity 			Reservation to your account. For more information,
    # see [Billing assignment for shared 					Amazon EC2 Capacity
    # Reservations](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/assign-billing.html).
    query_operation reject_capacity_reservation_billing_ownership, "RejectCapacityReservationBillingOwnership", ::AWS::EC2::RejectCapacityReservationBillingOwnershipRequest, ::AWS::EC2::RejectCapacityReservationBillingOwnershipResponse, ec2: true

    # Rejects a Transit Gateway attachment request for a Client VPN
    # endpoint. The Transit Gateway owner can reject the attachment request
    # to prevent the Client VPN endpoint from routing traffic through the
    # Transit Gateway.
    query_operation reject_transit_gateway_client_vpn_attachment, "RejectTransitGatewayClientVpnAttachment", ::AWS::EC2::RejectTransitGatewayClientVpnAttachmentRequest, ::AWS::EC2::RejectTransitGatewayClientVpnAttachmentResponse, ec2: true

    # Rejects a request to associate cross-account subnets with a transit
    # gateway multicast domain.
    query_operation reject_transit_gateway_multicast_domain_associations, "RejectTransitGatewayMulticastDomainAssociations", ::AWS::EC2::RejectTransitGatewayMulticastDomainAssociationsRequest, ::AWS::EC2::RejectTransitGatewayMulticastDomainAssociationsResponse, ec2: true

    # Rejects a transit gateway peering attachment request.
    query_operation reject_transit_gateway_peering_attachment, "RejectTransitGatewayPeeringAttachment", ::AWS::EC2::RejectTransitGatewayPeeringAttachmentRequest, ::AWS::EC2::RejectTransitGatewayPeeringAttachmentResponse, ec2: true

    # Rejects an SSE Connect attachment to a transit gateway. To use this
    # operation, you must have ownership of the transit gateway and must
    # have shared it with the SSE Connect owner using Amazon Web Services
    # Resource Access Manager (Amazon Web Services RAM).
    #
    # The attachment must be in the `pendingAcceptance` state. To accept the
    # attachment, use AcceptTransitGatewaySseConnectAttachment.
    query_operation reject_transit_gateway_sse_connect_attachment, "RejectTransitGatewaySseConnectAttachment", ::AWS::EC2::RejectTransitGatewaySseConnectAttachmentRequest, ::AWS::EC2::RejectTransitGatewaySseConnectAttachmentResponse, ec2: true

    # Rejects a request to attach a VPC to a transit gateway.
    #
    # The VPC attachment must be in the `pendingAcceptance` state. Use
    # DescribeTransitGatewayVpcAttachments to view your pending VPC
    # attachment requests. Use AcceptTransitGatewayVpcAttachment to accept a
    # VPC attachment request.
    query_operation reject_transit_gateway_vpc_attachment, "RejectTransitGatewayVpcAttachment", ::AWS::EC2::RejectTransitGatewayVpcAttachmentRequest, ::AWS::EC2::RejectTransitGatewayVpcAttachmentResponse, ec2: true

    # Rejects VPC endpoint connection requests to your VPC endpoint service.
    query_operation reject_vpc_endpoint_connections, "RejectVpcEndpointConnections", ::AWS::EC2::RejectVpcEndpointConnectionsRequest, ::AWS::EC2::RejectVpcEndpointConnectionsResponse, ec2: true

    # Rejects a VPC peering connection request. The VPC peering connection
    # must be in the 				`pending-acceptance` state. Use the
    # DescribeVpcPeeringConnections request 			to view your outstanding VPC
    # peering connection requests. To delete an active VPC peering
    # 			connection, or to delete a VPC peering connection request that you
    # initiated, use	DeleteVpcPeeringConnection.
    query_operation reject_vpc_peering_connection, "RejectVpcPeeringConnection", ::AWS::EC2::RejectVpcPeeringConnectionRequest, ::AWS::EC2::RejectVpcPeeringConnectionResponse, ec2: true

    # Releases the specified Elastic IP address.
    #
    # [Default VPC] Releasing an Elastic IP address automatically
    # disassociates it 				from any instance that it's associated with.
    # Alternatively, you can disassociate an Elastic IP address without
    # 				releasing it.
    #
    # [Nondefault VPC] You must disassociate the Elastic IP address
    # before you can release it. Otherwise, Amazon EC2 returns an error
    # (`InvalidIPAddress.InUse`).
    #
    # After releasing an Elastic IP address, it is released to the IP
    # address pool. Be sure to update your DNS records and any servers or
    # devices that communicate with the address. If you attempt to release
    # an Elastic IP address that you already released, you'll get an
    # `AuthFailure` error if the address is already allocated to another
    # Amazon Web Services account.
    #
    # After you release an Elastic IP address, you might be able to recover
    # it. For more information, see [Release an Elastic IP
    # address](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-instance-addressing-eips-releasing.html).
    query_operation release_address, "ReleaseAddress", ::AWS::EC2::ReleaseAddressRequest, nil, return_type: Nil, ec2: true

    # When you no longer want to use an On-Demand Dedicated Host it can be
    # released. On-Demand billing is stopped and the host goes into
    # `released` state. The host ID of Dedicated Hosts that have been
    # released can no longer be specified in another request, for example,
    # to modify the host. You must stop or terminate all instances on a host
    # before it can be released.
    #
    # When Dedicated Hosts are released, it may take some time for them to
    # stop counting toward your limit and you may receive capacity errors
    # when trying to allocate new Dedicated Hosts. Wait a few minutes and
    # then try again.
    #
    # Released hosts still appear in a DescribeHosts response.
    query_operation release_hosts, "ReleaseHosts", ::AWS::EC2::ReleaseHostsRequest, ::AWS::EC2::ReleaseHostsResponse, ec2: true

    # Release an allocation within an IPAM pool. The Region you use should
    # be the IPAM pool locale. The locale is the Amazon Web Services Region
    # where this IPAM pool is available for allocations. You can only use
    # this action to release manual allocations. To remove an allocation for
    # a resource without deleting the resource, set its monitored state to
    # false using
    # [ModifyIpamResourceCidr](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_ModifyIpamResourceCidr.html).
    # For more information, see [Release an
    # allocation](https://docs.aws.amazon.com/vpc/latest/ipam/release-alloc-ipam.html)
    # in the *Amazon VPC IPAM User Guide*.
    #
    # **Note:**
    #
    # All EC2 API actions follow an [eventual
    # consistency](https://docs.aws.amazon.com/ec2/latest/devguide/eventual-consistency.html)
    # model.
    query_operation release_ipam_pool_allocation, "ReleaseIpamPoolAllocation", ::AWS::EC2::ReleaseIpamPoolAllocationRequest, ::AWS::EC2::ReleaseIpamPoolAllocationResponse, ec2: true

    # Replaces an IAM instance profile for the specified running instance.
    # You can use this action to change the IAM instance profile that's
    # associated with an instance without having to disassociate the
    # existing IAM instance profile first.
    #
    # Use DescribeIamInstanceProfileAssociations to get the association ID.
    query_operation replace_iam_instance_profile_association, "ReplaceIamInstanceProfileAssociation", ::AWS::EC2::ReplaceIamInstanceProfileAssociationRequest, ::AWS::EC2::ReplaceIamInstanceProfileAssociationResponse, ec2: true

    # Sets or replaces the criteria for Allowed AMIs.
    #
    # The `ImageCriteria` can include up to:
    #
    # - 10 `ImageCriterion`
    #
    # **Note:**
    #
    # The Allowed AMIs feature does not restrict the AMIs owned by your
    # account. Regardless of the criteria you set, the AMIs created by your
    # account will always be discoverable and usable by users in your
    # account.
    #
    # For more information, see [Control the discovery and use of AMIs in
    # Amazon EC2 with Allowed
    # AMIs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-allowed-amis.html)
    # in *Amazon EC2 User Guide*.
    query_operation replace_image_criteria_in_allowed_images_settings, "ReplaceImageCriteriaInAllowedImagesSettings", ::AWS::EC2::ReplaceImageCriteriaInAllowedImagesSettingsRequest, ::AWS::EC2::ReplaceImageCriteriaInAllowedImagesSettingsResponse, ec2: true

    # Replaces or removes the instance type specification for an AMI. The
    # instance type specification defines which instance types are
    # compatible with the AMI.
    #
    # When you launch an instance using
    # [RunInstances](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_RunInstances.html),
    # Amazon EC2 validates the requested instance type against the AMI's
    # instance type specification. If the instance type is not compatible,
    # the request fails with an `InvalidParameterCombination` error.
    #
    # You can specify supported instance types, unsupported instance types,
    # or both. The evaluation logic is as follows:
    #
    # - No specification set – all instance types are allowed.
    # - Only `UnsupportedInstanceTypes` set – All instance types are
    #   allowed except those that match the unsupported list.
    # - `SupportedInstanceTypes` set – The instance type must match the
    #   supported list and must not match the unsupported list.
    #
    # Instance type entries support wildcard patterns using `*` (for
    # example, `t3.*` matches all t3 sizes).
    #
    # To remove an existing instance type specification, omit the
    # `InstanceTypeSpecification` parameter or set it to `null`.
    #
    # To set the instance type specification, you must be the AMI owner. You
    # cannot set an instance type specification on an AMI that is listed in
    # Amazon Web Services Marketplace, and you cannot list an AMI in Amazon
    # Web Services Marketplace if it has an instance type specification set.
    query_operation replace_image_instance_type_specification, "ReplaceImageInstanceTypeSpecification", ::AWS::EC2::ReplaceImageInstanceTypeSpecificationRequest, ::AWS::EC2::ReplaceImageInstanceTypeSpecificationResponse, ec2: true

    # Changes which network ACL a subnet is associated with. By default when
    # you create a 			subnet, it's automatically associated with the default
    # network ACL. For more 			information, see [Network
    # ACLs](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-network-acls.html)
    # in the *Amazon VPC User Guide*.
    #
    # This is an idempotent operation.
    query_operation replace_network_acl_association, "ReplaceNetworkAclAssociation", ::AWS::EC2::ReplaceNetworkAclAssociationRequest, ::AWS::EC2::ReplaceNetworkAclAssociationResponse, ec2: true

    # Replaces an entry (rule) in a network ACL. For more information, see
    # [Network
    # ACLs](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-network-acls.html)
    # in the 				*Amazon VPC User Guide*.
    query_operation replace_network_acl_entry, "ReplaceNetworkAclEntry", ::AWS::EC2::ReplaceNetworkAclEntryRequest, nil, return_type: Nil, ec2: true

    # Replaces an existing route within a route table in a VPC.
    #
    # You must specify either a destination CIDR block or a prefix list ID.
    # You must also specify exactly one of the resources from the parameter
    # list, or reset the local route to its default target.
    #
    # For more information, see [Route
    # tables](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Route_Tables.html)
    # in the *Amazon VPC User Guide*.
    query_operation replace_route, "ReplaceRoute", ::AWS::EC2::ReplaceRouteRequest, nil, return_type: Nil, ec2: true

    # Changes the route table associated with a given subnet, internet
    # gateway, or virtual private gateway in a VPC. After the operation
    # completes, the subnet or gateway uses the routes in the new route
    # table. For more information about route tables, see [Route
    # tables](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Route_Tables.html)
    # in the *Amazon VPC User Guide*.
    #
    # You can also use this operation to change which table is the main
    # route table in the VPC. Specify the main route table's association ID
    # and the route table ID of the new main route table.
    query_operation replace_route_table_association, "ReplaceRouteTableAssociation", ::AWS::EC2::ReplaceRouteTableAssociationRequest, ::AWS::EC2::ReplaceRouteTableAssociationResponse, ec2: true

    # Replaces the specified route in the specified transit gateway route
    # table.
    query_operation replace_transit_gateway_route, "ReplaceTransitGatewayRoute", ::AWS::EC2::ReplaceTransitGatewayRouteRequest, ::AWS::EC2::ReplaceTransitGatewayRouteResponse, ec2: true

    # Trigger replacement of specified VPN tunnel.
    query_operation replace_vpn_tunnel, "ReplaceVpnTunnel", ::AWS::EC2::ReplaceVpnTunnelRequest, ::AWS::EC2::ReplaceVpnTunnelResponse, ec2: true

    # Submits feedback about the status of an instance. The instance must be
    # in the `running` state. If your experience with the instance differs
    # from the instance status returned by DescribeInstanceStatus, use
    # ReportInstanceStatus to report your experience with the instance.
    # Amazon EC2 collects this information to improve the accuracy of status
    # checks.
    #
    # Use of this action does not change the value returned by
    # DescribeInstanceStatus.
    query_operation report_instance_status, "ReportInstanceStatus", ::AWS::EC2::ReportInstanceStatusRequest, nil, return_type: Nil, ec2: true

    # Creates a Spot Fleet request.
    #
    # The Spot Fleet request specifies the total target capacity and the
    # On-Demand target capacity. Amazon EC2 calculates the difference
    # between the total capacity and On-Demand capacity, and launches the
    # difference as Spot capacity.
    #
    # You can submit a single request that includes multiple launch
    # specifications that vary by instance type, AMI, Availability Zone, or
    # subnet.
    #
    # By default, the Spot Fleet requests Spot Instances in the Spot
    # Instance pool where the price per unit is the lowest. Each launch
    # specification can include its own instance weighting that reflects the
    # value of the instance type to your application workload.
    #
    # Alternatively, you can specify that the Spot Fleet distribute the
    # target capacity across the Spot pools included in its launch
    # specifications. By ensuring that the Spot Instances in your Spot Fleet
    # are in different Spot pools, you can improve the availability of your
    # fleet.
    #
    # You can specify tags for the Spot Fleet request and instances launched
    # by the fleet. You cannot tag other resource types in a Spot Fleet
    # request because only the `spot-fleet-request` and `instance` resource
    # types are supported.
    #
    # For more information, see [Spot Fleet
    # requests](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/spot-fleet-requests.html)
    # in the *Amazon EC2 User Guide*.
    #
    # **Important:**
    #
    # We strongly discourage using the RequestSpotFleet API because it is a
    # legacy API with no planned investment. For options for requesting Spot
    # Instances, see [Which is the best Spot request method to
    # use?](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/spot-best-practices.html#which-spot-request-method-to-use)
    # in the *Amazon EC2 User Guide*.
    query_operation request_spot_fleet, "RequestSpotFleet", ::AWS::EC2::RequestSpotFleetRequest, ::AWS::EC2::RequestSpotFleetResponse, ec2: true

    # Creates a Spot Instance request.
    #
    # For more information, see [Work with Spot
    # Instance](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/spot-requests.html)
    # in the *Amazon EC2 User Guide*.
    #
    # **Important:**
    #
    # We strongly discourage using the RequestSpotInstances API because it
    # is a legacy API with no planned investment. For options for requesting
    # Spot Instances, see [Which is the best Spot request method to
    # use?](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/spot-best-practices.html#which-spot-request-method-to-use)
    # in the *Amazon EC2 User Guide*.
    query_operation request_spot_instances, "RequestSpotInstances", ::AWS::EC2::RequestSpotInstancesRequest, ::AWS::EC2::RequestSpotInstancesResponse, ec2: true,
      traits: {response_contains_sensitive: true}

    # Resets the attribute of the specified IP address. For requirements,
    # see [Using reverse DNS for email
    # applications](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/elastic-ip-addresses-eip.html#Using_Elastic_Addressing_Reverse_DNS).
    query_operation reset_address_attribute, "ResetAddressAttribute", ::AWS::EC2::ResetAddressAttributeRequest, ::AWS::EC2::ResetAddressAttributeResponse, ec2: true

    # Resets the default KMS key for EBS encryption for your account in this
    # Region to the Amazon Web Services managed KMS key for EBS.
    #
    # After resetting the default KMS key to the Amazon Web Services managed
    # KMS key, you can continue to encrypt by a customer managed KMS key by
    # specifying it when you create the volume. For more information, see
    # [Amazon EBS
    # encryption](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-encryption.html)
    # in the *Amazon EBS User Guide*.
    query_operation reset_ebs_default_kms_key_id, "ResetEbsDefaultKmsKeyId", ::AWS::EC2::ResetEbsDefaultKmsKeyIdRequest, ::AWS::EC2::ResetEbsDefaultKmsKeyIdResponse, ec2: true

    # Resets the specified attribute of the specified Amazon FPGA Image
    # (AFI) to its default value. 		 You can only reset the load permission
    # attribute.
    query_operation reset_fpga_image_attribute, "ResetFpgaImageAttribute", ::AWS::EC2::ResetFpgaImageAttributeRequest, ::AWS::EC2::ResetFpgaImageAttributeResponse, ec2: true

    # Resets an attribute of an AMI to its default value.
    query_operation reset_image_attribute, "ResetImageAttribute", ::AWS::EC2::ResetImageAttributeRequest, nil, return_type: Nil, ec2: true

    # Resets an attribute of an instance to its default value. To reset the
    # `kernel` or `ramdisk`, the instance must be in a stopped state. To
    # reset the `sourceDestCheck`, the instance can be either running or
    # stopped.
    #
    # The `sourceDestCheck` attribute controls whether source/destination
    # checking is enabled. The default value is `true`, which means checking
    # is enabled. This value must be `false` for a NAT instance to perform
    # NAT. For more information, see [NAT
    # instances](https://docs.aws.amazon.com/AmazonVPC/latest/UserGuide/VPC_NAT_Instance.html)
    # in the *Amazon VPC User Guide*.
    query_operation reset_instance_attribute, "ResetInstanceAttribute", ::AWS::EC2::ResetInstanceAttributeRequest, nil, return_type: Nil, ec2: true

    # Resets a network interface attribute. You can specify only one
    # attribute at a time.
    query_operation reset_network_interface_attribute, "ResetNetworkInterfaceAttribute", ::AWS::EC2::ResetNetworkInterfaceAttributeRequest, nil, return_type: Nil, ec2: true

    # Resets an attribute of the specified security group to its default
    # value. To reset `MaxRules` and use your account-level quota for
    # inbound or outbound rules per security group, specify `maxRules` for
    # `Attribute`.
    #
    # The reset is asynchronous. To check the result, use
    # DescribeSecurityGroups. The reset fails if the security group has more
    # rules than that quota, or if a network interface that uses the
    # security group would exceed one of its security group quotas. If
    # another update is in progress, the request fails with an
    # `IncorrectState` error.
    #
    # For more information about `MaxRules` and security group quotas, see
    # [Amazon VPC
    # quotas](https://docs.aws.amazon.com/vpc/latest/userguide/amazon-vpc-limits.html#vpc-limits-security-groups)
    # in the *Amazon VPC User Guide*.
    query_operation reset_security_group_attribute, "ResetSecurityGroupAttribute", ::AWS::EC2::ResetSecurityGroupAttributeRequest, ::AWS::EC2::ResetSecurityGroupAttributeResponse, ec2: true

    # Resets permission settings for the specified snapshot.
    #
    # For more information about modifying snapshot permissions, see [Share
    # a
    # snapshot](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-modifying-snapshot-permissions.html)
    # in the *Amazon EBS User Guide*.
    query_operation reset_snapshot_attribute, "ResetSnapshotAttribute", ::AWS::EC2::ResetSnapshotAttributeRequest, nil, return_type: Nil, ec2: true

    # **Note:**
    #
    # This action is deprecated.
    #
    # Restores an Elastic IP address that was previously moved to the
    # EC2-VPC platform back to the EC2-Classic platform. You cannot move an
    # Elastic IP address that was originally allocated for use in EC2-VPC.
    # The Elastic IP address must not be associated with an instance or
    # network interface.
    query_operation restore_address_to_classic, "RestoreAddressToClassic", ::AWS::EC2::RestoreAddressToClassicRequest, ::AWS::EC2::RestoreAddressToClassicResponse, ec2: true

    # Restores an AMI from the Recycle Bin. For more information, see
    # [Recover deleted Amazon EBS snapshots and EBS-back AMIs with Recycle
    # Bin](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/recycle-bin.html)
    # in the *Amazon EC2 User Guide*.
    query_operation restore_image_from_recycle_bin, "RestoreImageFromRecycleBin", ::AWS::EC2::RestoreImageFromRecycleBinRequest, ::AWS::EC2::RestoreImageFromRecycleBinResponse, ec2: true

    # Restores the entries from a previous version of a managed prefix list
    # to a new version of the prefix list.
    query_operation restore_managed_prefix_list_version, "RestoreManagedPrefixListVersion", ::AWS::EC2::RestoreManagedPrefixListVersionRequest, ::AWS::EC2::RestoreManagedPrefixListVersionResponse, ec2: true

    # Restores a snapshot from the Recycle Bin. For more information, see
    # [Restore snapshots from the Recycle
    # Bin](https://docs.aws.amazon.com/ebs/latest/userguide/recycle-bin-working-with-snaps.html#recycle-bin-restore-snaps)
    # in the *Amazon EBS User Guide*.
    query_operation restore_snapshot_from_recycle_bin, "RestoreSnapshotFromRecycleBin", ::AWS::EC2::RestoreSnapshotFromRecycleBinRequest, ::AWS::EC2::RestoreSnapshotFromRecycleBinResponse, ec2: true

    # Restores an archived Amazon EBS snapshot for use temporarily or
    # permanently, or modifies the restore period or restore type for a
    # snapshot that was previously temporarily restored.
    #
    # For more information see [Restore an archived
    # snapshot](https://docs.aws.amazon.com/ebs/latest/userguide/working-with-snapshot-archiving.html#restore-archived-snapshot)
    # and [modify the restore period or restore type for a temporarily
    # restored
    # snapshot](https://docs.aws.amazon.com/ebs/latest/userguide/working-with-snapshot-archiving.html#modify-temp-restore-period)
    # in the *Amazon EBS User Guide*.
    query_operation restore_snapshot_tier, "RestoreSnapshotTier", ::AWS::EC2::RestoreSnapshotTierRequest, ::AWS::EC2::RestoreSnapshotTierResponse, ec2: true

    # Restores a volume from the Recycle Bin. For more information, see
    # [Restore volumes from the Recycle
    # Bin](https://docs.aws.amazon.com/ebs/latest/userguide/recycle-bin-working-with-volumes.html#recycle-bin-restore-volumes)
    # in the *Amazon EBS User Guide*.
    query_operation restore_volume_from_recycle_bin, "RestoreVolumeFromRecycleBin", ::AWS::EC2::RestoreVolumeFromRecycleBinRequest, ::AWS::EC2::RestoreVolumeFromRecycleBinResponse, ec2: true

    # Removes an ingress authorization rule from a Client VPN endpoint.
    query_operation revoke_client_vpn_ingress, "RevokeClientVpnIngress", ::AWS::EC2::RevokeClientVpnIngressRequest, ::AWS::EC2::RevokeClientVpnIngressResponse, ec2: true

    # Removes the specified outbound (egress) rules from the specified
    # security group.
    #
    # You can specify rules using either rule IDs or security group rule
    # properties. If you use rule properties, the values that you specify
    # (for example, ports) must match the existing rule's values exactly.
    # Each rule has a protocol, from and to ports, and destination (CIDR
    # range, security group, or prefix list). For the TCP and UDP protocols,
    # you must also specify the destination port or range of ports. For the
    # ICMP protocol, you must also specify the ICMP type and code. If the
    # security group rule has a description, you do not need to specify the
    # description to revoke the rule.
    #
    # For a default VPC, if the values you specify do not match the existing
    # rule's values, no error is returned, and the output describes the
    # security group rules that were not revoked.
    #
    # Amazon Web Services recommends that you describe the security group to
    # verify that the rules were removed.
    #
    # Rule changes are propagated to instances within the security group as
    # quickly as possible. However, a small delay might occur.
    query_operation revoke_security_group_egress, "RevokeSecurityGroupEgress", ::AWS::EC2::RevokeSecurityGroupEgressRequest, ::AWS::EC2::RevokeSecurityGroupEgressResponse, ec2: true

    # Removes the specified inbound (ingress) rules from a security group.
    #
    # You can specify rules using either rule IDs or security group rule
    # properties. If you use rule properties, the values that you specify
    # (for example, ports) must match the existing rule's values exactly.
    # Each rule has a protocol, from and to ports, and source (CIDR range,
    # security group, or prefix list). For the TCP and UDP protocols, you
    # must also specify the destination port or range of ports. For the ICMP
    # protocol, you must also specify the ICMP type and code. If the
    # security group rule has a description, you do not need to specify the
    # description to revoke the rule.
    #
    # For a default VPC, if the values you specify do not match the existing
    # rule's values, no error is returned, and the output describes the
    # security group rules that were not revoked.
    #
    # For a non-default VPC, if the values you specify do not match the
    # existing rule's values, an `InvalidPermission.NotFound` client error
    # is returned, and no rules are revoked.
    #
    # Amazon Web Services recommends that you describe the security group to
    # verify that the rules were removed.
    #
    # Rule changes are propagated to instances within the security group as
    # quickly as possible. However, a small delay might occur.
    query_operation revoke_security_group_ingress, "RevokeSecurityGroupIngress", ::AWS::EC2::RevokeSecurityGroupIngressRequest, ::AWS::EC2::RevokeSecurityGroupIngressResponse, ec2: true

    # Launches the specified number of instances using an AMI for which you
    # have permissions.
    #
    # You can specify a number of options, or leave the default options. The
    # following rules apply:
    #
    # - If you don't specify a subnet ID, we choose a default subnet from
    #   your default VPC for you. If you don't have a default VPC, you must
    #   specify a subnet ID in the request.
    # - All instances have a network interface with a primary private IPv4
    #   address. If you don't specify this address, we choose one from the
    #   IPv4 range of your subnet.
    # - Not all instance types support IPv6 addresses. For more information,
    #   see [Instance
    #   types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-types.html).
    # - If you don't specify a security group ID, we use the default
    #   security group for the VPC. For more information, see [Security
    #   groups](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-network-security.html).
    # - If any of the AMIs have a product code attached for which the user
    #   has not subscribed, the request fails.
    # - You can no longer launch an instance from an Amazon S3-backed AMI.
    #   The request fails with the `UnsupportedOperation` error and the
    #   following message: `Amazon S3-backed AMI ami-id can no longer be
    #   used to launch instances. Use an Amazon EBS-backed AMI instead.`
    #   Amazon EC2 returns the same error when you specify `DryRun`. This
    #   restriction applies whether you specify the AMI directly on the
    #   request or through a launch template.
    #
    # You can create a [launch
    # template](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-launch-templates.html),
    # which is a resource that contains the parameters to launch an
    # instance. When you launch an instance using RunInstances, you can
    # specify the launch template instead of specifying the launch
    # parameters.
    #
    # To ensure faster instance launches, break up large requests into
    # smaller batches. For example, create five separate launch requests for
    # 100 instances each instead of one launch request for 500 instances.
    #
    # `RunInstances` is subject to both request rate limiting and resource
    # rate limiting. For more information, see [Request
    # throttling](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-throttling.html).
    #
    # An instance is ready for you to use when it's in the `running` state.
    # You can check the state of your instance using DescribeInstances. You
    # can tag instances and EBS volumes during launch, after launch, or
    # both. For more information, see CreateTags and [Tagging your Amazon
    # EC2
    # resources](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_Tags.html).
    #
    # Linux instances have access to the public key of the key pair at boot.
    # You can use this key to provide secure access to the instance. Amazon
    # EC2 public images use this feature to provide secure access without
    # passwords. For more information, see [Key
    # pairs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-key-pairs.html).
    #
    # For troubleshooting, see [What to do if an instance immediately
    # terminates](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_InstanceStraightToTerminated.html),
    # and [Troubleshooting connecting to your
    # instance](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/TroubleshootingInstancesConnecting.html).
    query_operation run_instances, "RunInstances", ::AWS::EC2::RunInstancesRequest, ::AWS::EC2::Reservation, ec2: true,
      idempotency_token: true

    # Launches the specified Scheduled Instances.
    #
    # Before you can launch a Scheduled Instance, you must purchase it and
    # obtain an identifier using PurchaseScheduledInstances.
    #
    # You must launch a Scheduled Instance during its scheduled time period.
    # You can't stop or reboot a Scheduled Instance, but you can terminate
    # it as needed. If you terminate a Scheduled Instance before the current
    # scheduled time period ends, you can launch it again after a few
    # minutes.
    query_operation run_scheduled_instances, "RunScheduledInstances", ::AWS::EC2::RunScheduledInstancesRequest, ::AWS::EC2::RunScheduledInstancesResponse, ec2: true,
      idempotency_token: true

    # Searches for routes in the specified local gateway route table.
    query_operation search_local_gateway_routes, "SearchLocalGatewayRoutes", ::AWS::EC2::SearchLocalGatewayRoutesRequest, ::AWS::EC2::SearchLocalGatewayRoutesResponse, ec2: true

    # Searches one or more transit gateway multicast groups and returns the
    # group membership information.
    query_operation search_transit_gateway_multicast_groups, "SearchTransitGatewayMulticastGroups", ::AWS::EC2::SearchTransitGatewayMulticastGroupsRequest, ::AWS::EC2::SearchTransitGatewayMulticastGroupsResponse, ec2: true

    # Searches for routes in the specified transit gateway route table.
    query_operation search_transit_gateway_routes, "SearchTransitGatewayRoutes", ::AWS::EC2::SearchTransitGatewayRoutesRequest, ::AWS::EC2::SearchTransitGatewayRoutesResponse, ec2: true

    # Sends a diagnostic interrupt to the specified Amazon EC2 instance to
    # trigger a *kernel panic* (on Linux instances), or a *blue
    # screen*/*stop error* (on Windows instances). For instances based on
    # Intel and AMD processors, the interrupt is received as a *non-maskable
    # interrupt* (NMI).
    #
    # In general, the operating system crashes and reboots when a kernel
    # panic or stop error is triggered. The operating system can also be
    # configured to perform diagnostic tasks, such as generating a memory
    # dump file, loading a secondary kernel, or obtaining a call trace.
    #
    # Before sending a diagnostic interrupt to your instance, ensure that
    # its operating system is configured to perform the required diagnostic
    # tasks.
    #
    # For more information about configuring your operating system to
    # generate a crash dump when a kernel panic or stop error occurs, see
    # [Send a diagnostic interrupt (for advanced
    # users)](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/diagnostic-interrupt.html)
    # in the *Amazon EC2 User Guide*.
    query_operation send_diagnostic_interrupt, "SendDiagnosticInterrupt", ::AWS::EC2::SendDiagnosticInterruptRequest, nil, return_type: Nil, ec2: true

    # Generates an account status report. The report is generated
    # asynchronously, and can take several hours to complete.
    #
    # The report provides the current status of all attributes supported by
    # declarative policies for the accounts within the specified scope. The
    # scope is determined by the specified `TargetId`, which can represent
    # an individual account, or all the accounts that fall under the
    # specified organizational unit (OU) or root (the entire Amazon Web
    # Services Organization).
    #
    # The report is saved to your specified S3 bucket, using the following
    # path structure (with the capitalized placeholders representing your
    # specific values):
    #
    # `s3://AMZN-S3-DEMO-BUCKET/YOUR-OPTIONAL-S3-PREFIX/ec2_TARGETID_REPORTID_YYYYMMDDTHHMMZ.csv`
    #
    # **Prerequisites for generating a report**
    #
    # - The `StartDeclarativePoliciesReport` API can only be called by the
    #   management account or delegated administrators for the organization.
    # - An S3 bucket must be available before generating the report (you can
    #   create a new one or use an existing one), it must be in the same
    #   Region where the report generation request is made, and it must have
    #   an appropriate bucket policy. For a sample S3 policy, see *Sample
    #   Amazon S3 policy* under
    #   [Examples](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_StartDeclarativePoliciesReport.html#API_StartDeclarativePoliciesReport_Examples).
    # - Trusted access must be enabled for the service for which the
    #   declarative policy will enforce a baseline configuration. If you use
    #   the Amazon Web Services Organizations console, this is done
    #   automatically when you enable declarative policies. The API uses the
    #   following service principal to identify the EC2 service:
    #   `ec2.amazonaws.com`. For more information on how to enable trusted
    #   access with the Amazon Web Services CLI and Amazon Web Services
    #   SDKs, see [Using Organizations with other Amazon Web Services
    #   services](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
    #   in the *Amazon Web Services Organizations User Guide*.
    # - Only one report per organization can be generated at a time.
    #   Attempting to generate a report while another is in progress will
    #   result in an error.
    #
    # For more information, including the required IAM permissions to run
    # this API, see [Generating the account status report for declarative
    # policies](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative_status-report.html)
    # in the *Amazon Web Services Organizations User Guide*.
    query_operation start_declarative_policies_report, "StartDeclarativePoliciesReport", ::AWS::EC2::StartDeclarativePoliciesReportRequest, ::AWS::EC2::StartDeclarativePoliciesReportResponse, ec2: true

    # Starts an Amazon EBS-backed instance that you've previously stopped.
    #
    # Instances that use Amazon EBS volumes as their root devices can be
    # quickly stopped and started. When an instance is stopped, the compute
    # resources are released and you are not billed for instance usage.
    # However, your root partition Amazon EBS volume remains and continues
    # to persist your data, and you are charged for Amazon EBS volume usage.
    # You can restart your instance at any time. Every time you start your
    # instance, Amazon EC2 charges a one-minute minimum for instance usage,
    # and thereafter charges per second for instance usage.
    #
    # Before stopping an instance, make sure it is in a state from which it
    # can be restarted. Stopping an instance does not preserve data stored
    # in RAM.
    #
    # Performing this operation on an instance that uses an instance store
    # as its root device returns an error.
    #
    # If you attempt to start a T3 instance with `host` tenancy and the
    # `unlimited` CPU credit option, the request fails. The `unlimited` CPU
    # credit option is not supported on Dedicated Hosts. Before you start
    # the instance, either change its CPU credit option to `standard`, or
    # change its tenancy to `default` or `dedicated`.
    #
    # For more information, see [Stop and start Amazon EC2
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Stop_Start.html)
    # in the *Amazon EC2 User Guide*.
    query_operation start_instances, "StartInstances", ::AWS::EC2::StartInstancesRequest, ::AWS::EC2::StartInstancesResponse, ec2: true

    # Starts analyzing the specified Network Access Scope.
    query_operation start_network_insights_access_scope_analysis, "StartNetworkInsightsAccessScopeAnalysis", ::AWS::EC2::StartNetworkInsightsAccessScopeAnalysisRequest, ::AWS::EC2::StartNetworkInsightsAccessScopeAnalysisResponse, ec2: true,
      idempotency_token: true

    # Starts analyzing the specified path. If the path is reachable, the
    # operation returns the shortest feasible path.
    query_operation start_network_insights_analysis, "StartNetworkInsightsAnalysis", ::AWS::EC2::StartNetworkInsightsAnalysisRequest, ::AWS::EC2::StartNetworkInsightsAnalysisResponse, ec2: true,
      idempotency_token: true

    # Initiates the verification process to prove that the service provider
    # owns the private DNS name domain for the endpoint service.
    #
    # The service provider must successfully perform the verification before
    # the consumer can use the name to access the service.
    #
    # Before the service provider runs this command, they must add a record
    # to the DNS server.
    query_operation start_vpc_endpoint_service_private_dns_verification, "StartVpcEndpointServicePrivateDnsVerification", ::AWS::EC2::StartVpcEndpointServicePrivateDnsVerificationRequest, ::AWS::EC2::StartVpcEndpointServicePrivateDnsVerificationResponse, ec2: true

    # Stops an Amazon EBS-backed instance. You can restart your instance at
    # any time using the
    # [StartInstances](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_StartInstances.html)
    # API. For more information, see [Stop and start Amazon EC2
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Stop_Start.html)
    # in the *Amazon EC2 User Guide*.
    #
    # When you stop or hibernate an instance, we shut it down. By default,
    # this includes a graceful operating system (OS) shutdown. To bypass the
    # graceful shutdown, use the `skipOsShutdown` parameter; however, this
    # might risk data integrity.
    #
    # You can use the StopInstances operation together with the `Hibernate`
    # parameter to hibernate an instance if the instance is [enabled for
    # hibernation](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/enabling-hibernation.html)
    # and meets the [hibernation
    # prerequisites](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/hibernating-prerequisites.html).
    # Stopping an instance doesn't preserve data stored in RAM, while
    # hibernation does. If hibernation fails, a normal shutdown occurs. For
    # more information, see [Hibernate your Amazon EC2
    # instance](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Hibernate.html)
    # in the *Amazon EC2 User Guide*.
    #
    # If your instance appears stuck in the `stopping` state, there might be
    # an issue with the underlying host computer. You can use the
    # StopInstances operation together with the Force parameter to force
    # stop your instance. For more information, see [Troubleshoot Amazon EC2
    # instance stop
    # issues](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/TroubleshootingInstancesStopping.html)
    # in the *Amazon EC2 User Guide*.
    #
    # Stopping and hibernating an instance differs from rebooting or
    # terminating it. For example, a stopped or hibernated instance retains
    # its root volume and any data volumes, unlike terminated instances
    # where these volumes are automatically deleted. For more information
    # about the differences between stopping, hibernating, rebooting, and
    # terminating instances, see [Amazon EC2 instance state
    # changes](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-lifecycle.html)
    # in the *Amazon EC2 User Guide*.
    #
    # We don't charge for instance usage or data transfer fees when an
    # instance is stopped. However, the root volume and any data volumes
    # remain and continue to persist your data, and you're charged for
    # volume usage. Every time you start your instance, Amazon EC2 charges a
    # one-minute minimum for instance usage, followed by per-second billing.
    #
    # You can't stop or hibernate instance store-backed instances.
    query_operation stop_instances, "StopInstances", ::AWS::EC2::StopInstancesRequest, ::AWS::EC2::StopInstancesResponse, ec2: true

    # Terminates active Client VPN endpoint connections. This action can be
    # used to terminate a specific client connection, or up to five
    # connections established by a specific user.
    query_operation terminate_client_vpn_connections, "TerminateClientVpnConnections", ::AWS::EC2::TerminateClientVpnConnectionsRequest, ::AWS::EC2::TerminateClientVpnConnectionsResponse, ec2: true

    # Terminates (deletes) the specified instances. This operation is
    # [idempotent](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-idempotency.html);
    # if you terminate an instance more than once, each call succeeds.
    #
    # **Important:**
    #
    # **Terminating an instance is permanent and irreversible.**
    #
    # After you terminate an instance, you can no longer connect to it, and
    # it can't be recovered. All attached Amazon EBS volumes that are
    # configured to be deleted on termination are also permanently deleted
    # and can't be recovered. All data stored on instance store volumes is
    # permanently lost. For more information, see [How instance termination
    # works](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/how-ec2-instance-termination-works.html).
    #
    # Before you terminate an instance, ensure that you have backed up all
    # data that you need to retain after the termination to persistent
    # storage.
    #
    # If you specify multiple instances and the request fails (for example,
    # because of a single incorrect instance ID), none of the instances are
    # terminated.
    #
    # If you terminate multiple instances across multiple Availability
    # Zones, and one or more of the specified instances are enabled for
    # termination protection, the request fails with the following results:
    #
    # - The specified instances that are in the same Availability Zone as
    #   the protected instance are not terminated.
    # - The specified instances that are in different Availability Zones,
    #   where no other specified instances are protected, are successfully
    #   terminated.
    #
    # For example, say you have the following instances:
    #
    # - Instance A: `us-east-1a`; Not protected
    # - Instance B: `us-east-1a`; Not protected
    # - Instance C: `us-east-1b`; Protected
    # - Instance D: `us-east-1b`; not protected
    #
    # If you attempt to terminate all of these instances in the same
    # request, the request reports failure with the following results:
    #
    # - Instance A and Instance B are successfully terminated because none
    #   of the specified instances in `us-east-1a` are enabled for
    #   termination protection.
    # - Instance C and Instance D fail to terminate because at least one of
    #   the specified instances in `us-east-1b` (Instance C) is enabled for
    #   termination protection.
    #
    # Terminated instances remain visible after termination (for
    # approximately one hour).
    #
    # By default, Amazon EC2 deletes all EBS volumes that were attached when
    # the instance launched. Volumes attached after instance launch continue
    # running.
    #
    # By default, the TerminateInstances operation includes a graceful
    # operating system (OS) shutdown. To bypass the graceful shutdown, use
    # the `skipOsShutdown` parameter; however, this might risk data
    # integrity.
    #
    # You can stop, start, and terminate EBS-backed instances. You can only
    # terminate instance store-backed instances. What happens to an instance
    # differs if you stop or terminate it. For example, when you stop an
    # instance, the root device and any other devices attached to the
    # instance persist. When you terminate an instance, any attached EBS
    # volumes with the `DeleteOnTermination` block device mapping parameter
    # set to `true` are automatically deleted. For more information about
    # the differences between stopping and terminating instances, see
    # [Amazon EC2 instance state
    # changes](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-lifecycle.html)
    # in the *Amazon EC2 User Guide*.
    #
    # When you terminate an instance, we attempt to terminate it forcibly
    # after a short while. If your instance appears stuck in the
    # shutting-down state after a period of time, there might be an issue
    # with the underlying host computer. For more information about
    # terminating and troubleshooting terminating your instances, see
    # [Terminate Amazon EC2 instances](https://docs.aws.amazon.com/) and
    # [Troubleshooting terminating your
    # instance](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/TroubleshootingInstancesShuttingDown.html)
    # in the *Amazon EC2 User Guide*.
    query_operation terminate_instances, "TerminateInstances", ::AWS::EC2::TerminateInstancesRequest, ::AWS::EC2::TerminateInstancesResponse, ec2: true

    # Unassigns the specified IPv6 addresses or Prefix Delegation prefixes
    # from a network interface.
    query_operation unassign_ipv6_addresses, "UnassignIpv6Addresses", ::AWS::EC2::UnassignIpv6AddressesRequest, ::AWS::EC2::UnassignIpv6AddressesResponse, ec2: true

    # Unassigns the specified secondary private IP addresses or IPv4 Prefix
    # Delegation prefixes from a network interface.
    query_operation unassign_private_ip_addresses, "UnassignPrivateIpAddresses", ::AWS::EC2::UnassignPrivateIpAddressesRequest, nil, return_type: Nil, ec2: true

    # Unassigns secondary private IPv4 addresses from a private NAT gateway.
    # You cannot unassign your primary private IP. For more information, see
    # [Edit secondary IP address
    # associations](https://docs.aws.amazon.com/vpc/latest/userguide/nat-gateway-working-with.html#nat-gateway-edit-secondary)
    # in the *Amazon VPC User Guide*.
    #
    # While unassigning is in progress, you cannot assign/unassign
    # additional IP addresses while the connections are being drained. You
    # are, however, allowed to delete the NAT gateway.
    #
    # A private IP address will only be released at the end of
    # MaxDrainDurationSeconds. The private IP addresses stay associated and
    # support the existing connections, but do not support any new
    # connections (new connections are distributed across the remaining
    # assigned private IP address). After the existing connections drain
    # out, the private IP addresses are released.
    query_operation unassign_private_nat_gateway_address, "UnassignPrivateNatGatewayAddress", ::AWS::EC2::UnassignPrivateNatGatewayAddressRequest, ::AWS::EC2::UnassignPrivateNatGatewayAddressResponse, ec2: true

    # Unlocks a snapshot that is locked in governance mode or that is locked
    # in compliance mode but still in the cooling-off period. You can't
    # unlock a snapshot that is locked in compliance mode after the
    # cooling-off period has expired.
    query_operation unlock_snapshot, "UnlockSnapshot", ::AWS::EC2::UnlockSnapshotRequest, ::AWS::EC2::UnlockSnapshotResponse, ec2: true

    # Disables detailed monitoring for a running instance. For more
    # information, see [Monitoring your instances and
    # volumes](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-cloudwatch.html)
    # in the *Amazon EC2 User Guide*.
    query_operation unmonitor_instances, "UnmonitorInstances", ::AWS::EC2::UnmonitorInstancesRequest, ::AWS::EC2::UnmonitorInstancesResponse, ec2: true

    # Activates or deactivates tag keys for monitoring by EC2 Capacity
    # Manager. Activated tag keys are included as dimensions in capacity
    # metric data, enabling you to group and filter metrics by tag values.
    query_operation update_capacity_manager_monitored_tag_keys, "UpdateCapacityManagerMonitoredTagKeys", ::AWS::EC2::UpdateCapacityManagerMonitoredTagKeysRequest, ::AWS::EC2::UpdateCapacityManagerMonitoredTagKeysResponse, ec2: true,
      idempotency_token: true

    # Updates the Organizations access setting for EC2 Capacity Manager.
    # This controls whether Capacity Manager can aggregate data from all
    # accounts in your Amazon Web Services Organization or only from the
    # current account.
    query_operation update_capacity_manager_organizations_access, "UpdateCapacityManagerOrganizationsAccess", ::AWS::EC2::UpdateCapacityManagerOrganizationsAccessRequest, ::AWS::EC2::UpdateCapacityManagerOrganizationsAccessResponse, ec2: true,
      idempotency_token: true

    # Modifies the number of instances allocated to an interruptible
    # reservation, allowing you to add more capacity or reclaim capacity to
    # your source Capacity Reservation.
    query_operation update_interruptible_capacity_reservation_allocation, "UpdateInterruptibleCapacityReservationAllocation", ::AWS::EC2::UpdateInterruptibleCapacityReservationAllocationRequest, ::AWS::EC2::UpdateInterruptibleCapacityReservationAllocationResponse, ec2: true

    # Updates the description of an egress (outbound) security group rule.
    # You 			can replace an existing description, or add a description to a
    # rule that did not have one 			previously. You can remove a description
    # for a security group rule by omitting the 			description parameter in
    # the request.
    query_operation update_security_group_rule_descriptions_egress, "UpdateSecurityGroupRuleDescriptionsEgress", ::AWS::EC2::UpdateSecurityGroupRuleDescriptionsEgressRequest, ::AWS::EC2::UpdateSecurityGroupRuleDescriptionsEgressResponse, ec2: true

    # Updates the description of an ingress (inbound) security group rule.
    # You can replace an 			existing description, or add a description to a
    # rule that did not have one previously. 		 You can remove a description
    # for a security group rule by omitting the description 		 parameter in
    # the request.
    query_operation update_security_group_rule_descriptions_ingress, "UpdateSecurityGroupRuleDescriptionsIngress", ::AWS::EC2::UpdateSecurityGroupRuleDescriptionsIngressRequest, ::AWS::EC2::UpdateSecurityGroupRuleDescriptionsIngressResponse, ec2: true

    # Validates whether the specified security groups can be associated with
    # a single network interface. The operation checks Amazon Virtual
    # Private Cloud (Amazon VPC) quotas. It checks inbound or outbound rules
    # per security group and security groups per network interface. Only
    # authorized Amazon Web Services services can call this operation.
    #
    # For more information about security group quotas, see [Amazon VPC
    # quotas](https://docs.aws.amazon.com/vpc/latest/userguide/amazon-vpc-limits.html#vpc-limits-security-groups)
    # in the *Amazon VPC User Guide*.
    query_operation validate_security_group_quotas_for_interface, "ValidateSecurityGroupQuotasForInterface", ::AWS::EC2::ValidateSecurityGroupQuotasForInterfaceRequest, ::AWS::EC2::ValidateSecurityGroupQuotasForInterfaceResponse, ec2: true

    # Stops advertising an address range that is provisioned as an address
    # pool.
    #
    # You can perform this operation at most once every 10 seconds, even if
    # you specify different address ranges each time.
    #
    # It can take a few minutes before traffic to the specified addresses
    # stops routing to Amazon Web Services because of BGP propagation
    # delays.
    query_operation withdraw_byoip_cidr, "WithdrawByoipCidr", ::AWS::EC2::WithdrawByoipCidrRequest, ::AWS::EC2::WithdrawByoipCidrResponse, ec2: true

    def describe_addresses_attribute_pages(input : DescribeAddressesAttributeRequest) : ::Iterator(DescribeAddressesAttributeResponse)
      Paginators::DescribeAddressesAttribute.new(self, input)
    end

    define_kwargs_overload(:describe_addresses_attribute_pages, DescribeAddressesAttributeRequest, ::Iterator(DescribeAddressesAttributeResponse))

    def describe_addresses_attribute_each_item(input : DescribeAddressesAttributeRequest) : ::Iterator(AddressAttribute)
      describe_addresses_attribute_pages(input).flat_map do |page|
        page.addresses || ::Array(AddressAttribute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_addresses_attribute_each_item, DescribeAddressesAttributeRequest, ::Iterator(AddressAttribute))

    def describe_address_transfers_pages(input : DescribeAddressTransfersRequest) : ::Iterator(DescribeAddressTransfersResponse)
      Paginators::DescribeAddressTransfers.new(self, input)
    end

    define_kwargs_overload(:describe_address_transfers_pages, DescribeAddressTransfersRequest, ::Iterator(DescribeAddressTransfersResponse))

    def describe_address_transfers_each_item(input : DescribeAddressTransfersRequest) : ::Iterator(AddressTransfer)
      describe_address_transfers_pages(input).flat_map do |page|
        page.address_transfers || ::Array(AddressTransfer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_address_transfers_each_item, DescribeAddressTransfersRequest, ::Iterator(AddressTransfer))

    def describe_aws_network_performance_metric_subscriptions_pages(input : DescribeAwsNetworkPerformanceMetricSubscriptionsRequest) : ::Iterator(DescribeAwsNetworkPerformanceMetricSubscriptionsResponse)
      Paginators::DescribeAwsNetworkPerformanceMetricSubscriptions.new(self, input)
    end

    define_kwargs_overload(:describe_aws_network_performance_metric_subscriptions_pages, DescribeAwsNetworkPerformanceMetricSubscriptionsRequest, ::Iterator(DescribeAwsNetworkPerformanceMetricSubscriptionsResponse))

    def describe_aws_network_performance_metric_subscriptions_each_item(input : DescribeAwsNetworkPerformanceMetricSubscriptionsRequest) : ::Iterator(Subscription)
      describe_aws_network_performance_metric_subscriptions_pages(input).flat_map do |page|
        page.subscriptions || ::Array(Subscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_aws_network_performance_metric_subscriptions_each_item, DescribeAwsNetworkPerformanceMetricSubscriptionsRequest, ::Iterator(Subscription))

    def describe_byoip_cidrs_pages(input : DescribeByoipCidrsRequest) : ::Iterator(DescribeByoipCidrsResponse)
      Paginators::DescribeByoipCidrs.new(self, input)
    end

    define_kwargs_overload(:describe_byoip_cidrs_pages, DescribeByoipCidrsRequest, ::Iterator(DescribeByoipCidrsResponse))

    def describe_byoip_cidrs_each_item(input : DescribeByoipCidrsRequest) : ::Iterator(ByoipCidr)
      describe_byoip_cidrs_pages(input).flat_map do |page|
        page.byoip_cidrs || ::Array(ByoipCidr?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_byoip_cidrs_each_item, DescribeByoipCidrsRequest, ::Iterator(ByoipCidr))

    def describe_capacity_block_extension_history_pages(input : DescribeCapacityBlockExtensionHistoryRequest) : ::Iterator(DescribeCapacityBlockExtensionHistoryResponse)
      Paginators::DescribeCapacityBlockExtensionHistory.new(self, input)
    end

    define_kwargs_overload(:describe_capacity_block_extension_history_pages, DescribeCapacityBlockExtensionHistoryRequest, ::Iterator(DescribeCapacityBlockExtensionHistoryResponse))

    def describe_capacity_block_extension_history_each_item(input : DescribeCapacityBlockExtensionHistoryRequest) : ::Iterator(CapacityBlockExtension)
      describe_capacity_block_extension_history_pages(input).flat_map do |page|
        page.capacity_block_extensions || ::Array(CapacityBlockExtension?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_capacity_block_extension_history_each_item, DescribeCapacityBlockExtensionHistoryRequest, ::Iterator(CapacityBlockExtension))

    def describe_capacity_block_extension_offerings_pages(input : DescribeCapacityBlockExtensionOfferingsRequest) : ::Iterator(DescribeCapacityBlockExtensionOfferingsResponse)
      Paginators::DescribeCapacityBlockExtensionOfferings.new(self, input)
    end

    define_kwargs_overload(:describe_capacity_block_extension_offerings_pages, DescribeCapacityBlockExtensionOfferingsRequest, ::Iterator(DescribeCapacityBlockExtensionOfferingsResponse))

    def describe_capacity_block_extension_offerings_each_item(input : DescribeCapacityBlockExtensionOfferingsRequest) : ::Iterator(CapacityBlockExtensionOffering)
      describe_capacity_block_extension_offerings_pages(input).flat_map do |page|
        page.capacity_block_extension_offerings || ::Array(CapacityBlockExtensionOffering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_capacity_block_extension_offerings_each_item, DescribeCapacityBlockExtensionOfferingsRequest, ::Iterator(CapacityBlockExtensionOffering))

    def describe_capacity_block_offerings_pages(input : DescribeCapacityBlockOfferingsRequest) : ::Iterator(DescribeCapacityBlockOfferingsResponse)
      Paginators::DescribeCapacityBlockOfferings.new(self, input)
    end

    define_kwargs_overload(:describe_capacity_block_offerings_pages, DescribeCapacityBlockOfferingsRequest, ::Iterator(DescribeCapacityBlockOfferingsResponse))

    def describe_capacity_block_offerings_each_item(input : DescribeCapacityBlockOfferingsRequest) : ::Iterator(CapacityBlockOffering)
      describe_capacity_block_offerings_pages(input).flat_map do |page|
        page.capacity_block_offerings || ::Array(CapacityBlockOffering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_capacity_block_offerings_each_item, DescribeCapacityBlockOfferingsRequest, ::Iterator(CapacityBlockOffering))

    def describe_capacity_blocks_pages(input : DescribeCapacityBlocksRequest) : ::Iterator(DescribeCapacityBlocksResponse)
      Paginators::DescribeCapacityBlocks.new(self, input)
    end

    define_kwargs_overload(:describe_capacity_blocks_pages, DescribeCapacityBlocksRequest, ::Iterator(DescribeCapacityBlocksResponse))

    def describe_capacity_blocks_each_item(input : DescribeCapacityBlocksRequest) : ::Iterator(CapacityBlock)
      describe_capacity_blocks_pages(input).flat_map do |page|
        page.capacity_blocks || ::Array(CapacityBlock?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_capacity_blocks_each_item, DescribeCapacityBlocksRequest, ::Iterator(CapacityBlock))

    def describe_capacity_block_status_pages(input : DescribeCapacityBlockStatusRequest) : ::Iterator(DescribeCapacityBlockStatusResponse)
      Paginators::DescribeCapacityBlockStatus.new(self, input)
    end

    define_kwargs_overload(:describe_capacity_block_status_pages, DescribeCapacityBlockStatusRequest, ::Iterator(DescribeCapacityBlockStatusResponse))

    def describe_capacity_block_status_each_item(input : DescribeCapacityBlockStatusRequest) : ::Iterator(CapacityBlockStatus)
      describe_capacity_block_status_pages(input).flat_map do |page|
        page.capacity_block_statuses || ::Array(CapacityBlockStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_capacity_block_status_each_item, DescribeCapacityBlockStatusRequest, ::Iterator(CapacityBlockStatus))

    def describe_capacity_manager_data_exports_pages(input : DescribeCapacityManagerDataExportsRequest) : ::Iterator(DescribeCapacityManagerDataExportsResponse)
      Paginators::DescribeCapacityManagerDataExports.new(self, input)
    end

    define_kwargs_overload(:describe_capacity_manager_data_exports_pages, DescribeCapacityManagerDataExportsRequest, ::Iterator(DescribeCapacityManagerDataExportsResponse))

    def describe_capacity_manager_data_exports_each_item(input : DescribeCapacityManagerDataExportsRequest) : ::Iterator(CapacityManagerDataExportResponse)
      describe_capacity_manager_data_exports_pages(input).flat_map do |page|
        page.capacity_manager_data_exports || ::Array(CapacityManagerDataExportResponse?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_capacity_manager_data_exports_each_item, DescribeCapacityManagerDataExportsRequest, ::Iterator(CapacityManagerDataExportResponse))

    def describe_capacity_reservation_billing_requests_pages(input : DescribeCapacityReservationBillingRequestsRequest) : ::Iterator(DescribeCapacityReservationBillingRequestsResponse)
      Paginators::DescribeCapacityReservationBillingRequests.new(self, input)
    end

    define_kwargs_overload(:describe_capacity_reservation_billing_requests_pages, DescribeCapacityReservationBillingRequestsRequest, ::Iterator(DescribeCapacityReservationBillingRequestsResponse))

    def describe_capacity_reservation_billing_requests_each_item(input : DescribeCapacityReservationBillingRequestsRequest) : ::Iterator(CapacityReservationBillingRequest)
      describe_capacity_reservation_billing_requests_pages(input).flat_map do |page|
        page.capacity_reservation_billing_requests || ::Array(CapacityReservationBillingRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_capacity_reservation_billing_requests_each_item, DescribeCapacityReservationBillingRequestsRequest, ::Iterator(CapacityReservationBillingRequest))

    def describe_capacity_reservation_date_change_quotes_pages(input : DescribeCapacityReservationDateChangeQuotesRequest) : ::Iterator(DescribeCapacityReservationDateChangeQuotesResponse)
      Paginators::DescribeCapacityReservationDateChangeQuotes.new(self, input)
    end

    define_kwargs_overload(:describe_capacity_reservation_date_change_quotes_pages, DescribeCapacityReservationDateChangeQuotesRequest, ::Iterator(DescribeCapacityReservationDateChangeQuotesResponse))

    def describe_capacity_reservation_date_change_quotes_each_item(input : DescribeCapacityReservationDateChangeQuotesRequest) : ::Iterator(CapacityReservationModificationQuote)
      describe_capacity_reservation_date_change_quotes_pages(input).flat_map do |page|
        page.capacity_reservation_modification_quotes || ::Array(CapacityReservationModificationQuote?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_capacity_reservation_date_change_quotes_each_item, DescribeCapacityReservationDateChangeQuotesRequest, ::Iterator(CapacityReservationModificationQuote))

    def describe_capacity_reservation_fleets_pages(input : DescribeCapacityReservationFleetsRequest) : ::Iterator(DescribeCapacityReservationFleetsResponse)
      Paginators::DescribeCapacityReservationFleets.new(self, input)
    end

    define_kwargs_overload(:describe_capacity_reservation_fleets_pages, DescribeCapacityReservationFleetsRequest, ::Iterator(DescribeCapacityReservationFleetsResponse))

    def describe_capacity_reservation_fleets_each_item(input : DescribeCapacityReservationFleetsRequest) : ::Iterator(CapacityReservationFleet)
      describe_capacity_reservation_fleets_pages(input).flat_map do |page|
        page.capacity_reservation_fleets || ::Array(CapacityReservationFleet?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_capacity_reservation_fleets_each_item, DescribeCapacityReservationFleetsRequest, ::Iterator(CapacityReservationFleet))

    def describe_capacity_reservations_pages(input : DescribeCapacityReservationsRequest) : ::Iterator(DescribeCapacityReservationsResponse)
      Paginators::DescribeCapacityReservations.new(self, input)
    end

    define_kwargs_overload(:describe_capacity_reservations_pages, DescribeCapacityReservationsRequest, ::Iterator(DescribeCapacityReservationsResponse))

    def describe_capacity_reservations_each_item(input : DescribeCapacityReservationsRequest) : ::Iterator(CapacityReservation)
      describe_capacity_reservations_pages(input).flat_map do |page|
        page.capacity_reservations || ::Array(CapacityReservation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_capacity_reservations_each_item, DescribeCapacityReservationsRequest, ::Iterator(CapacityReservation))

    def describe_carrier_gateways_pages(input : DescribeCarrierGatewaysRequest) : ::Iterator(DescribeCarrierGatewaysResponse)
      Paginators::DescribeCarrierGateways.new(self, input)
    end

    define_kwargs_overload(:describe_carrier_gateways_pages, DescribeCarrierGatewaysRequest, ::Iterator(DescribeCarrierGatewaysResponse))

    def describe_carrier_gateways_each_item(input : DescribeCarrierGatewaysRequest) : ::Iterator(CarrierGateway)
      describe_carrier_gateways_pages(input).flat_map do |page|
        page.carrier_gateways || ::Array(CarrierGateway?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_carrier_gateways_each_item, DescribeCarrierGatewaysRequest, ::Iterator(CarrierGateway))

    def describe_classic_link_instances_pages(input : DescribeClassicLinkInstancesRequest) : ::Iterator(DescribeClassicLinkInstancesResponse)
      Paginators::DescribeClassicLinkInstances.new(self, input)
    end

    define_kwargs_overload(:describe_classic_link_instances_pages, DescribeClassicLinkInstancesRequest, ::Iterator(DescribeClassicLinkInstancesResponse))

    def describe_classic_link_instances_each_item(input : DescribeClassicLinkInstancesRequest) : ::Iterator(ClassicLinkInstance)
      describe_classic_link_instances_pages(input).flat_map do |page|
        page.instances || ::Array(ClassicLinkInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_classic_link_instances_each_item, DescribeClassicLinkInstancesRequest, ::Iterator(ClassicLinkInstance))

    def describe_client_vpn_authorization_rules_pages(input : DescribeClientVpnAuthorizationRulesRequest) : ::Iterator(DescribeClientVpnAuthorizationRulesResponse)
      Paginators::DescribeClientVpnAuthorizationRules.new(self, input)
    end

    define_kwargs_overload(:describe_client_vpn_authorization_rules_pages, DescribeClientVpnAuthorizationRulesRequest, ::Iterator(DescribeClientVpnAuthorizationRulesResponse))

    def describe_client_vpn_authorization_rules_each_item(input : DescribeClientVpnAuthorizationRulesRequest) : ::Iterator(AuthorizationRule)
      describe_client_vpn_authorization_rules_pages(input).flat_map do |page|
        page.authorization_rules || ::Array(AuthorizationRule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_client_vpn_authorization_rules_each_item, DescribeClientVpnAuthorizationRulesRequest, ::Iterator(AuthorizationRule))

    def describe_client_vpn_connections_pages(input : DescribeClientVpnConnectionsRequest) : ::Iterator(DescribeClientVpnConnectionsResponse)
      Paginators::DescribeClientVpnConnections.new(self, input)
    end

    define_kwargs_overload(:describe_client_vpn_connections_pages, DescribeClientVpnConnectionsRequest, ::Iterator(DescribeClientVpnConnectionsResponse))

    def describe_client_vpn_connections_each_item(input : DescribeClientVpnConnectionsRequest) : ::Iterator(ClientVpnConnection)
      describe_client_vpn_connections_pages(input).flat_map do |page|
        page.connections || ::Array(ClientVpnConnection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_client_vpn_connections_each_item, DescribeClientVpnConnectionsRequest, ::Iterator(ClientVpnConnection))

    def describe_client_vpn_endpoints_pages(input : DescribeClientVpnEndpointsRequest) : ::Iterator(DescribeClientVpnEndpointsResponse)
      Paginators::DescribeClientVpnEndpoints.new(self, input)
    end

    define_kwargs_overload(:describe_client_vpn_endpoints_pages, DescribeClientVpnEndpointsRequest, ::Iterator(DescribeClientVpnEndpointsResponse))

    def describe_client_vpn_endpoints_each_item(input : DescribeClientVpnEndpointsRequest) : ::Iterator(ClientVpnEndpoint)
      describe_client_vpn_endpoints_pages(input).flat_map do |page|
        page.client_vpn_endpoints || ::Array(ClientVpnEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_client_vpn_endpoints_each_item, DescribeClientVpnEndpointsRequest, ::Iterator(ClientVpnEndpoint))

    def describe_client_vpn_routes_pages(input : DescribeClientVpnRoutesRequest) : ::Iterator(DescribeClientVpnRoutesResponse)
      Paginators::DescribeClientVpnRoutes.new(self, input)
    end

    define_kwargs_overload(:describe_client_vpn_routes_pages, DescribeClientVpnRoutesRequest, ::Iterator(DescribeClientVpnRoutesResponse))

    def describe_client_vpn_routes_each_item(input : DescribeClientVpnRoutesRequest) : ::Iterator(ClientVpnRoute)
      describe_client_vpn_routes_pages(input).flat_map do |page|
        page.routes || ::Array(ClientVpnRoute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_client_vpn_routes_each_item, DescribeClientVpnRoutesRequest, ::Iterator(ClientVpnRoute))

    def describe_client_vpn_target_networks_pages(input : DescribeClientVpnTargetNetworksRequest) : ::Iterator(DescribeClientVpnTargetNetworksResponse)
      Paginators::DescribeClientVpnTargetNetworks.new(self, input)
    end

    define_kwargs_overload(:describe_client_vpn_target_networks_pages, DescribeClientVpnTargetNetworksRequest, ::Iterator(DescribeClientVpnTargetNetworksResponse))

    def describe_client_vpn_target_networks_each_item(input : DescribeClientVpnTargetNetworksRequest) : ::Iterator(TargetNetwork)
      describe_client_vpn_target_networks_pages(input).flat_map do |page|
        page.client_vpn_target_networks || ::Array(TargetNetwork?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_client_vpn_target_networks_each_item, DescribeClientVpnTargetNetworksRequest, ::Iterator(TargetNetwork))

    def describe_coip_pools_pages(input : DescribeCoipPoolsRequest) : ::Iterator(DescribeCoipPoolsResponse)
      Paginators::DescribeCoipPools.new(self, input)
    end

    define_kwargs_overload(:describe_coip_pools_pages, DescribeCoipPoolsRequest, ::Iterator(DescribeCoipPoolsResponse))

    def describe_coip_pools_each_item(input : DescribeCoipPoolsRequest) : ::Iterator(CoipPool)
      describe_coip_pools_pages(input).flat_map do |page|
        page.coip_pools || ::Array(CoipPool?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_coip_pools_each_item, DescribeCoipPoolsRequest, ::Iterator(CoipPool))

    def describe_dhcp_options_pages(input : DescribeDhcpOptionsRequest) : ::Iterator(DescribeDhcpOptionsResponse)
      Paginators::DescribeDhcpOptions.new(self, input)
    end

    define_kwargs_overload(:describe_dhcp_options_pages, DescribeDhcpOptionsRequest, ::Iterator(DescribeDhcpOptionsResponse))

    def describe_dhcp_options_each_item(input : DescribeDhcpOptionsRequest) : ::Iterator(DhcpOptions)
      describe_dhcp_options_pages(input).flat_map do |page|
        page.dhcp_options || ::Array(DhcpOptions?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_dhcp_options_each_item, DescribeDhcpOptionsRequest, ::Iterator(DhcpOptions))

    def describe_egress_only_internet_gateways_pages(input : DescribeEgressOnlyInternetGatewaysRequest) : ::Iterator(DescribeEgressOnlyInternetGatewaysResponse)
      Paginators::DescribeEgressOnlyInternetGateways.new(self, input)
    end

    define_kwargs_overload(:describe_egress_only_internet_gateways_pages, DescribeEgressOnlyInternetGatewaysRequest, ::Iterator(DescribeEgressOnlyInternetGatewaysResponse))

    def describe_egress_only_internet_gateways_each_item(input : DescribeEgressOnlyInternetGatewaysRequest) : ::Iterator(EgressOnlyInternetGateway)
      describe_egress_only_internet_gateways_pages(input).flat_map do |page|
        page.egress_only_internet_gateways || ::Array(EgressOnlyInternetGateway?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_egress_only_internet_gateways_each_item, DescribeEgressOnlyInternetGatewaysRequest, ::Iterator(EgressOnlyInternetGateway))

    def describe_export_image_tasks_pages(input : DescribeExportImageTasksRequest) : ::Iterator(DescribeExportImageTasksResponse)
      Paginators::DescribeExportImageTasks.new(self, input)
    end

    define_kwargs_overload(:describe_export_image_tasks_pages, DescribeExportImageTasksRequest, ::Iterator(DescribeExportImageTasksResponse))

    def describe_export_image_tasks_each_item(input : DescribeExportImageTasksRequest) : ::Iterator(ExportImageTask)
      describe_export_image_tasks_pages(input).flat_map do |page|
        page.export_image_tasks || ::Array(ExportImageTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_export_image_tasks_each_item, DescribeExportImageTasksRequest, ::Iterator(ExportImageTask))

    def describe_fast_launch_images_pages(input : DescribeFastLaunchImagesRequest) : ::Iterator(DescribeFastLaunchImagesResponse)
      Paginators::DescribeFastLaunchImages.new(self, input)
    end

    define_kwargs_overload(:describe_fast_launch_images_pages, DescribeFastLaunchImagesRequest, ::Iterator(DescribeFastLaunchImagesResponse))

    def describe_fast_launch_images_each_item(input : DescribeFastLaunchImagesRequest) : ::Iterator(DescribeFastLaunchImagesSuccessItem)
      describe_fast_launch_images_pages(input).flat_map do |page|
        page.fast_launch_images || ::Array(DescribeFastLaunchImagesSuccessItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_fast_launch_images_each_item, DescribeFastLaunchImagesRequest, ::Iterator(DescribeFastLaunchImagesSuccessItem))

    def describe_fast_snapshot_restores_pages(input : DescribeFastSnapshotRestoresRequest) : ::Iterator(DescribeFastSnapshotRestoresResponse)
      Paginators::DescribeFastSnapshotRestores.new(self, input)
    end

    define_kwargs_overload(:describe_fast_snapshot_restores_pages, DescribeFastSnapshotRestoresRequest, ::Iterator(DescribeFastSnapshotRestoresResponse))

    def describe_fast_snapshot_restores_each_item(input : DescribeFastSnapshotRestoresRequest) : ::Iterator(DescribeFastSnapshotRestoreSuccessItem)
      describe_fast_snapshot_restores_pages(input).flat_map do |page|
        page.fast_snapshot_restores || ::Array(DescribeFastSnapshotRestoreSuccessItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_fast_snapshot_restores_each_item, DescribeFastSnapshotRestoresRequest, ::Iterator(DescribeFastSnapshotRestoreSuccessItem))

    def describe_fleets_pages(input : DescribeFleetsRequest) : ::Iterator(DescribeFleetsResponse)
      Paginators::DescribeFleets.new(self, input)
    end

    define_kwargs_overload(:describe_fleets_pages, DescribeFleetsRequest, ::Iterator(DescribeFleetsResponse))

    def describe_fleets_each_item(input : DescribeFleetsRequest) : ::Iterator(FleetData)
      describe_fleets_pages(input).flat_map do |page|
        page.fleets || ::Array(FleetData?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_fleets_each_item, DescribeFleetsRequest, ::Iterator(FleetData))

    def describe_flow_logs_pages(input : DescribeFlowLogsRequest) : ::Iterator(DescribeFlowLogsResponse)
      Paginators::DescribeFlowLogs.new(self, input)
    end

    define_kwargs_overload(:describe_flow_logs_pages, DescribeFlowLogsRequest, ::Iterator(DescribeFlowLogsResponse))

    def describe_flow_logs_each_item(input : DescribeFlowLogsRequest) : ::Iterator(FlowLog)
      describe_flow_logs_pages(input).flat_map do |page|
        page.flow_logs || ::Array(FlowLog?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_flow_logs_each_item, DescribeFlowLogsRequest, ::Iterator(FlowLog))

    def describe_fpga_images_pages(input : DescribeFpgaImagesRequest) : ::Iterator(DescribeFpgaImagesResponse)
      Paginators::DescribeFpgaImages.new(self, input)
    end

    define_kwargs_overload(:describe_fpga_images_pages, DescribeFpgaImagesRequest, ::Iterator(DescribeFpgaImagesResponse))

    def describe_fpga_images_each_item(input : DescribeFpgaImagesRequest) : ::Iterator(FpgaImage)
      describe_fpga_images_pages(input).flat_map do |page|
        page.fpga_images || ::Array(FpgaImage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_fpga_images_each_item, DescribeFpgaImagesRequest, ::Iterator(FpgaImage))

    def describe_host_reservation_offerings_pages(input : DescribeHostReservationOfferingsRequest) : ::Iterator(DescribeHostReservationOfferingsResponse)
      Paginators::DescribeHostReservationOfferings.new(self, input)
    end

    define_kwargs_overload(:describe_host_reservation_offerings_pages, DescribeHostReservationOfferingsRequest, ::Iterator(DescribeHostReservationOfferingsResponse))

    def describe_host_reservation_offerings_each_item(input : DescribeHostReservationOfferingsRequest) : ::Iterator(HostOffering)
      describe_host_reservation_offerings_pages(input).flat_map do |page|
        page.offering_set || ::Array(HostOffering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_host_reservation_offerings_each_item, DescribeHostReservationOfferingsRequest, ::Iterator(HostOffering))

    def describe_host_reservations_pages(input : DescribeHostReservationsRequest) : ::Iterator(DescribeHostReservationsResponse)
      Paginators::DescribeHostReservations.new(self, input)
    end

    define_kwargs_overload(:describe_host_reservations_pages, DescribeHostReservationsRequest, ::Iterator(DescribeHostReservationsResponse))

    def describe_host_reservations_each_item(input : DescribeHostReservationsRequest) : ::Iterator(HostReservation)
      describe_host_reservations_pages(input).flat_map do |page|
        page.host_reservation_set || ::Array(HostReservation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_host_reservations_each_item, DescribeHostReservationsRequest, ::Iterator(HostReservation))

    def describe_hosts_pages(input : DescribeHostsRequest) : ::Iterator(DescribeHostsResponse)
      Paginators::DescribeHosts.new(self, input)
    end

    define_kwargs_overload(:describe_hosts_pages, DescribeHostsRequest, ::Iterator(DescribeHostsResponse))

    def describe_hosts_each_item(input : DescribeHostsRequest) : ::Iterator(Host)
      describe_hosts_pages(input).flat_map do |page|
        page.hosts || ::Array(Host?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_hosts_each_item, DescribeHostsRequest, ::Iterator(Host))

    def describe_iam_instance_profile_associations_pages(input : DescribeIamInstanceProfileAssociationsRequest) : ::Iterator(DescribeIamInstanceProfileAssociationsResponse)
      Paginators::DescribeIamInstanceProfileAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_iam_instance_profile_associations_pages, DescribeIamInstanceProfileAssociationsRequest, ::Iterator(DescribeIamInstanceProfileAssociationsResponse))

    def describe_iam_instance_profile_associations_each_item(input : DescribeIamInstanceProfileAssociationsRequest) : ::Iterator(IamInstanceProfileAssociation)
      describe_iam_instance_profile_associations_pages(input).flat_map do |page|
        page.iam_instance_profile_associations || ::Array(IamInstanceProfileAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_iam_instance_profile_associations_each_item, DescribeIamInstanceProfileAssociationsRequest, ::Iterator(IamInstanceProfileAssociation))

    def describe_image_references_pages(input : DescribeImageReferencesRequest) : ::Iterator(DescribeImageReferencesResponse)
      Paginators::DescribeImageReferences.new(self, input)
    end

    define_kwargs_overload(:describe_image_references_pages, DescribeImageReferencesRequest, ::Iterator(DescribeImageReferencesResponse))

    def describe_image_references_each_item(input : DescribeImageReferencesRequest) : ::Iterator(ImageReference)
      describe_image_references_pages(input).flat_map do |page|
        page.image_references || ::Array(ImageReference?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_image_references_each_item, DescribeImageReferencesRequest, ::Iterator(ImageReference))

    def describe_images_pages(input : DescribeImagesRequest) : ::Iterator(DescribeImagesResponse)
      Paginators::DescribeImages.new(self, input)
    end

    define_kwargs_overload(:describe_images_pages, DescribeImagesRequest, ::Iterator(DescribeImagesResponse))

    def describe_images_each_item(input : DescribeImagesRequest) : ::Iterator(Image)
      describe_images_pages(input).flat_map do |page|
        page.images || ::Array(Image?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_images_each_item, DescribeImagesRequest, ::Iterator(Image))

    def describe_image_usage_report_entries_pages(input : DescribeImageUsageReportEntriesRequest) : ::Iterator(DescribeImageUsageReportEntriesResponse)
      Paginators::DescribeImageUsageReportEntries.new(self, input)
    end

    define_kwargs_overload(:describe_image_usage_report_entries_pages, DescribeImageUsageReportEntriesRequest, ::Iterator(DescribeImageUsageReportEntriesResponse))

    def describe_image_usage_report_entries_each_item(input : DescribeImageUsageReportEntriesRequest) : ::Iterator(ImageUsageReportEntry)
      describe_image_usage_report_entries_pages(input).flat_map do |page|
        page.image_usage_report_entries || ::Array(ImageUsageReportEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_image_usage_report_entries_each_item, DescribeImageUsageReportEntriesRequest, ::Iterator(ImageUsageReportEntry))

    def describe_image_usage_reports_pages(input : DescribeImageUsageReportsRequest) : ::Iterator(DescribeImageUsageReportsResponse)
      Paginators::DescribeImageUsageReports.new(self, input)
    end

    define_kwargs_overload(:describe_image_usage_reports_pages, DescribeImageUsageReportsRequest, ::Iterator(DescribeImageUsageReportsResponse))

    def describe_image_usage_reports_each_item(input : DescribeImageUsageReportsRequest) : ::Iterator(ImageUsageReport)
      describe_image_usage_reports_pages(input).flat_map do |page|
        page.image_usage_reports || ::Array(ImageUsageReport?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_image_usage_reports_each_item, DescribeImageUsageReportsRequest, ::Iterator(ImageUsageReport))

    def describe_import_image_tasks_pages(input : DescribeImportImageTasksRequest) : ::Iterator(DescribeImportImageTasksResponse)
      Paginators::DescribeImportImageTasks.new(self, input)
    end

    define_kwargs_overload(:describe_import_image_tasks_pages, DescribeImportImageTasksRequest, ::Iterator(DescribeImportImageTasksResponse))

    def describe_import_image_tasks_each_item(input : DescribeImportImageTasksRequest) : ::Iterator(ImportImageTask)
      describe_import_image_tasks_pages(input).flat_map do |page|
        page.import_image_tasks || ::Array(ImportImageTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_import_image_tasks_each_item, DescribeImportImageTasksRequest, ::Iterator(ImportImageTask))

    def describe_import_snapshot_tasks_pages(input : DescribeImportSnapshotTasksRequest) : ::Iterator(DescribeImportSnapshotTasksResponse)
      Paginators::DescribeImportSnapshotTasks.new(self, input)
    end

    define_kwargs_overload(:describe_import_snapshot_tasks_pages, DescribeImportSnapshotTasksRequest, ::Iterator(DescribeImportSnapshotTasksResponse))

    def describe_import_snapshot_tasks_each_item(input : DescribeImportSnapshotTasksRequest) : ::Iterator(ImportSnapshotTask)
      describe_import_snapshot_tasks_pages(input).flat_map do |page|
        page.import_snapshot_tasks || ::Array(ImportSnapshotTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_import_snapshot_tasks_each_item, DescribeImportSnapshotTasksRequest, ::Iterator(ImportSnapshotTask))

    def describe_instance_connect_endpoints_pages(input : DescribeInstanceConnectEndpointsRequest) : ::Iterator(DescribeInstanceConnectEndpointsResponse)
      Paginators::DescribeInstanceConnectEndpoints.new(self, input)
    end

    define_kwargs_overload(:describe_instance_connect_endpoints_pages, DescribeInstanceConnectEndpointsRequest, ::Iterator(DescribeInstanceConnectEndpointsResponse))

    def describe_instance_connect_endpoints_each_item(input : DescribeInstanceConnectEndpointsRequest) : ::Iterator(Ec2InstanceConnectEndpoint)
      describe_instance_connect_endpoints_pages(input).flat_map do |page|
        page.instance_connect_endpoints || ::Array(Ec2InstanceConnectEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_connect_endpoints_each_item, DescribeInstanceConnectEndpointsRequest, ::Iterator(Ec2InstanceConnectEndpoint))

    def describe_instance_credit_specifications_pages(input : DescribeInstanceCreditSpecificationsRequest) : ::Iterator(DescribeInstanceCreditSpecificationsResponse)
      Paginators::DescribeInstanceCreditSpecifications.new(self, input)
    end

    define_kwargs_overload(:describe_instance_credit_specifications_pages, DescribeInstanceCreditSpecificationsRequest, ::Iterator(DescribeInstanceCreditSpecificationsResponse))

    def describe_instance_credit_specifications_each_item(input : DescribeInstanceCreditSpecificationsRequest) : ::Iterator(InstanceCreditSpecification)
      describe_instance_credit_specifications_pages(input).flat_map do |page|
        page.instance_credit_specifications || ::Array(InstanceCreditSpecification?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_credit_specifications_each_item, DescribeInstanceCreditSpecificationsRequest, ::Iterator(InstanceCreditSpecification))

    def describe_instance_event_windows_pages(input : DescribeInstanceEventWindowsRequest) : ::Iterator(DescribeInstanceEventWindowsResponse)
      Paginators::DescribeInstanceEventWindows.new(self, input)
    end

    define_kwargs_overload(:describe_instance_event_windows_pages, DescribeInstanceEventWindowsRequest, ::Iterator(DescribeInstanceEventWindowsResponse))

    def describe_instance_event_windows_each_item(input : DescribeInstanceEventWindowsRequest) : ::Iterator(InstanceEventWindow)
      describe_instance_event_windows_pages(input).flat_map do |page|
        page.instance_event_windows || ::Array(InstanceEventWindow?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_event_windows_each_item, DescribeInstanceEventWindowsRequest, ::Iterator(InstanceEventWindow))

    def describe_instance_image_metadata_pages(input : DescribeInstanceImageMetadataRequest) : ::Iterator(DescribeInstanceImageMetadataResponse)
      Paginators::DescribeInstanceImageMetadata.new(self, input)
    end

    define_kwargs_overload(:describe_instance_image_metadata_pages, DescribeInstanceImageMetadataRequest, ::Iterator(DescribeInstanceImageMetadataResponse))

    def describe_instance_image_metadata_each_item(input : DescribeInstanceImageMetadataRequest) : ::Iterator(InstanceImageMetadata)
      describe_instance_image_metadata_pages(input).flat_map do |page|
        page.instance_image_metadata || ::Array(InstanceImageMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_image_metadata_each_item, DescribeInstanceImageMetadataRequest, ::Iterator(InstanceImageMetadata))

    def describe_instances_pages(input : DescribeInstancesRequest) : ::Iterator(DescribeInstancesResponse)
      Paginators::DescribeInstances.new(self, input)
    end

    define_kwargs_overload(:describe_instances_pages, DescribeInstancesRequest, ::Iterator(DescribeInstancesResponse))

    def describe_instances_each_item(input : DescribeInstancesRequest) : ::Iterator(Reservation)
      describe_instances_pages(input).flat_map do |page|
        page.reservations || ::Array(Reservation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instances_each_item, DescribeInstancesRequest, ::Iterator(Reservation))

    def describe_instance_status_pages(input : DescribeInstanceStatusRequest) : ::Iterator(DescribeInstanceStatusResponse)
      Paginators::DescribeInstanceStatus.new(self, input)
    end

    define_kwargs_overload(:describe_instance_status_pages, DescribeInstanceStatusRequest, ::Iterator(DescribeInstanceStatusResponse))

    def describe_instance_status_each_item(input : DescribeInstanceStatusRequest) : ::Iterator(InstanceStatus)
      describe_instance_status_pages(input).flat_map do |page|
        page.instance_statuses || ::Array(InstanceStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_status_each_item, DescribeInstanceStatusRequest, ::Iterator(InstanceStatus))

    def describe_instance_topology_pages(input : DescribeInstanceTopologyRequest) : ::Iterator(DescribeInstanceTopologyResponse)
      Paginators::DescribeInstanceTopology.new(self, input)
    end

    define_kwargs_overload(:describe_instance_topology_pages, DescribeInstanceTopologyRequest, ::Iterator(DescribeInstanceTopologyResponse))

    def describe_instance_topology_each_item(input : DescribeInstanceTopologyRequest) : ::Iterator(InstanceTopology)
      describe_instance_topology_pages(input).flat_map do |page|
        page.instances || ::Array(InstanceTopology?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_topology_each_item, DescribeInstanceTopologyRequest, ::Iterator(InstanceTopology))

    def describe_instance_type_offerings_pages(input : DescribeInstanceTypeOfferingsRequest) : ::Iterator(DescribeInstanceTypeOfferingsResponse)
      Paginators::DescribeInstanceTypeOfferings.new(self, input)
    end

    define_kwargs_overload(:describe_instance_type_offerings_pages, DescribeInstanceTypeOfferingsRequest, ::Iterator(DescribeInstanceTypeOfferingsResponse))

    def describe_instance_type_offerings_each_item(input : DescribeInstanceTypeOfferingsRequest) : ::Iterator(InstanceTypeOffering)
      describe_instance_type_offerings_pages(input).flat_map do |page|
        page.instance_type_offerings || ::Array(InstanceTypeOffering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_type_offerings_each_item, DescribeInstanceTypeOfferingsRequest, ::Iterator(InstanceTypeOffering))

    def describe_instance_types_pages(input : DescribeInstanceTypesRequest) : ::Iterator(DescribeInstanceTypesResponse)
      Paginators::DescribeInstanceTypes.new(self, input)
    end

    define_kwargs_overload(:describe_instance_types_pages, DescribeInstanceTypesRequest, ::Iterator(DescribeInstanceTypesResponse))

    def describe_instance_types_each_item(input : DescribeInstanceTypesRequest) : ::Iterator(InstanceTypeInfo)
      describe_instance_types_pages(input).flat_map do |page|
        page.instance_types || ::Array(InstanceTypeInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_types_each_item, DescribeInstanceTypesRequest, ::Iterator(InstanceTypeInfo))

    def describe_internet_gateways_pages(input : DescribeInternetGatewaysRequest) : ::Iterator(DescribeInternetGatewaysResponse)
      Paginators::DescribeInternetGateways.new(self, input)
    end

    define_kwargs_overload(:describe_internet_gateways_pages, DescribeInternetGatewaysRequest, ::Iterator(DescribeInternetGatewaysResponse))

    def describe_internet_gateways_each_item(input : DescribeInternetGatewaysRequest) : ::Iterator(InternetGateway)
      describe_internet_gateways_pages(input).flat_map do |page|
        page.internet_gateways || ::Array(InternetGateway?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_internet_gateways_each_item, DescribeInternetGatewaysRequest, ::Iterator(InternetGateway))

    def describe_ipam_pool_allocations_pages(input : DescribeIpamPoolAllocationsRequest) : ::Iterator(DescribeIpamPoolAllocationsResponse)
      Paginators::DescribeIpamPoolAllocations.new(self, input)
    end

    define_kwargs_overload(:describe_ipam_pool_allocations_pages, DescribeIpamPoolAllocationsRequest, ::Iterator(DescribeIpamPoolAllocationsResponse))

    def describe_ipam_pool_allocations_each_item(input : DescribeIpamPoolAllocationsRequest) : ::Iterator(IpamPoolAllocation)
      describe_ipam_pool_allocations_pages(input).flat_map do |page|
        page.ipam_pool_allocations || ::Array(IpamPoolAllocation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_ipam_pool_allocations_each_item, DescribeIpamPoolAllocationsRequest, ::Iterator(IpamPoolAllocation))

    def describe_ipam_pools_pages(input : DescribeIpamPoolsRequest) : ::Iterator(DescribeIpamPoolsResponse)
      Paginators::DescribeIpamPools.new(self, input)
    end

    define_kwargs_overload(:describe_ipam_pools_pages, DescribeIpamPoolsRequest, ::Iterator(DescribeIpamPoolsResponse))

    def describe_ipam_pools_each_item(input : DescribeIpamPoolsRequest) : ::Iterator(IpamPool)
      describe_ipam_pools_pages(input).flat_map do |page|
        page.ipam_pools || ::Array(IpamPool?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_ipam_pools_each_item, DescribeIpamPoolsRequest, ::Iterator(IpamPool))

    def describe_ipam_prefix_list_resolvers_pages(input : DescribeIpamPrefixListResolversRequest) : ::Iterator(DescribeIpamPrefixListResolversResponse)
      Paginators::DescribeIpamPrefixListResolvers.new(self, input)
    end

    define_kwargs_overload(:describe_ipam_prefix_list_resolvers_pages, DescribeIpamPrefixListResolversRequest, ::Iterator(DescribeIpamPrefixListResolversResponse))

    def describe_ipam_prefix_list_resolvers_each_item(input : DescribeIpamPrefixListResolversRequest) : ::Iterator(IpamPrefixListResolver)
      describe_ipam_prefix_list_resolvers_pages(input).flat_map do |page|
        page.ipam_prefix_list_resolvers || ::Array(IpamPrefixListResolver?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_ipam_prefix_list_resolvers_each_item, DescribeIpamPrefixListResolversRequest, ::Iterator(IpamPrefixListResolver))

    def describe_ipam_prefix_list_resolver_targets_pages(input : DescribeIpamPrefixListResolverTargetsRequest) : ::Iterator(DescribeIpamPrefixListResolverTargetsResponse)
      Paginators::DescribeIpamPrefixListResolverTargets.new(self, input)
    end

    define_kwargs_overload(:describe_ipam_prefix_list_resolver_targets_pages, DescribeIpamPrefixListResolverTargetsRequest, ::Iterator(DescribeIpamPrefixListResolverTargetsResponse))

    def describe_ipam_prefix_list_resolver_targets_each_item(input : DescribeIpamPrefixListResolverTargetsRequest) : ::Iterator(IpamPrefixListResolverTarget)
      describe_ipam_prefix_list_resolver_targets_pages(input).flat_map do |page|
        page.ipam_prefix_list_resolver_targets || ::Array(IpamPrefixListResolverTarget?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_ipam_prefix_list_resolver_targets_each_item, DescribeIpamPrefixListResolverTargetsRequest, ::Iterator(IpamPrefixListResolverTarget))

    def describe_ipam_resource_discoveries_pages(input : DescribeIpamResourceDiscoveriesRequest) : ::Iterator(DescribeIpamResourceDiscoveriesResponse)
      Paginators::DescribeIpamResourceDiscoveries.new(self, input)
    end

    define_kwargs_overload(:describe_ipam_resource_discoveries_pages, DescribeIpamResourceDiscoveriesRequest, ::Iterator(DescribeIpamResourceDiscoveriesResponse))

    def describe_ipam_resource_discoveries_each_item(input : DescribeIpamResourceDiscoveriesRequest) : ::Iterator(IpamResourceDiscovery)
      describe_ipam_resource_discoveries_pages(input).flat_map do |page|
        page.ipam_resource_discoveries || ::Array(IpamResourceDiscovery?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_ipam_resource_discoveries_each_item, DescribeIpamResourceDiscoveriesRequest, ::Iterator(IpamResourceDiscovery))

    def describe_ipam_resource_discovery_associations_pages(input : DescribeIpamResourceDiscoveryAssociationsRequest) : ::Iterator(DescribeIpamResourceDiscoveryAssociationsResponse)
      Paginators::DescribeIpamResourceDiscoveryAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_ipam_resource_discovery_associations_pages, DescribeIpamResourceDiscoveryAssociationsRequest, ::Iterator(DescribeIpamResourceDiscoveryAssociationsResponse))

    def describe_ipam_resource_discovery_associations_each_item(input : DescribeIpamResourceDiscoveryAssociationsRequest) : ::Iterator(IpamResourceDiscoveryAssociation)
      describe_ipam_resource_discovery_associations_pages(input).flat_map do |page|
        page.ipam_resource_discovery_associations || ::Array(IpamResourceDiscoveryAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_ipam_resource_discovery_associations_each_item, DescribeIpamResourceDiscoveryAssociationsRequest, ::Iterator(IpamResourceDiscoveryAssociation))

    def describe_ipams_pages(input : DescribeIpamsRequest) : ::Iterator(DescribeIpamsResponse)
      Paginators::DescribeIpams.new(self, input)
    end

    define_kwargs_overload(:describe_ipams_pages, DescribeIpamsRequest, ::Iterator(DescribeIpamsResponse))

    def describe_ipams_each_item(input : DescribeIpamsRequest) : ::Iterator(Ipam)
      describe_ipams_pages(input).flat_map do |page|
        page.ipams || ::Array(Ipam?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_ipams_each_item, DescribeIpamsRequest, ::Iterator(Ipam))

    def describe_ipam_scopes_pages(input : DescribeIpamScopesRequest) : ::Iterator(DescribeIpamScopesResponse)
      Paginators::DescribeIpamScopes.new(self, input)
    end

    define_kwargs_overload(:describe_ipam_scopes_pages, DescribeIpamScopesRequest, ::Iterator(DescribeIpamScopesResponse))

    def describe_ipam_scopes_each_item(input : DescribeIpamScopesRequest) : ::Iterator(IpamScope)
      describe_ipam_scopes_pages(input).flat_map do |page|
        page.ipam_scopes || ::Array(IpamScope?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_ipam_scopes_each_item, DescribeIpamScopesRequest, ::Iterator(IpamScope))

    def describe_ipv6_pools_pages(input : DescribeIpv6PoolsRequest) : ::Iterator(DescribeIpv6PoolsResponse)
      Paginators::DescribeIpv6Pools.new(self, input)
    end

    define_kwargs_overload(:describe_ipv6_pools_pages, DescribeIpv6PoolsRequest, ::Iterator(DescribeIpv6PoolsResponse))

    def describe_ipv6_pools_each_item(input : DescribeIpv6PoolsRequest) : ::Iterator(Ipv6Pool)
      describe_ipv6_pools_pages(input).flat_map do |page|
        page.ipv6_pools || ::Array(Ipv6Pool?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_ipv6_pools_each_item, DescribeIpv6PoolsRequest, ::Iterator(Ipv6Pool))

    def describe_launch_templates_pages(input : DescribeLaunchTemplatesRequest) : ::Iterator(DescribeLaunchTemplatesResponse)
      Paginators::DescribeLaunchTemplates.new(self, input)
    end

    define_kwargs_overload(:describe_launch_templates_pages, DescribeLaunchTemplatesRequest, ::Iterator(DescribeLaunchTemplatesResponse))

    def describe_launch_templates_each_item(input : DescribeLaunchTemplatesRequest) : ::Iterator(LaunchTemplate)
      describe_launch_templates_pages(input).flat_map do |page|
        page.launch_templates || ::Array(LaunchTemplate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_launch_templates_each_item, DescribeLaunchTemplatesRequest, ::Iterator(LaunchTemplate))

    def describe_launch_template_versions_pages(input : DescribeLaunchTemplateVersionsRequest) : ::Iterator(DescribeLaunchTemplateVersionsResponse)
      Paginators::DescribeLaunchTemplateVersions.new(self, input)
    end

    define_kwargs_overload(:describe_launch_template_versions_pages, DescribeLaunchTemplateVersionsRequest, ::Iterator(DescribeLaunchTemplateVersionsResponse))

    def describe_launch_template_versions_each_item(input : DescribeLaunchTemplateVersionsRequest) : ::Iterator(LaunchTemplateVersion)
      describe_launch_template_versions_pages(input).flat_map do |page|
        page.launch_template_versions || ::Array(LaunchTemplateVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_launch_template_versions_each_item, DescribeLaunchTemplateVersionsRequest, ::Iterator(LaunchTemplateVersion))

    def describe_local_gateway_route_tables_pages(input : DescribeLocalGatewayRouteTablesRequest) : ::Iterator(DescribeLocalGatewayRouteTablesResponse)
      Paginators::DescribeLocalGatewayRouteTables.new(self, input)
    end

    define_kwargs_overload(:describe_local_gateway_route_tables_pages, DescribeLocalGatewayRouteTablesRequest, ::Iterator(DescribeLocalGatewayRouteTablesResponse))

    def describe_local_gateway_route_tables_each_item(input : DescribeLocalGatewayRouteTablesRequest) : ::Iterator(LocalGatewayRouteTable)
      describe_local_gateway_route_tables_pages(input).flat_map do |page|
        page.local_gateway_route_tables || ::Array(LocalGatewayRouteTable?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_local_gateway_route_tables_each_item, DescribeLocalGatewayRouteTablesRequest, ::Iterator(LocalGatewayRouteTable))

    def describe_local_gateway_route_table_virtual_interface_group_associations_pages(input : DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociationsRequest) : ::Iterator(DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociationsResponse)
      Paginators::DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_local_gateway_route_table_virtual_interface_group_associations_pages, DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociationsRequest, ::Iterator(DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociationsResponse))

    def describe_local_gateway_route_table_virtual_interface_group_associations_each_item(input : DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociationsRequest) : ::Iterator(LocalGatewayRouteTableVirtualInterfaceGroupAssociation)
      describe_local_gateway_route_table_virtual_interface_group_associations_pages(input).flat_map do |page|
        page.local_gateway_route_table_virtual_interface_group_associations || ::Array(LocalGatewayRouteTableVirtualInterfaceGroupAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_local_gateway_route_table_virtual_interface_group_associations_each_item, DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociationsRequest, ::Iterator(LocalGatewayRouteTableVirtualInterfaceGroupAssociation))

    def describe_local_gateway_route_table_vpc_associations_pages(input : DescribeLocalGatewayRouteTableVpcAssociationsRequest) : ::Iterator(DescribeLocalGatewayRouteTableVpcAssociationsResponse)
      Paginators::DescribeLocalGatewayRouteTableVpcAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_local_gateway_route_table_vpc_associations_pages, DescribeLocalGatewayRouteTableVpcAssociationsRequest, ::Iterator(DescribeLocalGatewayRouteTableVpcAssociationsResponse))

    def describe_local_gateway_route_table_vpc_associations_each_item(input : DescribeLocalGatewayRouteTableVpcAssociationsRequest) : ::Iterator(LocalGatewayRouteTableVpcAssociation)
      describe_local_gateway_route_table_vpc_associations_pages(input).flat_map do |page|
        page.local_gateway_route_table_vpc_associations || ::Array(LocalGatewayRouteTableVpcAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_local_gateway_route_table_vpc_associations_each_item, DescribeLocalGatewayRouteTableVpcAssociationsRequest, ::Iterator(LocalGatewayRouteTableVpcAssociation))

    def describe_local_gateways_pages(input : DescribeLocalGatewaysRequest) : ::Iterator(DescribeLocalGatewaysResponse)
      Paginators::DescribeLocalGateways.new(self, input)
    end

    define_kwargs_overload(:describe_local_gateways_pages, DescribeLocalGatewaysRequest, ::Iterator(DescribeLocalGatewaysResponse))

    def describe_local_gateways_each_item(input : DescribeLocalGatewaysRequest) : ::Iterator(LocalGateway)
      describe_local_gateways_pages(input).flat_map do |page|
        page.local_gateways || ::Array(LocalGateway?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_local_gateways_each_item, DescribeLocalGatewaysRequest, ::Iterator(LocalGateway))

    def describe_local_gateway_virtual_interface_groups_pages(input : DescribeLocalGatewayVirtualInterfaceGroupsRequest) : ::Iterator(DescribeLocalGatewayVirtualInterfaceGroupsResponse)
      Paginators::DescribeLocalGatewayVirtualInterfaceGroups.new(self, input)
    end

    define_kwargs_overload(:describe_local_gateway_virtual_interface_groups_pages, DescribeLocalGatewayVirtualInterfaceGroupsRequest, ::Iterator(DescribeLocalGatewayVirtualInterfaceGroupsResponse))

    def describe_local_gateway_virtual_interface_groups_each_item(input : DescribeLocalGatewayVirtualInterfaceGroupsRequest) : ::Iterator(LocalGatewayVirtualInterfaceGroup)
      describe_local_gateway_virtual_interface_groups_pages(input).flat_map do |page|
        page.local_gateway_virtual_interface_groups || ::Array(LocalGatewayVirtualInterfaceGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_local_gateway_virtual_interface_groups_each_item, DescribeLocalGatewayVirtualInterfaceGroupsRequest, ::Iterator(LocalGatewayVirtualInterfaceGroup))

    def describe_local_gateway_virtual_interfaces_pages(input : DescribeLocalGatewayVirtualInterfacesRequest) : ::Iterator(DescribeLocalGatewayVirtualInterfacesResponse)
      Paginators::DescribeLocalGatewayVirtualInterfaces.new(self, input)
    end

    define_kwargs_overload(:describe_local_gateway_virtual_interfaces_pages, DescribeLocalGatewayVirtualInterfacesRequest, ::Iterator(DescribeLocalGatewayVirtualInterfacesResponse))

    def describe_local_gateway_virtual_interfaces_each_item(input : DescribeLocalGatewayVirtualInterfacesRequest) : ::Iterator(LocalGatewayVirtualInterface)
      describe_local_gateway_virtual_interfaces_pages(input).flat_map do |page|
        page.local_gateway_virtual_interfaces || ::Array(LocalGatewayVirtualInterface?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_local_gateway_virtual_interfaces_each_item, DescribeLocalGatewayVirtualInterfacesRequest, ::Iterator(LocalGatewayVirtualInterface))

    def describe_mac_hosts_pages(input : DescribeMacHostsRequest) : ::Iterator(DescribeMacHostsResponse)
      Paginators::DescribeMacHosts.new(self, input)
    end

    define_kwargs_overload(:describe_mac_hosts_pages, DescribeMacHostsRequest, ::Iterator(DescribeMacHostsResponse))

    def describe_mac_hosts_each_item(input : DescribeMacHostsRequest) : ::Iterator(MacHost)
      describe_mac_hosts_pages(input).flat_map do |page|
        page.mac_hosts || ::Array(MacHost?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_mac_hosts_each_item, DescribeMacHostsRequest, ::Iterator(MacHost))

    def describe_mac_modification_tasks_pages(input : DescribeMacModificationTasksRequest) : ::Iterator(DescribeMacModificationTasksResponse)
      Paginators::DescribeMacModificationTasks.new(self, input)
    end

    define_kwargs_overload(:describe_mac_modification_tasks_pages, DescribeMacModificationTasksRequest, ::Iterator(DescribeMacModificationTasksResponse))

    def describe_mac_modification_tasks_each_item(input : DescribeMacModificationTasksRequest) : ::Iterator(MacModificationTask)
      describe_mac_modification_tasks_pages(input).flat_map do |page|
        page.mac_modification_tasks || ::Array(MacModificationTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_mac_modification_tasks_each_item, DescribeMacModificationTasksRequest, ::Iterator(MacModificationTask))

    def describe_managed_prefix_lists_pages(input : DescribeManagedPrefixListsRequest) : ::Iterator(DescribeManagedPrefixListsResponse)
      Paginators::DescribeManagedPrefixLists.new(self, input)
    end

    define_kwargs_overload(:describe_managed_prefix_lists_pages, DescribeManagedPrefixListsRequest, ::Iterator(DescribeManagedPrefixListsResponse))

    def describe_managed_prefix_lists_each_item(input : DescribeManagedPrefixListsRequest) : ::Iterator(ManagedPrefixList)
      describe_managed_prefix_lists_pages(input).flat_map do |page|
        page.prefix_lists || ::Array(ManagedPrefixList?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_managed_prefix_lists_each_item, DescribeManagedPrefixListsRequest, ::Iterator(ManagedPrefixList))

    def describe_metric_categories_pages(input : DescribeMetricCategoriesRequest) : ::Iterator(DescribeMetricCategoriesResponse)
      Paginators::DescribeMetricCategories.new(self, input)
    end

    define_kwargs_overload(:describe_metric_categories_pages, DescribeMetricCategoriesRequest, ::Iterator(DescribeMetricCategoriesResponse))

    def describe_metric_categories_each_item(input : DescribeMetricCategoriesRequest) : ::Iterator(MetricCategory)
      describe_metric_categories_pages(input).flat_map do |page|
        page.metric_categories || ::Array(MetricCategory?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_metric_categories_each_item, DescribeMetricCategoriesRequest, ::Iterator(MetricCategory))

    def describe_moving_addresses_pages(input : DescribeMovingAddressesRequest) : ::Iterator(DescribeMovingAddressesResponse)
      Paginators::DescribeMovingAddresses.new(self, input)
    end

    define_kwargs_overload(:describe_moving_addresses_pages, DescribeMovingAddressesRequest, ::Iterator(DescribeMovingAddressesResponse))

    def describe_moving_addresses_each_item(input : DescribeMovingAddressesRequest) : ::Iterator(MovingAddressStatus)
      describe_moving_addresses_pages(input).flat_map do |page|
        page.moving_address_statuses || ::Array(MovingAddressStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_moving_addresses_each_item, DescribeMovingAddressesRequest, ::Iterator(MovingAddressStatus))

    def describe_nat_gateways_pages(input : DescribeNatGatewaysRequest) : ::Iterator(DescribeNatGatewaysResponse)
      Paginators::DescribeNatGateways.new(self, input)
    end

    define_kwargs_overload(:describe_nat_gateways_pages, DescribeNatGatewaysRequest, ::Iterator(DescribeNatGatewaysResponse))

    def describe_nat_gateways_each_item(input : DescribeNatGatewaysRequest) : ::Iterator(NatGateway)
      describe_nat_gateways_pages(input).flat_map do |page|
        page.nat_gateways || ::Array(NatGateway?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_nat_gateways_each_item, DescribeNatGatewaysRequest, ::Iterator(NatGateway))

    def describe_network_acls_pages(input : DescribeNetworkAclsRequest) : ::Iterator(DescribeNetworkAclsResponse)
      Paginators::DescribeNetworkAcls.new(self, input)
    end

    define_kwargs_overload(:describe_network_acls_pages, DescribeNetworkAclsRequest, ::Iterator(DescribeNetworkAclsResponse))

    def describe_network_acls_each_item(input : DescribeNetworkAclsRequest) : ::Iterator(NetworkAcl)
      describe_network_acls_pages(input).flat_map do |page|
        page.network_acls || ::Array(NetworkAcl?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_network_acls_each_item, DescribeNetworkAclsRequest, ::Iterator(NetworkAcl))

    def describe_networking_flex_cost_allocation_policies_pages(input : DescribeNetworkingFlexCostAllocationPoliciesRequest) : ::Iterator(DescribeNetworkingFlexCostAllocationPoliciesResponse)
      Paginators::DescribeNetworkingFlexCostAllocationPolicies.new(self, input)
    end

    define_kwargs_overload(:describe_networking_flex_cost_allocation_policies_pages, DescribeNetworkingFlexCostAllocationPoliciesRequest, ::Iterator(DescribeNetworkingFlexCostAllocationPoliciesResponse))

    def describe_networking_flex_cost_allocation_policies_each_item(input : DescribeNetworkingFlexCostAllocationPoliciesRequest) : ::Iterator(FlexCostAllocationPolicyDescription)
      describe_networking_flex_cost_allocation_policies_pages(input).flat_map do |page|
        page.flex_cost_allocation_policies || ::Array(FlexCostAllocationPolicyDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_networking_flex_cost_allocation_policies_each_item, DescribeNetworkingFlexCostAllocationPoliciesRequest, ::Iterator(FlexCostAllocationPolicyDescription))

    def describe_networking_flex_cost_allocation_policy_associations_pages(input : DescribeNetworkingFlexCostAllocationPolicyAssociationsRequest) : ::Iterator(DescribeNetworkingFlexCostAllocationPolicyAssociationsResponse)
      Paginators::DescribeNetworkingFlexCostAllocationPolicyAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_networking_flex_cost_allocation_policy_associations_pages, DescribeNetworkingFlexCostAllocationPolicyAssociationsRequest, ::Iterator(DescribeNetworkingFlexCostAllocationPolicyAssociationsResponse))

    def describe_networking_flex_cost_allocation_policy_associations_each_item(input : DescribeNetworkingFlexCostAllocationPolicyAssociationsRequest) : ::Iterator(FlexCostAllocationPolicyAssociationDescription)
      describe_networking_flex_cost_allocation_policy_associations_pages(input).flat_map do |page|
        page.fca_policy_associations || ::Array(FlexCostAllocationPolicyAssociationDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_networking_flex_cost_allocation_policy_associations_each_item, DescribeNetworkingFlexCostAllocationPolicyAssociationsRequest, ::Iterator(FlexCostAllocationPolicyAssociationDescription))

    def describe_network_insights_access_scope_analyses_pages(input : DescribeNetworkInsightsAccessScopeAnalysesRequest) : ::Iterator(DescribeNetworkInsightsAccessScopeAnalysesResponse)
      Paginators::DescribeNetworkInsightsAccessScopeAnalyses.new(self, input)
    end

    define_kwargs_overload(:describe_network_insights_access_scope_analyses_pages, DescribeNetworkInsightsAccessScopeAnalysesRequest, ::Iterator(DescribeNetworkInsightsAccessScopeAnalysesResponse))

    def describe_network_insights_access_scope_analyses_each_item(input : DescribeNetworkInsightsAccessScopeAnalysesRequest) : ::Iterator(NetworkInsightsAccessScopeAnalysis)
      describe_network_insights_access_scope_analyses_pages(input).flat_map do |page|
        page.network_insights_access_scope_analyses || ::Array(NetworkInsightsAccessScopeAnalysis?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_network_insights_access_scope_analyses_each_item, DescribeNetworkInsightsAccessScopeAnalysesRequest, ::Iterator(NetworkInsightsAccessScopeAnalysis))

    def describe_network_insights_access_scopes_pages(input : DescribeNetworkInsightsAccessScopesRequest) : ::Iterator(DescribeNetworkInsightsAccessScopesResponse)
      Paginators::DescribeNetworkInsightsAccessScopes.new(self, input)
    end

    define_kwargs_overload(:describe_network_insights_access_scopes_pages, DescribeNetworkInsightsAccessScopesRequest, ::Iterator(DescribeNetworkInsightsAccessScopesResponse))

    def describe_network_insights_access_scopes_each_item(input : DescribeNetworkInsightsAccessScopesRequest) : ::Iterator(NetworkInsightsAccessScope)
      describe_network_insights_access_scopes_pages(input).flat_map do |page|
        page.network_insights_access_scopes || ::Array(NetworkInsightsAccessScope?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_network_insights_access_scopes_each_item, DescribeNetworkInsightsAccessScopesRequest, ::Iterator(NetworkInsightsAccessScope))

    def describe_network_insights_analyses_pages(input : DescribeNetworkInsightsAnalysesRequest) : ::Iterator(DescribeNetworkInsightsAnalysesResponse)
      Paginators::DescribeNetworkInsightsAnalyses.new(self, input)
    end

    define_kwargs_overload(:describe_network_insights_analyses_pages, DescribeNetworkInsightsAnalysesRequest, ::Iterator(DescribeNetworkInsightsAnalysesResponse))

    def describe_network_insights_analyses_each_item(input : DescribeNetworkInsightsAnalysesRequest) : ::Iterator(NetworkInsightsAnalysis)
      describe_network_insights_analyses_pages(input).flat_map do |page|
        page.network_insights_analyses || ::Array(NetworkInsightsAnalysis?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_network_insights_analyses_each_item, DescribeNetworkInsightsAnalysesRequest, ::Iterator(NetworkInsightsAnalysis))

    def describe_network_insights_paths_pages(input : DescribeNetworkInsightsPathsRequest) : ::Iterator(DescribeNetworkInsightsPathsResponse)
      Paginators::DescribeNetworkInsightsPaths.new(self, input)
    end

    define_kwargs_overload(:describe_network_insights_paths_pages, DescribeNetworkInsightsPathsRequest, ::Iterator(DescribeNetworkInsightsPathsResponse))

    def describe_network_insights_paths_each_item(input : DescribeNetworkInsightsPathsRequest) : ::Iterator(NetworkInsightsPath)
      describe_network_insights_paths_pages(input).flat_map do |page|
        page.network_insights_paths || ::Array(NetworkInsightsPath?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_network_insights_paths_each_item, DescribeNetworkInsightsPathsRequest, ::Iterator(NetworkInsightsPath))

    def describe_network_interface_permissions_pages(input : DescribeNetworkInterfacePermissionsRequest) : ::Iterator(DescribeNetworkInterfacePermissionsResponse)
      Paginators::DescribeNetworkInterfacePermissions.new(self, input)
    end

    define_kwargs_overload(:describe_network_interface_permissions_pages, DescribeNetworkInterfacePermissionsRequest, ::Iterator(DescribeNetworkInterfacePermissionsResponse))

    def describe_network_interface_permissions_each_item(input : DescribeNetworkInterfacePermissionsRequest) : ::Iterator(NetworkInterfacePermission)
      describe_network_interface_permissions_pages(input).flat_map do |page|
        page.network_interface_permissions || ::Array(NetworkInterfacePermission?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_network_interface_permissions_each_item, DescribeNetworkInterfacePermissionsRequest, ::Iterator(NetworkInterfacePermission))

    def describe_network_interfaces_pages(input : DescribeNetworkInterfacesRequest) : ::Iterator(DescribeNetworkInterfacesResponse)
      Paginators::DescribeNetworkInterfaces.new(self, input)
    end

    define_kwargs_overload(:describe_network_interfaces_pages, DescribeNetworkInterfacesRequest, ::Iterator(DescribeNetworkInterfacesResponse))

    def describe_network_interfaces_each_item(input : DescribeNetworkInterfacesRequest) : ::Iterator(NetworkInterface)
      describe_network_interfaces_pages(input).flat_map do |page|
        page.network_interfaces || ::Array(NetworkInterface?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_network_interfaces_each_item, DescribeNetworkInterfacesRequest, ::Iterator(NetworkInterface))

    def describe_prefix_lists_pages(input : DescribePrefixListsRequest) : ::Iterator(DescribePrefixListsResponse)
      Paginators::DescribePrefixLists.new(self, input)
    end

    define_kwargs_overload(:describe_prefix_lists_pages, DescribePrefixListsRequest, ::Iterator(DescribePrefixListsResponse))

    def describe_prefix_lists_each_item(input : DescribePrefixListsRequest) : ::Iterator(PrefixList)
      describe_prefix_lists_pages(input).flat_map do |page|
        page.prefix_lists || ::Array(PrefixList?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_prefix_lists_each_item, DescribePrefixListsRequest, ::Iterator(PrefixList))

    def describe_principal_id_format_pages(input : DescribePrincipalIdFormatRequest) : ::Iterator(DescribePrincipalIdFormatResponse)
      Paginators::DescribePrincipalIdFormat.new(self, input)
    end

    define_kwargs_overload(:describe_principal_id_format_pages, DescribePrincipalIdFormatRequest, ::Iterator(DescribePrincipalIdFormatResponse))

    def describe_principal_id_format_each_item(input : DescribePrincipalIdFormatRequest) : ::Iterator(PrincipalIdFormat)
      describe_principal_id_format_pages(input).flat_map do |page|
        page.principals || ::Array(PrincipalIdFormat?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_principal_id_format_each_item, DescribePrincipalIdFormatRequest, ::Iterator(PrincipalIdFormat))

    def describe_public_ipv4_pools_pages(input : DescribePublicIpv4PoolsRequest) : ::Iterator(DescribePublicIpv4PoolsResponse)
      Paginators::DescribePublicIpv4Pools.new(self, input)
    end

    define_kwargs_overload(:describe_public_ipv4_pools_pages, DescribePublicIpv4PoolsRequest, ::Iterator(DescribePublicIpv4PoolsResponse))

    def describe_public_ipv4_pools_each_item(input : DescribePublicIpv4PoolsRequest) : ::Iterator(PublicIpv4Pool)
      describe_public_ipv4_pools_pages(input).flat_map do |page|
        page.public_ipv4_pools || ::Array(PublicIpv4Pool?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_public_ipv4_pools_each_item, DescribePublicIpv4PoolsRequest, ::Iterator(PublicIpv4Pool))

    def describe_replace_root_volume_tasks_pages(input : DescribeReplaceRootVolumeTasksRequest) : ::Iterator(DescribeReplaceRootVolumeTasksResponse)
      Paginators::DescribeReplaceRootVolumeTasks.new(self, input)
    end

    define_kwargs_overload(:describe_replace_root_volume_tasks_pages, DescribeReplaceRootVolumeTasksRequest, ::Iterator(DescribeReplaceRootVolumeTasksResponse))

    def describe_replace_root_volume_tasks_each_item(input : DescribeReplaceRootVolumeTasksRequest) : ::Iterator(ReplaceRootVolumeTask)
      describe_replace_root_volume_tasks_pages(input).flat_map do |page|
        page.replace_root_volume_tasks || ::Array(ReplaceRootVolumeTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replace_root_volume_tasks_each_item, DescribeReplaceRootVolumeTasksRequest, ::Iterator(ReplaceRootVolumeTask))

    def describe_reserved_instances_modifications_pages(input : DescribeReservedInstancesModificationsRequest) : ::Iterator(DescribeReservedInstancesModificationsResponse)
      Paginators::DescribeReservedInstancesModifications.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_instances_modifications_pages, DescribeReservedInstancesModificationsRequest, ::Iterator(DescribeReservedInstancesModificationsResponse))

    def describe_reserved_instances_modifications_each_item(input : DescribeReservedInstancesModificationsRequest) : ::Iterator(ReservedInstancesModification)
      describe_reserved_instances_modifications_pages(input).flat_map do |page|
        page.reserved_instances_modifications || ::Array(ReservedInstancesModification?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_instances_modifications_each_item, DescribeReservedInstancesModificationsRequest, ::Iterator(ReservedInstancesModification))

    def describe_reserved_instances_offerings_pages(input : DescribeReservedInstancesOfferingsRequest) : ::Iterator(DescribeReservedInstancesOfferingsResponse)
      Paginators::DescribeReservedInstancesOfferings.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_instances_offerings_pages, DescribeReservedInstancesOfferingsRequest, ::Iterator(DescribeReservedInstancesOfferingsResponse))

    def describe_reserved_instances_offerings_each_item(input : DescribeReservedInstancesOfferingsRequest) : ::Iterator(ReservedInstancesOffering)
      describe_reserved_instances_offerings_pages(input).flat_map do |page|
        page.reserved_instances_offerings || ::Array(ReservedInstancesOffering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_instances_offerings_each_item, DescribeReservedInstancesOfferingsRequest, ::Iterator(ReservedInstancesOffering))

    def describe_route_server_endpoints_pages(input : DescribeRouteServerEndpointsRequest) : ::Iterator(DescribeRouteServerEndpointsResponse)
      Paginators::DescribeRouteServerEndpoints.new(self, input)
    end

    define_kwargs_overload(:describe_route_server_endpoints_pages, DescribeRouteServerEndpointsRequest, ::Iterator(DescribeRouteServerEndpointsResponse))

    def describe_route_server_endpoints_each_item(input : DescribeRouteServerEndpointsRequest) : ::Iterator(RouteServerEndpoint)
      describe_route_server_endpoints_pages(input).flat_map do |page|
        page.route_server_endpoints || ::Array(RouteServerEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_route_server_endpoints_each_item, DescribeRouteServerEndpointsRequest, ::Iterator(RouteServerEndpoint))

    def describe_route_server_peers_pages(input : DescribeRouteServerPeersRequest) : ::Iterator(DescribeRouteServerPeersResponse)
      Paginators::DescribeRouteServerPeers.new(self, input)
    end

    define_kwargs_overload(:describe_route_server_peers_pages, DescribeRouteServerPeersRequest, ::Iterator(DescribeRouteServerPeersResponse))

    def describe_route_server_peers_each_item(input : DescribeRouteServerPeersRequest) : ::Iterator(RouteServerPeer)
      describe_route_server_peers_pages(input).flat_map do |page|
        page.route_server_peers || ::Array(RouteServerPeer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_route_server_peers_each_item, DescribeRouteServerPeersRequest, ::Iterator(RouteServerPeer))

    def describe_route_servers_pages(input : DescribeRouteServersRequest) : ::Iterator(DescribeRouteServersResponse)
      Paginators::DescribeRouteServers.new(self, input)
    end

    define_kwargs_overload(:describe_route_servers_pages, DescribeRouteServersRequest, ::Iterator(DescribeRouteServersResponse))

    def describe_route_servers_each_item(input : DescribeRouteServersRequest) : ::Iterator(RouteServer)
      describe_route_servers_pages(input).flat_map do |page|
        page.route_servers || ::Array(RouteServer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_route_servers_each_item, DescribeRouteServersRequest, ::Iterator(RouteServer))

    def describe_route_tables_pages(input : DescribeRouteTablesRequest) : ::Iterator(DescribeRouteTablesResponse)
      Paginators::DescribeRouteTables.new(self, input)
    end

    define_kwargs_overload(:describe_route_tables_pages, DescribeRouteTablesRequest, ::Iterator(DescribeRouteTablesResponse))

    def describe_route_tables_each_item(input : DescribeRouteTablesRequest) : ::Iterator(RouteTable)
      describe_route_tables_pages(input).flat_map do |page|
        page.route_tables || ::Array(RouteTable?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_route_tables_each_item, DescribeRouteTablesRequest, ::Iterator(RouteTable))

    def describe_scheduled_instance_availability_pages(input : DescribeScheduledInstanceAvailabilityRequest) : ::Iterator(DescribeScheduledInstanceAvailabilityResponse)
      Paginators::DescribeScheduledInstanceAvailability.new(self, input)
    end

    define_kwargs_overload(:describe_scheduled_instance_availability_pages, DescribeScheduledInstanceAvailabilityRequest, ::Iterator(DescribeScheduledInstanceAvailabilityResponse))

    def describe_scheduled_instance_availability_each_item(input : DescribeScheduledInstanceAvailabilityRequest) : ::Iterator(ScheduledInstanceAvailability)
      describe_scheduled_instance_availability_pages(input).flat_map do |page|
        page.scheduled_instance_availability_set || ::Array(ScheduledInstanceAvailability?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_scheduled_instance_availability_each_item, DescribeScheduledInstanceAvailabilityRequest, ::Iterator(ScheduledInstanceAvailability))

    def describe_scheduled_instances_pages(input : DescribeScheduledInstancesRequest) : ::Iterator(DescribeScheduledInstancesResponse)
      Paginators::DescribeScheduledInstances.new(self, input)
    end

    define_kwargs_overload(:describe_scheduled_instances_pages, DescribeScheduledInstancesRequest, ::Iterator(DescribeScheduledInstancesResponse))

    def describe_scheduled_instances_each_item(input : DescribeScheduledInstancesRequest) : ::Iterator(ScheduledInstance)
      describe_scheduled_instances_pages(input).flat_map do |page|
        page.scheduled_instance_set || ::Array(ScheduledInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_scheduled_instances_each_item, DescribeScheduledInstancesRequest, ::Iterator(ScheduledInstance))

    def describe_secondary_interfaces_pages(input : DescribeSecondaryInterfacesRequest) : ::Iterator(DescribeSecondaryInterfacesResponse)
      Paginators::DescribeSecondaryInterfaces.new(self, input)
    end

    define_kwargs_overload(:describe_secondary_interfaces_pages, DescribeSecondaryInterfacesRequest, ::Iterator(DescribeSecondaryInterfacesResponse))

    def describe_secondary_interfaces_each_item(input : DescribeSecondaryInterfacesRequest) : ::Iterator(SecondaryInterface)
      describe_secondary_interfaces_pages(input).flat_map do |page|
        page.secondary_interfaces || ::Array(SecondaryInterface?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_secondary_interfaces_each_item, DescribeSecondaryInterfacesRequest, ::Iterator(SecondaryInterface))

    def describe_secondary_network_acl_associations_pages(input : DescribeSecondaryNetworkAclAssociationsRequest) : ::Iterator(DescribeSecondaryNetworkAclAssociationsResponse)
      Paginators::DescribeSecondaryNetworkAclAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_secondary_network_acl_associations_pages, DescribeSecondaryNetworkAclAssociationsRequest, ::Iterator(DescribeSecondaryNetworkAclAssociationsResponse))

    def describe_secondary_network_acl_associations_each_item(input : DescribeSecondaryNetworkAclAssociationsRequest) : ::Iterator(SecondaryNetworkAclAssociation)
      describe_secondary_network_acl_associations_pages(input).flat_map do |page|
        page.secondary_network_acl_associations || ::Array(SecondaryNetworkAclAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_secondary_network_acl_associations_each_item, DescribeSecondaryNetworkAclAssociationsRequest, ::Iterator(SecondaryNetworkAclAssociation))

    def describe_secondary_network_acl_entries_pages(input : DescribeSecondaryNetworkAclEntriesRequest) : ::Iterator(DescribeSecondaryNetworkAclEntriesResponse)
      Paginators::DescribeSecondaryNetworkAclEntries.new(self, input)
    end

    define_kwargs_overload(:describe_secondary_network_acl_entries_pages, DescribeSecondaryNetworkAclEntriesRequest, ::Iterator(DescribeSecondaryNetworkAclEntriesResponse))

    def describe_secondary_network_acl_entries_each_item(input : DescribeSecondaryNetworkAclEntriesRequest) : ::Iterator(SecondaryNetworkAclEntry)
      describe_secondary_network_acl_entries_pages(input).flat_map do |page|
        page.secondary_network_acl_entries || ::Array(SecondaryNetworkAclEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_secondary_network_acl_entries_each_item, DescribeSecondaryNetworkAclEntriesRequest, ::Iterator(SecondaryNetworkAclEntry))

    def describe_secondary_network_acls_pages(input : DescribeSecondaryNetworkAclsRequest) : ::Iterator(DescribeSecondaryNetworkAclsResponse)
      Paginators::DescribeSecondaryNetworkAcls.new(self, input)
    end

    define_kwargs_overload(:describe_secondary_network_acls_pages, DescribeSecondaryNetworkAclsRequest, ::Iterator(DescribeSecondaryNetworkAclsResponse))

    def describe_secondary_network_acls_each_item(input : DescribeSecondaryNetworkAclsRequest) : ::Iterator(SecondaryNetworkAcl)
      describe_secondary_network_acls_pages(input).flat_map do |page|
        page.secondary_network_acls || ::Array(SecondaryNetworkAcl?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_secondary_network_acls_each_item, DescribeSecondaryNetworkAclsRequest, ::Iterator(SecondaryNetworkAcl))

    def describe_secondary_networks_pages(input : DescribeSecondaryNetworksRequest) : ::Iterator(DescribeSecondaryNetworksResponse)
      Paginators::DescribeSecondaryNetworks.new(self, input)
    end

    define_kwargs_overload(:describe_secondary_networks_pages, DescribeSecondaryNetworksRequest, ::Iterator(DescribeSecondaryNetworksResponse))

    def describe_secondary_networks_each_item(input : DescribeSecondaryNetworksRequest) : ::Iterator(SecondaryNetwork)
      describe_secondary_networks_pages(input).flat_map do |page|
        page.secondary_networks || ::Array(SecondaryNetwork?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_secondary_networks_each_item, DescribeSecondaryNetworksRequest, ::Iterator(SecondaryNetwork))

    def describe_secondary_subnets_pages(input : DescribeSecondarySubnetsRequest) : ::Iterator(DescribeSecondarySubnetsResponse)
      Paginators::DescribeSecondarySubnets.new(self, input)
    end

    define_kwargs_overload(:describe_secondary_subnets_pages, DescribeSecondarySubnetsRequest, ::Iterator(DescribeSecondarySubnetsResponse))

    def describe_secondary_subnets_each_item(input : DescribeSecondarySubnetsRequest) : ::Iterator(SecondarySubnet)
      describe_secondary_subnets_pages(input).flat_map do |page|
        page.secondary_subnets || ::Array(SecondarySubnet?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_secondary_subnets_each_item, DescribeSecondarySubnetsRequest, ::Iterator(SecondarySubnet))

    def describe_security_group_rules_pages(input : DescribeSecurityGroupRulesRequest) : ::Iterator(DescribeSecurityGroupRulesResponse)
      Paginators::DescribeSecurityGroupRules.new(self, input)
    end

    define_kwargs_overload(:describe_security_group_rules_pages, DescribeSecurityGroupRulesRequest, ::Iterator(DescribeSecurityGroupRulesResponse))

    def describe_security_group_rules_each_item(input : DescribeSecurityGroupRulesRequest) : ::Iterator(SecurityGroupRule)
      describe_security_group_rules_pages(input).flat_map do |page|
        page.security_group_rules || ::Array(SecurityGroupRule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_security_group_rules_each_item, DescribeSecurityGroupRulesRequest, ::Iterator(SecurityGroupRule))

    def describe_security_groups_pages(input : DescribeSecurityGroupsRequest) : ::Iterator(DescribeSecurityGroupsResponse)
      Paginators::DescribeSecurityGroups.new(self, input)
    end

    define_kwargs_overload(:describe_security_groups_pages, DescribeSecurityGroupsRequest, ::Iterator(DescribeSecurityGroupsResponse))

    def describe_security_groups_each_item(input : DescribeSecurityGroupsRequest) : ::Iterator(SecurityGroup)
      describe_security_groups_pages(input).flat_map do |page|
        page.security_groups || ::Array(SecurityGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_security_groups_each_item, DescribeSecurityGroupsRequest, ::Iterator(SecurityGroup))

    def describe_security_group_vpc_associations_pages(input : DescribeSecurityGroupVpcAssociationsRequest) : ::Iterator(DescribeSecurityGroupVpcAssociationsResponse)
      Paginators::DescribeSecurityGroupVpcAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_security_group_vpc_associations_pages, DescribeSecurityGroupVpcAssociationsRequest, ::Iterator(DescribeSecurityGroupVpcAssociationsResponse))

    def describe_security_group_vpc_associations_each_item(input : DescribeSecurityGroupVpcAssociationsRequest) : ::Iterator(SecurityGroupVpcAssociation)
      describe_security_group_vpc_associations_pages(input).flat_map do |page|
        page.security_group_vpc_associations || ::Array(SecurityGroupVpcAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_security_group_vpc_associations_each_item, DescribeSecurityGroupVpcAssociationsRequest, ::Iterator(SecurityGroupVpcAssociation))

    def describe_snapshots_pages(input : DescribeSnapshotsRequest) : ::Iterator(DescribeSnapshotsResponse)
      Paginators::DescribeSnapshots.new(self, input)
    end

    define_kwargs_overload(:describe_snapshots_pages, DescribeSnapshotsRequest, ::Iterator(DescribeSnapshotsResponse))

    def describe_snapshots_each_item(input : DescribeSnapshotsRequest) : ::Iterator(Snapshot)
      describe_snapshots_pages(input).flat_map do |page|
        page.snapshots || ::Array(Snapshot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_snapshots_each_item, DescribeSnapshotsRequest, ::Iterator(Snapshot))

    def describe_snapshot_tier_status_pages(input : DescribeSnapshotTierStatusRequest) : ::Iterator(DescribeSnapshotTierStatusResponse)
      Paginators::DescribeSnapshotTierStatus.new(self, input)
    end

    define_kwargs_overload(:describe_snapshot_tier_status_pages, DescribeSnapshotTierStatusRequest, ::Iterator(DescribeSnapshotTierStatusResponse))

    def describe_snapshot_tier_status_each_item(input : DescribeSnapshotTierStatusRequest) : ::Iterator(SnapshotTierStatus)
      describe_snapshot_tier_status_pages(input).flat_map do |page|
        page.snapshot_tier_statuses || ::Array(SnapshotTierStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_snapshot_tier_status_each_item, DescribeSnapshotTierStatusRequest, ::Iterator(SnapshotTierStatus))

    def describe_spot_fleet_requests_pages(input : DescribeSpotFleetRequestsRequest) : ::Iterator(DescribeSpotFleetRequestsResponse)
      Paginators::DescribeSpotFleetRequests.new(self, input)
    end

    define_kwargs_overload(:describe_spot_fleet_requests_pages, DescribeSpotFleetRequestsRequest, ::Iterator(DescribeSpotFleetRequestsResponse))

    def describe_spot_fleet_requests_each_item(input : DescribeSpotFleetRequestsRequest) : ::Iterator(SpotFleetRequestConfig)
      describe_spot_fleet_requests_pages(input).flat_map do |page|
        page.spot_fleet_request_configs || ::Array(SpotFleetRequestConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_spot_fleet_requests_each_item, DescribeSpotFleetRequestsRequest, ::Iterator(SpotFleetRequestConfig))

    def describe_spot_instance_requests_pages(input : DescribeSpotInstanceRequestsRequest) : ::Iterator(DescribeSpotInstanceRequestsResponse)
      Paginators::DescribeSpotInstanceRequests.new(self, input)
    end

    define_kwargs_overload(:describe_spot_instance_requests_pages, DescribeSpotInstanceRequestsRequest, ::Iterator(DescribeSpotInstanceRequestsResponse))

    def describe_spot_instance_requests_each_item(input : DescribeSpotInstanceRequestsRequest) : ::Iterator(SpotInstanceRequest)
      describe_spot_instance_requests_pages(input).flat_map do |page|
        page.spot_instance_requests || ::Array(SpotInstanceRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_spot_instance_requests_each_item, DescribeSpotInstanceRequestsRequest, ::Iterator(SpotInstanceRequest))

    def describe_spot_price_history_pages(input : DescribeSpotPriceHistoryRequest) : ::Iterator(DescribeSpotPriceHistoryResponse)
      Paginators::DescribeSpotPriceHistory.new(self, input)
    end

    define_kwargs_overload(:describe_spot_price_history_pages, DescribeSpotPriceHistoryRequest, ::Iterator(DescribeSpotPriceHistoryResponse))

    def describe_spot_price_history_each_item(input : DescribeSpotPriceHistoryRequest) : ::Iterator(SpotPrice)
      describe_spot_price_history_pages(input).flat_map do |page|
        page.spot_price_history || ::Array(SpotPrice?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_spot_price_history_each_item, DescribeSpotPriceHistoryRequest, ::Iterator(SpotPrice))

    def describe_stale_security_groups_pages(input : DescribeStaleSecurityGroupsRequest) : ::Iterator(DescribeStaleSecurityGroupsResponse)
      Paginators::DescribeStaleSecurityGroups.new(self, input)
    end

    define_kwargs_overload(:describe_stale_security_groups_pages, DescribeStaleSecurityGroupsRequest, ::Iterator(DescribeStaleSecurityGroupsResponse))

    def describe_stale_security_groups_each_item(input : DescribeStaleSecurityGroupsRequest) : ::Iterator(StaleSecurityGroup)
      describe_stale_security_groups_pages(input).flat_map do |page|
        page.stale_security_group_set || ::Array(StaleSecurityGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_stale_security_groups_each_item, DescribeStaleSecurityGroupsRequest, ::Iterator(StaleSecurityGroup))

    def describe_store_image_tasks_pages(input : DescribeStoreImageTasksRequest) : ::Iterator(DescribeStoreImageTasksResponse)
      Paginators::DescribeStoreImageTasks.new(self, input)
    end

    define_kwargs_overload(:describe_store_image_tasks_pages, DescribeStoreImageTasksRequest, ::Iterator(DescribeStoreImageTasksResponse))

    def describe_store_image_tasks_each_item(input : DescribeStoreImageTasksRequest) : ::Iterator(StoreImageTaskResult)
      describe_store_image_tasks_pages(input).flat_map do |page|
        page.store_image_task_results || ::Array(StoreImageTaskResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_store_image_tasks_each_item, DescribeStoreImageTasksRequest, ::Iterator(StoreImageTaskResult))

    def describe_subnets_pages(input : DescribeSubnetsRequest) : ::Iterator(DescribeSubnetsResponse)
      Paginators::DescribeSubnets.new(self, input)
    end

    define_kwargs_overload(:describe_subnets_pages, DescribeSubnetsRequest, ::Iterator(DescribeSubnetsResponse))

    def describe_subnets_each_item(input : DescribeSubnetsRequest) : ::Iterator(Subnet)
      describe_subnets_pages(input).flat_map do |page|
        page.subnets || ::Array(Subnet?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_subnets_each_item, DescribeSubnetsRequest, ::Iterator(Subnet))

    def describe_tags_pages(input : DescribeTagsRequest) : ::Iterator(DescribeTagsResponse)
      Paginators::DescribeTags.new(self, input)
    end

    define_kwargs_overload(:describe_tags_pages, DescribeTagsRequest, ::Iterator(DescribeTagsResponse))

    def describe_tags_each_item(input : DescribeTagsRequest) : ::Iterator(TagDescription)
      describe_tags_pages(input).flat_map do |page|
        page.tags || ::Array(TagDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_tags_each_item, DescribeTagsRequest, ::Iterator(TagDescription))

    def describe_traffic_mirror_filters_pages(input : DescribeTrafficMirrorFiltersRequest) : ::Iterator(DescribeTrafficMirrorFiltersResponse)
      Paginators::DescribeTrafficMirrorFilters.new(self, input)
    end

    define_kwargs_overload(:describe_traffic_mirror_filters_pages, DescribeTrafficMirrorFiltersRequest, ::Iterator(DescribeTrafficMirrorFiltersResponse))

    def describe_traffic_mirror_filters_each_item(input : DescribeTrafficMirrorFiltersRequest) : ::Iterator(TrafficMirrorFilter)
      describe_traffic_mirror_filters_pages(input).flat_map do |page|
        page.traffic_mirror_filters || ::Array(TrafficMirrorFilter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_traffic_mirror_filters_each_item, DescribeTrafficMirrorFiltersRequest, ::Iterator(TrafficMirrorFilter))

    def describe_traffic_mirror_sessions_pages(input : DescribeTrafficMirrorSessionsRequest) : ::Iterator(DescribeTrafficMirrorSessionsResponse)
      Paginators::DescribeTrafficMirrorSessions.new(self, input)
    end

    define_kwargs_overload(:describe_traffic_mirror_sessions_pages, DescribeTrafficMirrorSessionsRequest, ::Iterator(DescribeTrafficMirrorSessionsResponse))

    def describe_traffic_mirror_sessions_each_item(input : DescribeTrafficMirrorSessionsRequest) : ::Iterator(TrafficMirrorSession)
      describe_traffic_mirror_sessions_pages(input).flat_map do |page|
        page.traffic_mirror_sessions || ::Array(TrafficMirrorSession?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_traffic_mirror_sessions_each_item, DescribeTrafficMirrorSessionsRequest, ::Iterator(TrafficMirrorSession))

    def describe_traffic_mirror_targets_pages(input : DescribeTrafficMirrorTargetsRequest) : ::Iterator(DescribeTrafficMirrorTargetsResponse)
      Paginators::DescribeTrafficMirrorTargets.new(self, input)
    end

    define_kwargs_overload(:describe_traffic_mirror_targets_pages, DescribeTrafficMirrorTargetsRequest, ::Iterator(DescribeTrafficMirrorTargetsResponse))

    def describe_traffic_mirror_targets_each_item(input : DescribeTrafficMirrorTargetsRequest) : ::Iterator(TrafficMirrorTarget)
      describe_traffic_mirror_targets_pages(input).flat_map do |page|
        page.traffic_mirror_targets || ::Array(TrafficMirrorTarget?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_traffic_mirror_targets_each_item, DescribeTrafficMirrorTargetsRequest, ::Iterator(TrafficMirrorTarget))

    def describe_transit_gateway_attachments_pages(input : DescribeTransitGatewayAttachmentsRequest) : ::Iterator(DescribeTransitGatewayAttachmentsResponse)
      Paginators::DescribeTransitGatewayAttachments.new(self, input)
    end

    define_kwargs_overload(:describe_transit_gateway_attachments_pages, DescribeTransitGatewayAttachmentsRequest, ::Iterator(DescribeTransitGatewayAttachmentsResponse))

    def describe_transit_gateway_attachments_each_item(input : DescribeTransitGatewayAttachmentsRequest) : ::Iterator(TransitGatewayAttachment)
      describe_transit_gateway_attachments_pages(input).flat_map do |page|
        page.transit_gateway_attachments || ::Array(TransitGatewayAttachment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_transit_gateway_attachments_each_item, DescribeTransitGatewayAttachmentsRequest, ::Iterator(TransitGatewayAttachment))

    def describe_transit_gateway_connect_peers_pages(input : DescribeTransitGatewayConnectPeersRequest) : ::Iterator(DescribeTransitGatewayConnectPeersResponse)
      Paginators::DescribeTransitGatewayConnectPeers.new(self, input)
    end

    define_kwargs_overload(:describe_transit_gateway_connect_peers_pages, DescribeTransitGatewayConnectPeersRequest, ::Iterator(DescribeTransitGatewayConnectPeersResponse))

    def describe_transit_gateway_connect_peers_each_item(input : DescribeTransitGatewayConnectPeersRequest) : ::Iterator(TransitGatewayConnectPeer)
      describe_transit_gateway_connect_peers_pages(input).flat_map do |page|
        page.transit_gateway_connect_peers || ::Array(TransitGatewayConnectPeer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_transit_gateway_connect_peers_each_item, DescribeTransitGatewayConnectPeersRequest, ::Iterator(TransitGatewayConnectPeer))

    def describe_transit_gateway_connects_pages(input : DescribeTransitGatewayConnectsRequest) : ::Iterator(DescribeTransitGatewayConnectsResponse)
      Paginators::DescribeTransitGatewayConnects.new(self, input)
    end

    define_kwargs_overload(:describe_transit_gateway_connects_pages, DescribeTransitGatewayConnectsRequest, ::Iterator(DescribeTransitGatewayConnectsResponse))

    def describe_transit_gateway_connects_each_item(input : DescribeTransitGatewayConnectsRequest) : ::Iterator(TransitGatewayConnect)
      describe_transit_gateway_connects_pages(input).flat_map do |page|
        page.transit_gateway_connects || ::Array(TransitGatewayConnect?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_transit_gateway_connects_each_item, DescribeTransitGatewayConnectsRequest, ::Iterator(TransitGatewayConnect))

    def describe_transit_gateway_multicast_domains_pages(input : DescribeTransitGatewayMulticastDomainsRequest) : ::Iterator(DescribeTransitGatewayMulticastDomainsResponse)
      Paginators::DescribeTransitGatewayMulticastDomains.new(self, input)
    end

    define_kwargs_overload(:describe_transit_gateway_multicast_domains_pages, DescribeTransitGatewayMulticastDomainsRequest, ::Iterator(DescribeTransitGatewayMulticastDomainsResponse))

    def describe_transit_gateway_multicast_domains_each_item(input : DescribeTransitGatewayMulticastDomainsRequest) : ::Iterator(TransitGatewayMulticastDomain)
      describe_transit_gateway_multicast_domains_pages(input).flat_map do |page|
        page.transit_gateway_multicast_domains || ::Array(TransitGatewayMulticastDomain?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_transit_gateway_multicast_domains_each_item, DescribeTransitGatewayMulticastDomainsRequest, ::Iterator(TransitGatewayMulticastDomain))

    def describe_transit_gateway_peering_attachments_pages(input : DescribeTransitGatewayPeeringAttachmentsRequest) : ::Iterator(DescribeTransitGatewayPeeringAttachmentsResponse)
      Paginators::DescribeTransitGatewayPeeringAttachments.new(self, input)
    end

    define_kwargs_overload(:describe_transit_gateway_peering_attachments_pages, DescribeTransitGatewayPeeringAttachmentsRequest, ::Iterator(DescribeTransitGatewayPeeringAttachmentsResponse))

    def describe_transit_gateway_peering_attachments_each_item(input : DescribeTransitGatewayPeeringAttachmentsRequest) : ::Iterator(TransitGatewayPeeringAttachment)
      describe_transit_gateway_peering_attachments_pages(input).flat_map do |page|
        page.transit_gateway_peering_attachments || ::Array(TransitGatewayPeeringAttachment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_transit_gateway_peering_attachments_each_item, DescribeTransitGatewayPeeringAttachmentsRequest, ::Iterator(TransitGatewayPeeringAttachment))

    def describe_transit_gateway_policy_tables_pages(input : DescribeTransitGatewayPolicyTablesRequest) : ::Iterator(DescribeTransitGatewayPolicyTablesResponse)
      Paginators::DescribeTransitGatewayPolicyTables.new(self, input)
    end

    define_kwargs_overload(:describe_transit_gateway_policy_tables_pages, DescribeTransitGatewayPolicyTablesRequest, ::Iterator(DescribeTransitGatewayPolicyTablesResponse))

    def describe_transit_gateway_policy_tables_each_item(input : DescribeTransitGatewayPolicyTablesRequest) : ::Iterator(TransitGatewayPolicyTable)
      describe_transit_gateway_policy_tables_pages(input).flat_map do |page|
        page.transit_gateway_policy_tables || ::Array(TransitGatewayPolicyTable?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_transit_gateway_policy_tables_each_item, DescribeTransitGatewayPolicyTablesRequest, ::Iterator(TransitGatewayPolicyTable))

    def describe_transit_gateway_route_table_announcements_pages(input : DescribeTransitGatewayRouteTableAnnouncementsRequest) : ::Iterator(DescribeTransitGatewayRouteTableAnnouncementsResponse)
      Paginators::DescribeTransitGatewayRouteTableAnnouncements.new(self, input)
    end

    define_kwargs_overload(:describe_transit_gateway_route_table_announcements_pages, DescribeTransitGatewayRouteTableAnnouncementsRequest, ::Iterator(DescribeTransitGatewayRouteTableAnnouncementsResponse))

    def describe_transit_gateway_route_table_announcements_each_item(input : DescribeTransitGatewayRouteTableAnnouncementsRequest) : ::Iterator(TransitGatewayRouteTableAnnouncement)
      describe_transit_gateway_route_table_announcements_pages(input).flat_map do |page|
        page.transit_gateway_route_table_announcements || ::Array(TransitGatewayRouteTableAnnouncement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_transit_gateway_route_table_announcements_each_item, DescribeTransitGatewayRouteTableAnnouncementsRequest, ::Iterator(TransitGatewayRouteTableAnnouncement))

    def describe_transit_gateway_route_tables_pages(input : DescribeTransitGatewayRouteTablesRequest) : ::Iterator(DescribeTransitGatewayRouteTablesResponse)
      Paginators::DescribeTransitGatewayRouteTables.new(self, input)
    end

    define_kwargs_overload(:describe_transit_gateway_route_tables_pages, DescribeTransitGatewayRouteTablesRequest, ::Iterator(DescribeTransitGatewayRouteTablesResponse))

    def describe_transit_gateway_route_tables_each_item(input : DescribeTransitGatewayRouteTablesRequest) : ::Iterator(TransitGatewayRouteTable)
      describe_transit_gateway_route_tables_pages(input).flat_map do |page|
        page.transit_gateway_route_tables || ::Array(TransitGatewayRouteTable?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_transit_gateway_route_tables_each_item, DescribeTransitGatewayRouteTablesRequest, ::Iterator(TransitGatewayRouteTable))

    def describe_transit_gateways_pages(input : DescribeTransitGatewaysRequest) : ::Iterator(DescribeTransitGatewaysResponse)
      Paginators::DescribeTransitGateways.new(self, input)
    end

    define_kwargs_overload(:describe_transit_gateways_pages, DescribeTransitGatewaysRequest, ::Iterator(DescribeTransitGatewaysResponse))

    def describe_transit_gateways_each_item(input : DescribeTransitGatewaysRequest) : ::Iterator(TransitGateway)
      describe_transit_gateways_pages(input).flat_map do |page|
        page.transit_gateways || ::Array(TransitGateway?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_transit_gateways_each_item, DescribeTransitGatewaysRequest, ::Iterator(TransitGateway))

    def describe_transit_gateway_vpc_attachments_pages(input : DescribeTransitGatewayVpcAttachmentsRequest) : ::Iterator(DescribeTransitGatewayVpcAttachmentsResponse)
      Paginators::DescribeTransitGatewayVpcAttachments.new(self, input)
    end

    define_kwargs_overload(:describe_transit_gateway_vpc_attachments_pages, DescribeTransitGatewayVpcAttachmentsRequest, ::Iterator(DescribeTransitGatewayVpcAttachmentsResponse))

    def describe_transit_gateway_vpc_attachments_each_item(input : DescribeTransitGatewayVpcAttachmentsRequest) : ::Iterator(TransitGatewayVpcAttachment)
      describe_transit_gateway_vpc_attachments_pages(input).flat_map do |page|
        page.transit_gateway_vpc_attachments || ::Array(TransitGatewayVpcAttachment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_transit_gateway_vpc_attachments_each_item, DescribeTransitGatewayVpcAttachmentsRequest, ::Iterator(TransitGatewayVpcAttachment))

    def describe_trunk_interface_associations_pages(input : DescribeTrunkInterfaceAssociationsRequest) : ::Iterator(DescribeTrunkInterfaceAssociationsResponse)
      Paginators::DescribeTrunkInterfaceAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_trunk_interface_associations_pages, DescribeTrunkInterfaceAssociationsRequest, ::Iterator(DescribeTrunkInterfaceAssociationsResponse))

    def describe_trunk_interface_associations_each_item(input : DescribeTrunkInterfaceAssociationsRequest) : ::Iterator(TrunkInterfaceAssociation)
      describe_trunk_interface_associations_pages(input).flat_map do |page|
        page.interface_associations || ::Array(TrunkInterfaceAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_trunk_interface_associations_each_item, DescribeTrunkInterfaceAssociationsRequest, ::Iterator(TrunkInterfaceAssociation))

    def describe_verified_access_endpoints_pages(input : DescribeVerifiedAccessEndpointsRequest) : ::Iterator(DescribeVerifiedAccessEndpointsResponse)
      Paginators::DescribeVerifiedAccessEndpoints.new(self, input)
    end

    define_kwargs_overload(:describe_verified_access_endpoints_pages, DescribeVerifiedAccessEndpointsRequest, ::Iterator(DescribeVerifiedAccessEndpointsResponse))

    def describe_verified_access_endpoints_each_item(input : DescribeVerifiedAccessEndpointsRequest) : ::Iterator(VerifiedAccessEndpoint)
      describe_verified_access_endpoints_pages(input).flat_map do |page|
        page.verified_access_endpoints || ::Array(VerifiedAccessEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_verified_access_endpoints_each_item, DescribeVerifiedAccessEndpointsRequest, ::Iterator(VerifiedAccessEndpoint))

    def describe_verified_access_groups_pages(input : DescribeVerifiedAccessGroupsRequest) : ::Iterator(DescribeVerifiedAccessGroupsResponse)
      Paginators::DescribeVerifiedAccessGroups.new(self, input)
    end

    define_kwargs_overload(:describe_verified_access_groups_pages, DescribeVerifiedAccessGroupsRequest, ::Iterator(DescribeVerifiedAccessGroupsResponse))

    def describe_verified_access_groups_each_item(input : DescribeVerifiedAccessGroupsRequest) : ::Iterator(VerifiedAccessGroup)
      describe_verified_access_groups_pages(input).flat_map do |page|
        page.verified_access_groups || ::Array(VerifiedAccessGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_verified_access_groups_each_item, DescribeVerifiedAccessGroupsRequest, ::Iterator(VerifiedAccessGroup))

    def describe_verified_access_instance_logging_configurations_pages(input : DescribeVerifiedAccessInstanceLoggingConfigurationsRequest) : ::Iterator(DescribeVerifiedAccessInstanceLoggingConfigurationsResponse)
      Paginators::DescribeVerifiedAccessInstanceLoggingConfigurations.new(self, input)
    end

    define_kwargs_overload(:describe_verified_access_instance_logging_configurations_pages, DescribeVerifiedAccessInstanceLoggingConfigurationsRequest, ::Iterator(DescribeVerifiedAccessInstanceLoggingConfigurationsResponse))

    def describe_verified_access_instance_logging_configurations_each_item(input : DescribeVerifiedAccessInstanceLoggingConfigurationsRequest) : ::Iterator(VerifiedAccessInstanceLoggingConfiguration)
      describe_verified_access_instance_logging_configurations_pages(input).flat_map do |page|
        page.logging_configurations || ::Array(VerifiedAccessInstanceLoggingConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_verified_access_instance_logging_configurations_each_item, DescribeVerifiedAccessInstanceLoggingConfigurationsRequest, ::Iterator(VerifiedAccessInstanceLoggingConfiguration))

    def describe_verified_access_instances_pages(input : DescribeVerifiedAccessInstancesRequest) : ::Iterator(DescribeVerifiedAccessInstancesResponse)
      Paginators::DescribeVerifiedAccessInstances.new(self, input)
    end

    define_kwargs_overload(:describe_verified_access_instances_pages, DescribeVerifiedAccessInstancesRequest, ::Iterator(DescribeVerifiedAccessInstancesResponse))

    def describe_verified_access_instances_each_item(input : DescribeVerifiedAccessInstancesRequest) : ::Iterator(VerifiedAccessInstance)
      describe_verified_access_instances_pages(input).flat_map do |page|
        page.verified_access_instances || ::Array(VerifiedAccessInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_verified_access_instances_each_item, DescribeVerifiedAccessInstancesRequest, ::Iterator(VerifiedAccessInstance))

    def describe_verified_access_trust_providers_pages(input : DescribeVerifiedAccessTrustProvidersRequest) : ::Iterator(DescribeVerifiedAccessTrustProvidersResponse)
      Paginators::DescribeVerifiedAccessTrustProviders.new(self, input)
    end

    define_kwargs_overload(:describe_verified_access_trust_providers_pages, DescribeVerifiedAccessTrustProvidersRequest, ::Iterator(DescribeVerifiedAccessTrustProvidersResponse))

    def describe_verified_access_trust_providers_each_item(input : DescribeVerifiedAccessTrustProvidersRequest) : ::Iterator(VerifiedAccessTrustProvider)
      describe_verified_access_trust_providers_pages(input).flat_map do |page|
        page.verified_access_trust_providers || ::Array(VerifiedAccessTrustProvider?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_verified_access_trust_providers_each_item, DescribeVerifiedAccessTrustProvidersRequest, ::Iterator(VerifiedAccessTrustProvider))

    def describe_virtual_edge_network_gateway_allowed_advertisements_pages(input : DescribeVirtualEdgeNetworkGatewayAllowedAdvertisementsRequest) : ::Iterator(DescribeVirtualEdgeNetworkGatewayAllowedAdvertisementsResponse)
      Paginators::DescribeVirtualEdgeNetworkGatewayAllowedAdvertisements.new(self, input)
    end

    define_kwargs_overload(:describe_virtual_edge_network_gateway_allowed_advertisements_pages, DescribeVirtualEdgeNetworkGatewayAllowedAdvertisementsRequest, ::Iterator(DescribeVirtualEdgeNetworkGatewayAllowedAdvertisementsResponse))

    def describe_virtual_edge_network_gateway_allowed_advertisements_each_item(input : DescribeVirtualEdgeNetworkGatewayAllowedAdvertisementsRequest) : ::Iterator(VirtualEdgeNetworkGatewayAllowedAdvertisement)
      describe_virtual_edge_network_gateway_allowed_advertisements_pages(input).flat_map do |page|
        page.virtual_edge_network_gateway_allowed_advertisements || ::Array(VirtualEdgeNetworkGatewayAllowedAdvertisement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_virtual_edge_network_gateway_allowed_advertisements_each_item, DescribeVirtualEdgeNetworkGatewayAllowedAdvertisementsRequest, ::Iterator(VirtualEdgeNetworkGatewayAllowedAdvertisement))

    def describe_virtual_edge_network_gateway_routes_pages(input : DescribeVirtualEdgeNetworkGatewayRoutesRequest) : ::Iterator(DescribeVirtualEdgeNetworkGatewayRoutesResponse)
      Paginators::DescribeVirtualEdgeNetworkGatewayRoutes.new(self, input)
    end

    define_kwargs_overload(:describe_virtual_edge_network_gateway_routes_pages, DescribeVirtualEdgeNetworkGatewayRoutesRequest, ::Iterator(DescribeVirtualEdgeNetworkGatewayRoutesResponse))

    def describe_virtual_edge_network_gateway_routes_each_item(input : DescribeVirtualEdgeNetworkGatewayRoutesRequest) : ::Iterator(VirtualEdgeNetworkGatewayRoute)
      describe_virtual_edge_network_gateway_routes_pages(input).flat_map do |page|
        page.virtual_edge_network_gateway_routes || ::Array(VirtualEdgeNetworkGatewayRoute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_virtual_edge_network_gateway_routes_each_item, DescribeVirtualEdgeNetworkGatewayRoutesRequest, ::Iterator(VirtualEdgeNetworkGatewayRoute))

    def describe_virtual_edge_network_gateway_route_table_associations_pages(input : DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsRequest) : ::Iterator(DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsResponse)
      Paginators::DescribeVirtualEdgeNetworkGatewayRouteTableAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_virtual_edge_network_gateway_route_table_associations_pages, DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsRequest, ::Iterator(DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsResponse))

    def describe_virtual_edge_network_gateway_route_table_associations_each_item(input : DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsRequest) : ::Iterator(VirtualEdgeNetworkGatewayRouteTableAssociation)
      describe_virtual_edge_network_gateway_route_table_associations_pages(input).flat_map do |page|
        page.virtual_edge_network_gateway_route_table_associations || ::Array(VirtualEdgeNetworkGatewayRouteTableAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_virtual_edge_network_gateway_route_table_associations_each_item, DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsRequest, ::Iterator(VirtualEdgeNetworkGatewayRouteTableAssociation))

    def describe_virtual_edge_network_gateway_route_table_fib_pages(input : DescribeVirtualEdgeNetworkGatewayRouteTableFibRequest) : ::Iterator(DescribeVirtualEdgeNetworkGatewayRouteTableFibResponse)
      Paginators::DescribeVirtualEdgeNetworkGatewayRouteTableFib.new(self, input)
    end

    define_kwargs_overload(:describe_virtual_edge_network_gateway_route_table_fib_pages, DescribeVirtualEdgeNetworkGatewayRouteTableFibRequest, ::Iterator(DescribeVirtualEdgeNetworkGatewayRouteTableFibResponse))

    def describe_virtual_edge_network_gateway_route_table_fib_each_item(input : DescribeVirtualEdgeNetworkGatewayRouteTableFibRequest) : ::Iterator(VirtualEdgeNetworkGatewayRouteFibEntry)
      describe_virtual_edge_network_gateway_route_table_fib_pages(input).flat_map do |page|
        page.virtual_edge_network_gateway_routes || ::Array(VirtualEdgeNetworkGatewayRouteFibEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_virtual_edge_network_gateway_route_table_fib_each_item, DescribeVirtualEdgeNetworkGatewayRouteTableFibRequest, ::Iterator(VirtualEdgeNetworkGatewayRouteFibEntry))

    def describe_virtual_edge_network_gateway_route_table_rib_pages(input : DescribeVirtualEdgeNetworkGatewayRouteTableRibRequest) : ::Iterator(DescribeVirtualEdgeNetworkGatewayRouteTableRibResponse)
      Paginators::DescribeVirtualEdgeNetworkGatewayRouteTableRib.new(self, input)
    end

    define_kwargs_overload(:describe_virtual_edge_network_gateway_route_table_rib_pages, DescribeVirtualEdgeNetworkGatewayRouteTableRibRequest, ::Iterator(DescribeVirtualEdgeNetworkGatewayRouteTableRibResponse))

    def describe_virtual_edge_network_gateway_route_table_rib_each_item(input : DescribeVirtualEdgeNetworkGatewayRouteTableRibRequest) : ::Iterator(VirtualEdgeNetworkGatewayRouteRibEntry)
      describe_virtual_edge_network_gateway_route_table_rib_pages(input).flat_map do |page|
        page.virtual_edge_network_gateway_routes || ::Array(VirtualEdgeNetworkGatewayRouteRibEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_virtual_edge_network_gateway_route_table_rib_each_item, DescribeVirtualEdgeNetworkGatewayRouteTableRibRequest, ::Iterator(VirtualEdgeNetworkGatewayRouteRibEntry))

    def describe_virtual_edge_network_gateway_route_tables_pages(input : DescribeVirtualEdgeNetworkGatewayRouteTablesRequest) : ::Iterator(DescribeVirtualEdgeNetworkGatewayRouteTablesResponse)
      Paginators::DescribeVirtualEdgeNetworkGatewayRouteTables.new(self, input)
    end

    define_kwargs_overload(:describe_virtual_edge_network_gateway_route_tables_pages, DescribeVirtualEdgeNetworkGatewayRouteTablesRequest, ::Iterator(DescribeVirtualEdgeNetworkGatewayRouteTablesResponse))

    def describe_virtual_edge_network_gateway_route_tables_each_item(input : DescribeVirtualEdgeNetworkGatewayRouteTablesRequest) : ::Iterator(VirtualEdgeNetworkGatewayRouteTable)
      describe_virtual_edge_network_gateway_route_tables_pages(input).flat_map do |page|
        page.virtual_edge_network_gateway_route_tables || ::Array(VirtualEdgeNetworkGatewayRouteTable?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_virtual_edge_network_gateway_route_tables_each_item, DescribeVirtualEdgeNetworkGatewayRouteTablesRequest, ::Iterator(VirtualEdgeNetworkGatewayRouteTable))

    def describe_virtual_edge_network_gateways_pages(input : DescribeVirtualEdgeNetworkGatewaysRequest) : ::Iterator(DescribeVirtualEdgeNetworkGatewaysResponse)
      Paginators::DescribeVirtualEdgeNetworkGateways.new(self, input)
    end

    define_kwargs_overload(:describe_virtual_edge_network_gateways_pages, DescribeVirtualEdgeNetworkGatewaysRequest, ::Iterator(DescribeVirtualEdgeNetworkGatewaysResponse))

    def describe_virtual_edge_network_gateways_each_item(input : DescribeVirtualEdgeNetworkGatewaysRequest) : ::Iterator(VirtualEdgeNetworkGateway)
      describe_virtual_edge_network_gateways_pages(input).flat_map do |page|
        page.virtual_edge_network_gateways || ::Array(VirtualEdgeNetworkGateway?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_virtual_edge_network_gateways_each_item, DescribeVirtualEdgeNetworkGatewaysRequest, ::Iterator(VirtualEdgeNetworkGateway))

    def describe_virtual_edge_network_route_server_peers_pages(input : DescribeVirtualEdgeNetworkRouteServerPeersRequest) : ::Iterator(DescribeVirtualEdgeNetworkRouteServerPeersResponse)
      Paginators::DescribeVirtualEdgeNetworkRouteServerPeers.new(self, input)
    end

    define_kwargs_overload(:describe_virtual_edge_network_route_server_peers_pages, DescribeVirtualEdgeNetworkRouteServerPeersRequest, ::Iterator(DescribeVirtualEdgeNetworkRouteServerPeersResponse))

    def describe_virtual_edge_network_route_server_peers_each_item(input : DescribeVirtualEdgeNetworkRouteServerPeersRequest) : ::Iterator(VirtualEdgeNetworkRouteServerPeer)
      describe_virtual_edge_network_route_server_peers_pages(input).flat_map do |page|
        page.virtual_edge_network_route_server_peers || ::Array(VirtualEdgeNetworkRouteServerPeer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_virtual_edge_network_route_server_peers_each_item, DescribeVirtualEdgeNetworkRouteServerPeersRequest, ::Iterator(VirtualEdgeNetworkRouteServerPeer))

    def describe_volumes_pages(input : DescribeVolumesRequest) : ::Iterator(DescribeVolumesResponse)
      Paginators::DescribeVolumes.new(self, input)
    end

    define_kwargs_overload(:describe_volumes_pages, DescribeVolumesRequest, ::Iterator(DescribeVolumesResponse))

    def describe_volumes_each_item(input : DescribeVolumesRequest) : ::Iterator(Volume)
      describe_volumes_pages(input).flat_map do |page|
        page.volumes || ::Array(Volume?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_volumes_each_item, DescribeVolumesRequest, ::Iterator(Volume))

    def describe_volumes_modifications_pages(input : DescribeVolumesModificationsRequest) : ::Iterator(DescribeVolumesModificationsResponse)
      Paginators::DescribeVolumesModifications.new(self, input)
    end

    define_kwargs_overload(:describe_volumes_modifications_pages, DescribeVolumesModificationsRequest, ::Iterator(DescribeVolumesModificationsResponse))

    def describe_volumes_modifications_each_item(input : DescribeVolumesModificationsRequest) : ::Iterator(VolumeModification)
      describe_volumes_modifications_pages(input).flat_map do |page|
        page.volumes_modifications || ::Array(VolumeModification?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_volumes_modifications_each_item, DescribeVolumesModificationsRequest, ::Iterator(VolumeModification))

    def describe_volume_status_pages(input : DescribeVolumeStatusRequest) : ::Iterator(DescribeVolumeStatusResponse)
      Paginators::DescribeVolumeStatus.new(self, input)
    end

    define_kwargs_overload(:describe_volume_status_pages, DescribeVolumeStatusRequest, ::Iterator(DescribeVolumeStatusResponse))

    def describe_volume_status_each_item(input : DescribeVolumeStatusRequest) : ::Iterator(VolumeStatusItem)
      describe_volume_status_pages(input).flat_map do |page|
        page.volume_statuses || ::Array(VolumeStatusItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_volume_status_each_item, DescribeVolumeStatusRequest, ::Iterator(VolumeStatusItem))

    def describe_vpc_classic_link_dns_support_pages(input : DescribeVpcClassicLinkDnsSupportRequest) : ::Iterator(DescribeVpcClassicLinkDnsSupportResponse)
      Paginators::DescribeVpcClassicLinkDnsSupport.new(self, input)
    end

    define_kwargs_overload(:describe_vpc_classic_link_dns_support_pages, DescribeVpcClassicLinkDnsSupportRequest, ::Iterator(DescribeVpcClassicLinkDnsSupportResponse))

    def describe_vpc_classic_link_dns_support_each_item(input : DescribeVpcClassicLinkDnsSupportRequest) : ::Iterator(ClassicLinkDnsSupport)
      describe_vpc_classic_link_dns_support_pages(input).flat_map do |page|
        page.vpcs || ::Array(ClassicLinkDnsSupport?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_vpc_classic_link_dns_support_each_item, DescribeVpcClassicLinkDnsSupportRequest, ::Iterator(ClassicLinkDnsSupport))

    def describe_vpc_endpoint_connection_notifications_pages(input : DescribeVpcEndpointConnectionNotificationsRequest) : ::Iterator(DescribeVpcEndpointConnectionNotificationsResponse)
      Paginators::DescribeVpcEndpointConnectionNotifications.new(self, input)
    end

    define_kwargs_overload(:describe_vpc_endpoint_connection_notifications_pages, DescribeVpcEndpointConnectionNotificationsRequest, ::Iterator(DescribeVpcEndpointConnectionNotificationsResponse))

    def describe_vpc_endpoint_connection_notifications_each_item(input : DescribeVpcEndpointConnectionNotificationsRequest) : ::Iterator(ConnectionNotification)
      describe_vpc_endpoint_connection_notifications_pages(input).flat_map do |page|
        page.connection_notification_set || ::Array(ConnectionNotification?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_vpc_endpoint_connection_notifications_each_item, DescribeVpcEndpointConnectionNotificationsRequest, ::Iterator(ConnectionNotification))

    def describe_vpc_endpoint_connections_pages(input : DescribeVpcEndpointConnectionsRequest) : ::Iterator(DescribeVpcEndpointConnectionsResponse)
      Paginators::DescribeVpcEndpointConnections.new(self, input)
    end

    define_kwargs_overload(:describe_vpc_endpoint_connections_pages, DescribeVpcEndpointConnectionsRequest, ::Iterator(DescribeVpcEndpointConnectionsResponse))

    def describe_vpc_endpoint_connections_each_item(input : DescribeVpcEndpointConnectionsRequest) : ::Iterator(VpcEndpointConnection)
      describe_vpc_endpoint_connections_pages(input).flat_map do |page|
        page.vpc_endpoint_connections || ::Array(VpcEndpointConnection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_vpc_endpoint_connections_each_item, DescribeVpcEndpointConnectionsRequest, ::Iterator(VpcEndpointConnection))

    def describe_vpc_endpoints_pages(input : DescribeVpcEndpointsRequest) : ::Iterator(DescribeVpcEndpointsResponse)
      Paginators::DescribeVpcEndpoints.new(self, input)
    end

    define_kwargs_overload(:describe_vpc_endpoints_pages, DescribeVpcEndpointsRequest, ::Iterator(DescribeVpcEndpointsResponse))

    def describe_vpc_endpoints_each_item(input : DescribeVpcEndpointsRequest) : ::Iterator(VpcEndpoint)
      describe_vpc_endpoints_pages(input).flat_map do |page|
        page.vpc_endpoints || ::Array(VpcEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_vpc_endpoints_each_item, DescribeVpcEndpointsRequest, ::Iterator(VpcEndpoint))

    def describe_vpc_endpoint_service_configurations_pages(input : DescribeVpcEndpointServiceConfigurationsRequest) : ::Iterator(DescribeVpcEndpointServiceConfigurationsResponse)
      Paginators::DescribeVpcEndpointServiceConfigurations.new(self, input)
    end

    define_kwargs_overload(:describe_vpc_endpoint_service_configurations_pages, DescribeVpcEndpointServiceConfigurationsRequest, ::Iterator(DescribeVpcEndpointServiceConfigurationsResponse))

    def describe_vpc_endpoint_service_configurations_each_item(input : DescribeVpcEndpointServiceConfigurationsRequest) : ::Iterator(ServiceConfiguration)
      describe_vpc_endpoint_service_configurations_pages(input).flat_map do |page|
        page.service_configurations || ::Array(ServiceConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_vpc_endpoint_service_configurations_each_item, DescribeVpcEndpointServiceConfigurationsRequest, ::Iterator(ServiceConfiguration))

    def describe_vpc_endpoint_service_permissions_pages(input : DescribeVpcEndpointServicePermissionsRequest) : ::Iterator(DescribeVpcEndpointServicePermissionsResponse)
      Paginators::DescribeVpcEndpointServicePermissions.new(self, input)
    end

    define_kwargs_overload(:describe_vpc_endpoint_service_permissions_pages, DescribeVpcEndpointServicePermissionsRequest, ::Iterator(DescribeVpcEndpointServicePermissionsResponse))

    def describe_vpc_endpoint_service_permissions_each_item(input : DescribeVpcEndpointServicePermissionsRequest) : ::Iterator(AllowedPrincipal)
      describe_vpc_endpoint_service_permissions_pages(input).flat_map do |page|
        page.allowed_principals || ::Array(AllowedPrincipal?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_vpc_endpoint_service_permissions_each_item, DescribeVpcEndpointServicePermissionsRequest, ::Iterator(AllowedPrincipal))

    def describe_vpc_peering_connections_pages(input : DescribeVpcPeeringConnectionsRequest) : ::Iterator(DescribeVpcPeeringConnectionsResponse)
      Paginators::DescribeVpcPeeringConnections.new(self, input)
    end

    define_kwargs_overload(:describe_vpc_peering_connections_pages, DescribeVpcPeeringConnectionsRequest, ::Iterator(DescribeVpcPeeringConnectionsResponse))

    def describe_vpc_peering_connections_each_item(input : DescribeVpcPeeringConnectionsRequest) : ::Iterator(VpcPeeringConnection)
      describe_vpc_peering_connections_pages(input).flat_map do |page|
        page.vpc_peering_connections || ::Array(VpcPeeringConnection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_vpc_peering_connections_each_item, DescribeVpcPeeringConnectionsRequest, ::Iterator(VpcPeeringConnection))

    def describe_vpcs_pages(input : DescribeVpcsRequest) : ::Iterator(DescribeVpcsResponse)
      Paginators::DescribeVpcs.new(self, input)
    end

    define_kwargs_overload(:describe_vpcs_pages, DescribeVpcsRequest, ::Iterator(DescribeVpcsResponse))

    def describe_vpcs_each_item(input : DescribeVpcsRequest) : ::Iterator(Vpc)
      describe_vpcs_pages(input).flat_map do |page|
        page.vpcs || ::Array(Vpc?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_vpcs_each_item, DescribeVpcsRequest, ::Iterator(Vpc))

    def describe_vpn_concentrators_pages(input : DescribeVpnConcentratorsRequest) : ::Iterator(DescribeVpnConcentratorsResponse)
      Paginators::DescribeVpnConcentrators.new(self, input)
    end

    define_kwargs_overload(:describe_vpn_concentrators_pages, DescribeVpnConcentratorsRequest, ::Iterator(DescribeVpnConcentratorsResponse))

    def describe_vpn_concentrators_each_item(input : DescribeVpnConcentratorsRequest) : ::Iterator(VpnConcentrator)
      describe_vpn_concentrators_pages(input).flat_map do |page|
        page.vpn_concentrators || ::Array(VpnConcentrator?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_vpn_concentrators_each_item, DescribeVpnConcentratorsRequest, ::Iterator(VpnConcentrator))

    def get_associated_ipv6_pool_cidrs_pages(input : GetAssociatedIpv6PoolCidrsRequest) : ::Iterator(GetAssociatedIpv6PoolCidrsResponse)
      Paginators::GetAssociatedIpv6PoolCidrs.new(self, input)
    end

    define_kwargs_overload(:get_associated_ipv6_pool_cidrs_pages, GetAssociatedIpv6PoolCidrsRequest, ::Iterator(GetAssociatedIpv6PoolCidrsResponse))

    def get_associated_ipv6_pool_cidrs_each_item(input : GetAssociatedIpv6PoolCidrsRequest) : ::Iterator(Ipv6CidrAssociation)
      get_associated_ipv6_pool_cidrs_pages(input).flat_map do |page|
        page.ipv6_cidr_associations || ::Array(Ipv6CidrAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_associated_ipv6_pool_cidrs_each_item, GetAssociatedIpv6PoolCidrsRequest, ::Iterator(Ipv6CidrAssociation))

    def get_aws_network_performance_data_pages(input : GetAwsNetworkPerformanceDataRequest) : ::Iterator(GetAwsNetworkPerformanceDataResponse)
      Paginators::GetAwsNetworkPerformanceData.new(self, input)
    end

    define_kwargs_overload(:get_aws_network_performance_data_pages, GetAwsNetworkPerformanceDataRequest, ::Iterator(GetAwsNetworkPerformanceDataResponse))

    def get_aws_network_performance_data_each_item(input : GetAwsNetworkPerformanceDataRequest) : ::Iterator(DataResponse)
      get_aws_network_performance_data_pages(input).flat_map do |page|
        page.data_responses || ::Array(DataResponse?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_aws_network_performance_data_each_item, GetAwsNetworkPerformanceDataRequest, ::Iterator(DataResponse))

    def get_capacity_manager_metric_data_pages(input : GetCapacityManagerMetricDataRequest) : ::Iterator(GetCapacityManagerMetricDataResponse)
      Paginators::GetCapacityManagerMetricData.new(self, input)
    end

    define_kwargs_overload(:get_capacity_manager_metric_data_pages, GetCapacityManagerMetricDataRequest, ::Iterator(GetCapacityManagerMetricDataResponse))

    def get_capacity_manager_metric_data_each_item(input : GetCapacityManagerMetricDataRequest) : ::Iterator(MetricDataResult)
      get_capacity_manager_metric_data_pages(input).flat_map do |page|
        page.metric_data_results || ::Array(MetricDataResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_capacity_manager_metric_data_each_item, GetCapacityManagerMetricDataRequest, ::Iterator(MetricDataResult))

    def get_capacity_manager_metric_dimensions_pages(input : GetCapacityManagerMetricDimensionsRequest) : ::Iterator(GetCapacityManagerMetricDimensionsResponse)
      Paginators::GetCapacityManagerMetricDimensions.new(self, input)
    end

    define_kwargs_overload(:get_capacity_manager_metric_dimensions_pages, GetCapacityManagerMetricDimensionsRequest, ::Iterator(GetCapacityManagerMetricDimensionsResponse))

    def get_capacity_manager_metric_dimensions_each_item(input : GetCapacityManagerMetricDimensionsRequest) : ::Iterator(CapacityManagerDimension)
      get_capacity_manager_metric_dimensions_pages(input).flat_map do |page|
        page.metric_dimension_results || ::Array(CapacityManagerDimension?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_capacity_manager_metric_dimensions_each_item, GetCapacityManagerMetricDimensionsRequest, ::Iterator(CapacityManagerDimension))

    def get_capacity_manager_monitored_tag_keys_pages(input : GetCapacityManagerMonitoredTagKeysRequest) : ::Iterator(GetCapacityManagerMonitoredTagKeysResponse)
      Paginators::GetCapacityManagerMonitoredTagKeys.new(self, input)
    end

    define_kwargs_overload(:get_capacity_manager_monitored_tag_keys_pages, GetCapacityManagerMonitoredTagKeysRequest, ::Iterator(GetCapacityManagerMonitoredTagKeysResponse))

    def get_capacity_manager_monitored_tag_keys_each_item(input : GetCapacityManagerMonitoredTagKeysRequest) : ::Iterator(CapacityManagerMonitoredTagKey)
      get_capacity_manager_monitored_tag_keys_pages(input).flat_map do |page|
        page.capacity_manager_tag_keys || ::Array(CapacityManagerMonitoredTagKey?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_capacity_manager_monitored_tag_keys_each_item, GetCapacityManagerMonitoredTagKeysRequest, ::Iterator(CapacityManagerMonitoredTagKey))

    def get_groups_for_capacity_reservation_pages(input : GetGroupsForCapacityReservationRequest) : ::Iterator(GetGroupsForCapacityReservationResponse)
      Paginators::GetGroupsForCapacityReservation.new(self, input)
    end

    define_kwargs_overload(:get_groups_for_capacity_reservation_pages, GetGroupsForCapacityReservationRequest, ::Iterator(GetGroupsForCapacityReservationResponse))

    def get_groups_for_capacity_reservation_each_item(input : GetGroupsForCapacityReservationRequest) : ::Iterator(CapacityReservationGroup)
      get_groups_for_capacity_reservation_pages(input).flat_map do |page|
        page.capacity_reservation_groups || ::Array(CapacityReservationGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_groups_for_capacity_reservation_each_item, GetGroupsForCapacityReservationRequest, ::Iterator(CapacityReservationGroup))

    def get_image_findings_pages(input : GetImageFindingsRequest) : ::Iterator(GetImageFindingsResponse)
      Paginators::GetImageFindings.new(self, input)
    end

    define_kwargs_overload(:get_image_findings_pages, GetImageFindingsRequest, ::Iterator(GetImageFindingsResponse))

    def get_image_findings_each_item(input : GetImageFindingsRequest) : ::Iterator(ImageFinding)
      get_image_findings_pages(input).flat_map do |page|
        page.image_findings || ::Array(ImageFinding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_image_findings_each_item, GetImageFindingsRequest, ::Iterator(ImageFinding))

    def get_instance_types_from_instance_requirements_pages(input : GetInstanceTypesFromInstanceRequirementsRequest) : ::Iterator(GetInstanceTypesFromInstanceRequirementsResponse)
      Paginators::GetInstanceTypesFromInstanceRequirements.new(self, input)
    end

    define_kwargs_overload(:get_instance_types_from_instance_requirements_pages, GetInstanceTypesFromInstanceRequirementsRequest, ::Iterator(GetInstanceTypesFromInstanceRequirementsResponse))

    def get_instance_types_from_instance_requirements_each_item(input : GetInstanceTypesFromInstanceRequirementsRequest) : ::Iterator(InstanceTypeInfoFromInstanceRequirements)
      get_instance_types_from_instance_requirements_pages(input).flat_map do |page|
        page.instance_types || ::Array(InstanceTypeInfoFromInstanceRequirements?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_instance_types_from_instance_requirements_each_item, GetInstanceTypesFromInstanceRequirementsRequest, ::Iterator(InstanceTypeInfoFromInstanceRequirements))

    def get_ipam_address_history_pages(input : GetIpamAddressHistoryRequest) : ::Iterator(GetIpamAddressHistoryResponse)
      Paginators::GetIpamAddressHistory.new(self, input)
    end

    define_kwargs_overload(:get_ipam_address_history_pages, GetIpamAddressHistoryRequest, ::Iterator(GetIpamAddressHistoryResponse))

    def get_ipam_address_history_each_item(input : GetIpamAddressHistoryRequest) : ::Iterator(IpamAddressHistoryRecord)
      get_ipam_address_history_pages(input).flat_map do |page|
        page.history_records || ::Array(IpamAddressHistoryRecord?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_ipam_address_history_each_item, GetIpamAddressHistoryRequest, ::Iterator(IpamAddressHistoryRecord))

    def get_ipam_discovered_accounts_pages(input : GetIpamDiscoveredAccountsRequest) : ::Iterator(GetIpamDiscoveredAccountsResponse)
      Paginators::GetIpamDiscoveredAccounts.new(self, input)
    end

    define_kwargs_overload(:get_ipam_discovered_accounts_pages, GetIpamDiscoveredAccountsRequest, ::Iterator(GetIpamDiscoveredAccountsResponse))

    def get_ipam_discovered_accounts_each_item(input : GetIpamDiscoveredAccountsRequest) : ::Iterator(IpamDiscoveredAccount)
      get_ipam_discovered_accounts_pages(input).flat_map do |page|
        page.ipam_discovered_accounts || ::Array(IpamDiscoveredAccount?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_ipam_discovered_accounts_each_item, GetIpamDiscoveredAccountsRequest, ::Iterator(IpamDiscoveredAccount))

    def get_ipam_discovered_resource_cidrs_pages(input : GetIpamDiscoveredResourceCidrsRequest) : ::Iterator(GetIpamDiscoveredResourceCidrsResponse)
      Paginators::GetIpamDiscoveredResourceCidrs.new(self, input)
    end

    define_kwargs_overload(:get_ipam_discovered_resource_cidrs_pages, GetIpamDiscoveredResourceCidrsRequest, ::Iterator(GetIpamDiscoveredResourceCidrsResponse))

    def get_ipam_discovered_resource_cidrs_each_item(input : GetIpamDiscoveredResourceCidrsRequest) : ::Iterator(IpamDiscoveredResourceCidr)
      get_ipam_discovered_resource_cidrs_pages(input).flat_map do |page|
        page.ipam_discovered_resource_cidrs || ::Array(IpamDiscoveredResourceCidr?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_ipam_discovered_resource_cidrs_each_item, GetIpamDiscoveredResourceCidrsRequest, ::Iterator(IpamDiscoveredResourceCidr))

    def get_ipam_pool_allocations_pages(input : GetIpamPoolAllocationsRequest) : ::Iterator(GetIpamPoolAllocationsResponse)
      Paginators::GetIpamPoolAllocations.new(self, input)
    end

    define_kwargs_overload(:get_ipam_pool_allocations_pages, GetIpamPoolAllocationsRequest, ::Iterator(GetIpamPoolAllocationsResponse))

    def get_ipam_pool_allocations_each_item(input : GetIpamPoolAllocationsRequest) : ::Iterator(IpamPoolAllocation)
      get_ipam_pool_allocations_pages(input).flat_map do |page|
        page.ipam_pool_allocations || ::Array(IpamPoolAllocation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_ipam_pool_allocations_each_item, GetIpamPoolAllocationsRequest, ::Iterator(IpamPoolAllocation))

    def get_ipam_pool_cidrs_pages(input : GetIpamPoolCidrsRequest) : ::Iterator(GetIpamPoolCidrsResponse)
      Paginators::GetIpamPoolCidrs.new(self, input)
    end

    define_kwargs_overload(:get_ipam_pool_cidrs_pages, GetIpamPoolCidrsRequest, ::Iterator(GetIpamPoolCidrsResponse))

    def get_ipam_pool_cidrs_each_item(input : GetIpamPoolCidrsRequest) : ::Iterator(IpamPoolCidr)
      get_ipam_pool_cidrs_pages(input).flat_map do |page|
        page.ipam_pool_cidrs || ::Array(IpamPoolCidr?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_ipam_pool_cidrs_each_item, GetIpamPoolCidrsRequest, ::Iterator(IpamPoolCidr))

    def get_ipam_prefix_list_resolver_rules_pages(input : GetIpamPrefixListResolverRulesRequest) : ::Iterator(GetIpamPrefixListResolverRulesResponse)
      Paginators::GetIpamPrefixListResolverRules.new(self, input)
    end

    define_kwargs_overload(:get_ipam_prefix_list_resolver_rules_pages, GetIpamPrefixListResolverRulesRequest, ::Iterator(GetIpamPrefixListResolverRulesResponse))

    def get_ipam_prefix_list_resolver_rules_each_item(input : GetIpamPrefixListResolverRulesRequest) : ::Iterator(IpamPrefixListResolverRule)
      get_ipam_prefix_list_resolver_rules_pages(input).flat_map do |page|
        page.rules || ::Array(IpamPrefixListResolverRule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_ipam_prefix_list_resolver_rules_each_item, GetIpamPrefixListResolverRulesRequest, ::Iterator(IpamPrefixListResolverRule))

    def get_ipam_prefix_list_resolver_version_entries_pages(input : GetIpamPrefixListResolverVersionEntriesRequest) : ::Iterator(GetIpamPrefixListResolverVersionEntriesResponse)
      Paginators::GetIpamPrefixListResolverVersionEntries.new(self, input)
    end

    define_kwargs_overload(:get_ipam_prefix_list_resolver_version_entries_pages, GetIpamPrefixListResolverVersionEntriesRequest, ::Iterator(GetIpamPrefixListResolverVersionEntriesResponse))

    def get_ipam_prefix_list_resolver_version_entries_each_item(input : GetIpamPrefixListResolverVersionEntriesRequest) : ::Iterator(IpamPrefixListResolverVersionEntry)
      get_ipam_prefix_list_resolver_version_entries_pages(input).flat_map do |page|
        page.entries || ::Array(IpamPrefixListResolverVersionEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_ipam_prefix_list_resolver_version_entries_each_item, GetIpamPrefixListResolverVersionEntriesRequest, ::Iterator(IpamPrefixListResolverVersionEntry))

    def get_ipam_prefix_list_resolver_versions_pages(input : GetIpamPrefixListResolverVersionsRequest) : ::Iterator(GetIpamPrefixListResolverVersionsResponse)
      Paginators::GetIpamPrefixListResolverVersions.new(self, input)
    end

    define_kwargs_overload(:get_ipam_prefix_list_resolver_versions_pages, GetIpamPrefixListResolverVersionsRequest, ::Iterator(GetIpamPrefixListResolverVersionsResponse))

    def get_ipam_prefix_list_resolver_versions_each_item(input : GetIpamPrefixListResolverVersionsRequest) : ::Iterator(IpamPrefixListResolverVersion)
      get_ipam_prefix_list_resolver_versions_pages(input).flat_map do |page|
        page.ipam_prefix_list_resolver_versions || ::Array(IpamPrefixListResolverVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_ipam_prefix_list_resolver_versions_each_item, GetIpamPrefixListResolverVersionsRequest, ::Iterator(IpamPrefixListResolverVersion))

    def get_ipam_resource_cidrs_pages(input : GetIpamResourceCidrsRequest) : ::Iterator(GetIpamResourceCidrsResponse)
      Paginators::GetIpamResourceCidrs.new(self, input)
    end

    define_kwargs_overload(:get_ipam_resource_cidrs_pages, GetIpamResourceCidrsRequest, ::Iterator(GetIpamResourceCidrsResponse))

    def get_ipam_resource_cidrs_each_item(input : GetIpamResourceCidrsRequest) : ::Iterator(IpamResourceCidr)
      get_ipam_resource_cidrs_pages(input).flat_map do |page|
        page.ipam_resource_cidrs || ::Array(IpamResourceCidr?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_ipam_resource_cidrs_each_item, GetIpamResourceCidrsRequest, ::Iterator(IpamResourceCidr))

    def get_managed_prefix_list_associations_pages(input : GetManagedPrefixListAssociationsRequest) : ::Iterator(GetManagedPrefixListAssociationsResponse)
      Paginators::GetManagedPrefixListAssociations.new(self, input)
    end

    define_kwargs_overload(:get_managed_prefix_list_associations_pages, GetManagedPrefixListAssociationsRequest, ::Iterator(GetManagedPrefixListAssociationsResponse))

    def get_managed_prefix_list_associations_each_item(input : GetManagedPrefixListAssociationsRequest) : ::Iterator(PrefixListAssociation)
      get_managed_prefix_list_associations_pages(input).flat_map do |page|
        page.prefix_list_associations || ::Array(PrefixListAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_managed_prefix_list_associations_each_item, GetManagedPrefixListAssociationsRequest, ::Iterator(PrefixListAssociation))

    def get_managed_prefix_list_entries_pages(input : GetManagedPrefixListEntriesRequest) : ::Iterator(GetManagedPrefixListEntriesResponse)
      Paginators::GetManagedPrefixListEntries.new(self, input)
    end

    define_kwargs_overload(:get_managed_prefix_list_entries_pages, GetManagedPrefixListEntriesRequest, ::Iterator(GetManagedPrefixListEntriesResponse))

    def get_managed_prefix_list_entries_each_item(input : GetManagedPrefixListEntriesRequest) : ::Iterator(PrefixListEntry)
      get_managed_prefix_list_entries_pages(input).flat_map do |page|
        page.entries || ::Array(PrefixListEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_managed_prefix_list_entries_each_item, GetManagedPrefixListEntriesRequest, ::Iterator(PrefixListEntry))

    def get_network_insights_access_scope_analysis_findings_pages(input : GetNetworkInsightsAccessScopeAnalysisFindingsRequest) : ::Iterator(GetNetworkInsightsAccessScopeAnalysisFindingsResponse)
      Paginators::GetNetworkInsightsAccessScopeAnalysisFindings.new(self, input)
    end

    define_kwargs_overload(:get_network_insights_access_scope_analysis_findings_pages, GetNetworkInsightsAccessScopeAnalysisFindingsRequest, ::Iterator(GetNetworkInsightsAccessScopeAnalysisFindingsResponse))

    def get_network_insights_access_scope_analysis_findings_each_item(input : GetNetworkInsightsAccessScopeAnalysisFindingsRequest) : ::Iterator(AccessScopeAnalysisFinding)
      get_network_insights_access_scope_analysis_findings_pages(input).flat_map do |page|
        page.analysis_findings || ::Array(AccessScopeAnalysisFinding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_network_insights_access_scope_analysis_findings_each_item, GetNetworkInsightsAccessScopeAnalysisFindingsRequest, ::Iterator(AccessScopeAnalysisFinding))

    def get_security_groups_for_vpc_pages(input : GetSecurityGroupsForVpcRequest) : ::Iterator(GetSecurityGroupsForVpcResponse)
      Paginators::GetSecurityGroupsForVpc.new(self, input)
    end

    define_kwargs_overload(:get_security_groups_for_vpc_pages, GetSecurityGroupsForVpcRequest, ::Iterator(GetSecurityGroupsForVpcResponse))

    def get_security_groups_for_vpc_each_item(input : GetSecurityGroupsForVpcRequest) : ::Iterator(SecurityGroupForVpc)
      get_security_groups_for_vpc_pages(input).flat_map do |page|
        page.security_group_for_vpcs || ::Array(SecurityGroupForVpc?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_security_groups_for_vpc_each_item, GetSecurityGroupsForVpcRequest, ::Iterator(SecurityGroupForVpc))

    def get_spot_placement_scores_pages(input : GetSpotPlacementScoresRequest) : ::Iterator(GetSpotPlacementScoresResponse)
      Paginators::GetSpotPlacementScores.new(self, input)
    end

    define_kwargs_overload(:get_spot_placement_scores_pages, GetSpotPlacementScoresRequest, ::Iterator(GetSpotPlacementScoresResponse))

    def get_spot_placement_scores_each_item(input : GetSpotPlacementScoresRequest) : ::Iterator(SpotPlacementScore)
      get_spot_placement_scores_pages(input).flat_map do |page|
        page.spot_placement_scores || ::Array(SpotPlacementScore?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_spot_placement_scores_each_item, GetSpotPlacementScoresRequest, ::Iterator(SpotPlacementScore))

    def get_transit_gateway_attachment_propagations_pages(input : GetTransitGatewayAttachmentPropagationsRequest) : ::Iterator(GetTransitGatewayAttachmentPropagationsResponse)
      Paginators::GetTransitGatewayAttachmentPropagations.new(self, input)
    end

    define_kwargs_overload(:get_transit_gateway_attachment_propagations_pages, GetTransitGatewayAttachmentPropagationsRequest, ::Iterator(GetTransitGatewayAttachmentPropagationsResponse))

    def get_transit_gateway_attachment_propagations_each_item(input : GetTransitGatewayAttachmentPropagationsRequest) : ::Iterator(TransitGatewayAttachmentPropagation)
      get_transit_gateway_attachment_propagations_pages(input).flat_map do |page|
        page.transit_gateway_attachment_propagations || ::Array(TransitGatewayAttachmentPropagation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_transit_gateway_attachment_propagations_each_item, GetTransitGatewayAttachmentPropagationsRequest, ::Iterator(TransitGatewayAttachmentPropagation))

    def get_transit_gateway_multicast_domain_associations_pages(input : GetTransitGatewayMulticastDomainAssociationsRequest) : ::Iterator(GetTransitGatewayMulticastDomainAssociationsResponse)
      Paginators::GetTransitGatewayMulticastDomainAssociations.new(self, input)
    end

    define_kwargs_overload(:get_transit_gateway_multicast_domain_associations_pages, GetTransitGatewayMulticastDomainAssociationsRequest, ::Iterator(GetTransitGatewayMulticastDomainAssociationsResponse))

    def get_transit_gateway_multicast_domain_associations_each_item(input : GetTransitGatewayMulticastDomainAssociationsRequest) : ::Iterator(TransitGatewayMulticastDomainAssociation)
      get_transit_gateway_multicast_domain_associations_pages(input).flat_map do |page|
        page.multicast_domain_associations || ::Array(TransitGatewayMulticastDomainAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_transit_gateway_multicast_domain_associations_each_item, GetTransitGatewayMulticastDomainAssociationsRequest, ::Iterator(TransitGatewayMulticastDomainAssociation))

    def get_transit_gateway_policy_table_associations_pages(input : GetTransitGatewayPolicyTableAssociationsRequest) : ::Iterator(GetTransitGatewayPolicyTableAssociationsResponse)
      Paginators::GetTransitGatewayPolicyTableAssociations.new(self, input)
    end

    define_kwargs_overload(:get_transit_gateway_policy_table_associations_pages, GetTransitGatewayPolicyTableAssociationsRequest, ::Iterator(GetTransitGatewayPolicyTableAssociationsResponse))

    def get_transit_gateway_policy_table_associations_each_item(input : GetTransitGatewayPolicyTableAssociationsRequest) : ::Iterator(TransitGatewayPolicyTableAssociation)
      get_transit_gateway_policy_table_associations_pages(input).flat_map do |page|
        page.associations || ::Array(TransitGatewayPolicyTableAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_transit_gateway_policy_table_associations_each_item, GetTransitGatewayPolicyTableAssociationsRequest, ::Iterator(TransitGatewayPolicyTableAssociation))

    def get_transit_gateway_policy_table_entries_pages(input : GetTransitGatewayPolicyTableEntriesRequest) : ::Iterator(GetTransitGatewayPolicyTableEntriesResponse)
      Paginators::GetTransitGatewayPolicyTableEntries.new(self, input)
    end

    define_kwargs_overload(:get_transit_gateway_policy_table_entries_pages, GetTransitGatewayPolicyTableEntriesRequest, ::Iterator(GetTransitGatewayPolicyTableEntriesResponse))

    def get_transit_gateway_policy_table_entries_each_item(input : GetTransitGatewayPolicyTableEntriesRequest) : ::Iterator(TransitGatewayPolicyTableEntry)
      get_transit_gateway_policy_table_entries_pages(input).flat_map do |page|
        page.transit_gateway_policy_table_entries || ::Array(TransitGatewayPolicyTableEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_transit_gateway_policy_table_entries_each_item, GetTransitGatewayPolicyTableEntriesRequest, ::Iterator(TransitGatewayPolicyTableEntry))

    def get_transit_gateway_prefix_list_references_pages(input : GetTransitGatewayPrefixListReferencesRequest) : ::Iterator(GetTransitGatewayPrefixListReferencesResponse)
      Paginators::GetTransitGatewayPrefixListReferences.new(self, input)
    end

    define_kwargs_overload(:get_transit_gateway_prefix_list_references_pages, GetTransitGatewayPrefixListReferencesRequest, ::Iterator(GetTransitGatewayPrefixListReferencesResponse))

    def get_transit_gateway_prefix_list_references_each_item(input : GetTransitGatewayPrefixListReferencesRequest) : ::Iterator(TransitGatewayPrefixListReference)
      get_transit_gateway_prefix_list_references_pages(input).flat_map do |page|
        page.transit_gateway_prefix_list_references || ::Array(TransitGatewayPrefixListReference?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_transit_gateway_prefix_list_references_each_item, GetTransitGatewayPrefixListReferencesRequest, ::Iterator(TransitGatewayPrefixListReference))

    def get_transit_gateway_route_table_associations_pages(input : GetTransitGatewayRouteTableAssociationsRequest) : ::Iterator(GetTransitGatewayRouteTableAssociationsResponse)
      Paginators::GetTransitGatewayRouteTableAssociations.new(self, input)
    end

    define_kwargs_overload(:get_transit_gateway_route_table_associations_pages, GetTransitGatewayRouteTableAssociationsRequest, ::Iterator(GetTransitGatewayRouteTableAssociationsResponse))

    def get_transit_gateway_route_table_associations_each_item(input : GetTransitGatewayRouteTableAssociationsRequest) : ::Iterator(TransitGatewayRouteTableAssociation)
      get_transit_gateway_route_table_associations_pages(input).flat_map do |page|
        page.associations || ::Array(TransitGatewayRouteTableAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_transit_gateway_route_table_associations_each_item, GetTransitGatewayRouteTableAssociationsRequest, ::Iterator(TransitGatewayRouteTableAssociation))

    def get_transit_gateway_route_table_propagations_pages(input : GetTransitGatewayRouteTablePropagationsRequest) : ::Iterator(GetTransitGatewayRouteTablePropagationsResponse)
      Paginators::GetTransitGatewayRouteTablePropagations.new(self, input)
    end

    define_kwargs_overload(:get_transit_gateway_route_table_propagations_pages, GetTransitGatewayRouteTablePropagationsRequest, ::Iterator(GetTransitGatewayRouteTablePropagationsResponse))

    def get_transit_gateway_route_table_propagations_each_item(input : GetTransitGatewayRouteTablePropagationsRequest) : ::Iterator(TransitGatewayRouteTablePropagation)
      get_transit_gateway_route_table_propagations_pages(input).flat_map do |page|
        page.transit_gateway_route_table_propagations || ::Array(TransitGatewayRouteTablePropagation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_transit_gateway_route_table_propagations_each_item, GetTransitGatewayRouteTablePropagationsRequest, ::Iterator(TransitGatewayRouteTablePropagation))

    def get_vpn_connection_device_types_pages(input : GetVpnConnectionDeviceTypesRequest) : ::Iterator(GetVpnConnectionDeviceTypesResponse)
      Paginators::GetVpnConnectionDeviceTypes.new(self, input)
    end

    define_kwargs_overload(:get_vpn_connection_device_types_pages, GetVpnConnectionDeviceTypesRequest, ::Iterator(GetVpnConnectionDeviceTypesResponse))

    def get_vpn_connection_device_types_each_item(input : GetVpnConnectionDeviceTypesRequest) : ::Iterator(VpnConnectionDeviceType)
      get_vpn_connection_device_types_pages(input).flat_map do |page|
        page.vpn_connection_device_types || ::Array(VpnConnectionDeviceType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_vpn_connection_device_types_each_item, GetVpnConnectionDeviceTypesRequest, ::Iterator(VpnConnectionDeviceType))

    def list_images_in_recycle_bin_pages(input : ListImagesInRecycleBinRequest) : ::Iterator(ListImagesInRecycleBinResponse)
      Paginators::ListImagesInRecycleBin.new(self, input)
    end

    define_kwargs_overload(:list_images_in_recycle_bin_pages, ListImagesInRecycleBinRequest, ::Iterator(ListImagesInRecycleBinResponse))

    def list_images_in_recycle_bin_each_item(input : ListImagesInRecycleBinRequest) : ::Iterator(ImageRecycleBinInfo)
      list_images_in_recycle_bin_pages(input).flat_map do |page|
        page.images || ::Array(ImageRecycleBinInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_images_in_recycle_bin_each_item, ListImagesInRecycleBinRequest, ::Iterator(ImageRecycleBinInfo))

    def list_snapshots_in_recycle_bin_pages(input : ListSnapshotsInRecycleBinRequest) : ::Iterator(ListSnapshotsInRecycleBinResponse)
      Paginators::ListSnapshotsInRecycleBin.new(self, input)
    end

    define_kwargs_overload(:list_snapshots_in_recycle_bin_pages, ListSnapshotsInRecycleBinRequest, ::Iterator(ListSnapshotsInRecycleBinResponse))

    def list_snapshots_in_recycle_bin_each_item(input : ListSnapshotsInRecycleBinRequest) : ::Iterator(SnapshotRecycleBinInfo)
      list_snapshots_in_recycle_bin_pages(input).flat_map do |page|
        page.snapshots || ::Array(SnapshotRecycleBinInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_snapshots_in_recycle_bin_each_item, ListSnapshotsInRecycleBinRequest, ::Iterator(SnapshotRecycleBinInfo))

    def search_local_gateway_routes_pages(input : SearchLocalGatewayRoutesRequest) : ::Iterator(SearchLocalGatewayRoutesResponse)
      Paginators::SearchLocalGatewayRoutes.new(self, input)
    end

    define_kwargs_overload(:search_local_gateway_routes_pages, SearchLocalGatewayRoutesRequest, ::Iterator(SearchLocalGatewayRoutesResponse))

    def search_local_gateway_routes_each_item(input : SearchLocalGatewayRoutesRequest) : ::Iterator(LocalGatewayRoute)
      search_local_gateway_routes_pages(input).flat_map do |page|
        page.routes || ::Array(LocalGatewayRoute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_local_gateway_routes_each_item, SearchLocalGatewayRoutesRequest, ::Iterator(LocalGatewayRoute))

    def search_transit_gateway_multicast_groups_pages(input : SearchTransitGatewayMulticastGroupsRequest) : ::Iterator(SearchTransitGatewayMulticastGroupsResponse)
      Paginators::SearchTransitGatewayMulticastGroups.new(self, input)
    end

    define_kwargs_overload(:search_transit_gateway_multicast_groups_pages, SearchTransitGatewayMulticastGroupsRequest, ::Iterator(SearchTransitGatewayMulticastGroupsResponse))

    def search_transit_gateway_multicast_groups_each_item(input : SearchTransitGatewayMulticastGroupsRequest) : ::Iterator(TransitGatewayMulticastGroup)
      search_transit_gateway_multicast_groups_pages(input).flat_map do |page|
        page.multicast_groups || ::Array(TransitGatewayMulticastGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_transit_gateway_multicast_groups_each_item, SearchTransitGatewayMulticastGroupsRequest, ::Iterator(TransitGatewayMulticastGroup))

    def search_transit_gateway_routes_pages(input : SearchTransitGatewayRoutesRequest) : ::Iterator(SearchTransitGatewayRoutesResponse)
      Paginators::SearchTransitGatewayRoutes.new(self, input)
    end

    define_kwargs_overload(:search_transit_gateway_routes_pages, SearchTransitGatewayRoutesRequest, ::Iterator(SearchTransitGatewayRoutesResponse))

    def search_transit_gateway_routes_each_item(input : SearchTransitGatewayRoutesRequest) : ::Iterator(TransitGatewayRoute)
      search_transit_gateway_routes_pages(input).flat_map do |page|
        page.routes || ::Array(TransitGatewayRoute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_transit_gateway_routes_each_item, SearchTransitGatewayRoutesRequest, ::Iterator(TransitGatewayRoute))

    def wait_until_bundle_task_complete(input : DescribeBundleTasksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeBundleTasksResponse
      AWS::Waiters.poll(
        waiter_name: "BundleTaskComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeBundleTasksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_bundle_tasks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.bundle_tasks).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.bundle_tasks).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeBundleTasksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_bundle_task_complete, DescribeBundleTasksRequest, DescribeBundleTasksResponse)

    def wait_until_conversion_task_cancelled(input : DescribeConversionTasksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeConversionTasksResponse
      AWS::Waiters.poll(
        waiter_name: "ConversionTaskCancelled",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeConversionTasksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_conversion_tasks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.conversion_tasks).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "cancelled" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeConversionTasksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_conversion_task_cancelled, DescribeConversionTasksRequest, DescribeConversionTasksResponse)

    def wait_until_conversion_task_completed(input : DescribeConversionTasksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeConversionTasksResponse
      AWS::Waiters.poll(
        waiter_name: "ConversionTaskCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeConversionTasksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_conversion_tasks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.conversion_tasks).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "completed" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.conversion_tasks).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "cancelled" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.conversion_tasks).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "cancelling" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeConversionTasksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_conversion_task_completed, DescribeConversionTasksRequest, DescribeConversionTasksResponse)

    def wait_until_conversion_task_deleted(input : DescribeConversionTasksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeConversionTasksResponse
      AWS::Waiters.poll(
        waiter_name: "ConversionTaskDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeConversionTasksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_conversion_tasks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.conversion_tasks).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeConversionTasksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_conversion_task_deleted, DescribeConversionTasksRequest, DescribeConversionTasksResponse)

    def wait_until_customer_gateway_available(input : DescribeCustomerGatewaysRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeCustomerGatewaysResponse
      AWS::Waiters.poll(
        waiter_name: "CustomerGatewayAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeCustomerGatewaysResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_customer_gateways(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.customer_gateways).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.customer_gateways).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.customer_gateways).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeCustomerGatewaysResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_customer_gateway_available, DescribeCustomerGatewaysRequest, DescribeCustomerGatewaysResponse)

    def wait_until_export_task_cancelled(input : DescribeExportTasksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeExportTasksResponse
      AWS::Waiters.poll(
        waiter_name: "ExportTaskCancelled",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeExportTasksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_export_tasks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.export_tasks).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "cancelled" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeExportTasksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_export_task_cancelled, DescribeExportTasksRequest, DescribeExportTasksResponse)

    def wait_until_export_task_completed(input : DescribeExportTasksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeExportTasksResponse
      AWS::Waiters.poll(
        waiter_name: "ExportTaskCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeExportTasksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_export_tasks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.export_tasks).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "completed" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeExportTasksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_export_task_completed, DescribeExportTasksRequest, DescribeExportTasksResponse)

    def wait_until_image_available(input : DescribeImagesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeImagesResponse
      AWS::Waiters.poll(
        waiter_name: "ImageAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeImagesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_images(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.images).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.images).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeImagesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_image_available, DescribeImagesRequest, DescribeImagesResponse)

    def wait_until_image_exists(input : DescribeImagesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeImagesResponse
      AWS::Waiters.poll(
        waiter_name: "ImageExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeImagesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_images(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.images)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) == true))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidAMIID.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeImagesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_image_exists, DescribeImagesRequest, DescribeImagesResponse)

    def wait_until_image_usage_report_available(input : DescribeImageUsageReportsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeImageUsageReportsResponse
      AWS::Waiters.poll(
        waiter_name: "ImageUsageReportAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeImageUsageReportsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_image_usage_reports(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.image_usage_reports).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.image_usage_reports).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeImageUsageReportsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_image_usage_report_available, DescribeImageUsageReportsRequest, DescribeImageUsageReportsResponse)

    def wait_until_snapshot_imported(input : DescribeImportSnapshotTasksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeImportSnapshotTasksResponse
      AWS::Waiters.poll(
        waiter_name: "SnapshotImported",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeImportSnapshotTasksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_import_snapshot_tasks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.import_snapshot_tasks).try(&.map { |__el| __el.try(&.snapshot_task_detail) }).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "completed" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.import_snapshot_tasks).try(&.map { |__el| __el.try(&.snapshot_task_detail) }).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "error" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeImportSnapshotTasksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_snapshot_imported, DescribeImportSnapshotTasksRequest, DescribeImportSnapshotTasksResponse)

    def wait_until_instance_exists(input : DescribeInstancesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeInstancesResponse
      AWS::Waiters.poll(
        waiter_name: "InstanceExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeInstancesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_instances(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.reservations)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) == true))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidInstanceID.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeInstancesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_instance_exists, DescribeInstancesRequest, DescribeInstancesResponse)

    def wait_until_instance_running(input : DescribeInstancesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeInstancesResponse
      AWS::Waiters.poll(
        waiter_name: "InstanceRunning",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeInstancesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_instances(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.reservations).try(&.map { |__el| __el.try(&.instances) }).try(&.flat_map { |__el| __el || ([] of typeof(__el.not_nil!.first)) }).try(&.map { |__el| __el.try(&.state) }).try(&.map { |__el| __el.try(&.name) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "running" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.reservations).try(&.map { |__el| __el.try(&.instances) }).try(&.flat_map { |__el| __el || ([] of typeof(__el.not_nil!.first)) }).try(&.map { |__el| __el.try(&.state) }).try(&.map { |__el| __el.try(&.name) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "shutting-down" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.reservations).try(&.map { |__el| __el.try(&.instances) }).try(&.flat_map { |__el| __el || ([] of typeof(__el.not_nil!.first)) }).try(&.map { |__el| __el.try(&.state) }).try(&.map { |__el| __el.try(&.name) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "terminated" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.reservations).try(&.map { |__el| __el.try(&.instances) }).try(&.flat_map { |__el| __el || ([] of typeof(__el.not_nil!.first)) }).try(&.map { |__el| __el.try(&.state) }).try(&.map { |__el| __el.try(&.name) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "stopping" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidInstanceID.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeInstancesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_instance_running, DescribeInstancesRequest, DescribeInstancesResponse)

    def wait_until_instance_stopped(input : DescribeInstancesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeInstancesResponse
      AWS::Waiters.poll(
        waiter_name: "InstanceStopped",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeInstancesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_instances(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.reservations).try(&.map { |__el| __el.try(&.instances) }).try(&.flat_map { |__el| __el || ([] of typeof(__el.not_nil!.first)) }).try(&.map { |__el| __el.try(&.state) }).try(&.map { |__el| __el.try(&.name) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "stopped" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.reservations).try(&.map { |__el| __el.try(&.instances) }).try(&.flat_map { |__el| __el || ([] of typeof(__el.not_nil!.first)) }).try(&.map { |__el| __el.try(&.state) }).try(&.map { |__el| __el.try(&.name) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "pending" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.reservations).try(&.map { |__el| __el.try(&.instances) }).try(&.flat_map { |__el| __el || ([] of typeof(__el.not_nil!.first)) }).try(&.map { |__el| __el.try(&.state) }).try(&.map { |__el| __el.try(&.name) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "terminated" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeInstancesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_instance_stopped, DescribeInstancesRequest, DescribeInstancesResponse)

    def wait_until_instance_terminated(input : DescribeInstancesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeInstancesResponse
      AWS::Waiters.poll(
        waiter_name: "InstanceTerminated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeInstancesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_instances(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.reservations).try(&.map { |__el| __el.try(&.instances) }).try(&.flat_map { |__el| __el || ([] of typeof(__el.not_nil!.first)) }).try(&.map { |__el| __el.try(&.state) }).try(&.map { |__el| __el.try(&.name) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "terminated" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.reservations).try(&.map { |__el| __el.try(&.instances) }).try(&.flat_map { |__el| __el || ([] of typeof(__el.not_nil!.first)) }).try(&.map { |__el| __el.try(&.state) }).try(&.map { |__el| __el.try(&.name) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "pending" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.reservations).try(&.map { |__el| __el.try(&.instances) }).try(&.flat_map { |__el| __el || ([] of typeof(__el.not_nil!.first)) }).try(&.map { |__el| __el.try(&.state) }).try(&.map { |__el| __el.try(&.name) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "stopping" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeInstancesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_instance_terminated, DescribeInstancesRequest, DescribeInstancesResponse)

    def wait_until_instance_status_ok(input : DescribeInstanceStatusRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeInstanceStatusResponse
      AWS::Waiters.poll(
        waiter_name: "InstanceStatusOk",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeInstanceStatusResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_instance_status(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.instance_statuses).try(&.map { |__el| __el.try(&.instance_status) }).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "ok" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidInstanceID.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeInstanceStatusResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_instance_status_ok, DescribeInstanceStatusRequest, DescribeInstanceStatusResponse)

    def wait_until_system_status_ok(input : DescribeInstanceStatusRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeInstanceStatusResponse
      AWS::Waiters.poll(
        waiter_name: "SystemStatusOk",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeInstanceStatusResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_instance_status(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.instance_statuses).try(&.map { |__el| __el.try(&.system_status) }).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "ok" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeInstanceStatusResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_system_status_ok, DescribeInstanceStatusRequest, DescribeInstanceStatusResponse)

    def wait_until_internet_gateway_exists(input : DescribeInternetGatewaysRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeInternetGatewaysResponse
      AWS::Waiters.poll(
        waiter_name: "InternetGatewayExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeInternetGatewaysResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_internet_gateways(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.internet_gateways).try(&.map { |__el| __el.try(&.internet_gateway_id) })).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) == true))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidInternetGateway.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeInternetGatewaysResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_internet_gateway_exists, DescribeInternetGatewaysRequest, DescribeInternetGatewaysResponse)

    def wait_until_key_pair_exists(input : DescribeKeyPairsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeKeyPairsResponse
      AWS::Waiters.poll(
        waiter_name: "KeyPairExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeKeyPairsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_key_pairs(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.key_pairs).try(&.map { |__el| __el.try(&.key_name) })).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) == true))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidKeyPair.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeKeyPairsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_key_pair_exists, DescribeKeyPairsRequest, DescribeKeyPairsResponse)

    def wait_until_nat_gateway_available(input : DescribeNatGatewaysRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeNatGatewaysResponse
      AWS::Waiters.poll(
        waiter_name: "NatGatewayAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeNatGatewaysResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_nat_gateways(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.nat_gateways).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.nat_gateways).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.nat_gateways).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.nat_gateways).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "NatGatewayNotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeNatGatewaysResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_nat_gateway_available, DescribeNatGatewaysRequest, DescribeNatGatewaysResponse)

    def wait_until_nat_gateway_deleted(input : DescribeNatGatewaysRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeNatGatewaysResponse?
      AWS::Waiters.poll(
        waiter_name: "NatGatewayDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeNatGatewaysResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_nat_gateways(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.nat_gateways).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "NatGatewayNotFound"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeNatGatewaysResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_nat_gateway_deleted, DescribeNatGatewaysRequest, DescribeNatGatewaysResponse?)

    def wait_until_network_interface_available(input : DescribeNetworkInterfacesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeNetworkInterfacesResponse
      AWS::Waiters.poll(
        waiter_name: "NetworkInterfaceAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeNetworkInterfacesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_network_interfaces(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.network_interfaces).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidNetworkInterfaceID.NotFound"))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeNetworkInterfacesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_network_interface_available, DescribeNetworkInterfacesRequest, DescribeNetworkInterfacesResponse)

    def wait_until_secondary_network_acl_association_create_complete(input : DescribeSecondaryNetworkAclAssociationsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSecondaryNetworkAclAssociationsResponse
      AWS::Waiters.poll(
        waiter_name: "SecondaryNetworkAclAssociationCreateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSecondaryNetworkAclAssociationsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_secondary_network_acl_associations(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_network_acl_associations).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "create-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_network_acl_associations).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "create-failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidSecondaryNetworkAclAssociationId.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeSecondaryNetworkAclAssociationsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_secondary_network_acl_association_create_complete, DescribeSecondaryNetworkAclAssociationsRequest, DescribeSecondaryNetworkAclAssociationsResponse)

    def wait_until_secondary_network_acl_association_delete_complete(input : DescribeSecondaryNetworkAclAssociationsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSecondaryNetworkAclAssociationsResponse
      AWS::Waiters.poll(
        waiter_name: "SecondaryNetworkAclAssociationDeleteComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSecondaryNetworkAclAssociationsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_secondary_network_acl_associations(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_network_acl_associations).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "delete-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_network_acl_associations).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "delete-failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeSecondaryNetworkAclAssociationsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_secondary_network_acl_association_delete_complete, DescribeSecondaryNetworkAclAssociationsRequest, DescribeSecondaryNetworkAclAssociationsResponse)

    def wait_until_secondary_network_acl_create_complete(input : DescribeSecondaryNetworkAclsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSecondaryNetworkAclsResponse
      AWS::Waiters.poll(
        waiter_name: "SecondaryNetworkAclCreateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSecondaryNetworkAclsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_secondary_network_acls(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_network_acls).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "create-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_network_acls).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "create-failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidSecondaryNetworkAclId.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeSecondaryNetworkAclsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_secondary_network_acl_create_complete, DescribeSecondaryNetworkAclsRequest, DescribeSecondaryNetworkAclsResponse)

    def wait_until_secondary_network_acl_delete_complete(input : DescribeSecondaryNetworkAclsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSecondaryNetworkAclsResponse
      AWS::Waiters.poll(
        waiter_name: "SecondaryNetworkAclDeleteComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSecondaryNetworkAclsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_secondary_network_acls(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_network_acls).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "delete-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_network_acls).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "delete-failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeSecondaryNetworkAclsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_secondary_network_acl_delete_complete, DescribeSecondaryNetworkAclsRequest, DescribeSecondaryNetworkAclsResponse)

    def wait_until_secondary_network_create_complete(input : DescribeSecondaryNetworksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSecondaryNetworksResponse
      AWS::Waiters.poll(
        waiter_name: "SecondaryNetworkCreateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSecondaryNetworksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_secondary_networks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_networks).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "create-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_networks).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "create-failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidSecondaryNetworkId.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeSecondaryNetworksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_secondary_network_create_complete, DescribeSecondaryNetworksRequest, DescribeSecondaryNetworksResponse)

    def wait_until_secondary_network_delete_complete(input : DescribeSecondaryNetworksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSecondaryNetworksResponse
      AWS::Waiters.poll(
        waiter_name: "SecondaryNetworkDeleteComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSecondaryNetworksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_secondary_networks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_networks).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "delete-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_networks).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "delete-failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeSecondaryNetworksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_secondary_network_delete_complete, DescribeSecondaryNetworksRequest, DescribeSecondaryNetworksResponse)

    def wait_until_secondary_subnet_create_complete(input : DescribeSecondarySubnetsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSecondarySubnetsResponse
      AWS::Waiters.poll(
        waiter_name: "SecondarySubnetCreateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSecondarySubnetsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_secondary_subnets(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_subnets).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "create-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_subnets).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "create-failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_subnets).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "delete-failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidSecondarySubnetId.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeSecondarySubnetsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_secondary_subnet_create_complete, DescribeSecondarySubnetsRequest, DescribeSecondarySubnetsResponse)

    def wait_until_secondary_subnet_delete_complete(input : DescribeSecondarySubnetsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSecondarySubnetsResponse
      AWS::Waiters.poll(
        waiter_name: "SecondarySubnetDeleteComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSecondarySubnetsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_secondary_subnets(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_subnets).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "delete-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.secondary_subnets).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "delete-failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeSecondarySubnetsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_secondary_subnet_delete_complete, DescribeSecondarySubnetsRequest, DescribeSecondarySubnetsResponse)

    def wait_until_security_group_exists(input : DescribeSecurityGroupsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSecurityGroupsResponse
      AWS::Waiters.poll(
        waiter_name: "SecurityGroupExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSecurityGroupsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_security_groups(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.security_groups).try(&.map { |__el| __el.try(&.group_id) })).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) == true))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidGroup.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeSecurityGroupsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_security_group_exists, DescribeSecurityGroupsRequest, DescribeSecurityGroupsResponse)

    def wait_until_security_group_vpc_association_associated(input : DescribeSecurityGroupVpcAssociationsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSecurityGroupVpcAssociationsResponse
      AWS::Waiters.poll(
        waiter_name: "SecurityGroupVpcAssociationAssociated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSecurityGroupVpcAssociationsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_security_group_vpc_associations(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.security_group_vpc_associations).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "associated" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.security_group_vpc_associations).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "associating" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.security_group_vpc_associations).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "association-failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeSecurityGroupVpcAssociationsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_security_group_vpc_association_associated, DescribeSecurityGroupVpcAssociationsRequest, DescribeSecurityGroupVpcAssociationsResponse)

    def wait_until_security_group_vpc_association_disassociated(input : DescribeSecurityGroupVpcAssociationsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSecurityGroupVpcAssociationsResponse
      AWS::Waiters.poll(
        waiter_name: "SecurityGroupVpcAssociationDisassociated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSecurityGroupVpcAssociationsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_security_group_vpc_associations(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.security_group_vpc_associations).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "disassociated" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.security_group_vpc_associations).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "disassociating" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.security_group_vpc_associations).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "disassociation-failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.security_group_vpc_associations)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l == __cmp_r } }) == true))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeSecurityGroupVpcAssociationsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_security_group_vpc_association_disassociated, DescribeSecurityGroupVpcAssociationsRequest, DescribeSecurityGroupVpcAssociationsResponse)

    def wait_until_snapshot_completed(input : DescribeSnapshotsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSnapshotsResponse
      AWS::Waiters.poll(
        waiter_name: "SnapshotCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSnapshotsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_snapshots(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.snapshots).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "completed" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.snapshots).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "error" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeSnapshotsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_snapshot_completed, DescribeSnapshotsRequest, DescribeSnapshotsResponse)

    def wait_until_spot_instance_request_fulfilled(input : DescribeSpotInstanceRequestsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSpotInstanceRequestsResponse
      AWS::Waiters.poll(
        waiter_name: "SpotInstanceRequestFulfilled",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSpotInstanceRequestsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_spot_instance_requests(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.spot_instance_requests).try(&.map { |__el| __el.try(&.status) }).try(&.map { |__el| __el.try(&.code) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "fulfilled" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.spot_instance_requests).try(&.map { |__el| __el.try(&.status) }).try(&.map { |__el| __el.try(&.code) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "request-canceled-and-instance-running" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.spot_instance_requests).try(&.map { |__el| __el.try(&.status) }).try(&.map { |__el| __el.try(&.code) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "schedule-expired" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.spot_instance_requests).try(&.map { |__el| __el.try(&.status) }).try(&.map { |__el| __el.try(&.code) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "canceled-before-fulfillment" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.spot_instance_requests).try(&.map { |__el| __el.try(&.status) }).try(&.map { |__el| __el.try(&.code) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "bad-parameters" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.spot_instance_requests).try(&.map { |__el| __el.try(&.status) }).try(&.map { |__el| __el.try(&.code) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "system-error" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidSpotInstanceRequestID.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeSpotInstanceRequestsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_spot_instance_request_fulfilled, DescribeSpotInstanceRequestsRequest, DescribeSpotInstanceRequestsResponse)

    def wait_until_store_image_task_complete(input : DescribeStoreImageTasksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeStoreImageTasksResponse
      AWS::Waiters.poll(
        waiter_name: "StoreImageTaskComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeStoreImageTasksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_store_image_tasks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.store_image_task_results).try(&.map { |__el| __el.try(&.store_task_state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "Completed" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.store_image_task_results).try(&.map { |__el| __el.try(&.store_task_state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.store_image_task_results).try(&.map { |__el| __el.try(&.store_task_state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "InProgress" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeStoreImageTasksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_store_image_task_complete, DescribeStoreImageTasksRequest, DescribeStoreImageTasksResponse)

    def wait_until_subnet_available(input : DescribeSubnetsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSubnetsResponse
      AWS::Waiters.poll(
        waiter_name: "SubnetAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSubnetsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_subnets(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.subnets).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeSubnetsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_subnet_available, DescribeSubnetsRequest, DescribeSubnetsResponse)

    def wait_until_virtual_edge_network_gateway_route_table_association_create_complete(input : DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsResponse
      AWS::Waiters.poll(
        waiter_name: "VirtualEdgeNetworkGatewayRouteTableAssociationCreateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_virtual_edge_network_gateway_route_table_associations(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_gateway_route_table_associations).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "create-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_gateway_route_table_associations).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "create-failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidVirtualEdgeNetworkGatewayRouteTableAssociationId.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_virtual_edge_network_gateway_route_table_association_create_complete, DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsRequest, DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsResponse)

    def wait_until_virtual_edge_network_gateway_route_table_association_delete_complete(input : DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsResponse
      AWS::Waiters.poll(
        waiter_name: "VirtualEdgeNetworkGatewayRouteTableAssociationDeleteComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_virtual_edge_network_gateway_route_table_associations(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_gateway_route_table_associations).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "delete-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_gateway_route_table_associations).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "delete-failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_virtual_edge_network_gateway_route_table_association_delete_complete, DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsRequest, DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsResponse)

    def wait_until_virtual_edge_network_gateway_route_table_create_complete(input : DescribeVirtualEdgeNetworkGatewayRouteTablesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVirtualEdgeNetworkGatewayRouteTablesResponse
      AWS::Waiters.poll(
        waiter_name: "VirtualEdgeNetworkGatewayRouteTableCreateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVirtualEdgeNetworkGatewayRouteTablesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_virtual_edge_network_gateway_route_tables(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_gateway_route_tables).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "create-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_gateway_route_tables).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "create-failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidVirtualEdgeNetworkGatewayRouteTableId.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVirtualEdgeNetworkGatewayRouteTablesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_virtual_edge_network_gateway_route_table_create_complete, DescribeVirtualEdgeNetworkGatewayRouteTablesRequest, DescribeVirtualEdgeNetworkGatewayRouteTablesResponse)

    def wait_until_virtual_edge_network_gateway_route_table_delete_complete(input : DescribeVirtualEdgeNetworkGatewayRouteTablesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVirtualEdgeNetworkGatewayRouteTablesResponse
      AWS::Waiters.poll(
        waiter_name: "VirtualEdgeNetworkGatewayRouteTableDeleteComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVirtualEdgeNetworkGatewayRouteTablesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_virtual_edge_network_gateway_route_tables(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_gateway_route_tables).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "delete-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_gateway_route_tables).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "delete-failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVirtualEdgeNetworkGatewayRouteTablesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_virtual_edge_network_gateway_route_table_delete_complete, DescribeVirtualEdgeNetworkGatewayRouteTablesRequest, DescribeVirtualEdgeNetworkGatewayRouteTablesResponse)

    def wait_until_virtual_edge_network_gateway_create_complete(input : DescribeVirtualEdgeNetworkGatewaysRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVirtualEdgeNetworkGatewaysResponse
      AWS::Waiters.poll(
        waiter_name: "VirtualEdgeNetworkGatewayCreateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVirtualEdgeNetworkGatewaysResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_virtual_edge_network_gateways(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_gateways).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "create-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_gateways).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "create-failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidVirtualEdgeNetworkGatewayId.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVirtualEdgeNetworkGatewaysResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_virtual_edge_network_gateway_create_complete, DescribeVirtualEdgeNetworkGatewaysRequest, DescribeVirtualEdgeNetworkGatewaysResponse)

    def wait_until_virtual_edge_network_gateway_delete_complete(input : DescribeVirtualEdgeNetworkGatewaysRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVirtualEdgeNetworkGatewaysResponse
      AWS::Waiters.poll(
        waiter_name: "VirtualEdgeNetworkGatewayDeleteComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVirtualEdgeNetworkGatewaysResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_virtual_edge_network_gateways(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_gateways).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "delete-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_gateways).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "delete-failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVirtualEdgeNetworkGatewaysResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_virtual_edge_network_gateway_delete_complete, DescribeVirtualEdgeNetworkGatewaysRequest, DescribeVirtualEdgeNetworkGatewaysResponse)

    def wait_until_virtual_edge_network_route_server_peer_create_complete(input : DescribeVirtualEdgeNetworkRouteServerPeersRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVirtualEdgeNetworkRouteServerPeersResponse
      AWS::Waiters.poll(
        waiter_name: "VirtualEdgeNetworkRouteServerPeerCreateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVirtualEdgeNetworkRouteServerPeersResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_virtual_edge_network_route_server_peers(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_route_server_peers).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "create-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_route_server_peers).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "create-failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidVirtualEdgeNetworkRouteServerPeerId.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVirtualEdgeNetworkRouteServerPeersResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_virtual_edge_network_route_server_peer_create_complete, DescribeVirtualEdgeNetworkRouteServerPeersRequest, DescribeVirtualEdgeNetworkRouteServerPeersResponse)

    def wait_until_virtual_edge_network_route_server_peer_delete_complete(input : DescribeVirtualEdgeNetworkRouteServerPeersRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVirtualEdgeNetworkRouteServerPeersResponse
      AWS::Waiters.poll(
        waiter_name: "VirtualEdgeNetworkRouteServerPeerDeleteComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVirtualEdgeNetworkRouteServerPeersResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_virtual_edge_network_route_server_peers(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_route_server_peers).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "delete-complete" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.virtual_edge_network_route_server_peers).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "delete-failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVirtualEdgeNetworkRouteServerPeersResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_virtual_edge_network_route_server_peer_delete_complete, DescribeVirtualEdgeNetworkRouteServerPeersRequest, DescribeVirtualEdgeNetworkRouteServerPeersResponse)

    def wait_until_volume_available(input : DescribeVolumesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVolumesResponse
      AWS::Waiters.poll(
        waiter_name: "VolumeAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVolumesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_volumes(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.volumes).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.volumes).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVolumesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_volume_available, DescribeVolumesRequest, DescribeVolumesResponse)

    def wait_until_volume_deleted(input : DescribeVolumesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVolumesResponse?
      AWS::Waiters.poll(
        waiter_name: "VolumeDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVolumesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_volumes(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.volumes).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidVolume.NotFound"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVolumesResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_volume_deleted, DescribeVolumesRequest, DescribeVolumesResponse?)

    def wait_until_volume_in_use(input : DescribeVolumesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVolumesResponse
      AWS::Waiters.poll(
        waiter_name: "VolumeInUse",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVolumesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_volumes(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.volumes).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "in-use" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.volumes).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVolumesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_volume_in_use, DescribeVolumesRequest, DescribeVolumesResponse)

    def wait_until_vpc_peering_connection_deleted(input : DescribeVpcPeeringConnectionsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVpcPeeringConnectionsResponse?
      AWS::Waiters.poll(
        waiter_name: "VpcPeeringConnectionDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVpcPeeringConnectionsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_vpc_peering_connections(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.vpc_peering_connections).try(&.map { |__el| __el.try(&.status) }).try(&.map { |__el| __el.try(&.code) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidVpcPeeringConnectionID.NotFound"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVpcPeeringConnectionsResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_vpc_peering_connection_deleted, DescribeVpcPeeringConnectionsRequest, DescribeVpcPeeringConnectionsResponse?)

    def wait_until_vpc_peering_connection_exists(input : DescribeVpcPeeringConnectionsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVpcPeeringConnectionsResponse
      AWS::Waiters.poll(
        waiter_name: "VpcPeeringConnectionExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVpcPeeringConnectionsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_vpc_peering_connections(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && (__succeeded)
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidVpcPeeringConnectionID.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVpcPeeringConnectionsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_vpc_peering_connection_exists, DescribeVpcPeeringConnectionsRequest, DescribeVpcPeeringConnectionsResponse)

    def wait_until_vpc_available(input : DescribeVpcsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVpcsResponse
      AWS::Waiters.poll(
        waiter_name: "VpcAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVpcsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_vpcs(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.vpcs).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVpcsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_vpc_available, DescribeVpcsRequest, DescribeVpcsResponse)

    def wait_until_vpc_exists(input : DescribeVpcsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVpcsResponse
      AWS::Waiters.poll(
        waiter_name: "VpcExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVpcsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_vpcs(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && (__succeeded)
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidVpcID.NotFound"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVpcsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_vpc_exists, DescribeVpcsRequest, DescribeVpcsResponse)

    def wait_until_vpn_connection_available(input : DescribeVpnConnectionsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVpnConnectionsResponse
      AWS::Waiters.poll(
        waiter_name: "VpnConnectionAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVpnConnectionsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_vpn_connections(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.vpn_connections).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.vpn_connections).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.vpn_connections).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVpnConnectionsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_vpn_connection_available, DescribeVpnConnectionsRequest, DescribeVpnConnectionsResponse)

    def wait_until_vpn_connection_deleted(input : DescribeVpnConnectionsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeVpnConnectionsResponse
      AWS::Waiters.poll(
        waiter_name: "VpnConnectionDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeVpnConnectionsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_vpn_connections(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.vpn_connections).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.vpn_connections).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "pending" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeVpnConnectionsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_vpn_connection_deleted, DescribeVpnConnectionsRequest, DescribeVpnConnectionsResponse)

    def wait_until_password_data_available(input : GetPasswordDataRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetPasswordDataResponse
      AWS::Waiters.poll(
        waiter_name: "PasswordDataAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetPasswordDataResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_password_data(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.password_data)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) == true))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetPasswordDataResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_password_data_available, GetPasswordDataRequest, GetPasswordDataResponse)
    OPERATIONS = {
      {name: :accept_address_transfer, input: AcceptAddressTransferRequest, output: AcceptAddressTransferResponse, kind: :request},
      {name: :accept_capacity_reservation_billing_ownership, input: AcceptCapacityReservationBillingOwnershipRequest, output: AcceptCapacityReservationBillingOwnershipResponse, kind: :request},
      {name: :accept_reserved_instances_exchange_quote, input: AcceptReservedInstancesExchangeQuoteRequest, output: AcceptReservedInstancesExchangeQuoteResponse, kind: :request},
      {name: :accept_transit_gateway_client_vpn_attachment, input: AcceptTransitGatewayClientVpnAttachmentRequest, output: AcceptTransitGatewayClientVpnAttachmentResponse, kind: :request},
      {name: :accept_transit_gateway_multicast_domain_associations, input: AcceptTransitGatewayMulticastDomainAssociationsRequest, output: AcceptTransitGatewayMulticastDomainAssociationsResponse, kind: :request},
      {name: :accept_transit_gateway_peering_attachment, input: AcceptTransitGatewayPeeringAttachmentRequest, output: AcceptTransitGatewayPeeringAttachmentResponse, kind: :request},
      {name: :accept_transit_gateway_sse_connect_attachment, input: AcceptTransitGatewaySseConnectAttachmentRequest, output: AcceptTransitGatewaySseConnectAttachmentResponse, kind: :request},
      {name: :accept_transit_gateway_vpc_attachment, input: AcceptTransitGatewayVpcAttachmentRequest, output: AcceptTransitGatewayVpcAttachmentResponse, kind: :request},
      {name: :accept_vpc_endpoint_connections, input: AcceptVpcEndpointConnectionsRequest, output: AcceptVpcEndpointConnectionsResponse, kind: :request},
      {name: :accept_vpc_peering_connection, input: AcceptVpcPeeringConnectionRequest, output: AcceptVpcPeeringConnectionResponse, kind: :request},
      {name: :advertise_byoip_cidr, input: AdvertiseByoipCidrRequest, output: AdvertiseByoipCidrResponse, kind: :request},
      {name: :allocate_address, input: AllocateAddressRequest, output: AllocateAddressResponse, kind: :request},
      {name: :allocate_hosts, input: AllocateHostsRequest, output: AllocateHostsResponse, kind: :request},
      {name: :allocate_ipam_pool_cidr, input: AllocateIpamPoolCidrRequest, output: AllocateIpamPoolCidrResponse, kind: :request},
      {name: :apply_security_groups_to_client_vpn_target_network, input: ApplySecurityGroupsToClientVpnTargetNetworkRequest, output: ApplySecurityGroupsToClientVpnTargetNetworkResponse, kind: :request},
      {name: :assign_ipv6_addresses, input: AssignIpv6AddressesRequest, output: AssignIpv6AddressesResponse, kind: :request},
      {name: :assign_private_ip_addresses, input: AssignPrivateIpAddressesRequest, output: AssignPrivateIpAddressesResponse, kind: :request},
      {name: :assign_private_nat_gateway_address, input: AssignPrivateNatGatewayAddressRequest, output: AssignPrivateNatGatewayAddressResponse, kind: :request},
      {name: :associate_address, input: AssociateAddressRequest, output: AssociateAddressResponse, kind: :request},
      {name: :associate_application_status_check, input: AssociateApplicationStatusCheckRequest, output: AssociateApplicationStatusCheckResponse, kind: :request},
      {name: :associate_capacity_reservation_billing_owner, input: AssociateCapacityReservationBillingOwnerRequest, output: AssociateCapacityReservationBillingOwnerResponse, kind: :request},
      {name: :associate_client_vpn_target_network, input: AssociateClientVpnTargetNetworkRequest, output: AssociateClientVpnTargetNetworkResponse, kind: :request},
      {name: :associate_dhcp_options, input: AssociateDhcpOptionsRequest, output: Nil, kind: :request},
      {name: :associate_enclave_certificate_iam_role, input: AssociateEnclaveCertificateIamRoleRequest, output: AssociateEnclaveCertificateIamRoleResponse, kind: :request},
      {name: :associate_iam_instance_profile, input: AssociateIamInstanceProfileRequest, output: AssociateIamInstanceProfileResponse, kind: :request},
      {name: :associate_instance_event_window, input: AssociateInstanceEventWindowRequest, output: AssociateInstanceEventWindowResponse, kind: :request},
      {name: :associate_ipam_byoasn, input: AssociateIpamByoasnRequest, output: AssociateIpamByoasnResponse, kind: :request},
      {name: :associate_ipam_resource_discovery, input: AssociateIpamResourceDiscoveryRequest, output: AssociateIpamResourceDiscoveryResponse, kind: :request},
      {name: :associate_kms_key_id, input: AssociateKmsKeyIdRequest, output: AssociateKmsKeyIdResponse, kind: :request},
      {name: :associate_nat_gateway_address, input: AssociateNatGatewayAddressRequest, output: AssociateNatGatewayAddressResponse, kind: :request},
      {name: :associate_networking_flex_cost_allocation_policy, input: AssociateNetworkingFlexCostAllocationPolicyRequest, output: AssociateNetworkingFlexCostAllocationPolicyResponse, kind: :request},
      {name: :associate_route_server, input: AssociateRouteServerRequest, output: AssociateRouteServerResponse, kind: :request},
      {name: :associate_route_table, input: AssociateRouteTableRequest, output: AssociateRouteTableResponse, kind: :request},
      {name: :associate_security_group_vpc, input: AssociateSecurityGroupVpcRequest, output: AssociateSecurityGroupVpcResponse, kind: :request},
      {name: :associate_subnet_cidr_block, input: AssociateSubnetCidrBlockRequest, output: AssociateSubnetCidrBlockResponse, kind: :request},
      {name: :associate_transit_gateway_multicast_domain, input: AssociateTransitGatewayMulticastDomainRequest, output: AssociateTransitGatewayMulticastDomainResponse, kind: :request},
      {name: :associate_transit_gateway_policy_table, input: AssociateTransitGatewayPolicyTableRequest, output: AssociateTransitGatewayPolicyTableResponse, kind: :request},
      {name: :associate_transit_gateway_route_table, input: AssociateTransitGatewayRouteTableRequest, output: AssociateTransitGatewayRouteTableResponse, kind: :request},
      {name: :associate_trunk_interface, input: AssociateTrunkInterfaceRequest, output: AssociateTrunkInterfaceResponse, kind: :request},
      {name: :associate_vpc_cidr_block, input: AssociateVpcCidrBlockRequest, output: AssociateVpcCidrBlockResponse, kind: :request},
      {name: :attach_classic_link_vpc, input: AttachClassicLinkVpcRequest, output: AttachClassicLinkVpcResponse, kind: :request},
      {name: :attach_image_watermark, input: AttachImageWatermarkRequest, output: AttachImageWatermarkResponse, kind: :request},
      {name: :attach_internet_gateway, input: AttachInternetGatewayRequest, output: Nil, kind: :request},
      {name: :attach_network_interface, input: AttachNetworkInterfaceRequest, output: AttachNetworkInterfaceResponse, kind: :request},
      {name: :attach_verified_access_trust_provider, input: AttachVerifiedAccessTrustProviderRequest, output: AttachVerifiedAccessTrustProviderResponse, kind: :request},
      {name: :attach_volume, input: AttachVolumeRequest, output: VolumeAttachment, kind: :request},
      {name: :attach_vpn_gateway, input: AttachVpnGatewayRequest, output: AttachVpnGatewayResponse, kind: :request},
      {name: :authorize_client_vpn_ingress, input: AuthorizeClientVpnIngressRequest, output: AuthorizeClientVpnIngressResponse, kind: :request},
      {name: :authorize_security_group_egress, input: AuthorizeSecurityGroupEgressRequest, output: AuthorizeSecurityGroupEgressResponse, kind: :request},
      {name: :authorize_security_group_ingress, input: AuthorizeSecurityGroupIngressRequest, output: AuthorizeSecurityGroupIngressResponse, kind: :request},
      {name: :batch_modify_ipam_routing_policy_registrations, input: BatchModifyIpamRoutingPolicyRegistrationsRequest, output: BatchModifyIpamRoutingPolicyRegistrationsResponse, kind: :request},
      {name: :bundle_instance, input: BundleInstanceRequest, output: BundleInstanceResponse, kind: :request},
      {name: :cancel_bundle_task, input: CancelBundleTaskRequest, output: CancelBundleTaskResponse, kind: :request},
      {name: :cancel_capacity_reservation, input: CancelCapacityReservationRequest, output: CancelCapacityReservationResponse, kind: :request},
      {name: :cancel_capacity_reservation_fleets, input: CancelCapacityReservationFleetsRequest, output: CancelCapacityReservationFleetsResponse, kind: :request},
      {name: :cancel_conversion_task, input: CancelConversionRequest, output: Nil, kind: :request},
      {name: :cancel_declarative_policies_report, input: CancelDeclarativePoliciesReportRequest, output: CancelDeclarativePoliciesReportResponse, kind: :request},
      {name: :cancel_export_task, input: CancelExportTaskRequest, output: Nil, kind: :request},
      {name: :cancel_image_launch_permission, input: CancelImageLaunchPermissionRequest, output: CancelImageLaunchPermissionResponse, kind: :request},
      {name: :cancel_import_task, input: CancelImportTaskRequest, output: CancelImportTaskResponse, kind: :request},
      {name: :cancel_reserved_instances_listing, input: CancelReservedInstancesListingRequest, output: CancelReservedInstancesListingResponse, kind: :request},
      {name: :cancel_spot_fleet_requests, input: CancelSpotFleetRequestsRequest, output: CancelSpotFleetRequestsResponse, kind: :request},
      {name: :cancel_spot_instance_requests, input: CancelSpotInstanceRequestsRequest, output: CancelSpotInstanceRequestsResponse, kind: :request},
      {name: :confirm_product_instance, input: ConfirmProductInstanceRequest, output: ConfirmProductInstanceResponse, kind: :request},
      {name: :copy_fpga_image, input: CopyFpgaImageRequest, output: CopyFpgaImageResponse, kind: :request},
      {name: :copy_image, input: CopyImageRequest, output: CopyImageResponse, kind: :request},
      {name: :copy_snapshot, input: CopySnapshotRequest, output: CopySnapshotResponse, kind: :request},
      {name: :copy_volumes, input: CopyVolumesRequest, output: CopyVolumesResponse, kind: :request},
      {name: :create_application_status_check, input: CreateApplicationStatusCheckRequest, output: CreateApplicationStatusCheckResponse, kind: :request},
      {name: :create_capacity_manager_data_export, input: CreateCapacityManagerDataExportRequest, output: CreateCapacityManagerDataExportResponse, kind: :request},
      {name: :create_capacity_reservation, input: CreateCapacityReservationRequest, output: CreateCapacityReservationResponse, kind: :request},
      {name: :create_capacity_reservation_by_splitting, input: CreateCapacityReservationBySplittingRequest, output: CreateCapacityReservationBySplittingResponse, kind: :request},
      {name: :create_capacity_reservation_cancellation_quote, input: CreateCapacityReservationCancellationQuoteRequest, output: CreateCapacityReservationCancellationQuoteResponse, kind: :request},
      {name: :create_capacity_reservation_date_change_quote, input: CreateCapacityReservationDateChangeQuoteRequest, output: CreateCapacityReservationDateChangeQuoteResponse, kind: :request},
      {name: :create_capacity_reservation_fleet, input: CreateCapacityReservationFleetRequest, output: CreateCapacityReservationFleetResponse, kind: :request},
      {name: :create_carrier_gateway, input: CreateCarrierGatewayRequest, output: CreateCarrierGatewayResponse, kind: :request},
      {name: :create_client_vpn_endpoint, input: CreateClientVpnEndpointRequest, output: CreateClientVpnEndpointResponse, kind: :request},
      {name: :create_client_vpn_route, input: CreateClientVpnRouteRequest, output: CreateClientVpnRouteResponse, kind: :request},
      {name: :create_coip_cidr, input: CreateCoipCidrRequest, output: CreateCoipCidrResponse, kind: :request},
      {name: :create_coip_pool, input: CreateCoipPoolRequest, output: CreateCoipPoolResponse, kind: :request},
      {name: :create_customer_gateway, input: CreateCustomerGatewayRequest, output: CreateCustomerGatewayResponse, kind: :request},
      {name: :create_default_subnet, input: CreateDefaultSubnetRequest, output: CreateDefaultSubnetResponse, kind: :request},
      {name: :create_default_vpc, input: CreateDefaultVpcRequest, output: CreateDefaultVpcResponse, kind: :request},
      {name: :create_delegate_mac_volume_ownership_task, input: CreateDelegateMacVolumeOwnershipTaskRequest, output: CreateDelegateMacVolumeOwnershipTaskResponse, kind: :request},
      {name: :create_dhcp_options, input: CreateDhcpOptionsRequest, output: CreateDhcpOptionsResponse, kind: :request},
      {name: :create_egress_only_internet_gateway, input: CreateEgressOnlyInternetGatewayRequest, output: CreateEgressOnlyInternetGatewayResponse, kind: :request},
      {name: :create_fleet, input: CreateFleetRequest, output: CreateFleetResponse, kind: :request},
      {name: :create_flow_logs, input: CreateFlowLogsRequest, output: CreateFlowLogsResponse, kind: :request},
      {name: :create_fpga_image, input: CreateFpgaImageRequest, output: CreateFpgaImageResponse, kind: :request},
      {name: :create_image, input: CreateImageRequest, output: CreateImageResponse, kind: :request},
      {name: :create_image_usage_report, input: CreateImageUsageReportRequest, output: CreateImageUsageReportResponse, kind: :request},
      {name: :create_instance_connect_endpoint, input: CreateInstanceConnectEndpointRequest, output: CreateInstanceConnectEndpointResponse, kind: :request},
      {name: :create_instance_event_window, input: CreateInstanceEventWindowRequest, output: CreateInstanceEventWindowResponse, kind: :request},
      {name: :create_instance_export_task, input: CreateInstanceExportTaskRequest, output: CreateInstanceExportTaskResponse, kind: :request},
      {name: :create_internet_gateway, input: CreateInternetGatewayRequest, output: CreateInternetGatewayResponse, kind: :request},
      {name: :create_interruptible_capacity_reservation_allocation, input: CreateInterruptibleCapacityReservationAllocationRequest, output: CreateInterruptibleCapacityReservationAllocationResponse, kind: :request},
      {name: :create_ipam, input: CreateIpamRequest, output: CreateIpamResponse, kind: :request},
      {name: :create_ipam_external_resource_verification_token, input: CreateIpamExternalResourceVerificationTokenRequest, output: CreateIpamExternalResourceVerificationTokenResponse, kind: :request},
      {name: :create_ipam_internet_registry_association, input: CreateIpamInternetRegistryAssociationRequest, output: CreateIpamInternetRegistryAssociationResponse, kind: :request},
      {name: :create_ipam_policy, input: CreateIpamPolicyRequest, output: CreateIpamPolicyResponse, kind: :request},
      {name: :create_ipam_pool, input: CreateIpamPoolRequest, output: CreateIpamPoolResponse, kind: :request},
      {name: :create_ipam_prefix_list_resolver, input: CreateIpamPrefixListResolverRequest, output: CreateIpamPrefixListResolverResponse, kind: :request},
      {name: :create_ipam_prefix_list_resolver_target, input: CreateIpamPrefixListResolverTargetRequest, output: CreateIpamPrefixListResolverTargetResponse, kind: :request},
      {name: :create_ipam_resource_discovery, input: CreateIpamResourceDiscoveryRequest, output: CreateIpamResourceDiscoveryResponse, kind: :request},
      {name: :create_ipam_routing_policy_registration, input: CreateIpamRoutingPolicyRegistrationRequest, output: CreateIpamRoutingPolicyRegistrationResponse, kind: :request},
      {name: :create_ipam_scope, input: CreateIpamScopeRequest, output: CreateIpamScopeResponse, kind: :request},
      {name: :create_key_pair, input: CreateKeyPairRequest, output: KeyPair, kind: :request},
      {name: :create_launch_template, input: CreateLaunchTemplateRequest, output: CreateLaunchTemplateResponse, kind: :request},
      {name: :create_launch_template_version, input: CreateLaunchTemplateVersionRequest, output: CreateLaunchTemplateVersionResponse, kind: :request},
      {name: :create_local_gateway_route, input: CreateLocalGatewayRouteRequest, output: CreateLocalGatewayRouteResponse, kind: :request},
      {name: :create_local_gateway_route_table, input: CreateLocalGatewayRouteTableRequest, output: CreateLocalGatewayRouteTableResponse, kind: :request},
      {name: :create_local_gateway_route_table_virtual_interface_group_association, input: CreateLocalGatewayRouteTableVirtualInterfaceGroupAssociationRequest, output: CreateLocalGatewayRouteTableVirtualInterfaceGroupAssociationResponse, kind: :request},
      {name: :create_local_gateway_route_table_vpc_association, input: CreateLocalGatewayRouteTableVpcAssociationRequest, output: CreateLocalGatewayRouteTableVpcAssociationResponse, kind: :request},
      {name: :create_local_gateway_virtual_interface, input: CreateLocalGatewayVirtualInterfaceRequest, output: CreateLocalGatewayVirtualInterfaceResponse, kind: :request},
      {name: :create_local_gateway_virtual_interface_group, input: CreateLocalGatewayVirtualInterfaceGroupRequest, output: CreateLocalGatewayVirtualInterfaceGroupResponse, kind: :request},
      {name: :create_mac_system_integrity_protection_modification_task, input: CreateMacSystemIntegrityProtectionModificationTaskRequest, output: CreateMacSystemIntegrityProtectionModificationTaskResponse, kind: :request},
      {name: :create_managed_prefix_list, input: CreateManagedPrefixListRequest, output: CreateManagedPrefixListResponse, kind: :request},
      {name: :create_metric_category, input: CreateMetricCategoryRequest, output: CreateMetricCategoryResponse, kind: :request},
      {name: :create_nat_gateway, input: CreateNatGatewayRequest, output: CreateNatGatewayResponse, kind: :request},
      {name: :create_network_acl, input: CreateNetworkAclRequest, output: CreateNetworkAclResponse, kind: :request},
      {name: :create_network_acl_entry, input: CreateNetworkAclEntryRequest, output: Nil, kind: :request},
      {name: :create_networking_flex_cost_allocation_policy, input: CreateNetworkingFlexCostAllocationPolicyRequest, output: CreateNetworkingFlexCostAllocationPolicyResponse, kind: :request},
      {name: :create_network_insights_access_scope, input: CreateNetworkInsightsAccessScopeRequest, output: CreateNetworkInsightsAccessScopeResponse, kind: :request},
      {name: :create_network_insights_path, input: CreateNetworkInsightsPathRequest, output: CreateNetworkInsightsPathResponse, kind: :request},
      {name: :create_network_interface, input: CreateNetworkInterfaceRequest, output: CreateNetworkInterfaceResponse, kind: :request},
      {name: :create_network_interface_permission, input: CreateNetworkInterfacePermissionRequest, output: CreateNetworkInterfacePermissionResponse, kind: :request},
      {name: :create_placement_group, input: CreatePlacementGroupRequest, output: CreatePlacementGroupResponse, kind: :request},
      {name: :create_public_ipv4_pool, input: CreatePublicIpv4PoolRequest, output: CreatePublicIpv4PoolResponse, kind: :request},
      {name: :create_replace_root_volume_task, input: CreateReplaceRootVolumeTaskRequest, output: CreateReplaceRootVolumeTaskResponse, kind: :request},
      {name: :create_reserved_instances_listing, input: CreateReservedInstancesListingRequest, output: CreateReservedInstancesListingResponse, kind: :request},
      {name: :create_restore_image_task, input: CreateRestoreImageTaskRequest, output: CreateRestoreImageTaskResponse, kind: :request},
      {name: :create_route, input: CreateRouteRequest, output: CreateRouteResponse, kind: :request},
      {name: :create_route_server, input: CreateRouteServerRequest, output: CreateRouteServerResponse, kind: :request},
      {name: :create_route_server_endpoint, input: CreateRouteServerEndpointRequest, output: CreateRouteServerEndpointResponse, kind: :request},
      {name: :create_route_server_peer, input: CreateRouteServerPeerRequest, output: CreateRouteServerPeerResponse, kind: :request},
      {name: :create_route_table, input: CreateRouteTableRequest, output: CreateRouteTableResponse, kind: :request},
      {name: :create_secondary_network, input: CreateSecondaryNetworkRequest, output: CreateSecondaryNetworkResponse, kind: :request},
      {name: :create_secondary_network_acl, input: CreateSecondaryNetworkAclRequest, output: CreateSecondaryNetworkAclResponse, kind: :request},
      {name: :create_secondary_network_acl_association, input: CreateSecondaryNetworkAclAssociationRequest, output: CreateSecondaryNetworkAclAssociationResponse, kind: :request},
      {name: :create_secondary_network_acl_entries, input: CreateSecondaryNetworkAclEntriesRequest, output: CreateSecondaryNetworkAclEntriesResponse, kind: :request},
      {name: :create_secondary_subnet, input: CreateSecondarySubnetRequest, output: CreateSecondarySubnetResponse, kind: :request},
      {name: :create_security_group, input: CreateSecurityGroupRequest, output: CreateSecurityGroupResponse, kind: :request},
      {name: :create_snapshot, input: CreateSnapshotRequest, output: Snapshot, kind: :request},
      {name: :create_snapshots, input: CreateSnapshotsRequest, output: CreateSnapshotsResponse, kind: :request},
      {name: :create_spot_datafeed_subscription, input: CreateSpotDatafeedSubscriptionRequest, output: CreateSpotDatafeedSubscriptionResponse, kind: :request},
      {name: :create_store_image_task, input: CreateStoreImageTaskRequest, output: CreateStoreImageTaskResponse, kind: :request},
      {name: :create_subnet, input: CreateSubnetRequest, output: CreateSubnetResponse, kind: :request},
      {name: :create_subnet_cidr_reservation, input: CreateSubnetCidrReservationRequest, output: CreateSubnetCidrReservationResponse, kind: :request},
      {name: :create_tags, input: CreateTagsRequest, output: Nil, kind: :request},
      {name: :create_traffic_mirror_filter, input: CreateTrafficMirrorFilterRequest, output: CreateTrafficMirrorFilterResponse, kind: :request},
      {name: :create_traffic_mirror_filter_rule, input: CreateTrafficMirrorFilterRuleRequest, output: CreateTrafficMirrorFilterRuleResponse, kind: :request},
      {name: :create_traffic_mirror_session, input: CreateTrafficMirrorSessionRequest, output: CreateTrafficMirrorSessionResponse, kind: :request},
      {name: :create_traffic_mirror_target, input: CreateTrafficMirrorTargetRequest, output: CreateTrafficMirrorTargetResponse, kind: :request},
      {name: :create_transit_gateway, input: CreateTransitGatewayRequest, output: CreateTransitGatewayResponse, kind: :request},
      {name: :create_transit_gateway_connect, input: CreateTransitGatewayConnectRequest, output: CreateTransitGatewayConnectResponse, kind: :request},
      {name: :create_transit_gateway_connect_peer, input: CreateTransitGatewayConnectPeerRequest, output: CreateTransitGatewayConnectPeerResponse, kind: :request},
      {name: :create_transit_gateway_metering_policy, input: CreateTransitGatewayMeteringPolicyRequest, output: CreateTransitGatewayMeteringPolicyResponse, kind: :request},
      {name: :create_transit_gateway_metering_policy_entry, input: CreateTransitGatewayMeteringPolicyEntryRequest, output: CreateTransitGatewayMeteringPolicyEntryResponse, kind: :request},
      {name: :create_transit_gateway_multicast_domain, input: CreateTransitGatewayMulticastDomainRequest, output: CreateTransitGatewayMulticastDomainResponse, kind: :request},
      {name: :create_transit_gateway_network_function_attachment, input: CreateTransitGatewayNetworkFunctionAttachmentRequest, output: CreateTransitGatewayNetworkFunctionAttachmentResponse, kind: :request},
      {name: :create_transit_gateway_peering_attachment, input: CreateTransitGatewayPeeringAttachmentRequest, output: CreateTransitGatewayPeeringAttachmentResponse, kind: :request},
      {name: :create_transit_gateway_policy_table, input: CreateTransitGatewayPolicyTableRequest, output: CreateTransitGatewayPolicyTableResponse, kind: :request},
      {name: :create_transit_gateway_policy_table_entry, input: CreateTransitGatewayPolicyTableEntryRequest, output: CreateTransitGatewayPolicyTableEntryResponse, kind: :request},
      {name: :create_transit_gateway_prefix_list_reference, input: CreateTransitGatewayPrefixListReferenceRequest, output: CreateTransitGatewayPrefixListReferenceResponse, kind: :request},
      {name: :create_transit_gateway_route, input: CreateTransitGatewayRouteRequest, output: CreateTransitGatewayRouteResponse, kind: :request},
      {name: :create_transit_gateway_route_table, input: CreateTransitGatewayRouteTableRequest, output: CreateTransitGatewayRouteTableResponse, kind: :request},
      {name: :create_transit_gateway_route_table_announcement, input: CreateTransitGatewayRouteTableAnnouncementRequest, output: CreateTransitGatewayRouteTableAnnouncementResponse, kind: :request},
      {name: :create_transit_gateway_vpc_attachment, input: CreateTransitGatewayVpcAttachmentRequest, output: CreateTransitGatewayVpcAttachmentResponse, kind: :request},
      {name: :create_verified_access_endpoint, input: CreateVerifiedAccessEndpointRequest, output: CreateVerifiedAccessEndpointResponse, kind: :request},
      {name: :create_verified_access_group, input: CreateVerifiedAccessGroupRequest, output: CreateVerifiedAccessGroupResponse, kind: :request},
      {name: :create_verified_access_instance, input: CreateVerifiedAccessInstanceRequest, output: CreateVerifiedAccessInstanceResponse, kind: :request},
      {name: :create_verified_access_trust_provider, input: CreateVerifiedAccessTrustProviderRequest, output: CreateVerifiedAccessTrustProviderResponse, kind: :request},
      {name: :create_virtual_edge_network_gateway, input: CreateVirtualEdgeNetworkGatewayRequest, output: CreateVirtualEdgeNetworkGatewayResponse, kind: :request},
      {name: :create_virtual_edge_network_gateway_allowed_advertisement, input: CreateVirtualEdgeNetworkGatewayAllowedAdvertisementRequest, output: CreateVirtualEdgeNetworkGatewayAllowedAdvertisementResponse, kind: :request},
      {name: :create_virtual_edge_network_gateway_routes, input: CreateVirtualEdgeNetworkGatewayRoutesRequest, output: CreateVirtualEdgeNetworkGatewayRoutesResponse, kind: :request},
      {name: :create_virtual_edge_network_gateway_route_table, input: CreateVirtualEdgeNetworkGatewayRouteTableRequest, output: CreateVirtualEdgeNetworkGatewayRouteTableResponse, kind: :request},
      {name: :create_virtual_edge_network_gateway_route_table_association, input: CreateVirtualEdgeNetworkGatewayRouteTableAssociationRequest, output: CreateVirtualEdgeNetworkGatewayRouteTableAssociationResponse, kind: :request},
      {name: :create_virtual_edge_network_route_server_peer, input: CreateVirtualEdgeNetworkRouteServerPeerRequest, output: CreateVirtualEdgeNetworkRouteServerPeerResponse, kind: :request},
      {name: :create_volume, input: CreateVolumeRequest, output: Volume, kind: :request},
      {name: :create_vpc, input: CreateVpcRequest, output: CreateVpcResponse, kind: :request},
      {name: :create_vpc_block_public_access_exclusion, input: CreateVpcBlockPublicAccessExclusionRequest, output: CreateVpcBlockPublicAccessExclusionResponse, kind: :request},
      {name: :create_vpc_encryption_control, input: CreateVpcEncryptionControlRequest, output: CreateVpcEncryptionControlResponse, kind: :request},
      {name: :create_vpc_endpoint, input: CreateVpcEndpointRequest, output: CreateVpcEndpointResponse, kind: :request},
      {name: :create_vpc_endpoint_connection_notification, input: CreateVpcEndpointConnectionNotificationRequest, output: CreateVpcEndpointConnectionNotificationResponse, kind: :request},
      {name: :create_vpc_endpoint_service_configuration, input: CreateVpcEndpointServiceConfigurationRequest, output: CreateVpcEndpointServiceConfigurationResponse, kind: :request},
      {name: :create_vpc_peering_connection, input: CreateVpcPeeringConnectionRequest, output: CreateVpcPeeringConnectionResponse, kind: :request},
      {name: :create_vpn_concentrator, input: CreateVpnConcentratorRequest, output: CreateVpnConcentratorResponse, kind: :request},
      {name: :create_vpn_connection, input: CreateVpnConnectionRequest, output: CreateVpnConnectionResponse, kind: :request},
      {name: :create_vpn_connection_route, input: CreateVpnConnectionRouteRequest, output: Nil, kind: :request},
      {name: :create_vpn_gateway, input: CreateVpnGatewayRequest, output: CreateVpnGatewayResponse, kind: :request},
      {name: :delete_application_status_check, input: DeleteApplicationStatusCheckRequest, output: DeleteApplicationStatusCheckResponse, kind: :request},
      {name: :delete_capacity_manager_data_export, input: DeleteCapacityManagerDataExportRequest, output: DeleteCapacityManagerDataExportResponse, kind: :request},
      {name: :delete_carrier_gateway, input: DeleteCarrierGatewayRequest, output: DeleteCarrierGatewayResponse, kind: :request},
      {name: :delete_client_vpn_endpoint, input: DeleteClientVpnEndpointRequest, output: DeleteClientVpnEndpointResponse, kind: :request},
      {name: :delete_client_vpn_endpoint_authorization_policy, input: DeleteClientVpnEndpointAuthorizationPolicyRequest, output: DeleteClientVpnEndpointAuthorizationPolicyResponse, kind: :request},
      {name: :delete_client_vpn_route, input: DeleteClientVpnRouteRequest, output: DeleteClientVpnRouteResponse, kind: :request},
      {name: :delete_coip_cidr, input: DeleteCoipCidrRequest, output: DeleteCoipCidrResponse, kind: :request},
      {name: :delete_coip_pool, input: DeleteCoipPoolRequest, output: DeleteCoipPoolResponse, kind: :request},
      {name: :delete_customer_gateway, input: DeleteCustomerGatewayRequest, output: Nil, kind: :request},
      {name: :delete_dhcp_options, input: DeleteDhcpOptionsRequest, output: Nil, kind: :request},
      {name: :delete_egress_only_internet_gateway, input: DeleteEgressOnlyInternetGatewayRequest, output: DeleteEgressOnlyInternetGatewayResponse, kind: :request},
      {name: :delete_fleets, input: DeleteFleetsRequest, output: DeleteFleetsResponse, kind: :request},
      {name: :delete_flow_logs, input: DeleteFlowLogsRequest, output: DeleteFlowLogsResponse, kind: :request},
      {name: :delete_fpga_image, input: DeleteFpgaImageRequest, output: DeleteFpgaImageResponse, kind: :request},
      {name: :delete_image_usage_report, input: DeleteImageUsageReportRequest, output: DeleteImageUsageReportResponse, kind: :request},
      {name: :delete_instance_connect_endpoint, input: DeleteInstanceConnectEndpointRequest, output: DeleteInstanceConnectEndpointResponse, kind: :request},
      {name: :delete_instance_event_window, input: DeleteInstanceEventWindowRequest, output: DeleteInstanceEventWindowResponse, kind: :request},
      {name: :delete_internet_gateway, input: DeleteInternetGatewayRequest, output: Nil, kind: :request},
      {name: :delete_ipam, input: DeleteIpamRequest, output: DeleteIpamResponse, kind: :request},
      {name: :delete_ipam_external_resource_verification_token, input: DeleteIpamExternalResourceVerificationTokenRequest, output: DeleteIpamExternalResourceVerificationTokenResponse, kind: :request},
      {name: :delete_ipam_internet_registry_association, input: DeleteIpamInternetRegistryAssociationRequest, output: DeleteIpamInternetRegistryAssociationResponse, kind: :request},
      {name: :delete_ipam_policy, input: DeleteIpamPolicyRequest, output: DeleteIpamPolicyResponse, kind: :request},
      {name: :delete_ipam_pool, input: DeleteIpamPoolRequest, output: DeleteIpamPoolResponse, kind: :request},
      {name: :delete_ipam_prefix_list_resolver, input: DeleteIpamPrefixListResolverRequest, output: DeleteIpamPrefixListResolverResponse, kind: :request},
      {name: :delete_ipam_prefix_list_resolver_target, input: DeleteIpamPrefixListResolverTargetRequest, output: DeleteIpamPrefixListResolverTargetResponse, kind: :request},
      {name: :delete_ipam_resource_discovery, input: DeleteIpamResourceDiscoveryRequest, output: DeleteIpamResourceDiscoveryResponse, kind: :request},
      {name: :delete_ipam_routing_policy_registration, input: DeleteIpamRoutingPolicyRegistrationRequest, output: DeleteIpamRoutingPolicyRegistrationResponse, kind: :request},
      {name: :delete_ipam_scope, input: DeleteIpamScopeRequest, output: DeleteIpamScopeResponse, kind: :request},
      {name: :delete_key_pair, input: DeleteKeyPairRequest, output: DeleteKeyPairResponse, kind: :request},
      {name: :delete_launch_template, input: DeleteLaunchTemplateRequest, output: DeleteLaunchTemplateResponse, kind: :request},
      {name: :delete_launch_template_versions, input: DeleteLaunchTemplateVersionsRequest, output: DeleteLaunchTemplateVersionsResponse, kind: :request},
      {name: :delete_local_gateway_route, input: DeleteLocalGatewayRouteRequest, output: DeleteLocalGatewayRouteResponse, kind: :request},
      {name: :delete_local_gateway_route_table, input: DeleteLocalGatewayRouteTableRequest, output: DeleteLocalGatewayRouteTableResponse, kind: :request},
      {name: :delete_local_gateway_route_table_virtual_interface_group_association, input: DeleteLocalGatewayRouteTableVirtualInterfaceGroupAssociationRequest, output: DeleteLocalGatewayRouteTableVirtualInterfaceGroupAssociationResponse, kind: :request},
      {name: :delete_local_gateway_route_table_vpc_association, input: DeleteLocalGatewayRouteTableVpcAssociationRequest, output: DeleteLocalGatewayRouteTableVpcAssociationResponse, kind: :request},
      {name: :delete_local_gateway_virtual_interface, input: DeleteLocalGatewayVirtualInterfaceRequest, output: DeleteLocalGatewayVirtualInterfaceResponse, kind: :request},
      {name: :delete_local_gateway_virtual_interface_group, input: DeleteLocalGatewayVirtualInterfaceGroupRequest, output: DeleteLocalGatewayVirtualInterfaceGroupResponse, kind: :request},
      {name: :delete_managed_prefix_list, input: DeleteManagedPrefixListRequest, output: DeleteManagedPrefixListResponse, kind: :request},
      {name: :delete_metric_category, input: DeleteMetricCategoryRequest, output: DeleteMetricCategoryResponse, kind: :request},
      {name: :delete_nat_gateway, input: DeleteNatGatewayRequest, output: DeleteNatGatewayResponse, kind: :request},
      {name: :delete_network_acl, input: DeleteNetworkAclRequest, output: Nil, kind: :request},
      {name: :delete_network_acl_entry, input: DeleteNetworkAclEntryRequest, output: Nil, kind: :request},
      {name: :delete_networking_flex_cost_allocation_policies, input: DeleteNetworkingFlexCostAllocationPoliciesRequest, output: DeleteNetworkingFlexCostAllocationPoliciesResponse, kind: :request},
      {name: :delete_network_insights_access_scope, input: DeleteNetworkInsightsAccessScopeRequest, output: DeleteNetworkInsightsAccessScopeResponse, kind: :request},
      {name: :delete_network_insights_access_scope_analysis, input: DeleteNetworkInsightsAccessScopeAnalysisRequest, output: DeleteNetworkInsightsAccessScopeAnalysisResponse, kind: :request},
      {name: :delete_network_insights_analysis, input: DeleteNetworkInsightsAnalysisRequest, output: DeleteNetworkInsightsAnalysisResponse, kind: :request},
      {name: :delete_network_insights_path, input: DeleteNetworkInsightsPathRequest, output: DeleteNetworkInsightsPathResponse, kind: :request},
      {name: :delete_network_interface, input: DeleteNetworkInterfaceRequest, output: Nil, kind: :request},
      {name: :delete_network_interface_permission, input: DeleteNetworkInterfacePermissionRequest, output: DeleteNetworkInterfacePermissionResponse, kind: :request},
      {name: :delete_placement_group, input: DeletePlacementGroupRequest, output: Nil, kind: :request},
      {name: :delete_public_ipv4_pool, input: DeletePublicIpv4PoolRequest, output: DeletePublicIpv4PoolResponse, kind: :request},
      {name: :delete_queued_reserved_instances, input: DeleteQueuedReservedInstancesRequest, output: DeleteQueuedReservedInstancesResponse, kind: :request},
      {name: :delete_route, input: DeleteRouteRequest, output: Nil, kind: :request},
      {name: :delete_route_server, input: DeleteRouteServerRequest, output: DeleteRouteServerResponse, kind: :request},
      {name: :delete_route_server_endpoint, input: DeleteRouteServerEndpointRequest, output: DeleteRouteServerEndpointResponse, kind: :request},
      {name: :delete_route_server_peer, input: DeleteRouteServerPeerRequest, output: DeleteRouteServerPeerResponse, kind: :request},
      {name: :delete_route_table, input: DeleteRouteTableRequest, output: Nil, kind: :request},
      {name: :delete_secondary_network, input: DeleteSecondaryNetworkRequest, output: DeleteSecondaryNetworkResponse, kind: :request},
      {name: :delete_secondary_network_acl, input: DeleteSecondaryNetworkAclRequest, output: DeleteSecondaryNetworkAclResponse, kind: :request},
      {name: :delete_secondary_network_acl_association, input: DeleteSecondaryNetworkAclAssociationRequest, output: DeleteSecondaryNetworkAclAssociationResponse, kind: :request},
      {name: :delete_secondary_network_acl_entries, input: DeleteSecondaryNetworkAclEntriesRequest, output: DeleteSecondaryNetworkAclEntriesResponse, kind: :request},
      {name: :delete_secondary_subnet, input: DeleteSecondarySubnetRequest, output: DeleteSecondarySubnetResponse, kind: :request},
      {name: :delete_security_group, input: DeleteSecurityGroupRequest, output: DeleteSecurityGroupResponse, kind: :request},
      {name: :delete_snapshot, input: DeleteSnapshotRequest, output: Nil, kind: :request},
      {name: :delete_spot_datafeed_subscription, input: DeleteSpotDatafeedSubscriptionRequest, output: Nil, kind: :request},
      {name: :delete_subnet, input: DeleteSubnetRequest, output: Nil, kind: :request},
      {name: :delete_subnet_cidr_reservation, input: DeleteSubnetCidrReservationRequest, output: DeleteSubnetCidrReservationResponse, kind: :request},
      {name: :delete_tags, input: DeleteTagsRequest, output: Nil, kind: :request},
      {name: :delete_traffic_mirror_filter, input: DeleteTrafficMirrorFilterRequest, output: DeleteTrafficMirrorFilterResponse, kind: :request},
      {name: :delete_traffic_mirror_filter_rule, input: DeleteTrafficMirrorFilterRuleRequest, output: DeleteTrafficMirrorFilterRuleResponse, kind: :request},
      {name: :delete_traffic_mirror_session, input: DeleteTrafficMirrorSessionRequest, output: DeleteTrafficMirrorSessionResponse, kind: :request},
      {name: :delete_traffic_mirror_target, input: DeleteTrafficMirrorTargetRequest, output: DeleteTrafficMirrorTargetResponse, kind: :request},
      {name: :delete_transit_gateway, input: DeleteTransitGatewayRequest, output: DeleteTransitGatewayResponse, kind: :request},
      {name: :delete_transit_gateway_client_vpn_attachment, input: DeleteTransitGatewayClientVpnAttachmentRequest, output: DeleteTransitGatewayClientVpnAttachmentResponse, kind: :request},
      {name: :delete_transit_gateway_connect, input: DeleteTransitGatewayConnectRequest, output: DeleteTransitGatewayConnectResponse, kind: :request},
      {name: :delete_transit_gateway_connect_peer, input: DeleteTransitGatewayConnectPeerRequest, output: DeleteTransitGatewayConnectPeerResponse, kind: :request},
      {name: :delete_transit_gateway_metering_policy, input: DeleteTransitGatewayMeteringPolicyRequest, output: DeleteTransitGatewayMeteringPolicyResponse, kind: :request},
      {name: :delete_transit_gateway_metering_policy_entry, input: DeleteTransitGatewayMeteringPolicyEntryRequest, output: DeleteTransitGatewayMeteringPolicyEntryResponse, kind: :request},
      {name: :delete_transit_gateway_multicast_domain, input: DeleteTransitGatewayMulticastDomainRequest, output: DeleteTransitGatewayMulticastDomainResponse, kind: :request},
      {name: :delete_transit_gateway_network_function_attachment, input: DeleteTransitGatewayNetworkFunctionAttachmentRequest, output: DeleteTransitGatewayNetworkFunctionAttachmentResponse, kind: :request},
      {name: :delete_transit_gateway_peering_attachment, input: DeleteTransitGatewayPeeringAttachmentRequest, output: DeleteTransitGatewayPeeringAttachmentResponse, kind: :request},
      {name: :delete_transit_gateway_policy_table, input: DeleteTransitGatewayPolicyTableRequest, output: DeleteTransitGatewayPolicyTableResponse, kind: :request},
      {name: :delete_transit_gateway_policy_table_entry, input: DeleteTransitGatewayPolicyTableEntryRequest, output: DeleteTransitGatewayPolicyTableEntryResponse, kind: :request},
      {name: :delete_transit_gateway_prefix_list_reference, input: DeleteTransitGatewayPrefixListReferenceRequest, output: DeleteTransitGatewayPrefixListReferenceResponse, kind: :request},
      {name: :delete_transit_gateway_route, input: DeleteTransitGatewayRouteRequest, output: DeleteTransitGatewayRouteResponse, kind: :request},
      {name: :delete_transit_gateway_route_table, input: DeleteTransitGatewayRouteTableRequest, output: DeleteTransitGatewayRouteTableResponse, kind: :request},
      {name: :delete_transit_gateway_route_table_announcement, input: DeleteTransitGatewayRouteTableAnnouncementRequest, output: DeleteTransitGatewayRouteTableAnnouncementResponse, kind: :request},
      {name: :delete_transit_gateway_vpc_attachment, input: DeleteTransitGatewayVpcAttachmentRequest, output: DeleteTransitGatewayVpcAttachmentResponse, kind: :request},
      {name: :delete_verified_access_endpoint, input: DeleteVerifiedAccessEndpointRequest, output: DeleteVerifiedAccessEndpointResponse, kind: :request},
      {name: :delete_verified_access_group, input: DeleteVerifiedAccessGroupRequest, output: DeleteVerifiedAccessGroupResponse, kind: :request},
      {name: :delete_verified_access_instance, input: DeleteVerifiedAccessInstanceRequest, output: DeleteVerifiedAccessInstanceResponse, kind: :request},
      {name: :delete_verified_access_trust_provider, input: DeleteVerifiedAccessTrustProviderRequest, output: DeleteVerifiedAccessTrustProviderResponse, kind: :request},
      {name: :delete_virtual_edge_network_gateway, input: DeleteVirtualEdgeNetworkGatewayRequest, output: DeleteVirtualEdgeNetworkGatewayResponse, kind: :request},
      {name: :delete_virtual_edge_network_gateway_allowed_advertisement, input: DeleteVirtualEdgeNetworkGatewayAllowedAdvertisementRequest, output: DeleteVirtualEdgeNetworkGatewayAllowedAdvertisementResponse, kind: :request},
      {name: :delete_virtual_edge_network_gateway_routes, input: DeleteVirtualEdgeNetworkGatewayRoutesRequest, output: DeleteVirtualEdgeNetworkGatewayRoutesResponse, kind: :request},
      {name: :delete_virtual_edge_network_gateway_route_table, input: DeleteVirtualEdgeNetworkGatewayRouteTableRequest, output: DeleteVirtualEdgeNetworkGatewayRouteTableResponse, kind: :request},
      {name: :delete_virtual_edge_network_gateway_route_table_association, input: DeleteVirtualEdgeNetworkGatewayRouteTableAssociationRequest, output: DeleteVirtualEdgeNetworkGatewayRouteTableAssociationResponse, kind: :request},
      {name: :delete_virtual_edge_network_route_server_peer, input: DeleteVirtualEdgeNetworkRouteServerPeerRequest, output: DeleteVirtualEdgeNetworkRouteServerPeerResponse, kind: :request},
      {name: :delete_volume, input: DeleteVolumeRequest, output: Nil, kind: :request},
      {name: :delete_vpc, input: DeleteVpcRequest, output: Nil, kind: :request},
      {name: :delete_vpc_block_public_access_exclusion, input: DeleteVpcBlockPublicAccessExclusionRequest, output: DeleteVpcBlockPublicAccessExclusionResponse, kind: :request},
      {name: :delete_vpc_encryption_control, input: DeleteVpcEncryptionControlRequest, output: DeleteVpcEncryptionControlResponse, kind: :request},
      {name: :delete_vpc_endpoint_connection_notifications, input: DeleteVpcEndpointConnectionNotificationsRequest, output: DeleteVpcEndpointConnectionNotificationsResponse, kind: :request},
      {name: :delete_vpc_endpoints, input: DeleteVpcEndpointsRequest, output: DeleteVpcEndpointsResponse, kind: :request},
      {name: :delete_vpc_endpoint_service_configurations, input: DeleteVpcEndpointServiceConfigurationsRequest, output: DeleteVpcEndpointServiceConfigurationsResponse, kind: :request},
      {name: :delete_vpc_peering_connection, input: DeleteVpcPeeringConnectionRequest, output: DeleteVpcPeeringConnectionResponse, kind: :request},
      {name: :delete_vpn_concentrator, input: DeleteVpnConcentratorRequest, output: DeleteVpnConcentratorResponse, kind: :request},
      {name: :delete_vpn_connection, input: DeleteVpnConnectionRequest, output: Nil, kind: :request},
      {name: :delete_vpn_connection_route, input: DeleteVpnConnectionRouteRequest, output: Nil, kind: :request},
      {name: :delete_vpn_gateway, input: DeleteVpnGatewayRequest, output: Nil, kind: :request},
      {name: :deprovision_byoip_cidr, input: DeprovisionByoipCidrRequest, output: DeprovisionByoipCidrResponse, kind: :request},
      {name: :deprovision_ipam_byoasn, input: DeprovisionIpamByoasnRequest, output: DeprovisionIpamByoasnResponse, kind: :request},
      {name: :deprovision_ipam_pool_cidr, input: DeprovisionIpamPoolCidrRequest, output: DeprovisionIpamPoolCidrResponse, kind: :request},
      {name: :deprovision_public_ipv4_pool_cidr, input: DeprovisionPublicIpv4PoolCidrRequest, output: DeprovisionPublicIpv4PoolCidrResponse, kind: :request},
      {name: :deregister_image, input: DeregisterImageRequest, output: DeregisterImageResponse, kind: :request},
      {name: :deregister_instance_event_notification_attributes, input: DeregisterInstanceEventNotificationAttributesRequest, output: DeregisterInstanceEventNotificationAttributesResponse, kind: :request},
      {name: :deregister_transit_gateway_multicast_group_members, input: DeregisterTransitGatewayMulticastGroupMembersRequest, output: DeregisterTransitGatewayMulticastGroupMembersResponse, kind: :request},
      {name: :deregister_transit_gateway_multicast_group_sources, input: DeregisterTransitGatewayMulticastGroupSourcesRequest, output: DeregisterTransitGatewayMulticastGroupSourcesResponse, kind: :request},
      {name: :describe_account_attributes, input: DescribeAccountAttributesRequest, output: DescribeAccountAttributesResponse, kind: :request},
      {name: :describe_account_vpc_encryption_control, input: DescribeAccountVpcEncryptionControlRequest, output: DescribeAccountVpcEncryptionControlResponse, kind: :request},
      {name: :describe_addresses, input: DescribeAddressesRequest, output: DescribeAddressesResponse, kind: :request},
      {name: :describe_addresses_attribute, input: DescribeAddressesAttributeRequest, output: DescribeAddressesAttributeResponse, kind: :request},
      {name: :describe_address_transfers, input: DescribeAddressTransfersRequest, output: DescribeAddressTransfersResponse, kind: :request},
      {name: :describe_aggregate_id_format, input: DescribeAggregateIdFormatRequest, output: DescribeAggregateIdFormatResponse, kind: :request},
      {name: :describe_application_status, input: DescribeApplicationStatusRequest, output: DescribeApplicationStatusResponse, kind: :request},
      {name: :describe_application_status_check_associations, input: DescribeApplicationStatusCheckAssociationsRequest, output: DescribeApplicationStatusCheckAssociationsResponse, kind: :request},
      {name: :describe_application_status_checks, input: DescribeApplicationStatusChecksRequest, output: DescribeApplicationStatusChecksResponse, kind: :request},
      {name: :describe_availability_zones, input: DescribeAvailabilityZonesRequest, output: DescribeAvailabilityZonesResponse, kind: :request},
      {name: :describe_aws_network_performance_metric_subscriptions, input: DescribeAwsNetworkPerformanceMetricSubscriptionsRequest, output: DescribeAwsNetworkPerformanceMetricSubscriptionsResponse, kind: :request},
      {name: :describe_bundle_tasks, input: DescribeBundleTasksRequest, output: DescribeBundleTasksResponse, kind: :request},
      {name: :describe_byoip_cidrs, input: DescribeByoipCidrsRequest, output: DescribeByoipCidrsResponse, kind: :request},
      {name: :describe_capacity_block_extension_history, input: DescribeCapacityBlockExtensionHistoryRequest, output: DescribeCapacityBlockExtensionHistoryResponse, kind: :request},
      {name: :describe_capacity_block_extension_offerings, input: DescribeCapacityBlockExtensionOfferingsRequest, output: DescribeCapacityBlockExtensionOfferingsResponse, kind: :request},
      {name: :describe_capacity_block_offerings, input: DescribeCapacityBlockOfferingsRequest, output: DescribeCapacityBlockOfferingsResponse, kind: :request},
      {name: :describe_capacity_blocks, input: DescribeCapacityBlocksRequest, output: DescribeCapacityBlocksResponse, kind: :request},
      {name: :describe_capacity_block_status, input: DescribeCapacityBlockStatusRequest, output: DescribeCapacityBlockStatusResponse, kind: :request},
      {name: :describe_capacity_manager_data_exports, input: DescribeCapacityManagerDataExportsRequest, output: DescribeCapacityManagerDataExportsResponse, kind: :request},
      {name: :describe_capacity_reservation_billing_requests, input: DescribeCapacityReservationBillingRequestsRequest, output: DescribeCapacityReservationBillingRequestsResponse, kind: :request},
      {name: :describe_capacity_reservation_cancellation_quotes, input: DescribeCapacityReservationCancellationQuotesRequest, output: DescribeCapacityReservationCancellationQuotesResponse, kind: :request},
      {name: :describe_capacity_reservation_date_change_quotes, input: DescribeCapacityReservationDateChangeQuotesRequest, output: DescribeCapacityReservationDateChangeQuotesResponse, kind: :request},
      {name: :describe_capacity_reservation_fleets, input: DescribeCapacityReservationFleetsRequest, output: DescribeCapacityReservationFleetsResponse, kind: :request},
      {name: :describe_capacity_reservations, input: DescribeCapacityReservationsRequest, output: DescribeCapacityReservationsResponse, kind: :request},
      {name: :describe_capacity_reservation_topology, input: DescribeCapacityReservationTopologyRequest, output: DescribeCapacityReservationTopologyResponse, kind: :request},
      {name: :describe_carrier_gateways, input: DescribeCarrierGatewaysRequest, output: DescribeCarrierGatewaysResponse, kind: :request},
      {name: :describe_classic_link_instances, input: DescribeClassicLinkInstancesRequest, output: DescribeClassicLinkInstancesResponse, kind: :request},
      {name: :describe_client_vpn_authorization_rules, input: DescribeClientVpnAuthorizationRulesRequest, output: DescribeClientVpnAuthorizationRulesResponse, kind: :request},
      {name: :describe_client_vpn_connections, input: DescribeClientVpnConnectionsRequest, output: DescribeClientVpnConnectionsResponse, kind: :request},
      {name: :describe_client_vpn_endpoints, input: DescribeClientVpnEndpointsRequest, output: DescribeClientVpnEndpointsResponse, kind: :request},
      {name: :describe_client_vpn_routes, input: DescribeClientVpnRoutesRequest, output: DescribeClientVpnRoutesResponse, kind: :request},
      {name: :describe_client_vpn_target_networks, input: DescribeClientVpnTargetNetworksRequest, output: DescribeClientVpnTargetNetworksResponse, kind: :request},
      {name: :describe_coip_pools, input: DescribeCoipPoolsRequest, output: DescribeCoipPoolsResponse, kind: :request},
      {name: :describe_conversion_tasks, input: DescribeConversionTasksRequest, output: DescribeConversionTasksResponse, kind: :request},
      {name: :describe_customer_gateways, input: DescribeCustomerGatewaysRequest, output: DescribeCustomerGatewaysResponse, kind: :request},
      {name: :describe_declarative_policies_reports, input: DescribeDeclarativePoliciesReportsRequest, output: DescribeDeclarativePoliciesReportsResponse, kind: :request},
      {name: :describe_dhcp_options, input: DescribeDhcpOptionsRequest, output: DescribeDhcpOptionsResponse, kind: :request},
      {name: :describe_egress_only_internet_gateways, input: DescribeEgressOnlyInternetGatewaysRequest, output: DescribeEgressOnlyInternetGatewaysResponse, kind: :request},
      {name: :describe_elastic_gpus, input: DescribeElasticGpusRequest, output: DescribeElasticGpusResponse, kind: :request},
      {name: :describe_export_image_tasks, input: DescribeExportImageTasksRequest, output: DescribeExportImageTasksResponse, kind: :request},
      {name: :describe_export_tasks, input: DescribeExportTasksRequest, output: DescribeExportTasksResponse, kind: :request},
      {name: :describe_fast_launch_images, input: DescribeFastLaunchImagesRequest, output: DescribeFastLaunchImagesResponse, kind: :request},
      {name: :describe_fast_snapshot_restores, input: DescribeFastSnapshotRestoresRequest, output: DescribeFastSnapshotRestoresResponse, kind: :request},
      {name: :describe_fleet_history, input: DescribeFleetHistoryRequest, output: DescribeFleetHistoryResponse, kind: :request},
      {name: :describe_fleet_instances, input: DescribeFleetInstancesRequest, output: DescribeFleetInstancesResponse, kind: :request},
      {name: :describe_fleets, input: DescribeFleetsRequest, output: DescribeFleetsResponse, kind: :request},
      {name: :describe_flow_logs, input: DescribeFlowLogsRequest, output: DescribeFlowLogsResponse, kind: :request},
      {name: :describe_fpga_image_attribute, input: DescribeFpgaImageAttributeRequest, output: DescribeFpgaImageAttributeResponse, kind: :request},
      {name: :describe_fpga_images, input: DescribeFpgaImagesRequest, output: DescribeFpgaImagesResponse, kind: :request},
      {name: :describe_host_reservation_offerings, input: DescribeHostReservationOfferingsRequest, output: DescribeHostReservationOfferingsResponse, kind: :request},
      {name: :describe_host_reservations, input: DescribeHostReservationsRequest, output: DescribeHostReservationsResponse, kind: :request},
      {name: :describe_hosts, input: DescribeHostsRequest, output: DescribeHostsResponse, kind: :request},
      {name: :describe_iam_instance_profile_associations, input: DescribeIamInstanceProfileAssociationsRequest, output: DescribeIamInstanceProfileAssociationsResponse, kind: :request},
      {name: :describe_identity_id_format, input: DescribeIdentityIdFormatRequest, output: DescribeIdentityIdFormatResponse, kind: :request},
      {name: :describe_id_format, input: DescribeIdFormatRequest, output: DescribeIdFormatResponse, kind: :request},
      {name: :describe_image_attribute, input: DescribeImageAttributeRequest, output: ImageAttribute, kind: :request},
      {name: :describe_image_references, input: DescribeImageReferencesRequest, output: DescribeImageReferencesResponse, kind: :request},
      {name: :describe_images, input: DescribeImagesRequest, output: DescribeImagesResponse, kind: :request},
      {name: :describe_image_usage_report_entries, input: DescribeImageUsageReportEntriesRequest, output: DescribeImageUsageReportEntriesResponse, kind: :request},
      {name: :describe_image_usage_reports, input: DescribeImageUsageReportsRequest, output: DescribeImageUsageReportsResponse, kind: :request},
      {name: :describe_import_image_tasks, input: DescribeImportImageTasksRequest, output: DescribeImportImageTasksResponse, kind: :request},
      {name: :describe_import_snapshot_tasks, input: DescribeImportSnapshotTasksRequest, output: DescribeImportSnapshotTasksResponse, kind: :request},
      {name: :describe_instance_attribute, input: DescribeInstanceAttributeRequest, output: InstanceAttribute, kind: :request},
      {name: :describe_instance_connect_endpoints, input: DescribeInstanceConnectEndpointsRequest, output: DescribeInstanceConnectEndpointsResponse, kind: :request},
      {name: :describe_instance_credit_specifications, input: DescribeInstanceCreditSpecificationsRequest, output: DescribeInstanceCreditSpecificationsResponse, kind: :request},
      {name: :describe_instance_event_notification_attributes, input: DescribeInstanceEventNotificationAttributesRequest, output: DescribeInstanceEventNotificationAttributesResponse, kind: :request},
      {name: :describe_instance_event_windows, input: DescribeInstanceEventWindowsRequest, output: DescribeInstanceEventWindowsResponse, kind: :request},
      {name: :describe_instance_image_metadata, input: DescribeInstanceImageMetadataRequest, output: DescribeInstanceImageMetadataResponse, kind: :request},
      {name: :describe_instances, input: DescribeInstancesRequest, output: DescribeInstancesResponse, kind: :request},
      {name: :describe_instance_sql_ha_history_states, input: DescribeInstanceSqlHaHistoryStatesRequest, output: DescribeInstanceSqlHaHistoryStatesResponse, kind: :request},
      {name: :describe_instance_sql_ha_states, input: DescribeInstanceSqlHaStatesRequest, output: DescribeInstanceSqlHaStatesResponse, kind: :request},
      {name: :describe_instance_status, input: DescribeInstanceStatusRequest, output: DescribeInstanceStatusResponse, kind: :request},
      {name: :describe_instance_topology, input: DescribeInstanceTopologyRequest, output: DescribeInstanceTopologyResponse, kind: :request},
      {name: :describe_instance_type_offerings, input: DescribeInstanceTypeOfferingsRequest, output: DescribeInstanceTypeOfferingsResponse, kind: :request},
      {name: :describe_instance_types, input: DescribeInstanceTypesRequest, output: DescribeInstanceTypesResponse, kind: :request},
      {name: :describe_internet_gateways, input: DescribeInternetGatewaysRequest, output: DescribeInternetGatewaysResponse, kind: :request},
      {name: :describe_ipam_byoasn, input: DescribeIpamByoasnRequest, output: DescribeIpamByoasnResponse, kind: :request},
      {name: :describe_ipam_external_resource_verification_tokens, input: DescribeIpamExternalResourceVerificationTokensRequest, output: DescribeIpamExternalResourceVerificationTokensResponse, kind: :request},
      {name: :describe_ipam_internet_registry_associations, input: DescribeIpamInternetRegistryAssociationsRequest, output: DescribeIpamInternetRegistryAssociationsResponse, kind: :request},
      {name: :describe_ipam_policies, input: DescribeIpamPoliciesRequest, output: DescribeIpamPoliciesResponse, kind: :request},
      {name: :describe_ipam_pool_allocations, input: DescribeIpamPoolAllocationsRequest, output: DescribeIpamPoolAllocationsResponse, kind: :request},
      {name: :describe_ipam_pools, input: DescribeIpamPoolsRequest, output: DescribeIpamPoolsResponse, kind: :request},
      {name: :describe_ipam_prefix_list_resolvers, input: DescribeIpamPrefixListResolversRequest, output: DescribeIpamPrefixListResolversResponse, kind: :request},
      {name: :describe_ipam_prefix_list_resolver_targets, input: DescribeIpamPrefixListResolverTargetsRequest, output: DescribeIpamPrefixListResolverTargetsResponse, kind: :request},
      {name: :describe_ipam_resource_discoveries, input: DescribeIpamResourceDiscoveriesRequest, output: DescribeIpamResourceDiscoveriesResponse, kind: :request},
      {name: :describe_ipam_resource_discovery_associations, input: DescribeIpamResourceDiscoveryAssociationsRequest, output: DescribeIpamResourceDiscoveryAssociationsResponse, kind: :request},
      {name: :describe_ipams, input: DescribeIpamsRequest, output: DescribeIpamsResponse, kind: :request},
      {name: :describe_ipam_scopes, input: DescribeIpamScopesRequest, output: DescribeIpamScopesResponse, kind: :request},
      {name: :describe_ipv6_pools, input: DescribeIpv6PoolsRequest, output: DescribeIpv6PoolsResponse, kind: :request},
      {name: :describe_key_pairs, input: DescribeKeyPairsRequest, output: DescribeKeyPairsResponse, kind: :request},
      {name: :describe_launch_templates, input: DescribeLaunchTemplatesRequest, output: DescribeLaunchTemplatesResponse, kind: :request},
      {name: :describe_launch_template_versions, input: DescribeLaunchTemplateVersionsRequest, output: DescribeLaunchTemplateVersionsResponse, kind: :request},
      {name: :describe_local_gateway_route_tables, input: DescribeLocalGatewayRouteTablesRequest, output: DescribeLocalGatewayRouteTablesResponse, kind: :request},
      {name: :describe_local_gateway_route_table_virtual_interface_group_associations, input: DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociationsRequest, output: DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociationsResponse, kind: :request},
      {name: :describe_local_gateway_route_table_vpc_associations, input: DescribeLocalGatewayRouteTableVpcAssociationsRequest, output: DescribeLocalGatewayRouteTableVpcAssociationsResponse, kind: :request},
      {name: :describe_local_gateways, input: DescribeLocalGatewaysRequest, output: DescribeLocalGatewaysResponse, kind: :request},
      {name: :describe_local_gateway_virtual_interface_groups, input: DescribeLocalGatewayVirtualInterfaceGroupsRequest, output: DescribeLocalGatewayVirtualInterfaceGroupsResponse, kind: :request},
      {name: :describe_local_gateway_virtual_interfaces, input: DescribeLocalGatewayVirtualInterfacesRequest, output: DescribeLocalGatewayVirtualInterfacesResponse, kind: :request},
      {name: :describe_locked_snapshots, input: DescribeLockedSnapshotsRequest, output: DescribeLockedSnapshotsResponse, kind: :request},
      {name: :describe_mac_hosts, input: DescribeMacHostsRequest, output: DescribeMacHostsResponse, kind: :request},
      {name: :describe_mac_modification_tasks, input: DescribeMacModificationTasksRequest, output: DescribeMacModificationTasksResponse, kind: :request},
      {name: :describe_managed_prefix_lists, input: DescribeManagedPrefixListsRequest, output: DescribeManagedPrefixListsResponse, kind: :request},
      {name: :describe_metric_categories, input: DescribeMetricCategoriesRequest, output: DescribeMetricCategoriesResponse, kind: :request},
      {name: :describe_moving_addresses, input: DescribeMovingAddressesRequest, output: DescribeMovingAddressesResponse, kind: :request},
      {name: :describe_nat_gateways, input: DescribeNatGatewaysRequest, output: DescribeNatGatewaysResponse, kind: :request},
      {name: :describe_network_acls, input: DescribeNetworkAclsRequest, output: DescribeNetworkAclsResponse, kind: :request},
      {name: :describe_networking_flex_cost_allocation_policies, input: DescribeNetworkingFlexCostAllocationPoliciesRequest, output: DescribeNetworkingFlexCostAllocationPoliciesResponse, kind: :request},
      {name: :describe_networking_flex_cost_allocation_policy_associations, input: DescribeNetworkingFlexCostAllocationPolicyAssociationsRequest, output: DescribeNetworkingFlexCostAllocationPolicyAssociationsResponse, kind: :request},
      {name: :describe_network_insights_access_scope_analyses, input: DescribeNetworkInsightsAccessScopeAnalysesRequest, output: DescribeNetworkInsightsAccessScopeAnalysesResponse, kind: :request},
      {name: :describe_network_insights_access_scopes, input: DescribeNetworkInsightsAccessScopesRequest, output: DescribeNetworkInsightsAccessScopesResponse, kind: :request},
      {name: :describe_network_insights_analyses, input: DescribeNetworkInsightsAnalysesRequest, output: DescribeNetworkInsightsAnalysesResponse, kind: :request},
      {name: :describe_network_insights_paths, input: DescribeNetworkInsightsPathsRequest, output: DescribeNetworkInsightsPathsResponse, kind: :request},
      {name: :describe_network_interface_attribute, input: DescribeNetworkInterfaceAttributeRequest, output: DescribeNetworkInterfaceAttributeResponse, kind: :request},
      {name: :describe_network_interface_permissions, input: DescribeNetworkInterfacePermissionsRequest, output: DescribeNetworkInterfacePermissionsResponse, kind: :request},
      {name: :describe_network_interfaces, input: DescribeNetworkInterfacesRequest, output: DescribeNetworkInterfacesResponse, kind: :request},
      {name: :describe_outpost_lags, input: DescribeOutpostLagsRequest, output: DescribeOutpostLagsResponse, kind: :request},
      {name: :describe_placement_groups, input: DescribePlacementGroupsRequest, output: DescribePlacementGroupsResponse, kind: :request},
      {name: :describe_prefix_lists, input: DescribePrefixListsRequest, output: DescribePrefixListsResponse, kind: :request},
      {name: :describe_principal_id_format, input: DescribePrincipalIdFormatRequest, output: DescribePrincipalIdFormatResponse, kind: :request},
      {name: :describe_public_ipv4_pools, input: DescribePublicIpv4PoolsRequest, output: DescribePublicIpv4PoolsResponse, kind: :request},
      {name: :describe_regions, input: DescribeRegionsRequest, output: DescribeRegionsResponse, kind: :request},
      {name: :describe_replace_root_volume_tasks, input: DescribeReplaceRootVolumeTasksRequest, output: DescribeReplaceRootVolumeTasksResponse, kind: :request},
      {name: :describe_reserved_instances, input: DescribeReservedInstancesRequest, output: DescribeReservedInstancesResponse, kind: :request},
      {name: :describe_reserved_instances_listings, input: DescribeReservedInstancesListingsRequest, output: DescribeReservedInstancesListingsResponse, kind: :request},
      {name: :describe_reserved_instances_modifications, input: DescribeReservedInstancesModificationsRequest, output: DescribeReservedInstancesModificationsResponse, kind: :request},
      {name: :describe_reserved_instances_offerings, input: DescribeReservedInstancesOfferingsRequest, output: DescribeReservedInstancesOfferingsResponse, kind: :request},
      {name: :describe_route_server_endpoints, input: DescribeRouteServerEndpointsRequest, output: DescribeRouteServerEndpointsResponse, kind: :request},
      {name: :describe_route_server_peers, input: DescribeRouteServerPeersRequest, output: DescribeRouteServerPeersResponse, kind: :request},
      {name: :describe_route_servers, input: DescribeRouteServersRequest, output: DescribeRouteServersResponse, kind: :request},
      {name: :describe_route_tables, input: DescribeRouteTablesRequest, output: DescribeRouteTablesResponse, kind: :request},
      {name: :describe_scheduled_instance_availability, input: DescribeScheduledInstanceAvailabilityRequest, output: DescribeScheduledInstanceAvailabilityResponse, kind: :request},
      {name: :describe_scheduled_instances, input: DescribeScheduledInstancesRequest, output: DescribeScheduledInstancesResponse, kind: :request},
      {name: :describe_secondary_interfaces, input: DescribeSecondaryInterfacesRequest, output: DescribeSecondaryInterfacesResponse, kind: :request},
      {name: :describe_secondary_network_acl_associations, input: DescribeSecondaryNetworkAclAssociationsRequest, output: DescribeSecondaryNetworkAclAssociationsResponse, kind: :request},
      {name: :describe_secondary_network_acl_entries, input: DescribeSecondaryNetworkAclEntriesRequest, output: DescribeSecondaryNetworkAclEntriesResponse, kind: :request},
      {name: :describe_secondary_network_acls, input: DescribeSecondaryNetworkAclsRequest, output: DescribeSecondaryNetworkAclsResponse, kind: :request},
      {name: :describe_secondary_networks, input: DescribeSecondaryNetworksRequest, output: DescribeSecondaryNetworksResponse, kind: :request},
      {name: :describe_secondary_subnets, input: DescribeSecondarySubnetsRequest, output: DescribeSecondarySubnetsResponse, kind: :request},
      {name: :describe_security_group_references, input: DescribeSecurityGroupReferencesRequest, output: DescribeSecurityGroupReferencesResponse, kind: :request},
      {name: :describe_security_group_rules, input: DescribeSecurityGroupRulesRequest, output: DescribeSecurityGroupRulesResponse, kind: :request},
      {name: :describe_security_groups, input: DescribeSecurityGroupsRequest, output: DescribeSecurityGroupsResponse, kind: :request},
      {name: :describe_security_group_vpc_associations, input: DescribeSecurityGroupVpcAssociationsRequest, output: DescribeSecurityGroupVpcAssociationsResponse, kind: :request},
      {name: :describe_service_link_virtual_interfaces, input: DescribeServiceLinkVirtualInterfacesRequest, output: DescribeServiceLinkVirtualInterfacesResponse, kind: :request},
      {name: :describe_snapshot_attribute, input: DescribeSnapshotAttributeRequest, output: DescribeSnapshotAttributeResponse, kind: :request},
      {name: :describe_snapshots, input: DescribeSnapshotsRequest, output: DescribeSnapshotsResponse, kind: :request},
      {name: :describe_snapshot_tier_status, input: DescribeSnapshotTierStatusRequest, output: DescribeSnapshotTierStatusResponse, kind: :request},
      {name: :describe_spot_datafeed_subscription, input: DescribeSpotDatafeedSubscriptionRequest, output: DescribeSpotDatafeedSubscriptionResponse, kind: :request},
      {name: :describe_spot_fleet_instances, input: DescribeSpotFleetInstancesRequest, output: DescribeSpotFleetInstancesResponse, kind: :request},
      {name: :describe_spot_fleet_request_history, input: DescribeSpotFleetRequestHistoryRequest, output: DescribeSpotFleetRequestHistoryResponse, kind: :request},
      {name: :describe_spot_fleet_requests, input: DescribeSpotFleetRequestsRequest, output: DescribeSpotFleetRequestsResponse, kind: :request},
      {name: :describe_spot_instance_requests, input: DescribeSpotInstanceRequestsRequest, output: DescribeSpotInstanceRequestsResponse, kind: :request},
      {name: :describe_spot_price_history, input: DescribeSpotPriceHistoryRequest, output: DescribeSpotPriceHistoryResponse, kind: :request},
      {name: :describe_stale_security_groups, input: DescribeStaleSecurityGroupsRequest, output: DescribeStaleSecurityGroupsResponse, kind: :request},
      {name: :describe_store_image_tasks, input: DescribeStoreImageTasksRequest, output: DescribeStoreImageTasksResponse, kind: :request},
      {name: :describe_subnets, input: DescribeSubnetsRequest, output: DescribeSubnetsResponse, kind: :request},
      {name: :describe_tags, input: DescribeTagsRequest, output: DescribeTagsResponse, kind: :request},
      {name: :describe_traffic_mirror_filter_rules, input: DescribeTrafficMirrorFilterRulesRequest, output: DescribeTrafficMirrorFilterRulesResponse, kind: :request},
      {name: :describe_traffic_mirror_filters, input: DescribeTrafficMirrorFiltersRequest, output: DescribeTrafficMirrorFiltersResponse, kind: :request},
      {name: :describe_traffic_mirror_sessions, input: DescribeTrafficMirrorSessionsRequest, output: DescribeTrafficMirrorSessionsResponse, kind: :request},
      {name: :describe_traffic_mirror_targets, input: DescribeTrafficMirrorTargetsRequest, output: DescribeTrafficMirrorTargetsResponse, kind: :request},
      {name: :describe_transit_gateway_attachments, input: DescribeTransitGatewayAttachmentsRequest, output: DescribeTransitGatewayAttachmentsResponse, kind: :request},
      {name: :describe_transit_gateway_connect_peers, input: DescribeTransitGatewayConnectPeersRequest, output: DescribeTransitGatewayConnectPeersResponse, kind: :request},
      {name: :describe_transit_gateway_connects, input: DescribeTransitGatewayConnectsRequest, output: DescribeTransitGatewayConnectsResponse, kind: :request},
      {name: :describe_transit_gateway_metering_policies, input: DescribeTransitGatewayMeteringPoliciesRequest, output: DescribeTransitGatewayMeteringPoliciesResponse, kind: :request},
      {name: :describe_transit_gateway_multicast_domains, input: DescribeTransitGatewayMulticastDomainsRequest, output: DescribeTransitGatewayMulticastDomainsResponse, kind: :request},
      {name: :describe_transit_gateway_network_function_attachments, input: DescribeTransitGatewayNetworkFunctionAttachmentsRequest, output: DescribeTransitGatewayNetworkFunctionAttachmentsResponse, kind: :request},
      {name: :describe_transit_gateway_peering_attachments, input: DescribeTransitGatewayPeeringAttachmentsRequest, output: DescribeTransitGatewayPeeringAttachmentsResponse, kind: :request},
      {name: :describe_transit_gateway_policy_tables, input: DescribeTransitGatewayPolicyTablesRequest, output: DescribeTransitGatewayPolicyTablesResponse, kind: :request},
      {name: :describe_transit_gateway_route_table_announcements, input: DescribeTransitGatewayRouteTableAnnouncementsRequest, output: DescribeTransitGatewayRouteTableAnnouncementsResponse, kind: :request},
      {name: :describe_transit_gateway_route_tables, input: DescribeTransitGatewayRouteTablesRequest, output: DescribeTransitGatewayRouteTablesResponse, kind: :request},
      {name: :describe_transit_gateways, input: DescribeTransitGatewaysRequest, output: DescribeTransitGatewaysResponse, kind: :request},
      {name: :describe_transit_gateway_vpc_attachments, input: DescribeTransitGatewayVpcAttachmentsRequest, output: DescribeTransitGatewayVpcAttachmentsResponse, kind: :request},
      {name: :describe_trunk_interface_associations, input: DescribeTrunkInterfaceAssociationsRequest, output: DescribeTrunkInterfaceAssociationsResponse, kind: :request},
      {name: :describe_verified_access_endpoints, input: DescribeVerifiedAccessEndpointsRequest, output: DescribeVerifiedAccessEndpointsResponse, kind: :request},
      {name: :describe_verified_access_groups, input: DescribeVerifiedAccessGroupsRequest, output: DescribeVerifiedAccessGroupsResponse, kind: :request},
      {name: :describe_verified_access_instance_logging_configurations, input: DescribeVerifiedAccessInstanceLoggingConfigurationsRequest, output: DescribeVerifiedAccessInstanceLoggingConfigurationsResponse, kind: :request},
      {name: :describe_verified_access_instances, input: DescribeVerifiedAccessInstancesRequest, output: DescribeVerifiedAccessInstancesResponse, kind: :request},
      {name: :describe_verified_access_trust_providers, input: DescribeVerifiedAccessTrustProvidersRequest, output: DescribeVerifiedAccessTrustProvidersResponse, kind: :request},
      {name: :describe_virtual_edge_network_gateway_allowed_advertisements, input: DescribeVirtualEdgeNetworkGatewayAllowedAdvertisementsRequest, output: DescribeVirtualEdgeNetworkGatewayAllowedAdvertisementsResponse, kind: :request},
      {name: :describe_virtual_edge_network_gateway_routes, input: DescribeVirtualEdgeNetworkGatewayRoutesRequest, output: DescribeVirtualEdgeNetworkGatewayRoutesResponse, kind: :request},
      {name: :describe_virtual_edge_network_gateway_route_table_associations, input: DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsRequest, output: DescribeVirtualEdgeNetworkGatewayRouteTableAssociationsResponse, kind: :request},
      {name: :describe_virtual_edge_network_gateway_route_table_fib, input: DescribeVirtualEdgeNetworkGatewayRouteTableFibRequest, output: DescribeVirtualEdgeNetworkGatewayRouteTableFibResponse, kind: :request},
      {name: :describe_virtual_edge_network_gateway_route_table_rib, input: DescribeVirtualEdgeNetworkGatewayRouteTableRibRequest, output: DescribeVirtualEdgeNetworkGatewayRouteTableRibResponse, kind: :request},
      {name: :describe_virtual_edge_network_gateway_route_tables, input: DescribeVirtualEdgeNetworkGatewayRouteTablesRequest, output: DescribeVirtualEdgeNetworkGatewayRouteTablesResponse, kind: :request},
      {name: :describe_virtual_edge_network_gateways, input: DescribeVirtualEdgeNetworkGatewaysRequest, output: DescribeVirtualEdgeNetworkGatewaysResponse, kind: :request},
      {name: :describe_virtual_edge_network_route_server_peers, input: DescribeVirtualEdgeNetworkRouteServerPeersRequest, output: DescribeVirtualEdgeNetworkRouteServerPeersResponse, kind: :request},
      {name: :describe_volume_attribute, input: DescribeVolumeAttributeRequest, output: DescribeVolumeAttributeResponse, kind: :request},
      {name: :describe_volumes, input: DescribeVolumesRequest, output: DescribeVolumesResponse, kind: :request},
      {name: :describe_volumes_modifications, input: DescribeVolumesModificationsRequest, output: DescribeVolumesModificationsResponse, kind: :request},
      {name: :describe_volume_status, input: DescribeVolumeStatusRequest, output: DescribeVolumeStatusResponse, kind: :request},
      {name: :describe_vpc_attribute, input: DescribeVpcAttributeRequest, output: DescribeVpcAttributeResponse, kind: :request},
      {name: :describe_vpc_block_public_access_exclusions, input: DescribeVpcBlockPublicAccessExclusionsRequest, output: DescribeVpcBlockPublicAccessExclusionsResponse, kind: :request},
      {name: :describe_vpc_block_public_access_options, input: DescribeVpcBlockPublicAccessOptionsRequest, output: DescribeVpcBlockPublicAccessOptionsResponse, kind: :request},
      {name: :describe_vpc_classic_link, input: DescribeVpcClassicLinkRequest, output: DescribeVpcClassicLinkResponse, kind: :request},
      {name: :describe_vpc_classic_link_dns_support, input: DescribeVpcClassicLinkDnsSupportRequest, output: DescribeVpcClassicLinkDnsSupportResponse, kind: :request},
      {name: :describe_vpc_encryption_controls, input: DescribeVpcEncryptionControlsRequest, output: DescribeVpcEncryptionControlsResponse, kind: :request},
      {name: :describe_vpc_endpoint_associations, input: DescribeVpcEndpointAssociationsRequest, output: DescribeVpcEndpointAssociationsResponse, kind: :request},
      {name: :describe_vpc_endpoint_connection_notifications, input: DescribeVpcEndpointConnectionNotificationsRequest, output: DescribeVpcEndpointConnectionNotificationsResponse, kind: :request},
      {name: :describe_vpc_endpoint_connections, input: DescribeVpcEndpointConnectionsRequest, output: DescribeVpcEndpointConnectionsResponse, kind: :request},
      {name: :describe_vpc_endpoints, input: DescribeVpcEndpointsRequest, output: DescribeVpcEndpointsResponse, kind: :request},
      {name: :describe_vpc_endpoint_service_configurations, input: DescribeVpcEndpointServiceConfigurationsRequest, output: DescribeVpcEndpointServiceConfigurationsResponse, kind: :request},
      {name: :describe_vpc_endpoint_service_permissions, input: DescribeVpcEndpointServicePermissionsRequest, output: DescribeVpcEndpointServicePermissionsResponse, kind: :request},
      {name: :describe_vpc_endpoint_services, input: DescribeVpcEndpointServicesRequest, output: DescribeVpcEndpointServicesResponse, kind: :request},
      {name: :describe_vpc_peering_connections, input: DescribeVpcPeeringConnectionsRequest, output: DescribeVpcPeeringConnectionsResponse, kind: :request},
      {name: :describe_vpcs, input: DescribeVpcsRequest, output: DescribeVpcsResponse, kind: :request},
      {name: :describe_vpn_concentrators, input: DescribeVpnConcentratorsRequest, output: DescribeVpnConcentratorsResponse, kind: :request},
      {name: :describe_vpn_connections, input: DescribeVpnConnectionsRequest, output: DescribeVpnConnectionsResponse, kind: :request},
      {name: :describe_vpn_gateways, input: DescribeVpnGatewaysRequest, output: DescribeVpnGatewaysResponse, kind: :request},
      {name: :detach_classic_link_vpc, input: DetachClassicLinkVpcRequest, output: DetachClassicLinkVpcResponse, kind: :request},
      {name: :detach_image_watermark, input: DetachImageWatermarkRequest, output: DetachImageWatermarkResponse, kind: :request},
      {name: :detach_internet_gateway, input: DetachInternetGatewayRequest, output: Nil, kind: :request},
      {name: :detach_network_interface, input: DetachNetworkInterfaceRequest, output: Nil, kind: :request},
      {name: :detach_verified_access_trust_provider, input: DetachVerifiedAccessTrustProviderRequest, output: DetachVerifiedAccessTrustProviderResponse, kind: :request},
      {name: :detach_volume, input: DetachVolumeRequest, output: VolumeAttachment, kind: :request},
      {name: :detach_vpn_gateway, input: DetachVpnGatewayRequest, output: Nil, kind: :request},
      {name: :disable_address_transfer, input: DisableAddressTransferRequest, output: DisableAddressTransferResponse, kind: :request},
      {name: :disable_allowed_images_settings, input: DisableAllowedImagesSettingsRequest, output: DisableAllowedImagesSettingsResponse, kind: :request},
      {name: :disable_application_status_check_suppression, input: DisableApplicationStatusCheckSuppressionRequest, output: DisableApplicationStatusCheckSuppressionResponse, kind: :request},
      {name: :disable_aws_network_performance_metric_subscription, input: DisableAwsNetworkPerformanceMetricSubscriptionRequest, output: DisableAwsNetworkPerformanceMetricSubscriptionResponse, kind: :request},
      {name: :disable_aws_organizations_feature, input: DisableAwsOrganizationsFeatureRequest, output: DisableAwsOrganizationsFeatureResponse, kind: :request},
      {name: :disable_aws_organizations_management, input: DisableAwsOrganizationsManagementRequest, output: DisableAwsOrganizationsManagementResponse, kind: :request},
      {name: :disable_capacity_manager, input: DisableCapacityManagerRequest, output: DisableCapacityManagerResponse, kind: :request},
      {name: :disable_ebs_encryption_by_default, input: DisableEbsEncryptionByDefaultRequest, output: DisableEbsEncryptionByDefaultResponse, kind: :request},
      {name: :disable_fast_launch, input: DisableFastLaunchRequest, output: DisableFastLaunchResponse, kind: :request},
      {name: :disable_fast_snapshot_restores, input: DisableFastSnapshotRestoresRequest, output: DisableFastSnapshotRestoresResponse, kind: :request},
      {name: :disable_image, input: DisableImageRequest, output: DisableImageResponse, kind: :request},
      {name: :disable_image_block_public_access, input: DisableImageBlockPublicAccessRequest, output: DisableImageBlockPublicAccessResponse, kind: :request},
      {name: :disable_image_deprecation, input: DisableImageDeprecationRequest, output: DisableImageDeprecationResponse, kind: :request},
      {name: :disable_image_deregistration_protection, input: DisableImageDeregistrationProtectionRequest, output: DisableImageDeregistrationProtectionResponse, kind: :request},
      {name: :disable_instance_sql_ha_standby_detections, input: DisableInstanceSqlHaStandbyDetectionsRequest, output: DisableInstanceSqlHaStandbyDetectionsResponse, kind: :request},
      {name: :disable_ipam_organization_admin_account, input: DisableIpamOrganizationAdminAccountRequest, output: DisableIpamOrganizationAdminAccountResponse, kind: :request},
      {name: :disable_ipam_policy, input: DisableIpamPolicyRequest, output: DisableIpamPolicyResponse, kind: :request},
      {name: :disable_route_server_propagation, input: DisableRouteServerPropagationRequest, output: DisableRouteServerPropagationResponse, kind: :request},
      {name: :disable_serial_console_access, input: DisableSerialConsoleAccessRequest, output: DisableSerialConsoleAccessResponse, kind: :request},
      {name: :disable_snapshot_block_public_access, input: DisableSnapshotBlockPublicAccessRequest, output: DisableSnapshotBlockPublicAccessResponse, kind: :request},
      {name: :disable_transit_gateway_route_table_propagation, input: DisableTransitGatewayRouteTablePropagationRequest, output: DisableTransitGatewayRouteTablePropagationResponse, kind: :request},
      {name: :disable_vgw_route_propagation, input: DisableVgwRoutePropagationRequest, output: Nil, kind: :request},
      {name: :disable_vpc_classic_link, input: DisableVpcClassicLinkRequest, output: DisableVpcClassicLinkResponse, kind: :request},
      {name: :disable_vpc_classic_link_dns_support, input: DisableVpcClassicLinkDnsSupportRequest, output: DisableVpcClassicLinkDnsSupportResponse, kind: :request},
      {name: :disassociate_address, input: DisassociateAddressRequest, output: Nil, kind: :request},
      {name: :disassociate_application_status_check, input: DisassociateApplicationStatusCheckRequest, output: DisassociateApplicationStatusCheckResponse, kind: :request},
      {name: :disassociate_capacity_reservation_billing_owner, input: DisassociateCapacityReservationBillingOwnerRequest, output: DisassociateCapacityReservationBillingOwnerResponse, kind: :request},
      {name: :disassociate_client_vpn_target_network, input: DisassociateClientVpnTargetNetworkRequest, output: DisassociateClientVpnTargetNetworkResponse, kind: :request},
      {name: :disassociate_enclave_certificate_iam_role, input: DisassociateEnclaveCertificateIamRoleRequest, output: DisassociateEnclaveCertificateIamRoleResponse, kind: :request},
      {name: :disassociate_iam_instance_profile, input: DisassociateIamInstanceProfileRequest, output: DisassociateIamInstanceProfileResponse, kind: :request},
      {name: :disassociate_instance_event_window, input: DisassociateInstanceEventWindowRequest, output: DisassociateInstanceEventWindowResponse, kind: :request},
      {name: :disassociate_ipam_byoasn, input: DisassociateIpamByoasnRequest, output: DisassociateIpamByoasnResponse, kind: :request},
      {name: :disassociate_ipam_resource_discovery, input: DisassociateIpamResourceDiscoveryRequest, output: DisassociateIpamResourceDiscoveryResponse, kind: :request},
      {name: :disassociate_kms_key_id, input: DisassociateKmsKeyIdRequest, output: DisassociateKmsKeyIdResponse, kind: :request},
      {name: :disassociate_nat_gateway_address, input: DisassociateNatGatewayAddressRequest, output: DisassociateNatGatewayAddressResponse, kind: :request},
      {name: :disassociate_networking_flex_cost_allocation_policy, input: DisassociateNetworkingFlexCostAllocationPolicyRequest, output: DisassociateNetworkingFlexCostAllocationPolicyResponse, kind: :request},
      {name: :disassociate_route_server, input: DisassociateRouteServerRequest, output: DisassociateRouteServerResponse, kind: :request},
      {name: :disassociate_route_table, input: DisassociateRouteTableRequest, output: Nil, kind: :request},
      {name: :disassociate_security_group_vpc, input: DisassociateSecurityGroupVpcRequest, output: DisassociateSecurityGroupVpcResponse, kind: :request},
      {name: :disassociate_subnet_cidr_block, input: DisassociateSubnetCidrBlockRequest, output: DisassociateSubnetCidrBlockResponse, kind: :request},
      {name: :disassociate_transit_gateway_multicast_domain, input: DisassociateTransitGatewayMulticastDomainRequest, output: DisassociateTransitGatewayMulticastDomainResponse, kind: :request},
      {name: :disassociate_transit_gateway_policy_table, input: DisassociateTransitGatewayPolicyTableRequest, output: DisassociateTransitGatewayPolicyTableResponse, kind: :request},
      {name: :disassociate_transit_gateway_route_table, input: DisassociateTransitGatewayRouteTableRequest, output: DisassociateTransitGatewayRouteTableResponse, kind: :request},
      {name: :disassociate_trunk_interface, input: DisassociateTrunkInterfaceRequest, output: DisassociateTrunkInterfaceResponse, kind: :request},
      {name: :disassociate_vpc_cidr_block, input: DisassociateVpcCidrBlockRequest, output: DisassociateVpcCidrBlockResponse, kind: :request},
      {name: :enable_address_transfer, input: EnableAddressTransferRequest, output: EnableAddressTransferResponse, kind: :request},
      {name: :enable_allowed_images_settings, input: EnableAllowedImagesSettingsRequest, output: EnableAllowedImagesSettingsResponse, kind: :request},
      {name: :enable_application_status_check_suppression, input: EnableApplicationStatusCheckSuppressionRequest, output: EnableApplicationStatusCheckSuppressionResponse, kind: :request},
      {name: :enable_aws_network_performance_metric_subscription, input: EnableAwsNetworkPerformanceMetricSubscriptionRequest, output: EnableAwsNetworkPerformanceMetricSubscriptionResponse, kind: :request},
      {name: :enable_aws_organizations_feature, input: EnableAwsOrganizationsFeatureRequest, output: EnableAwsOrganizationsFeatureResponse, kind: :request},
      {name: :enable_aws_organizations_management, input: EnableAwsOrganizationsManagementRequest, output: EnableAwsOrganizationsManagementResponse, kind: :request},
      {name: :enable_capacity_manager, input: EnableCapacityManagerRequest, output: EnableCapacityManagerResponse, kind: :request},
      {name: :enable_ebs_encryption_by_default, input: EnableEbsEncryptionByDefaultRequest, output: EnableEbsEncryptionByDefaultResponse, kind: :request},
      {name: :enable_fast_launch, input: EnableFastLaunchRequest, output: EnableFastLaunchResponse, kind: :request},
      {name: :enable_fast_snapshot_restores, input: EnableFastSnapshotRestoresRequest, output: EnableFastSnapshotRestoresResponse, kind: :request},
      {name: :enable_image, input: EnableImageRequest, output: EnableImageResponse, kind: :request},
      {name: :enable_image_block_public_access, input: EnableImageBlockPublicAccessRequest, output: EnableImageBlockPublicAccessResponse, kind: :request},
      {name: :enable_image_deprecation, input: EnableImageDeprecationRequest, output: EnableImageDeprecationResponse, kind: :request},
      {name: :enable_image_deregistration_protection, input: EnableImageDeregistrationProtectionRequest, output: EnableImageDeregistrationProtectionResponse, kind: :request},
      {name: :enable_instance_sql_ha_standby_detections, input: EnableInstanceSqlHaStandbyDetectionsRequest, output: EnableInstanceSqlHaStandbyDetectionsResponse, kind: :request},
      {name: :enable_ipam_internet_registry_association, input: EnableIpamInternetRegistryAssociationRequest, output: EnableIpamInternetRegistryAssociationResponse, kind: :request},
      {name: :enable_ipam_organization_admin_account, input: EnableIpamOrganizationAdminAccountRequest, output: EnableIpamOrganizationAdminAccountResponse, kind: :request},
      {name: :enable_ipam_policy, input: EnableIpamPolicyRequest, output: EnableIpamPolicyResponse, kind: :request},
      {name: :enable_reachability_analyzer_organization_sharing, input: EnableReachabilityAnalyzerOrganizationSharingRequest, output: EnableReachabilityAnalyzerOrganizationSharingResponse, kind: :request},
      {name: :enable_route_server_propagation, input: EnableRouteServerPropagationRequest, output: EnableRouteServerPropagationResponse, kind: :request},
      {name: :enable_serial_console_access, input: EnableSerialConsoleAccessRequest, output: EnableSerialConsoleAccessResponse, kind: :request},
      {name: :enable_snapshot_block_public_access, input: EnableSnapshotBlockPublicAccessRequest, output: EnableSnapshotBlockPublicAccessResponse, kind: :request},
      {name: :enable_transit_gateway_route_table_propagation, input: EnableTransitGatewayRouteTablePropagationRequest, output: EnableTransitGatewayRouteTablePropagationResponse, kind: :request},
      {name: :enable_vgw_route_propagation, input: EnableVgwRoutePropagationRequest, output: Nil, kind: :request},
      {name: :enable_volume_io, input: EnableVolumeIORequest, output: Nil, kind: :request},
      {name: :enable_vpc_classic_link, input: EnableVpcClassicLinkRequest, output: EnableVpcClassicLinkResponse, kind: :request},
      {name: :enable_vpc_classic_link_dns_support, input: EnableVpcClassicLinkDnsSupportRequest, output: EnableVpcClassicLinkDnsSupportResponse, kind: :request},
      {name: :export_client_vpn_client_certificate_revocation_list, input: ExportClientVpnClientCertificateRevocationListRequest, output: ExportClientVpnClientCertificateRevocationListResponse, kind: :request},
      {name: :export_client_vpn_client_configuration, input: ExportClientVpnClientConfigurationRequest, output: ExportClientVpnClientConfigurationResponse, kind: :request},
      {name: :export_image, input: ExportImageRequest, output: ExportImageResponse, kind: :request},
      {name: :export_transit_gateway_routes, input: ExportTransitGatewayRoutesRequest, output: ExportTransitGatewayRoutesResponse, kind: :request},
      {name: :export_verified_access_instance_client_configuration, input: ExportVerifiedAccessInstanceClientConfigurationRequest, output: ExportVerifiedAccessInstanceClientConfigurationResponse, kind: :request},
      {name: :failover_volumes, input: FailoverVolumesRequest, output: FailoverVolumesResponse, kind: :request},
      {name: :get_active_vpn_tunnel_status, input: GetActiveVpnTunnelStatusRequest, output: GetActiveVpnTunnelStatusResponse, kind: :request},
      {name: :get_allowed_images_settings, input: GetAllowedImagesSettingsRequest, output: GetAllowedImagesSettingsResponse, kind: :request},
      {name: :get_associated_enclave_certificate_iam_roles, input: GetAssociatedEnclaveCertificateIamRolesRequest, output: GetAssociatedEnclaveCertificateIamRolesResponse, kind: :request},
      {name: :get_associated_ipv6_pool_cidrs, input: GetAssociatedIpv6PoolCidrsRequest, output: GetAssociatedIpv6PoolCidrsResponse, kind: :request},
      {name: :get_aws_network_performance_data, input: GetAwsNetworkPerformanceDataRequest, output: GetAwsNetworkPerformanceDataResponse, kind: :request},
      {name: :get_aws_organizations_feature_state, input: GetAwsOrganizationsFeatureStateRequest, output: GetAwsOrganizationsFeatureStateResponse, kind: :request},
      {name: :get_capacity_manager_attributes, input: GetCapacityManagerAttributesRequest, output: GetCapacityManagerAttributesResponse, kind: :request},
      {name: :get_capacity_manager_metric_data, input: GetCapacityManagerMetricDataRequest, output: GetCapacityManagerMetricDataResponse, kind: :request},
      {name: :get_capacity_manager_metric_dimensions, input: GetCapacityManagerMetricDimensionsRequest, output: GetCapacityManagerMetricDimensionsResponse, kind: :request},
      {name: :get_capacity_manager_monitored_tag_keys, input: GetCapacityManagerMonitoredTagKeysRequest, output: GetCapacityManagerMonitoredTagKeysResponse, kind: :request},
      {name: :get_capacity_manager_supportability_scores, input: GetCapacityManagerSupportabilityScoresRequest, output: GetCapacityManagerSupportabilityScoresResponse, kind: :request},
      {name: :get_capacity_reservation_usage, input: GetCapacityReservationUsageRequest, output: GetCapacityReservationUsageResponse, kind: :request},
      {name: :get_client_vpn_endpoint_authorization_policy, input: GetClientVpnEndpointAuthorizationPolicyRequest, output: GetClientVpnEndpointAuthorizationPolicyResponse, kind: :request},
      {name: :get_coip_pool_usage, input: GetCoipPoolUsageRequest, output: GetCoipPoolUsageResponse, kind: :request},
      {name: :get_console_output, input: GetConsoleOutputRequest, output: GetConsoleOutputResponse, kind: :request},
      {name: :get_console_screenshot, input: GetConsoleScreenshotRequest, output: GetConsoleScreenshotResponse, kind: :request},
      {name: :get_declarative_policies_report_summary, input: GetDeclarativePoliciesReportSummaryRequest, output: GetDeclarativePoliciesReportSummaryResponse, kind: :request},
      {name: :get_default_credit_specification, input: GetDefaultCreditSpecificationRequest, output: GetDefaultCreditSpecificationResponse, kind: :request},
      {name: :get_ebs_default_kms_key_id, input: GetEbsDefaultKmsKeyIdRequest, output: GetEbsDefaultKmsKeyIdResponse, kind: :request},
      {name: :get_ebs_encryption_by_default, input: GetEbsEncryptionByDefaultRequest, output: GetEbsEncryptionByDefaultResponse, kind: :request},
      {name: :get_enabled_ipam_policy, input: GetEnabledIpamPolicyRequest, output: GetEnabledIpamPolicyResponse, kind: :request},
      {name: :get_flow_logs_integration_template, input: GetFlowLogsIntegrationTemplateRequest, output: GetFlowLogsIntegrationTemplateResponse, kind: :request},
      {name: :get_groups_for_capacity_reservation, input: GetGroupsForCapacityReservationRequest, output: GetGroupsForCapacityReservationResponse, kind: :request},
      {name: :get_host_reservation_purchase_preview, input: GetHostReservationPurchasePreviewRequest, output: GetHostReservationPurchasePreviewResponse, kind: :request},
      {name: :get_image_ancestry, input: GetImageAncestryRequest, output: GetImageAncestryResponse, kind: :request},
      {name: :get_image_block_public_access_state, input: GetImageBlockPublicAccessStateRequest, output: GetImageBlockPublicAccessStateResponse, kind: :request},
      {name: :get_image_findings, input: GetImageFindingsRequest, output: GetImageFindingsResponse, kind: :request},
      {name: :get_instance_metadata_defaults, input: GetInstanceMetadataDefaultsRequest, output: GetInstanceMetadataDefaultsResponse, kind: :request},
      {name: :get_instance_tpm_ek_pub, input: GetInstanceTpmEkPubRequest, output: GetInstanceTpmEkPubResponse, kind: :request},
      {name: :get_instance_types_from_instance_requirements, input: GetInstanceTypesFromInstanceRequirementsRequest, output: GetInstanceTypesFromInstanceRequirementsResponse, kind: :request},
      {name: :get_instance_uefi_data, input: GetInstanceUefiDataRequest, output: GetInstanceUefiDataResponse, kind: :request},
      {name: :get_ipam_address_history, input: GetIpamAddressHistoryRequest, output: GetIpamAddressHistoryResponse, kind: :request},
      {name: :get_ipam_discovered_accounts, input: GetIpamDiscoveredAccountsRequest, output: GetIpamDiscoveredAccountsResponse, kind: :request},
      {name: :get_ipam_discovered_public_addresses, input: GetIpamDiscoveredPublicAddressesRequest, output: GetIpamDiscoveredPublicAddressesResponse, kind: :request},
      {name: :get_ipam_discovered_resource_cidrs, input: GetIpamDiscoveredResourceCidrsRequest, output: GetIpamDiscoveredResourceCidrsResponse, kind: :request},
      {name: :get_ipam_discovered_routes, input: GetIpamDiscoveredRoutesRequest, output: GetIpamDiscoveredRoutesResponse, kind: :request},
      {name: :get_ipam_internet_registry_association_asns, input: GetIpamInternetRegistryAssociationAsnsRequest, output: GetIpamInternetRegistryAssociationAsnsResponse, kind: :request},
      {name: :get_ipam_internet_registry_association_cidrs, input: GetIpamInternetRegistryAssociationCidrsRequest, output: GetIpamInternetRegistryAssociationCidrsResponse, kind: :request},
      {name: :get_ipam_policy_allocation_rules, input: GetIpamPolicyAllocationRulesRequest, output: GetIpamPolicyAllocationRulesResponse, kind: :request},
      {name: :get_ipam_policy_organization_targets, input: GetIpamPolicyOrganizationTargetsRequest, output: GetIpamPolicyOrganizationTargetsResponse, kind: :request},
      {name: :get_ipam_pool_allocations, input: GetIpamPoolAllocationsRequest, output: GetIpamPoolAllocationsResponse, kind: :request},
      {name: :get_ipam_pool_cidrs, input: GetIpamPoolCidrsRequest, output: GetIpamPoolCidrsResponse, kind: :request},
      {name: :get_ipam_prefix_list_resolver_rules, input: GetIpamPrefixListResolverRulesRequest, output: GetIpamPrefixListResolverRulesResponse, kind: :request},
      {name: :get_ipam_prefix_list_resolver_version_entries, input: GetIpamPrefixListResolverVersionEntriesRequest, output: GetIpamPrefixListResolverVersionEntriesResponse, kind: :request},
      {name: :get_ipam_prefix_list_resolver_versions, input: GetIpamPrefixListResolverVersionsRequest, output: GetIpamPrefixListResolverVersionsResponse, kind: :request},
      {name: :get_ipam_resource_cidrs, input: GetIpamResourceCidrsRequest, output: GetIpamResourceCidrsResponse, kind: :request},
      {name: :get_ipam_route_origin_authorizations, input: GetIpamRouteOriginAuthorizationsRequest, output: GetIpamRouteOriginAuthorizationsResponse, kind: :request},
      {name: :get_ipam_route_protection_findings, input: GetIpamRouteProtectionFindingsRequest, output: GetIpamRouteProtectionFindingsResponse, kind: :request},
      {name: :get_ipam_routing_policy_registration_deltas, input: GetIpamRoutingPolicyRegistrationDeltasRequest, output: GetIpamRoutingPolicyRegistrationDeltasResponse, kind: :request},
      {name: :get_ipam_routing_policy_registrations, input: GetIpamRoutingPolicyRegistrationsRequest, output: GetIpamRoutingPolicyRegistrationsResponse, kind: :request},
      {name: :get_launch_template_data, input: GetLaunchTemplateDataRequest, output: GetLaunchTemplateDataResponse, kind: :request},
      {name: :get_managed_prefix_list_associations, input: GetManagedPrefixListAssociationsRequest, output: GetManagedPrefixListAssociationsResponse, kind: :request},
      {name: :get_managed_prefix_list_entries, input: GetManagedPrefixListEntriesRequest, output: GetManagedPrefixListEntriesResponse, kind: :request},
      {name: :get_managed_resource_visibility, input: GetManagedResourceVisibilityRequest, output: GetManagedResourceVisibilityResponse, kind: :request},
      {name: :get_networking_flex_cost_allocation_policy_versions, input: GetNetworkingFlexCostAllocationPolicyVersionsRequest, output: GetNetworkingFlexCostAllocationPolicyVersionsResponse, kind: :request},
      {name: :get_network_insights_access_scope_analysis_findings, input: GetNetworkInsightsAccessScopeAnalysisFindingsRequest, output: GetNetworkInsightsAccessScopeAnalysisFindingsResponse, kind: :request},
      {name: :get_network_insights_access_scope_content, input: GetNetworkInsightsAccessScopeContentRequest, output: GetNetworkInsightsAccessScopeContentResponse, kind: :request},
      {name: :get_password_data, input: GetPasswordDataRequest, output: GetPasswordDataResponse, kind: :request},
      {name: :get_reserved_instances_exchange_quote, input: GetReservedInstancesExchangeQuoteRequest, output: GetReservedInstancesExchangeQuoteResponse, kind: :request},
      {name: :get_route_server_associations, input: GetRouteServerAssociationsRequest, output: GetRouteServerAssociationsResponse, kind: :request},
      {name: :get_route_server_propagations, input: GetRouteServerPropagationsRequest, output: GetRouteServerPropagationsResponse, kind: :request},
      {name: :get_route_server_routing_database, input: GetRouteServerRoutingDatabaseRequest, output: GetRouteServerRoutingDatabaseResponse, kind: :request},
      {name: :get_security_groups_for_vpc, input: GetSecurityGroupsForVpcRequest, output: GetSecurityGroupsForVpcResponse, kind: :request},
      {name: :get_serial_console_access_status, input: GetSerialConsoleAccessStatusRequest, output: GetSerialConsoleAccessStatusResponse, kind: :request},
      {name: :get_snapshot_block_public_access_state, input: GetSnapshotBlockPublicAccessStateRequest, output: GetSnapshotBlockPublicAccessStateResponse, kind: :request},
      {name: :get_spot_placement_scores, input: GetSpotPlacementScoresRequest, output: GetSpotPlacementScoresResponse, kind: :request},
      {name: :get_subnet_cidr_reservations, input: GetSubnetCidrReservationsRequest, output: GetSubnetCidrReservationsResponse, kind: :request},
      {name: :get_transit_gateway_attachment_nat_configuration, input: GetTransitGatewayAttachmentNatConfigurationRequest, output: GetTransitGatewayAttachmentNatConfigurationResponse, kind: :request},
      {name: :get_transit_gateway_attachment_propagations, input: GetTransitGatewayAttachmentPropagationsRequest, output: GetTransitGatewayAttachmentPropagationsResponse, kind: :request},
      {name: :get_transit_gateway_metering_policy_entries, input: GetTransitGatewayMeteringPolicyEntriesRequest, output: GetTransitGatewayMeteringPolicyEntriesResponse, kind: :request},
      {name: :get_transit_gateway_multicast_domain_associations, input: GetTransitGatewayMulticastDomainAssociationsRequest, output: GetTransitGatewayMulticastDomainAssociationsResponse, kind: :request},
      {name: :get_transit_gateway_policy_table_associations, input: GetTransitGatewayPolicyTableAssociationsRequest, output: GetTransitGatewayPolicyTableAssociationsResponse, kind: :request},
      {name: :get_transit_gateway_policy_table_entries, input: GetTransitGatewayPolicyTableEntriesRequest, output: GetTransitGatewayPolicyTableEntriesResponse, kind: :request},
      {name: :get_transit_gateway_prefix_list_references, input: GetTransitGatewayPrefixListReferencesRequest, output: GetTransitGatewayPrefixListReferencesResponse, kind: :request},
      {name: :get_transit_gateway_route_table_associations, input: GetTransitGatewayRouteTableAssociationsRequest, output: GetTransitGatewayRouteTableAssociationsResponse, kind: :request},
      {name: :get_transit_gateway_route_table_propagations, input: GetTransitGatewayRouteTablePropagationsRequest, output: GetTransitGatewayRouteTablePropagationsResponse, kind: :request},
      {name: :get_verified_access_endpoint_policy, input: GetVerifiedAccessEndpointPolicyRequest, output: GetVerifiedAccessEndpointPolicyResponse, kind: :request},
      {name: :get_verified_access_endpoint_targets, input: GetVerifiedAccessEndpointTargetsRequest, output: GetVerifiedAccessEndpointTargetsResponse, kind: :request},
      {name: :get_verified_access_group_policy, input: GetVerifiedAccessGroupPolicyRequest, output: GetVerifiedAccessGroupPolicyResponse, kind: :request},
      {name: :get_vpc_resources_blocking_encryption_enforcement, input: GetVpcResourcesBlockingEncryptionEnforcementRequest, output: GetVpcResourcesBlockingEncryptionEnforcementResponse, kind: :request},
      {name: :get_vpn_connection_device_sample_configuration, input: GetVpnConnectionDeviceSampleConfigurationRequest, output: GetVpnConnectionDeviceSampleConfigurationResponse, kind: :request},
      {name: :get_vpn_connection_device_types, input: GetVpnConnectionDeviceTypesRequest, output: GetVpnConnectionDeviceTypesResponse, kind: :request},
      {name: :get_vpn_tunnel_replacement_status, input: GetVpnTunnelReplacementStatusRequest, output: GetVpnTunnelReplacementStatusResponse, kind: :request},
      {name: :import_client_vpn_client_certificate_revocation_list, input: ImportClientVpnClientCertificateRevocationListRequest, output: ImportClientVpnClientCertificateRevocationListResponse, kind: :request},
      {name: :import_image, input: ImportImageRequest, output: ImportImageResponse, kind: :request},
      {name: :import_instance, input: ImportInstanceRequest, output: ImportInstanceResponse, kind: :request},
      {name: :import_key_pair, input: ImportKeyPairRequest, output: ImportKeyPairResponse, kind: :request},
      {name: :import_snapshot, input: ImportSnapshotRequest, output: ImportSnapshotResponse, kind: :request},
      {name: :import_volume, input: ImportVolumeRequest, output: ImportVolumeResponse, kind: :request},
      {name: :list_images_in_recycle_bin, input: ListImagesInRecycleBinRequest, output: ListImagesInRecycleBinResponse, kind: :request},
      {name: :list_snapshots_in_recycle_bin, input: ListSnapshotsInRecycleBinRequest, output: ListSnapshotsInRecycleBinResponse, kind: :request},
      {name: :list_volumes_in_recycle_bin, input: ListVolumesInRecycleBinRequest, output: ListVolumesInRecycleBinResponse, kind: :request},
      {name: :lock_snapshot, input: LockSnapshotRequest, output: LockSnapshotResponse, kind: :request},
      {name: :modify_account_vpc_encryption_control, input: ModifyAccountVpcEncryptionControlRequest, output: ModifyAccountVpcEncryptionControlResponse, kind: :request},
      {name: :modify_address_attribute, input: ModifyAddressAttributeRequest, output: ModifyAddressAttributeResponse, kind: :request},
      {name: :modify_application_status_check, input: ModifyApplicationStatusCheckRequest, output: ModifyApplicationStatusCheckResponse, kind: :request},
      {name: :modify_availability_zone_group, input: ModifyAvailabilityZoneGroupRequest, output: ModifyAvailabilityZoneGroupResponse, kind: :request},
      {name: :modify_capacity_reservation, input: ModifyCapacityReservationRequest, output: ModifyCapacityReservationResponse, kind: :request},
      {name: :modify_capacity_reservation_fleet, input: ModifyCapacityReservationFleetRequest, output: ModifyCapacityReservationFleetResponse, kind: :request},
      {name: :modify_client_vpn_endpoint, input: ModifyClientVpnEndpointRequest, output: ModifyClientVpnEndpointResponse, kind: :request},
      {name: :modify_client_vpn_endpoint_authorization_policy, input: ModifyClientVpnEndpointAuthorizationPolicyRequest, output: ModifyClientVpnEndpointAuthorizationPolicyResponse, kind: :request},
      {name: :modify_default_credit_specification, input: ModifyDefaultCreditSpecificationRequest, output: ModifyDefaultCreditSpecificationResponse, kind: :request},
      {name: :modify_ebs_default_kms_key_id, input: ModifyEbsDefaultKmsKeyIdRequest, output: ModifyEbsDefaultKmsKeyIdResponse, kind: :request},
      {name: :modify_fleet, input: ModifyFleetRequest, output: ModifyFleetResponse, kind: :request},
      {name: :modify_fpga_image_attribute, input: ModifyFpgaImageAttributeRequest, output: ModifyFpgaImageAttributeResponse, kind: :request},
      {name: :modify_hosts, input: ModifyHostsRequest, output: ModifyHostsResponse, kind: :request},
      {name: :modify_identity_id_format, input: ModifyIdentityIdFormatRequest, output: Nil, kind: :request},
      {name: :modify_id_format, input: ModifyIdFormatRequest, output: Nil, kind: :request},
      {name: :modify_image_attribute, input: ModifyImageAttributeRequest, output: Nil, kind: :request},
      {name: :modify_instance_attribute, input: ModifyInstanceAttributeRequest, output: Nil, kind: :request},
      {name: :modify_instance_capacity_reservation_attributes, input: ModifyInstanceCapacityReservationAttributesRequest, output: ModifyInstanceCapacityReservationAttributesResponse, kind: :request},
      {name: :modify_instance_connect_endpoint, input: ModifyInstanceConnectEndpointRequest, output: ModifyInstanceConnectEndpointResponse, kind: :request},
      {name: :modify_instance_cpu_options, input: ModifyInstanceCpuOptionsRequest, output: ModifyInstanceCpuOptionsResponse, kind: :request},
      {name: :modify_instance_credit_specification, input: ModifyInstanceCreditSpecificationRequest, output: ModifyInstanceCreditSpecificationResponse, kind: :request},
      {name: :modify_instance_event_start_time, input: ModifyInstanceEventStartTimeRequest, output: ModifyInstanceEventStartTimeResponse, kind: :request},
      {name: :modify_instance_event_window, input: ModifyInstanceEventWindowRequest, output: ModifyInstanceEventWindowResponse, kind: :request},
      {name: :modify_instance_maintenance_options, input: ModifyInstanceMaintenanceOptionsRequest, output: ModifyInstanceMaintenanceOptionsResponse, kind: :request},
      {name: :modify_instance_metadata_defaults, input: ModifyInstanceMetadataDefaultsRequest, output: ModifyInstanceMetadataDefaultsResponse, kind: :request},
      {name: :modify_instance_metadata_options, input: ModifyInstanceMetadataOptionsRequest, output: ModifyInstanceMetadataOptionsResponse, kind: :request},
      {name: :modify_instance_network_performance_options, input: ModifyInstanceNetworkPerformanceRequest, output: ModifyInstanceNetworkPerformanceResponse, kind: :request},
      {name: :modify_instance_placement, input: ModifyInstancePlacementRequest, output: ModifyInstancePlacementResponse, kind: :request},
      {name: :modify_ipam, input: ModifyIpamRequest, output: ModifyIpamResponse, kind: :request},
      {name: :modify_ipam_policy_allocation_rules, input: ModifyIpamPolicyAllocationRulesRequest, output: ModifyIpamPolicyAllocationRulesResponse, kind: :request},
      {name: :modify_ipam_pool, input: ModifyIpamPoolRequest, output: ModifyIpamPoolResponse, kind: :request},
      {name: :modify_ipam_pool_allocation, input: ModifyIpamPoolAllocationRequest, output: ModifyIpamPoolAllocationResponse, kind: :request},
      {name: :modify_ipam_prefix_list_resolver, input: ModifyIpamPrefixListResolverRequest, output: ModifyIpamPrefixListResolverResponse, kind: :request},
      {name: :modify_ipam_prefix_list_resolver_target, input: ModifyIpamPrefixListResolverTargetRequest, output: ModifyIpamPrefixListResolverTargetResponse, kind: :request},
      {name: :modify_ipam_resource_cidr, input: ModifyIpamResourceCidrRequest, output: ModifyIpamResourceCidrResponse, kind: :request},
      {name: :modify_ipam_resource_discovery, input: ModifyIpamResourceDiscoveryRequest, output: ModifyIpamResourceDiscoveryResponse, kind: :request},
      {name: :modify_ipam_routing_policy_registration, input: ModifyIpamRoutingPolicyRegistrationRequest, output: ModifyIpamRoutingPolicyRegistrationResponse, kind: :request},
      {name: :modify_ipam_scope, input: ModifyIpamScopeRequest, output: ModifyIpamScopeResponse, kind: :request},
      {name: :modify_launch_template, input: ModifyLaunchTemplateRequest, output: ModifyLaunchTemplateResponse, kind: :request},
      {name: :modify_local_gateway_route, input: ModifyLocalGatewayRouteRequest, output: ModifyLocalGatewayRouteResponse, kind: :request},
      {name: :modify_managed_prefix_list, input: ModifyManagedPrefixListRequest, output: ModifyManagedPrefixListResponse, kind: :request},
      {name: :modify_managed_resource_visibility, input: ModifyManagedResourceVisibilityRequest, output: ModifyManagedResourceVisibilityResponse, kind: :request},
      {name: :modify_metric_category, input: ModifyMetricCategoryRequest, output: ModifyMetricCategoryResponse, kind: :request},
      {name: :modify_networking_flex_cost_allocation_policy, input: ModifyNetworkingFlexCostAllocationPolicyRequest, output: ModifyNetworkingFlexCostAllocationPolicyResponse, kind: :request},
      {name: :modify_network_interface_attribute, input: ModifyNetworkInterfaceAttributeRequest, output: Nil, kind: :request},
      {name: :modify_private_dns_name_options, input: ModifyPrivateDnsNameOptionsRequest, output: ModifyPrivateDnsNameOptionsResponse, kind: :request},
      {name: :modify_public_ip_dns_name_options, input: ModifyPublicIpDnsNameOptionsRequest, output: ModifyPublicIpDnsNameOptionsResponse, kind: :request},
      {name: :modify_reserved_instances, input: ModifyReservedInstancesRequest, output: ModifyReservedInstancesResponse, kind: :request},
      {name: :modify_route_server, input: ModifyRouteServerRequest, output: ModifyRouteServerResponse, kind: :request},
      {name: :modify_security_group_attribute, input: ModifySecurityGroupAttributeRequest, output: ModifySecurityGroupAttributeResponse, kind: :request},
      {name: :modify_security_group_rules, input: ModifySecurityGroupRulesRequest, output: ModifySecurityGroupRulesResponse, kind: :request},
      {name: :modify_snapshot_attribute, input: ModifySnapshotAttributeRequest, output: Nil, kind: :request},
      {name: :modify_snapshot_tier, input: ModifySnapshotTierRequest, output: ModifySnapshotTierResponse, kind: :request},
      {name: :modify_spot_fleet_request, input: ModifySpotFleetRequestRequest, output: ModifySpotFleetRequestResponse, kind: :request},
      {name: :modify_subnet_attribute, input: ModifySubnetAttributeRequest, output: Nil, kind: :request},
      {name: :modify_traffic_mirror_filter_network_services, input: ModifyTrafficMirrorFilterNetworkServicesRequest, output: ModifyTrafficMirrorFilterNetworkServicesResponse, kind: :request},
      {name: :modify_traffic_mirror_filter_rule, input: ModifyTrafficMirrorFilterRuleRequest, output: ModifyTrafficMirrorFilterRuleResponse, kind: :request},
      {name: :modify_traffic_mirror_session, input: ModifyTrafficMirrorSessionRequest, output: ModifyTrafficMirrorSessionResponse, kind: :request},
      {name: :modify_transit_gateway, input: ModifyTransitGatewayRequest, output: ModifyTransitGatewayResponse, kind: :request},
      {name: :modify_transit_gateway_attachment_nat_configuration, input: ModifyTransitGatewayAttachmentNatConfigurationRequest, output: ModifyTransitGatewayAttachmentNatConfigurationResponse, kind: :request},
      {name: :modify_transit_gateway_metering_policy, input: ModifyTransitGatewayMeteringPolicyRequest, output: ModifyTransitGatewayMeteringPolicyResponse, kind: :request},
      {name: :modify_transit_gateway_network_function_attachment, input: ModifyTransitGatewayNetworkFunctionAttachmentRequest, output: ModifyTransitGatewayNetworkFunctionAttachmentResponse, kind: :request},
      {name: :modify_transit_gateway_peering_attachment, input: ModifyTransitGatewayPeeringAttachmentRequest, output: ModifyTransitGatewayPeeringAttachmentResponse, kind: :request},
      {name: :modify_transit_gateway_policy_table_entry, input: ModifyTransitGatewayPolicyTableEntryRequest, output: ModifyTransitGatewayPolicyTableEntryResponse, kind: :request},
      {name: :modify_transit_gateway_prefix_list_reference, input: ModifyTransitGatewayPrefixListReferenceRequest, output: ModifyTransitGatewayPrefixListReferenceResponse, kind: :request},
      {name: :modify_transit_gateway_vpc_attachment, input: ModifyTransitGatewayVpcAttachmentRequest, output: ModifyTransitGatewayVpcAttachmentResponse, kind: :request},
      {name: :modify_verified_access_endpoint, input: ModifyVerifiedAccessEndpointRequest, output: ModifyVerifiedAccessEndpointResponse, kind: :request},
      {name: :modify_verified_access_endpoint_policy, input: ModifyVerifiedAccessEndpointPolicyRequest, output: ModifyVerifiedAccessEndpointPolicyResponse, kind: :request},
      {name: :modify_verified_access_group, input: ModifyVerifiedAccessGroupRequest, output: ModifyVerifiedAccessGroupResponse, kind: :request},
      {name: :modify_verified_access_group_policy, input: ModifyVerifiedAccessGroupPolicyRequest, output: ModifyVerifiedAccessGroupPolicyResponse, kind: :request},
      {name: :modify_verified_access_instance, input: ModifyVerifiedAccessInstanceRequest, output: ModifyVerifiedAccessInstanceResponse, kind: :request},
      {name: :modify_verified_access_instance_logging_configuration, input: ModifyVerifiedAccessInstanceLoggingConfigurationRequest, output: ModifyVerifiedAccessInstanceLoggingConfigurationResponse, kind: :request},
      {name: :modify_verified_access_trust_provider, input: ModifyVerifiedAccessTrustProviderRequest, output: ModifyVerifiedAccessTrustProviderResponse, kind: :request},
      {name: :modify_volume, input: ModifyVolumeRequest, output: ModifyVolumeResponse, kind: :request},
      {name: :modify_volume_attribute, input: ModifyVolumeAttributeRequest, output: Nil, kind: :request},
      {name: :modify_vpc_attribute, input: ModifyVpcAttributeRequest, output: Nil, kind: :request},
      {name: :modify_vpc_block_public_access_exclusion, input: ModifyVpcBlockPublicAccessExclusionRequest, output: ModifyVpcBlockPublicAccessExclusionResponse, kind: :request},
      {name: :modify_vpc_block_public_access_options, input: ModifyVpcBlockPublicAccessOptionsRequest, output: ModifyVpcBlockPublicAccessOptionsResponse, kind: :request},
      {name: :modify_vpc_encryption_control, input: ModifyVpcEncryptionControlRequest, output: ModifyVpcEncryptionControlResponse, kind: :request},
      {name: :modify_vpc_endpoint, input: ModifyVpcEndpointRequest, output: ModifyVpcEndpointResponse, kind: :request},
      {name: :modify_vpc_endpoint_connection_notification, input: ModifyVpcEndpointConnectionNotificationRequest, output: ModifyVpcEndpointConnectionNotificationResponse, kind: :request},
      {name: :modify_vpc_endpoint_payer_responsibility, input: ModifyVpcEndpointPayerResponsibilityRequest, output: ModifyVpcEndpointPayerResponsibilityResponse, kind: :request},
      {name: :modify_vpc_endpoint_service_configuration, input: ModifyVpcEndpointServiceConfigurationRequest, output: ModifyVpcEndpointServiceConfigurationResponse, kind: :request},
      {name: :modify_vpc_endpoint_service_payer_responsibility, input: ModifyVpcEndpointServicePayerResponsibilityRequest, output: ModifyVpcEndpointServicePayerResponsibilityResponse, kind: :request},
      {name: :modify_vpc_endpoint_service_permissions, input: ModifyVpcEndpointServicePermissionsRequest, output: ModifyVpcEndpointServicePermissionsResponse, kind: :request},
      {name: :modify_vpc_peering_connection_options, input: ModifyVpcPeeringConnectionOptionsRequest, output: ModifyVpcPeeringConnectionOptionsResponse, kind: :request},
      {name: :modify_vpc_tenancy, input: ModifyVpcTenancyRequest, output: ModifyVpcTenancyResponse, kind: :request},
      {name: :modify_vpn_connection, input: ModifyVpnConnectionRequest, output: ModifyVpnConnectionResponse, kind: :request},
      {name: :modify_vpn_connection_options, input: ModifyVpnConnectionOptionsRequest, output: ModifyVpnConnectionOptionsResponse, kind: :request},
      {name: :modify_vpn_tunnel_certificate, input: ModifyVpnTunnelCertificateRequest, output: ModifyVpnTunnelCertificateResponse, kind: :request},
      {name: :modify_vpn_tunnel_options, input: ModifyVpnTunnelOptionsRequest, output: ModifyVpnTunnelOptionsResponse, kind: :request},
      {name: :monitor_instances, input: MonitorInstancesRequest, output: MonitorInstancesResponse, kind: :request},
      {name: :move_address_to_vpc, input: MoveAddressToVpcRequest, output: MoveAddressToVpcResponse, kind: :request},
      {name: :move_byoip_cidr_to_ipam, input: MoveByoipCidrToIpamRequest, output: MoveByoipCidrToIpamResponse, kind: :request},
      {name: :move_capacity_reservation_instances, input: MoveCapacityReservationInstancesRequest, output: MoveCapacityReservationInstancesResponse, kind: :request},
      {name: :provision_byoip_cidr, input: ProvisionByoipCidrRequest, output: ProvisionByoipCidrResponse, kind: :request},
      {name: :provision_ipam_byoasn, input: ProvisionIpamByoasnRequest, output: ProvisionIpamByoasnResponse, kind: :request},
      {name: :provision_ipam_pool_cidr, input: ProvisionIpamPoolCidrRequest, output: ProvisionIpamPoolCidrResponse, kind: :request},
      {name: :provision_public_ipv4_pool_cidr, input: ProvisionPublicIpv4PoolCidrRequest, output: ProvisionPublicIpv4PoolCidrResponse, kind: :request},
      {name: :purchase_capacity_block, input: PurchaseCapacityBlockRequest, output: PurchaseCapacityBlockResponse, kind: :request},
      {name: :purchase_capacity_block_extension, input: PurchaseCapacityBlockExtensionRequest, output: PurchaseCapacityBlockExtensionResponse, kind: :request},
      {name: :purchase_host_reservation, input: PurchaseHostReservationRequest, output: PurchaseHostReservationResponse, kind: :request},
      {name: :purchase_reserved_instances_offering, input: PurchaseReservedInstancesOfferingRequest, output: PurchaseReservedInstancesOfferingResponse, kind: :request},
      {name: :purchase_scheduled_instances, input: PurchaseScheduledInstancesRequest, output: PurchaseScheduledInstancesResponse, kind: :request},
      {name: :reboot_instances, input: RebootInstancesRequest, output: Nil, kind: :request},
      {name: :register_image, input: RegisterImageRequest, output: RegisterImageResponse, kind: :request},
      {name: :register_instance_event_notification_attributes, input: RegisterInstanceEventNotificationAttributesRequest, output: RegisterInstanceEventNotificationAttributesResponse, kind: :request},
      {name: :register_transit_gateway_multicast_group_members, input: RegisterTransitGatewayMulticastGroupMembersRequest, output: RegisterTransitGatewayMulticastGroupMembersResponse, kind: :request},
      {name: :register_transit_gateway_multicast_group_sources, input: RegisterTransitGatewayMulticastGroupSourcesRequest, output: RegisterTransitGatewayMulticastGroupSourcesResponse, kind: :request},
      {name: :reject_capacity_reservation_billing_ownership, input: RejectCapacityReservationBillingOwnershipRequest, output: RejectCapacityReservationBillingOwnershipResponse, kind: :request},
      {name: :reject_transit_gateway_client_vpn_attachment, input: RejectTransitGatewayClientVpnAttachmentRequest, output: RejectTransitGatewayClientVpnAttachmentResponse, kind: :request},
      {name: :reject_transit_gateway_multicast_domain_associations, input: RejectTransitGatewayMulticastDomainAssociationsRequest, output: RejectTransitGatewayMulticastDomainAssociationsResponse, kind: :request},
      {name: :reject_transit_gateway_peering_attachment, input: RejectTransitGatewayPeeringAttachmentRequest, output: RejectTransitGatewayPeeringAttachmentResponse, kind: :request},
      {name: :reject_transit_gateway_sse_connect_attachment, input: RejectTransitGatewaySseConnectAttachmentRequest, output: RejectTransitGatewaySseConnectAttachmentResponse, kind: :request},
      {name: :reject_transit_gateway_vpc_attachment, input: RejectTransitGatewayVpcAttachmentRequest, output: RejectTransitGatewayVpcAttachmentResponse, kind: :request},
      {name: :reject_vpc_endpoint_connections, input: RejectVpcEndpointConnectionsRequest, output: RejectVpcEndpointConnectionsResponse, kind: :request},
      {name: :reject_vpc_peering_connection, input: RejectVpcPeeringConnectionRequest, output: RejectVpcPeeringConnectionResponse, kind: :request},
      {name: :release_address, input: ReleaseAddressRequest, output: Nil, kind: :request},
      {name: :release_hosts, input: ReleaseHostsRequest, output: ReleaseHostsResponse, kind: :request},
      {name: :release_ipam_pool_allocation, input: ReleaseIpamPoolAllocationRequest, output: ReleaseIpamPoolAllocationResponse, kind: :request},
      {name: :replace_iam_instance_profile_association, input: ReplaceIamInstanceProfileAssociationRequest, output: ReplaceIamInstanceProfileAssociationResponse, kind: :request},
      {name: :replace_image_criteria_in_allowed_images_settings, input: ReplaceImageCriteriaInAllowedImagesSettingsRequest, output: ReplaceImageCriteriaInAllowedImagesSettingsResponse, kind: :request},
      {name: :replace_image_instance_type_specification, input: ReplaceImageInstanceTypeSpecificationRequest, output: ReplaceImageInstanceTypeSpecificationResponse, kind: :request},
      {name: :replace_network_acl_association, input: ReplaceNetworkAclAssociationRequest, output: ReplaceNetworkAclAssociationResponse, kind: :request},
      {name: :replace_network_acl_entry, input: ReplaceNetworkAclEntryRequest, output: Nil, kind: :request},
      {name: :replace_route, input: ReplaceRouteRequest, output: Nil, kind: :request},
      {name: :replace_route_table_association, input: ReplaceRouteTableAssociationRequest, output: ReplaceRouteTableAssociationResponse, kind: :request},
      {name: :replace_transit_gateway_route, input: ReplaceTransitGatewayRouteRequest, output: ReplaceTransitGatewayRouteResponse, kind: :request},
      {name: :replace_vpn_tunnel, input: ReplaceVpnTunnelRequest, output: ReplaceVpnTunnelResponse, kind: :request},
      {name: :report_instance_status, input: ReportInstanceStatusRequest, output: Nil, kind: :request},
      {name: :request_spot_fleet, input: RequestSpotFleetRequest, output: RequestSpotFleetResponse, kind: :request},
      {name: :request_spot_instances, input: RequestSpotInstancesRequest, output: RequestSpotInstancesResponse, kind: :request},
      {name: :reset_address_attribute, input: ResetAddressAttributeRequest, output: ResetAddressAttributeResponse, kind: :request},
      {name: :reset_ebs_default_kms_key_id, input: ResetEbsDefaultKmsKeyIdRequest, output: ResetEbsDefaultKmsKeyIdResponse, kind: :request},
      {name: :reset_fpga_image_attribute, input: ResetFpgaImageAttributeRequest, output: ResetFpgaImageAttributeResponse, kind: :request},
      {name: :reset_image_attribute, input: ResetImageAttributeRequest, output: Nil, kind: :request},
      {name: :reset_instance_attribute, input: ResetInstanceAttributeRequest, output: Nil, kind: :request},
      {name: :reset_network_interface_attribute, input: ResetNetworkInterfaceAttributeRequest, output: Nil, kind: :request},
      {name: :reset_security_group_attribute, input: ResetSecurityGroupAttributeRequest, output: ResetSecurityGroupAttributeResponse, kind: :request},
      {name: :reset_snapshot_attribute, input: ResetSnapshotAttributeRequest, output: Nil, kind: :request},
      {name: :restore_address_to_classic, input: RestoreAddressToClassicRequest, output: RestoreAddressToClassicResponse, kind: :request},
      {name: :restore_image_from_recycle_bin, input: RestoreImageFromRecycleBinRequest, output: RestoreImageFromRecycleBinResponse, kind: :request},
      {name: :restore_managed_prefix_list_version, input: RestoreManagedPrefixListVersionRequest, output: RestoreManagedPrefixListVersionResponse, kind: :request},
      {name: :restore_snapshot_from_recycle_bin, input: RestoreSnapshotFromRecycleBinRequest, output: RestoreSnapshotFromRecycleBinResponse, kind: :request},
      {name: :restore_snapshot_tier, input: RestoreSnapshotTierRequest, output: RestoreSnapshotTierResponse, kind: :request},
      {name: :restore_volume_from_recycle_bin, input: RestoreVolumeFromRecycleBinRequest, output: RestoreVolumeFromRecycleBinResponse, kind: :request},
      {name: :revoke_client_vpn_ingress, input: RevokeClientVpnIngressRequest, output: RevokeClientVpnIngressResponse, kind: :request},
      {name: :revoke_security_group_egress, input: RevokeSecurityGroupEgressRequest, output: RevokeSecurityGroupEgressResponse, kind: :request},
      {name: :revoke_security_group_ingress, input: RevokeSecurityGroupIngressRequest, output: RevokeSecurityGroupIngressResponse, kind: :request},
      {name: :run_instances, input: RunInstancesRequest, output: Reservation, kind: :request},
      {name: :run_scheduled_instances, input: RunScheduledInstancesRequest, output: RunScheduledInstancesResponse, kind: :request},
      {name: :search_local_gateway_routes, input: SearchLocalGatewayRoutesRequest, output: SearchLocalGatewayRoutesResponse, kind: :request},
      {name: :search_transit_gateway_multicast_groups, input: SearchTransitGatewayMulticastGroupsRequest, output: SearchTransitGatewayMulticastGroupsResponse, kind: :request},
      {name: :search_transit_gateway_routes, input: SearchTransitGatewayRoutesRequest, output: SearchTransitGatewayRoutesResponse, kind: :request},
      {name: :send_diagnostic_interrupt, input: SendDiagnosticInterruptRequest, output: Nil, kind: :request},
      {name: :start_declarative_policies_report, input: StartDeclarativePoliciesReportRequest, output: StartDeclarativePoliciesReportResponse, kind: :request},
      {name: :start_instances, input: StartInstancesRequest, output: StartInstancesResponse, kind: :request},
      {name: :start_network_insights_access_scope_analysis, input: StartNetworkInsightsAccessScopeAnalysisRequest, output: StartNetworkInsightsAccessScopeAnalysisResponse, kind: :request},
      {name: :start_network_insights_analysis, input: StartNetworkInsightsAnalysisRequest, output: StartNetworkInsightsAnalysisResponse, kind: :request},
      {name: :start_vpc_endpoint_service_private_dns_verification, input: StartVpcEndpointServicePrivateDnsVerificationRequest, output: StartVpcEndpointServicePrivateDnsVerificationResponse, kind: :request},
      {name: :stop_instances, input: StopInstancesRequest, output: StopInstancesResponse, kind: :request},
      {name: :terminate_client_vpn_connections, input: TerminateClientVpnConnectionsRequest, output: TerminateClientVpnConnectionsResponse, kind: :request},
      {name: :terminate_instances, input: TerminateInstancesRequest, output: TerminateInstancesResponse, kind: :request},
      {name: :unassign_ipv6_addresses, input: UnassignIpv6AddressesRequest, output: UnassignIpv6AddressesResponse, kind: :request},
      {name: :unassign_private_ip_addresses, input: UnassignPrivateIpAddressesRequest, output: Nil, kind: :request},
      {name: :unassign_private_nat_gateway_address, input: UnassignPrivateNatGatewayAddressRequest, output: UnassignPrivateNatGatewayAddressResponse, kind: :request},
      {name: :unlock_snapshot, input: UnlockSnapshotRequest, output: UnlockSnapshotResponse, kind: :request},
      {name: :unmonitor_instances, input: UnmonitorInstancesRequest, output: UnmonitorInstancesResponse, kind: :request},
      {name: :update_capacity_manager_monitored_tag_keys, input: UpdateCapacityManagerMonitoredTagKeysRequest, output: UpdateCapacityManagerMonitoredTagKeysResponse, kind: :request},
      {name: :update_capacity_manager_organizations_access, input: UpdateCapacityManagerOrganizationsAccessRequest, output: UpdateCapacityManagerOrganizationsAccessResponse, kind: :request},
      {name: :update_interruptible_capacity_reservation_allocation, input: UpdateInterruptibleCapacityReservationAllocationRequest, output: UpdateInterruptibleCapacityReservationAllocationResponse, kind: :request},
      {name: :update_security_group_rule_descriptions_egress, input: UpdateSecurityGroupRuleDescriptionsEgressRequest, output: UpdateSecurityGroupRuleDescriptionsEgressResponse, kind: :request},
      {name: :update_security_group_rule_descriptions_ingress, input: UpdateSecurityGroupRuleDescriptionsIngressRequest, output: UpdateSecurityGroupRuleDescriptionsIngressResponse, kind: :request},
      {name: :validate_security_group_quotas_for_interface, input: ValidateSecurityGroupQuotasForInterfaceRequest, output: ValidateSecurityGroupQuotasForInterfaceResponse, kind: :request},
      {name: :withdraw_byoip_cidr, input: WithdrawByoipCidrRequest, output: WithdrawByoipCidrResponse, kind: :request},
    }
  end
end
