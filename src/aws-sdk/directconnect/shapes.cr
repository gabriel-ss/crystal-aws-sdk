require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DirectConnect
  class AcceptDirectConnectGatewayAssociationProposalRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId", required: true

    # **Required.**
    # The ID of the request proposal.
    member proposal_id : ::String, "proposalId", required: true

    # **Required.**
    # The ID of the Amazon Web Services account that owns the virtual
    # private gateway or transit gateway.
    member associated_gateway_owner_account : ::String, "associatedGatewayOwnerAccount", required: true

    # Overrides the Amazon VPC prefixes advertised to the Direct Connect
    # gateway.
    #
    # For information about how to set the prefixes, see [Allowed
    # Prefixes](https://docs.aws.amazon.com/directconnect/latest/UserGuide/multi-account-associate-vgw.html#allowed-prefixes)
    # in the *Direct Connect User Guide*.
    member override_allowed_prefixes_to_direct_connect_gateway : ::Array(AWS::DirectConnect::RouteFilterPrefix), "overrideAllowedPrefixesToDirectConnectGateway"

    define_shape_methods
  end

  class AcceptDirectConnectGatewayAssociationProposalResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about an association between a Direct Connect gateway and
    # a virtual gateway or transit gateway.
    member direct_connect_gateway_association : AWS::DirectConnect::DirectConnectGatewayAssociation, "directConnectGatewayAssociation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::AddressFamily, AddressFamily,
    {IPv4, "ipv4", ""},
    {IPv6, "ipv6", ""},
  )

  class AllocateConnectionOnInterconnectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The bandwidth of the connection. The possible values are 50Mbps,
    # 100Mbps, 200Mbps, 300Mbps, 400Mbps, 500Mbps, 1Gbps, 2Gbps, 5Gbps, and
    # 10Gbps. Note that only those Direct Connect Partners who have met
    # specific requirements are allowed to create a 1Gbps, 2Gbps, 5Gbps or
    # 10Gbps hosted connection.
    member bandwidth : ::String, "bandwidth", required: true

    # **Required.**
    # The name of the provisioned connection.
    member connection_name : ::String, "connectionName", required: true

    # **Required.**
    # The ID of the Amazon Web Services account of the customer for whom the
    # connection will be provisioned.
    member owner_account : ::String, "ownerAccount", required: true

    # **Required.**
    # The ID of the interconnect on which the connection will be
    # provisioned.
    member interconnect_id : ::String, "interconnectId", required: true

    # **Required.**
    # The dedicated VLAN provisioned to the connection.
    member vlan : ::Int32, "vlan", required: true

    define_shape_methods
  end

  class AllocateHostedConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the interconnect or LAG.
    member connection_id : ::String, "connectionId", required: true

    # **Required.**
    # The ID of the Amazon Web Services account ID of the customer for the
    # connection.
    member owner_account : ::String, "ownerAccount", required: true

    # **Required.**
    # The bandwidth of the connection. The possible values are 50Mbps,
    # 100Mbps, 200Mbps, 300Mbps, 400Mbps, 500Mbps, 1Gbps, 2Gbps, 5Gbps,
    # 10Gbps, and 25Gbps. Note that only those Direct Connect Partners who
    # have met specific requirements are allowed to create a 1Gbps, 2Gbps,
    # 5Gbps, 10Gbps, or 25Gbps hosted connection.
    member bandwidth : ::String, "bandwidth", required: true

    # **Required.**
    # The name of the hosted connection.
    member connection_name : ::String, "connectionName", required: true

    # **Required.**
    # The dedicated VLAN provisioned to the hosted connection.
    member vlan : ::Int32, "vlan", required: true

    # The tags associated with the connection.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    define_shape_methods
  end

  class AllocatePrivateVirtualInterfaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection on which the private virtual interface is
    # provisioned.
    member connection_id : ::String, "connectionId", required: true

    # **Required.**
    # The ID of the Amazon Web Services account that owns the virtual
    # private interface.
    member owner_account : ::String, "ownerAccount", required: true

    # **Required.**
    # Information about the private virtual interface.
    member new_private_virtual_interface_allocation : AWS::DirectConnect::NewPrivateVirtualInterfaceAllocation, "newPrivateVirtualInterfaceAllocation", required: true

    define_shape_methods
  end

  class AllocatePublicVirtualInterfaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection on which the public virtual interface is
    # provisioned.
    member connection_id : ::String, "connectionId", required: true

    # **Required.**
    # The ID of the Amazon Web Services account that owns the public virtual
    # interface.
    member owner_account : ::String, "ownerAccount", required: true

    # **Required.**
    # Information about the public virtual interface.
    member new_public_virtual_interface_allocation : AWS::DirectConnect::NewPublicVirtualInterfaceAllocation, "newPublicVirtualInterfaceAllocation", required: true

    define_shape_methods
  end

  class AllocateTransitVirtualInterfaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection on which the transit virtual interface is
    # provisioned.
    member connection_id : ::String, "connectionId", required: true

    # **Required.**
    # The ID of the Amazon Web Services account that owns the transit
    # virtual interface.
    member owner_account : ::String, "ownerAccount", required: true

    # **Required.**
    # Information about the transit virtual interface.
    member new_transit_virtual_interface_allocation : AWS::DirectConnect::NewTransitVirtualInterfaceAllocation, "newTransitVirtualInterfaceAllocation", required: true

    define_shape_methods
  end

  class AllocateTransitVirtualInterfaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the transit virtual interface.
    member virtual_interface : AWS::DirectConnect::VirtualInterface, "virtualInterface"

    define_shape_methods
  end

  # A segment of an autonomous system (AS) path.
  class AsPathSegment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of the AS path segment.
    #
    # The valid values are `seq` (an ordered `AS_SEQUENCE`) and `set` (an
    # unordered `AS_SET`).
    member path_type : (AWS::DirectConnect::AsPathType | ::String), "pathType", converter: AWS::DirectConnect::Converters::AsPathType

    # The autonomous system (AS) numbers in the segment.
    member path : ::Array(::Int64), "path"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::AsPathType, AsPathType,
    {Seq, "seq", ""},
    {Set, "set", ""},
  )

  class AssociateConnectionWithLagRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection.
    member connection_id : ::String, "connectionId", required: true

    # **Required.**
    # The ID of the LAG with which to associate the connection.
    member lag_id : ::String, "lagId", required: true

    define_shape_methods
  end

  class AssociateConnectionsToResiliencyGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IDs or ARNs of the connections to associate with the resiliency
    # group.
    member connection_identifiers : ::Array(::String), "connectionIdentifiers", required: true

    # **Required.**
    # The ID of the resiliency group.
    member resiliency_group_id : ::String, "resiliencyGroupId", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class AssociateConnectionsToResiliencyGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The connection associations for the resiliency group.
    member resiliency_group_associations : ::Array(AWS::DirectConnect::ResiliencyGroupAssociation), "resiliencyGroupAssociations"

    define_shape_methods
  end

  class AssociateHostedConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the hosted connection.
    member connection_id : ::String, "connectionId", required: true

    # **Required.**
    # The ID of the interconnect or the LAG.
    member parent_connection_id : ::String, "parentConnectionId", required: true

    define_shape_methods
  end

  class AssociateMacSecKeyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the dedicated connection (dxcon-xxxx), interconnect
    # (dxcon-xxxx), or LAG (dxlag-xxxx).
    #
    # You can use DescribeConnections, DescribeInterconnects, or
    # DescribeLags to retrieve connection ID.
    member connection_id : ::String, "connectionId", required: true

    # The Amazon Resource Name (ARN) of the MAC Security (MACsec) secret key
    # to associate with the connection.
    #
    # You can use DescribeConnections or DescribeLags to retrieve the MAC
    # Security (MACsec) secret key.
    #
    # If you use this request parameter, you do not use the `ckn` and `cak`
    # request parameters.
    member secret_arn : ::String, "secretARN"

    # The MAC Security (MACsec) CKN to associate with the connection.
    #
    # You can create the CKN/CAK pair using an industry standard tool.
    #
    # The valid values are 64 hexadecimal characters (0-9, A-E).
    #
    # If you use this request parameter, you must use the `cak` request
    # parameter and not use the `secretARN` request parameter.
    member ckn : ::String, "ckn"

    # The MAC Security (MACsec) CAK to associate with the connection.
    #
    # You can create the CKN/CAK pair using an industry standard tool.
    #
    # The valid values are 64 hexadecimal characters (0-9, A-E).
    #
    # If you use this request parameter, you must use the `ckn` request
    # parameter and not use the `secretARN` request parameter.
    member cak : ::String, "cak"

    define_shape_methods
  end

  class AssociateMacSecKeyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the dedicated connection (dxcon-xxxx), interconnect
    # (dxcon-xxxx), or LAG (dxlag-xxxx).
    member connection_id : ::String, "connectionId"

    # The MAC Security (MACsec) security keys associated with the
    # connection.
    member mac_sec_keys : ::Array(AWS::DirectConnect::MacSecKey), "macSecKeys"

    define_shape_methods
  end

  class AssociateVirtualInterfaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId", required: true

    # **Required.**
    # The ID of the LAG or connection.
    member connection_id : ::String, "connectionId", required: true

    define_shape_methods
  end

  # The Amazon Web Services Cloud WAN core network that the Direct Connect
  # gateway is associated to. This is only returned when a Direct Connect
  # gateway is associated to a Cloud WAN core network.
  class AssociatedCoreNetwork
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Cloud WAN core network that the Direct Connect gateway
    # is associated to.
    member id : ::String, "id"

    # The account owner of the Cloud WAN core network.
    member owner_account : ::String, "ownerAccount"

    # the ID of the Direct Connect gateway attachment.
    member attachment_id : ::String, "attachmentId"

    define_shape_methods
  end

  # Information about the associated gateway.
  class AssociatedGateway
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the associated gateway.
    member id : ::String, "id"

    # The type of associated gateway.
    member type_ : (AWS::DirectConnect::GatewayType | ::String), "type", converter: AWS::DirectConnect::Converters::GatewayType

    # The ID of the Amazon Web Services account that owns the associated
    # virtual private gateway or transit gateway.
    member owner_account : ::String, "ownerAccount"

    # The Region where the associated gateway is located.
    member region : ::String, "region"

    define_shape_methods
  end

  # Information about a billing mode available at an Direct Connect
  # location.
  class AvailableBillingMode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The billing mode.
    member billing_mode : (AWS::DirectConnect::BillingMode | ::String), "billingMode", converter: AWS::DirectConnect::Converters::BillingMode

    # The port speeds available for the billing mode.
    member available_port_speeds : ::Array(::String), "availablePortSpeeds"

    # The Amazon Web Services Regions included with the billing mode.
    member included_regions : ::Array(::String), "includedRegions"

    define_shape_methods
  end

  # Information about a BGP peer.
  class BGPPeer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the BGP peer.
    member bgp_peer_id : ::String, "bgpPeerId"

    # The autonomous system number (ASN). The valid range is from 1 to
    # 2147483646 for Border Gateway Protocol (BGP) configuration. If you
    # provide a number greater than the maximum, an error is returned. Use
    # `asnLong` instead.
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    # - If you enter a 4-byte ASN for the `asn` parameter, the API returns
    #   an error.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    member asn : ::Int32, "asn", default: 0

    # The long ASN for the BGP peer. The valid range is from 1 to 4294967294
    # for BGP configuration.
    #
    # Note the following limitations when using `asnLong`:
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - `asnLong` accepts any valid ASN value, regardless if it's 2-byte or
    #   4-byte.
    # - When using a 4-byte `asnLong`, the API response returns `0` for the
    #   legacy `asn` attribute since 4-byte ASN values exceed the maximum
    #   supported value of 2,147,483,647.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    member asn_long : ::Int64, "asnLong"

    # The authentication key for BGP configuration. This string has a
    # minimum length of 6 characters and and a maximun lenth of 80
    # characters.
    member auth_key : ::String, "authKey"

    # The address family for the BGP peer.
    member address_family : (AWS::DirectConnect::AddressFamily | ::String), "addressFamily", converter: AWS::DirectConnect::Converters::AddressFamily

    # The IP address assigned to the Amazon interface.
    member amazon_address : ::String, "amazonAddress"

    # The IP address assigned to the customer interface.
    member customer_address : ::String, "customerAddress"

    # The state of the BGP peer. The following are the possible values:
    #
    # - `verifying`: The BGP peering addresses or ASN require validation
    #   before the BGP peer can be created. This state applies only to
    #   public virtual interfaces.
    # - `pending`: The BGP peer is created, and remains in this state until
    #   it is ready to be established.
    # - `available`: The BGP peer is ready to be established.
    # - `deleting`: The BGP peer is being deleted.
    # - `deleted`: The BGP peer is deleted and cannot be established.
    member bgp_peer_state : (AWS::DirectConnect::BGPPeerState | ::String), "bgpPeerState", converter: AWS::DirectConnect::Converters::BGPPeerState

    # The status of the BGP peer. The following are the possible values:
    #
    # - `up`: The BGP peer is established. This state does not indicate the
    #   state of the routing function. Ensure that you are receiving routes
    #   over the BGP session.
    # - `down`: The BGP peer is down.
    # - `unknown`: The BGP peer status is not available.
    member bgp_status : (AWS::DirectConnect::BGPStatus | ::String), "bgpStatus", converter: AWS::DirectConnect::Converters::BGPStatus

    # The Direct Connect endpoint that terminates the BGP peer.
    member aws_device_v2 : ::String, "awsDeviceV2"

    # The Direct Connect endpoint that terminates the logical connection.
    # This device might be different than the device that terminates the
    # physical connection.
    member aws_logical_device_id : ::String, "awsLogicalDeviceId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::BGPPeerState, BGPPeerState,
    {Verifying, "verifying", ""},
    {Pending, "pending", ""},
    {Available, "available", ""},
    {Deleting, "deleting", ""},
    {Deleted, "deleted", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::BGPStatus, BGPStatus,
    {Up, "up", ""},
    {Down, "down", ""},
    {Unknown, "unknown", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::BillingMode, BillingMode,
    {PayAsYouGo, "PayAsYouGo", ""},
    {FlatRateTier1, "FlatRateTier1", ""},
    {FlatRateTier2, "FlatRateTier2", ""},
    {FlatRateTier3, "FlatRateTier3", ""},
    {FlatRateTier4, "FlatRateTier4", ""},
    {FlatRateTier5, "FlatRateTier5", ""},
    {PortPairFlatRateTier1, "PortPairFlatRateTier1", ""},
    {PortPairFlatRateTier2, "PortPairFlatRateTier2", ""},
    {PortPairFlatRateTier3, "PortPairFlatRateTier3", ""},
    {PortPairFlatRateTier4, "PortPairFlatRateTier4", ""},
    {PortPairFlatRateTier5, "PortPairFlatRateTier5", ""},
  )

  class ConfirmConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the hosted connection.
    member connection_id : ::String, "connectionId", required: true

    define_shape_methods
  end

  class ConfirmConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The state of the connection. The following are the possible values:
    #
    # - `ordering`: The initial state of a hosted connection provisioned on
    #   an interconnect. The connection stays in the ordering state until
    #   the owner of the hosted connection confirms or declines the
    #   connection order.
    # - `requested`: The initial state of a standard connection. The
    #   connection stays in the requested state until the Letter of
    #   Authorization (LOA) is sent to the customer.
    # - `pending`: The connection has been approved and is being
    #   initialized.
    # - `available`: The network link is up and the connection is ready for
    #   use.
    # - `down`: The network link is down.
    # - `deleting`: The connection is being deleted.
    # - `deleted`: The connection has been deleted.
    # - `rejected`: A hosted connection in the `ordering` state enters the
    #   `rejected` state if it is deleted by the customer.
    # - `unknown`: The state of the connection is not available.
    member connection_state : (AWS::DirectConnect::ConnectionState | ::String), "connectionState", converter: AWS::DirectConnect::Converters::ConnectionState

    define_shape_methods
  end

  class ConfirmCustomerAgreementRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the customer agreement.
    member agreement_name : ::String, "agreementName"

    define_shape_methods
  end

  class ConfirmCustomerAgreementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of the customer agreement when the connection was created.
    # This will be either `signed` or `unsigned`.
    member status : ::String, "status"

    define_shape_methods
  end

  class ConfirmPrivateVirtualInterfaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId", required: true

    # The ID of the virtual private gateway.
    member virtual_gateway_id : ::String, "virtualGatewayId"

    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId"

    define_shape_methods
  end

  class ConfirmPrivateVirtualInterfaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The state of the virtual interface. The following are the possible
    # values:
    #
    # - `confirming`: The creation of the virtual interface is pending
    #   confirmation from the virtual interface owner. If the owner of the
    #   virtual interface is different from the owner of the connection on
    #   which it is provisioned, then the virtual interface will remain in
    #   this state until it is confirmed by the virtual interface owner.
    # - `verifying`: This state only applies to public virtual interfaces.
    #   Each public virtual interface needs validation before the virtual
    #   interface can be created.
    # - `pending`: A virtual interface is in this state from the time that
    #   it is created until the virtual interface is ready to forward
    #   traffic.
    # - `available`: A virtual interface that is able to forward traffic.
    # - `down`: A virtual interface that is BGP down.
    # - `testing`: A virtual interface is in this state immediately after
    #   calling StartBgpFailoverTest and remains in this state during the
    #   duration of the test.
    # - `deleting`: A virtual interface is in this state immediately after
    #   calling DeleteVirtualInterface until it can no longer forward
    #   traffic.
    # - `deleted`: A virtual interface that cannot forward traffic.
    # - `rejected`: The virtual interface owner has declined creation of the
    #   virtual interface. If a virtual interface in the `Confirming` state
    #   is deleted by the virtual interface owner, the virtual interface
    #   enters the `Rejected` state.
    # - `unknown`: The state of the virtual interface is not available.
    member virtual_interface_state : (AWS::DirectConnect::VirtualInterfaceState | ::String), "virtualInterfaceState", converter: AWS::DirectConnect::Converters::VirtualInterfaceState

    define_shape_methods
  end

  class ConfirmPublicVirtualInterfaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId", required: true

    define_shape_methods
  end

  class ConfirmPublicVirtualInterfaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The state of the virtual interface. The following are the possible
    # values:
    #
    # - `confirming`: The creation of the virtual interface is pending
    #   confirmation from the virtual interface owner. If the owner of the
    #   virtual interface is different from the owner of the connection on
    #   which it is provisioned, then the virtual interface will remain in
    #   this state until it is confirmed by the virtual interface owner.
    # - `verifying`: This state only applies to public virtual interfaces.
    #   Each public virtual interface needs validation before the virtual
    #   interface can be created.
    # - `pending`: A virtual interface is in this state from the time that
    #   it is created until the virtual interface is ready to forward
    #   traffic.
    # - `available`: A virtual interface that is able to forward traffic.
    # - `down`: A virtual interface that is BGP down.
    # - `testing`: A virtual interface is in this state immediately after
    #   calling StartBgpFailoverTest and remains in this state during the
    #   duration of the test.
    # - `deleting`: A virtual interface is in this state immediately after
    #   calling DeleteVirtualInterface until it can no longer forward
    #   traffic.
    # - `deleted`: A virtual interface that cannot forward traffic.
    # - `rejected`: The virtual interface owner has declined creation of the
    #   virtual interface. If a virtual interface in the `Confirming` state
    #   is deleted by the virtual interface owner, the virtual interface
    #   enters the `Rejected` state.
    # - `unknown`: The state of the virtual interface is not available.
    member virtual_interface_state : (AWS::DirectConnect::VirtualInterfaceState | ::String), "virtualInterfaceState", converter: AWS::DirectConnect::Converters::VirtualInterfaceState

    define_shape_methods
  end

  class ConfirmTransitVirtualInterfaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId", required: true

    # **Required.**
    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId", required: true

    define_shape_methods
  end

  class ConfirmTransitVirtualInterfaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The state of the virtual interface. The following are the possible
    # values:
    #
    # - `confirming`: The creation of the virtual interface is pending
    #   confirmation from the virtual interface owner. If the owner of the
    #   virtual interface is different from the owner of the connection on
    #   which it is provisioned, then the virtual interface will remain in
    #   this state until it is confirmed by the virtual interface owner.
    # - `verifying`: This state only applies to public virtual interfaces.
    #   Each public virtual interface needs validation before the virtual
    #   interface can be created.
    # - `pending`: A virtual interface is in this state from the time that
    #   it is created until the virtual interface is ready to forward
    #   traffic.
    # - `available`: A virtual interface that is able to forward traffic.
    # - `down`: A virtual interface that is BGP down.
    # - `testing`: A virtual interface is in this state immediately after
    #   calling StartBgpFailoverTest and remains in this state during the
    #   duration of the test.
    # - `deleting`: A virtual interface is in this state immediately after
    #   calling DeleteVirtualInterface until it can no longer forward
    #   traffic.
    # - `deleted`: A virtual interface that cannot forward traffic.
    # - `rejected`: The virtual interface owner has declined creation of the
    #   virtual interface. If a virtual interface in the `Confirming` state
    #   is deleted by the virtual interface owner, the virtual interface
    #   enters the `Rejected` state.
    # - `unknown`: The state of the virtual interface is not available.
    member virtual_interface_state : (AWS::DirectConnect::VirtualInterfaceState | ::String), "virtualInterfaceState", converter: AWS::DirectConnect::Converters::VirtualInterfaceState

    define_shape_methods
  end

  # Information about an Direct Connect connection.
  class Connection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Amazon Web Services account that owns the connection.
    member owner_account : ::String, "ownerAccount"

    # The ID of the connection.
    member connection_id : ::String, "connectionId"

    # The name of the connection.
    member connection_name : ::String, "connectionName"

    # The state of the connection. The following are the possible values:
    #
    # - `ordering`: The initial state of a hosted connection provisioned on
    #   an interconnect. The connection stays in the ordering state until
    #   the owner of the hosted connection confirms or declines the
    #   connection order.
    # - `requested`: The initial state of a standard connection. The
    #   connection stays in the requested state until the Letter of
    #   Authorization (LOA) is sent to the customer.
    # - `pending`: The connection has been approved and is being
    #   initialized.
    # - `available`: The network link is up and the connection is ready for
    #   use.
    # - `down`: The network link is down.
    # - `deleting`: The connection is being deleted.
    # - `deleted`: The connection has been deleted.
    # - `rejected`: A hosted connection in the `ordering` state enters the
    #   `rejected` state if it is deleted by the customer.
    # - `unknown`: The state of the connection is not available.
    member connection_state : (AWS::DirectConnect::ConnectionState | ::String), "connectionState", converter: AWS::DirectConnect::Converters::ConnectionState

    # The Amazon Web Services Region where the connection is located.
    member region : ::String, "region"

    # The location of the connection.
    member location : ::String, "location"

    # The bandwidth of the connection.
    member bandwidth : ::String, "bandwidth"

    # The ID of the VLAN.
    member vlan : ::Int32, "vlan", default: 0

    # The name of the Direct Connect service provider associated with the
    # connection.
    member partner_name : ::String, "partnerName"

    # The time of the most recent call to DescribeLoa for this connection.
    member loa_issue_time : ::Time, "loaIssueTime", converter: AWS::JSON::EpochSecondsConverter

    # The ID of the LAG.
    member lag_id : ::String, "lagId"

    # The Direct Connect endpoint on which the physical connection
    # terminates.
    member aws_device : ::String, "awsDevice"

    # Indicates whether jumbo frames are supported.
    member jumbo_frame_capable : ::Bool, "jumboFrameCapable"

    # The Direct Connect endpoint that terminates the physical connection.
    member aws_device_v2 : ::String, "awsDeviceV2"

    # The Direct Connect endpoint that terminates the logical connection.
    # This device might be different than the device that terminates the
    # physical connection.
    member aws_logical_device_id : ::String, "awsLogicalDeviceId"

    # Indicates whether the connection supports a secondary BGP peer in the
    # same address family (IPv4/IPv6).
    member has_logical_redundancy : (AWS::DirectConnect::HasLogicalRedundancy | ::String), "hasLogicalRedundancy", converter: AWS::DirectConnect::Converters::HasLogicalRedundancy

    # The tags associated with the connection.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    # The name of the service provider associated with the connection.
    member provider_name : ::String, "providerName"

    # Indicates whether the connection supports MAC Security (MACsec).
    member mac_sec_capable : ::Bool, "macSecCapable"

    # The MAC Security (MACsec) port link status of the connection.
    #
    # The valid values are `Encryption Up`, which means that there is an
    # active Connection Key Name, or `Encryption Down`.
    member port_encryption_status : ::String, "portEncryptionStatus"

    # The MAC Security (MACsec) connection encryption mode.
    #
    # The valid values are `no_encrypt`, `should_encrypt`, and
    # `must_encrypt`.
    member encryption_mode : ::String, "encryptionMode"

    # The MAC Security (MACsec) security keys associated with the
    # connection.
    member mac_sec_keys : ::Array(AWS::DirectConnect::MacSecKey), "macSecKeys"

    # The rate limiter status for the connection, including how many rate
    # limiters are in use and the maximum allowed.
    member rate_limiter_status : AWS::DirectConnect::RateLimiterStatus, "rateLimiterStatus"

    # Indicates whether the interconnect hosting this connection supports
    # MAC Security (MACsec).
    member partner_interconnect_mac_sec_capable : ::Bool, "partnerInterconnectMacSecCapable"

    # The total number of inbound IPv4 route prefixes you can allocate
    # across the virtual interfaces on the connection. Not applicable to
    # hosted connections or interconnects.
    member prefix_pool_size_ipv4 : ::Int32, "prefixPoolSizeIpv4"

    # The total number of inbound IPv6 route prefixes you can allocate
    # across the virtual interfaces on the connection. Not applicable to
    # hosted connections or interconnects.
    member prefix_pool_size_ipv6 : ::Int32, "prefixPoolSizeIpv6"

    # The number of inbound IPv4 route prefixes in the connection prefix
    # pool not yet allocated to a virtual interface. Not applicable to
    # hosted connections or interconnects.
    member prefix_pool_unallocated_count_ipv4 : ::Int32, "prefixPoolUnallocatedCountIpv4"

    # The number of inbound IPv6 route prefixes in the connection prefix
    # pool not yet allocated to a virtual interface. Not applicable to
    # hosted connections or interconnects.
    member prefix_pool_unallocated_count_ipv6 : ::Int32, "prefixPoolUnallocatedCountIpv6"

    # The billing mode of the connection.
    member billing_mode : (AWS::DirectConnect::BillingMode | ::String), "billingMode", converter: AWS::DirectConnect::Converters::BillingMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::ConnectionState, ConnectionState,
    {Ordering, "ordering", ""},
    {Requested, "requested", ""},
    {Pending, "pending", ""},
    {Available, "available", ""},
    {Down, "down", ""},
    {Deleting, "deleting", ""},
    {Deleted, "deleted", ""},
    {Rejected, "rejected", ""},
    {Unknown, "unknown", ""},
  )

  class Connections
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The connections.
    member connections : ::Array(AWS::DirectConnect::Connection), "connections"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class CreateBGPPeerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId"

    # Information about the BGP peer.
    member new_bgp_peer : AWS::DirectConnect::NewBGPPeer, "newBGPPeer"

    define_shape_methods
  end

  class CreateBGPPeerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The virtual interface.
    member virtual_interface : AWS::DirectConnect::VirtualInterface, "virtualInterface"

    define_shape_methods
  end

  class CreateConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The location of the connection.
    member location : ::String, "location", required: true

    # **Required.**
    # The bandwidth of the connection.
    member bandwidth : ::String, "bandwidth", required: true

    # **Required.**
    # The name of the connection.
    member connection_name : ::String, "connectionName", required: true

    # The ID of the LAG.
    member lag_id : ::String, "lagId"

    # The tags to associate with the lag.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    # The name of the service provider associated with the requested
    # connection.
    member provider_name : ::String, "providerName"

    # Indicates whether you want the connection to support MAC Security
    # (MACsec).
    #
    # MAC Security (MACsec) is unavailable on hosted connections. For
    # information about MAC Security (MACsec) prerequisites, see [MAC
    # Security in Direct
    # Connect](https://docs.aws.amazon.com/directconnect/latest/UserGuide/MACSec.html)
    # in the *Direct Connect User Guide*.
    member request_mac_sec : ::Bool, "requestMACSec"

    # The billing mode for the connection.
    member billing_mode : (AWS::DirectConnect::RequestBillingMode | ::String), "billingMode", converter: AWS::DirectConnect::Converters::RequestBillingMode

    define_shape_methods
  end

  class CreateDirectConnectGatewayAssociationProposalRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId", required: true

    # **Required.**
    # The ID of the Amazon Web Services account that owns the Direct Connect
    # gateway.
    member direct_connect_gateway_owner_account : ::String, "directConnectGatewayOwnerAccount", required: true

    # **Required.**
    # The ID of the virtual private gateway or transit gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # The Amazon VPC prefixes to advertise to the Direct Connect gateway.
    member add_allowed_prefixes_to_direct_connect_gateway : ::Array(AWS::DirectConnect::RouteFilterPrefix), "addAllowedPrefixesToDirectConnectGateway"

    # The Amazon VPC prefixes to no longer advertise to the Direct Connect
    # gateway.
    member remove_allowed_prefixes_to_direct_connect_gateway : ::Array(AWS::DirectConnect::RouteFilterPrefix), "removeAllowedPrefixesToDirectConnectGateway"

    define_shape_methods
  end

  class CreateDirectConnectGatewayAssociationProposalResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the Direct Connect gateway proposal.
    member direct_connect_gateway_association_proposal : AWS::DirectConnect::DirectConnectGatewayAssociationProposal, "directConnectGatewayAssociationProposal"

    define_shape_methods
  end

  class CreateDirectConnectGatewayAssociationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId", required: true

    # The ID of the virtual private gateway or transit gateway.
    member gateway_id : ::String, "gatewayId"

    # The Amazon VPC prefixes to advertise to the Direct Connect gateway
    #
    # This parameter is required when you create an association to a transit
    # gateway.
    #
    # For information about how to set the prefixes, see [Allowed
    # Prefixes](https://docs.aws.amazon.com/directconnect/latest/UserGuide/multi-account-associate-vgw.html#allowed-prefixes)
    # in the *Direct Connect User Guide*.
    member add_allowed_prefixes_to_direct_connect_gateway : ::Array(AWS::DirectConnect::RouteFilterPrefix), "addAllowedPrefixesToDirectConnectGateway"

    # The ID of the virtual private gateway.
    member virtual_gateway_id : ::String, "virtualGatewayId"

    define_shape_methods
  end

  class CreateDirectConnectGatewayAssociationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The association to be created.
    member direct_connect_gateway_association : AWS::DirectConnect::DirectConnectGatewayAssociation, "directConnectGatewayAssociation"

    define_shape_methods
  end

  class CreateDirectConnectGatewayRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Direct Connect gateway.
    member direct_connect_gateway_name : ::String, "directConnectGatewayName", required: true

    # The key-value pair tags associated with the request.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    # The autonomous system number (ASN) for Border Gateway Protocol (BGP)
    # to be configured on the Amazon side of the connection. The ASN must be
    # in the private range of 64,512 to 65,534 or 4,200,000,000 to
    # 4,294,967,294. The default is 64512.
    member amazon_side_asn : ::Int64, "amazonSideAsn"

    define_shape_methods
  end

  class CreateDirectConnectGatewayResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Direct Connect gateway.
    member direct_connect_gateway : AWS::DirectConnect::DirectConnectGateway, "directConnectGateway"

    define_shape_methods
  end

  class CreateInterconnectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the interconnect.
    member interconnect_name : ::String, "interconnectName", required: true

    # **Required.**
    # The port bandwidth, in Gbps. The possible values are 1, 10, and 100.
    member bandwidth : ::String, "bandwidth", required: true

    # **Required.**
    # The location of the interconnect.
    member location : ::String, "location", required: true

    # The ID of the LAG.
    member lag_id : ::String, "lagId"

    # The tags to associate with the interconnect.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    # The name of the service provider associated with the interconnect.
    member provider_name : ::String, "providerName"

    # Indicates whether you want the interconnect to support MAC Security
    # (MACsec).
    member request_mac_sec : ::Bool, "requestMACSec"

    define_shape_methods
  end

  class CreateLagRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The number of physical dedicated connections initially provisioned and
    # bundled by the LAG. You can have a maximum of four connections when
    # the port speed is 1Gbps or 10Gbps, or two when the port speed is
    # 100Gbps or 400Gbps.
    member number_of_connections : ::Int32, "numberOfConnections", required: true

    # **Required.**
    # The location for the LAG.
    member location : ::String, "location", required: true

    # **Required.**
    # The bandwidth of the individual physical dedicated connections bundled
    # by the LAG. The possible values are 1Gbps,10Gbps, 100Gbps, and
    # 400Gbps.
    member connections_bandwidth : ::String, "connectionsBandwidth", required: true

    # **Required.**
    # The name of the LAG.
    member lag_name : ::String, "lagName", required: true

    # The ID of an existing dedicated connection to migrate to the LAG.
    member connection_id : ::String, "connectionId"

    # The tags to associate with the LAG.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    # The tags to associate with the automtically created LAGs.
    member child_connection_tags : ::Array(AWS::DirectConnect::Tag), "childConnectionTags"

    # The name of the service provider associated with the LAG.
    member provider_name : ::String, "providerName"

    # Indicates whether the connection will support MAC Security (MACsec).
    #
    # **Note:**
    #
    # All connections in the LAG must be capable of supporting MAC Security
    # (MACsec). For information about MAC Security (MACsec) prerequisties,
    # see [MACsec
    # prerequisties](https://docs.aws.amazon.com/directconnect/latest/UserGuide/direct-connect-mac-sec-getting-started.html#mac-sec-prerequisites)
    # in the *Direct Connect User Guide*.
    member request_mac_sec : ::Bool, "requestMACSec"

    # The billing mode for the LAG.
    member billing_mode : (AWS::DirectConnect::RequestBillingMode | ::String), "billingMode", converter: AWS::DirectConnect::Converters::RequestBillingMode

    define_shape_methods
  end

  class CreatePrivateVirtualInterfaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection.
    member connection_id : ::String, "connectionId", required: true

    # **Required.**
    # Information about the private virtual interface.
    member new_private_virtual_interface : AWS::DirectConnect::NewPrivateVirtualInterface, "newPrivateVirtualInterface", required: true

    define_shape_methods
  end

  class CreatePublicVirtualInterfaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection.
    member connection_id : ::String, "connectionId", required: true

    # **Required.**
    # Information about the public virtual interface.
    member new_public_virtual_interface : AWS::DirectConnect::NewPublicVirtualInterface, "newPublicVirtualInterface", required: true

    define_shape_methods
  end

  class CreateResiliencyGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the resiliency group.
    member resiliency_group_name : ::String, "resiliencyGroupName", required: true

    # **Required.**
    # The resiliency model that the resiliency group is intended to meet.
    # The valid values are `maximum-resiliency`, `high-resiliency`, and
    # `basic-resiliency`.
    member intended_resiliency_model : (AWS::DirectConnect::ResiliencyModel | ::String), "intendedResiliencyModel", converter: AWS::DirectConnect::Converters::ResiliencyModel, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # The tags to associate with the resiliency group.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    define_shape_methods
  end

  class CreateResiliencyGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the resiliency group.
    member resiliency_group : AWS::DirectConnect::ResiliencyGroup, "resiliencyGroup"

    define_shape_methods
  end

  class CreateTransitVirtualInterfaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection.
    member connection_id : ::String, "connectionId", required: true

    # **Required.**
    # Information about the transit virtual interface.
    member new_transit_virtual_interface : AWS::DirectConnect::NewTransitVirtualInterface, "newTransitVirtualInterface", required: true

    define_shape_methods
  end

  class CreateTransitVirtualInterfaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about a virtual interface.
    member virtual_interface : AWS::DirectConnect::VirtualInterface, "virtualInterface"

    define_shape_methods
  end

  # The name and status of a customer agreement.
  class CustomerAgreement
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the agreement.
    member agreement_name : ::String, "agreementName"

    # The status of the customer agreement. This will be either `signed` or
    # `unsigned`
    member status : ::String, "status"

    define_shape_methods
  end

  class DeleteBGPPeerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId"

    # The autonomous system number (ASN). The valid range is from 1 to
    # 2147483646 for Border Gateway Protocol (BGP) configuration. If you
    # provide a number greater than the maximum, an error is returned. Use
    # `asnLong` instead.
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    # - If you enter a 4-byte ASN for the `asn` parameter, the API returns
    #   an error.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    member asn : ::Int32, "asn"

    # The long ASN for the BGP peer to be deleted from a Direct Connect
    # virtual interface. The valid range is from 1 to 4294967294 for BGP
    # configuration.
    #
    # Note the following limitations when using `asnLong`:
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - `asnLong` accepts any valid ASN value, regardless if it's 2-byte or
    #   4-byte.
    # - When using a 4-byte `asnLong`, the API response returns `0` for the
    #   legacy `asn` attribute since 4-byte ASN values exceed the maximum
    #   supported value of 2,147,483,647.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    member asn_long : ::Int64, "asnLong"

    # The IP address assigned to the customer interface.
    member customer_address : ::String, "customerAddress"

    # The ID of the BGP peer.
    member bgp_peer_id : ::String, "bgpPeerId"

    define_shape_methods
  end

  class DeleteBGPPeerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The virtual interface.
    member virtual_interface : AWS::DirectConnect::VirtualInterface, "virtualInterface"

    define_shape_methods
  end

  class DeleteConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection.
    member connection_id : ::String, "connectionId", required: true

    define_shape_methods
  end

  class DeleteDirectConnectGatewayAssociationProposalRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the proposal.
    member proposal_id : ::String, "proposalId", required: true

    define_shape_methods
  end

  class DeleteDirectConnectGatewayAssociationProposalResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the associated gateway.
    member direct_connect_gateway_association_proposal : AWS::DirectConnect::DirectConnectGatewayAssociationProposal, "directConnectGatewayAssociationProposal"

    define_shape_methods
  end

  class DeleteDirectConnectGatewayAssociationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Direct Connect gateway association.
    member association_id : ::String, "associationId"

    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId"

    # The ID of the virtual private gateway.
    member virtual_gateway_id : ::String, "virtualGatewayId"

    define_shape_methods
  end

  class DeleteDirectConnectGatewayAssociationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the deleted association.
    member direct_connect_gateway_association : AWS::DirectConnect::DirectConnectGatewayAssociation, "directConnectGatewayAssociation"

    define_shape_methods
  end

  class DeleteDirectConnectGatewayRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId", required: true

    define_shape_methods
  end

  class DeleteDirectConnectGatewayResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Direct Connect gateway.
    member direct_connect_gateway : AWS::DirectConnect::DirectConnectGateway, "directConnectGateway"

    define_shape_methods
  end

  class DeleteInterconnectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the interconnect.
    member interconnect_id : ::String, "interconnectId", required: true

    define_shape_methods
  end

  class DeleteInterconnectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The state of the interconnect. The following are the possible values:
    #
    # - `requested`: The initial state of an interconnect. The interconnect
    #   stays in the requested state until the Letter of Authorization (LOA)
    #   is sent to the customer.
    # - `pending`: The interconnect is approved, and is being initialized.
    # - `available`: The network link is up, and the interconnect is ready
    #   for use.
    # - `down`: The network link is down.
    # - `deleting`: The interconnect is being deleted.
    # - `deleted`: The interconnect is deleted.
    # - `unknown`: The state of the interconnect is not available.
    member interconnect_state : (AWS::DirectConnect::InterconnectState | ::String), "interconnectState", converter: AWS::DirectConnect::Converters::InterconnectState

    define_shape_methods
  end

  class DeleteLagRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the LAG.
    member lag_id : ::String, "lagId", required: true

    define_shape_methods
  end

  class DeleteResiliencyGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the resiliency group.
    member resiliency_group_id : ::String, "resiliencyGroupId", required: true

    define_shape_methods
  end

  class DeleteResiliencyGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the resiliency group.
    member resiliency_group : AWS::DirectConnect::ResiliencyGroup, "resiliencyGroup"

    define_shape_methods
  end

  class DeleteVirtualInterfaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId", required: true

    define_shape_methods
  end

  class DeleteVirtualInterfaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The state of the virtual interface. The following are the possible
    # values:
    #
    # - `confirming`: The creation of the virtual interface is pending
    #   confirmation from the virtual interface owner. If the owner of the
    #   virtual interface is different from the owner of the connection on
    #   which it is provisioned, then the virtual interface will remain in
    #   this state until it is confirmed by the virtual interface owner.
    # - `verifying`: This state only applies to public virtual interfaces.
    #   Each public virtual interface needs validation before the virtual
    #   interface can be created.
    # - `pending`: A virtual interface is in this state from the time that
    #   it is created until the virtual interface is ready to forward
    #   traffic.
    # - `available`: A virtual interface that is able to forward traffic.
    # - `down`: A virtual interface that is BGP down.
    # - `testing`: A virtual interface is in this state immediately after
    #   calling StartBgpFailoverTest and remains in this state during the
    #   duration of the test.
    # - `deleting`: A virtual interface is in this state immediately after
    #   calling DeleteVirtualInterface until it can no longer forward
    #   traffic.
    # - `deleted`: A virtual interface that cannot forward traffic.
    # - `rejected`: The virtual interface owner has declined creation of the
    #   virtual interface. If a virtual interface in the `Confirming` state
    #   is deleted by the virtual interface owner, the virtual interface
    #   enters the `Rejected` state.
    # - `unknown`: The state of the virtual interface is not available.
    member virtual_interface_state : (AWS::DirectConnect::VirtualInterfaceState | ::String), "virtualInterfaceState", converter: AWS::DirectConnect::Converters::VirtualInterfaceState

    define_shape_methods
  end

  class DescribeConnectionLoaRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection.
    member connection_id : ::String, "connectionId", required: true

    # The name of the APN partner or service provider who establishes
    # connectivity on your behalf. If you specify this parameter, the
    # LOA-CFA lists the provider name alongside your company name as the
    # requester of the cross connect.
    member provider_name : ::String, "providerName"

    # The standard media type for the LOA-CFA document. The only supported
    # value is application/pdf.
    member loa_content_type : (AWS::DirectConnect::LoaContentType | ::String), "loaContentType", converter: AWS::DirectConnect::Converters::LoaContentType

    define_shape_methods
  end

  class DescribeConnectionLoaResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Letter of Authorization - Connecting Facility Assignment
    # (LOA-CFA).
    member loa : AWS::DirectConnect::Loa, "loa"

    define_shape_methods
  end

  class DescribeConnectionsOnInterconnectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the interconnect.
    member interconnect_id : ::String, "interconnectId", required: true

    define_shape_methods
  end

  class DescribeConnectionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the connection.
    member connection_id : ::String, "connectionId"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    #
    # If `MaxResults` is given a value larger than 100, only 100 results are
    # returned.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeCustomerMetadataResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of customer agreements.
    member agreements : ::Array(AWS::DirectConnect::CustomerAgreement), "agreements"

    # The type of network-to-network interface (NNI) partner. The partner
    # type will be one of the following:
    #
    # - V1: This partner can only allocate 50Mbps, 100Mbps, 200Mbps,
    #   300Mbps, 400Mbps, or 500Mbps subgigabit connections.
    # - V2: This partner can only allocate 1GB, 2GB, 5GB, or 10GB hosted
    #   connections.
    # - nonPartner: The customer is not a partner.
    member nni_partner_type : (AWS::DirectConnect::NniPartnerType | ::String), "nniPartnerType", converter: AWS::DirectConnect::Converters::NniPartnerType

    define_shape_methods
  end

  class DescribeDirectConnectGatewayAssociationProposalsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId"

    # The ID of the proposal.
    member proposal_id : ::String, "proposalId"

    # The ID of the associated gateway.
    member associated_gateway_id : ::String, "associatedGatewayId"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    #
    # If `MaxResults` is given a value larger than 100, only 100 results are
    # returned.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeDirectConnectGatewayAssociationProposalsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the Direct Connect gateway association proposals.
    member direct_connect_gateway_association_proposals : ::Array(AWS::DirectConnect::DirectConnectGatewayAssociationProposal), "directConnectGatewayAssociationProposals"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeDirectConnectGatewayAssociationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Direct Connect gateway association.
    member association_id : ::String, "associationId"

    # The ID of the associated gateway.
    member associated_gateway_id : ::String, "associatedGatewayId"

    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    #
    # If `MaxResults` is given a value larger than 100, only 100 results are
    # returned.
    member max_results : ::Int32, "maxResults"

    # The token provided in the previous call to retrieve the next page.
    member next_token : ::String, "nextToken"

    # The ID of the virtual private gateway or transit gateway.
    member virtual_gateway_id : ::String, "virtualGatewayId"

    define_shape_methods
  end

  class DescribeDirectConnectGatewayAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the associations.
    member direct_connect_gateway_associations : ::Array(AWS::DirectConnect::DirectConnectGatewayAssociation), "directConnectGatewayAssociations"

    # The token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeDirectConnectGatewayAttachmentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId"

    # The ID of the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    #
    # If `MaxResults` is given a value larger than 100, only 100 results are
    # returned.
    member max_results : ::Int32, "maxResults"

    # The token provided in the previous call to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeDirectConnectGatewayAttachmentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The attachments.
    member direct_connect_gateway_attachments : ::Array(AWS::DirectConnect::DirectConnectGatewayAttachment), "directConnectGatewayAttachments"

    # The token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeDirectConnectGatewaysRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    #
    # If `MaxResults` is given a value larger than 100, only 100 results are
    # returned.
    member max_results : ::Int32, "maxResults"

    # The token provided in the previous call to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeDirectConnectGatewaysResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Direct Connect gateways.
    member direct_connect_gateways : ::Array(AWS::DirectConnect::DirectConnectGateway), "directConnectGateways"

    # The token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeHostedConnectionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the interconnect or LAG.
    member connection_id : ::String, "connectionId", required: true

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    #
    # If `MaxResults` is given a value larger than 100, only 100 results are
    # returned.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeInterconnectLoaRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the interconnect.
    member interconnect_id : ::String, "interconnectId", required: true

    # The name of the service provider who establishes connectivity on your
    # behalf. If you supply this parameter, the LOA-CFA lists the provider
    # name alongside your company name as the requester of the cross
    # connect.
    member provider_name : ::String, "providerName"

    # The standard media type for the LOA-CFA document. The only supported
    # value is application/pdf.
    member loa_content_type : (AWS::DirectConnect::LoaContentType | ::String), "loaContentType", converter: AWS::DirectConnect::Converters::LoaContentType

    define_shape_methods
  end

  class DescribeInterconnectLoaResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Letter of Authorization - Connecting Facility Assignment
    # (LOA-CFA).
    member loa : AWS::DirectConnect::Loa, "loa"

    define_shape_methods
  end

  class DescribeInterconnectsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the interconnect.
    member interconnect_id : ::String, "interconnectId"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    #
    # If `MaxResults` is given a value larger than 100, only 100 results are
    # returned.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeLagsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the LAG.
    member lag_id : ::String, "lagId"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    #
    # If `MaxResults` is given a value larger than 100, only 100 results are
    # returned.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeLoaRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of a connection, LAG, or interconnect.
    member connection_id : ::String, "connectionId", required: true

    # The name of the service provider who establishes connectivity on your
    # behalf. If you specify this parameter, the LOA-CFA lists the provider
    # name alongside your company name as the requester of the cross
    # connect.
    member provider_name : ::String, "providerName"

    # The standard media type for the LOA-CFA document. The only supported
    # value is application/pdf.
    member loa_content_type : (AWS::DirectConnect::LoaContentType | ::String), "loaContentType", converter: AWS::DirectConnect::Converters::LoaContentType

    define_shape_methods
  end

  # Provides the details about a virtual interface's router.
  class DescribeRouterConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId", required: true

    # Identifies the router by a combination of vendor, platform, and
    # software version. For example,
    # `CiscoSystemsInc-2900SeriesRouters-IOS124`.
    member router_type_identifier : ::String, "routerTypeIdentifier"

    define_shape_methods
  end

  class DescribeRouterConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The customer router configuration.
    member customer_router_config : ::String, "customerRouterConfig"

    # The details about the router.
    member router : AWS::DirectConnect::RouterType, "router"

    # The ID assigned to the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId"

    # Provides the details about a virtual interface's router.
    member virtual_interface_name : ::String, "virtualInterfaceName"

    define_shape_methods
  end

  class DescribeTagsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Names (ARNs) of the resources.
    member resource_arns : ::Array(::String), "resourceArns", required: true

    define_shape_methods
  end

  class DescribeTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the tags.
    member resource_tags : ::Array(AWS::DirectConnect::ResourceTag), "resourceTags"

    define_shape_methods
  end

  class DescribeVirtualInterfacesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the connection.
    member connection_id : ::String, "connectionId"

    # The ID of the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    #
    # If `MaxResults` is given a value larger than 100, only 100 results are
    # returned.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct DirectConnectClientExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # One or more parameters are not valid.
  class DirectConnectClientException < ServiceError
    cbor_error DirectConnectClientExceptionPayload, message: message
  end

  # Information about a Direct Connect gateway, which enables you to connect
  # virtual interfaces and virtual private gateway or transit gateways.
  class DirectConnectGateway
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId"

    # The name of the Direct Connect gateway.
    member direct_connect_gateway_name : ::String, "directConnectGatewayName"

    # The autonomous system number (AS) for the Amazon side of the
    # connection.
    member amazon_side_asn : ::Int64, "amazonSideAsn"

    # The ID of the Amazon Web Services account that owns the Direct Connect
    # gateway.
    member owner_account : ::String, "ownerAccount"

    # The state of the Direct Connect gateway. The following are the
    # possible values:
    #
    # - `pending`: The initial state after calling
    #   CreateDirectConnectGateway.
    # - `available`: The Direct Connect gateway is ready for use.
    # - `deleting`: The initial state after calling
    #   DeleteDirectConnectGateway.
    # - `deleted`: The Direct Connect gateway is deleted and cannot pass
    #   traffic.
    member direct_connect_gateway_state : (AWS::DirectConnect::DirectConnectGatewayState | ::String), "directConnectGatewayState", converter: AWS::DirectConnect::Converters::DirectConnectGatewayState

    # The error message if the state of an object failed to advance.
    member state_change_error : ::String, "stateChangeError"

    # The total number of inbound route prefixes allocated to the
    # attachments on the Direct Connect gateway. The count combines the IPv4
    # and IPv6 address families.
    member total_prefix_pool_allocations : ::Int32, "totalPrefixPoolAllocations"

    # Information about a tag.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    define_shape_methods
  end

  # Information about an association between a Direct Connect gateway and a
  # virtual private gateway or transit gateway.
  class DirectConnectGatewayAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId"

    # The ID of the Amazon Web Services account that owns the associated
    # gateway.
    member direct_connect_gateway_owner_account : ::String, "directConnectGatewayOwnerAccount"

    # The state of the association. The following are the possible values:
    #
    # - `associating`: The initial state after calling
    #   CreateDirectConnectGatewayAssociation.
    # - `associated`: The Direct Connect gateway and virtual private gateway
    #   or transit gateway are successfully associated and ready to pass
    #   traffic.
    # - `disassociating`: The initial state after calling
    #   DeleteDirectConnectGatewayAssociation.
    # - `disassociated`: The virtual private gateway or transit gateway is
    #   disassociated from the Direct Connect gateway. Traffic flow between
    #   the Direct Connect gateway and virtual private gateway or transit
    #   gateway is stopped.
    # - `updating`: The CIDR blocks for the virtual private gateway or
    #   transit gateway are currently being updated. This could be new CIDR
    #   blocks added or current CIDR blocks removed.
    member association_state : (AWS::DirectConnect::DirectConnectGatewayAssociationState | ::String), "associationState", converter: AWS::DirectConnect::Converters::DirectConnectGatewayAssociationState

    # The error message if the state of an object failed to advance.
    member state_change_error : ::String, "stateChangeError"

    # Information about the associated gateway.
    member associated_gateway : AWS::DirectConnect::AssociatedGateway, "associatedGateway"

    # The ID of the Direct Connect gateway association.
    member association_id : ::String, "associationId"

    # The Amazon VPC prefixes to advertise to the Direct Connect gateway.
    member allowed_prefixes_to_direct_connect_gateway : ::Array(AWS::DirectConnect::RouteFilterPrefix), "allowedPrefixesToDirectConnectGateway"

    # The ID of the Cloud WAN core network associated with the Direct
    # Connect gateway attachment.
    member associated_core_network : AWS::DirectConnect::AssociatedCoreNetwork, "associatedCoreNetwork"

    # The ID of the virtual private gateway. Applies only to private virtual
    # interfaces.
    member virtual_gateway_id : ::String, "virtualGatewayId"

    # The Amazon Web Services Region where the virtual private gateway is
    # located.
    member virtual_gateway_region : ::String, "virtualGatewayRegion"

    # The ID of the Amazon Web Services account that owns the virtual
    # private gateway.
    member virtual_gateway_owner_account : ::String, "virtualGatewayOwnerAccount"

    define_shape_methods
  end

  # Information about the proposal request to attach a virtual private
  # gateway to a Direct Connect gateway.
  class DirectConnectGatewayAssociationProposal
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the association proposal.
    member proposal_id : ::String, "proposalId"

    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId"

    # The ID of the Amazon Web Services account that owns the Direct Connect
    # gateway.
    member direct_connect_gateway_owner_account : ::String, "directConnectGatewayOwnerAccount"

    # The state of the proposal. The following are possible values:
    #
    # - `accepted`: The proposal has been accepted. The Direct Connect
    #   gateway association is available to use in this state.
    # - `deleted`: The proposal has been deleted by the owner that made the
    #   proposal. The Direct Connect gateway association cannot be used in
    #   this state.
    # - `requested`: The proposal has been requested. The Direct Connect
    #   gateway association cannot be used in this state.
    member proposal_state : (AWS::DirectConnect::DirectConnectGatewayAssociationProposalState | ::String), "proposalState", converter: AWS::DirectConnect::Converters::DirectConnectGatewayAssociationProposalState

    # Information about the associated gateway.
    member associated_gateway : AWS::DirectConnect::AssociatedGateway, "associatedGateway"

    # The existing Amazon VPC prefixes advertised to the Direct Connect
    # gateway.
    member existing_allowed_prefixes_to_direct_connect_gateway : ::Array(AWS::DirectConnect::RouteFilterPrefix), "existingAllowedPrefixesToDirectConnectGateway"

    # The Amazon VPC prefixes to advertise to the Direct Connect gateway.
    member requested_allowed_prefixes_to_direct_connect_gateway : ::Array(AWS::DirectConnect::RouteFilterPrefix), "requestedAllowedPrefixesToDirectConnectGateway"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::DirectConnectGatewayAssociationProposalState, DirectConnectGatewayAssociationProposalState,
    {Requested, "requested", ""},
    {Accepted, "accepted", ""},
    {Deleted, "deleted", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::DirectConnectGatewayAssociationState, DirectConnectGatewayAssociationState,
    {Associating, "associating", ""},
    {Associated, "associated", ""},
    {Disassociating, "disassociating", ""},
    {Disassociated, "disassociated", ""},
    {Updating, "updating", ""},
  )

  # Information about an attachment between a Direct Connect gateway and a
  # virtual interface.
  class DirectConnectGatewayAttachment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId"

    # The ID of the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId"

    # The Amazon Web Services Region where the virtual interface is located.
    member virtual_interface_region : ::String, "virtualInterfaceRegion"

    # The ID of the Amazon Web Services account that owns the virtual
    # interface.
    member virtual_interface_owner_account : ::String, "virtualInterfaceOwnerAccount"

    # The state of the attachment. The following are the possible values:
    #
    # - `attaching`: The initial state after a virtual interface is created
    #   using the Direct Connect gateway.
    # - `attached`: The Direct Connect gateway and virtual interface are
    #   attached and ready to pass traffic.
    # - `detaching`: The initial state after calling DeleteVirtualInterface.
    # - `detached`: The virtual interface is detached from the Direct
    #   Connect gateway. Traffic flow between the Direct Connect gateway and
    #   virtual interface is stopped.
    member attachment_state : (AWS::DirectConnect::DirectConnectGatewayAttachmentState | ::String), "attachmentState", converter: AWS::DirectConnect::Converters::DirectConnectGatewayAttachmentState

    # The type of attachment.
    member attachment_type : (AWS::DirectConnect::DirectConnectGatewayAttachmentType | ::String), "attachmentType", converter: AWS::DirectConnect::Converters::DirectConnectGatewayAttachmentType

    # The error message if the state of an object failed to advance.
    member state_change_error : ::String, "stateChangeError"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::DirectConnectGatewayAttachmentState, DirectConnectGatewayAttachmentState,
    {Attaching, "attaching", ""},
    {Attached, "attached", ""},
    {Detaching, "detaching", ""},
    {Detached, "detached", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::DirectConnectGatewayAttachmentType, DirectConnectGatewayAttachmentType,
    {TransitVirtualInterface, "TransitVirtualInterface", ""},
    {PrivateVirtualInterface, "PrivateVirtualInterface", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::DirectConnectGatewayState, DirectConnectGatewayState,
    {Pending, "pending", ""},
    {Available, "available", ""},
    {Deleting, "deleting", ""},
    {Deleted, "deleted", ""},
  )

  struct DirectConnectServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # A server-side error occurred.
  class DirectConnectServerException < ServiceError
    cbor_error DirectConnectServerExceptionPayload, message: message
  end

  class DisassociateConnectionFromLagRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection.
    member connection_id : ::String, "connectionId", required: true

    # **Required.**
    # The ID of the LAG.
    member lag_id : ::String, "lagId", required: true

    define_shape_methods
  end

  class DisassociateConnectionsFromResiliencyGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IDs or ARNs of the connections to disassociate from the resiliency
    # group.
    member connection_identifiers : ::Array(::String), "connectionIdentifiers", required: true

    # **Required.**
    # The ID of the resiliency group.
    member resiliency_group_id : ::String, "resiliencyGroupId", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class DisassociateConnectionsFromResiliencyGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The connection associations for the resiliency group.
    member resiliency_group_associations : ::Array(AWS::DirectConnect::ResiliencyGroupAssociation), "resiliencyGroupAssociations"

    define_shape_methods
  end

  class DisassociateMacSecKeyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the dedicated connection (dxcon-xxxx), interconnect
    # (dxcon-xxxx), or LAG (dxlag-xxxx).
    #
    # You can use DescribeConnections, DescribeInterconnects, or
    # DescribeLags to retrieve connection ID.
    member connection_id : ::String, "connectionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the MAC Security (MACsec) secret
    # key.
    #
    # You can use DescribeConnections to retrieve the ARN of the MAC
    # Security (MACsec) secret key.
    member secret_arn : ::String, "secretARN", required: true

    define_shape_methods
  end

  class DisassociateMacSecKeyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the dedicated connection (dxcon-xxxx), interconnect
    # (dxcon-xxxx), or LAG (dxlag-xxxx).
    member connection_id : ::String, "connectionId"

    # The MAC Security (MACsec) security keys no longer associated with the
    # connection.
    member mac_sec_keys : ::Array(AWS::DirectConnect::MacSecKey), "macSecKeys"

    define_shape_methods
  end

  struct DuplicateTagKeysExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # A tag key was specified more than once.
  class DuplicateTagKeysException < ServiceError
    cbor_error DuplicateTagKeysExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::GatewayType, GatewayType,
    {VirtualPrivateGateway, "virtualPrivateGateway", ""},
    {TransitGateway, "transitGateway", ""},
  )

  class GetResiliencyGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the resiliency group.
    member resiliency_group_id : ::String, "resiliencyGroupId", required: true

    define_shape_methods
  end

  class GetResiliencyGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the resiliency group.
    member resiliency_group : AWS::DirectConnect::ResiliencyGroup, "resiliencyGroup"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::HasLogicalRedundancy, HasLogicalRedundancy,
    {Unknown, "unknown", ""},
    {Yes, "yes", ""},
    {No, "no", ""},
  )

  # Information about an interconnect.
  class Interconnect
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the interconnect.
    member interconnect_id : ::String, "interconnectId"

    # The name of the interconnect.
    member interconnect_name : ::String, "interconnectName"

    # The state of the interconnect. The following are the possible values:
    #
    # - `requested`: The initial state of an interconnect. The interconnect
    #   stays in the requested state until the Letter of Authorization (LOA)
    #   is sent to the customer.
    # - `pending`: The interconnect is approved, and is being initialized.
    # - `available`: The network link is up, and the interconnect is ready
    #   for use.
    # - `down`: The network link is down.
    # - `deleting`: The interconnect is being deleted.
    # - `deleted`: The interconnect is deleted.
    # - `unknown`: The state of the interconnect is not available.
    member interconnect_state : (AWS::DirectConnect::InterconnectState | ::String), "interconnectState", converter: AWS::DirectConnect::Converters::InterconnectState

    # The Amazon Web Services Region where the connection is located.
    member region : ::String, "region"

    # The location of the connection.
    member location : ::String, "location"

    # The bandwidth of the connection.
    member bandwidth : ::String, "bandwidth"

    # The time of the most recent call to DescribeLoa for this connection.
    member loa_issue_time : ::Time, "loaIssueTime", converter: AWS::JSON::EpochSecondsConverter

    # The ID of the LAG.
    member lag_id : ::String, "lagId"

    # The Direct Connect endpoint on which the physical connection
    # terminates.
    member aws_device : ::String, "awsDevice"

    # Indicates whether jumbo frames are supported.
    member jumbo_frame_capable : ::Bool, "jumboFrameCapable"

    # The Direct Connect endpoint that terminates the physical connection.
    member aws_device_v2 : ::String, "awsDeviceV2"

    # The Direct Connect endpoint that terminates the logical connection.
    # This device might be different than the device that terminates the
    # physical connection.
    member aws_logical_device_id : ::String, "awsLogicalDeviceId"

    # Indicates whether the interconnect supports a secondary BGP in the
    # same address family (IPv4/IPv6).
    member has_logical_redundancy : (AWS::DirectConnect::HasLogicalRedundancy | ::String), "hasLogicalRedundancy", converter: AWS::DirectConnect::Converters::HasLogicalRedundancy

    # The tags associated with the interconnect.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    # The name of the service provider associated with the interconnect.
    member provider_name : ::String, "providerName"

    # Indicates whether the interconnect supports MAC Security (MACsec).
    member mac_sec_capable : ::Bool, "macSecCapable"

    # The MAC Security (MACsec) port link status.
    #
    # The valid values are `Encryption Up`, which means that there is an
    # active Connection Key Name, or `Encryption Down`.
    member port_encryption_status : ::String, "portEncryptionStatus"

    # The MAC Security (MACsec) encryption mode.
    #
    # The valid values are `no_encrypt`, `should_encrypt`, and
    # `must_encrypt`.
    member encryption_mode : ::String, "encryptionMode"

    # The MAC Security (MACsec) security keys.
    member mac_sec_keys : ::Array(AWS::DirectConnect::MacSecKey), "macSecKeys"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::InterconnectState, InterconnectState,
    {Requested, "requested", ""},
    {Pending, "pending", ""},
    {Available, "available", ""},
    {Down, "down", ""},
    {Deleting, "deleting", ""},
    {Deleted, "deleted", ""},
    {Unknown, "unknown", ""},
  )

  class Interconnects
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The interconnects.
    member interconnects : ::Array(AWS::DirectConnect::Interconnect), "interconnects"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Information about a link aggregation group (LAG).
  class Lag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The individual bandwidth of the physical connections bundled by the
    # LAG. The possible values are 1Gbps, 10Gbps, 100Gbps, or 400 Gbps..
    member connections_bandwidth : ::String, "connectionsBandwidth"

    # The number of physical dedicated connections initially provisioned and
    # bundled by the LAG. You can have a maximum of four connections when
    # the port speed is 1 Gbps or 10 Gbps, or two when the port speed is 100
    # Gbps or 400 Gbps.
    member number_of_connections : ::Int32, "numberOfConnections", default: 0

    # The ID of the LAG.
    member lag_id : ::String, "lagId"

    # The ID of the Amazon Web Services account that owns the LAG.
    member owner_account : ::String, "ownerAccount"

    # The name of the LAG.
    member lag_name : ::String, "lagName"

    # The state of the LAG. The following are the possible values:
    #
    # - `requested`: The initial state of a LAG. The LAG stays in the
    #   requested state until the Letter of Authorization (LOA) is
    #   available.
    # - `pending`: The LAG has been approved and is being initialized.
    # - `available`: The network link is established and the LAG is ready
    #   for use.
    # - `down`: The network link is down.
    # - `deleting`: The LAG is being deleted.
    # - `deleted`: The LAG is deleted.
    # - `unknown`: The state of the LAG is not available.
    member lag_state : (AWS::DirectConnect::LagState | ::String), "lagState", converter: AWS::DirectConnect::Converters::LagState

    # The location of the LAG.
    member location : ::String, "location"

    # The Amazon Web Services Region where the connection is located.
    member region : ::String, "region"

    # The minimum number of physical dedicated connections that must be
    # operational for the LAG itself to be operational.
    member minimum_links : ::Int32, "minimumLinks", default: 0

    # The Direct Connect endpoint that hosts the LAG.
    member aws_device : ::String, "awsDevice"

    # The Direct Connect endpoint that hosts the LAG.
    member aws_device_v2 : ::String, "awsDeviceV2"

    # The Direct Connect endpoint that terminates the logical connection.
    # This device might be different than the device that terminates the
    # physical connection.
    member aws_logical_device_id : ::String, "awsLogicalDeviceId"

    # The connections bundled by the LAG.
    member connections : ::Array(AWS::DirectConnect::Connection), "connections"

    # Indicates whether the LAG can host other connections.
    member allows_hosted_connections : ::Bool, "allowsHostedConnections", default: false

    # Indicates whether jumbo frames are supported.
    member jumbo_frame_capable : ::Bool, "jumboFrameCapable"

    # Indicates whether the LAG supports a secondary BGP peer in the same
    # address family (IPv4/IPv6).
    member has_logical_redundancy : (AWS::DirectConnect::HasLogicalRedundancy | ::String), "hasLogicalRedundancy", converter: AWS::DirectConnect::Converters::HasLogicalRedundancy

    # The tags associated with the LAG.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    # The name of the service provider associated with the LAG.
    member provider_name : ::String, "providerName"

    # Indicates whether the LAG supports MAC Security (MACsec).
    member mac_sec_capable : ::Bool, "macSecCapable"

    # The LAG MAC Security (MACsec) encryption mode.
    #
    # The valid values are `no_encrypt`, `should_encrypt`, and
    # `must_encrypt`.
    member encryption_mode : ::String, "encryptionMode"

    # The MAC Security (MACsec) security keys associated with the LAG.
    member mac_sec_keys : ::Array(AWS::DirectConnect::MacSecKey), "macSecKeys"

    # The total number of inbound IPv4 route prefixes you can allocate
    # across the virtual interfaces on the LAG. Not applicable to LAGs that
    # are interconnects and support hosted connections.
    member prefix_pool_size_ipv4 : ::Int32, "prefixPoolSizeIpv4"

    # The total number of inbound IPv6 route prefixes you can allocate
    # across the virtual interfaces on the LAG. Not applicable to LAGs that
    # are interconnects and support hosted connections.
    member prefix_pool_size_ipv6 : ::Int32, "prefixPoolSizeIpv6"

    # The number of inbound IPv4 route prefixes in the LAG prefix pool not
    # yet allocated to a virtual interface. Not applicable to LAGs that are
    # interconnects and support hosted connections.
    member prefix_pool_unallocated_count_ipv4 : ::Int32, "prefixPoolUnallocatedCountIpv4"

    # The number of inbound IPv6 route prefixes in the LAG prefix pool not
    # yet allocated to a virtual interface. Not applicable to LAGs that are
    # interconnects and support hosted connections.
    member prefix_pool_unallocated_count_ipv6 : ::Int32, "prefixPoolUnallocatedCountIpv6"

    # The rate limiter status for the LAG, including how many rate limiters
    # are in use and the maximum allowed.
    member rate_limiter_status : AWS::DirectConnect::RateLimiterStatus, "rateLimiterStatus"

    # The billing mode of the LAG.
    member billing_mode : (AWS::DirectConnect::BillingMode | ::String), "billingMode", converter: AWS::DirectConnect::Converters::BillingMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::LagState, LagState,
    {Requested, "requested", ""},
    {Pending, "pending", ""},
    {Available, "available", ""},
    {Down, "down", ""},
    {Deleting, "deleting", ""},
    {Deleted, "deleted", ""},
    {Unknown, "unknown", ""},
  )

  class Lags
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The LAGs.
    member lags : ::Array(AWS::DirectConnect::Lag), "lags"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The rate limiter limit has been exceeded for the connection. You cannot
  # add more rate limiters to virtual interfaces on this connection.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  class ListResiliencyGroupAssociationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the resiliency group.
    member resiliency_group_id : ::String, "resiliencyGroupId", required: true

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    #
    # If `MaxResults` is given a value larger than 100, only 100 results are
    # returned.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResiliencyGroupAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The connection associations for the resiliency group.
    member items : ::Array(AWS::DirectConnect::ResiliencyGroupAssociation), "items"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResiliencyGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    #
    # If `MaxResults` is given a value larger than 100, only 100 results are
    # returned.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResiliencyGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Summary information about the resiliency groups.
    member items : ::Array(AWS::DirectConnect::ResiliencyGroupSummary), "items"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListVirtualInterfaceRoutesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId"

    # The filters to apply to the routes returned.
    member filters : AWS::DirectConnect::RouteFilters, "filters"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    #
    # If `MaxResults` is given a value larger than 100, only 100 results are
    # returned.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListVirtualInterfaceRoutesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId"

    # The routes for the virtual interface.
    member routes : ::Array(AWS::DirectConnect::Route), "routes"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListVirtualInterfaceTestHistoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the virtual interface failover test.
    member test_id : ::String, "testId"

    # The ID of the virtual interface that was tested.
    member virtual_interface_id : ::String, "virtualInterfaceId"

    # The BGP peers that were placed in the DOWN state during the virtual
    # interface failover test.
    member bgp_peers : ::Array(::String), "bgpPeers"

    # The status of the virtual interface failover test.
    member status : ::String, "status"

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    #
    # If `MaxResults` is given a value larger than 100, only 100 results are
    # returned.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListVirtualInterfaceTestHistoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the tested virtual interface.
    member virtual_interface_test_history : ::Array(AWS::DirectConnect::VirtualInterfaceTestHistory), "virtualInterfaceTestHistory"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Information about a Letter of Authorization - Connecting Facility
  # Assignment (LOA-CFA) for a connection.
  class Loa
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The binary contents of the LOA-CFA document.
    member loa_content : ::Bytes, "loaContent", converter: AWS::JSON::Base64Converter

    # The standard media type for the LOA-CFA document. The only supported
    # value is application/pdf.
    member loa_content_type : (AWS::DirectConnect::LoaContentType | ::String), "loaContentType", converter: AWS::DirectConnect::Converters::LoaContentType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::LoaContentType, LoaContentType,
    {Pdf, "application/pdf", ""},
  )

  # Information about an Direct Connect location.
  class Location
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The code for the location.
    member location_code : ::String, "locationCode"

    # The name of the location. This includes the name of the colocation
    # partner and the physical site of the building.
    member location_name : ::String, "locationName"

    # The Amazon Web Services Region for the location.
    member region : ::String, "region"

    # The available port speeds for the location.
    member available_port_speeds : ::Array(::String), "availablePortSpeeds"

    # The name of the service provider for the location.
    member available_providers : ::Array(::String), "availableProviders"

    # The available MAC Security (MACsec) port speeds for the location.
    member available_mac_sec_port_speeds : ::Array(::String), "availableMacSecPortSpeeds"

    # The billing modes available at the location, including the port speeds
    # and Amazon Web Services Regions supported by each mode.
    member available_billing_modes : ::Array(AWS::DirectConnect::AvailableBillingMode), "availableBillingModes"

    define_shape_methods
  end

  class Locations
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The locations.
    member locations : ::Array(AWS::DirectConnect::Location), "locations"

    define_shape_methods
  end

  # Information about the MAC Security (MACsec) secret key.
  class MacSecKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the MAC Security (MACsec) secret
    # key.
    member secret_arn : ::String, "secretARN"

    # The Connection Key Name (CKN) for the MAC Security secret key.
    member ckn : ::String, "ckn"

    # The state of the MAC Security (MACsec) secret key.
    #
    # The possible values are:
    #
    # - `associating`: The MAC Security (MACsec) secret key is being
    #   validated and not yet associated with the connection or LAG.
    # - `associated`: The MAC Security (MACsec) secret key is validated and
    #   associated with the connection or LAG.
    # - `disassociating`: The MAC Security (MACsec) secret key is being
    #   disassociated from the connection or LAG
    # - `disassociated`: The MAC Security (MACsec) secret key is no longer
    #   associated with the connection or LAG.
    member state : ::String, "state"

    # The date that the MAC Security (MACsec) secret key takes effect. The
    # value is displayed in UTC format.
    member start_on : ::String, "startOn"

    define_shape_methods
  end

  # Information about a new BGP peer.
  class NewBGPPeer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The autonomous system number (ASN). The valid range is from 1 to
    # 2147483646 for Border Gateway Protocol (BGP) configuration. If you
    # provide a number greater than the maximum, an error is returned. Use
    # `asnLong` instead.
    member asn : ::Int32, "asn", default: 0

    # The long ASN for a new BGP peer. The valid range is from 1 to
    # 4294967294.
    member asn_long : ::Int64, "asnLong"

    # The authentication key for BGP configuration. This string has a
    # minimum length of 6 characters and and a maximun lenth of 80
    # characters.
    member auth_key : ::String, "authKey"

    # The address family for the BGP peer.
    member address_family : (AWS::DirectConnect::AddressFamily | ::String), "addressFamily", converter: AWS::DirectConnect::Converters::AddressFamily

    # The IP address assigned to the Amazon interface.
    member amazon_address : ::String, "amazonAddress"

    # The IP address assigned to the customer interface.
    member customer_address : ::String, "customerAddress"

    define_shape_methods
  end

  # Information about a private virtual interface.
  class NewPrivateVirtualInterface
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the virtual interface assigned by the customer network.
    # The name has a maximum of 100 characters. The following are valid
    # characters: a-z, 0-9 and a hyphen (-).
    member virtual_interface_name : ::String, "virtualInterfaceName", required: true

    # **Required.**
    # The ID of the VLAN.
    member vlan : ::Int32, "vlan", default: 0, required: true

    # The autonomous system number (ASN). The valid range is from 1 to
    # 2147483646 for Border Gateway Protocol (BGP) configuration. If you
    # provide a number greater than the maximum, an error is returned. Use
    # `asnLong` instead.
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    # - If you enter a 4-byte ASN for the `asn` parameter, the API returns
    #   an error.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    #
    # The valid values are 1-2147483646.
    member asn : ::Int32, "asn", default: 0

    # The long ASN for a new private virtual interface. The valid range is
    # from 1 to 4294967294 for BGP configuration.
    #
    # Note the following limitations when using `asnLong`:
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - `asnLong` accepts any valid ASN value, regardless if it's 2-byte or
    #   4-byte.
    # - When using a 4-byte `asnLong`, the API response returns `0` for the
    #   legacy `asn` attribute since 4-byte ASN values exceed the maximum
    #   supported value of 2,147,483,647.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    member asn_long : ::Int64, "asnLong"

    # The maximum transmission unit (MTU), in bytes. The supported values
    # are 1500 and 8500. The default value is 1500.
    member mtu : ::Int32, "mtu"

    # The authentication key for BGP configuration. This string has a
    # minimum length of 6 characters and and a maximun lenth of 80
    # characters.
    member auth_key : ::String, "authKey"

    # The IP address assigned to the Amazon interface.
    member amazon_address : ::String, "amazonAddress"

    # The IP address assigned to the customer interface.
    member customer_address : ::String, "customerAddress"

    # The address family for the BGP peer.
    member address_family : (AWS::DirectConnect::AddressFamily | ::String), "addressFamily", converter: AWS::DirectConnect::Converters::AddressFamily

    # The ID of the virtual private gateway.
    member virtual_gateway_id : ::String, "virtualGatewayId"

    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId"

    # The tags associated with the private virtual interface.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    # Indicates whether to enable or disable SiteLink.
    member enable_site_link : ::Bool, "enableSiteLink"

    # The number of inbound IPv4 route prefixes to allocate to the virtual
    # interface.
    member prefix_pool_allocated_count_ipv4 : ::Int32, "prefixPoolAllocatedCountIpv4"

    # The number of inbound IPv6 route prefixes to allocate to the virtual
    # interface.
    member prefix_pool_allocated_count_ipv6 : ::Int32, "prefixPoolAllocatedCountIpv6"

    # The rate limit (bandwidth allocation) to apply to the virtual
    # interface. The rate limit restricts the maximum bandwidth that the
    # virtual interface can use on the parent connection.
    member rate_limit : ::String, "rateLimit"

    define_shape_methods
  end

  # Information about a private virtual interface to be provisioned on a
  # connection.
  class NewPrivateVirtualInterfaceAllocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the virtual interface assigned by the customer network.
    # The name has a maximum of 100 characters. The following are valid
    # characters: a-z, 0-9 and a hyphen (-).
    member virtual_interface_name : ::String, "virtualInterfaceName", required: true

    # **Required.**
    # The ID of the VLAN.
    member vlan : ::Int32, "vlan", default: 0, required: true

    # The autonomous system number (ASN). The valid range is from 1 to
    # 2147483646 for Border Gateway Protocol (BGP) configuration. If you
    # provide a number greater than the maximum, an error is returned. Use
    # `asnLong` instead.
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    # - If you enter a 4-byte ASN for the `asn` parameter, the API returns
    #   an error.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    #
    # The valid values are 1-2147483646.
    member asn : ::Int32, "asn", default: 0

    # The ASN when allocating a new private virtual interface. The valid
    # range is from 1 to 4294967294 for BGP configuration.
    #
    # Note the following limitations when using `asnLong`:
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - `asnLong` accepts any valid ASN value, regardless if it's 2-byte or
    #   4-byte.
    # - When using a 4-byte `asnLong`, the API response returns `0` for the
    #   legacy `asn` attribute since 4-byte ASN values exceed the maximum
    #   supported value of 2,147,483,647.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    member asn_long : ::Int64, "asnLong"

    # The maximum transmission unit (MTU), in bytes. The supported values
    # are 1500 and 8500. The default value is 1500.
    member mtu : ::Int32, "mtu"

    # The authentication key for BGP configuration. This string has a
    # minimum length of 6 characters and and a maximun lenth of 80
    # characters.
    member auth_key : ::String, "authKey"

    # The IP address assigned to the Amazon interface.
    member amazon_address : ::String, "amazonAddress"

    # The address family for the BGP peer.
    member address_family : (AWS::DirectConnect::AddressFamily | ::String), "addressFamily", converter: AWS::DirectConnect::Converters::AddressFamily

    # The IP address assigned to the customer interface.
    member customer_address : ::String, "customerAddress"

    # The tags associated with the private virtual interface.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    # The rate limit (bandwidth allocation) to apply to the virtual
    # interface. The rate limit restricts the maximum bandwidth that the
    # virtual interface can use on the parent connection.
    member rate_limit : ::String, "rateLimit"

    define_shape_methods
  end

  # Information about a public virtual interface.
  class NewPublicVirtualInterface
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the virtual interface assigned by the customer network.
    # The name has a maximum of 100 characters. The following are valid
    # characters: a-z, 0-9 and a hyphen (-).
    member virtual_interface_name : ::String, "virtualInterfaceName", required: true

    # **Required.**
    # The ID of the VLAN.
    member vlan : ::Int32, "vlan", default: 0, required: true

    # The autonomous system number (ASN). The valid range is from 1 to
    # 2147483646 for Border Gateway Protocol (BGP) configuration. If you
    # provide a number greater than the maximum, an error is returned. Use
    # `asnLong` instead.
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    # - If you enter a 4-byte ASN for the `asn` parameter, the API returns
    #   an error.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    member asn : ::Int32, "asn", default: 0

    # The long ASN for a new public virtual interface. The valid range is
    # from 1 to 4294967294 for BGP configuration.
    #
    # Note the following limitations when using `asnLong`:
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - `asnLong` accepts any valid ASN value, regardless if it's 2-byte or
    #   4-byte.
    # - When using a 4-byte `asnLong`, the API response returns `0` for the
    #   legacy `asn` attribute since 4-byte ASN values exceed the maximum
    #   supported value of 2,147,483,647.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    member asn_long : ::Int64, "asnLong"

    # The authentication key for BGP configuration. This string has a
    # minimum length of 6 characters and and a maximun lenth of 80
    # characters.
    member auth_key : ::String, "authKey"

    # The IP address assigned to the Amazon interface.
    member amazon_address : ::String, "amazonAddress"

    # The IP address assigned to the customer interface.
    member customer_address : ::String, "customerAddress"

    # The address family for the BGP peer.
    member address_family : (AWS::DirectConnect::AddressFamily | ::String), "addressFamily", converter: AWS::DirectConnect::Converters::AddressFamily

    # The routes to be advertised to the Amazon Web Services network in this
    # Region. Applies to public virtual interfaces.
    member route_filter_prefixes : ::Array(AWS::DirectConnect::RouteFilterPrefix), "routeFilterPrefixes"

    # The tags associated with the public virtual interface.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    # The rate limit (bandwidth allocation) to apply to the virtual
    # interface. The rate limit restricts the maximum bandwidth that the
    # virtual interface can use on the parent connection.
    member rate_limit : ::String, "rateLimit"

    define_shape_methods
  end

  # Information about a public virtual interface to be provisioned on a
  # connection.
  class NewPublicVirtualInterfaceAllocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the virtual interface assigned by the customer network.
    # The name has a maximum of 100 characters. The following are valid
    # characters: a-z, 0-9 and a hyphen (-).
    member virtual_interface_name : ::String, "virtualInterfaceName", required: true

    # **Required.**
    # The ID of the VLAN.
    member vlan : ::Int32, "vlan", default: 0, required: true

    # The autonomous system number (ASN). The valid range is from 1 to
    # 2147483646 for Border Gateway Protocol (BGP) configuration. If you
    # provide a number greater than the maximum, an error is returned. Use
    # `asnLong` instead.
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    # - If you enter a 4-byte ASN for the `asn` parameter, the API returns
    #   an error.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    #
    # The valid values are 1-2147483646.
    member asn : ::Int32, "asn", default: 0

    # The ASN when allocating a new public virtual interface. The valid
    # range is from 1 to 4294967294 for BGP configuration.
    #
    # Note the following limitations when using `asnLong`:
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - `asnLong` accepts any valid ASN value, regardless if it's 2-byte or
    #   4-byte.
    # - When using a 4-byte `asnLong`, the API response returns `0` for the
    #   legacy `asn` attribute since 4-byte ASN values exceed the maximum
    #   supported value of 2,147,483,647.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    member asn_long : ::Int64, "asnLong"

    # The authentication key for BGP configuration. This string has a
    # minimum length of 6 characters and and a maximun lenth of 80
    # characters.
    member auth_key : ::String, "authKey"

    # The IP address assigned to the Amazon interface.
    member amazon_address : ::String, "amazonAddress"

    # The IP address assigned to the customer interface.
    member customer_address : ::String, "customerAddress"

    # The address family for the BGP peer.
    member address_family : (AWS::DirectConnect::AddressFamily | ::String), "addressFamily", converter: AWS::DirectConnect::Converters::AddressFamily

    # The routes to be advertised to the Amazon Web Services network in this
    # Region. Applies to public virtual interfaces.
    member route_filter_prefixes : ::Array(AWS::DirectConnect::RouteFilterPrefix), "routeFilterPrefixes"

    # The tags associated with the public virtual interface.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    # The rate limit (bandwidth allocation) to apply to the virtual
    # interface. The rate limit restricts the maximum bandwidth that the
    # virtual interface can use on the parent connection.
    member rate_limit : ::String, "rateLimit"

    define_shape_methods
  end

  # Information about a transit virtual interface.
  class NewTransitVirtualInterface
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the virtual interface assigned by the customer network.
    # The name has a maximum of 100 characters. The following are valid
    # characters: a-z, 0-9 and a hyphen (-).
    member virtual_interface_name : ::String, "virtualInterfaceName"

    # The ID of the VLAN.
    member vlan : ::Int32, "vlan", default: 0

    # The autonomous system number (ASN). The valid range is from 1 to
    # 2147483646 for Border Gateway Protocol (BGP) configuration. If you
    # provide a number greater than the maximum, an error is returned. Use
    # `asnLong` instead.
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    # - If you enter a 4-byte ASN for the `asn` parameter, the API returns
    #   an error.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    member asn : ::Int32, "asn", default: 0

    # The long ASN for a new transit virtual interface.The valid range is
    # from 1 to 4294967294 for BGP configuration.
    #
    # Note the following limitations when using `asnLong`:
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - `asnLong` accepts any valid ASN value, regardless if it's 2-byte or
    #   4-byte.
    # - When using a 4-byte `asnLong`, the API response returns `0` for the
    #   legacy `asn` attribute since 4-byte ASN values exceed the maximum
    #   supported value of 2,147,483,647.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    member asn_long : ::Int64, "asnLong"

    # The maximum transmission unit (MTU), in bytes. The supported values
    # are 1500 and 8500. The default value is 1500.
    member mtu : ::Int32, "mtu"

    # The authentication key for BGP configuration. This string has a
    # minimum length of 6 characters and and a maximun lenth of 80
    # characters.
    member auth_key : ::String, "authKey"

    # The IP address assigned to the Amazon interface.
    member amazon_address : ::String, "amazonAddress"

    # The IP address assigned to the customer interface.
    member customer_address : ::String, "customerAddress"

    # The address family for the BGP peer.
    member address_family : (AWS::DirectConnect::AddressFamily | ::String), "addressFamily", converter: AWS::DirectConnect::Converters::AddressFamily

    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId"

    # The tags associated with the transitive virtual interface.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    # Indicates whether to enable or disable SiteLink.
    member enable_site_link : ::Bool, "enableSiteLink"

    # The number of inbound IPv4 route prefixes to allocate to the virtual
    # interface.
    member prefix_pool_allocated_count_ipv4 : ::Int32, "prefixPoolAllocatedCountIpv4"

    # The number of inbound IPv6 route prefixes to allocate to the virtual
    # interface.
    member prefix_pool_allocated_count_ipv6 : ::Int32, "prefixPoolAllocatedCountIpv6"

    # The rate limit (bandwidth allocation) to apply to the virtual
    # interface. The rate limit restricts the maximum bandwidth that the
    # virtual interface can use on the parent connection.
    member rate_limit : ::String, "rateLimit"

    define_shape_methods
  end

  # Information about a transit virtual interface to be provisioned on a
  # connection.
  class NewTransitVirtualInterfaceAllocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the virtual interface assigned by the customer network.
    # The name has a maximum of 100 characters. The following are valid
    # characters: a-z, 0-9 and a hyphen (-).
    member virtual_interface_name : ::String, "virtualInterfaceName"

    # The ID of the VLAN.
    member vlan : ::Int32, "vlan", default: 0

    # The autonomous system number (ASN). The valid range is from 1 to
    # 2147483646 for Border Gateway Protocol (BGP) configuration. If you
    # provide a number greater than the maximum, an error is returned. Use
    # `asnLong` instead.
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    # - If you enter a 4-byte ASN for the `asn` parameter, the API returns
    #   an error.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    #
    # The valid values are 1-2147483646.
    member asn : ::Int32, "asn", default: 0

    # The ASN when allocating a new transit virtual interface. The valid
    # range is from 1 to 4294967294 for BGP configuration.
    #
    # Note the following limitations when using `asnLong`:
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - `asnLong` accepts any valid ASN value, regardless if it's 2-byte or
    #   4-byte.
    # - When using a 4-byte `asnLong`, the API response returns `0` for the
    #   legacy `asn` attribute since 4-byte ASN values exceed the maximum
    #   supported value of 2,147,483,647.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    member asn_long : ::Int64, "asnLong"

    # The maximum transmission unit (MTU), in bytes. The supported values
    # are 1500 and 8500. The default value is 1500
    member mtu : ::Int32, "mtu"

    # The authentication key for BGP configuration. This string has a
    # minimum length of 6 characters and and a maximun lenth of 80
    # characters.
    member auth_key : ::String, "authKey"

    # The IP address assigned to the Amazon interface.
    member amazon_address : ::String, "amazonAddress"

    # The IP address assigned to the customer interface.
    member customer_address : ::String, "customerAddress"

    # The address family for the BGP peer.
    member address_family : (AWS::DirectConnect::AddressFamily | ::String), "addressFamily", converter: AWS::DirectConnect::Converters::AddressFamily

    # The tags associated with the transitive virtual interface.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    # The rate limit (bandwidth allocation) to apply to the virtual
    # interface. The rate limit restricts the maximum bandwidth that the
    # virtual interface can use on the parent connection.
    member rate_limit : ::String, "rateLimit"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::NniPartnerType, NniPartnerType,
    {V1, "v1", ""},
    {V2, "v2", ""},
    {NonPartner, "nonPartner", ""},
  )

  # Contains information about the rate limiter status for a connection,
  # including the maximum number of rate limiters allowed, the number
  # currently in use, and the remaining capacity.
  class RateLimiterStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of rate limiters allowed on the connection.
    member max_allowed : ::Int32, "maxAllowed", default: 0

    # The number of rate limiters currently in use on the connection.
    member in_use : ::Int32, "inUse", default: 0

    # The number of rate limiters remaining (available) on the connection.
    member remaining : ::Int32, "remaining", default: 0

    # The total bandwidth allocated across all rate limiters on the
    # connection.
    member total_bandwidth : ::String, "totalBandwidth"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::RequestBillingMode, RequestBillingMode,
    {PayAsYouGo, "PayAsYouGo", ""},
    {FlatRateTier1, "FlatRateTier1", ""},
    {FlatRateTier2, "FlatRateTier2", ""},
    {FlatRateTier3, "FlatRateTier3", ""},
    {FlatRateTier4, "FlatRateTier4", ""},
    {FlatRateTier5, "FlatRateTier5", ""},
  )

  # Information about a resiliency group.
  class ResiliencyGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the resiliency group.
    member resiliency_group_id : ::String, "resiliencyGroupId"

    # The Amazon Resource Name (ARN) of the resiliency group.
    member resiliency_group_arn : ::String, "resiliencyGroupArn"

    # The name of the resiliency group.
    member resiliency_group_name : ::String, "resiliencyGroupName"

    # The type of the resiliency group. The valid value is `Managed`.
    member resiliency_group_type : (AWS::DirectConnect::ResiliencyGroupType | ::String), "resiliencyGroupType", converter: AWS::DirectConnect::Converters::ResiliencyGroupType

    # The ID of the Amazon Web Services account that owns the resiliency
    # group.
    member owner_account : ::String, "ownerAccount"

    # The state of the resiliency group. The valid values are `pending`,
    # `available`, `deleting`, and `deleted`.
    member state : (AWS::DirectConnect::ResiliencyGroupState | ::String), "state", converter: AWS::DirectConnect::Converters::ResiliencyGroupState

    # The tags associated with the resiliency group.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    define_shape_methods
  end

  # Information about an association between a connection and a resiliency
  # group.
  class ResiliencyGroupAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the resiliency group.
    member resiliency_group_id : ::String, "resiliencyGroupId"

    # The Amazon Resource Name (ARN) of the associated connection.
    member connection_arn : ::String, "connectionArn"

    # The state of the association. The valid values are `associating`,
    # `associated`, `disassociating`, and `disassociated`.
    member state : (AWS::DirectConnect::ResiliencyGroupAssociationState | ::String), "state", converter: AWS::DirectConnect::Converters::ResiliencyGroupAssociationState

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::ResiliencyGroupAssociationState, ResiliencyGroupAssociationState,
    {Associating, "associating", ""},
    {Associated, "associated", ""},
    {Disassociating, "disassociating", ""},
    {Disassociated, "disassociated", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::ResiliencyGroupState, ResiliencyGroupState,
    {Pending, "pending", ""},
    {Available, "available", ""},
    {Deleting, "deleting", ""},
    {Deleted, "deleted", ""},
  )

  # Summary information about a resiliency group.
  class ResiliencyGroupSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the resiliency group.
    member resiliency_group_id : ::String, "resiliencyGroupId"

    # The Amazon Resource Name (ARN) of the resiliency group.
    member resiliency_group_arn : ::String, "resiliencyGroupArn"

    # The name of the resiliency group.
    member resiliency_group_name : ::String, "resiliencyGroupName"

    # The type of the resiliency group. The valid value is `Managed`.
    member resiliency_group_type : (AWS::DirectConnect::ResiliencyGroupType | ::String), "resiliencyGroupType", converter: AWS::DirectConnect::Converters::ResiliencyGroupType

    # The ID of the Amazon Web Services account that owns the resiliency
    # group.
    member owner_account : ::String, "ownerAccount"

    # The state of the resiliency group.
    member state : (AWS::DirectConnect::ResiliencyGroupState | ::String), "state", converter: AWS::DirectConnect::Converters::ResiliencyGroupState

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::ResiliencyGroupType, ResiliencyGroupType,
    {Managed, "Managed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::ResiliencyModel, ResiliencyModel,
    {MaximumResiliency, "maximum-resiliency", ""},
    {HighResiliency, "high-resiliency", ""},
    {BasicResiliency, "basic-resiliency", ""},
  )

  # Information about a tag associated with an Direct Connect resource.
  class ResourceTag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn"

    # The tags.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    define_shape_methods
  end

  # Information about a route for a virtual interface.
  class Route
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The CIDR (prefix) of the route.
    member cidr : ::String, "cidr"

    # The direction of the route.
    #
    # The valid values are `accepted` (received from the customer network)
    # and `advertised` (advertised to the customer network).
    member route_direction : (AWS::DirectConnect::RouteDirection | ::String), "routeDirection", converter: AWS::DirectConnect::Converters::RouteDirection

    # The address family of the route.
    #
    # The valid values are `ipv4` and `ipv6`.
    member address_family : (AWS::DirectConnect::AddressFamily | ::String), "addressFamily", converter: AWS::DirectConnect::Converters::AddressFamily

    # The autonomous system (AS) path of the route.
    member as_path : ::Array(AWS::DirectConnect::AsPathSegment), "asPath"

    # The BGP communities associated with the route.
    member communities : ::Array(::String), "communities"

    # The Direct Connect endpoint that terminates the logical connection.
    # This device might be different than the device that terminates the
    # physical connection.
    member aws_logical_device_id : ::String, "awsLogicalDeviceId"

    # The time when the route was installed. The value is displayed in UTC
    # format.
    member route_installed_at : ::Time, "routeInstalledAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::RouteDirection, RouteDirection,
    {Accepted, "accepted", ""},
    {Advertised, "advertised", ""},
  )

  # Information about a route filter prefix that a customer can advertise
  # through Border Gateway Protocol (BGP) over a public virtual interface.
  class RouteFilterPrefix
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The CIDR block for the advertised route. Separate multiple routes
    # using commas. An IPv6 CIDR must use /64 or shorter.
    member cidr : ::String, "cidr"

    define_shape_methods
  end

  # The filters used to limit the routes returned by
  # ListVirtualInterfaceRoutes.
  class RouteFilters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The direction of the routes to return.
    #
    # The valid values are `accepted` (routes received from the customer
    # network) and `advertised` (routes advertised to the customer network).
    member route_direction : (AWS::DirectConnect::RouteDirection | ::String), "routeDirection", converter: AWS::DirectConnect::Converters::RouteDirection

    # The address family of the routes to return.
    #
    # The valid values are `ipv4` and `ipv6`.
    member address_family : (AWS::DirectConnect::AddressFamily | ::String), "addressFamily", converter: AWS::DirectConnect::Converters::AddressFamily

    # The CIDRs (prefixes) used to filter the routes. You can specify up to
    # 10 CIDRs.
    member cidrs : ::Array(::String), "cidrs"

    # The autonomous system (AS) numbers used to filter the routes by their
    # AS path.
    member as_path : ::Array(::Int64), "asPath"

    # The BGP communities used to filter the routes.
    member communities : ::Array(::String), "communities"

    define_shape_methods
  end

  # Information about the virtual router.
  class RouterType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The vendor for the virtual interface's router.
    member vendor : ::String, "vendor"

    # The virtual interface router platform.
    member platform : ::String, "platform"

    # The router software.
    member software : ::String, "software"

    # The template for the virtual interface's router.
    member xslt_template_name : ::String, "xsltTemplateName"

    # The MAC Security (MACsec) template for the virtual interface's router.
    member xslt_template_name_for_mac_sec : ::String, "xsltTemplateNameForMacSec"

    # Identifies the router by a combination of vendor, platform, and
    # software version. For example,
    # `CiscoSystemsInc-2900SeriesRouters-IOS124`.
    member router_type_identifier : ::String, "routerTypeIdentifier"

    define_shape_methods
  end

  class StartBgpFailoverTestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the virtual interface you want to test.
    member virtual_interface_id : ::String, "virtualInterfaceId", required: true

    # The BGP peers to place in the DOWN state.
    member bgp_peers : ::Array(::String), "bgpPeers"

    # The time in minutes that the virtual interface failover test will
    # last.
    #
    # Maximum value: 4,320 minutes (72 hours).
    #
    # Default: 180 minutes (3 hours).
    member test_duration_in_minutes : ::Int32, "testDurationInMinutes"

    define_shape_methods
  end

  class StartBgpFailoverTestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the virtual interface failover test.
    member virtual_interface_test : AWS::DirectConnect::VirtualInterfaceTestHistory, "virtualInterfaceTest"

    define_shape_methods
  end

  class StopBgpFailoverTestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the virtual interface you no longer want to test.
    member virtual_interface_id : ::String, "virtualInterfaceId", required: true

    define_shape_methods
  end

  class StopBgpFailoverTestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the virtual interface failover test.
    member virtual_interface_test : AWS::DirectConnect::VirtualInterfaceTestHistory, "virtualInterfaceTest"

    define_shape_methods
  end

  # Information about a tag.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key.
    member key : ::String, "key", required: true

    # The value.
    member value : ::String, "value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags to add.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # You have reached the limit on the number of tags that can be assigned.
  class TooManyTagsException < ServiceError
    cbor_error TooManyTagsExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tag keys of the tags to remove.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection.
    #
    # You can use DescribeConnections to retrieve the connection ID.
    member connection_id : ::String, "connectionId", required: true

    # The name of the connection.
    member connection_name : ::String, "connectionName"

    # The connection MAC Security (MACsec) encryption mode.
    #
    # The valid values are `no_encrypt`, `should_encrypt`, and
    # `must_encrypt`.
    member encryption_mode : ::String, "encryptionMode"

    define_shape_methods
  end

  class UpdateConnectionsBillingModeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IDs of the connections to update. You can specify from 1 to 200
    # connections.
    member connection_ids : ::Array(::String), "connectionIds", required: true

    # **Required.**
    # The billing mode to apply to the specified connections. The valid
    # values are `PayAsYouGo`, `FlatRateTier1`, `FlatRateTier2`,
    # `FlatRateTier3`, `FlatRateTier4`, and `FlatRateTier5`.
    member billing_mode : (AWS::DirectConnect::RequestBillingMode | ::String), "billingMode", converter: AWS::DirectConnect::Converters::RequestBillingMode, required: true

    define_shape_methods
  end

  class UpdateConnectionsBillingModeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The billing mode applied to the connections.
    member billing_mode : (AWS::DirectConnect::BillingMode | ::String), "billingMode", converter: AWS::DirectConnect::Converters::BillingMode

    # The connections with the updated billing mode.
    member connections : ::Array(AWS::DirectConnect::Connection), "connections"

    define_shape_methods
  end

  class UpdateDirectConnectGatewayAssociationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Direct Connect gateway association.
    member association_id : ::String, "associationId"

    # The Amazon VPC prefixes to advertise to the Direct Connect gateway.
    member add_allowed_prefixes_to_direct_connect_gateway : ::Array(AWS::DirectConnect::RouteFilterPrefix), "addAllowedPrefixesToDirectConnectGateway"

    # The Amazon VPC prefixes to no longer advertise to the Direct Connect
    # gateway.
    member remove_allowed_prefixes_to_direct_connect_gateway : ::Array(AWS::DirectConnect::RouteFilterPrefix), "removeAllowedPrefixesToDirectConnectGateway"

    define_shape_methods
  end

  class UpdateDirectConnectGatewayAssociationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about an association between a Direct Connect gateway and
    # a virtual private gateway or transit gateway.
    member direct_connect_gateway_association : AWS::DirectConnect::DirectConnectGatewayAssociation, "directConnectGatewayAssociation"

    define_shape_methods
  end

  class UpdateDirectConnectGatewayRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Direct Connect gateway to update.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId", required: true

    # **Required.**
    # The new name for the Direct Connect gateway.
    member new_direct_connect_gateway_name : ::String, "newDirectConnectGatewayName", required: true

    define_shape_methods
  end

  class UpdateDirectConnectGatewayResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Informaiton about a Direct Connect gateway, which enables you to
    # connect virtual interfaces and virtual private gateways or transit
    # gateways.
    member direct_connect_gateway : AWS::DirectConnect::DirectConnectGateway, "directConnectGateway"

    define_shape_methods
  end

  class UpdateLagRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the LAG.
    member lag_id : ::String, "lagId", required: true

    # The name of the LAG.
    member lag_name : ::String, "lagName"

    # The minimum number of physical connections that must be operational
    # for the LAG itself to be operational.
    member minimum_links : ::Int32, "minimumLinks"

    # The LAG MAC Security (MACsec) encryption mode.
    #
    # Amazon Web Services applies the value to all connections which are
    # part of the LAG.
    member encryption_mode : ::String, "encryptionMode"

    define_shape_methods
  end

  class UpdateResiliencyGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the resiliency group.
    member resiliency_group_id : ::String, "resiliencyGroupId", required: true

    # **Required.**
    # The new name of the resiliency group.
    member resiliency_group_name : ::String, "resiliencyGroupName", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class UpdateResiliencyGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the resiliency group.
    member resiliency_group : AWS::DirectConnect::ResiliencyGroup, "resiliencyGroup"

    define_shape_methods
  end

  class UpdateVirtualInterfaceAttributesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the virtual private interface.
    member virtual_interface_id : ::String, "virtualInterfaceId", required: true

    # The maximum transmission unit (MTU), in bytes. The supported values
    # are 1500 and 8500. The default value is 1500.
    member mtu : ::Int32, "mtu"

    # Indicates whether to enable or disable SiteLink.
    member enable_site_link : ::Bool, "enableSiteLink"

    # The name of the virtual private interface.
    member virtual_interface_name : ::String, "virtualInterfaceName"

    # The number of inbound IPv4 route prefixes to allocate to the virtual
    # interface. Not applicable to public virtual interfaces.
    member prefix_pool_allocated_count_ipv4 : ::Int32, "prefixPoolAllocatedCountIpv4"

    # The number of inbound IPv6 route prefixes to allocate to the virtual
    # interface. Not applicable to public virtual interfaces.
    member prefix_pool_allocated_count_ipv6 : ::Int32, "prefixPoolAllocatedCountIpv6"

    # The rate limit (bandwidth allocation) to apply to the virtual
    # interface. Use this to update the bandwidth allocation on an existing
    # virtual interface.
    member rate_limit : ::String, "rateLimit"

    define_shape_methods
  end

  # Information about a virtual private gateway for a private virtual
  # interface.
  class VirtualGateway
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the virtual private gateway.
    member virtual_gateway_id : ::String, "virtualGatewayId"

    # The state of the virtual private gateway. The following are the
    # possible values:
    #
    # - `pending`: Initial state after creating the virtual private gateway.
    # - `available`: Ready for use by a private virtual interface.
    # - `deleting`: Initial state after deleting the virtual private
    #   gateway.
    # - `deleted`: The virtual private gateway is deleted. The private
    #   virtual interface is unable to send traffic over this gateway.
    member virtual_gateway_state : ::String, "virtualGatewayState"

    define_shape_methods
  end

  class VirtualGateways
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The virtual private gateways.
    member virtual_gateways : ::Array(AWS::DirectConnect::VirtualGateway), "virtualGateways"

    define_shape_methods
  end

  # Information about a virtual interface.
  class VirtualInterface
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Amazon Web Services account that owns the virtual
    # interface.
    member owner_account : ::String, "ownerAccount"

    # The ID of the virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId"

    # The location of the connection.
    member location : ::String, "location"

    # The ID of the connection.
    member connection_id : ::String, "connectionId"

    # The type of virtual interface. The possible values are `private`,
    # `public` and `transit`.
    member virtual_interface_type : ::String, "virtualInterfaceType"

    # The name of the virtual interface assigned by the customer network.
    # The name has a maximum of 100 characters. The following are valid
    # characters: a-z, 0-9 and a hyphen (-).
    member virtual_interface_name : ::String, "virtualInterfaceName"

    # The ID of the VLAN.
    member vlan : ::Int32, "vlan", default: 0

    # The autonomous system number (ASN). The valid range is from 1 to
    # 2147483646 for Border Gateway Protocol (BGP) configuration. If you
    # provide a number greater than the maximum, an error is returned. Use
    # `asnLong` instead.
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    # - If you enter a 4-byte ASN for the `asn` parameter, the API returns
    #   an error.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    member asn : ::Int32, "asn", default: 0

    # The long ASN for the virtual interface. The valid range is from 1 to
    # 4294967294 for BGP configuration.
    #
    # Note the following limitations when using `asnLong`:
    #
    # - You can use `asnLong` or `asn`, but not both. We recommend using
    #   `asnLong` as it supports a greater pool of numbers.
    # - `asnLong` accepts any valid ASN value, regardless if it's 2-byte or
    #   4-byte.
    # - When using a 4-byte `asnLong`, the API response returns `0` for the
    #   legacy `asn` attribute since 4-byte ASN values exceed the maximum
    #   supported value of 2,147,483,647.
    # - If you are using a 2-byte ASN, the API response will include the
    #   2-byte value for both the `asn` and `asnLong` fields.
    # - If you provide a value in the same API call for both `asn` and
    #   `asnLong`, the API will only accept the value for `asnLong`.
    member asn_long : ::Int64, "asnLong"

    # The autonomous system number (AS) for the Amazon side of the
    # connection.
    member amazon_side_asn : ::Int64, "amazonSideAsn"

    # The authentication key for BGP configuration. This string has a
    # minimum length of 6 characters and and a maximun lenth of 80
    # characters.
    member auth_key : ::String, "authKey"

    # The IP address assigned to the Amazon interface.
    member amazon_address : ::String, "amazonAddress"

    # The IP address assigned to the customer interface.
    member customer_address : ::String, "customerAddress"

    # The address family for the BGP peer.
    member address_family : (AWS::DirectConnect::AddressFamily | ::String), "addressFamily", converter: AWS::DirectConnect::Converters::AddressFamily

    # The state of the virtual interface. The following are the possible
    # values:
    #
    # - `confirming`: The creation of the virtual interface is pending
    #   confirmation from the virtual interface owner. If the owner of the
    #   virtual interface is different from the owner of the connection on
    #   which it is provisioned, then the virtual interface will remain in
    #   this state until it is confirmed by the virtual interface owner.
    # - `verifying`: This state only applies to public virtual interfaces.
    #   Each public virtual interface needs validation before the virtual
    #   interface can be created.
    # - `pending`: A virtual interface is in this state from the time that
    #   it is created until the virtual interface is ready to forward
    #   traffic.
    # - `available`: A virtual interface that is able to forward traffic.
    # - `down`: A virtual interface that is BGP down.
    # - `testing`: A virtual interface is in this state immediately after
    #   calling StartBgpFailoverTest and remains in this state during the
    #   duration of the test.
    # - `deleting`: A virtual interface is in this state immediately after
    #   calling DeleteVirtualInterface until it can no longer forward
    #   traffic.
    # - `deleted`: A virtual interface that cannot forward traffic.
    # - `rejected`: The virtual interface owner has declined creation of the
    #   virtual interface. If a virtual interface in the `Confirming` state
    #   is deleted by the virtual interface owner, the virtual interface
    #   enters the `Rejected` state.
    # - `unknown`: The state of the virtual interface is not available.
    member virtual_interface_state : (AWS::DirectConnect::VirtualInterfaceState | ::String), "virtualInterfaceState", converter: AWS::DirectConnect::Converters::VirtualInterfaceState

    # The customer router configuration.
    member customer_router_config : ::String, "customerRouterConfig"

    # The maximum transmission unit (MTU), in bytes. The supported values
    # are 1500 and 8500. The default value is 1500
    member mtu : ::Int32, "mtu"

    # Indicates whether jumbo frames are supported.
    member jumbo_frame_capable : ::Bool, "jumboFrameCapable"

    # The ID of the virtual private gateway. Applies only to private virtual
    # interfaces.
    member virtual_gateway_id : ::String, "virtualGatewayId"

    # The ID of the Direct Connect gateway.
    member direct_connect_gateway_id : ::String, "directConnectGatewayId"

    # The routes to be advertised to the Amazon Web Services network in this
    # Region. Applies to public virtual interfaces.
    member route_filter_prefixes : ::Array(AWS::DirectConnect::RouteFilterPrefix), "routeFilterPrefixes"

    # The BGP peers configured on this virtual interface.
    member bgp_peers : ::Array(AWS::DirectConnect::BGPPeer), "bgpPeers"

    # The Amazon Web Services Region where the virtual interface is located.
    member region : ::String, "region"

    # The Direct Connect endpoint that terminates the physical connection.
    member aws_device_v2 : ::String, "awsDeviceV2"

    # The Direct Connect endpoint that terminates the logical connection.
    # This device might be different than the device that terminates the
    # physical connection.
    member aws_logical_device_id : ::String, "awsLogicalDeviceId"

    # The tags associated with the virtual interface.
    member tags : ::Array(AWS::DirectConnect::Tag), "tags"

    # Indicates whether SiteLink is enabled.
    member site_link_enabled : ::Bool, "siteLinkEnabled"

    # The number of inbound IPv4 route prefixes allocated to the virtual
    # interface. Not applicable to public virtual interfaces.
    member prefix_pool_allocated_count_ipv4 : ::Int32, "prefixPoolAllocatedCountIpv4"

    # The number of inbound IPv6 route prefixes allocated to the virtual
    # interface. Not applicable to public virtual interfaces.
    member prefix_pool_allocated_count_ipv6 : ::Int32, "prefixPoolAllocatedCountIpv6"

    # The rate limit (bandwidth allocation) applied to the virtual
    # interface. The value must be one of the supported bandwidth values and
    # cannot exceed the bandwidth of the parent connection or LAG. Supported
    # values: `50Mbps`, `100Mbps`, `200Mbps`, `300Mbps`, `400Mbps`,
    # `500Mbps`, `600Mbps`, `700Mbps`, `800Mbps`, `900Mbps`, `1Gbps`,
    # `1.2Gbps`, `1.5Gbps`, `1.8Gbps`, `2Gbps`, `2.1Gbps`, `2.4Gbps`,
    # `2.7Gbps`, `3Gbps`, `3.2Gbps`, `3.6Gbps`, `4Gbps`, `5Gbps`, `6Gbps`,
    # `7Gbps`, `8Gbps`, `9Gbps`, `10Gbps`, `12Gbps`, `15Gbps`, `18Gbps`,
    # `20Gbps`, `21Gbps`, `24Gbps`, `27Gbps`, `30Gbps`, `32Gbps`, `36Gbps`,
    # `40Gbps`, `50Gbps`, `60Gbps`, `70Gbps`, `80Gbps`, `100Gbps`,
    # `120Gbps`, `150Gbps`, `180Gbps`, `200Gbps`, `210Gbps`, `240Gbps`,
    # `270Gbps`, `300Gbps`, `320Gbps`, `360Gbps`, `400Gbps`, `450Gbps`,
    # `480Gbps`, `500Gbps`, `540Gbps`, `600Gbps`, `700Gbps`, `800Gbps`,
    # `900Gbps`, `1Tbps`, `1.1Tbps`, `1.2Tbps`, `1.3Tbps`, `1.4Tbps`,
    # `1.5Tbps`, `1.6Tbps`.
    member rate_limit : ::String, "rateLimit"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectConnect::VirtualInterfaceState, VirtualInterfaceState,
    {Confirming, "confirming", ""},
    {Verifying, "verifying", ""},
    {Pending, "pending", ""},
    {Available, "available", ""},
    {Down, "down", ""},
    {Testing, "testing", ""},
    {Deleting, "deleting", ""},
    {Deleted, "deleted", ""},
    {Rejected, "rejected", ""},
    {Unknown, "unknown", ""},
  )

  # Information about the virtual interface failover test.
  class VirtualInterfaceTestHistory
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the virtual interface failover test.
    member test_id : ::String, "testId"

    # The ID of the tested virtual interface.
    member virtual_interface_id : ::String, "virtualInterfaceId"

    # The BGP peers that were put in the DOWN state as part of the virtual
    # interface failover test.
    member bgp_peers : ::Array(::String), "bgpPeers"

    # The status of the virtual interface failover test.
    member status : ::String, "status"

    # The owner ID of the tested virtual interface.
    member owner_account : ::String, "ownerAccount"

    # The time that the virtual interface failover test ran in minutes.
    member test_duration_in_minutes : ::Int32, "testDurationInMinutes"

    # The time that the virtual interface moves to the DOWN state.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the virtual interface moves out of the DOWN state.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class VirtualInterfaces
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The virtual interfaces
    member virtual_interfaces : ::Array(AWS::DirectConnect::VirtualInterface), "virtualInterfaces"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end
end
