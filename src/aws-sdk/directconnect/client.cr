require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::DirectConnect
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("OvertureService", "directconnect", config, sdk_id: "Direct Connect")
    end

    # Accepts a proposal request to attach a virtual private gateway or
    # transit gateway to a Direct Connect gateway.
    cbor_operation accept_direct_connect_gateway_association_proposal, "AcceptDirectConnectGatewayAssociationProposal", ::AWS::DirectConnect::AcceptDirectConnectGatewayAssociationProposalRequest, ::AWS::DirectConnect::AcceptDirectConnectGatewayAssociationProposalResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # **Deprecated.**
    #
    # **Note:**
    #
    # Deprecated. Use AllocateHostedConnection instead.
    #
    # Creates a hosted connection on an interconnect.
    #
    # Allocates a VLAN number and a specified amount of bandwidth for use by
    # a hosted connection on the specified interconnect.
    #
    # **Note:**
    #
    # Intended for use by Direct Connect Partners only.
    @[Deprecated("deprecated")]
    cbor_operation allocate_connection_on_interconnect, "AllocateConnectionOnInterconnect", ::AWS::DirectConnect::AllocateConnectionOnInterconnectRequest, ::AWS::DirectConnect::Connection,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Creates a hosted connection on the specified interconnect or a link
    # aggregation group (LAG) of interconnects.
    #
    # Allocates a VLAN number and a specified amount of capacity (bandwidth)
    # for use by a hosted connection on the specified interconnect or LAG of
    # interconnects. Amazon Web Services polices the hosted connection for
    # the specified capacity and the Direct Connect Partner must also police
    # the hosted connection for the specified capacity.
    #
    # **Note:**
    #
    # Intended for use by Direct Connect Partners only.
    cbor_operation allocate_hosted_connection, "AllocateHostedConnection", ::AWS::DirectConnect::AllocateHostedConnectionRequest, ::AWS::DirectConnect::Connection,
      errors: [DirectConnectClientException, DirectConnectServerException, DuplicateTagKeysException, TooManyTagsException]

    # Provisions a private virtual interface to be owned by the specified
    # Amazon Web Services account.
    #
    # Virtual interfaces created using this action must be confirmed by the
    # owner using ConfirmPrivateVirtualInterface. Until then, the virtual
    # interface is in the `Confirming` state and is not available to handle
    # traffic.
    cbor_operation allocate_private_virtual_interface, "AllocatePrivateVirtualInterface", ::AWS::DirectConnect::AllocatePrivateVirtualInterfaceRequest, ::AWS::DirectConnect::VirtualInterface,
      errors: [DirectConnectClientException, DirectConnectServerException, DuplicateTagKeysException, LimitExceededException, TooManyTagsException]

    # Provisions a public virtual interface to be owned by the specified
    # Amazon Web Services account.
    #
    # The owner of a connection calls this function to provision a public
    # virtual interface to be owned by the specified Amazon Web Services
    # account.
    #
    # Virtual interfaces created using this function must be confirmed by
    # the owner using ConfirmPublicVirtualInterface. Until this step has
    # been completed, the virtual interface is in the `confirming` state and
    # is not available to handle traffic.
    #
    # When creating an IPv6 public virtual interface, omit the Amazon
    # address and customer address. IPv6 addresses are automatically
    # assigned from the Amazon pool of IPv6 addresses; you cannot specify
    # custom IPv6 addresses.
    cbor_operation allocate_public_virtual_interface, "AllocatePublicVirtualInterface", ::AWS::DirectConnect::AllocatePublicVirtualInterfaceRequest, ::AWS::DirectConnect::VirtualInterface,
      errors: [DirectConnectClientException, DirectConnectServerException, DuplicateTagKeysException, LimitExceededException, TooManyTagsException]

    # Provisions a transit virtual interface to be owned by the specified
    # Amazon Web Services account. Use this type of interface to connect a
    # transit gateway to your Direct Connect gateway.
    #
    # The owner of a connection provisions a transit virtual interface to be
    # owned by the specified Amazon Web Services account.
    #
    # After you create a transit virtual interface, it must be confirmed by
    # the owner using ConfirmTransitVirtualInterface. Until this step has
    # been completed, the transit virtual interface is in the `requested`
    # state and is not available to handle traffic.
    cbor_operation allocate_transit_virtual_interface, "AllocateTransitVirtualInterface", ::AWS::DirectConnect::AllocateTransitVirtualInterfaceRequest, ::AWS::DirectConnect::AllocateTransitVirtualInterfaceResponse,
      errors: [DirectConnectClientException, DirectConnectServerException, DuplicateTagKeysException, LimitExceededException, TooManyTagsException]

    # Associates one or more connections with the specified resiliency
    # group. This operation is atomic: either all of the specified
    # connections are associated, or the operation fails and no changes are
    # made.
    cbor_operation associate_connections_to_resiliency_group, "AssociateConnectionsToResiliencyGroup", ::AWS::DirectConnect::AssociateConnectionsToResiliencyGroupRequest, ::AWS::DirectConnect::AssociateConnectionsToResiliencyGroupResponse,
      errors: [DirectConnectClientException, DirectConnectServerException, LimitExceededException]

    # Associates an existing connection with a link aggregation group (LAG).
    # The connection is interrupted and re-established as a member of the
    # LAG (connectivity to Amazon Web Services is interrupted). The
    # connection must be hosted on the same Direct Connect endpoint as the
    # LAG, and its bandwidth must match the bandwidth for the LAG. You can
    # re-associate a connection that's currently associated with a different
    # LAG; however, if removing the connection would cause the original LAG
    # to fall below its setting for minimum number of operational
    # connections, the request fails.
    #
    # Any virtual interfaces that are directly associated with the
    # connection are automatically re-associated with the LAG. If the
    # connection was originally associated with a different LAG, the virtual
    # interfaces remain associated with the original LAG.
    #
    # For interconnects, any hosted connections are automatically
    # re-associated with the LAG. If the interconnect was originally
    # associated with a different LAG, the hosted connections remain
    # associated with the original LAG.
    cbor_operation associate_connection_with_lag, "AssociateConnectionWithLag", ::AWS::DirectConnect::AssociateConnectionWithLagRequest, ::AWS::DirectConnect::Connection,
      errors: [DirectConnectClientException, DirectConnectServerException, LimitExceededException]

    # Associates a hosted connection and its virtual interfaces with a link
    # aggregation group (LAG) or interconnect. If the target interconnect or
    # LAG has an existing hosted connection with a conflicting VLAN number
    # or IP address, the operation fails. This action temporarily interrupts
    # the hosted connection's connectivity to Amazon Web Services as it is
    # being migrated.
    #
    # **Note:**
    #
    # Intended for use by Direct Connect Partners only.
    cbor_operation associate_hosted_connection, "AssociateHostedConnection", ::AWS::DirectConnect::AssociateHostedConnectionRequest, ::AWS::DirectConnect::Connection,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Associates a MAC Security (MACsec) Connection Key Name (CKN)/
    # Connectivity Association Key (CAK) pair with a Direct Connect
    # connection.
    #
    # You must supply either the `secretARN,` or the CKN/CAK (`ckn` and
    # `cak`) pair in the request.
    #
    # For information about MAC Security (MACsec) key considerations, see
    # [MACsec pre-shared CKN/CAK key
    # considerations](https://docs.aws.amazon.com/directconnect/latest/UserGuide/direct-connect-mac-sec-getting-started.html#mac-sec-key-consideration)
    # in the *Direct Connect User Guide*.
    cbor_operation associate_mac_sec_key, "AssociateMacSecKey", ::AWS::DirectConnect::AssociateMacSecKeyRequest, ::AWS::DirectConnect::AssociateMacSecKeyResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Associates a virtual interface with a specified link aggregation group
    # (LAG) or connection. Connectivity to Amazon Web Services is
    # temporarily interrupted as the virtual interface is being migrated. If
    # the target connection or LAG has an associated virtual interface with
    # a conflicting VLAN number or a conflicting IP address, the operation
    # fails.
    #
    # Virtual interfaces associated with a hosted connection cannot be
    # associated with a LAG; hosted connections must be migrated along with
    # their virtual interfaces using AssociateHostedConnection.
    #
    # To reassociate a virtual interface to a new connection or LAG, the
    # requester must own either the virtual interface itself or the
    # connection to which the virtual interface is currently associated.
    # Additionally, the requester must own the connection or LAG for the
    # association.
    cbor_operation associate_virtual_interface, "AssociateVirtualInterface", ::AWS::DirectConnect::AssociateVirtualInterfaceRequest, ::AWS::DirectConnect::VirtualInterface,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Confirms the creation of the specified hosted connection on an
    # interconnect.
    #
    # Upon creation, the hosted connection is initially in the `Ordering`
    # state, and remains in this state until the owner confirms creation of
    # the hosted connection.
    cbor_operation confirm_connection, "ConfirmConnection", ::AWS::DirectConnect::ConfirmConnectionRequest, ::AWS::DirectConnect::ConfirmConnectionResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # The confirmation of the terms of agreement when creating the
    # connection/link aggregation group (LAG).
    cbor_operation confirm_customer_agreement, "ConfirmCustomerAgreement", ::AWS::DirectConnect::ConfirmCustomerAgreementRequest, ::AWS::DirectConnect::ConfirmCustomerAgreementResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Accepts ownership of a private virtual interface created by another
    # Amazon Web Services account.
    #
    # After the virtual interface owner makes this call, the virtual
    # interface is created and attached to the specified virtual private
    # gateway or Direct Connect gateway, and is made available to handle
    # traffic.
    cbor_operation confirm_private_virtual_interface, "ConfirmPrivateVirtualInterface", ::AWS::DirectConnect::ConfirmPrivateVirtualInterfaceRequest, ::AWS::DirectConnect::ConfirmPrivateVirtualInterfaceResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Accepts ownership of a public virtual interface created by another
    # Amazon Web Services account.
    #
    # After the virtual interface owner makes this call, the specified
    # virtual interface is created and made available to handle traffic.
    cbor_operation confirm_public_virtual_interface, "ConfirmPublicVirtualInterface", ::AWS::DirectConnect::ConfirmPublicVirtualInterfaceRequest, ::AWS::DirectConnect::ConfirmPublicVirtualInterfaceResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Accepts ownership of a transit virtual interface created by another
    # Amazon Web Services account.
    #
    # After the owner of the transit virtual interface makes this call, the
    # specified transit virtual interface is created and made available to
    # handle traffic.
    cbor_operation confirm_transit_virtual_interface, "ConfirmTransitVirtualInterface", ::AWS::DirectConnect::ConfirmTransitVirtualInterfaceRequest, ::AWS::DirectConnect::ConfirmTransitVirtualInterfaceResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Creates a BGP peer on the specified virtual interface.
    #
    # You must create a BGP peer for the corresponding address family
    # (IPv4/IPv6) in order to access Amazon Web Services resources that also
    # use that address family.
    #
    # If logical redundancy is not supported by the connection,
    # interconnect, or LAG, the BGP peer cannot be in the same address
    # family as an existing BGP peer on the virtual interface.
    #
    # When creating a IPv6 BGP peer, omit the Amazon address and customer
    # address. IPv6 addresses are automatically assigned from the Amazon
    # pool of IPv6 addresses; you cannot specify custom IPv6 addresses.
    #
    # **Important:**
    #
    # If you let Amazon Web Services auto-assign IPv4 addresses, a /30 CIDR
    # will be allocated from 169.254.0.0/16. Amazon Web Services does not
    # recommend this option if you intend to use the customer router peer IP
    # address as the source and destination for traffic. Instead you should
    # use RFC 1918 or other addressing, and specify the address yourself.
    # For more information about RFC 1918 see [Address Allocation for
    # Private Internets](https://datatracker.ietf.org/doc/html/rfc1918).
    #
    # For a public virtual interface, the Autonomous System Number (ASN)
    # must be private or already on the allow list for the virtual
    # interface.
    cbor_operation create_bgp_peer, "CreateBGPPeer", ::AWS::DirectConnect::CreateBGPPeerRequest, ::AWS::DirectConnect::CreateBGPPeerResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Creates a connection between a customer network and a specific Direct
    # Connect location.
    #
    # A connection links your internal network to an Direct Connect location
    # over a standard Ethernet fiber-optic cable. One end of the cable is
    # connected to your router, the other to an Direct Connect router.
    #
    # To find the locations for your Region, use DescribeLocations.
    #
    # You can automatically add the new connection to a link aggregation
    # group (LAG) by specifying a LAG ID in the request. This ensures that
    # the new connection is allocated on the same Direct Connect endpoint
    # that hosts the specified LAG. If there are no available ports on the
    # endpoint, the request fails and no connection is created.
    cbor_operation create_connection, "CreateConnection", ::AWS::DirectConnect::CreateConnectionRequest, ::AWS::DirectConnect::Connection,
      errors: [DirectConnectClientException, DirectConnectServerException, DuplicateTagKeysException, TooManyTagsException]

    # Creates a Direct Connect gateway, which is an intermediate object that
    # enables you to connect a set of virtual interfaces and virtual private
    # gateways. A Direct Connect gateway is global and visible in any Amazon
    # Web Services Region after it is created. The virtual interfaces and
    # virtual private gateways that are connected through a Direct Connect
    # gateway can be in different Amazon Web Services Regions. This enables
    # you to connect to a VPC in any Region, regardless of the Region in
    # which the virtual interfaces are located, and pass traffic between
    # them.
    cbor_operation create_direct_connect_gateway, "CreateDirectConnectGateway", ::AWS::DirectConnect::CreateDirectConnectGatewayRequest, ::AWS::DirectConnect::CreateDirectConnectGatewayResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Creates an association between a Direct Connect gateway and a virtual
    # private gateway. The virtual private gateway must be attached to a VPC
    # and must not be associated with another Direct Connect gateway.
    cbor_operation create_direct_connect_gateway_association, "CreateDirectConnectGatewayAssociation", ::AWS::DirectConnect::CreateDirectConnectGatewayAssociationRequest, ::AWS::DirectConnect::CreateDirectConnectGatewayAssociationResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Creates a proposal to associate the specified virtual private gateway
    # or transit gateway with the specified Direct Connect gateway.
    #
    # You can associate a Direct Connect gateway and virtual private gateway
    # or transit gateway that is owned by any Amazon Web Services account.
    cbor_operation create_direct_connect_gateway_association_proposal, "CreateDirectConnectGatewayAssociationProposal", ::AWS::DirectConnect::CreateDirectConnectGatewayAssociationProposalRequest, ::AWS::DirectConnect::CreateDirectConnectGatewayAssociationProposalResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Creates an interconnect between an Direct Connect Partner's network
    # and a specific Direct Connect location.
    #
    # An interconnect is a connection that is capable of hosting other
    # connections. The Direct Connect Partner can use an interconnect to
    # provide Direct Connect hosted connections to customers through their
    # own network services. Like a standard connection, an interconnect
    # links the partner's network to an Direct Connect location over a
    # standard Ethernet fiber-optic cable. One end is connected to the
    # partner's router, the other to an Direct Connect router.
    #
    # You can automatically add the new interconnect to a link aggregation
    # group (LAG) by specifying a LAG ID in the request. This ensures that
    # the new interconnect is allocated on the same Direct Connect endpoint
    # that hosts the specified LAG. If there are no available ports on the
    # endpoint, the request fails and no interconnect is created.
    #
    # For each end customer, the Direct Connect Partner provisions a
    # connection on their interconnect by calling AllocateHostedConnection.
    # The end customer can then connect to Amazon Web Services resources by
    # creating a virtual interface on their connection, using the VLAN
    # assigned to them by the Direct Connect Partner.
    #
    # **Note:**
    #
    # Intended for use by Direct Connect Partners only.
    cbor_operation create_interconnect, "CreateInterconnect", ::AWS::DirectConnect::CreateInterconnectRequest, ::AWS::DirectConnect::Interconnect,
      errors: [DirectConnectClientException, DirectConnectServerException, DuplicateTagKeysException, TooManyTagsException]

    # Creates a link aggregation group (LAG) with the specified number of
    # bundled physical dedicated connections between the customer network
    # and a specific Direct Connect location. A LAG is a logical interface
    # that uses the Link Aggregation Control Protocol (LACP) to aggregate
    # multiple interfaces, enabling you to treat them as a single interface.
    #
    # All connections in a LAG must use the same bandwidth (either 1Gbps,
    # 10Gbps, 100Gbps, or 400Gbps) and must terminate at the same Direct
    # Connect endpoint.
    #
    # You can have up to 10 dedicated connections per location. Regardless
    # of this limit, if you request more connections for the LAG than Direct
    # Connect can allocate on a single endpoint, no LAG is created..
    #
    # You can specify an existing physical dedicated connection or
    # interconnect to include in the LAG (which counts towards the total
    # number of connections). Doing so interrupts the current physical
    # dedicated connection, and re-establishes them as a member of the LAG.
    # The LAG will be created on the same Direct Connect endpoint to which
    # the dedicated connection terminates. Any virtual interfaces associated
    # with the dedicated connection are automatically disassociated and
    # re-associated with the LAG. The connection ID does not change.
    #
    # If the Amazon Web Services account used to create a LAG is a
    # registered Direct Connect Partner, the LAG is automatically enabled to
    # host sub-connections. For a LAG owned by a partner, any associated
    # virtual interfaces cannot be directly configured.
    cbor_operation create_lag, "CreateLag", ::AWS::DirectConnect::CreateLagRequest, ::AWS::DirectConnect::Lag,
      errors: [DirectConnectClientException, DirectConnectServerException, DuplicateTagKeysException, TooManyTagsException]

    # Creates a private virtual interface. A virtual interface is the VLAN
    # that transports Direct Connect traffic. A private virtual interface
    # can be connected to either a Direct Connect gateway or a Virtual
    # Private Gateway (VGW). Connecting the private virtual interface to a
    # Direct Connect gateway enables the possibility for connecting to
    # multiple VPCs, including VPCs in different Amazon Web Services
    # Regions. Connecting the private virtual interface to a VGW only
    # provides access to a single VPC within the same Region.
    #
    # Setting the MTU of a virtual interface to 8500 (jumbo frames) can
    # cause an update to the underlying physical connection if it wasn't
    # updated to support jumbo frames. Updating the connection disrupts
    # network connectivity for all virtual interfaces associated with the
    # connection for up to 30 seconds. To check whether your connection
    # supports jumbo frames, call DescribeConnections. To check whether your
    # virtual interface supports jumbo frames, call
    # DescribeVirtualInterfaces.
    cbor_operation create_private_virtual_interface, "CreatePrivateVirtualInterface", ::AWS::DirectConnect::CreatePrivateVirtualInterfaceRequest, ::AWS::DirectConnect::VirtualInterface,
      errors: [DirectConnectClientException, DirectConnectServerException, DuplicateTagKeysException, LimitExceededException, TooManyTagsException]

    # Creates a public virtual interface. A virtual interface is the VLAN
    # that transports Direct Connect traffic. A public virtual interface
    # supports sending traffic to public services of Amazon Web Services
    # such as Amazon S3.
    #
    # When creating an IPv6 public virtual interface (`addressFamily` is
    # `ipv6`), leave the `customer` and `amazon` address fields blank to use
    # auto-assigned IPv6 space. Custom IPv6 addresses are not supported.
    cbor_operation create_public_virtual_interface, "CreatePublicVirtualInterface", ::AWS::DirectConnect::CreatePublicVirtualInterfaceRequest, ::AWS::DirectConnect::VirtualInterface,
      errors: [DirectConnectClientException, DirectConnectServerException, DuplicateTagKeysException, LimitExceededException, TooManyTagsException]

    # Creates a resiliency group. A resiliency group lets you group Direct
    # Connect connections together and manage them as a single unit to meet
    # a target resiliency model.
    cbor_operation create_resiliency_group, "CreateResiliencyGroup", ::AWS::DirectConnect::CreateResiliencyGroupRequest, ::AWS::DirectConnect::CreateResiliencyGroupResponse,
      errors: [DirectConnectClientException, DirectConnectServerException, DuplicateTagKeysException, LimitExceededException, TooManyTagsException]

    # Creates a transit virtual interface. A transit virtual interface
    # should be used to access one or more transit gateways associated with
    # Direct Connect gateways. A transit virtual interface enables the
    # connection of multiple VPCs attached to a transit gateway to a Direct
    # Connect gateway.
    #
    # **Important:**
    #
    # If you associate your transit gateway with one or more Direct Connect
    # gateways, the Autonomous System Number (ASN) used by the transit
    # gateway and the Direct Connect gateway must be different. For example,
    # if you use the default ASN 64512 for both your the transit gateway and
    # Direct Connect gateway, the association request fails.
    #
    # A jumbo MTU value must be either 1500 or 8500. No other values will be
    # accepted. Setting the MTU of a virtual interface to 8500 (jumbo
    # frames) can cause an update to the underlying physical connection if
    # it wasn't updated to support jumbo frames. Updating the connection
    # disrupts network connectivity for all virtual interfaces associated
    # with the connection for up to 30 seconds. To check whether your
    # connection supports jumbo frames, call DescribeConnections. To check
    # whether your virtual interface supports jumbo frames, call
    # DescribeVirtualInterfaces.
    cbor_operation create_transit_virtual_interface, "CreateTransitVirtualInterface", ::AWS::DirectConnect::CreateTransitVirtualInterfaceRequest, ::AWS::DirectConnect::CreateTransitVirtualInterfaceResponse,
      errors: [DirectConnectClientException, DirectConnectServerException, DuplicateTagKeysException, LimitExceededException, TooManyTagsException]

    # Deletes the specified BGP peer on the specified virtual interface with
    # the specified customer address and ASN.
    #
    # You cannot delete the last BGP peer from a virtual interface.
    cbor_operation delete_bgp_peer, "DeleteBGPPeer", ::AWS::DirectConnect::DeleteBGPPeerRequest, ::AWS::DirectConnect::DeleteBGPPeerResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Deletes the specified connection.
    #
    # Deleting a connection only stops the Direct Connect port hour and data
    # transfer charges. If you are partnering with any third parties to
    # connect with the Direct Connect location, you must cancel your service
    # with them separately.
    cbor_operation delete_connection, "DeleteConnection", ::AWS::DirectConnect::DeleteConnectionRequest, ::AWS::DirectConnect::Connection,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Deletes the specified Direct Connect gateway. You must first delete
    # all virtual interfaces that are attached to the Direct Connect gateway
    # and disassociate all virtual private gateways associated with the
    # Direct Connect gateway.
    cbor_operation delete_direct_connect_gateway, "DeleteDirectConnectGateway", ::AWS::DirectConnect::DeleteDirectConnectGatewayRequest, ::AWS::DirectConnect::DeleteDirectConnectGatewayResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Deletes the association between the specified Direct Connect gateway
    # and virtual private gateway.
    #
    # We recommend that you specify the `associationID` to delete the
    # association. Alternatively, if you own virtual gateway and a Direct
    # Connect gateway association, you can specify the `virtualGatewayId`
    # and `directConnectGatewayId` to delete an association.
    cbor_operation delete_direct_connect_gateway_association, "DeleteDirectConnectGatewayAssociation", ::AWS::DirectConnect::DeleteDirectConnectGatewayAssociationRequest, ::AWS::DirectConnect::DeleteDirectConnectGatewayAssociationResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Deletes the association proposal request between the specified Direct
    # Connect gateway and virtual private gateway or transit gateway.
    cbor_operation delete_direct_connect_gateway_association_proposal, "DeleteDirectConnectGatewayAssociationProposal", ::AWS::DirectConnect::DeleteDirectConnectGatewayAssociationProposalRequest, ::AWS::DirectConnect::DeleteDirectConnectGatewayAssociationProposalResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Deletes the specified interconnect.
    #
    # **Note:**
    #
    # Intended for use by Direct Connect Partners only.
    cbor_operation delete_interconnect, "DeleteInterconnect", ::AWS::DirectConnect::DeleteInterconnectRequest, ::AWS::DirectConnect::DeleteInterconnectResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Deletes the specified link aggregation group (LAG). You cannot delete
    # a LAG if it has active virtual interfaces or hosted connections.
    cbor_operation delete_lag, "DeleteLag", ::AWS::DirectConnect::DeleteLagRequest, ::AWS::DirectConnect::Lag,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Deletes the specified resiliency group. Deletion is asynchronous: the
    # resiliency group transitions through the `deleting` state before it
    # reaches the `deleted` state. The response returns the resiliency group
    # so you can observe its current state without a subsequent
    # GetResiliencyGroup call.
    cbor_operation delete_resiliency_group, "DeleteResiliencyGroup", ::AWS::DirectConnect::DeleteResiliencyGroupRequest, ::AWS::DirectConnect::DeleteResiliencyGroupResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Deletes a virtual interface.
    cbor_operation delete_virtual_interface, "DeleteVirtualInterface", ::AWS::DirectConnect::DeleteVirtualInterfaceRequest, ::AWS::DirectConnect::DeleteVirtualInterfaceResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # **Deprecated.**
    #
    # **Note:**
    #
    # Deprecated. Use DescribeLoa instead.
    #
    # Gets the LOA-CFA for a connection.
    #
    # The Letter of Authorization - Connecting Facility Assignment (LOA-CFA)
    # is a document that your APN partner or service provider uses when
    # establishing your cross connect to Amazon Web Services at the
    # colocation facility. For more information, see [Requesting Cross
    # Connects at Direct Connect
    # Locations](https://docs.aws.amazon.com/directconnect/latest/UserGuide/Colocation.html)
    # in the *Direct Connect User Guide*.
    @[Deprecated("deprecated")]
    cbor_operation describe_connection_loa, "DescribeConnectionLoa", ::AWS::DirectConnect::DescribeConnectionLoaRequest, ::AWS::DirectConnect::DescribeConnectionLoaResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Displays the specified connection or all connections in this Region.
    cbor_operation describe_connections, "DescribeConnections", ::AWS::DirectConnect::DescribeConnectionsRequest, ::AWS::DirectConnect::Connections,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # **Deprecated.**
    #
    # **Note:**
    #
    # Deprecated. Use DescribeHostedConnections instead.
    #
    # Lists the connections that have been provisioned on the specified
    # interconnect.
    #
    # **Note:**
    #
    # Intended for use by Direct Connect Partners only.
    @[Deprecated("deprecated")]
    cbor_operation describe_connections_on_interconnect, "DescribeConnectionsOnInterconnect", ::AWS::DirectConnect::DescribeConnectionsOnInterconnectRequest, ::AWS::DirectConnect::Connections,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Get and view a list of customer agreements, along with their signed
    # status and whether the customer is an NNIPartner, NNIPartnerV2, or a
    # nonPartner.
    cbor_operation describe_customer_metadata, "DescribeCustomerMetadata", nil, ::AWS::DirectConnect::DescribeCustomerMetadataResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Describes one or more association proposals for connection between a
    # virtual private gateway or transit gateway and a Direct Connect
    # gateway.
    cbor_operation describe_direct_connect_gateway_association_proposals, "DescribeDirectConnectGatewayAssociationProposals", ::AWS::DirectConnect::DescribeDirectConnectGatewayAssociationProposalsRequest, ::AWS::DirectConnect::DescribeDirectConnectGatewayAssociationProposalsResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Lists the associations between your Direct Connect gateways and
    # virtual private gateways and transit gateways. You must specify one of
    # the following:
    #
    # - A Direct Connect gateway The response contains all virtual private
    #   gateways and transit gateways associated with the Direct Connect
    #   gateway.
    # - A virtual private gateway The response contains the Direct Connect
    #   gateway.
    # - A transit gateway The response contains the Direct Connect gateway.
    # - A Direct Connect gateway and a virtual private gateway The response
    #   contains the association between the Direct Connect gateway and
    #   virtual private gateway.
    # - A Direct Connect gateway and a transit gateway The response contains
    #   the association between the Direct Connect gateway and transit
    #   gateway.
    # - A Direct Connect gateway and a virtual private gateway The response
    #   contains the association between the Direct Connect gateway and
    #   virtual private gateway.
    # - A Direct Connect gateway association to a Cloud WAN core network The
    #   response contains the Cloud WAN core network ID that the Direct
    #   Connect gateway is associated to.
    cbor_operation describe_direct_connect_gateway_associations, "DescribeDirectConnectGatewayAssociations", ::AWS::DirectConnect::DescribeDirectConnectGatewayAssociationsRequest, ::AWS::DirectConnect::DescribeDirectConnectGatewayAssociationsResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Lists the attachments between your Direct Connect gateways and virtual
    # interfaces. You must specify a Direct Connect gateway, a virtual
    # interface, or both. If you specify a Direct Connect gateway, the
    # response contains all virtual interfaces attached to the Direct
    # Connect gateway. If you specify a virtual interface, the response
    # contains all Direct Connect gateways attached to the virtual
    # interface. If you specify both, the response contains the attachment
    # between the Direct Connect gateway and the virtual interface.
    cbor_operation describe_direct_connect_gateway_attachments, "DescribeDirectConnectGatewayAttachments", ::AWS::DirectConnect::DescribeDirectConnectGatewayAttachmentsRequest, ::AWS::DirectConnect::DescribeDirectConnectGatewayAttachmentsResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Lists all your Direct Connect gateways or only the specified Direct
    # Connect gateway. Deleted Direct Connect gateways are not returned.
    cbor_operation describe_direct_connect_gateways, "DescribeDirectConnectGateways", ::AWS::DirectConnect::DescribeDirectConnectGatewaysRequest, ::AWS::DirectConnect::DescribeDirectConnectGatewaysResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Lists the hosted connections that have been provisioned on the
    # specified interconnect or link aggregation group (LAG).
    #
    # **Note:**
    #
    # Intended for use by Direct Connect Partners only.
    cbor_operation describe_hosted_connections, "DescribeHostedConnections", ::AWS::DirectConnect::DescribeHostedConnectionsRequest, ::AWS::DirectConnect::Connections,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # **Deprecated.**
    #
    # **Note:**
    #
    # Deprecated. Use DescribeLoa instead.
    #
    # Gets the LOA-CFA for the specified interconnect.
    #
    # The Letter of Authorization - Connecting Facility Assignment (LOA-CFA)
    # is a document that is used when establishing your cross connect to
    # Amazon Web Services at the colocation facility. For more information,
    # see [Requesting Cross Connects at Direct Connect
    # Locations](https://docs.aws.amazon.com/directconnect/latest/UserGuide/Colocation.html)
    # in the *Direct Connect User Guide*.
    @[Deprecated("deprecated")]
    cbor_operation describe_interconnect_loa, "DescribeInterconnectLoa", ::AWS::DirectConnect::DescribeInterconnectLoaRequest, ::AWS::DirectConnect::DescribeInterconnectLoaResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Lists the interconnects owned by the Amazon Web Services account or
    # only the specified interconnect.
    cbor_operation describe_interconnects, "DescribeInterconnects", ::AWS::DirectConnect::DescribeInterconnectsRequest, ::AWS::DirectConnect::Interconnects,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Describes all your link aggregation groups (LAG) or the specified LAG.
    cbor_operation describe_lags, "DescribeLags", ::AWS::DirectConnect::DescribeLagsRequest, ::AWS::DirectConnect::Lags,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Gets the LOA-CFA for a connection, interconnect, or link aggregation
    # group (LAG).
    #
    # The Letter of Authorization - Connecting Facility Assignment (LOA-CFA)
    # is a document that is used when establishing your cross connect to
    # Amazon Web Services at the colocation facility. For more information,
    # see [Requesting Cross Connects at Direct Connect
    # Locations](https://docs.aws.amazon.com/directconnect/latest/UserGuide/Colocation.html)
    # in the *Direct Connect User Guide*.
    cbor_operation describe_loa, "DescribeLoa", ::AWS::DirectConnect::DescribeLoaRequest, ::AWS::DirectConnect::Loa,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Lists the Direct Connect locations in the current Amazon Web Services
    # Region. These are the locations that can be selected when calling
    # CreateConnection or CreateInterconnect.
    cbor_operation describe_locations, "DescribeLocations", nil, ::AWS::DirectConnect::Locations,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Details about the router.
    cbor_operation describe_router_configuration, "DescribeRouterConfiguration", ::AWS::DirectConnect::DescribeRouterConfigurationRequest, ::AWS::DirectConnect::DescribeRouterConfigurationResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Describes the tags associated with the specified Direct Connect
    # resources.
    cbor_operation describe_tags, "DescribeTags", ::AWS::DirectConnect::DescribeTagsRequest, ::AWS::DirectConnect::DescribeTagsResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # **Note:**
    #
    # Deprecated. Use `DescribeVpnGateways` instead. See
    # [DescribeVPNGateways](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeVpnGateways.html)
    # in the *Amazon Elastic Compute Cloud API Reference*.
    #
    # Lists the virtual private gateways owned by the Amazon Web Services
    # account.
    #
    # You can create one or more Direct Connect private virtual interfaces
    # linked to a virtual private gateway.
    cbor_operation describe_virtual_gateways, "DescribeVirtualGateways", nil, ::AWS::DirectConnect::VirtualGateways,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Displays all virtual interfaces for an Amazon Web Services account.
    # Virtual interfaces deleted fewer than 15 minutes before you make the
    # request are also returned. If you specify a connection ID, only the
    # virtual interfaces associated with the connection are returned. If you
    # specify a virtual interface ID, then only a single virtual interface
    # is returned.
    #
    # A virtual interface (VLAN) transmits the traffic between the Direct
    # Connect location and the customer network.
    #
    # - If you're using an `asn`, the response includes the ASN value in
    #   both the `asn` and `asnLong` fields.
    # - If you're using `asnLong`, the response returns a value of `0`
    #   (zero) for the `asn` attribute because it exceeds the highest ASN
    #   value of 2,147,483,647 that it can support
    cbor_operation describe_virtual_interfaces, "DescribeVirtualInterfaces", ::AWS::DirectConnect::DescribeVirtualInterfacesRequest, ::AWS::DirectConnect::VirtualInterfaces,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Disassociates a connection from a link aggregation group (LAG). The
    # connection is interrupted and re-established as a standalone
    # connection (the connection is not deleted; to delete the connection,
    # use the DeleteConnection request). If the LAG has associated virtual
    # interfaces or hosted connections, they remain associated with the LAG.
    # A disassociated connection owned by an Direct Connect Partner is
    # automatically converted to an interconnect.
    #
    # If disassociating the connection would cause the LAG to fall below its
    # setting for minimum number of operational connections, the request
    # fails, except when it's the last member of the LAG. If all connections
    # are disassociated, the LAG continues to exist as an empty LAG with no
    # physical connections.
    cbor_operation disassociate_connection_from_lag, "DisassociateConnectionFromLag", ::AWS::DirectConnect::DisassociateConnectionFromLagRequest, ::AWS::DirectConnect::Connection,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Disassociates one or more connections from the specified resiliency
    # group. This operation is atomic: either all of the specified
    # connections are disassociated, or the operation fails and no changes
    # are made.
    cbor_operation disassociate_connections_from_resiliency_group, "DisassociateConnectionsFromResiliencyGroup", ::AWS::DirectConnect::DisassociateConnectionsFromResiliencyGroupRequest, ::AWS::DirectConnect::DisassociateConnectionsFromResiliencyGroupResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Removes the association between a MAC Security (MACsec) security key
    # and a Direct Connect connection.
    cbor_operation disassociate_mac_sec_key, "DisassociateMacSecKey", ::AWS::DirectConnect::DisassociateMacSecKeyRequest, ::AWS::DirectConnect::DisassociateMacSecKeyResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Gets information about the specified resiliency group.
    cbor_operation get_resiliency_group, "GetResiliencyGroup", ::AWS::DirectConnect::GetResiliencyGroupRequest, ::AWS::DirectConnect::GetResiliencyGroupResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Lists the connection associations for the specified resiliency group.
    cbor_operation list_resiliency_group_associations, "ListResiliencyGroupAssociations", ::AWS::DirectConnect::ListResiliencyGroupAssociationsRequest, ::AWS::DirectConnect::ListResiliencyGroupAssociationsResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Lists the resiliency groups owned by your Amazon Web Services account
    # in the current Amazon Web Services Region.
    cbor_operation list_resiliency_groups, "ListResiliencyGroups", ::AWS::DirectConnect::ListResiliencyGroupsRequest, ::AWS::DirectConnect::ListResiliencyGroupsResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Lists the routes for the specified virtual interface.
    #
    # Use the `routeDirection` filter to control which routes are returned:
    #
    # - `accepted`: routes received from the customer network over the
    #   virtual interface.
    # - `advertised`: routes advertised to the customer network over the
    #   virtual interface.
    cbor_operation list_virtual_interface_routes, "ListVirtualInterfaceRoutes", ::AWS::DirectConnect::ListVirtualInterfaceRoutesRequest, ::AWS::DirectConnect::ListVirtualInterfaceRoutesResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Lists the virtual interface failover test history.
    cbor_operation list_virtual_interface_test_history, "ListVirtualInterfaceTestHistory", ::AWS::DirectConnect::ListVirtualInterfaceTestHistoryRequest, ::AWS::DirectConnect::ListVirtualInterfaceTestHistoryResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Starts the virtual interface failover test that verifies your
    # configuration meets your resiliency requirements by placing the BGP
    # peering session in the DOWN state. You can then send traffic to verify
    # that there are no outages.
    #
    # You can run the test on public, private, transit, and hosted virtual
    # interfaces.
    #
    # You can use
    # [ListVirtualInterfaceTestHistory](https://docs.aws.amazon.com/directconnect/latest/APIReference/API_ListVirtualInterfaceTestHistory.html)
    # to view the virtual interface test history.
    #
    # If you need to stop the test before the test interval completes, use
    # [StopBgpFailoverTest](https://docs.aws.amazon.com/directconnect/latest/APIReference/API_StopBgpFailoverTest.html).
    cbor_operation start_bgp_failover_test, "StartBgpFailoverTest", ::AWS::DirectConnect::StartBgpFailoverTestRequest, ::AWS::DirectConnect::StartBgpFailoverTestResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Stops the virtual interface failover test.
    cbor_operation stop_bgp_failover_test, "StopBgpFailoverTest", ::AWS::DirectConnect::StopBgpFailoverTestRequest, ::AWS::DirectConnect::StopBgpFailoverTestResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Adds the specified tags to the specified Direct Connect resource. Each
    # resource can have a maximum of 50 tags.
    #
    # Each tag consists of a key and an optional value. If a tag with the
    # same key is already associated with the resource, this action updates
    # its value.
    cbor_operation tag_resource, "TagResource", ::AWS::DirectConnect::TagResourceRequest, ::AWS::DirectConnect::TagResourceResponse,
      errors: [DirectConnectClientException, DirectConnectServerException, DuplicateTagKeysException, TooManyTagsException]

    # Removes one or more tags from the specified Direct Connect resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::DirectConnect::UntagResourceRequest, ::AWS::DirectConnect::UntagResourceResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Updates the Direct Connect connection configuration.
    #
    # You can update the following parameters for a connection:
    #
    # - The connection name
    # - The connection's MAC Security (MACsec) encryption mode.
    cbor_operation update_connection, "UpdateConnection", ::AWS::DirectConnect::UpdateConnectionRequest, ::AWS::DirectConnect::Connection,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Updates the billing mode for the specified Direct Connect connections.
    # You can update the billing mode for up to 200 connections in a single
    # request.
    cbor_operation update_connections_billing_mode, "UpdateConnectionsBillingMode", ::AWS::DirectConnect::UpdateConnectionsBillingModeRequest, ::AWS::DirectConnect::UpdateConnectionsBillingModeResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Updates the name of a current Direct Connect gateway.
    cbor_operation update_direct_connect_gateway, "UpdateDirectConnectGateway", ::AWS::DirectConnect::UpdateDirectConnectGatewayRequest, ::AWS::DirectConnect::UpdateDirectConnectGatewayResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Updates the specified attributes of the Direct Connect gateway
    # association.
    #
    # Add or remove prefixes from the association.
    cbor_operation update_direct_connect_gateway_association, "UpdateDirectConnectGatewayAssociation", ::AWS::DirectConnect::UpdateDirectConnectGatewayAssociationRequest, ::AWS::DirectConnect::UpdateDirectConnectGatewayAssociationResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Updates the attributes of the specified link aggregation group (LAG).
    #
    # You can update the following LAG attributes:
    #
    # - The name of the LAG.
    # - The value for the minimum number of connections that must be
    #   operational for the LAG itself to be operational.
    # - The LAG's MACsec encryption mode. Amazon Web Services assigns this
    #   value to each connection which is part of the LAG.
    # - The tags
    #
    # **Note:**
    #
    # If you adjust the threshold value for the minimum number of
    # operational connections, ensure that the new value does not cause the
    # LAG to fall below the threshold and become non-operational.
    cbor_operation update_lag, "UpdateLag", ::AWS::DirectConnect::UpdateLagRequest, ::AWS::DirectConnect::Lag,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Updates the name of the specified resiliency group.
    cbor_operation update_resiliency_group, "UpdateResiliencyGroup", ::AWS::DirectConnect::UpdateResiliencyGroupRequest, ::AWS::DirectConnect::UpdateResiliencyGroupResponse,
      errors: [DirectConnectClientException, DirectConnectServerException]

    # Updates the specified attributes of the specified virtual private
    # interface.
    #
    # Setting the MTU of a virtual interface to 8500 (jumbo frames) can
    # cause an update to the underlying physical connection if it wasn't
    # updated to support jumbo frames. Updating the connection disrupts
    # network connectivity for all virtual interfaces associated with the
    # connection for up to 30 seconds. To check whether your connection
    # supports jumbo frames, call DescribeConnections. To check whether your
    # virtual interface supports jumbo frames, call
    # DescribeVirtualInterfaces.
    cbor_operation update_virtual_interface_attributes, "UpdateVirtualInterfaceAttributes", ::AWS::DirectConnect::UpdateVirtualInterfaceAttributesRequest, ::AWS::DirectConnect::VirtualInterface,
      errors: [DirectConnectClientException, DirectConnectServerException]

    OPERATIONS = {
      {name: :accept_direct_connect_gateway_association_proposal, input: AcceptDirectConnectGatewayAssociationProposalRequest, output: AcceptDirectConnectGatewayAssociationProposalResponse, kind: :request},
      {name: :allocate_connection_on_interconnect, input: AllocateConnectionOnInterconnectRequest, output: Connection, kind: :request},
      {name: :allocate_hosted_connection, input: AllocateHostedConnectionRequest, output: Connection, kind: :request},
      {name: :allocate_private_virtual_interface, input: AllocatePrivateVirtualInterfaceRequest, output: VirtualInterface, kind: :request},
      {name: :allocate_public_virtual_interface, input: AllocatePublicVirtualInterfaceRequest, output: VirtualInterface, kind: :request},
      {name: :allocate_transit_virtual_interface, input: AllocateTransitVirtualInterfaceRequest, output: AllocateTransitVirtualInterfaceResponse, kind: :request},
      {name: :associate_connections_to_resiliency_group, input: AssociateConnectionsToResiliencyGroupRequest, output: AssociateConnectionsToResiliencyGroupResponse, kind: :request},
      {name: :associate_connection_with_lag, input: AssociateConnectionWithLagRequest, output: Connection, kind: :request},
      {name: :associate_hosted_connection, input: AssociateHostedConnectionRequest, output: Connection, kind: :request},
      {name: :associate_mac_sec_key, input: AssociateMacSecKeyRequest, output: AssociateMacSecKeyResponse, kind: :request},
      {name: :associate_virtual_interface, input: AssociateVirtualInterfaceRequest, output: VirtualInterface, kind: :request},
      {name: :confirm_connection, input: ConfirmConnectionRequest, output: ConfirmConnectionResponse, kind: :request},
      {name: :confirm_customer_agreement, input: ConfirmCustomerAgreementRequest, output: ConfirmCustomerAgreementResponse, kind: :request},
      {name: :confirm_private_virtual_interface, input: ConfirmPrivateVirtualInterfaceRequest, output: ConfirmPrivateVirtualInterfaceResponse, kind: :request},
      {name: :confirm_public_virtual_interface, input: ConfirmPublicVirtualInterfaceRequest, output: ConfirmPublicVirtualInterfaceResponse, kind: :request},
      {name: :confirm_transit_virtual_interface, input: ConfirmTransitVirtualInterfaceRequest, output: ConfirmTransitVirtualInterfaceResponse, kind: :request},
      {name: :create_bgp_peer, input: CreateBGPPeerRequest, output: CreateBGPPeerResponse, kind: :request},
      {name: :create_connection, input: CreateConnectionRequest, output: Connection, kind: :request},
      {name: :create_direct_connect_gateway, input: CreateDirectConnectGatewayRequest, output: CreateDirectConnectGatewayResponse, kind: :request},
      {name: :create_direct_connect_gateway_association, input: CreateDirectConnectGatewayAssociationRequest, output: CreateDirectConnectGatewayAssociationResponse, kind: :request},
      {name: :create_direct_connect_gateway_association_proposal, input: CreateDirectConnectGatewayAssociationProposalRequest, output: CreateDirectConnectGatewayAssociationProposalResponse, kind: :request},
      {name: :create_interconnect, input: CreateInterconnectRequest, output: Interconnect, kind: :request},
      {name: :create_lag, input: CreateLagRequest, output: Lag, kind: :request},
      {name: :create_private_virtual_interface, input: CreatePrivateVirtualInterfaceRequest, output: VirtualInterface, kind: :request},
      {name: :create_public_virtual_interface, input: CreatePublicVirtualInterfaceRequest, output: VirtualInterface, kind: :request},
      {name: :create_resiliency_group, input: CreateResiliencyGroupRequest, output: CreateResiliencyGroupResponse, kind: :request},
      {name: :create_transit_virtual_interface, input: CreateTransitVirtualInterfaceRequest, output: CreateTransitVirtualInterfaceResponse, kind: :request},
      {name: :delete_bgp_peer, input: DeleteBGPPeerRequest, output: DeleteBGPPeerResponse, kind: :request},
      {name: :delete_connection, input: DeleteConnectionRequest, output: Connection, kind: :request},
      {name: :delete_direct_connect_gateway, input: DeleteDirectConnectGatewayRequest, output: DeleteDirectConnectGatewayResponse, kind: :request},
      {name: :delete_direct_connect_gateway_association, input: DeleteDirectConnectGatewayAssociationRequest, output: DeleteDirectConnectGatewayAssociationResponse, kind: :request},
      {name: :delete_direct_connect_gateway_association_proposal, input: DeleteDirectConnectGatewayAssociationProposalRequest, output: DeleteDirectConnectGatewayAssociationProposalResponse, kind: :request},
      {name: :delete_interconnect, input: DeleteInterconnectRequest, output: DeleteInterconnectResponse, kind: :request},
      {name: :delete_lag, input: DeleteLagRequest, output: Lag, kind: :request},
      {name: :delete_resiliency_group, input: DeleteResiliencyGroupRequest, output: DeleteResiliencyGroupResponse, kind: :request},
      {name: :delete_virtual_interface, input: DeleteVirtualInterfaceRequest, output: DeleteVirtualInterfaceResponse, kind: :request},
      {name: :describe_connection_loa, input: DescribeConnectionLoaRequest, output: DescribeConnectionLoaResponse, kind: :request},
      {name: :describe_connections, input: DescribeConnectionsRequest, output: Connections, kind: :request},
      {name: :describe_connections_on_interconnect, input: DescribeConnectionsOnInterconnectRequest, output: Connections, kind: :request},
      {name: :describe_customer_metadata, input: ::Nil, output: DescribeCustomerMetadataResponse, kind: :unit_input},
      {name: :describe_direct_connect_gateway_association_proposals, input: DescribeDirectConnectGatewayAssociationProposalsRequest, output: DescribeDirectConnectGatewayAssociationProposalsResponse, kind: :request},
      {name: :describe_direct_connect_gateway_associations, input: DescribeDirectConnectGatewayAssociationsRequest, output: DescribeDirectConnectGatewayAssociationsResponse, kind: :request},
      {name: :describe_direct_connect_gateway_attachments, input: DescribeDirectConnectGatewayAttachmentsRequest, output: DescribeDirectConnectGatewayAttachmentsResponse, kind: :request},
      {name: :describe_direct_connect_gateways, input: DescribeDirectConnectGatewaysRequest, output: DescribeDirectConnectGatewaysResponse, kind: :request},
      {name: :describe_hosted_connections, input: DescribeHostedConnectionsRequest, output: Connections, kind: :request},
      {name: :describe_interconnect_loa, input: DescribeInterconnectLoaRequest, output: DescribeInterconnectLoaResponse, kind: :request},
      {name: :describe_interconnects, input: DescribeInterconnectsRequest, output: Interconnects, kind: :request},
      {name: :describe_lags, input: DescribeLagsRequest, output: Lags, kind: :request},
      {name: :describe_loa, input: DescribeLoaRequest, output: Loa, kind: :request},
      {name: :describe_locations, input: ::Nil, output: Locations, kind: :unit_input},
      {name: :describe_router_configuration, input: DescribeRouterConfigurationRequest, output: DescribeRouterConfigurationResponse, kind: :request},
      {name: :describe_tags, input: DescribeTagsRequest, output: DescribeTagsResponse, kind: :request},
      {name: :describe_virtual_gateways, input: ::Nil, output: VirtualGateways, kind: :unit_input},
      {name: :describe_virtual_interfaces, input: DescribeVirtualInterfacesRequest, output: VirtualInterfaces, kind: :request},
      {name: :disassociate_connection_from_lag, input: DisassociateConnectionFromLagRequest, output: Connection, kind: :request},
      {name: :disassociate_connections_from_resiliency_group, input: DisassociateConnectionsFromResiliencyGroupRequest, output: DisassociateConnectionsFromResiliencyGroupResponse, kind: :request},
      {name: :disassociate_mac_sec_key, input: DisassociateMacSecKeyRequest, output: DisassociateMacSecKeyResponse, kind: :request},
      {name: :get_resiliency_group, input: GetResiliencyGroupRequest, output: GetResiliencyGroupResponse, kind: :request},
      {name: :list_resiliency_group_associations, input: ListResiliencyGroupAssociationsRequest, output: ListResiliencyGroupAssociationsResponse, kind: :request},
      {name: :list_resiliency_groups, input: ListResiliencyGroupsRequest, output: ListResiliencyGroupsResponse, kind: :request},
      {name: :list_virtual_interface_routes, input: ListVirtualInterfaceRoutesRequest, output: ListVirtualInterfaceRoutesResponse, kind: :request},
      {name: :list_virtual_interface_test_history, input: ListVirtualInterfaceTestHistoryRequest, output: ListVirtualInterfaceTestHistoryResponse, kind: :request},
      {name: :start_bgp_failover_test, input: StartBgpFailoverTestRequest, output: StartBgpFailoverTestResponse, kind: :request},
      {name: :stop_bgp_failover_test, input: StopBgpFailoverTestRequest, output: StopBgpFailoverTestResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_connection, input: UpdateConnectionRequest, output: Connection, kind: :request},
      {name: :update_connections_billing_mode, input: UpdateConnectionsBillingModeRequest, output: UpdateConnectionsBillingModeResponse, kind: :request},
      {name: :update_direct_connect_gateway, input: UpdateDirectConnectGatewayRequest, output: UpdateDirectConnectGatewayResponse, kind: :request},
      {name: :update_direct_connect_gateway_association, input: UpdateDirectConnectGatewayAssociationRequest, output: UpdateDirectConnectGatewayAssociationResponse, kind: :request},
      {name: :update_lag, input: UpdateLagRequest, output: Lag, kind: :request},
      {name: :update_resiliency_group, input: UpdateResiliencyGroupRequest, output: UpdateResiliencyGroupResponse, kind: :request},
      {name: :update_virtual_interface_attributes, input: UpdateVirtualInterfaceAttributesRequest, output: VirtualInterface, kind: :request},
    }
  end
end
