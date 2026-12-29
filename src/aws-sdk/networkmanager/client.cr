require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::NetworkManager
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("networkmanager", config, sdk_id: "NetworkManager")
    end

    # Accepts a core network attachment request.
    #
    # Once the attachment request is accepted by a core network owner, the
    # attachment is created and connected to a core network.
    rest_operation accept_attachment, "AcceptAttachment", ::AWS::NetworkManager::AcceptAttachmentRequest, ::AWS::NetworkManager::AcceptAttachmentResponse, "POST", "/attachments/{AttachmentId}/accept", path_shape: "AcceptAttachmentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a core network Connect peer with a device and optionally,
    # with a link.
    #
    # If you specify a link, it must be associated with the specified
    # device. You can only associate core network Connect peers that have
    # been created on a core network Connect attachment on a core network.
    rest_operation associate_connect_peer, "AssociateConnectPeer", ::AWS::NetworkManager::AssociateConnectPeerRequest, ::AWS::NetworkManager::AssociateConnectPeerResponse, "POST", "/global-networks/{GlobalNetworkId}/connect-peer-associations", path_shape: "AssociateConnectPeerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Associates a transit gateway with a context store. The transit gateway
    # must be registered with the global network of the context store, and
    # can't be associated with more than one context store. The context
    # store must be in the `AVAILABLE` state.
    #
    # The association is in the `ASSOCIATING` state when it's created, and
    # changes to `ASSOCIATED` when it's complete.
    rest_operation associate_context_store, "AssociateContextStore", ::AWS::NetworkManager::AssociateContextStoreRequest, ::AWS::NetworkManager::AssociateContextStoreResponse, "POST", "/context-stores/{ContextStoreId}/associations", path_shape: "AssociateContextStoreRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a customer gateway with a device and optionally, with a
    # link. If you specify a link, it must be associated with the specified
    # device.
    #
    # You can only associate customer gateways that are connected to a VPN
    # attachment on a transit gateway or core network registered in your
    # global network. When you register a transit gateway or core network,
    # customer gateways that are connected to the transit gateway are
    # automatically included in the global network. To list customer
    # gateways that are connected to a transit gateway, use the
    # [DescribeVpnConnections](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeVpnConnections.html)
    # EC2 API and filter by `transit-gateway-id`.
    #
    # You cannot associate a customer gateway with more than one device and
    # link.
    rest_operation associate_customer_gateway, "AssociateCustomerGateway", ::AWS::NetworkManager::AssociateCustomerGatewayRequest, ::AWS::NetworkManager::AssociateCustomerGatewayResponse, "POST", "/global-networks/{GlobalNetworkId}/customer-gateway-associations", path_shape: "AssociateCustomerGatewayRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Associates a link to a device. A device can be associated to multiple
    # links and a link can be associated to multiple devices. The device and
    # link must be in the same global network and the same site.
    rest_operation associate_link, "AssociateLink", ::AWS::NetworkManager::AssociateLinkRequest, ::AWS::NetworkManager::AssociateLinkResponse, "POST", "/global-networks/{GlobalNetworkId}/link-associations", path_shape: "AssociateLinkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Associates an AWS account with a network scope as a principal. The
    # network scope must be in the `AVAILABLE` state, and the account can't
    # already be a principal of the network scope in any state. To associate
    # a principal again, disassociate it and wait until
    # `ListNetworkScopePrincipals` no longer returns it. The principal is
    # returned in a transitional state. To track it, call
    # `ListNetworkScopePrincipals`. An association becomes `ASSOCIATED` or
    # `FAILED`. A disassociated principal is removed and is no longer
    # returned.
    rest_operation associate_network_scope_principal, "AssociateNetworkScopePrincipal", ::AWS::NetworkManager::AssociateNetworkScopePrincipalRequest, ::AWS::NetworkManager::AssociateNetworkScopePrincipalResponse, "POST", "/network-scopes/{NetworkScopeId}/principals", path_shape: "AssociateNetworkScopePrincipalRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::NetworkManager::Client::EndpointParams.new(network_agent_regional: true)

    # Associates a transit gateway Connect peer with a device, and
    # optionally, with a link. If you specify a link, it must be associated
    # with the specified device.
    #
    # You can only associate transit gateway Connect peers that have been
    # created on a transit gateway that's registered in your global network.
    #
    # You cannot associate a transit gateway Connect peer with more than one
    # device and link.
    rest_operation associate_transit_gateway_connect_peer, "AssociateTransitGatewayConnectPeer", ::AWS::NetworkManager::AssociateTransitGatewayConnectPeerRequest, ::AWS::NetworkManager::AssociateTransitGatewayConnectPeerResponse, "POST", "/global-networks/{GlobalNetworkId}/transit-gateway-connect-peer-associations", path_shape: "AssociateTransitGatewayConnectPeerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a core network Connect attachment from a specified core
    # network attachment.
    #
    # A core network Connect attachment is a GRE-based tunnel attachment
    # that you can use to establish a connection between a core network and
    # an appliance. A core network Connect attachment uses an existing VPC
    # attachment as the underlying transport mechanism.
    rest_operation create_connect_attachment, "CreateConnectAttachment", ::AWS::NetworkManager::CreateConnectAttachmentRequest, ::AWS::NetworkManager::CreateConnectAttachmentResponse, "POST", "/connect-attachments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a connection between two devices. The devices can be a
    # physical or virtual appliance that connects to a third-party appliance
    # in a VPC, or a physical appliance that connects to another physical
    # appliance in an on-premises network.
    rest_operation create_connection, "CreateConnection", ::AWS::NetworkManager::CreateConnectionRequest, ::AWS::NetworkManager::CreateConnectionResponse, "POST", "/global-networks/{GlobalNetworkId}/connections", path_shape: "CreateConnectionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a core network Connect peer for a specified core network
    # connect attachment between a core network and an appliance. The peer
    # address and transit gateway address must be the same IP address family
    # (IPv4 or IPv6).
    rest_operation create_connect_peer, "CreateConnectPeer", ::AWS::NetworkManager::CreateConnectPeerRequest, ::AWS::NetworkManager::CreateConnectPeerResponse, "POST", "/connect-peers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a context store in a global network. A context store maintains
    # context entries, such as security groups, subnets, and attachments,
    # for the resources connected to the transit gateways that you associate
    # with it.
    #
    # The context store is in the `PENDING` state when it's created, and
    # changes to `AVAILABLE` when it's ready to use.
    rest_operation create_context_store, "CreateContextStore", ::AWS::NetworkManager::CreateContextStoreRequest, ::AWS::NetworkManager::CreateContextStoreResponse, "POST", "/global-networks/{GlobalNetworkId}/context-stores", path_shape: "CreateContextStoreRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a core network as part of your global network, and optionally,
    # with a core network policy.
    rest_operation create_core_network, "CreateCoreNetwork", ::AWS::NetworkManager::CreateCoreNetworkRequest, ::AWS::NetworkManager::CreateCoreNetworkResponse, "POST", "/core-networks",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, CoreNetworkPolicyException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates an association between a core network and a prefix list for
    # routing control.
    rest_operation create_core_network_prefix_list_association, "CreateCoreNetworkPrefixListAssociation", ::AWS::NetworkManager::CreateCoreNetworkPrefixListAssociationRequest, ::AWS::NetworkManager::CreateCoreNetworkPrefixListAssociationResponse, "POST", "/prefix-list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new device in a global network. If you specify both a site
    # ID and a location, the location of the site is used for visualization
    # in the Network Manager console.
    rest_operation create_device, "CreateDevice", ::AWS::NetworkManager::CreateDeviceRequest, ::AWS::NetworkManager::CreateDeviceResponse, "POST", "/global-networks/{GlobalNetworkId}/devices", path_shape: "CreateDeviceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates an Amazon Web Services Direct Connect gateway attachment
    rest_operation create_direct_connect_gateway_attachment, "CreateDirectConnectGatewayAttachment", ::AWS::NetworkManager::CreateDirectConnectGatewayAttachmentRequest, ::AWS::NetworkManager::CreateDirectConnectGatewayAttachmentResponse, "POST", "/direct-connect-gateway-attachments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new, empty global network.
    rest_operation create_global_network, "CreateGlobalNetwork", ::AWS::NetworkManager::CreateGlobalNetworkRequest, ::AWS::NetworkManager::CreateGlobalNetworkResponse, "POST", "/global-networks",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a new link for a specified site.
    rest_operation create_link, "CreateLink", ::AWS::NetworkManager::CreateLinkRequest, ::AWS::NetworkManager::CreateLinkResponse, "POST", "/global-networks/{GlobalNetworkId}/links", path_shape: "CreateLinkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a network scope for AWS Ops Agent for networking. A network
    # scope defines the AWS accounts and Regions that AWS Ops Agent for
    # networking analyzes.
    #
    # The network scope starts in the `PENDING` state and moves to
    # `AVAILABLE` when it's ready, or to `FAILED` if a prerequisite is
    # missing. To associate accounts with it, call
    # `AssociateNetworkScopePrincipal`.
    rest_operation create_network_scope, "CreateNetworkScope", ::AWS::NetworkManager::CreateNetworkScopeRequest, ::AWS::NetworkManager::CreateNetworkScopeResponse, "POST", "/network-scopes",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::NetworkManager::Client::EndpointParams.new(network_agent_regional: true),
      idempotency_token: true

    # Creates a new site in a global network.
    rest_operation create_site, "CreateSite", ::AWS::NetworkManager::CreateSiteRequest, ::AWS::NetworkManager::CreateSiteResponse, "POST", "/global-networks/{GlobalNetworkId}/sites", path_shape: "CreateSiteRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates an Amazon Web Services site-to-site VPN attachment on an edge
    # location of a core network.
    rest_operation create_site_to_site_vpn_attachment, "CreateSiteToSiteVpnAttachment", ::AWS::NetworkManager::CreateSiteToSiteVpnAttachmentRequest, ::AWS::NetworkManager::CreateSiteToSiteVpnAttachmentResponse, "POST", "/site-to-site-vpn-attachments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates an Amazon VPC SSE connect (SSE connect). An SSE connect sends
    # traffic from your Amazon Web Services Transit Gateway or Amazon Web
    # Services Cloud WAN network through a third-party Security Service Edge
    # (SSE) provider for inspection, policy enforcement, and internet
    # egress.
    #
    # You can create one SSE connect for each SSE provider in your account.
    # The SSE provider must be available in each Amazon Web Services Region
    # that you specify. To find these Regions, use ListSSERegions.
    rest_operation create_sse_connect, "CreateSseConnect", ::AWS::NetworkManager::CreateSseConnectRequest, ::AWS::NetworkManager::CreateSseConnectResponse, "POST", "/sse-connects",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DryRunOperation, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates an attachment between an SSE connect and a Cloud WAN core
    # network. A core network uses a single attachment to an SSE connect for
    # all Regions, so you don't specify an edge location. The SSE connect
    # must be in the `AVAILABLE` state.
    #
    # The attachment propagates default routes (`0.0.0.0/0` and `::/0`)
    # toward your core network. To send traffic to the SSE provider, place
    # the attachment in a network function group and use a `send-to` segment
    # action in your core network policy.
    rest_operation create_sse_connect_attachment, "CreateSseConnectAttachment", ::AWS::NetworkManager::CreateSseConnectAttachmentRequest, ::AWS::NetworkManager::CreateSseConnectAttachmentResponse, "POST", "/sse-connect-attachments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates an attachment between an SSE connect and a transit gateway.
    # The attachment is in the Region of the transit gateway, which doesn't
    # need to be one of the Regions of the SSE connect. The SSE connect must
    # be in the `AVAILABLE` state.
    #
    # If another account owns the transit gateway, the attachment is in the
    # `PENDING_ATTACHMENT_ACCEPTANCE` state until the transit gateway owner
    # accepts it. You can't change the transit gateway of an attachment.
    rest_operation create_sse_connect_transit_gateway_attachment, "CreateSseConnectTransitGatewayAttachment", ::AWS::NetworkManager::CreateSseConnectTransitGatewayAttachmentRequest, ::AWS::NetworkManager::CreateSseConnectTransitGatewayAttachmentResponse, "POST", "/sse-connect-tgw-attachments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DryRunOperation, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a transit gateway peering connection.
    rest_operation create_transit_gateway_peering, "CreateTransitGatewayPeering", ::AWS::NetworkManager::CreateTransitGatewayPeeringRequest, ::AWS::NetworkManager::CreateTransitGatewayPeeringResponse, "POST", "/transit-gateway-peerings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a transit gateway route table attachment.
    rest_operation create_transit_gateway_route_table_attachment, "CreateTransitGatewayRouteTableAttachment", ::AWS::NetworkManager::CreateTransitGatewayRouteTableAttachmentRequest, ::AWS::NetworkManager::CreateTransitGatewayRouteTableAttachmentResponse, "POST", "/transit-gateway-route-table-attachments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a VPC attachment on an edge location of a core network.
    rest_operation create_vpc_attachment, "CreateVpcAttachment", ::AWS::NetworkManager::CreateVpcAttachmentRequest, ::AWS::NetworkManager::CreateVpcAttachmentResponse, "POST", "/vpc-attachments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes an attachment. Supports all attachment types.
    rest_operation delete_attachment, "DeleteAttachment", ::AWS::NetworkManager::DeleteAttachmentRequest, ::AWS::NetworkManager::DeleteAttachmentResponse, "DELETE", "/attachments/{AttachmentId}", path_shape: "DeleteAttachmentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the specified connection in your global network.
    rest_operation delete_connection, "DeleteConnection", ::AWS::NetworkManager::DeleteConnectionRequest, ::AWS::NetworkManager::DeleteConnectionResponse, "DELETE", "/global-networks/{GlobalNetworkId}/connections/{ConnectionId}", path_shape: "DeleteConnectionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a Connect peer.
    rest_operation delete_connect_peer, "DeleteConnectPeer", ::AWS::NetworkManager::DeleteConnectPeerRequest, ::AWS::NetworkManager::DeleteConnectPeerResponse, "DELETE", "/connect-peers/{ConnectPeerId}", path_shape: "DeleteConnectPeerRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a context store. The context store must be in the `AVAILABLE`
    # state. You must disassociate all transit gateways from the context
    # store before you can delete it.
    rest_operation delete_context_store, "DeleteContextStore", ::AWS::NetworkManager::DeleteContextStoreRequest, ::AWS::NetworkManager::DeleteContextStoreResponse, "DELETE", "/context-stores/{ContextStoreId}", path_shape: "DeleteContextStoreRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a core network along with all core network policies. This can
    # only be done if there are no attachments on a core network.
    rest_operation delete_core_network, "DeleteCoreNetwork", ::AWS::NetworkManager::DeleteCoreNetworkRequest, ::AWS::NetworkManager::DeleteCoreNetworkResponse, "DELETE", "/core-networks/{CoreNetworkId}", path_shape: "DeleteCoreNetworkRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a policy version from a core network. You can't delete the
    # current LIVE policy.
    rest_operation delete_core_network_policy_version, "DeleteCoreNetworkPolicyVersion", ::AWS::NetworkManager::DeleteCoreNetworkPolicyVersionRequest, ::AWS::NetworkManager::DeleteCoreNetworkPolicyVersionResponse, "DELETE", "/core-networks/{CoreNetworkId}/core-network-policy-versions/{PolicyVersionId}", path_shape: "DeleteCoreNetworkPolicyVersionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an association between a core network and a prefix list.
    rest_operation delete_core_network_prefix_list_association, "DeleteCoreNetworkPrefixListAssociation", ::AWS::NetworkManager::DeleteCoreNetworkPrefixListAssociationRequest, ::AWS::NetworkManager::DeleteCoreNetworkPrefixListAssociationResponse, "DELETE", "/prefix-list/{PrefixListArn}/core-network/{CoreNetworkId}", path_shape: "DeleteCoreNetworkPrefixListAssociationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes an existing device. You must first disassociate the device
    # from any links and customer gateways.
    rest_operation delete_device, "DeleteDevice", ::AWS::NetworkManager::DeleteDeviceRequest, ::AWS::NetworkManager::DeleteDeviceResponse, "DELETE", "/global-networks/{GlobalNetworkId}/devices/{DeviceId}", path_shape: "DeleteDeviceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes an existing global network. You must first delete all global
    # network objects (devices, links, and sites), deregister all transit
    # gateways, and delete any core networks.
    rest_operation delete_global_network, "DeleteGlobalNetwork", ::AWS::NetworkManager::DeleteGlobalNetworkRequest, ::AWS::NetworkManager::DeleteGlobalNetworkResponse, "DELETE", "/global-networks/{GlobalNetworkId}", path_shape: "DeleteGlobalNetworkRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an existing link. You must first disassociate the link from
    # any devices and customer gateways.
    rest_operation delete_link, "DeleteLink", ::AWS::NetworkManager::DeleteLinkRequest, ::AWS::NetworkManager::DeleteLinkResponse, "DELETE", "/global-networks/{GlobalNetworkId}/links/{LinkId}", path_shape: "DeleteLinkRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a network scope. You can delete a network scope that is in the
    # `AVAILABLE`, `UPDATING`, or `FAILED` state. The response returns the
    # network scope in the `DELETING` state. `GetNetworkScope` and
    # `ListNetworkScopes` return the network scope while it's being deleted
    # and for 2 hours after it's deleted. This operation is idempotent: if
    # the network scope is already `DELETING`, or it became `DELETED` less
    # than 2 hours ago, the operation returns it unchanged. After that, the
    # operation returns `ResourceNotFoundException`.
    rest_operation delete_network_scope, "DeleteNetworkScope", ::AWS::NetworkManager::DeleteNetworkScopeRequest, ::AWS::NetworkManager::DeleteNetworkScopeResponse, "DELETE", "/network-scopes/{NetworkScopeId}", path_shape: "DeleteNetworkScopeRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::NetworkManager::Client::EndpointParams.new(network_agent_regional: true)

    # Deletes an existing peering connection.
    rest_operation delete_peering, "DeletePeering", ::AWS::NetworkManager::DeletePeeringRequest, ::AWS::NetworkManager::DeletePeeringResponse, "DELETE", "/peerings/{PeeringId}", path_shape: "DeletePeeringRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a resource policy for the specified resource. This revokes the
    # access of the principals specified in the resource policy.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::NetworkManager::DeleteResourcePolicyRequest, ::AWS::NetworkManager::DeleteResourcePolicyResponse, "DELETE", "/resource-policy/{ResourceArn}", path_shape: "DeleteResourcePolicyRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes an existing site. The site cannot be associated with any
    # device or link.
    rest_operation delete_site, "DeleteSite", ::AWS::NetworkManager::DeleteSiteRequest, ::AWS::NetworkManager::DeleteSiteResponse, "DELETE", "/global-networks/{GlobalNetworkId}/sites/{SiteId}", path_shape: "DeleteSiteRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes an SSE connect. You must delete all attachments of the SSE
    # connect before you delete it. Deleting an SSE connect doesn't cancel
    # your subscription with the SSE provider.
    rest_operation delete_sse_connect, "DeleteSseConnect", ::AWS::NetworkManager::DeleteSseConnectRequest, ::AWS::NetworkManager::DeleteSseConnectResponse, "DELETE", "/sse-connects/{SseConnectId}", path_shape: "DeleteSseConnectRequest",
      errors: [AccessDeniedException, ConflictException, DryRunOperation, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an SSE connect transit gateway attachment. Before you delete
    # the attachment, update the transit gateway route tables that direct
    # traffic to it.
    rest_operation delete_sse_connect_transit_gateway_attachment, "DeleteSseConnectTransitGatewayAttachment", ::AWS::NetworkManager::DeleteSseConnectTransitGatewayAttachmentRequest, ::AWS::NetworkManager::DeleteSseConnectTransitGatewayAttachmentResponse, "DELETE", "/sse-connect-tgw-attachments/{SseConnectTransitGatewayAttachmentId}", path_shape: "DeleteSseConnectTransitGatewayAttachmentRequest",
      errors: [AccessDeniedException, ConflictException, DryRunOperation, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deregisters a transit gateway from your global network. This action
    # does not delete your transit gateway, or modify any of its
    # attachments. This action removes any customer gateway associations.
    rest_operation deregister_transit_gateway, "DeregisterTransitGateway", ::AWS::NetworkManager::DeregisterTransitGatewayRequest, ::AWS::NetworkManager::DeregisterTransitGatewayResponse, "DELETE", "/global-networks/{GlobalNetworkId}/transit-gateway-registrations/{TransitGatewayArn}", path_shape: "DeregisterTransitGatewayRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes one or more global networks. By default, all global networks
    # are described. To describe the objects in your global network, you
    # must use the appropriate `Get*` action. For example, to list the
    # transit gateways in your global network, use
    # GetTransitGatewayRegistrations.
    rest_operation describe_global_networks, "DescribeGlobalNetworks", ::AWS::NetworkManager::DescribeGlobalNetworksRequest, ::AWS::NetworkManager::DescribeGlobalNetworksResponse, "GET", "/global-networks",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates a core network Connect peer from a device and a link.
    rest_operation disassociate_connect_peer, "DisassociateConnectPeer", ::AWS::NetworkManager::DisassociateConnectPeerRequest, ::AWS::NetworkManager::DisassociateConnectPeerResponse, "DELETE", "/global-networks/{GlobalNetworkId}/connect-peer-associations/{ConnectPeerId}", path_shape: "DisassociateConnectPeerRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates a transit gateway from a context store. The association
    # must be in the `ASSOCIATED` or `FAILED` state. The association stays
    # in the `DISASSOCIATING` state until the disassociation completes.
    rest_operation disassociate_context_store, "DisassociateContextStore", ::AWS::NetworkManager::DisassociateContextStoreRequest, ::AWS::NetworkManager::DisassociateContextStoreResponse, "DELETE", "/context-stores/{ContextStoreId}/associations/{TransitGatewayArn}", path_shape: "DisassociateContextStoreRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates a customer gateway from a device and a link.
    rest_operation disassociate_customer_gateway, "DisassociateCustomerGateway", ::AWS::NetworkManager::DisassociateCustomerGatewayRequest, ::AWS::NetworkManager::DisassociateCustomerGatewayResponse, "DELETE", "/global-networks/{GlobalNetworkId}/customer-gateway-associations/{CustomerGatewayArn}", path_shape: "DisassociateCustomerGatewayRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates an existing device from a link. You must first
    # disassociate any customer gateways that are associated with the link.
    rest_operation disassociate_link, "DisassociateLink", ::AWS::NetworkManager::DisassociateLinkRequest, ::AWS::NetworkManager::DisassociateLinkResponse, "DELETE", "/global-networks/{GlobalNetworkId}/link-associations", path_shape: "DisassociateLinkRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates a principal from a network scope. The network scope must
    # be in the `AVAILABLE` state. This operation is idempotent: if the
    # principal is already `DISASSOCIATING`, the operation returns it
    # unchanged. When the removal is complete, the principal is deleted, and
    # later requests return `ResourceNotFoundException`. The principal is
    # returned in a transitional state. To track it, call
    # `ListNetworkScopePrincipals`. An association becomes `ASSOCIATED` or
    # `FAILED`. A disassociated principal is removed and is no longer
    # returned.
    rest_operation disassociate_network_scope_principal, "DisassociateNetworkScopePrincipal", ::AWS::NetworkManager::DisassociateNetworkScopePrincipalRequest, ::AWS::NetworkManager::DisassociateNetworkScopePrincipalResponse, "DELETE", "/network-scopes/{NetworkScopeId}/principals/{Principal}", path_shape: "DisassociateNetworkScopePrincipalRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::NetworkManager::Client::EndpointParams.new(network_agent_regional: true)

    # Disassociates a transit gateway Connect peer from a device and link.
    rest_operation disassociate_transit_gateway_connect_peer, "DisassociateTransitGatewayConnectPeer", ::AWS::NetworkManager::DisassociateTransitGatewayConnectPeerRequest, ::AWS::NetworkManager::DisassociateTransitGatewayConnectPeerResponse, "DELETE", "/global-networks/{GlobalNetworkId}/transit-gateway-connect-peer-associations/{TransitGatewayConnectPeerArn}", path_shape: "DisassociateTransitGatewayConnectPeerRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Executes a change set on your core network. Deploys changes globally
    # based on the policy submitted..
    rest_operation execute_core_network_change_set, "ExecuteCoreNetworkChangeSet", ::AWS::NetworkManager::ExecuteCoreNetworkChangeSetRequest, ::AWS::NetworkManager::ExecuteCoreNetworkChangeSetResponse, "POST", "/core-networks/{CoreNetworkId}/core-network-change-sets/{PolicyVersionId}/execute", path_shape: "ExecuteCoreNetworkChangeSetRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about a core network Connect attachment.
    rest_operation get_connect_attachment, "GetConnectAttachment", ::AWS::NetworkManager::GetConnectAttachmentRequest, ::AWS::NetworkManager::GetConnectAttachmentResponse, "GET", "/connect-attachments/{AttachmentId}", path_shape: "GetConnectAttachmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about one or more of your connections in a global
    # network.
    rest_operation get_connections, "GetConnections", ::AWS::NetworkManager::GetConnectionsRequest, ::AWS::NetworkManager::GetConnectionsResponse, "GET", "/global-networks/{GlobalNetworkId}/connections", path_shape: "GetConnectionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about a core network Connect peer.
    rest_operation get_connect_peer, "GetConnectPeer", ::AWS::NetworkManager::GetConnectPeerRequest, ::AWS::NetworkManager::GetConnectPeerResponse, "GET", "/connect-peers/{ConnectPeerId}", path_shape: "GetConnectPeerRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about a core network Connect peer associations.
    rest_operation get_connect_peer_associations, "GetConnectPeerAssociations", ::AWS::NetworkManager::GetConnectPeerAssociationsRequest, ::AWS::NetworkManager::GetConnectPeerAssociationsResponse, "GET", "/global-networks/{GlobalNetworkId}/connect-peer-associations", path_shape: "GetConnectPeerAssociationsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about a context store.
    rest_operation get_context_store, "GetContextStore", ::AWS::NetworkManager::GetContextStoreRequest, ::AWS::NetworkManager::GetContextStoreResponse, "GET", "/context-stores/{ContextStoreId}", path_shape: "GetContextStoreRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about the association between a context store and
    # a transit gateway.
    rest_operation get_context_store_association, "GetContextStoreAssociation", ::AWS::NetworkManager::GetContextStoreAssociationRequest, ::AWS::NetworkManager::GetContextStoreAssociationResponse, "GET", "/context-stores/{ContextStoreId}/associations/{TransitGatewayArn}", path_shape: "GetContextStoreAssociationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the current version of the context entries of a context store.
    # The context store must be in the `AVAILABLE` state.
    rest_operation get_context_version, "GetContextVersion", ::AWS::NetworkManager::GetContextVersionRequest, ::AWS::NetworkManager::GetContextVersionResponse, "GET", "/context-stores/{ContextStoreId}/context-version", path_shape: "GetContextVersionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about the LIVE policy for a core network.
    rest_operation get_core_network, "GetCoreNetwork", ::AWS::NetworkManager::GetCoreNetworkRequest, ::AWS::NetworkManager::GetCoreNetworkResponse, "GET", "/core-networks/{CoreNetworkId}", path_shape: "GetCoreNetworkRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about a core network change event.
    rest_operation get_core_network_change_events, "GetCoreNetworkChangeEvents", ::AWS::NetworkManager::GetCoreNetworkChangeEventsRequest, ::AWS::NetworkManager::GetCoreNetworkChangeEventsResponse, "GET", "/core-networks/{CoreNetworkId}/core-network-change-events/{PolicyVersionId}", path_shape: "GetCoreNetworkChangeEventsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a change set between the LIVE core network policy and a
    # submitted policy.
    rest_operation get_core_network_change_set, "GetCoreNetworkChangeSet", ::AWS::NetworkManager::GetCoreNetworkChangeSetRequest, ::AWS::NetworkManager::GetCoreNetworkChangeSetResponse, "GET", "/core-networks/{CoreNetworkId}/core-network-change-sets/{PolicyVersionId}", path_shape: "GetCoreNetworkChangeSetRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns details about a core network policy. You can get details about
    # your current live policy or any previous policy version.
    rest_operation get_core_network_policy, "GetCoreNetworkPolicy", ::AWS::NetworkManager::GetCoreNetworkPolicyRequest, ::AWS::NetworkManager::GetCoreNetworkPolicyResponse, "GET", "/core-networks/{CoreNetworkId}/core-network-policy", path_shape: "GetCoreNetworkPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the association information for customer gateways that are
    # associated with devices and links in your global network.
    rest_operation get_customer_gateway_associations, "GetCustomerGatewayAssociations", ::AWS::NetworkManager::GetCustomerGatewayAssociationsRequest, ::AWS::NetworkManager::GetCustomerGatewayAssociationsResponse, "GET", "/global-networks/{GlobalNetworkId}/customer-gateway-associations", path_shape: "GetCustomerGatewayAssociationsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about one or more of your devices in a global
    # network.
    rest_operation get_devices, "GetDevices", ::AWS::NetworkManager::GetDevicesRequest, ::AWS::NetworkManager::GetDevicesResponse, "GET", "/global-networks/{GlobalNetworkId}/devices", path_shape: "GetDevicesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns information about a specific Amazon Web Services Direct
    # Connect gateway attachment.
    rest_operation get_direct_connect_gateway_attachment, "GetDirectConnectGatewayAttachment", ::AWS::NetworkManager::GetDirectConnectGatewayAttachmentRequest, ::AWS::NetworkManager::GetDirectConnectGatewayAttachmentResponse, "GET", "/direct-connect-gateway-attachments/{AttachmentId}", path_shape: "GetDirectConnectGatewayAttachmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the link associations for a device or a link. Either the device
    # ID or the link ID must be specified.
    rest_operation get_link_associations, "GetLinkAssociations", ::AWS::NetworkManager::GetLinkAssociationsRequest, ::AWS::NetworkManager::GetLinkAssociationsResponse, "GET", "/global-networks/{GlobalNetworkId}/link-associations", path_shape: "GetLinkAssociationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about one or more links in a specified global
    # network.
    #
    # If you specify the site ID, you cannot specify the type or provider in
    # the same request. You can specify the type and provider in the same
    # request.
    rest_operation get_links, "GetLinks", ::AWS::NetworkManager::GetLinksRequest, ::AWS::NetworkManager::GetLinksResponse, "GET", "/global-networks/{GlobalNetworkId}/links", path_shape: "GetLinksRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the count of network resources, by resource type, for the
    # specified global network.
    rest_operation get_network_resource_counts, "GetNetworkResourceCounts", ::AWS::NetworkManager::GetNetworkResourceCountsRequest, ::AWS::NetworkManager::GetNetworkResourceCountsResponse, "GET", "/global-networks/{GlobalNetworkId}/network-resource-count", path_shape: "GetNetworkResourceCountsRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Gets the network resource relationships for the specified global
    # network.
    rest_operation get_network_resource_relationships, "GetNetworkResourceRelationships", ::AWS::NetworkManager::GetNetworkResourceRelationshipsRequest, ::AWS::NetworkManager::GetNetworkResourceRelationshipsResponse, "GET", "/global-networks/{GlobalNetworkId}/network-resource-relationships", path_shape: "GetNetworkResourceRelationshipsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes the network resources for the specified global network.
    #
    # The results include information from the corresponding Describe call
    # for the resource, minus any sensitive information such as pre-shared
    # keys.
    rest_operation get_network_resources, "GetNetworkResources", ::AWS::NetworkManager::GetNetworkResourcesRequest, ::AWS::NetworkManager::GetNetworkResourcesResponse, "GET", "/global-networks/{GlobalNetworkId}/network-resources", path_shape: "GetNetworkResourcesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the network routes of the specified global network.
    rest_operation get_network_routes, "GetNetworkRoutes", ::AWS::NetworkManager::GetNetworkRoutesRequest, ::AWS::NetworkManager::GetNetworkRoutesResponse, "POST", "/global-networks/{GlobalNetworkId}/network-routes", path_shape: "GetNetworkRoutesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about a network scope.
    rest_operation get_network_scope, "GetNetworkScope", ::AWS::NetworkManager::GetNetworkScopeRequest, ::AWS::NetworkManager::GetNetworkScopeResponse, "GET", "/network-scopes/{NetworkScopeId}", path_shape: "GetNetworkScopeRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::NetworkManager::Client::EndpointParams.new(network_agent_regional: true)

    # Gets the network telemetry of the specified global network.
    rest_operation get_network_telemetry, "GetNetworkTelemetry", ::AWS::NetworkManager::GetNetworkTelemetryRequest, ::AWS::NetworkManager::GetNetworkTelemetryResponse, "GET", "/global-networks/{GlobalNetworkId}/network-telemetry", path_shape: "GetNetworkTelemetryRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about a resource policy.
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::NetworkManager::GetResourcePolicyRequest, ::AWS::NetworkManager::GetResourcePolicyResponse, "GET", "/resource-policy/{ResourceArn}", path_shape: "GetResourcePolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Gets information about the specified route analysis.
    rest_operation get_route_analysis, "GetRouteAnalysis", ::AWS::NetworkManager::GetRouteAnalysisRequest, ::AWS::NetworkManager::GetRouteAnalysisResponse, "GET", "/global-networks/{GlobalNetworkId}/route-analyses/{RouteAnalysisId}", path_shape: "GetRouteAnalysisRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about one or more of your sites in a global network.
    rest_operation get_sites, "GetSites", ::AWS::NetworkManager::GetSitesRequest, ::AWS::NetworkManager::GetSitesResponse, "GET", "/global-networks/{GlobalNetworkId}/sites", path_shape: "GetSitesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns information about a site-to-site VPN attachment.
    rest_operation get_site_to_site_vpn_attachment, "GetSiteToSiteVpnAttachment", ::AWS::NetworkManager::GetSiteToSiteVpnAttachmentRequest, ::AWS::NetworkManager::GetSiteToSiteVpnAttachmentResponse, "GET", "/site-to-site-vpn-attachments/{AttachmentId}", path_shape: "GetSiteToSiteVpnAttachmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about an SSE connect, including its state, link
    # status, Regions, and peer health.
    rest_operation get_sse_connect, "GetSseConnect", ::AWS::NetworkManager::GetSseConnectRequest, ::AWS::NetworkManager::GetSseConnectResponse, "GET", "/sse-connects/{SseConnectId}", path_shape: "GetSseConnectRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about an attachment between an SSE connect and a
    # Cloud WAN core network.
    rest_operation get_sse_connect_attachment, "GetSseConnectAttachment", ::AWS::NetworkManager::GetSseConnectAttachmentRequest, ::AWS::NetworkManager::GetSseConnectAttachmentResponse, "GET", "/sse-connect-attachments/{AttachmentId}", path_shape: "GetSseConnectAttachmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the routes of an SSE connect in a Region. You can filter the
    # routes by destination CIDR block or by route destination. Results are
    # paginated. Use the `NextToken` parameter to retrieve additional
    # results.
    rest_operation get_sse_connect_routes, "GetSseConnectRoutes", ::AWS::NetworkManager::GetSseConnectRoutesRequest, ::AWS::NetworkManager::GetSseConnectRoutesResponse, "POST", "/sse-connects/{SseConnectId}/routes", path_shape: "GetSseConnectRoutesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about an SSE connect transit gateway attachment,
    # including the ID of the underlying transit gateway attachment.
    rest_operation get_sse_connect_transit_gateway_attachment, "GetSseConnectTransitGatewayAttachment", ::AWS::NetworkManager::GetSseConnectTransitGatewayAttachmentRequest, ::AWS::NetworkManager::GetSseConnectTransitGatewayAttachmentResponse, "GET", "/sse-connect-tgw-attachments/{SseConnectTransitGatewayAttachmentId}", path_shape: "GetSseConnectTransitGatewayAttachmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about one or more of your transit gateway Connect
    # peer associations in a global network.
    rest_operation get_transit_gateway_connect_peer_associations, "GetTransitGatewayConnectPeerAssociations", ::AWS::NetworkManager::GetTransitGatewayConnectPeerAssociationsRequest, ::AWS::NetworkManager::GetTransitGatewayConnectPeerAssociationsResponse, "GET", "/global-networks/{GlobalNetworkId}/transit-gateway-connect-peer-associations", path_shape: "GetTransitGatewayConnectPeerAssociationsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about a transit gateway peer.
    rest_operation get_transit_gateway_peering, "GetTransitGatewayPeering", ::AWS::NetworkManager::GetTransitGatewayPeeringRequest, ::AWS::NetworkManager::GetTransitGatewayPeeringResponse, "GET", "/transit-gateway-peerings/{PeeringId}", path_shape: "GetTransitGatewayPeeringRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about the transit gateway registrations in a
    # specified global network.
    rest_operation get_transit_gateway_registrations, "GetTransitGatewayRegistrations", ::AWS::NetworkManager::GetTransitGatewayRegistrationsRequest, ::AWS::NetworkManager::GetTransitGatewayRegistrationsResponse, "GET", "/global-networks/{GlobalNetworkId}/transit-gateway-registrations", path_shape: "GetTransitGatewayRegistrationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about a transit gateway route table attachment.
    rest_operation get_transit_gateway_route_table_attachment, "GetTransitGatewayRouteTableAttachment", ::AWS::NetworkManager::GetTransitGatewayRouteTableAttachmentRequest, ::AWS::NetworkManager::GetTransitGatewayRouteTableAttachmentResponse, "GET", "/transit-gateway-route-table-attachments/{AttachmentId}", path_shape: "GetTransitGatewayRouteTableAttachmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about a VPC attachment.
    rest_operation get_vpc_attachment, "GetVpcAttachment", ::AWS::NetworkManager::GetVpcAttachmentRequest, ::AWS::NetworkManager::GetVpcAttachmentResponse, "GET", "/vpc-attachments/{AttachmentId}", path_shape: "GetVpcAttachmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the NAT configurations of core network attachments. You must
    # specify either a core network ID or an attachment ID. Only the core
    # network owner can list NAT configurations.
    rest_operation list_attachment_nat_configurations, "ListAttachmentNatConfigurations", ::AWS::NetworkManager::ListAttachmentNatConfigurationsRequest, ::AWS::NetworkManager::ListAttachmentNatConfigurationsResponse, "POST", "/nat-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the routing policy associations for attachments in a core
    # network.
    rest_operation list_attachment_routing_policy_associations, "ListAttachmentRoutingPolicyAssociations", ::AWS::NetworkManager::ListAttachmentRoutingPolicyAssociationsRequest, ::AWS::NetworkManager::ListAttachmentRoutingPolicyAssociationsResponse, "GET", "/routing-policy-label/core-network/{CoreNetworkId}", path_shape: "ListAttachmentRoutingPolicyAssociationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of core network attachments.
    rest_operation list_attachments, "ListAttachments", ::AWS::NetworkManager::ListAttachmentsRequest, ::AWS::NetworkManager::ListAttachmentsResponse, "GET", "/attachments",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of core network Connect peers.
    rest_operation list_connect_peers, "ListConnectPeers", ::AWS::NetworkManager::ListConnectPeersRequest, ::AWS::NetworkManager::ListConnectPeersResponse, "GET", "/connect-peers",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns the context entries that were added to or removed from a
    # context store after the specified version. The context store must be
    # in the `AVAILABLE` state.
    rest_operation list_context_changes, "ListContextChanges", ::AWS::NetworkManager::ListContextChangesRequest, ::AWS::NetworkManager::ListContextChangesResponse, "GET", "/context-stores/{ContextStoreId}/context-changes", path_shape: "ListContextChangesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the context entries of a context store, and the version of the
    # context entries. To get the context entries that were added or removed
    # after this version, specify the returned `VersionId` in a
    # `ListContextChanges` request. The context store must be in the
    # `AVAILABLE` state.
    rest_operation list_contexts, "ListContexts", ::AWS::NetworkManager::ListContextsRequest, ::AWS::NetworkManager::ListContextsResponse, "GET", "/context-stores/{ContextStoreId}/contexts", path_shape: "ListContextsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the transit gateway associations of a context store.
    rest_operation list_context_store_associations, "ListContextStoreAssociations", ::AWS::NetworkManager::ListContextStoreAssociationsRequest, ::AWS::NetworkManager::ListContextStoreAssociationsResponse, "GET", "/context-stores/{ContextStoreId}/associations", path_shape: "ListContextStoreAssociationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the context stores in your account. You can optionally return
    # only the context stores in a specific global network.
    rest_operation list_context_stores, "ListContextStores", ::AWS::NetworkManager::ListContextStoresRequest, ::AWS::NetworkManager::ListContextStoresResponse, "GET", "/context-stores",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the routes that a core network policy version produces in a
    # segment or network function group at an edge location. Each route
    # shows how it changes compared to the current routes of the core
    # network.
    #
    # Before you call this operation, use `StartCoreNetworkPolicyDryRun` to
    # start a dry run of the policy version, and wait for the dry run to
    # reach the `AVAILABLE` state.
    rest_operation list_core_network_dry_run_routes, "ListCoreNetworkDryRunRoutes", ::AWS::NetworkManager::ListCoreNetworkDryRunRoutesRequest, ::AWS::NetworkManager::ListCoreNetworkDryRunRoutesResponse, "POST", "/core-networks/{CoreNetworkId}/core-network-dry-run-routes", path_shape: "ListCoreNetworkDryRunRoutesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of core network policy versions.
    rest_operation list_core_network_policy_versions, "ListCoreNetworkPolicyVersions", ::AWS::NetworkManager::ListCoreNetworkPolicyVersionsRequest, ::AWS::NetworkManager::ListCoreNetworkPolicyVersionsResponse, "GET", "/core-networks/{CoreNetworkId}/core-network-policy-versions", path_shape: "ListCoreNetworkPolicyVersionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the prefix list associations for a core network.
    rest_operation list_core_network_prefix_list_associations, "ListCoreNetworkPrefixListAssociations", ::AWS::NetworkManager::ListCoreNetworkPrefixListAssociationsRequest, ::AWS::NetworkManager::ListCoreNetworkPrefixListAssociationsResponse, "GET", "/prefix-list/core-network/{CoreNetworkId}", path_shape: "ListCoreNetworkPrefixListAssociationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists routing information for a core network, including routes and
    # their attributes.
    rest_operation list_core_network_routing_information, "ListCoreNetworkRoutingInformation", ::AWS::NetworkManager::ListCoreNetworkRoutingInformationRequest, ::AWS::NetworkManager::ListCoreNetworkRoutingInformationResponse, "POST", "/core-networks/{CoreNetworkId}/core-network-routing-information", path_shape: "ListCoreNetworkRoutingInformationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of owned and shared core networks.
    rest_operation list_core_networks, "ListCoreNetworks", ::AWS::NetworkManager::ListCoreNetworksRequest, ::AWS::NetworkManager::ListCoreNetworksResponse, "GET", "/core-networks",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the principals associated with a network scope. Results are
    # paginated. To get the next page of results, use `NextToken`.
    rest_operation list_network_scope_principals, "ListNetworkScopePrincipals", ::AWS::NetworkManager::ListNetworkScopePrincipalsRequest, ::AWS::NetworkManager::ListNetworkScopePrincipalsResponse, "GET", "/network-scopes/{NetworkScopeId}/principals", path_shape: "ListNetworkScopePrincipalsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::NetworkManager::Client::EndpointParams.new(network_agent_regional: true)

    # Lists the network scopes owned by your AWS account in the current
    # Region. Results are paginated. To get the next page of results, use
    # `NextToken`.
    rest_operation list_network_scopes, "ListNetworkScopes", ::AWS::NetworkManager::ListNetworkScopesRequest, ::AWS::NetworkManager::ListNetworkScopesResponse, "GET", "/network-scopes",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::NetworkManager::Client::EndpointParams.new(network_agent_regional: true)

    # Gets the status of the Service Linked Role (SLR) deployment for the
    # accounts in a given Amazon Web Services Organization.
    rest_operation list_organization_service_access_status, "ListOrganizationServiceAccessStatus", ::AWS::NetworkManager::ListOrganizationServiceAccessStatusRequest, ::AWS::NetworkManager::ListOrganizationServiceAccessStatusResponse, "GET", "/organizations/service-access"

    # Lists the peerings for a core network.
    rest_operation list_peerings, "ListPeerings", ::AWS::NetworkManager::ListPeeringsRequest, ::AWS::NetworkManager::ListPeeringsResponse, "GET", "/peerings",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the SSE connects in your account. Results are paginated. Use the
    # `NextToken` parameter to retrieve additional results.
    rest_operation list_sse_connects, "ListSseConnects", ::AWS::NetworkManager::ListSseConnectsRequest, ::AWS::NetworkManager::ListSseConnectsResponse, "GET", "/sse-connects",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the SSE connect transit gateway attachments in your account. You
    # can return only the attachments of a specific SSE connect. Results are
    # paginated. Use the `NextToken` parameter to retrieve additional
    # results.
    rest_operation list_sse_connect_transit_gateway_attachments, "ListSseConnectTransitGatewayAttachments", ::AWS::NetworkManager::ListSseConnectTransitGatewayAttachmentsRequest, ::AWS::NetworkManager::ListSseConnectTransitGatewayAttachmentsResponse, "GET", "/sse-connect-tgw-attachments",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the Regions where an SSE provider is available. You can specify
    # these Regions when you create or update an SSE connect. Results are
    # paginated. Use the `NextToken` parameter to retrieve additional
    # results.
    rest_operation list_sse_regions, "ListSSERegions", ::AWS::NetworkManager::ListSSERegionsRequest, ::AWS::NetworkManager::ListSSERegionsResponse, "GET", "/sse-regions",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the tags for a specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::NetworkManager::ListTagsForResourceRequest, ::AWS::NetworkManager::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      endpoint_params: input.context_params,
      static_endpoint_params: ::AWS::NetworkManager::Client::EndpointParams.new(operation_type: "TAGGING")

    # Applies a routing policy label to an attachment for traffic routing
    # decisions.
    rest_operation put_attachment_routing_policy_label, "PutAttachmentRoutingPolicyLabel", ::AWS::NetworkManager::PutAttachmentRoutingPolicyLabelRequest, ::AWS::NetworkManager::PutAttachmentRoutingPolicyLabelResponse, "POST", "/routing-policy-label",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new, immutable version of a core network policy. A
    # subsequent change set is created showing the differences between the
    # LIVE policy and the submitted policy.
    rest_operation put_core_network_policy, "PutCoreNetworkPolicy", ::AWS::NetworkManager::PutCoreNetworkPolicyRequest, ::AWS::NetworkManager::PutCoreNetworkPolicyResponse, "POST", "/core-networks/{CoreNetworkId}/core-network-policy", path_shape: "PutCoreNetworkPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, CoreNetworkPolicyException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates or updates a resource policy.
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::NetworkManager::PutResourcePolicyRequest, ::AWS::NetworkManager::PutResourcePolicyResponse, "POST", "/resource-policy/{ResourceArn}", path_shape: "PutResourcePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Registers a transit gateway in your global network. Not all Regions
    # support transit gateways for global networks. For a list of the
    # supported Regions, see [Region
    # Availability](https://docs.aws.amazon.com/network-manager/latest/tgwnm/what-are-global-networks.html#nm-available-regions)
    # in the *Amazon Web Services Transit Gateways for Global Networks User
    # Guide*. The transit gateway can be in any of the supported Amazon Web
    # Services Regions, but it must be owned by the same Amazon Web Services
    # account that owns the global network. You cannot register a transit
    # gateway in more than one global network.
    rest_operation register_transit_gateway, "RegisterTransitGateway", ::AWS::NetworkManager::RegisterTransitGatewayRequest, ::AWS::NetworkManager::RegisterTransitGatewayResponse, "POST", "/global-networks/{GlobalNetworkId}/transit-gateway-registrations", path_shape: "RegisterTransitGatewayRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Rejects a core network attachment request.
    rest_operation reject_attachment, "RejectAttachment", ::AWS::NetworkManager::RejectAttachmentRequest, ::AWS::NetworkManager::RejectAttachmentResponse, "POST", "/attachments/{AttachmentId}/reject", path_shape: "RejectAttachmentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes a routing policy label from an attachment.
    rest_operation remove_attachment_routing_policy_label, "RemoveAttachmentRoutingPolicyLabel", ::AWS::NetworkManager::RemoveAttachmentRoutingPolicyLabelRequest, ::AWS::NetworkManager::RemoveAttachmentRoutingPolicyLabelResponse, "DELETE", "/routing-policy-label/core-network/{CoreNetworkId}/attachment/{AttachmentId}", path_shape: "RemoveAttachmentRoutingPolicyLabelRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Restores a previous policy version as a new, immutable version of a
    # core network policy. A subsequent change set is created showing the
    # differences between the LIVE policy and restored policy.
    rest_operation restore_core_network_policy_version, "RestoreCoreNetworkPolicyVersion", ::AWS::NetworkManager::RestoreCoreNetworkPolicyVersionRequest, ::AWS::NetworkManager::RestoreCoreNetworkPolicyVersionResponse, "POST", "/core-networks/{CoreNetworkId}/core-network-policy-versions/{PolicyVersionId}/restore", path_shape: "RestoreCoreNetworkPolicyVersionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts a dry run of a core network policy version. A dry run
    # calculates the routes that the policy version produces, without
    # applying the policy version to your core network. Use
    # `ListCoreNetworkDryRunRoutes` to compare these routes to the current
    # routes of your core network.
    #
    # The dry run is in the `PENDING` state when it starts, and changes to
    # `AVAILABLE` when its results are ready. To check the state of a dry
    # run, call `GetCoreNetworkPolicy` and check the `DryRunState` of the
    # policy version.
    rest_operation start_core_network_policy_dry_run, "StartCoreNetworkPolicyDryRun", ::AWS::NetworkManager::StartCoreNetworkPolicyDryRunRequest, ::AWS::NetworkManager::StartCoreNetworkPolicyDryRunResponse, "POST", "/core-networks/{CoreNetworkId}/core-network-policy-versions/{PolicyVersionId}/dry-run", path_shape: "StartCoreNetworkPolicyDryRunRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Enables the Network Manager service for an Amazon Web Services
    # Organization. This can only be called by a management account within
    # the organization.
    rest_operation start_organization_service_access_update, "StartOrganizationServiceAccessUpdate", ::AWS::NetworkManager::StartOrganizationServiceAccessUpdateRequest, ::AWS::NetworkManager::StartOrganizationServiceAccessUpdateResponse, "POST", "/organizations/service-access",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Starts analyzing the routing path between the specified source and
    # destination. For more information, see [Route
    # Analyzer](https://docs.aws.amazon.com/vpc/latest/tgw/route-analyzer.html).
    rest_operation start_route_analysis, "StartRouteAnalysis", ::AWS::NetworkManager::StartRouteAnalysisRequest, ::AWS::NetworkManager::StartRouteAnalysisResponse, "POST", "/global-networks/{GlobalNetworkId}/route-analyses", path_shape: "StartRouteAnalysisRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Tags a specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::NetworkManager::TagResourceRequest, ::AWS::NetworkManager::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      endpoint_params: input.context_params,
      static_endpoint_params: ::AWS::NetworkManager::Client::EndpointParams.new(operation_type: "TAGGING")

    # Removes tags from a specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::NetworkManager::UntagResourceRequest, ::AWS::NetworkManager::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      endpoint_params: input.context_params,
      static_endpoint_params: ::AWS::NetworkManager::Client::EndpointParams.new(operation_type: "TAGGING")

    # Updates the NAT configuration of a core network attachment. You can
    # enable or disable NAT gateway support, specify whether the core
    # network installs system routes for the NAT CIDR blocks, and replace
    # the NAT rules of the attachment. Specify at least one of
    # `NatGatewaySupport`, `NatSystemRouteSupport`, or `NatGatewayRules`.
    #
    # Only the core network owner can update the NAT configuration of an
    # attachment. The attachment must be in the `AVAILABLE`,
    # `PENDING_ATTACHMENT_ACCEPTANCE`, or `PENDING_TAG_ACCEPTANCE` state.
    # Changes are applied asynchronously, and the attachment is in the
    # `UPDATING` state while they are applied. If the attachment is pending
    # acceptance, the NAT configuration is stored and is applied after the
    # attachment is accepted.
    rest_operation update_attachment_nat_configuration, "UpdateAttachmentNatConfiguration", ::AWS::NetworkManager::UpdateAttachmentNatConfigurationRequest, ::AWS::NetworkManager::UpdateAttachmentNatConfigurationResponse, "PATCH", "/attachments/{AttachmentId}/nat-configuration", path_shape: "UpdateAttachmentNatConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates the information for an existing connection. To remove
    # information for any of the parameters, specify an empty string.
    rest_operation update_connection, "UpdateConnection", ::AWS::NetworkManager::UpdateConnectionRequest, ::AWS::NetworkManager::UpdateConnectionResponse, "PATCH", "/global-networks/{GlobalNetworkId}/connections/{ConnectionId}", path_shape: "UpdateConnectionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the description of a context store. The context store must be
    # in the `AVAILABLE` state.
    rest_operation update_context_store, "UpdateContextStore", ::AWS::NetworkManager::UpdateContextStoreRequest, ::AWS::NetworkManager::UpdateContextStoreResponse, "PATCH", "/context-stores/{ContextStoreId}", path_shape: "UpdateContextStoreRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the description of a core network.
    rest_operation update_core_network, "UpdateCoreNetwork", ::AWS::NetworkManager::UpdateCoreNetworkRequest, ::AWS::NetworkManager::UpdateCoreNetworkResponse, "PATCH", "/core-networks/{CoreNetworkId}", path_shape: "UpdateCoreNetworkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the details for an existing device. To remove information for
    # any of the parameters, specify an empty string.
    rest_operation update_device, "UpdateDevice", ::AWS::NetworkManager::UpdateDeviceRequest, ::AWS::NetworkManager::UpdateDeviceResponse, "PATCH", "/global-networks/{GlobalNetworkId}/devices/{DeviceId}", path_shape: "UpdateDeviceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the edge locations associated with an Amazon Web Services
    # Direct Connect gateway attachment.
    rest_operation update_direct_connect_gateway_attachment, "UpdateDirectConnectGatewayAttachment", ::AWS::NetworkManager::UpdateDirectConnectGatewayAttachmentRequest, ::AWS::NetworkManager::UpdateDirectConnectGatewayAttachmentResponse, "PATCH", "/direct-connect-gateway-attachments/{AttachmentId}", path_shape: "UpdateDirectConnectGatewayAttachmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing global network. To remove information for any of
    # the parameters, specify an empty string.
    rest_operation update_global_network, "UpdateGlobalNetwork", ::AWS::NetworkManager::UpdateGlobalNetworkRequest, ::AWS::NetworkManager::UpdateGlobalNetworkResponse, "PATCH", "/global-networks/{GlobalNetworkId}", path_shape: "UpdateGlobalNetworkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the details for an existing link. To remove information for
    # any of the parameters, specify an empty string.
    rest_operation update_link, "UpdateLink", ::AWS::NetworkManager::UpdateLinkRequest, ::AWS::NetworkManager::UpdateLinkResponse, "PATCH", "/global-networks/{GlobalNetworkId}/links/{LinkId}", path_shape: "UpdateLinkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the resource metadata for the specified global network.
    rest_operation update_network_resource_metadata, "UpdateNetworkResourceMetadata", ::AWS::NetworkManager::UpdateNetworkResourceMetadataRequest, ::AWS::NetworkManager::UpdateNetworkResourceMetadataResponse, "PATCH", "/global-networks/{GlobalNetworkId}/network-resources/{ResourceArn}/metadata", path_shape: "UpdateNetworkResourceMetadataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the name or the Regions of a network scope. You must specify
    # at least one of `Name` or `NetworkScopeRegions`. The network scope
    # must be in the `AVAILABLE` state. You can't change the access mode of
    # a network scope.
    #
    # A change to the Regions takes effect asynchronously, and the network
    # scope is in the `UPDATING` state until the change is complete. A
    # change to the name only takes effect immediately.
    rest_operation update_network_scope, "UpdateNetworkScope", ::AWS::NetworkManager::UpdateNetworkScopeRequest, ::AWS::NetworkManager::UpdateNetworkScopeResponse, "PATCH", "/network-scopes/{NetworkScopeId}", path_shape: "UpdateNetworkScopeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::NetworkManager::Client::EndpointParams.new(network_agent_regional: true)

    # Updates the information for an existing site. To remove information
    # for any of the parameters, specify an empty string.
    rest_operation update_site, "UpdateSite", ::AWS::NetworkManager::UpdateSiteRequest, ::AWS::NetworkManager::UpdateSiteResponse, "PATCH", "/global-networks/{GlobalNetworkId}/sites/{SiteId}", path_shape: "UpdateSiteRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the description or the Regions of an SSE connect. Specify at
    # least one of `Description` or `SseRegions`. You can't change the SSE
    # provider. The SSE connect must be in the `AVAILABLE` state.
    #
    # You can't remove a Region while a core network is attached to the SSE
    # connect in that Region. Update the core network attachment first.
    rest_operation update_sse_connect, "UpdateSseConnect", ::AWS::NetworkManager::UpdateSseConnectRequest, ::AWS::NetworkManager::UpdateSseConnectResponse, "PATCH", "/sse-connects/{SseConnectId}", path_shape: "UpdateSseConnectRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DryRunOperation, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a VPC attachment.
    rest_operation update_vpc_attachment, "UpdateVpcAttachment", ::AWS::NetworkManager::UpdateVpcAttachmentRequest, ::AWS::NetworkManager::UpdateVpcAttachmentResponse, "PATCH", "/vpc-attachments/{AttachmentId}", path_shape: "UpdateVpcAttachmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def describe_global_networks_pages(input : DescribeGlobalNetworksRequest) : ::Iterator(DescribeGlobalNetworksResponse)
      Paginators::DescribeGlobalNetworks.new(self, input)
    end

    define_kwargs_overload(:describe_global_networks_pages, DescribeGlobalNetworksRequest, ::Iterator(DescribeGlobalNetworksResponse))

    def describe_global_networks_each_item(input : DescribeGlobalNetworksRequest) : ::Iterator(GlobalNetwork)
      describe_global_networks_pages(input).flat_map do |page|
        page.global_networks || ::Array(GlobalNetwork?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_global_networks_each_item, DescribeGlobalNetworksRequest, ::Iterator(GlobalNetwork))

    def get_connections_pages(input : GetConnectionsRequest) : ::Iterator(GetConnectionsResponse)
      Paginators::GetConnections.new(self, input)
    end

    define_kwargs_overload(:get_connections_pages, GetConnectionsRequest, ::Iterator(GetConnectionsResponse))

    def get_connections_each_item(input : GetConnectionsRequest) : ::Iterator(Connection)
      get_connections_pages(input).flat_map do |page|
        page.connections || ::Array(Connection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_connections_each_item, GetConnectionsRequest, ::Iterator(Connection))

    def get_connect_peer_associations_pages(input : GetConnectPeerAssociationsRequest) : ::Iterator(GetConnectPeerAssociationsResponse)
      Paginators::GetConnectPeerAssociations.new(self, input)
    end

    define_kwargs_overload(:get_connect_peer_associations_pages, GetConnectPeerAssociationsRequest, ::Iterator(GetConnectPeerAssociationsResponse))

    def get_connect_peer_associations_each_item(input : GetConnectPeerAssociationsRequest) : ::Iterator(ConnectPeerAssociation)
      get_connect_peer_associations_pages(input).flat_map do |page|
        page.connect_peer_associations || ::Array(ConnectPeerAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_connect_peer_associations_each_item, GetConnectPeerAssociationsRequest, ::Iterator(ConnectPeerAssociation))

    def get_core_network_change_events_pages(input : GetCoreNetworkChangeEventsRequest) : ::Iterator(GetCoreNetworkChangeEventsResponse)
      Paginators::GetCoreNetworkChangeEvents.new(self, input)
    end

    define_kwargs_overload(:get_core_network_change_events_pages, GetCoreNetworkChangeEventsRequest, ::Iterator(GetCoreNetworkChangeEventsResponse))

    def get_core_network_change_events_each_item(input : GetCoreNetworkChangeEventsRequest) : ::Iterator(CoreNetworkChangeEvent)
      get_core_network_change_events_pages(input).flat_map do |page|
        page.core_network_change_events || ::Array(CoreNetworkChangeEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_core_network_change_events_each_item, GetCoreNetworkChangeEventsRequest, ::Iterator(CoreNetworkChangeEvent))

    def get_core_network_change_set_pages(input : GetCoreNetworkChangeSetRequest) : ::Iterator(GetCoreNetworkChangeSetResponse)
      Paginators::GetCoreNetworkChangeSet.new(self, input)
    end

    define_kwargs_overload(:get_core_network_change_set_pages, GetCoreNetworkChangeSetRequest, ::Iterator(GetCoreNetworkChangeSetResponse))

    def get_core_network_change_set_each_item(input : GetCoreNetworkChangeSetRequest) : ::Iterator(CoreNetworkChange)
      get_core_network_change_set_pages(input).flat_map do |page|
        page.core_network_changes || ::Array(CoreNetworkChange?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_core_network_change_set_each_item, GetCoreNetworkChangeSetRequest, ::Iterator(CoreNetworkChange))

    def get_customer_gateway_associations_pages(input : GetCustomerGatewayAssociationsRequest) : ::Iterator(GetCustomerGatewayAssociationsResponse)
      Paginators::GetCustomerGatewayAssociations.new(self, input)
    end

    define_kwargs_overload(:get_customer_gateway_associations_pages, GetCustomerGatewayAssociationsRequest, ::Iterator(GetCustomerGatewayAssociationsResponse))

    def get_customer_gateway_associations_each_item(input : GetCustomerGatewayAssociationsRequest) : ::Iterator(CustomerGatewayAssociation)
      get_customer_gateway_associations_pages(input).flat_map do |page|
        page.customer_gateway_associations || ::Array(CustomerGatewayAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_customer_gateway_associations_each_item, GetCustomerGatewayAssociationsRequest, ::Iterator(CustomerGatewayAssociation))

    def get_devices_pages(input : GetDevicesRequest) : ::Iterator(GetDevicesResponse)
      Paginators::GetDevices.new(self, input)
    end

    define_kwargs_overload(:get_devices_pages, GetDevicesRequest, ::Iterator(GetDevicesResponse))

    def get_devices_each_item(input : GetDevicesRequest) : ::Iterator(Device)
      get_devices_pages(input).flat_map do |page|
        page.devices || ::Array(Device?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_devices_each_item, GetDevicesRequest, ::Iterator(Device))

    def get_link_associations_pages(input : GetLinkAssociationsRequest) : ::Iterator(GetLinkAssociationsResponse)
      Paginators::GetLinkAssociations.new(self, input)
    end

    define_kwargs_overload(:get_link_associations_pages, GetLinkAssociationsRequest, ::Iterator(GetLinkAssociationsResponse))

    def get_link_associations_each_item(input : GetLinkAssociationsRequest) : ::Iterator(LinkAssociation)
      get_link_associations_pages(input).flat_map do |page|
        page.link_associations || ::Array(LinkAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_link_associations_each_item, GetLinkAssociationsRequest, ::Iterator(LinkAssociation))

    def get_links_pages(input : GetLinksRequest) : ::Iterator(GetLinksResponse)
      Paginators::GetLinks.new(self, input)
    end

    define_kwargs_overload(:get_links_pages, GetLinksRequest, ::Iterator(GetLinksResponse))

    def get_links_each_item(input : GetLinksRequest) : ::Iterator(Link)
      get_links_pages(input).flat_map do |page|
        page.links || ::Array(Link?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_links_each_item, GetLinksRequest, ::Iterator(Link))

    def get_network_resource_counts_pages(input : GetNetworkResourceCountsRequest) : ::Iterator(GetNetworkResourceCountsResponse)
      Paginators::GetNetworkResourceCounts.new(self, input)
    end

    define_kwargs_overload(:get_network_resource_counts_pages, GetNetworkResourceCountsRequest, ::Iterator(GetNetworkResourceCountsResponse))

    def get_network_resource_counts_each_item(input : GetNetworkResourceCountsRequest) : ::Iterator(NetworkResourceCount)
      get_network_resource_counts_pages(input).flat_map do |page|
        page.network_resource_counts || ::Array(NetworkResourceCount?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_network_resource_counts_each_item, GetNetworkResourceCountsRequest, ::Iterator(NetworkResourceCount))

    def get_network_resource_relationships_pages(input : GetNetworkResourceRelationshipsRequest) : ::Iterator(GetNetworkResourceRelationshipsResponse)
      Paginators::GetNetworkResourceRelationships.new(self, input)
    end

    define_kwargs_overload(:get_network_resource_relationships_pages, GetNetworkResourceRelationshipsRequest, ::Iterator(GetNetworkResourceRelationshipsResponse))

    def get_network_resource_relationships_each_item(input : GetNetworkResourceRelationshipsRequest) : ::Iterator(Relationship)
      get_network_resource_relationships_pages(input).flat_map do |page|
        page.relationships || ::Array(Relationship?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_network_resource_relationships_each_item, GetNetworkResourceRelationshipsRequest, ::Iterator(Relationship))

    def get_network_resources_pages(input : GetNetworkResourcesRequest) : ::Iterator(GetNetworkResourcesResponse)
      Paginators::GetNetworkResources.new(self, input)
    end

    define_kwargs_overload(:get_network_resources_pages, GetNetworkResourcesRequest, ::Iterator(GetNetworkResourcesResponse))

    def get_network_resources_each_item(input : GetNetworkResourcesRequest) : ::Iterator(NetworkResource)
      get_network_resources_pages(input).flat_map do |page|
        page.network_resources || ::Array(NetworkResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_network_resources_each_item, GetNetworkResourcesRequest, ::Iterator(NetworkResource))

    def get_network_routes_pages(input : GetNetworkRoutesRequest) : ::Iterator(GetNetworkRoutesResponse)
      Paginators::GetNetworkRoutes.new(self, input)
    end

    define_kwargs_overload(:get_network_routes_pages, GetNetworkRoutesRequest, ::Iterator(GetNetworkRoutesResponse))

    def get_network_routes_each_item(input : GetNetworkRoutesRequest) : ::Iterator(NetworkRoute)
      get_network_routes_pages(input).flat_map do |page|
        page.network_routes || ::Array(NetworkRoute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_network_routes_each_item, GetNetworkRoutesRequest, ::Iterator(NetworkRoute))

    def get_network_telemetry_pages(input : GetNetworkTelemetryRequest) : ::Iterator(GetNetworkTelemetryResponse)
      Paginators::GetNetworkTelemetry.new(self, input)
    end

    define_kwargs_overload(:get_network_telemetry_pages, GetNetworkTelemetryRequest, ::Iterator(GetNetworkTelemetryResponse))

    def get_network_telemetry_each_item(input : GetNetworkTelemetryRequest) : ::Iterator(NetworkTelemetry)
      get_network_telemetry_pages(input).flat_map do |page|
        page.network_telemetry || ::Array(NetworkTelemetry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_network_telemetry_each_item, GetNetworkTelemetryRequest, ::Iterator(NetworkTelemetry))

    def get_sites_pages(input : GetSitesRequest) : ::Iterator(GetSitesResponse)
      Paginators::GetSites.new(self, input)
    end

    define_kwargs_overload(:get_sites_pages, GetSitesRequest, ::Iterator(GetSitesResponse))

    def get_sites_each_item(input : GetSitesRequest) : ::Iterator(Site)
      get_sites_pages(input).flat_map do |page|
        page.sites || ::Array(Site?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_sites_each_item, GetSitesRequest, ::Iterator(Site))

    def get_sse_connect_routes_pages(input : GetSseConnectRoutesRequest) : ::Iterator(GetSseConnectRoutesResponse)
      Paginators::GetSseConnectRoutes.new(self, input)
    end

    define_kwargs_overload(:get_sse_connect_routes_pages, GetSseConnectRoutesRequest, ::Iterator(GetSseConnectRoutesResponse))

    def get_sse_connect_routes_each_item(input : GetSseConnectRoutesRequest) : ::Iterator(SseConnectRoute)
      get_sse_connect_routes_pages(input).flat_map do |page|
        page.routes || ::Array(SseConnectRoute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_sse_connect_routes_each_item, GetSseConnectRoutesRequest, ::Iterator(SseConnectRoute))

    def get_transit_gateway_connect_peer_associations_pages(input : GetTransitGatewayConnectPeerAssociationsRequest) : ::Iterator(GetTransitGatewayConnectPeerAssociationsResponse)
      Paginators::GetTransitGatewayConnectPeerAssociations.new(self, input)
    end

    define_kwargs_overload(:get_transit_gateway_connect_peer_associations_pages, GetTransitGatewayConnectPeerAssociationsRequest, ::Iterator(GetTransitGatewayConnectPeerAssociationsResponse))

    def get_transit_gateway_connect_peer_associations_each_item(input : GetTransitGatewayConnectPeerAssociationsRequest) : ::Iterator(TransitGatewayConnectPeerAssociation)
      get_transit_gateway_connect_peer_associations_pages(input).flat_map do |page|
        page.transit_gateway_connect_peer_associations || ::Array(TransitGatewayConnectPeerAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_transit_gateway_connect_peer_associations_each_item, GetTransitGatewayConnectPeerAssociationsRequest, ::Iterator(TransitGatewayConnectPeerAssociation))

    def get_transit_gateway_registrations_pages(input : GetTransitGatewayRegistrationsRequest) : ::Iterator(GetTransitGatewayRegistrationsResponse)
      Paginators::GetTransitGatewayRegistrations.new(self, input)
    end

    define_kwargs_overload(:get_transit_gateway_registrations_pages, GetTransitGatewayRegistrationsRequest, ::Iterator(GetTransitGatewayRegistrationsResponse))

    def get_transit_gateway_registrations_each_item(input : GetTransitGatewayRegistrationsRequest) : ::Iterator(TransitGatewayRegistration)
      get_transit_gateway_registrations_pages(input).flat_map do |page|
        page.transit_gateway_registrations || ::Array(TransitGatewayRegistration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_transit_gateway_registrations_each_item, GetTransitGatewayRegistrationsRequest, ::Iterator(TransitGatewayRegistration))

    def list_attachment_nat_configurations_pages(input : ListAttachmentNatConfigurationsRequest) : ::Iterator(ListAttachmentNatConfigurationsResponse)
      Paginators::ListAttachmentNatConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_attachment_nat_configurations_pages, ListAttachmentNatConfigurationsRequest, ::Iterator(ListAttachmentNatConfigurationsResponse))

    def list_attachment_nat_configurations_each_item(input : ListAttachmentNatConfigurationsRequest) : ::Iterator(AttachmentNatConfiguration)
      list_attachment_nat_configurations_pages(input).flat_map do |page|
        page.attachment_nat_configurations || ::Array(AttachmentNatConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attachment_nat_configurations_each_item, ListAttachmentNatConfigurationsRequest, ::Iterator(AttachmentNatConfiguration))

    def list_attachment_routing_policy_associations_pages(input : ListAttachmentRoutingPolicyAssociationsRequest) : ::Iterator(ListAttachmentRoutingPolicyAssociationsResponse)
      Paginators::ListAttachmentRoutingPolicyAssociations.new(self, input)
    end

    define_kwargs_overload(:list_attachment_routing_policy_associations_pages, ListAttachmentRoutingPolicyAssociationsRequest, ::Iterator(ListAttachmentRoutingPolicyAssociationsResponse))

    def list_attachment_routing_policy_associations_each_item(input : ListAttachmentRoutingPolicyAssociationsRequest) : ::Iterator(AttachmentRoutingPolicyAssociationSummary)
      list_attachment_routing_policy_associations_pages(input).flat_map do |page|
        page.attachment_routing_policy_associations || ::Array(AttachmentRoutingPolicyAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attachment_routing_policy_associations_each_item, ListAttachmentRoutingPolicyAssociationsRequest, ::Iterator(AttachmentRoutingPolicyAssociationSummary))

    def list_attachments_pages(input : ListAttachmentsRequest) : ::Iterator(ListAttachmentsResponse)
      Paginators::ListAttachments.new(self, input)
    end

    define_kwargs_overload(:list_attachments_pages, ListAttachmentsRequest, ::Iterator(ListAttachmentsResponse))

    def list_attachments_each_item(input : ListAttachmentsRequest) : ::Iterator(Attachment)
      list_attachments_pages(input).flat_map do |page|
        page.attachments || ::Array(Attachment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attachments_each_item, ListAttachmentsRequest, ::Iterator(Attachment))

    def list_connect_peers_pages(input : ListConnectPeersRequest) : ::Iterator(ListConnectPeersResponse)
      Paginators::ListConnectPeers.new(self, input)
    end

    define_kwargs_overload(:list_connect_peers_pages, ListConnectPeersRequest, ::Iterator(ListConnectPeersResponse))

    def list_connect_peers_each_item(input : ListConnectPeersRequest) : ::Iterator(ConnectPeerSummary)
      list_connect_peers_pages(input).flat_map do |page|
        page.connect_peers || ::Array(ConnectPeerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connect_peers_each_item, ListConnectPeersRequest, ::Iterator(ConnectPeerSummary))

    def list_context_changes_pages(input : ListContextChangesRequest) : ::Iterator(ListContextChangesResponse)
      Paginators::ListContextChanges.new(self, input)
    end

    define_kwargs_overload(:list_context_changes_pages, ListContextChangesRequest, ::Iterator(ListContextChangesResponse))

    def list_context_changes_each_item(input : ListContextChangesRequest) : ::Iterator(ContextChange)
      list_context_changes_pages(input).flat_map do |page|
        page.context_changes || ::Array(ContextChange?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_context_changes_each_item, ListContextChangesRequest, ::Iterator(ContextChange))

    def list_contexts_pages(input : ListContextsRequest) : ::Iterator(ListContextsResponse)
      Paginators::ListContexts.new(self, input)
    end

    define_kwargs_overload(:list_contexts_pages, ListContextsRequest, ::Iterator(ListContextsResponse))

    def list_contexts_each_item(input : ListContextsRequest) : ::Iterator(ContextEntry)
      list_contexts_pages(input).flat_map do |page|
        page.contexts || ::Array(ContextEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contexts_each_item, ListContextsRequest, ::Iterator(ContextEntry))

    def list_context_store_associations_pages(input : ListContextStoreAssociationsRequest) : ::Iterator(ListContextStoreAssociationsResponse)
      Paginators::ListContextStoreAssociations.new(self, input)
    end

    define_kwargs_overload(:list_context_store_associations_pages, ListContextStoreAssociationsRequest, ::Iterator(ListContextStoreAssociationsResponse))

    def list_context_store_associations_each_item(input : ListContextStoreAssociationsRequest) : ::Iterator(ContextStoreAssociation)
      list_context_store_associations_pages(input).flat_map do |page|
        page.context_store_associations || ::Array(ContextStoreAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_context_store_associations_each_item, ListContextStoreAssociationsRequest, ::Iterator(ContextStoreAssociation))

    def list_context_stores_pages(input : ListContextStoresRequest) : ::Iterator(ListContextStoresResponse)
      Paginators::ListContextStores.new(self, input)
    end

    define_kwargs_overload(:list_context_stores_pages, ListContextStoresRequest, ::Iterator(ListContextStoresResponse))

    def list_context_stores_each_item(input : ListContextStoresRequest) : ::Iterator(ContextStore)
      list_context_stores_pages(input).flat_map do |page|
        page.context_stores || ::Array(ContextStore?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_context_stores_each_item, ListContextStoresRequest, ::Iterator(ContextStore))

    def list_core_network_dry_run_routes_pages(input : ListCoreNetworkDryRunRoutesRequest) : ::Iterator(ListCoreNetworkDryRunRoutesResponse)
      Paginators::ListCoreNetworkDryRunRoutes.new(self, input)
    end

    define_kwargs_overload(:list_core_network_dry_run_routes_pages, ListCoreNetworkDryRunRoutesRequest, ::Iterator(ListCoreNetworkDryRunRoutesResponse))

    def list_core_network_dry_run_routes_each_item(input : ListCoreNetworkDryRunRoutesRequest) : ::Iterator(NetworkRoute)
      list_core_network_dry_run_routes_pages(input).flat_map do |page|
        page.network_routes || ::Array(NetworkRoute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_core_network_dry_run_routes_each_item, ListCoreNetworkDryRunRoutesRequest, ::Iterator(NetworkRoute))

    def list_core_network_policy_versions_pages(input : ListCoreNetworkPolicyVersionsRequest) : ::Iterator(ListCoreNetworkPolicyVersionsResponse)
      Paginators::ListCoreNetworkPolicyVersions.new(self, input)
    end

    define_kwargs_overload(:list_core_network_policy_versions_pages, ListCoreNetworkPolicyVersionsRequest, ::Iterator(ListCoreNetworkPolicyVersionsResponse))

    def list_core_network_policy_versions_each_item(input : ListCoreNetworkPolicyVersionsRequest) : ::Iterator(CoreNetworkPolicyVersion)
      list_core_network_policy_versions_pages(input).flat_map do |page|
        page.core_network_policy_versions || ::Array(CoreNetworkPolicyVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_core_network_policy_versions_each_item, ListCoreNetworkPolicyVersionsRequest, ::Iterator(CoreNetworkPolicyVersion))

    def list_core_network_prefix_list_associations_pages(input : ListCoreNetworkPrefixListAssociationsRequest) : ::Iterator(ListCoreNetworkPrefixListAssociationsResponse)
      Paginators::ListCoreNetworkPrefixListAssociations.new(self, input)
    end

    define_kwargs_overload(:list_core_network_prefix_list_associations_pages, ListCoreNetworkPrefixListAssociationsRequest, ::Iterator(ListCoreNetworkPrefixListAssociationsResponse))

    def list_core_network_prefix_list_associations_each_item(input : ListCoreNetworkPrefixListAssociationsRequest) : ::Iterator(PrefixListAssociation)
      list_core_network_prefix_list_associations_pages(input).flat_map do |page|
        page.prefix_list_associations || ::Array(PrefixListAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_core_network_prefix_list_associations_each_item, ListCoreNetworkPrefixListAssociationsRequest, ::Iterator(PrefixListAssociation))

    def list_core_network_routing_information_pages(input : ListCoreNetworkRoutingInformationRequest) : ::Iterator(ListCoreNetworkRoutingInformationResponse)
      Paginators::ListCoreNetworkRoutingInformation.new(self, input)
    end

    define_kwargs_overload(:list_core_network_routing_information_pages, ListCoreNetworkRoutingInformationRequest, ::Iterator(ListCoreNetworkRoutingInformationResponse))

    def list_core_network_routing_information_each_item(input : ListCoreNetworkRoutingInformationRequest) : ::Iterator(CoreNetworkRoutingInformation)
      list_core_network_routing_information_pages(input).flat_map do |page|
        page.core_network_routing_information || ::Array(CoreNetworkRoutingInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_core_network_routing_information_each_item, ListCoreNetworkRoutingInformationRequest, ::Iterator(CoreNetworkRoutingInformation))

    def list_core_networks_pages(input : ListCoreNetworksRequest) : ::Iterator(ListCoreNetworksResponse)
      Paginators::ListCoreNetworks.new(self, input)
    end

    define_kwargs_overload(:list_core_networks_pages, ListCoreNetworksRequest, ::Iterator(ListCoreNetworksResponse))

    def list_core_networks_each_item(input : ListCoreNetworksRequest) : ::Iterator(CoreNetworkSummary)
      list_core_networks_pages(input).flat_map do |page|
        page.core_networks || ::Array(CoreNetworkSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_core_networks_each_item, ListCoreNetworksRequest, ::Iterator(CoreNetworkSummary))

    def list_network_scope_principals_pages(input : ListNetworkScopePrincipalsRequest) : ::Iterator(ListNetworkScopePrincipalsResponse)
      Paginators::ListNetworkScopePrincipals.new(self, input)
    end

    define_kwargs_overload(:list_network_scope_principals_pages, ListNetworkScopePrincipalsRequest, ::Iterator(ListNetworkScopePrincipalsResponse))

    def list_network_scope_principals_each_item(input : ListNetworkScopePrincipalsRequest) : ::Iterator(NetworkScopePrincipal)
      list_network_scope_principals_pages(input).flat_map do |page|
        page.network_scope_principals || ::Array(NetworkScopePrincipal?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_scope_principals_each_item, ListNetworkScopePrincipalsRequest, ::Iterator(NetworkScopePrincipal))

    def list_network_scopes_pages(input : ListNetworkScopesRequest) : ::Iterator(ListNetworkScopesResponse)
      Paginators::ListNetworkScopes.new(self, input)
    end

    define_kwargs_overload(:list_network_scopes_pages, ListNetworkScopesRequest, ::Iterator(ListNetworkScopesResponse))

    def list_network_scopes_each_item(input : ListNetworkScopesRequest) : ::Iterator(NetworkScopeSummary)
      list_network_scopes_pages(input).flat_map do |page|
        page.network_scopes || ::Array(NetworkScopeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_scopes_each_item, ListNetworkScopesRequest, ::Iterator(NetworkScopeSummary))

    def list_peerings_pages(input : ListPeeringsRequest) : ::Iterator(ListPeeringsResponse)
      Paginators::ListPeerings.new(self, input)
    end

    define_kwargs_overload(:list_peerings_pages, ListPeeringsRequest, ::Iterator(ListPeeringsResponse))

    def list_peerings_each_item(input : ListPeeringsRequest) : ::Iterator(Peering)
      list_peerings_pages(input).flat_map do |page|
        page.peerings || ::Array(Peering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_peerings_each_item, ListPeeringsRequest, ::Iterator(Peering))

    def list_sse_connects_pages(input : ListSseConnectsRequest) : ::Iterator(ListSseConnectsResponse)
      Paginators::ListSseConnects.new(self, input)
    end

    define_kwargs_overload(:list_sse_connects_pages, ListSseConnectsRequest, ::Iterator(ListSseConnectsResponse))

    def list_sse_connects_each_item(input : ListSseConnectsRequest) : ::Iterator(SseConnect)
      list_sse_connects_pages(input).flat_map do |page|
        page.sse_connects || ::Array(SseConnect?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sse_connects_each_item, ListSseConnectsRequest, ::Iterator(SseConnect))

    def list_sse_connect_transit_gateway_attachments_pages(input : ListSseConnectTransitGatewayAttachmentsRequest) : ::Iterator(ListSseConnectTransitGatewayAttachmentsResponse)
      Paginators::ListSseConnectTransitGatewayAttachments.new(self, input)
    end

    define_kwargs_overload(:list_sse_connect_transit_gateway_attachments_pages, ListSseConnectTransitGatewayAttachmentsRequest, ::Iterator(ListSseConnectTransitGatewayAttachmentsResponse))

    def list_sse_connect_transit_gateway_attachments_each_item(input : ListSseConnectTransitGatewayAttachmentsRequest) : ::Iterator(SseConnectTransitGatewayAttachment)
      list_sse_connect_transit_gateway_attachments_pages(input).flat_map do |page|
        page.sse_connect_transit_gateway_attachments || ::Array(SseConnectTransitGatewayAttachment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sse_connect_transit_gateway_attachments_each_item, ListSseConnectTransitGatewayAttachmentsRequest, ::Iterator(SseConnectTransitGatewayAttachment))

    def list_sse_regions_pages(input : ListSSERegionsRequest) : ::Iterator(ListSSERegionsResponse)
      Paginators::ListSSERegions.new(self, input)
    end

    define_kwargs_overload(:list_sse_regions_pages, ListSSERegionsRequest, ::Iterator(ListSSERegionsResponse))

    def list_sse_regions_each_item(input : ListSSERegionsRequest) : ::Iterator(::String)
      list_sse_regions_pages(input).flat_map do |page|
        page.regions || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sse_regions_each_item, ListSSERegionsRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :accept_attachment, input: AcceptAttachmentRequest, output: AcceptAttachmentResponse, kind: :request},
      {name: :associate_connect_peer, input: AssociateConnectPeerRequest, output: AssociateConnectPeerResponse, kind: :request},
      {name: :associate_context_store, input: AssociateContextStoreRequest, output: AssociateContextStoreResponse, kind: :request},
      {name: :associate_customer_gateway, input: AssociateCustomerGatewayRequest, output: AssociateCustomerGatewayResponse, kind: :request},
      {name: :associate_link, input: AssociateLinkRequest, output: AssociateLinkResponse, kind: :request},
      {name: :associate_network_scope_principal, input: AssociateNetworkScopePrincipalRequest, output: AssociateNetworkScopePrincipalResponse, kind: :request},
      {name: :associate_transit_gateway_connect_peer, input: AssociateTransitGatewayConnectPeerRequest, output: AssociateTransitGatewayConnectPeerResponse, kind: :request},
      {name: :create_connect_attachment, input: CreateConnectAttachmentRequest, output: CreateConnectAttachmentResponse, kind: :request},
      {name: :create_connection, input: CreateConnectionRequest, output: CreateConnectionResponse, kind: :request},
      {name: :create_connect_peer, input: CreateConnectPeerRequest, output: CreateConnectPeerResponse, kind: :request},
      {name: :create_context_store, input: CreateContextStoreRequest, output: CreateContextStoreResponse, kind: :request},
      {name: :create_core_network, input: CreateCoreNetworkRequest, output: CreateCoreNetworkResponse, kind: :request},
      {name: :create_core_network_prefix_list_association, input: CreateCoreNetworkPrefixListAssociationRequest, output: CreateCoreNetworkPrefixListAssociationResponse, kind: :request},
      {name: :create_device, input: CreateDeviceRequest, output: CreateDeviceResponse, kind: :request},
      {name: :create_direct_connect_gateway_attachment, input: CreateDirectConnectGatewayAttachmentRequest, output: CreateDirectConnectGatewayAttachmentResponse, kind: :request},
      {name: :create_global_network, input: CreateGlobalNetworkRequest, output: CreateGlobalNetworkResponse, kind: :request},
      {name: :create_link, input: CreateLinkRequest, output: CreateLinkResponse, kind: :request},
      {name: :create_network_scope, input: CreateNetworkScopeRequest, output: CreateNetworkScopeResponse, kind: :request},
      {name: :create_site, input: CreateSiteRequest, output: CreateSiteResponse, kind: :request},
      {name: :create_site_to_site_vpn_attachment, input: CreateSiteToSiteVpnAttachmentRequest, output: CreateSiteToSiteVpnAttachmentResponse, kind: :request},
      {name: :create_sse_connect, input: CreateSseConnectRequest, output: CreateSseConnectResponse, kind: :request},
      {name: :create_sse_connect_attachment, input: CreateSseConnectAttachmentRequest, output: CreateSseConnectAttachmentResponse, kind: :request},
      {name: :create_sse_connect_transit_gateway_attachment, input: CreateSseConnectTransitGatewayAttachmentRequest, output: CreateSseConnectTransitGatewayAttachmentResponse, kind: :request},
      {name: :create_transit_gateway_peering, input: CreateTransitGatewayPeeringRequest, output: CreateTransitGatewayPeeringResponse, kind: :request},
      {name: :create_transit_gateway_route_table_attachment, input: CreateTransitGatewayRouteTableAttachmentRequest, output: CreateTransitGatewayRouteTableAttachmentResponse, kind: :request},
      {name: :create_vpc_attachment, input: CreateVpcAttachmentRequest, output: CreateVpcAttachmentResponse, kind: :request},
      {name: :delete_attachment, input: DeleteAttachmentRequest, output: DeleteAttachmentResponse, kind: :request},
      {name: :delete_connection, input: DeleteConnectionRequest, output: DeleteConnectionResponse, kind: :request},
      {name: :delete_connect_peer, input: DeleteConnectPeerRequest, output: DeleteConnectPeerResponse, kind: :request},
      {name: :delete_context_store, input: DeleteContextStoreRequest, output: DeleteContextStoreResponse, kind: :request},
      {name: :delete_core_network, input: DeleteCoreNetworkRequest, output: DeleteCoreNetworkResponse, kind: :request},
      {name: :delete_core_network_policy_version, input: DeleteCoreNetworkPolicyVersionRequest, output: DeleteCoreNetworkPolicyVersionResponse, kind: :request},
      {name: :delete_core_network_prefix_list_association, input: DeleteCoreNetworkPrefixListAssociationRequest, output: DeleteCoreNetworkPrefixListAssociationResponse, kind: :request},
      {name: :delete_device, input: DeleteDeviceRequest, output: DeleteDeviceResponse, kind: :request},
      {name: :delete_global_network, input: DeleteGlobalNetworkRequest, output: DeleteGlobalNetworkResponse, kind: :request},
      {name: :delete_link, input: DeleteLinkRequest, output: DeleteLinkResponse, kind: :request},
      {name: :delete_network_scope, input: DeleteNetworkScopeRequest, output: DeleteNetworkScopeResponse, kind: :request},
      {name: :delete_peering, input: DeletePeeringRequest, output: DeletePeeringResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_site, input: DeleteSiteRequest, output: DeleteSiteResponse, kind: :request},
      {name: :delete_sse_connect, input: DeleteSseConnectRequest, output: DeleteSseConnectResponse, kind: :request},
      {name: :delete_sse_connect_transit_gateway_attachment, input: DeleteSseConnectTransitGatewayAttachmentRequest, output: DeleteSseConnectTransitGatewayAttachmentResponse, kind: :request},
      {name: :deregister_transit_gateway, input: DeregisterTransitGatewayRequest, output: DeregisterTransitGatewayResponse, kind: :request},
      {name: :describe_global_networks, input: DescribeGlobalNetworksRequest, output: DescribeGlobalNetworksResponse, kind: :request},
      {name: :disassociate_connect_peer, input: DisassociateConnectPeerRequest, output: DisassociateConnectPeerResponse, kind: :request},
      {name: :disassociate_context_store, input: DisassociateContextStoreRequest, output: DisassociateContextStoreResponse, kind: :request},
      {name: :disassociate_customer_gateway, input: DisassociateCustomerGatewayRequest, output: DisassociateCustomerGatewayResponse, kind: :request},
      {name: :disassociate_link, input: DisassociateLinkRequest, output: DisassociateLinkResponse, kind: :request},
      {name: :disassociate_network_scope_principal, input: DisassociateNetworkScopePrincipalRequest, output: DisassociateNetworkScopePrincipalResponse, kind: :request},
      {name: :disassociate_transit_gateway_connect_peer, input: DisassociateTransitGatewayConnectPeerRequest, output: DisassociateTransitGatewayConnectPeerResponse, kind: :request},
      {name: :execute_core_network_change_set, input: ExecuteCoreNetworkChangeSetRequest, output: ExecuteCoreNetworkChangeSetResponse, kind: :request},
      {name: :get_connect_attachment, input: GetConnectAttachmentRequest, output: GetConnectAttachmentResponse, kind: :request},
      {name: :get_connections, input: GetConnectionsRequest, output: GetConnectionsResponse, kind: :request},
      {name: :get_connect_peer, input: GetConnectPeerRequest, output: GetConnectPeerResponse, kind: :request},
      {name: :get_connect_peer_associations, input: GetConnectPeerAssociationsRequest, output: GetConnectPeerAssociationsResponse, kind: :request},
      {name: :get_context_store, input: GetContextStoreRequest, output: GetContextStoreResponse, kind: :request},
      {name: :get_context_store_association, input: GetContextStoreAssociationRequest, output: GetContextStoreAssociationResponse, kind: :request},
      {name: :get_context_version, input: GetContextVersionRequest, output: GetContextVersionResponse, kind: :request},
      {name: :get_core_network, input: GetCoreNetworkRequest, output: GetCoreNetworkResponse, kind: :request},
      {name: :get_core_network_change_events, input: GetCoreNetworkChangeEventsRequest, output: GetCoreNetworkChangeEventsResponse, kind: :request},
      {name: :get_core_network_change_set, input: GetCoreNetworkChangeSetRequest, output: GetCoreNetworkChangeSetResponse, kind: :request},
      {name: :get_core_network_policy, input: GetCoreNetworkPolicyRequest, output: GetCoreNetworkPolicyResponse, kind: :request},
      {name: :get_customer_gateway_associations, input: GetCustomerGatewayAssociationsRequest, output: GetCustomerGatewayAssociationsResponse, kind: :request},
      {name: :get_devices, input: GetDevicesRequest, output: GetDevicesResponse, kind: :request},
      {name: :get_direct_connect_gateway_attachment, input: GetDirectConnectGatewayAttachmentRequest, output: GetDirectConnectGatewayAttachmentResponse, kind: :request},
      {name: :get_link_associations, input: GetLinkAssociationsRequest, output: GetLinkAssociationsResponse, kind: :request},
      {name: :get_links, input: GetLinksRequest, output: GetLinksResponse, kind: :request},
      {name: :get_network_resource_counts, input: GetNetworkResourceCountsRequest, output: GetNetworkResourceCountsResponse, kind: :request},
      {name: :get_network_resource_relationships, input: GetNetworkResourceRelationshipsRequest, output: GetNetworkResourceRelationshipsResponse, kind: :request},
      {name: :get_network_resources, input: GetNetworkResourcesRequest, output: GetNetworkResourcesResponse, kind: :request},
      {name: :get_network_routes, input: GetNetworkRoutesRequest, output: GetNetworkRoutesResponse, kind: :request},
      {name: :get_network_scope, input: GetNetworkScopeRequest, output: GetNetworkScopeResponse, kind: :request},
      {name: :get_network_telemetry, input: GetNetworkTelemetryRequest, output: GetNetworkTelemetryResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :get_route_analysis, input: GetRouteAnalysisRequest, output: GetRouteAnalysisResponse, kind: :request},
      {name: :get_sites, input: GetSitesRequest, output: GetSitesResponse, kind: :request},
      {name: :get_site_to_site_vpn_attachment, input: GetSiteToSiteVpnAttachmentRequest, output: GetSiteToSiteVpnAttachmentResponse, kind: :request},
      {name: :get_sse_connect, input: GetSseConnectRequest, output: GetSseConnectResponse, kind: :request},
      {name: :get_sse_connect_attachment, input: GetSseConnectAttachmentRequest, output: GetSseConnectAttachmentResponse, kind: :request},
      {name: :get_sse_connect_routes, input: GetSseConnectRoutesRequest, output: GetSseConnectRoutesResponse, kind: :request},
      {name: :get_sse_connect_transit_gateway_attachment, input: GetSseConnectTransitGatewayAttachmentRequest, output: GetSseConnectTransitGatewayAttachmentResponse, kind: :request},
      {name: :get_transit_gateway_connect_peer_associations, input: GetTransitGatewayConnectPeerAssociationsRequest, output: GetTransitGatewayConnectPeerAssociationsResponse, kind: :request},
      {name: :get_transit_gateway_peering, input: GetTransitGatewayPeeringRequest, output: GetTransitGatewayPeeringResponse, kind: :request},
      {name: :get_transit_gateway_registrations, input: GetTransitGatewayRegistrationsRequest, output: GetTransitGatewayRegistrationsResponse, kind: :request},
      {name: :get_transit_gateway_route_table_attachment, input: GetTransitGatewayRouteTableAttachmentRequest, output: GetTransitGatewayRouteTableAttachmentResponse, kind: :request},
      {name: :get_vpc_attachment, input: GetVpcAttachmentRequest, output: GetVpcAttachmentResponse, kind: :request},
      {name: :list_attachment_nat_configurations, input: ListAttachmentNatConfigurationsRequest, output: ListAttachmentNatConfigurationsResponse, kind: :request},
      {name: :list_attachment_routing_policy_associations, input: ListAttachmentRoutingPolicyAssociationsRequest, output: ListAttachmentRoutingPolicyAssociationsResponse, kind: :request},
      {name: :list_attachments, input: ListAttachmentsRequest, output: ListAttachmentsResponse, kind: :request},
      {name: :list_connect_peers, input: ListConnectPeersRequest, output: ListConnectPeersResponse, kind: :request},
      {name: :list_context_changes, input: ListContextChangesRequest, output: ListContextChangesResponse, kind: :request},
      {name: :list_contexts, input: ListContextsRequest, output: ListContextsResponse, kind: :request},
      {name: :list_context_store_associations, input: ListContextStoreAssociationsRequest, output: ListContextStoreAssociationsResponse, kind: :request},
      {name: :list_context_stores, input: ListContextStoresRequest, output: ListContextStoresResponse, kind: :request},
      {name: :list_core_network_dry_run_routes, input: ListCoreNetworkDryRunRoutesRequest, output: ListCoreNetworkDryRunRoutesResponse, kind: :request},
      {name: :list_core_network_policy_versions, input: ListCoreNetworkPolicyVersionsRequest, output: ListCoreNetworkPolicyVersionsResponse, kind: :request},
      {name: :list_core_network_prefix_list_associations, input: ListCoreNetworkPrefixListAssociationsRequest, output: ListCoreNetworkPrefixListAssociationsResponse, kind: :request},
      {name: :list_core_network_routing_information, input: ListCoreNetworkRoutingInformationRequest, output: ListCoreNetworkRoutingInformationResponse, kind: :request},
      {name: :list_core_networks, input: ListCoreNetworksRequest, output: ListCoreNetworksResponse, kind: :request},
      {name: :list_network_scope_principals, input: ListNetworkScopePrincipalsRequest, output: ListNetworkScopePrincipalsResponse, kind: :request},
      {name: :list_network_scopes, input: ListNetworkScopesRequest, output: ListNetworkScopesResponse, kind: :request},
      {name: :list_organization_service_access_status, input: ListOrganizationServiceAccessStatusRequest, output: ListOrganizationServiceAccessStatusResponse, kind: :request},
      {name: :list_peerings, input: ListPeeringsRequest, output: ListPeeringsResponse, kind: :request},
      {name: :list_sse_connects, input: ListSseConnectsRequest, output: ListSseConnectsResponse, kind: :request},
      {name: :list_sse_connect_transit_gateway_attachments, input: ListSseConnectTransitGatewayAttachmentsRequest, output: ListSseConnectTransitGatewayAttachmentsResponse, kind: :request},
      {name: :list_sse_regions, input: ListSSERegionsRequest, output: ListSSERegionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_attachment_routing_policy_label, input: PutAttachmentRoutingPolicyLabelRequest, output: PutAttachmentRoutingPolicyLabelResponse, kind: :request},
      {name: :put_core_network_policy, input: PutCoreNetworkPolicyRequest, output: PutCoreNetworkPolicyResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :register_transit_gateway, input: RegisterTransitGatewayRequest, output: RegisterTransitGatewayResponse, kind: :request},
      {name: :reject_attachment, input: RejectAttachmentRequest, output: RejectAttachmentResponse, kind: :request},
      {name: :remove_attachment_routing_policy_label, input: RemoveAttachmentRoutingPolicyLabelRequest, output: RemoveAttachmentRoutingPolicyLabelResponse, kind: :request},
      {name: :restore_core_network_policy_version, input: RestoreCoreNetworkPolicyVersionRequest, output: RestoreCoreNetworkPolicyVersionResponse, kind: :request},
      {name: :start_core_network_policy_dry_run, input: StartCoreNetworkPolicyDryRunRequest, output: StartCoreNetworkPolicyDryRunResponse, kind: :request},
      {name: :start_organization_service_access_update, input: StartOrganizationServiceAccessUpdateRequest, output: StartOrganizationServiceAccessUpdateResponse, kind: :request},
      {name: :start_route_analysis, input: StartRouteAnalysisRequest, output: StartRouteAnalysisResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_attachment_nat_configuration, input: UpdateAttachmentNatConfigurationRequest, output: UpdateAttachmentNatConfigurationResponse, kind: :request},
      {name: :update_connection, input: UpdateConnectionRequest, output: UpdateConnectionResponse, kind: :request},
      {name: :update_context_store, input: UpdateContextStoreRequest, output: UpdateContextStoreResponse, kind: :request},
      {name: :update_core_network, input: UpdateCoreNetworkRequest, output: UpdateCoreNetworkResponse, kind: :request},
      {name: :update_device, input: UpdateDeviceRequest, output: UpdateDeviceResponse, kind: :request},
      {name: :update_direct_connect_gateway_attachment, input: UpdateDirectConnectGatewayAttachmentRequest, output: UpdateDirectConnectGatewayAttachmentResponse, kind: :request},
      {name: :update_global_network, input: UpdateGlobalNetworkRequest, output: UpdateGlobalNetworkResponse, kind: :request},
      {name: :update_link, input: UpdateLinkRequest, output: UpdateLinkResponse, kind: :request},
      {name: :update_network_resource_metadata, input: UpdateNetworkResourceMetadataRequest, output: UpdateNetworkResourceMetadataResponse, kind: :request},
      {name: :update_network_scope, input: UpdateNetworkScopeRequest, output: UpdateNetworkScopeResponse, kind: :request},
      {name: :update_site, input: UpdateSiteRequest, output: UpdateSiteResponse, kind: :request},
      {name: :update_sse_connect, input: UpdateSseConnectRequest, output: UpdateSseConnectResponse, kind: :request},
      {name: :update_vpc_attachment, input: UpdateVpcAttachmentRequest, output: UpdateVpcAttachmentResponse, kind: :request},
    }
  end
end
