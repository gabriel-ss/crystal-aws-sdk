require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::NetworkManager
  # Specifies a location in Amazon Web Services.
  class AWSLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Zone that the device is located in. Specify the ID of an
    # Availability Zone, Local Zone, Wavelength Zone, or an Outpost.
    member zone : ::String, "Zone"

    # The Amazon Resource Name (ARN) of the subnet that the device is
    # located in.
    member subnet_arn : ::String, "SubnetArn"

    define_shape_methods
  end

  class AcceptAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the attachment.
    member attachment_id : ::String, "AttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttachmentId"}

    define_shape_methods
  end

  class AcceptAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response to the attachment request.
    member attachment : AWS::NetworkManager::Attachment, "Attachment"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # A prerequisite that you must complete before you retry the request.
    # Only the network scope operations return this value. Branch on this
    # value rather than on `Message`. These are the same codes that a
    # network scope and a network scope principal carry in `StateReason`, so
    # a prerequisite that is missing when you make the request and one that
    # is found to be missing later are reported the same way.
    member reason_code : (AWS::NetworkManager::ErrorReasonCode | ::String), "ReasonCode", converter: AWS::NetworkManager::Converters::ErrorReasonCode

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Describes the current status of an account within an Amazon Web Services
  # Organization, including service-linked roles (SLRs).
  class AccountStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of an account within the Amazon Web Services Organization.
    member account_id : ::String, "AccountId"

    # The status of SLR deployment for the account.
    member slr_deployment_status : ::String, "SLRDeploymentStatus"

    define_shape_methods
  end

  class AssociateConnectPeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of your global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the Connect peer.
    member connect_peer_id : ::String, "ConnectPeerId", required: true

    # **Required.**
    # The ID of the device.
    member device_id : ::String, "DeviceId", required: true

    # The ID of the link.
    member link_id : ::String, "LinkId"

    define_shape_methods
  end

  class AssociateConnectPeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response to the Connect peer request.
    member connect_peer_association : AWS::NetworkManager::ConnectPeerAssociation, "ConnectPeerAssociation"

    define_shape_methods
  end

  class AssociateContextStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the context store.
    member context_store_id : ::String, "ContextStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "ContextStoreId"}

    # The Amazon Resource Name (ARN) of the transit gateway to associate
    # with the context store.
    member transit_gateway_arn : ::String, "TransitGatewayArn"

    define_shape_methods
  end

  class AssociateContextStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the context store association.
    member context_store_association : AWS::NetworkManager::ContextStoreAssociation, "ContextStoreAssociation"

    define_shape_methods
  end

  class AssociateCustomerGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the customer gateway.
    member customer_gateway_arn : ::String, "CustomerGatewayArn", required: true

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the device.
    member device_id : ::String, "DeviceId", required: true

    # The ID of the link.
    member link_id : ::String, "LinkId"

    define_shape_methods
  end

  class AssociateCustomerGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The customer gateway association.
    member customer_gateway_association : AWS::NetworkManager::CustomerGatewayAssociation, "CustomerGatewayAssociation"

    define_shape_methods
  end

  class AssociateLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the device.
    member device_id : ::String, "DeviceId", required: true

    # **Required.**
    # The ID of the link.
    member link_id : ::String, "LinkId", required: true

    define_shape_methods
  end

  class AssociateLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The link association.
    member link_association : AWS::NetworkManager::LinkAssociation, "LinkAssociation"

    define_shape_methods
  end

  class AssociateNetworkScopePrincipalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the network scope to associate the principal with.
    member network_scope_id : ::String, "NetworkScopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkScopeId"}

    # **Required.**
    # The 12-digit ID of the AWS account to associate with the network
    # scope.
    member principal : ::String, "Principal", required: true

    define_shape_methods
  end

  class AssociateNetworkScopePrincipalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the network scope.
    member network_scope_id : ::String, "NetworkScopeId", required: true

    # **Required.**
    # The principal.
    member principal : ::String, "Principal", required: true

    # **Required.**
    # The AWS Regions of the network scope. A principal always has all of
    # the Regions of the network scope. To see whether the account is
    # covered in each Region, call `ListNetworkScopePrincipals`.
    member principal_regions : ::Array(::String), "PrincipalRegions", required: true

    # **Required.**
    # The state of the principal, which is `ASSOCIATING` while the
    # association is being applied.
    member state : (AWS::NetworkManager::NetworkScopePrincipalState | ::String), "State", converter: AWS::NetworkManager::Converters::NetworkScopePrincipalState, required: true

    # The reason for the current state of the principal, if a reason
    # applies.
    member state_reason : AWS::NetworkManager::NetworkScopePrincipalStateReason, "StateReason"

    define_shape_methods
  end

  class AssociateTransitGatewayConnectPeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the Connect peer.
    member transit_gateway_connect_peer_arn : ::String, "TransitGatewayConnectPeerArn", required: true

    # **Required.**
    # The ID of the device.
    member device_id : ::String, "DeviceId", required: true

    # The ID of the link.
    member link_id : ::String, "LinkId"

    define_shape_methods
  end

  class AssociateTransitGatewayConnectPeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The transit gateway Connect peer association.
    member transit_gateway_connect_peer_association : AWS::NetworkManager::TransitGatewayConnectPeerAssociation, "TransitGatewayConnectPeerAssociation"

    define_shape_methods
  end

  # Describes a core network attachment.
  class Attachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId"

    # The ARN of a core network.
    member core_network_arn : ::String, "CoreNetworkArn"

    # The ID of the attachment.
    member attachment_id : ::String, "AttachmentId"

    # The ID of the attachment account owner.
    member owner_account_id : ::String, "OwnerAccountId"

    # The type of attachment.
    member attachment_type : (AWS::NetworkManager::AttachmentType | ::String), "AttachmentType", converter: AWS::NetworkManager::Converters::AttachmentType

    # The state of the attachment.
    member state : (AWS::NetworkManager::AttachmentState | ::String), "State", converter: AWS::NetworkManager::Converters::AttachmentState

    # The Region where the edge is located. This is returned for all
    # attachment types except a Direct Connect gateway attachment, which
    # instead returns `EdgeLocations`.
    member edge_location : ::String, "EdgeLocation"

    # The edge locations that the Direct Connect gateway is associated with.
    # This is returned only for Direct Connect gateway attachments. All
    # other attachment types retrun `EdgeLocation`.
    member edge_locations : ::Array(::String), "EdgeLocations"

    # The attachment resource ARN.
    member resource_arn : ::String, "ResourceArn"

    # The policy rule number associated with the attachment.
    member attachment_policy_rule_number : ::Int32, "AttachmentPolicyRuleNumber"

    # The name of the segment attachment.
    member segment_name : ::String, "SegmentName"

    # The name of the network function group.
    member network_function_group_name : ::String, "NetworkFunctionGroupName"

    # The state of NAT gateway support on the attachment. This is returned
    # only to the core network owner for attachment types that support NAT.
    member nat_gateway_support : (AWS::NetworkManager::NatGatewaySupportState | ::String), "NatGatewaySupport", converter: AWS::NetworkManager::Converters::NatGatewaySupportState

    # Indicates whether the core network installs system routes for the NAT
    # CIDR blocks of the attachment's NAT rules. This is returned only to
    # the core network owner for attachment types that support NAT.
    member nat_system_route_support : ::Bool, "NatSystemRouteSupport"

    # The tags associated with the attachment.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # The attachment to move from one segment to another.
    member proposed_segment_change : AWS::NetworkManager::ProposedSegmentChange, "ProposedSegmentChange"

    # Describes a proposed change to a network function group associated
    # with the attachment.
    member proposed_network_function_group_change : AWS::NetworkManager::ProposedNetworkFunctionGroupChange, "ProposedNetworkFunctionGroupChange"

    # The timestamp when the attachment was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the attachment was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Describes the error associated with the attachment request.
    member last_modification_errors : ::Array(AWS::NetworkManager::AttachmentError), "LastModificationErrors"

    define_shape_methods
  end

  # Describes the error associated with an attachment request.
  class AttachmentError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code for the attachment request.
    member code : (AWS::NetworkManager::AttachmentErrorCode | ::String), "Code", converter: AWS::NetworkManager::Converters::AttachmentErrorCode

    # The message associated with the error `code`.
    member message : ::String, "Message"

    # The ARN of the requested attachment resource.
    member resource_arn : ::String, "ResourceArn"

    # The ID of the attachment request.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::AttachmentErrorCode, AttachmentErrorCode,
    {VpcNotFound, "VPC_NOT_FOUND", ""},
    {SubnetNotFound, "SUBNET_NOT_FOUND", ""},
    {SubnetDuplicatedInAvailabilityZone, "SUBNET_DUPLICATED_IN_AVAILABILITY_ZONE", ""},
    {SubnetNoFreeAddresses, "SUBNET_NO_FREE_ADDRESSES", ""},
    {SubnetUnsupportedAvailabilityZone, "SUBNET_UNSUPPORTED_AVAILABILITY_ZONE", ""},
    {SubnetNoIpv6Cidrs, "SUBNET_NO_IPV6_CIDRS", ""},
    {SecurityGroupReferencingUnsupportedAvailabilityZone, "SECURITY_GROUP_REFERENCING_UNSUPPORTED_AVAILABILITY_ZONE", ""},
    {VpnConnectionNotFound, "VPN_CONNECTION_NOT_FOUND", ""},
    {MaximumNoEncapLimitExceeded, "MAXIMUM_NO_ENCAP_LIMIT_EXCEEDED", ""},
    {DirectConnectGatewayNotFound, "DIRECT_CONNECT_GATEWAY_NOT_FOUND", ""},
    {DirectConnectGatewayExistingAttachments, "DIRECT_CONNECT_GATEWAY_EXISTING_ATTACHMENTS", ""},
    {DirectConnectGatewayNoPrivateVif, "DIRECT_CONNECT_GATEWAY_NO_PRIVATE_VIF", ""},
    {VpnExistingAssociations, "VPN_EXISTING_ASSOCIATIONS", ""},
    {VpnStaticRoutesNatUnsupported, "VPN_STATIC_ROUTES_NAT_UNSUPPORTED", ""},
    {VpcUnsupportedFeatures, "VPC_UNSUPPORTED_FEATURES", ""},
    {DirectConnectGatewayTopologyRestrictions, "DIRECT_CONNECT_GATEWAY_TOPOLOGY_RESTRICTIONS", ""},
    {CreationFailed, "CREATION_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {DeletionFailed, "DELETION_FAILED", ""},
  )

  # Describes the NAT configuration of a core network attachment.
  class AttachmentNatConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the attachment.
    member attachment_id : ::String, "AttachmentId"

    # The state of NAT gateway support on the attachment.
    member nat_gateway_support : (AWS::NetworkManager::NatGatewaySupportState | ::String), "NatGatewaySupport", converter: AWS::NetworkManager::Converters::NatGatewaySupportState

    # Indicates whether the core network installs system routes for the NAT
    # CIDR blocks of the attachment's NAT rules.
    member nat_system_route_support : ::Bool, "NatSystemRouteSupport"

    # The NAT rules of the attachment.
    member nat_gateway_rules : ::Array(AWS::NetworkManager::NatRule), "NatGatewayRules"

    define_shape_methods
  end

  # Summary information about routing policy associations for an attachment.
  class AttachmentRoutingPolicyAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the attachment associated with the routing policy.
    member attachment_id : ::String, "AttachmentId"

    # The list of routing policies that are pending association with the
    # attachment.
    member pending_routing_policies : ::Array(::String), "PendingRoutingPolicies"

    # The list of routing policies currently associated with the attachment.
    member associated_routing_policies : ::Array(::String), "AssociatedRoutingPolicies"

    # The routing policy label associated with the attachment.
    member routing_policy_label : ::String, "RoutingPolicyLabel"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::AttachmentState, AttachmentState,
    {Rejected, "REJECTED", ""},
    {PendingAttachmentAcceptance, "PENDING_ATTACHMENT_ACCEPTANCE", ""},
    {Creating, "CREATING", ""},
    {Failed, "FAILED", ""},
    {Available, "AVAILABLE", ""},
    {Updating, "UPDATING", ""},
    {PendingNetworkUpdate, "PENDING_NETWORK_UPDATE", ""},
    {PendingTagAcceptance, "PENDING_TAG_ACCEPTANCE", ""},
    {Deleting, "DELETING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::AttachmentType, AttachmentType,
    {Connect, "CONNECT", ""},
    {SiteToSiteVpn, "SITE_TO_SITE_VPN", ""},
    {Vpc, "VPC", ""},
    {DirectConnectGateway, "DIRECT_CONNECT_GATEWAY", ""},
    {TransitGatewayRouteTable, "TRANSIT_GATEWAY_ROUTE_TABLE", ""},
  )

  # Describes bandwidth information.
  class Bandwidth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Upload speed in Mbps.
    member upload_speed : ::Int32, "UploadSpeed"

    # Download speed in Mbps.
    member download_speed : ::Int32, "DownloadSpeed"

    define_shape_methods
  end

  # Describes the BGP options.
  class BgpOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Peer ASN of the BGP.
    member peer_asn : ::Int64, "PeerAsn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ChangeAction, ChangeAction,
    {Add, "ADD", ""},
    {Modify, "MODIFY", ""},
    {Remove, "REMOVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ChangeSetState, ChangeSetState,
    {PendingGeneration, "PENDING_GENERATION", ""},
    {FailedGeneration, "FAILED_GENERATION", ""},
    {ReadyToExecute, "READY_TO_EXECUTE", ""},
    {Executing, "EXECUTING", ""},
    {ExecutionSucceeded, "EXECUTION_SUCCEEDED", ""},
    {OutOfDate, "OUT_OF_DATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ChangeStatus, ChangeStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ChangeType, ChangeType,
    {CoreNetworkSegment, "CORE_NETWORK_SEGMENT", ""},
    {NetworkFunctionGroup, "NETWORK_FUNCTION_GROUP", ""},
    {CoreNetworkEdge, "CORE_NETWORK_EDGE", ""},
    {AttachmentMapping, "ATTACHMENT_MAPPING", ""},
    {AttachmentRoutePropagation, "ATTACHMENT_ROUTE_PROPAGATION", ""},
    {AttachmentRouteStatic, "ATTACHMENT_ROUTE_STATIC", ""},
    {RoutingPolicy, "ROUTING_POLICY", ""},
    {RoutingPolicySegmentAssociation, "ROUTING_POLICY_SEGMENT_ASSOCIATION", ""},
    {RoutingPolicyEdgeAssociation, "ROUTING_POLICY_EDGE_ASSOCIATION", ""},
    {RoutingPolicyAttachmentAssociation, "ROUTING_POLICY_ATTACHMENT_ASSOCIATION", ""},
    {CoreNetworkConfiguration, "CORE_NETWORK_CONFIGURATION", ""},
    {SegmentsConfiguration, "SEGMENTS_CONFIGURATION", ""},
    {SegmentActionsConfiguration, "SEGMENT_ACTIONS_CONFIGURATION", ""},
    {AttachmentPoliciesConfiguration, "ATTACHMENT_POLICIES_CONFIGURATION", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The resource type.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # There was a conflict processing the request. Updating or deleting the
  # resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Describes a core network Connect attachment.
  class ConnectAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attachment details.
    member attachment : AWS::NetworkManager::Attachment, "Attachment"

    # The ID of the transport attachment.
    member transport_attachment_id : ::String, "TransportAttachmentId"

    # Options for connecting an attachment.
    member options : AWS::NetworkManager::ConnectAttachmentOptions, "Options"

    define_shape_methods
  end

  # Describes a core network Connect attachment options.
  class ConnectAttachmentOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The protocol used for the attachment connection.
    member protocol : (AWS::NetworkManager::TunnelProtocol | ::String), "Protocol", converter: AWS::NetworkManager::Converters::TunnelProtocol

    define_shape_methods
  end

  # Describes a core network Connect peer.
  class ConnectPeer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId"

    # The ID of the attachment to connect.
    member connect_attachment_id : ::String, "ConnectAttachmentId"

    # The ID of the Connect peer.
    member connect_peer_id : ::String, "ConnectPeerId"

    # The Connect peer Regions where edges are located.
    member edge_location : ::String, "EdgeLocation"

    # The state of the Connect peer.
    member state : (AWS::NetworkManager::ConnectPeerState | ::String), "State", converter: AWS::NetworkManager::Converters::ConnectPeerState

    # The timestamp when the Connect peer was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The configuration of the Connect peer.
    member configuration : AWS::NetworkManager::ConnectPeerConfiguration, "Configuration"

    # The list of key-value tags associated with the Connect peer.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # The subnet ARN for the Connect peer. This only applies only when the
    # protocol is NO_ENCAP.
    member subnet_arn : ::String, "SubnetArn"

    # Describes the error associated with the attachment request.
    member last_modification_errors : ::Array(AWS::NetworkManager::ConnectPeerError), "LastModificationErrors"

    define_shape_methods
  end

  # Describes a core network Connect peer association.
  class ConnectPeerAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Connect peer.
    member connect_peer_id : ::String, "ConnectPeerId"

    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId"

    # The ID of the device to connect to.
    member device_id : ::String, "DeviceId"

    # The ID of the link.
    member link_id : ::String, "LinkId"

    # The state of the Connect peer association.
    member state : (AWS::NetworkManager::ConnectPeerAssociationState | ::String), "State", converter: AWS::NetworkManager::Converters::ConnectPeerAssociationState

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ConnectPeerAssociationState, ConnectPeerAssociationState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Describes a core network BGP configuration.
  class ConnectPeerBgpConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ASN of the Coret Network.
    member core_network_asn : ::Int64, "CoreNetworkAsn"

    # The ASN of the Connect peer.
    member peer_asn : ::Int64, "PeerAsn"

    # The address of a core network.
    member core_network_address : ::String, "CoreNetworkAddress"

    # The address of a core network Connect peer.
    member peer_address : ::String, "PeerAddress"

    define_shape_methods
  end

  # Describes a core network Connect peer configuration.
  class ConnectPeerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP address of a core network.
    member core_network_address : ::String, "CoreNetworkAddress"

    # The IP address of the Connect peer.
    member peer_address : ::String, "PeerAddress"

    # The inside IP addresses used for a Connect peer configuration.
    member inside_cidr_blocks : ::Array(::String), "InsideCidrBlocks"

    # The protocol used for a Connect peer configuration.
    member protocol : (AWS::NetworkManager::TunnelProtocol | ::String), "Protocol", converter: AWS::NetworkManager::Converters::TunnelProtocol

    # The Connect peer BGP configurations.
    member bgp_configurations : ::Array(AWS::NetworkManager::ConnectPeerBgpConfiguration), "BgpConfigurations"

    define_shape_methods
  end

  # Describes an error associated with a Connect peer request
  class ConnectPeerError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code for the Connect peer request.
    member code : (AWS::NetworkManager::ConnectPeerErrorCode | ::String), "Code", converter: AWS::NetworkManager::Converters::ConnectPeerErrorCode

    # The message associated with the error `code`.
    member message : ::String, "Message"

    # The ARN of the requested Connect peer resource.
    member resource_arn : ::String, "ResourceArn"

    # The ID of the Connect peer request.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ConnectPeerErrorCode, ConnectPeerErrorCode,
    {EdgeLocationNoFreeIps, "EDGE_LOCATION_NO_FREE_IPS", ""},
    {EdgeLocationPeerDuplicate, "EDGE_LOCATION_PEER_DUPLICATE", ""},
    {SubnetNotFound, "SUBNET_NOT_FOUND", ""},
    {IpOutsideSubnetCidrRange, "IP_OUTSIDE_SUBNET_CIDR_RANGE", ""},
    {InvalidInsideCidrBlock, "INVALID_INSIDE_CIDR_BLOCK", ""},
    {NoAssociatedCidrBlock, "NO_ASSOCIATED_CIDR_BLOCK", ""},
    {CreationFailed, "CREATION_FAILED", ""},
    {DeletionFailed, "DELETION_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ConnectPeerState, ConnectPeerState,
    {Creating, "CREATING", ""},
    {Failed, "FAILED", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
  )

  # Summary description of a Connect peer.
  class ConnectPeerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId"

    # The ID of a Connect peer attachment.
    member connect_attachment_id : ::String, "ConnectAttachmentId"

    # The ID of a Connect peer.
    member connect_peer_id : ::String, "ConnectPeerId"

    # The Region where the edge is located.
    member edge_location : ::String, "EdgeLocation"

    # The state of a Connect peer.
    member connect_peer_state : (AWS::NetworkManager::ConnectPeerState | ::String), "ConnectPeerState", converter: AWS::NetworkManager::Converters::ConnectPeerState

    # The timestamp when a Connect peer was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The list of key-value tags associated with the Connect peer summary.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # The subnet ARN for the Connect peer summary.
    member subnet_arn : ::String, "SubnetArn"

    define_shape_methods
  end

  # Describes a connection.
  class Connection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the connection.
    member connection_id : ::String, "ConnectionId"

    # The Amazon Resource Name (ARN) of the connection.
    member connection_arn : ::String, "ConnectionArn"

    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId"

    # The ID of the first device in the connection.
    member device_id : ::String, "DeviceId"

    # The ID of the second device in the connection.
    member connected_device_id : ::String, "ConnectedDeviceId"

    # The ID of the link for the first device in the connection.
    member link_id : ::String, "LinkId"

    # The ID of the link for the second device in the connection.
    member connected_link_id : ::String, "ConnectedLinkId"

    # The description of the connection.
    member description : ::String, "Description"

    # The date and time that the connection was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The state of the connection.
    member state : (AWS::NetworkManager::ConnectionState | ::String), "State", converter: AWS::NetworkManager::Converters::ConnectionState

    # The tags for the connection.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods
  end

  # Describes connection health.
  class ConnectionHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The connection type.
    member type_ : (AWS::NetworkManager::ConnectionType | ::String), "Type", converter: AWS::NetworkManager::Converters::ConnectionType

    # The connection status.
    member status : (AWS::NetworkManager::ConnectionStatus | ::String), "Status", converter: AWS::NetworkManager::Converters::ConnectionStatus

    # The time the status was last updated.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ConnectionState, ConnectionState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ConnectionStatus, ConnectionStatus,
    {Up, "UP", ""},
    {Down, "DOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ConnectionType, ConnectionType,
    {Bgp, "BGP", ""},
    {Ipsec, "IPSEC", ""},
  )

  # Describes a context entry that was added to or removed from a context
  # store.
  class ContextChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of change. The possible values are the following:
    #
    # - `ADDED`: The context entry was added to the context store.
    # - `REMOVED`: The context entry was removed from the context store.
    member change_type : (AWS::NetworkManager::ContextChangeType | ::String), "ChangeType", converter: AWS::NetworkManager::Converters::ContextChangeType

    # The context entry that was added or removed.
    member context : AWS::NetworkManager::ContextEntry, "Context"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ContextChangeType, ContextChangeType,
    {Added, "ADDED", ""},
    {Removed, "REMOVED", ""},
  )

  # Describes a context entry in a context store. A context entry describes
  # a resource, such as a security group, subnet, or attachment.
  class ContextEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the context entry.
    member context_id : ::String, "ContextId"

    # The type of the context entry, for example `SegmentId`, `Subnet`, or
    # `Attachment`.
    member context_type : ::String, "ContextType"

    # The type of the segment, for example `SecurityGroup`. Network Manager
    # returns this value only when the context type is `SegmentId`.
    member segment_type : ::String, "SegmentType"

    # The ID of the resource, for example a security group ID, subnet ID, or
    # transit gateway attachment ID.
    member public_id : ::String, "PublicId"

    # The Amazon Web Services Region of the resource.
    member region : ::String, "Region"

    # The ID of the Availability Zone of the resource, for example
    # `use1-az2`. Network Manager returns this value only when the context
    # type is `Subnet`.
    member availability_zone : ::String, "AvailabilityZone"

    # The type of the attachment, for example `VPC`. Network Manager returns
    # this value only when the context type is `Attachment`.
    member attachment_type : ::String, "AttachmentType"

    define_shape_methods
  end

  # Describes a context store.
  class ContextStore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the global network that the context store belongs to.
    member global_network_id : ::String, "GlobalNetworkId"

    # The ID of the context store.
    member context_store_id : ::String, "ContextStoreId"

    # The Amazon Resource Name (ARN) of the context store.
    member context_store_arn : ::String, "ContextStoreArn"

    # The description of the context store.
    member description : ::String, "Description"

    # The date and time that the context store was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The state of the context store. The possible values are the following:
    #
    # - `PENDING`: The context store is being created.
    # - `AVAILABLE`: The context store is ready to use.
    # - `UPDATING`: The context store is being updated.
    # - `DELETING`: The context store is being deleted.
    # - `DELETED`: The context store is deleted.
    member state : (AWS::NetworkManager::ContextStoreState | ::String), "State", converter: AWS::NetworkManager::Converters::ContextStoreState

    # The tags associated with the context store.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods
  end

  # Describes the association between a context store and a transit gateway.
  class ContextStoreAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the context store.
    member context_store_id : ::String, "ContextStoreId"

    # The Amazon Resource Name (ARN) of the transit gateway.
    member transit_gateway_arn : ::String, "TransitGatewayArn"

    # The date and time that the association was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The state of the association. The possible values are the following:
    #
    # - `ASSOCIATING`: The transit gateway is being associated with the
    #   context store.
    # - `ASSOCIATED`: The transit gateway is associated with the context
    #   store.
    # - `DISASSOCIATING`: The transit gateway is being disassociated from
    #   the context store.
    # - `FAILED`: The association failed. To remove it, disassociate the
    #   transit gateway.
    member state : (AWS::NetworkManager::ContextStoreAssociationState | ::String), "State", converter: AWS::NetworkManager::Converters::ContextStoreAssociationState

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ContextStoreAssociationState, ContextStoreAssociationState,
    {Associating, "ASSOCIATING", ""},
    {Associated, "ASSOCIATED", ""},
    {Disassociating, "DISASSOCIATING", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ContextStoreState, ContextStoreState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Describes a core network.
  class CoreNetwork
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the global network that your core network is a part of.
    member global_network_id : ::String, "GlobalNetworkId"

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId"

    # The ARN of a core network.
    member core_network_arn : ::String, "CoreNetworkArn"

    # The description of a core network.
    member description : ::String, "Description"

    # The timestamp when a core network was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current state of a core network.
    member state : (AWS::NetworkManager::CoreNetworkState | ::String), "State", converter: AWS::NetworkManager::Converters::CoreNetworkState

    # The segments within a core network.
    member segments : ::Array(AWS::NetworkManager::CoreNetworkSegment), "Segments"

    # The network function groups associated with a core network.
    member network_function_groups : ::Array(AWS::NetworkManager::CoreNetworkNetworkFunctionGroup), "NetworkFunctionGroups"

    # The edges within a core network.
    member edges : ::Array(AWS::NetworkManager::CoreNetworkEdge), "Edges"

    # The list of key-value tags associated with a core network.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods
  end

  # Details describing a core network change.
  class CoreNetworkChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of change.
    member type_ : (AWS::NetworkManager::ChangeType | ::String), "Type", converter: AWS::NetworkManager::Converters::ChangeType

    # The action to take for a core network.
    member action : (AWS::NetworkManager::ChangeAction | ::String), "Action", converter: AWS::NetworkManager::Converters::ChangeAction

    # The resource identifier.
    member identifier : ::String, "Identifier"

    # The previous values for a core network.
    member previous_values : AWS::NetworkManager::CoreNetworkChangeValues, "PreviousValues"

    # The new value for a core network
    member new_values : AWS::NetworkManager::CoreNetworkChangeValues, "NewValues"

    # Uniquely identifies the path for a change within the changeset. For
    # example, the `IdentifierPath` for a core network segment change might
    # be `"CORE_NETWORK_SEGMENT/us-east-1/devsegment"`.
    member identifier_path : ::String, "IdentifierPath"

    define_shape_methods
  end

  # Describes a core network change event. This can be a change to a
  # segment, attachment, route, etc.
  class CoreNetworkChangeEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the type of change event.
    member type_ : (AWS::NetworkManager::ChangeType | ::String), "Type", converter: AWS::NetworkManager::Converters::ChangeType

    # The action taken for the change event.
    member action : (AWS::NetworkManager::ChangeAction | ::String), "Action", converter: AWS::NetworkManager::Converters::ChangeAction

    # Uniquely identifies the path for a change within the changeset. For
    # example, the `IdentifierPath` for a core network segment change might
    # be `"CORE_NETWORK_SEGMENT/us-east-1/devsegment"`.
    member identifier_path : ::String, "IdentifierPath"

    # The timestamp for an event change in status.
    member event_time : ::Time, "EventTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the core network change event.
    member status : (AWS::NetworkManager::ChangeStatus | ::String), "Status", converter: AWS::NetworkManager::Converters::ChangeStatus

    # Details of the change event.
    member values : AWS::NetworkManager::CoreNetworkChangeEventValues, "Values"

    define_shape_methods
  end

  # Describes a core network change event.
  class CoreNetworkChangeEventValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The edge location for the core network change event.
    member edge_location : ::String, "EdgeLocation"

    # The edge location of the peer in a core network change event.
    member peer_edge_location : ::String, "PeerEdgeLocation"

    # The routing policy direction (inbound/outbound) in a core network
    # change event.
    member routing_policy_direction : (AWS::NetworkManager::RoutingPolicyDirection | ::String), "RoutingPolicyDirection", converter: AWS::NetworkManager::Converters::RoutingPolicyDirection

    # The segment name if the change event is associated with a segment.
    member segment_name : ::String, "SegmentName"

    # The changed network function group name.
    member network_function_group_name : ::String, "NetworkFunctionGroupName"

    # The ID of the attachment if the change event is associated with an
    # attachment.
    member attachment_id : ::String, "AttachmentId"

    # For a `STATIC_ROUTE` event, this is the IP address.
    member cidr : ::String, "Cidr"

    # The names of the routing policies and other association details in a
    # core network change event.
    member routing_policy_association_details : ::Array(AWS::NetworkManager::RoutingPolicyAssociationDetail), "RoutingPolicyAssociationDetails"

    define_shape_methods
  end

  # Describes a core network change.
  class CoreNetworkChangeValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of the segments in a core network.
    member segment_name : ::String, "SegmentName"

    # The network function group name if the change event is associated with
    # a network function group.
    member network_function_group_name : ::String, "NetworkFunctionGroupName"

    # The Regions where edges are located in a core network.
    member edge_locations : ::Array(::String), "EdgeLocations"

    # The ASN of a core network.
    member asn : ::Int64, "Asn"

    # The IP addresses used for a core network.
    member cidr : ::String, "Cidr"

    # The ID of the destination.
    member destination_identifier : ::String, "DestinationIdentifier"

    # The inside IP addresses used for core network change values.
    member inside_cidr_blocks : ::Array(::String), "InsideCidrBlocks"

    # The shared segments for a core network change value.
    member shared_segments : ::Array(::String), "SharedSegments"

    # Describes the service insertion action.
    member service_insertion_actions : ::Array(AWS::NetworkManager::ServiceInsertionAction), "ServiceInsertionActions"

    # Indicates whether Equal Cost Multipath (ECMP) is enabled for the core
    # network.
    member vpn_ecmp_support : ::Bool, "VpnEcmpSupport", default: false

    # Indicates whether public DNS support is supported. The default is
    # `true`.
    member dns_support : ::Bool, "DnsSupport", default: false

    # Indicates whether security group referencing is enabled for the core
    # network.
    member security_group_referencing_support : ::Bool, "SecurityGroupReferencingSupport", default: false

    # The routing policy direction (inbound/outbound) in the core network
    # change values.
    member routing_policy_direction : (AWS::NetworkManager::RoutingPolicyDirection | ::String), "RoutingPolicyDirection", converter: AWS::NetworkManager::Converters::RoutingPolicyDirection

    # The routing policy configuration in the core network change values.
    member routing_policy : ::String, "RoutingPolicy"

    # The edge locations of peers in the core network change values.
    member peer_edge_locations : ::Array(::String), "PeerEdgeLocations"

    # The attachment identifier in the core network change values.
    member attachment_id : ::String, "AttachmentId"

    # The names of the routing policies and other association details in the
    # core network change values.
    member routing_policy_association_details : ::Array(AWS::NetworkManager::RoutingPolicyAssociationDetail), "RoutingPolicyAssociationDetails"

    # The change in multipath resilience configuration in the core network
    # change values.
    member multipath_resilience : AWS::NetworkManager::MultipathResilienceChangeValues, "MultipathResilience"

    define_shape_methods
  end

  # Describes a core network edge.
  class CoreNetworkEdge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Region where a core network edge is located.
    member edge_location : ::String, "EdgeLocation"

    # The ASN of a core network edge.
    member asn : ::Int64, "Asn"

    # The inside IP addresses used for core network edges.
    member inside_cidr_blocks : ::Array(::String), "InsideCidrBlocks"

    define_shape_methods
  end

  # Describes a network function group.
  class CoreNetworkNetworkFunctionGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the network function group.
    member name : ::String, "Name"

    # The core network edge locations.
    member edge_locations : ::Array(::String), "EdgeLocations"

    # The segments associated with the network function group.
    member segments : AWS::NetworkManager::ServiceInsertionSegments, "Segments"

    define_shape_methods
  end

  # Describes a core network
  class CoreNetworkNetworkFunctionGroupIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the core network.
    member core_network_id : ::String, "CoreNetworkId"

    # The network function group name.
    member network_function_group_name : ::String, "NetworkFunctionGroupName"

    # The location for the core network edge.
    member edge_location : ::String, "EdgeLocation"

    define_shape_methods
  end

  # Describes a core network policy. You can have only one LIVE Core Policy.
  class CoreNetworkPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId"

    # The ID of the policy version.
    member policy_version_id : ::Int32, "PolicyVersionId"

    # Whether a core network policy is the current LIVE policy or the most
    # recently submitted policy.
    member alias_ : (AWS::NetworkManager::CoreNetworkPolicyAlias | ::String), "Alias", converter: AWS::NetworkManager::Converters::CoreNetworkPolicyAlias

    # The description of a core network policy.
    member description : ::String, "Description"

    # The timestamp when a core network policy was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The state of a core network policy.
    member change_set_state : (AWS::NetworkManager::ChangeSetState | ::String), "ChangeSetState", converter: AWS::NetworkManager::Converters::ChangeSetState

    # Describes any errors in a core network policy.
    member policy_errors : ::Array(AWS::NetworkManager::CoreNetworkPolicyError), "PolicyErrors"

    # Describes a core network policy.
    member policy_document : ::String, "PolicyDocument"

    # The state of the dry run for the policy version.
    #
    # Possible values:
    #
    # `PENDING` - The dry run is in progress.
    #
    # `AVAILABLE` - The dry run results are ready.
    #
    # `STALE` - The dry run no longer reflects the current state of the core
    # network. To get current results, start a new dry run.
    #
    # `FAILED` - The dry run failed. For the reason, see
    # `DryRunFailureReason`.
    member dry_run_state : (AWS::NetworkManager::DryRunState | ::String), "DryRunState", converter: AWS::NetworkManager::Converters::DryRunState

    # The timestamp when the dry run state of the policy version was last
    # updated.
    member dry_run_updated_at : ::Time, "DryRunUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The reason that the dry run failed. The service returns this value
    # only when `DryRunState` is `FAILED`.
    member dry_run_failure_reason : ::String, "DryRunFailureReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::CoreNetworkPolicyAlias, CoreNetworkPolicyAlias,
    {Live, "LIVE", ""},
    {Latest, "LATEST", ""},
  )

  # Provides details about an error in a core network policy.
  class CoreNetworkPolicyError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code associated with a core network policy error.
    member error_code : ::String, "ErrorCode", required: true

    # **Required.**
    # The message associated with a core network policy error code.
    member message : ::String, "Message", required: true

    # The JSON path where the error was discovered in the policy document.
    member path : ::String, "Path"

    define_shape_methods
  end

  struct CoreNetworkPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # Describes a core network policy exception.
    member errors : ::Array(AWS::NetworkManager::CoreNetworkPolicyError), "Errors"

    define_shape_methods
  end

  # Describes a core network policy exception.
  class CoreNetworkPolicyException < ServiceError
    json_error CoreNetworkPolicyExceptionPayload, message: message, message_key: "Message"
  end

  # Describes a core network policy version.
  class CoreNetworkPolicyVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId"

    # The ID of the policy version.
    member policy_version_id : ::Int32, "PolicyVersionId"

    # Whether a core network policy is the current policy or the most
    # recently submitted policy.
    member alias_ : (AWS::NetworkManager::CoreNetworkPolicyAlias | ::String), "Alias", converter: AWS::NetworkManager::Converters::CoreNetworkPolicyAlias

    # The description of a core network policy version.
    member description : ::String, "Description"

    # The timestamp when a core network policy version was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the policy version change set.
    member change_set_state : (AWS::NetworkManager::ChangeSetState | ::String), "ChangeSetState", converter: AWS::NetworkManager::Converters::ChangeSetState

    define_shape_methods
  end

  # Routing information for a core network, including route details and BGP
  # attributes.
  class CoreNetworkRoutingInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP prefix for the route.
    member prefix : ::String, "Prefix"

    # The next hop information for the route.
    member next_hop : AWS::NetworkManager::RoutingInformationNextHop, "NextHop"

    # The BGP local preference value for the route.
    member local_preference : ::String, "LocalPreference"

    # The BGP Multi-Exit Discriminator (MED) value for the route.
    member med : ::String, "Med"

    # The BGP AS path for the route.
    member as_path : ::Array(::String), "AsPath"

    # The BGP community values for the route.
    member communities : ::Array(::String), "Communities"

    define_shape_methods
  end

  # Describes a core network segment, which are dedicated routes. Only
  # attachments within this segment can communicate with each other.
  class CoreNetworkSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a core network segment.
    member name : ::String, "Name"

    # The Regions where the edges are located.
    member edge_locations : ::Array(::String), "EdgeLocations"

    # The shared segments of a core network.
    member shared_segments : ::Array(::String), "SharedSegments"

    define_shape_methods
  end

  # Returns details about a core network edge.
  class CoreNetworkSegmentEdgeIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId"

    # The name of the segment edge.
    member segment_name : ::String, "SegmentName"

    # The Region where the segment edge is located.
    member edge_location : ::String, "EdgeLocation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::CoreNetworkState, CoreNetworkState,
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
  )

  # Returns summary information about a core network.
  class CoreNetworkSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId"

    # a core network ARN.
    member core_network_arn : ::String, "CoreNetworkArn"

    # The global network ID.
    member global_network_id : ::String, "GlobalNetworkId"

    # The ID of the account owner.
    member owner_account_id : ::String, "OwnerAccountId"

    # The state of a core network.
    member state : (AWS::NetworkManager::CoreNetworkState | ::String), "State", converter: AWS::NetworkManager::Converters::CoreNetworkState

    # The description of a core network.
    member description : ::String, "Description"

    # The key-value tags associated with a core network summary.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods
  end

  class CreateConnectAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a core network where you want to create the attachment.
    member core_network_id : ::String, "CoreNetworkId", required: true

    # **Required.**
    # The Region where the edge is located.
    member edge_location : ::String, "EdgeLocation", required: true

    # **Required.**
    # The ID of the attachment between the two connections.
    member transport_attachment_id : ::String, "TransportAttachmentId", required: true

    # The routing policy label to apply to the Connect attachment for
    # traffic routing decisions.
    member routing_policy_label : ::String, "RoutingPolicyLabel"

    # Specifies whether to enable NAT gateway support on the Connect
    # attachment. NAT is supported only on Connect attachments that use the
    # GRE tunnel protocol. Tunnel-less Connect attachments aren't supported.
    # To enable NAT gateway support, you must also specify at least one NAT
    # rule. If you don't specify a value, NAT gateway support is disabled.
    # Only the core network owner can configure NAT on an attachment.
    member nat_gateway_support : (AWS::NetworkManager::NatGatewaySupportValue | ::String), "NatGatewaySupport", converter: AWS::NetworkManager::Converters::NatGatewaySupportValue

    # The NAT rules for the Connect attachment, up to 50 rules.
    member nat_gateway_rules : ::Array(AWS::NetworkManager::NatRuleRequest), "NatGatewayRules"

    # **Required.**
    # Options for creating an attachment.
    member options : AWS::NetworkManager::ConnectAttachmentOptions, "Options", required: true

    # The list of key-value tags associated with the request.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # The client token associated with the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateConnectAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response to a Connect attachment request.
    member connect_attachment : AWS::NetworkManager::ConnectAttachment, "ConnectAttachment"

    define_shape_methods
  end

  class CreateConnectPeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the connection attachment.
    member connect_attachment_id : ::String, "ConnectAttachmentId", required: true

    # A Connect peer core network address. This only applies only when the
    # protocol is `GRE`.
    member core_network_address : ::String, "CoreNetworkAddress"

    # **Required.**
    # The Connect peer address.
    member peer_address : ::String, "PeerAddress", required: true

    # The Connect peer BGP options. This only applies only when the protocol
    # is `GRE`.
    member bgp_options : AWS::NetworkManager::BgpOptions, "BgpOptions"

    # The inside IP addresses used for BGP peering.
    member inside_cidr_blocks : ::Array(::String), "InsideCidrBlocks"

    # The tags associated with the peer request.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # The client token associated with the request.
    member client_token : ::String, "ClientToken"

    # The subnet ARN for the Connect peer. This only applies only when the
    # protocol is NO_ENCAP.
    member subnet_arn : ::String, "SubnetArn"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateConnectPeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response to the request.
    member connect_peer : AWS::NetworkManager::ConnectPeer, "ConnectPeer"

    define_shape_methods
  end

  class CreateConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the first device in the connection.
    member device_id : ::String, "DeviceId", required: true

    # **Required.**
    # The ID of the second device in the connection.
    member connected_device_id : ::String, "ConnectedDeviceId", required: true

    # The ID of the link for the first device.
    member link_id : ::String, "LinkId"

    # The ID of the link for the second device.
    member connected_link_id : ::String, "ConnectedLinkId"

    # A description of the connection.
    #
    # Length Constraints: Maximum length of 256 characters.
    member description : ::String, "Description"

    # The tags to apply to the resource during creation.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods
  end

  class CreateConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the connection.
    member connection : AWS::NetworkManager::Connection, "Connection"

    define_shape_methods
  end

  class CreateContextStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network to create the context store in.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # A description of the context store.
    #
    # Constraints: Maximum length of 256 characters. Only printable ASCII
    # characters are allowed.
    member description : ::String, "Description"

    # The tags to apply to the context store during creation.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateContextStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the context store.
    member context_store : AWS::NetworkManager::ContextStore, "ContextStore"

    define_shape_methods
  end

  class CreateCoreNetworkPrefixListAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core network to associate with the prefix list.
    member core_network_id : ::String, "CoreNetworkId", required: true

    # **Required.**
    # The ARN of the prefix list to associate with the core network.
    member prefix_list_arn : ::String, "PrefixListArn", required: true

    # **Required.**
    # An optional alias for the prefix list association.
    member prefix_list_alias : ::String, "PrefixListAlias", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCoreNetworkPrefixListAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the core network associated with the prefix list.
    member core_network_id : ::String, "CoreNetworkId"

    # The ARN of the prefix list that was associated with the core network.
    member prefix_list_arn : ::String, "PrefixListArn"

    # The alias of the prefix list association, if provided.
    member prefix_list_alias : ::String, "PrefixListAlias"

    define_shape_methods
  end

  class CreateCoreNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network that a core network will be a part of.
    member global_network_id : ::String, "GlobalNetworkId", required: true

    # The description of a core network.
    member description : ::String, "Description"

    # Key-value tags associated with a core network request.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # The policy document for creating a core network.
    member policy_document : ::String, "PolicyDocument"

    # The client token associated with a core network request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCoreNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns details about a core network.
    member core_network : AWS::NetworkManager::CoreNetwork, "CoreNetwork"

    define_shape_methods
  end

  class CreateDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # The Amazon Web Services location of the device, if applicable. For an
    # on-premises device, you can omit this parameter.
    member aws_location : AWS::NetworkManager::AWSLocation, "AWSLocation"

    # A description of the device.
    #
    # Constraints: Maximum length of 256 characters.
    member description : ::String, "Description"

    # The type of the device.
    member type_ : ::String, "Type"

    # The vendor of the device.
    #
    # Constraints: Maximum length of 128 characters.
    member vendor : ::String, "Vendor"

    # The model of the device.
    #
    # Constraints: Maximum length of 128 characters.
    member model : ::String, "Model"

    # The serial number of the device.
    #
    # Constraints: Maximum length of 128 characters.
    member serial_number : ::String, "SerialNumber"

    # The location of the device.
    member location : AWS::NetworkManager::Location, "Location"

    # The ID of the site.
    member site_id : ::String, "SiteId"

    # The tags to apply to the resource during creation.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " global_network_id="
      @global_network_id.inspect(io)
      io << ", aws_location="
      @aws_location.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", vendor="
      @vendor.inspect(io)
      io << ", model="
      @model.inspect(io)
      io << ", serial_number="
      @serial_number.inspect(io)
      io << ", location="
      io << "[REDACTED]"
      io << ", site_id="
      @site_id.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the device.
    member device : AWS::NetworkManager::Device, "Device"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateDirectConnectGatewayAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Cloud WAN core network that the Direct Connect gateway
    # attachment should be attached to.
    member core_network_id : ::String, "CoreNetworkId", required: true

    # **Required.**
    # The ARN of the Direct Connect gateway attachment.
    member direct_connect_gateway_arn : ::String, "DirectConnectGatewayArn", required: true

    # The routing policy label to apply to the Direct Connect Gateway
    # attachment for traffic routing decisions.
    member routing_policy_label : ::String, "RoutingPolicyLabel"

    # **Required.**
    # One or more core network edge locations that the Direct Connect
    # gateway attachment is associated with.
    member edge_locations : ::Array(::String), "EdgeLocations", required: true

    # Specifies whether to enable NAT gateway support on the Direct Connect
    # gateway attachment. To enable NAT gateway support, you must also
    # specify at least one NAT rule. If you don't specify a value, NAT
    # gateway support is disabled. Only the core network owner can configure
    # NAT on an attachment.
    member nat_gateway_support : (AWS::NetworkManager::NatGatewaySupportValue | ::String), "NatGatewaySupport", converter: AWS::NetworkManager::Converters::NatGatewaySupportValue

    # Specifies whether the core network installs system routes for the NAT
    # CIDR blocks of the attachment's NAT rules. System routes have a route
    # type of `SYSTEM`. NAT is applied to traffic whether or not this option
    # is enabled. The default is `true`.
    member nat_system_route_support : ::Bool, "NatSystemRouteSupport"

    # The NAT rules for the Direct Connect gateway attachment, up to 50
    # rules.
    member nat_gateway_rules : ::Array(AWS::NetworkManager::NatRuleRequest), "NatGatewayRules"

    # The key value tags to apply to the Direct Connect gateway attachment
    # during creation.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # client token
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDirectConnectGatewayAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the details of a `CreateDirectConnectGatewayAttachment`
    # request.
    member direct_connect_gateway_attachment : AWS::NetworkManager::DirectConnectGatewayAttachment, "DirectConnectGatewayAttachment"

    define_shape_methods
  end

  class CreateGlobalNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A description of the global network.
    #
    # Constraints: Maximum length of 256 characters.
    member description : ::String, "Description"

    # The tags to apply to the resource during creation.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods
  end

  class CreateGlobalNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the global network object.
    member global_network : AWS::NetworkManager::GlobalNetwork, "GlobalNetwork"

    define_shape_methods
  end

  class CreateLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # A description of the link.
    #
    # Constraints: Maximum length of 256 characters.
    member description : ::String, "Description"

    # The type of the link.
    #
    # Constraints: Maximum length of 128 characters. Cannot include the
    # following characters: | \ ^
    member type_ : ::String, "Type"

    # **Required.**
    # The upload speed and download speed in Mbps.
    member bandwidth : AWS::NetworkManager::Bandwidth, "Bandwidth", required: true

    # The provider of the link.
    #
    # Constraints: Maximum length of 128 characters. Cannot include the
    # following characters: | \ ^
    member provider : ::String, "Provider"

    # **Required.**
    # The ID of the site.
    member site_id : ::String, "SiteId", required: true

    # The tags to apply to the resource during creation.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods
  end

  class CreateLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the link.
    member link : AWS::NetworkManager::Link, "Link"

    define_shape_methods
  end

  class CreateNetworkScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the network scope. The name can be up to 128 characters
    # long and can contain letters, numbers, and spaces, as well as the
    # following characters: . _ : / + = @ -
    member name : ::String, "Name", required: true

    # **Required.**
    # How the network scope admits principals. Each principal must be the ID
    # of an AWS account that has the AWS Network Manager service-linked
    # role. With `ACCOUNTS`, the account can be any AWS account. With
    # `ORGANIZATIONS`, the account that owns the network scope must be the
    # management account or a delegated administrator for AWS Network
    # Manager in its organization, and each principal must be an active
    # member account of that organization. A delegated administrator can't
    # add the management account. You choose the access mode when you create
    # the network scope, and you can't change it.
    member access_mode : (AWS::NetworkManager::NetworkScopeAccessMode | ::String), "AccessMode", converter: AWS::NetworkManager::Converters::NetworkScopeAccessMode, required: true

    # **Required.**
    # The AWS Regions that the network scope covers. Each Region must be one
    # where AWS Ops Agent for networking is available and can appear only
    # once.
    member network_scope_regions : ::Array(::String), "NetworkScopeRegions", required: true

    # The tags to apply to the resource during creation.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry within 8 hours with the same
    # client token and the same parameters, the operation returns the
    # network scope that the first request created. If that network scope no
    # longer exists, the operation returns `ConflictException`, and you need
    # a new client token. If you reuse a client token with different
    # parameters, the operation returns `ValidationException`. If you don't
    # specify a client token, the AWS SDK generates one.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateNetworkScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the network scope.
    member network_scope : AWS::NetworkManager::NetworkScope, "NetworkScope", required: true

    define_shape_methods
  end

  class CreateSiteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # A description of your site.
    #
    # Constraints: Maximum length of 256 characters.
    member description : ::String, "Description"

    # The site location. This information is used for visualization in the
    # Network Manager console. If you specify the address, the latitude and
    # longitude are automatically calculated.
    #
    # - `Address`: The physical address of the site.
    # - `Latitude`: The latitude of the site.
    # - `Longitude`: The longitude of the site.
    member location : AWS::NetworkManager::Location, "Location"

    # The tags to apply to the resource during creation.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " global_network_id="
      @global_network_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", location="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateSiteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the site.
    member site : AWS::NetworkManager::Site, "Site"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " site="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateSiteToSiteVpnAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a core network where you're creating a site-to-site VPN
    # attachment.
    member core_network_id : ::String, "CoreNetworkId", required: true

    # **Required.**
    # The ARN identifying the VPN attachment.
    member vpn_connection_arn : ::String, "VpnConnectionArn", required: true

    # The routing policy label to apply to the Site-to-Site VPN attachment
    # for traffic routing decisions.
    member routing_policy_label : ::String, "RoutingPolicyLabel"

    # Specifies whether to enable NAT gateway support on the Site-to-Site
    # VPN attachment. To enable NAT gateway support, you must also specify
    # at least one NAT rule. If you don't specify a value, NAT gateway
    # support is disabled. Only the core network owner can configure NAT on
    # an attachment.
    member nat_gateway_support : (AWS::NetworkManager::NatGatewaySupportValue | ::String), "NatGatewaySupport", converter: AWS::NetworkManager::Converters::NatGatewaySupportValue

    # Specifies whether the core network installs system routes for the NAT
    # CIDR blocks of the attachment's NAT rules. System routes have a route
    # type of `SYSTEM`. NAT is applied to traffic whether or not this option
    # is enabled. The default is `true` for VPN connections that use BGP and
    # `false` for VPN connections that use static routing. If the VPN
    # connection uses static routing, you must specify `false` or omit this
    # parameter.
    member nat_system_route_support : ::Bool, "NatSystemRouteSupport"

    # The NAT rules for the Site-to-Site VPN attachment, up to 50 rules.
    member nat_gateway_rules : ::Array(AWS::NetworkManager::NatRuleRequest), "NatGatewayRules"

    # The tags associated with the request.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # The client token associated with the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSiteToSiteVpnAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about a site-to-site VPN attachment.
    member site_to_site_vpn_attachment : AWS::NetworkManager::SiteToSiteVpnAttachment, "SiteToSiteVpnAttachment"

    define_shape_methods
  end

  class CreateSseConnectAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core network to attach to the SSE connect.
    member core_network_id : ::String, "CoreNetworkId", required: true

    # **Required.**
    # The ARN of the SSE connect.
    member sse_connect_arn : ::String, "SseConnectArn", required: true

    # The tags to apply to the attachment.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same client token, the operation returns the result of the
    # original request instead of creating another resource.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSseConnectAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the SSE connect core network attachment.
    member sse_connect_attachment : AWS::NetworkManager::SseConnectAttachment, "SseConnectAttachment"

    define_shape_methods
  end

  class CreateSseConnectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A description of the SSE connect.
    member description : ::String, "Description"

    # **Required.**
    # The Regions where the SSE connect peers with the SSE provider. You
    # must specify at least two Regions, and the SSE provider must be
    # available in each Region.
    member sse_regions : ::Array(::String), "SseRegions", required: true

    # **Required.**
    # The SSE provider to connect to. You can't change the SSE provider
    # after you create the SSE connect.
    member sse_vendor : ::String, "SseVendor", required: true

    # How you subscribe to the SSE provider. Valid values:
    #
    # - `BRING_YOUR_OWN_LICENSE` – You have an agreement directly with the
    #   SSE provider. This is the default.
    # - `AWS_MARKETPLACE` – You subscribed to the SSE provider through
    #   Amazon Web Services Marketplace.
    member sse_license_model : (AWS::NetworkManager::SseLicenseModel | ::String), "SseLicenseModel", converter: AWS::NetworkManager::Converters::SseLicenseModel

    # Checks whether you have the required permissions for the action,
    # without actually making the request, and provides an error response.
    # If you have the required permissions, the error response is
    # `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    member dry_run : ::Bool, "DryRun"

    # The tags to apply to the SSE connect.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same client token, the operation returns the result of the
    # original request instead of creating another resource.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSseConnectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the SSE connect.
    member sse_connect : AWS::NetworkManager::SseConnect, "SseConnect"

    define_shape_methods
  end

  class CreateSseConnectTransitGatewayAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the SSE connect.
    member sse_connect_id : ::String, "SseConnectId", required: true

    # **Required.**
    # The ARN of the transit gateway to attach.
    member transit_gateway_arn : ::String, "TransitGatewayArn", required: true

    # Checks whether you have the required permissions for the action,
    # without actually making the request, and provides an error response.
    # If you have the required permissions, the error response is
    # `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    member dry_run : ::Bool, "DryRun"

    # The tags to apply to the attachment.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same client token, the operation returns the result of the
    # original request instead of creating another resource.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSseConnectTransitGatewayAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the SSE connect transit gateway attachment.
    member sse_connect_transit_gateway_attachment : AWS::NetworkManager::SseConnectTransitGatewayAttachment, "SseConnectTransitGatewayAttachment"

    define_shape_methods
  end

  class CreateTransitGatewayPeeringRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", required: true

    # **Required.**
    # The ARN of the transit gateway for the peering request.
    member transit_gateway_arn : ::String, "TransitGatewayArn", required: true

    # The list of key-value tags associated with the request.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # The client token associated with the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTransitGatewayPeeringResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns information about the transit gateway peering connection
    # request.
    member transit_gateway_peering : AWS::NetworkManager::TransitGatewayPeering, "TransitGatewayPeering"

    define_shape_methods
  end

  class CreateTransitGatewayRouteTableAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the peer for the
    member peering_id : ::String, "PeeringId", required: true

    # **Required.**
    # The ARN of the transit gateway route table for the attachment request.
    # For example, `"TransitGatewayRouteTableArn":
    # "arn:aws:ec2:us-west-2:123456789012:transit-gateway-route-table/tgw-rtb-9876543210123456"`.
    member transit_gateway_route_table_arn : ::String, "TransitGatewayRouteTableArn", required: true

    # The routing policy label to apply to the Transit Gateway route table
    # attachment for traffic routing decisions.
    member routing_policy_label : ::String, "RoutingPolicyLabel"

    # The list of key-value tags associated with the request.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # The client token associated with the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTransitGatewayRouteTableAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The route table associated with the create transit gateway route table
    # attachment request.
    member transit_gateway_route_table_attachment : AWS::NetworkManager::TransitGatewayRouteTableAttachment, "TransitGatewayRouteTableAttachment"

    define_shape_methods
  end

  class CreateVpcAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a core network for the VPC attachment.
    member core_network_id : ::String, "CoreNetworkId", required: true

    # **Required.**
    # The ARN of the VPC.
    member vpc_arn : ::String, "VpcArn", required: true

    # **Required.**
    # The subnet ARN of the VPC attachment.
    member subnet_arns : ::Array(::String), "SubnetArns", required: true

    # Options for the VPC attachment.
    member options : AWS::NetworkManager::VpcOptions, "Options"

    # The routing policy label to apply to the VPC attachment for traffic
    # routing decisions.
    member routing_policy_label : ::String, "RoutingPolicyLabel"

    # Specifies whether to enable NAT gateway support on the VPC attachment.
    # To enable NAT gateway support, you must also specify at least one NAT
    # rule. If you don't specify a value, NAT gateway support is disabled.
    # Only the core network owner can configure NAT on an attachment.
    member nat_gateway_support : (AWS::NetworkManager::NatGatewaySupportValue | ::String), "NatGatewaySupport", converter: AWS::NetworkManager::Converters::NatGatewaySupportValue

    # The NAT rules for the VPC attachment, up to 50 rules.
    member nat_gateway_rules : ::Array(AWS::NetworkManager::NatRuleRequest), "NatGatewayRules"

    # The key-value tags associated with the request.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # The client token associated with the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateVpcAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides details about the VPC attachment.
    member vpc_attachment : AWS::NetworkManager::VpcAttachment, "VpcAttachment"

    define_shape_methods
  end

  # Describes the association between a customer gateway, a device, and a
  # link.
  class CustomerGatewayAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the customer gateway.
    member customer_gateway_arn : ::String, "CustomerGatewayArn"

    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId"

    # The ID of the device.
    member device_id : ::String, "DeviceId"

    # The ID of the link.
    member link_id : ::String, "LinkId"

    # The association state.
    member state : (AWS::NetworkManager::CustomerGatewayAssociationState | ::String), "State", converter: AWS::NetworkManager::Converters::CustomerGatewayAssociationState

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::CustomerGatewayAssociationState, CustomerGatewayAssociationState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  class DeleteAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the attachment to delete.
    member attachment_id : ::String, "AttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttachmentId"}

    define_shape_methods
  end

  class DeleteAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the deleted attachment.
    member attachment : AWS::NetworkManager::Attachment, "Attachment"

    define_shape_methods
  end

  class DeleteConnectPeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the deleted Connect peer.
    member connect_peer_id : ::String, "ConnectPeerId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectPeerId"}

    define_shape_methods
  end

  class DeleteConnectPeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the deleted Connect peer.
    member connect_peer : AWS::NetworkManager::ConnectPeer, "ConnectPeer"

    define_shape_methods
  end

  class DeleteConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the connection.
    member connection_id : ::String, "ConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectionId"}

    define_shape_methods
  end

  class DeleteConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the connection.
    member connection : AWS::NetworkManager::Connection, "Connection"

    define_shape_methods
  end

  class DeleteContextStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the context store to delete.
    member context_store_id : ::String, "ContextStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "ContextStoreId"}

    define_shape_methods
  end

  class DeleteContextStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the context store.
    member context_store : AWS::NetworkManager::ContextStore, "ContextStore"

    define_shape_methods
  end

  class DeleteCoreNetworkPolicyVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a core network for the deleted policy.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # **Required.**
    # The version ID of the deleted policy.
    member policy_version_id : ::Int32, "PolicyVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "PolicyVersionId"}

    define_shape_methods
  end

  class DeleteCoreNetworkPolicyVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns information about the deleted policy version.
    member core_network_policy : AWS::NetworkManager::CoreNetworkPolicy, "CoreNetworkPolicy"

    define_shape_methods
  end

  class DeleteCoreNetworkPrefixListAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core network from which to delete the prefix list
    # association.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # **Required.**
    # The ARN of the prefix list to disassociate from the core network.
    member prefix_list_arn : ::String, "PrefixListArn", ignore_serialize: true, required: true, http: {location: :label, wire: "PrefixListArn"}

    define_shape_methods
  end

  class DeleteCoreNetworkPrefixListAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the core network from which the prefix list association was
    # deleted.
    member core_network_id : ::String, "CoreNetworkId"

    # The ARN of the prefix list that was disassociated from the core
    # network.
    member prefix_list_arn : ::String, "PrefixListArn"

    define_shape_methods
  end

  class DeleteCoreNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The network ID of the deleted core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    define_shape_methods
  end

  class DeleteCoreNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the deleted core network.
    member core_network : AWS::NetworkManager::CoreNetwork, "CoreNetwork"

    define_shape_methods
  end

  class DeleteDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the device.
    member device_id : ::String, "DeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeviceId"}

    define_shape_methods
  end

  class DeleteDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the device.
    member device : AWS::NetworkManager::Device, "Device"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteGlobalNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    define_shape_methods
  end

  class DeleteGlobalNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the global network.
    member global_network : AWS::NetworkManager::GlobalNetwork, "GlobalNetwork"

    define_shape_methods
  end

  class DeleteLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the link.
    member link_id : ::String, "LinkId", ignore_serialize: true, required: true, http: {location: :label, wire: "LinkId"}

    define_shape_methods
  end

  class DeleteLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the link.
    member link : AWS::NetworkManager::Link, "Link"

    define_shape_methods
  end

  class DeleteNetworkScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the network scope to delete.
    member network_scope_id : ::String, "NetworkScopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkScopeId"}

    define_shape_methods
  end

  class DeleteNetworkScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the network scope.
    member network_scope : AWS::NetworkManager::NetworkScope, "NetworkScope", required: true

    define_shape_methods
  end

  class DeletePeeringRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the peering connection to delete.
    member peering_id : ::String, "PeeringId", ignore_serialize: true, required: true, http: {location: :label, wire: "PeeringId"}

    define_shape_methods
  end

  class DeletePeeringResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a deleted peering connection.
    member peering : AWS::NetworkManager::Peering, "Peering"

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the policy to delete.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSiteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the site.
    member site_id : ::String, "SiteId", ignore_serialize: true, required: true, http: {location: :label, wire: "SiteId"}

    define_shape_methods
  end

  class DeleteSiteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the site.
    member site : AWS::NetworkManager::Site, "Site"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " site="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteSseConnectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the SSE connect to delete.
    member sse_connect_id : ::String, "SseConnectId", ignore_serialize: true, required: true, http: {location: :label, wire: "SseConnectId"}

    # Checks whether you have the required permissions for the action,
    # without actually making the request, and provides an error response.
    # If you have the required permissions, the error response is
    # `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    member dry_run : ::Bool, "DryRun", ignore_serialize: true, http: {location: :query, wire: "dryRun"}

    define_shape_methods
  end

  class DeleteSseConnectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the SSE connect.
    member sse_connect : AWS::NetworkManager::SseConnect, "SseConnect"

    define_shape_methods
  end

  class DeleteSseConnectTransitGatewayAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the SSE connect transit gateway attachment to delete.
    member sse_connect_transit_gateway_attachment_id : ::String, "SseConnectTransitGatewayAttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "SseConnectTransitGatewayAttachmentId"}

    # Checks whether you have the required permissions for the action,
    # without actually making the request, and provides an error response.
    # If you have the required permissions, the error response is
    # `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    member dry_run : ::Bool, "DryRun", ignore_serialize: true, http: {location: :query, wire: "dryRun"}

    define_shape_methods
  end

  class DeleteSseConnectTransitGatewayAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the SSE connect transit gateway attachment.
    member sse_connect_transit_gateway_attachment : AWS::NetworkManager::SseConnectTransitGatewayAttachment, "SseConnectTransitGatewayAttachment"

    define_shape_methods
  end

  class DeregisterTransitGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the transit gateway.
    member transit_gateway_arn : ::String, "TransitGatewayArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TransitGatewayArn"}

    define_shape_methods
  end

  class DeregisterTransitGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The transit gateway registration information.
    member transit_gateway_registration : AWS::NetworkManager::TransitGatewayRegistration, "TransitGatewayRegistration"

    define_shape_methods
  end

  class DescribeGlobalNetworksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IDs of one or more global networks. The maximum is 10.
    member global_network_ids : ::Array(::String), "GlobalNetworkIds", ignore_serialize: true, http: {location: :query, wire: "globalNetworkIds", list: true}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class DescribeGlobalNetworksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the global networks.
    member global_networks : ::Array(AWS::NetworkManager::GlobalNetwork), "GlobalNetworks"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Describes a device.
  class Device
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the device.
    member device_id : ::String, "DeviceId"

    # The Amazon Resource Name (ARN) of the device.
    member device_arn : ::String, "DeviceArn"

    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId"

    # The Amazon Web Services location of the device.
    member aws_location : AWS::NetworkManager::AWSLocation, "AWSLocation"

    # The description of the device.
    member description : ::String, "Description"

    # The device type.
    member type_ : ::String, "Type"

    # The device vendor.
    member vendor : ::String, "Vendor"

    # The device model.
    member model : ::String, "Model"

    # The device serial number.
    member serial_number : ::String, "SerialNumber"

    # The site location.
    member location : AWS::NetworkManager::Location, "Location"

    # The site ID.
    member site_id : ::String, "SiteId"

    # The date and time that the site was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The device state.
    member state : (AWS::NetworkManager::DeviceState | ::String), "State", converter: AWS::NetworkManager::Converters::DeviceState

    # The tags for the device.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device_id="
      @device_id.inspect(io)
      io << ", device_arn="
      @device_arn.inspect(io)
      io << ", global_network_id="
      @global_network_id.inspect(io)
      io << ", aws_location="
      @aws_location.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", vendor="
      @vendor.inspect(io)
      io << ", model="
      @model.inspect(io)
      io << ", serial_number="
      @serial_number.inspect(io)
      io << ", location="
      io << "[REDACTED]"
      io << ", site_id="
      @site_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::DeviceState, DeviceState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
  )

  # Describes a Direct Connect gateway attachment.
  class DirectConnectGatewayAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member attachment : AWS::NetworkManager::Attachment, "Attachment"

    # The Direct Connect gateway attachment ARN.
    member direct_connect_gateway_arn : ::String, "DirectConnectGatewayArn"

    define_shape_methods
  end

  class DisassociateConnectPeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the Connect peer to disassociate from a device.
    member connect_peer_id : ::String, "ConnectPeerId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectPeerId"}

    define_shape_methods
  end

  class DisassociateConnectPeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the Connect peer association.
    member connect_peer_association : AWS::NetworkManager::ConnectPeerAssociation, "ConnectPeerAssociation"

    define_shape_methods
  end

  class DisassociateContextStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the context store.
    member context_store_id : ::String, "ContextStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "ContextStoreId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the transit gateway to disassociate
    # from the context store.
    member transit_gateway_arn : ::String, "TransitGatewayArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TransitGatewayArn"}

    define_shape_methods
  end

  class DisassociateContextStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the context store association.
    member context_store_association : AWS::NetworkManager::ContextStoreAssociation, "ContextStoreAssociation"

    define_shape_methods
  end

  class DisassociateCustomerGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the customer gateway.
    member customer_gateway_arn : ::String, "CustomerGatewayArn", ignore_serialize: true, required: true, http: {location: :label, wire: "CustomerGatewayArn"}

    define_shape_methods
  end

  class DisassociateCustomerGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the customer gateway association.
    member customer_gateway_association : AWS::NetworkManager::CustomerGatewayAssociation, "CustomerGatewayAssociation"

    define_shape_methods
  end

  class DisassociateLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the device.
    member device_id : ::String, "DeviceId", ignore_serialize: true, required: true, http: {location: :query, wire: "deviceId"}

    # **Required.**
    # The ID of the link.
    member link_id : ::String, "LinkId", ignore_serialize: true, required: true, http: {location: :query, wire: "linkId"}

    define_shape_methods
  end

  class DisassociateLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the link association.
    member link_association : AWS::NetworkManager::LinkAssociation, "LinkAssociation"

    define_shape_methods
  end

  class DisassociateNetworkScopePrincipalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the network scope to disassociate the principal from.
    member network_scope_id : ::String, "NetworkScopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkScopeId"}

    # **Required.**
    # The principal to disassociate.
    member principal : ::String, "Principal", ignore_serialize: true, required: true, http: {location: :label, wire: "Principal"}

    define_shape_methods
  end

  class DisassociateNetworkScopePrincipalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the network scope.
    member network_scope_id : ::String, "NetworkScopeId", required: true

    # **Required.**
    # The principal.
    member principal : ::String, "Principal", required: true

    # **Required.**
    # The state of the principal, which is `DISASSOCIATING` while the
    # principal is being removed.
    member state : (AWS::NetworkManager::NetworkScopePrincipalState | ::String), "State", converter: AWS::NetworkManager::Converters::NetworkScopePrincipalState, required: true

    # The reason for the current state of the principal, if a reason
    # applies. A reason is included only when the removal has already
    # started and is blocked by a prerequisite that you must complete.
    member state_reason : AWS::NetworkManager::NetworkScopePrincipalStateReason, "StateReason"

    define_shape_methods
  end

  class DisassociateTransitGatewayConnectPeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the transit gateway Connect peer.
    member transit_gateway_connect_peer_arn : ::String, "TransitGatewayConnectPeerArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TransitGatewayConnectPeerArn"}

    define_shape_methods
  end

  class DisassociateTransitGatewayConnectPeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The transit gateway Connect peer association.
    member transit_gateway_connect_peer_association : AWS::NetworkManager::TransitGatewayConnectPeerAssociation, "TransitGatewayConnectPeerAssociation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::DryRunChangeState, DryRunChangeState,
    {Added, "ADDED", ""},
    {Removed, "REMOVED", ""},
    {Updated, "UPDATED", ""},
    {NoChanges, "NO_CHANGES", ""},
  )

  struct DryRunOperationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You have the required permissions. You specified the `DryRun` parameter,
  # so the request didn't run.
  class DryRunOperation < ServiceError
    json_error DryRunOperationPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::DryRunState, DryRunState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Stale, "STALE", ""},
    {Failed, "FAILED", ""},
  )

  # Describes the edge that's used for the override.
  class EdgeOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of edge locations.
    member edge_sets : ::Array(::Array(::String)), "EdgeSets"

    # The edge that should be used when overriding the current edge order.
    member use_edge : ::String, "UseEdge"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ErrorReasonCode, ErrorReasonCode,
    {ScopeOwnerNotOrganizationMember, "SCOPE_OWNER_NOT_ORGANIZATION_MEMBER", ""},
    {ScopeOwnerNotNetworkManagerDelegatedAdministrator, "SCOPE_OWNER_NOT_NETWORK_MANAGER_DELEGATED_ADMINISTRATOR", ""},
    {NetworkManagerServiceAccessNotEnabled, "NETWORK_MANAGER_SERVICE_ACCESS_NOT_ENABLED", ""},
    {NetworkSecurityAnalysisServiceAccessNotEnabled, "NETWORK_SECURITY_ANALYSIS_SERVICE_ACCESS_NOT_ENABLED", ""},
    {NetworkSecurityAnalysisPolicyTypeNotEnabled, "NETWORK_SECURITY_ANALYSIS_POLICY_TYPE_NOT_ENABLED", ""},
    {NetworkSecurityAnalysisPolicyManagementNotDelegated, "NETWORK_SECURITY_ANALYSIS_POLICY_MANAGEMENT_NOT_DELEGATED", ""},
    {NotInOwnerOrganization, "NOT_IN_OWNER_ORGANIZATION", ""},
    {NetworkManagerServiceLinkedRoleNotAssumable, "NETWORK_MANAGER_SERVICE_LINKED_ROLE_NOT_ASSUMABLE", ""},
  )

  class ExecuteCoreNetworkChangeSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # **Required.**
    # The ID of the policy version.
    member policy_version_id : ::Int32, "PolicyVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "PolicyVersionId"}

    define_shape_methods
  end

  class ExecuteCoreNetworkChangeSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetConnectAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the attachment.
    member attachment_id : ::String, "AttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttachmentId"}

    define_shape_methods
  end

  class GetConnectAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the Connect attachment.
    member connect_attachment : AWS::NetworkManager::ConnectAttachment, "ConnectAttachment"

    define_shape_methods
  end

  class GetConnectPeerAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # The IDs of the Connect peers.
    member connect_peer_ids : ::Array(::String), "ConnectPeerIds", ignore_serialize: true, http: {location: :query, wire: "connectPeerIds", list: true}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetConnectPeerAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Displays a list of Connect peer associations.
    member connect_peer_associations : ::Array(AWS::NetworkManager::ConnectPeerAssociation), "ConnectPeerAssociations"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetConnectPeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Connect peer.
    member connect_peer_id : ::String, "ConnectPeerId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectPeerId"}

    define_shape_methods
  end

  class GetConnectPeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns information about a core network Connect peer.
    member connect_peer : AWS::NetworkManager::ConnectPeer, "ConnectPeer"

    define_shape_methods
  end

  class GetConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # One or more connection IDs.
    member connection_ids : ::Array(::String), "ConnectionIds", ignore_serialize: true, http: {location: :query, wire: "connectionIds", list: true}

    # The ID of the device.
    member device_id : ::String, "DeviceId", ignore_serialize: true, http: {location: :query, wire: "deviceId"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the connections.
    member connections : ::Array(AWS::NetworkManager::Connection), "Connections"

    # The token to use for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetContextStoreAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the context store.
    member context_store_id : ::String, "ContextStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "ContextStoreId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the transit gateway.
    member transit_gateway_arn : ::String, "TransitGatewayArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TransitGatewayArn"}

    define_shape_methods
  end

  class GetContextStoreAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the context store association.
    member context_store_association : AWS::NetworkManager::ContextStoreAssociation, "ContextStoreAssociation"

    define_shape_methods
  end

  class GetContextStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the context store.
    member context_store_id : ::String, "ContextStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "ContextStoreId"}

    define_shape_methods
  end

  class GetContextStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the context store.
    member context_store : AWS::NetworkManager::ContextStore, "ContextStore"

    define_shape_methods
  end

  class GetContextVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the context store.
    member context_store_id : ::String, "ContextStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "ContextStoreId"}

    define_shape_methods
  end

  class GetContextVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current version of the context entries.
    member version_id : ::String, "VersionId"

    define_shape_methods
  end

  class GetCoreNetworkChangeEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # **Required.**
    # The ID of the policy version.
    member policy_version_id : ::Int32, "PolicyVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "PolicyVersionId"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetCoreNetworkChangeEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response to `GetCoreNetworkChangeEventsRequest`.
    member core_network_change_events : ::Array(AWS::NetworkManager::CoreNetworkChangeEvent), "CoreNetworkChangeEvents"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetCoreNetworkChangeSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # **Required.**
    # The ID of the policy version.
    member policy_version_id : ::Int32, "PolicyVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "PolicyVersionId"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetCoreNetworkChangeSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes a core network changes.
    member core_network_changes : ::Array(AWS::NetworkManager::CoreNetworkChange), "CoreNetworkChanges"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetCoreNetworkPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # The ID of a core network policy version.
    member policy_version_id : ::Int32, "PolicyVersionId", ignore_serialize: true, http: {location: :query, wire: "policyVersionId"}

    # The alias of a core network policy
    member alias_ : (AWS::NetworkManager::CoreNetworkPolicyAlias | ::String), "Alias", converter: AWS::NetworkManager::Converters::CoreNetworkPolicyAlias, ignore_serialize: true, http: {location: :query, wire: "alias"}

    define_shape_methods
  end

  class GetCoreNetworkPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details about a core network policy.
    member core_network_policy : AWS::NetworkManager::CoreNetworkPolicy, "CoreNetworkPolicy"

    define_shape_methods
  end

  class GetCoreNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    define_shape_methods
  end

  class GetCoreNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about a core network.
    member core_network : AWS::NetworkManager::CoreNetwork, "CoreNetwork"

    define_shape_methods
  end

  class GetCustomerGatewayAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # One or more customer gateway Amazon Resource Names (ARNs). The maximum
    # is 10.
    member customer_gateway_arns : ::Array(::String), "CustomerGatewayArns", ignore_serialize: true, http: {location: :query, wire: "customerGatewayArns", list: true}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetCustomerGatewayAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The customer gateway associations.
    member customer_gateway_associations : ::Array(AWS::NetworkManager::CustomerGatewayAssociation), "CustomerGatewayAssociations"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetDevicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # One or more device IDs. The maximum is 10.
    member device_ids : ::Array(::String), "DeviceIds", ignore_serialize: true, http: {location: :query, wire: "deviceIds", list: true}

    # The ID of the site.
    member site_id : ::String, "SiteId", ignore_serialize: true, http: {location: :query, wire: "siteId"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetDevicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The devices.
    member devices : ::Array(AWS::NetworkManager::Device), "Devices"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " devices="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetDirectConnectGatewayAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Direct Connect gateway attachment that you want to see
    # details about.
    member attachment_id : ::String, "AttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttachmentId"}

    define_shape_methods
  end

  class GetDirectConnectGatewayAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Shows details about the Direct Connect gateway attachment.
    member direct_connect_gateway_attachment : AWS::NetworkManager::DirectConnectGatewayAttachment, "DirectConnectGatewayAttachment"

    define_shape_methods
  end

  class GetLinkAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # The ID of the device.
    member device_id : ::String, "DeviceId", ignore_serialize: true, http: {location: :query, wire: "deviceId"}

    # The ID of the link.
    member link_id : ::String, "LinkId", ignore_serialize: true, http: {location: :query, wire: "linkId"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetLinkAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The link associations.
    member link_associations : ::Array(AWS::NetworkManager::LinkAssociation), "LinkAssociations"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetLinksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # One or more link IDs. The maximum is 10.
    member link_ids : ::Array(::String), "LinkIds", ignore_serialize: true, http: {location: :query, wire: "linkIds", list: true}

    # The ID of the site.
    member site_id : ::String, "SiteId", ignore_serialize: true, http: {location: :query, wire: "siteId"}

    # The link type.
    member type_ : ::String, "Type", ignore_serialize: true, http: {location: :query, wire: "type"}

    # The link provider.
    member provider : ::String, "Provider", ignore_serialize: true, http: {location: :query, wire: "provider"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetLinksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The links.
    member links : ::Array(AWS::NetworkManager::Link), "Links"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetNetworkResourceCountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # The resource type.
    #
    # The following are the supported resource types for Direct Connect:
    #
    # - `dxcon`
    # - `dx-gateway`
    # - `dx-vif`
    #
    # The following are the supported resource types for Network Manager:
    #
    # - `attachment`
    # - `connect-peer`
    # - `connection`
    # - `core-network`
    # - `device`
    # - `link`
    # - `peering`
    # - `site`
    #
    # The following are the supported resource types for Amazon VPC:
    #
    # - `customer-gateway`
    # - `transit-gateway`
    # - `transit-gateway-attachment`
    # - `transit-gateway-connect-peer`
    # - `transit-gateway-route-table`
    # - `vpn-connection`
    member resource_type : ::String, "ResourceType", ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetNetworkResourceCountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The count of resources.
    member network_resource_counts : ::Array(AWS::NetworkManager::NetworkResourceCount), "NetworkResourceCounts"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetNetworkResourceRelationshipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, http: {location: :query, wire: "coreNetworkId"}

    # The ARN of the registered gateway.
    member registered_gateway_arn : ::String, "RegisteredGatewayArn", ignore_serialize: true, http: {location: :query, wire: "registeredGatewayArn"}

    # The Amazon Web Services Region.
    member aws_region : ::String, "AwsRegion", ignore_serialize: true, http: {location: :query, wire: "awsRegion"}

    # The Amazon Web Services account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, http: {location: :query, wire: "accountId"}

    # The resource type.
    #
    # The following are the supported resource types for Direct Connect:
    #
    # - `dxcon`
    # - `dx-gateway`
    # - `dx-vif`
    #
    # The following are the supported resource types for Network Manager:
    #
    # - `attachment`
    # - `connect-peer`
    # - `connection`
    # - `core-network`
    # - `device`
    # - `link`
    # - `peering`
    # - `site`
    #
    # The following are the supported resource types for Amazon VPC:
    #
    # - `customer-gateway`
    # - `transit-gateway`
    # - `transit-gateway-attachment`
    # - `transit-gateway-connect-peer`
    # - `transit-gateway-route-table`
    # - `vpn-connection`
    member resource_type : ::String, "ResourceType", ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    # The ARN of the gateway.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, http: {location: :query, wire: "resourceArn"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetNetworkResourceRelationshipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource relationships.
    member relationships : ::Array(AWS::NetworkManager::Relationship), "Relationships"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetNetworkResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, http: {location: :query, wire: "coreNetworkId"}

    # The ARN of the gateway.
    member registered_gateway_arn : ::String, "RegisteredGatewayArn", ignore_serialize: true, http: {location: :query, wire: "registeredGatewayArn"}

    # The Amazon Web Services Region.
    member aws_region : ::String, "AwsRegion", ignore_serialize: true, http: {location: :query, wire: "awsRegion"}

    # The Amazon Web Services account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, http: {location: :query, wire: "accountId"}

    # The resource type.
    #
    # The following are the supported resource types for Direct Connect:
    #
    # - `dxcon`
    # - `dx-gateway`
    # - `dx-vif`
    #
    # The following are the supported resource types for Network Manager:
    #
    # - `attachment`
    # - `connect-peer`
    # - `connection`
    # - `core-network`
    # - `device`
    # - `link`
    # - `peering`
    # - `site`
    #
    # The following are the supported resource types for Amazon VPC:
    #
    # - `customer-gateway`
    # - `transit-gateway`
    # - `transit-gateway-attachment`
    # - `transit-gateway-connect-peer`
    # - `transit-gateway-route-table`
    # - `vpn-connection`
    member resource_type : ::String, "ResourceType", ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    # The ARN of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, http: {location: :query, wire: "resourceArn"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetNetworkResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The network resources.
    member network_resources : ::Array(AWS::NetworkManager::NetworkResource), "NetworkResources"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetNetworkRoutesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the route table.
    member route_table_identifier : AWS::NetworkManager::RouteTableIdentifier, "RouteTableIdentifier", required: true

    # An exact CIDR block.
    member exact_cidr_matches : ::Array(::String), "ExactCidrMatches"

    # The most specific route that matches the traffic (longest prefix
    # match).
    member longest_prefix_matches : ::Array(::String), "LongestPrefixMatches"

    # The routes with a subnet that match the specified CIDR filter.
    member subnet_of_matches : ::Array(::String), "SubnetOfMatches"

    # The routes with a CIDR that encompasses the CIDR filter. Example: If
    # you specify 10.0.1.0/30, then the result returns 10.0.1.0/29.
    member supernet_of_matches : ::Array(::String), "SupernetOfMatches"

    # The IDs of the prefix lists.
    member prefix_list_ids : ::Array(::String), "PrefixListIds"

    # The route states.
    member states : ::Array((AWS::NetworkManager::RouteState | ::String)), "States", converter: ::JSON::ArrayConverter(AWS::NetworkManager::Converters::RouteState)

    # The route types.
    member types : ::Array((AWS::NetworkManager::RouteType | ::String)), "Types", converter: ::JSON::ArrayConverter(AWS::NetworkManager::Converters::RouteType)

    # Filter by route table destination. Possible Values:
    # TRANSIT_GATEWAY_ATTACHMENT_ID, RESOURCE_ID, or RESOURCE_TYPE.
    member destination_filters : ::Hash(::String, ::Array(::String)), "DestinationFilters"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetNetworkRoutesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the route table.
    member route_table_arn : ::String, "RouteTableArn"

    # Describes a core network segment edge.
    member core_network_segment_edge : AWS::NetworkManager::CoreNetworkSegmentEdgeIdentifier, "CoreNetworkSegmentEdge"

    # Describes the network function group route table that the routes are
    # from. This field is present only when you specify
    # `CoreNetworkNetworkFunctionGroup` in `RouteTableIdentifier`.
    member core_network_network_function_group : AWS::NetworkManager::CoreNetworkNetworkFunctionGroupIdentifier, "CoreNetworkNetworkFunctionGroup"

    # The route table type.
    member route_table_type : (AWS::NetworkManager::RouteTableType | ::String), "RouteTableType", converter: AWS::NetworkManager::Converters::RouteTableType

    # The time when Network Manager last collected the routes in the route
    # table.
    member route_table_timestamp : ::Time, "RouteTableTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The network routes.
    member network_routes : ::Array(AWS::NetworkManager::NetworkRoute), "NetworkRoutes"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetNetworkScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the network scope to describe.
    member network_scope_id : ::String, "NetworkScopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkScopeId"}

    define_shape_methods
  end

  class GetNetworkScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the network scope.
    member network_scope : AWS::NetworkManager::NetworkScope, "NetworkScope", required: true

    define_shape_methods
  end

  class GetNetworkTelemetryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, http: {location: :query, wire: "coreNetworkId"}

    # The ARN of the gateway.
    member registered_gateway_arn : ::String, "RegisteredGatewayArn", ignore_serialize: true, http: {location: :query, wire: "registeredGatewayArn"}

    # The Amazon Web Services Region.
    member aws_region : ::String, "AwsRegion", ignore_serialize: true, http: {location: :query, wire: "awsRegion"}

    # The Amazon Web Services account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, http: {location: :query, wire: "accountId"}

    # The resource type. The following are the supported resource types:
    #
    # - `connect-peer`
    # - `transit-gateway-connect-peer`
    # - `vpn-connection`
    member resource_type : ::String, "ResourceType", ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    # The ARN of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, http: {location: :query, wire: "resourceArn"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetNetworkTelemetryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The network telemetry.
    member network_telemetry : ::Array(AWS::NetworkManager::NetworkTelemetry), "NetworkTelemetry"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource policy document.
    member policy_document : ::String, "PolicyDocument"

    define_shape_methods
  end

  class GetRouteAnalysisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the route analysis.
    member route_analysis_id : ::String, "RouteAnalysisId", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteAnalysisId"}

    define_shape_methods
  end

  class GetRouteAnalysisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The route analysis.
    member route_analysis : AWS::NetworkManager::RouteAnalysis, "RouteAnalysis"

    define_shape_methods
  end

  class GetSiteToSiteVpnAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the attachment.
    member attachment_id : ::String, "AttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttachmentId"}

    define_shape_methods
  end

  class GetSiteToSiteVpnAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the site-to-site attachment.
    member site_to_site_vpn_attachment : AWS::NetworkManager::SiteToSiteVpnAttachment, "SiteToSiteVpnAttachment"

    define_shape_methods
  end

  class GetSitesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # One or more site IDs. The maximum is 10.
    member site_ids : ::Array(::String), "SiteIds", ignore_serialize: true, http: {location: :query, wire: "siteIds", list: true}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetSitesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sites.
    member sites : ::Array(AWS::NetworkManager::Site), "Sites"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sites="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetSseConnectAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the attachment.
    member attachment_id : ::String, "AttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttachmentId"}

    define_shape_methods
  end

  class GetSseConnectAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the SSE connect core network attachment.
    member sse_connect_attachment : AWS::NetworkManager::SseConnectAttachment, "SseConnectAttachment"

    define_shape_methods
  end

  class GetSseConnectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the SSE connect.
    member sse_connect_id : ::String, "SseConnectId", ignore_serialize: true, required: true, http: {location: :label, wire: "SseConnectId"}

    define_shape_methods
  end

  class GetSseConnectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the SSE connect.
    member sse_connect : AWS::NetworkManager::SseConnect, "SseConnect"

    define_shape_methods
  end

  class GetSseConnectRoutesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the SSE connect.
    member sse_connect_id : ::String, "SseConnectId", ignore_serialize: true, required: true, http: {location: :label, wire: "SseConnectId"}

    # **Required.**
    # The Region to return routes for. The Region must be one of the Regions
    # of the SSE connect or a Region where the SSE connect has an
    # attachment.
    member region_name : ::String, "RegionName", required: true

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    # Filters the routes by route destination. A route matches a filter if
    # any of its destinations has one of the filter values. If you specify
    # more than one filter, a route must match all of them. The following
    # filters are supported:
    #
    # - `sse-connect-transit-gateway-attachment-id` – The ID of an SSE
    #   connect transit gateway attachment.
    # - `sse-connect-core-network-attachment-id` – The ID of an SSE
    #   connect core network attachment.
    # - `sse-region` – The Region of the SSE provider destination.
    # - `sse-vendor` – The SSE provider of the destination.
    # - `sse-route-type` – The type of SSE provider route, `DEFAULT` or
    #   `SNAT`.
    member destination_filters : ::Hash(::String, ::Array(::String)), "DestinationFilters"

    # Returns only the routes whose destination CIDR block exactly matches
    # one of these CIDR blocks.
    member exact_cidr_matches : ::Array(::String), "ExactCidrMatches"

    define_shape_methods
  end

  class GetSseConnectRoutesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The routes.
    member routes : ::Array(AWS::NetworkManager::SseConnectRoute), "Routes", required: true

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetSseConnectTransitGatewayAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the SSE connect transit gateway attachment.
    member sse_connect_transit_gateway_attachment_id : ::String, "SseConnectTransitGatewayAttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "SseConnectTransitGatewayAttachmentId"}

    define_shape_methods
  end

  class GetSseConnectTransitGatewayAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the SSE connect transit gateway attachment.
    member sse_connect_transit_gateway_attachment : AWS::NetworkManager::SseConnectTransitGatewayAttachment, "SseConnectTransitGatewayAttachment"

    define_shape_methods
  end

  class GetTransitGatewayConnectPeerAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # One or more transit gateway Connect peer Amazon Resource Names (ARNs).
    member transit_gateway_connect_peer_arns : ::Array(::String), "TransitGatewayConnectPeerArns", ignore_serialize: true, http: {location: :query, wire: "transitGatewayConnectPeerArns", list: true}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetTransitGatewayConnectPeerAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the transit gateway Connect peer associations.
    member transit_gateway_connect_peer_associations : ::Array(AWS::NetworkManager::TransitGatewayConnectPeerAssociation), "TransitGatewayConnectPeerAssociations"

    # The token to use for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetTransitGatewayPeeringRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the peering request.
    member peering_id : ::String, "PeeringId", ignore_serialize: true, required: true, http: {location: :label, wire: "PeeringId"}

    define_shape_methods
  end

  class GetTransitGatewayPeeringResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns information about a transit gateway peering.
    member transit_gateway_peering : AWS::NetworkManager::TransitGatewayPeering, "TransitGatewayPeering"

    define_shape_methods
  end

  class GetTransitGatewayRegistrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # The Amazon Resource Names (ARNs) of one or more transit gateways. The
    # maximum is 10.
    member transit_gateway_arns : ::Array(::String), "TransitGatewayArns", ignore_serialize: true, http: {location: :query, wire: "transitGatewayArns", list: true}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetTransitGatewayRegistrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The transit gateway registrations.
    member transit_gateway_registrations : ::Array(AWS::NetworkManager::TransitGatewayRegistration), "TransitGatewayRegistrations"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetTransitGatewayRouteTableAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the transit gateway route table attachment.
    member attachment_id : ::String, "AttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttachmentId"}

    define_shape_methods
  end

  class GetTransitGatewayRouteTableAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns information about the transit gateway route table attachment.
    member transit_gateway_route_table_attachment : AWS::NetworkManager::TransitGatewayRouteTableAttachment, "TransitGatewayRouteTableAttachment"

    define_shape_methods
  end

  class GetVpcAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the attachment.
    member attachment_id : ::String, "AttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttachmentId"}

    define_shape_methods
  end

  class GetVpcAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns details about a VPC attachment.
    member vpc_attachment : AWS::NetworkManager::VpcAttachment, "VpcAttachment"

    define_shape_methods
  end

  # Describes a global network. This is a single private network acting as a
  # high-level container for your network objects, including an Amazon Web
  # Services-managed Core Network.
  class GlobalNetwork
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId"

    # The Amazon Resource Name (ARN) of the global network.
    member global_network_arn : ::String, "GlobalNetworkArn"

    # The description of the global network.
    member description : ::String, "Description"

    # The date and time that the global network was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The state of the global network.
    member state : (AWS::NetworkManager::GlobalNetworkState | ::String), "State", converter: AWS::NetworkManager::Converters::GlobalNetworkState

    # The tags for the global network.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::GlobalNetworkState, GlobalNetworkState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "Message"

    # Indicates when to retry the request.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request has failed due to an internal error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message", http: true
  end

  # Describes a link.
  class Link
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the link.
    member link_id : ::String, "LinkId"

    # The Amazon Resource Name (ARN) of the link.
    member link_arn : ::String, "LinkArn"

    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId"

    # The ID of the site.
    member site_id : ::String, "SiteId"

    # The description of the link.
    member description : ::String, "Description"

    # The type of the link.
    member type_ : ::String, "Type"

    # The bandwidth for the link.
    member bandwidth : AWS::NetworkManager::Bandwidth, "Bandwidth"

    # The provider of the link.
    member provider : ::String, "Provider"

    # The date and time that the link was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The state of the link.
    member state : (AWS::NetworkManager::LinkState | ::String), "State", converter: AWS::NetworkManager::Converters::LinkState

    # The tags for the link.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods
  end

  # Describes the association between a device and a link.
  class LinkAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId"

    # The device ID for the link association.
    member device_id : ::String, "DeviceId"

    # The ID of the link.
    member link_id : ::String, "LinkId"

    # The state of the association.
    member link_association_state : (AWS::NetworkManager::LinkAssociationState | ::String), "LinkAssociationState", converter: AWS::NetworkManager::Converters::LinkAssociationState

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::LinkAssociationState, LinkAssociationState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::LinkState, LinkState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
  )

  class ListAttachmentNatConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of a core network. Returns the NAT configurations of
    # attachments in the core network that support NAT.
    member core_network_id : ::String, "CoreNetworkId"

    # The ID of an attachment. Returns the NAT configuration of the
    # specified attachment. If you specify both an attachment ID and a core
    # network ID, the attachment ID is used.
    member attachment_id : ::String, "AttachmentId"

    # The filters to apply to the results. Values for the same filter are
    # joined with OR, and different filters are joined with AND. You can
    # specify up to 10 filter values in total. The following filters are
    # supported:
    #
    # - `nat-gateway-support`: The state of NAT gateway support on the
    #   attachment, for example `ENABLED`.
    # - `nat-system-route-support`: Whether system routes are installed for
    #   the attachment, `true` or `false`.
    # - `rule-number`: The rule number of a NAT rule.
    # - `match-source-cidr`: The source CIDR block of a NAT rule. The value
    #   must exactly match the CIDR block of the rule.
    # - `nat-cidr`: The NAT CIDR block of a NAT rule. The value must exactly
    #   match the CIDR block of the rule.
    # - `nat-rule-state`: The state of a NAT rule, for example `ACTIVATED`.
    member filters : ::Hash(::String, ::Array(::String)), "Filters"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAttachmentNatConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The NAT configurations of the attachments.
    member attachment_nat_configurations : ::Array(AWS::NetworkManager::AttachmentNatConfiguration), "AttachmentNatConfigurations", required: true

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAttachmentRoutingPolicyAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core network to list attachment routing policy
    # associations for.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # The ID of a specific attachment to filter the routing policy
    # associations.
    member attachment_id : ::String, "AttachmentId", ignore_serialize: true, http: {location: :query, wire: "attachmentId"}

    # The maximum number of results to return in a single page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAttachmentRoutingPolicyAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of attachment routing policy associations.
    member attachment_routing_policy_associations : ::Array(AWS::NetworkManager::AttachmentRoutingPolicyAssociationSummary), "AttachmentRoutingPolicyAssociations"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAttachmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, http: {location: :query, wire: "coreNetworkId"}

    # The type of attachment.
    member attachment_type : (AWS::NetworkManager::AttachmentType | ::String), "AttachmentType", converter: AWS::NetworkManager::Converters::AttachmentType, ignore_serialize: true, http: {location: :query, wire: "attachmentType"}

    # The Region where the edge is located.
    member edge_location : ::String, "EdgeLocation", ignore_serialize: true, http: {location: :query, wire: "edgeLocation"}

    # The state of the attachment.
    member state : (AWS::NetworkManager::AttachmentState | ::String), "State", converter: AWS::NetworkManager::Converters::AttachmentState, ignore_serialize: true, http: {location: :query, wire: "state"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAttachmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the list of attachments.
    member attachments : ::Array(AWS::NetworkManager::Attachment), "Attachments"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConnectPeersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, http: {location: :query, wire: "coreNetworkId"}

    # The ID of the attachment.
    member connect_attachment_id : ::String, "ConnectAttachmentId", ignore_serialize: true, http: {location: :query, wire: "connectAttachmentId"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListConnectPeersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the Connect peers.
    member connect_peers : ::Array(AWS::NetworkManager::ConnectPeerSummary), "ConnectPeers"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListContextChangesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the context store.
    member context_store_id : ::String, "ContextStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "ContextStoreId"}

    # **Required.**
    # The version to return changes from. Specify a version returned by
    # `ListContexts`, `GetContextVersion`, or the `ToVersionId` of a
    # previous `ListContextChanges` request. If the version is no longer
    # available, the request fails, and you must call `ListContexts` to get
    # the current context entries.
    member from_version_id : ::String, "FromVersionId", ignore_serialize: true, required: true, http: {location: :query, wire: "fromVersionId"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListContextChangesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The context entries that were added or removed.
    member context_changes : ::Array(AWS::NetworkManager::ContextChange), "ContextChanges"

    # The version that the changes start from.
    member from_version_id : ::String, "FromVersionId"

    # The version that the changes bring the context entries up to. To get
    # later changes, specify this value as `FromVersionId` in your next
    # request. All pages of the same request return the same version.
    member to_version_id : ::String, "ToVersionId"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListContextStoreAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the context store.
    member context_store_id : ::String, "ContextStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "ContextStoreId"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListContextStoreAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The context store associations.
    member context_store_associations : ::Array(AWS::NetworkManager::ContextStoreAssociation), "ContextStoreAssociations"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListContextStoresRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of a global network. If you specify this parameter, only the
    # context stores in the global network are returned.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, http: {location: :query, wire: "globalNetworkId"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListContextStoresResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The context stores.
    member context_stores : ::Array(AWS::NetworkManager::ContextStore), "ContextStores"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListContextsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the context store.
    member context_store_id : ::String, "ContextStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "ContextStoreId"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListContextsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The context entries.
    member contexts : ::Array(AWS::NetworkManager::ContextEntry), "Contexts"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    # The version of the returned context entries. All pages of the same
    # request return the same version.
    member version_id : ::String, "VersionId"

    define_shape_methods
  end

  class ListCoreNetworkDryRunRoutesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # **Required.**
    # The edge location to return routes for.
    member edge_location : ::String, "EdgeLocation", required: true

    # The name of the segment to return routes for. You must specify either
    # `SegmentName` or `NetworkFunctionGroupName`, but not both.
    member segment_name : ::String, "SegmentName"

    # The name of the network function group to return routes for. You must
    # specify either `SegmentName` or `NetworkFunctionGroupName`, but not
    # both.
    member network_function_group_name : ::String, "NetworkFunctionGroupName"

    # **Required.**
    # The ID of the policy version that the dry run was started for.
    member policy_version_id : ::Int32, "PolicyVersionId", required: true

    # The Classless Inter-Domain Routing (CIDR) blocks that the routes must
    # exactly match. You can specify up to 10 values.
    member exact_cidr_matches : ::Array(::String), "ExactCidrMatches"

    # The CIDR blocks for which to return the most specific route (longest
    # prefix match). You can specify up to 10 values.
    member longest_prefix_matches : ::Array(::String), "LongestPrefixMatches"

    # The CIDR blocks that the CIDR blocks of the routes must be subnets of.
    # You can specify up to 10 values.
    member subnet_of_matches : ::Array(::String), "SubnetOfMatches"

    # The CIDR blocks that the CIDR blocks of the routes must encompass. For
    # example, if you specify 10.24.34.0/23, the results include
    # 10.24.34.0/22. You can specify up to 10 values.
    member supernet_of_matches : ::Array(::String), "SupernetOfMatches"

    # The IDs of the prefix lists that the routes must belong to. You can
    # specify up to 10 values.
    member prefix_list_ids : ::Array(::String), "PrefixListIds"

    # The states of the routes to return. You can specify up to 10 values.
    member states : ::Array((AWS::NetworkManager::RouteState | ::String)), "States", converter: ::JSON::ArrayConverter(AWS::NetworkManager::Converters::RouteState)

    # The types of the routes to return. You can specify up to 10 values.
    member types : ::Array((AWS::NetworkManager::RouteType | ::String)), "Types", converter: ::JSON::ArrayConverter(AWS::NetworkManager::Converters::RouteType)

    # Filters the routes by destination. Possible values:
    # `TRANSIT_GATEWAY_ATTACHMENT_ID`, `RESOURCE_ID`, or `RESOURCE_TYPE`.
    # You can specify up to 20 filters, with up to 20 values for each
    # filter.
    member destination_filters : ::Hash(::String, ::Array(::String)), "DestinationFilters"

    # The change states that the routes must have. For a description of each
    # change state, see `NetworkRoute$DryRunChangeState`.
    member dry_run_change_states : ::Array((AWS::NetworkManager::DryRunChangeState | ::String)), "DryRunChangeStates", converter: ::JSON::ArrayConverter(AWS::NetworkManager::Converters::DryRunChangeState)

    # Specifies whether to return only overlapping routes.
    member is_overlapping_route : ::Bool, "IsOverlappingRoute"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListCoreNetworkDryRunRoutesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The routes that the policy version produces.
    member network_routes : ::Array(AWS::NetworkManager::NetworkRoute), "NetworkRoutes"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCoreNetworkPolicyVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListCoreNetworkPolicyVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes core network policy versions.
    member core_network_policy_versions : ::Array(AWS::NetworkManager::CoreNetworkPolicyVersion), "CoreNetworkPolicyVersions"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCoreNetworkPrefixListAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core network to list prefix list associations for.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # The ARN of a specific prefix list to filter the associations.
    member prefix_list_arn : ::String, "PrefixListArn", ignore_serialize: true, http: {location: :query, wire: "prefixListArn"}

    # The maximum number of results to return in a single page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListCoreNetworkPrefixListAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of prefix list associations for the core network.
    member prefix_list_associations : ::Array(AWS::NetworkManager::PrefixListAssociation), "PrefixListAssociations"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCoreNetworkRoutingInformationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core network to retrieve routing information for.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # **Required.**
    # The name of the segment to filter routing information by.
    member segment_name : ::String, "SegmentName", required: true

    # **Required.**
    # The edge location to filter routing information by.
    member edge_location : ::String, "EdgeLocation", required: true

    # Filters to apply based on next hop information. Each filter value must
    # exactly match the corresponding next hop value. Values for the same
    # filter are joined with OR, and different filters are joined with AND.
    # The following filters are supported:
    #
    # - `core-network-attachment-id`: The ID of the core network attachment
    #   for the next hop, for example `attachment-0123456789abcdef0`.
    # - `segment-name`: The name of the segment for the next hop.
    # - `edge-location`: The edge location for the next hop, for example
    #   `us-east-1`.
    # - `resource-id`: The ID of the resource for the next hop.
    # - `resource-type`: The type of resource for the next hop. The possible
    #   values are `vpc`, `vpn`, `connect-peer`, `direct-connect-gateway`,
    #   `transit-gateway-route-table`, `attachment`, and `blackhole`.
    # - `ip-address`: The IP address of the next hop. For a Site-to-Site VPN
    #   next hop, this is the outside IP address of the AWS side of the VPN
    #   tunnel. For a Connect peer next hop, this is the core network BGP
    #   address of the Connect peer. The value must be a single IPv4 or IPv6
    #   address.
    #
    # You can specify up to 10 filter values in total across
    # `NextHopFilters` and the other match parameters in the request. Each
    # filter value can be up to 256 characters.
    member next_hop_filters : ::Hash(::String, ::Array(::String)), "NextHopFilters"

    # Exact prefix values to match when filtering routing information.
    member exact_prefix_matches : ::Array(::String), "ExactPrefixMatches"

    # Filters routing information based on the longest prefix that matches
    # each provided IP address.
    member longest_prefix_matches : ::Array(::String), "LongestPrefixMatches"

    # Prefix values to filter routing information whose prefix is a subnet
    # of the prefixes provided.
    member subnet_of_matches : ::Array(::String), "SubnetOfMatches"

    # Prefix values to filter routing information whose prefix is a supernet
    # of the prefixes provided.
    member supernet_of_matches : ::Array(::String), "SupernetOfMatches"

    # Local preference values to match when filtering routing information.
    member local_preference_matches : ::Array(::String), "LocalPreferenceMatches"

    # Exact AS path values to match when filtering routing information.
    member exact_as_path_matches : ::Array(::String), "ExactAsPathMatches"

    # Multi-Exit Discriminator (MED) values to match when filtering routing
    # information.
    member med_matches : ::Array(::String), "MedMatches"

    # BGP community values to match when filtering routing information.
    member community_matches : ::Array(::String), "CommunityMatches"

    # The maximum number of routing information entries to return in a
    # single page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListCoreNetworkRoutingInformationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of routing information for the core network.
    member core_network_routing_information : ::Array(AWS::NetworkManager::CoreNetworkRoutingInformation), "CoreNetworkRoutingInformation"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCoreNetworksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListCoreNetworksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the list of core networks.
    member core_networks : ::Array(AWS::NetworkManager::CoreNetworkSummary), "CoreNetworks"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListNetworkScopePrincipalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the network scope.
    member network_scope_id : ::String, "NetworkScopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkScopeId"}

    # The principals to return. Only principals that are associated with the
    # network scope are returned, so a page can contain fewer than
    # `MaxResults` principals and still include a `NextToken`. You can
    # specify from 1 to 100 principals.
    member principals : ::Array(::String), "Principals", ignore_serialize: true, http: {location: :query, wire: "principals", list: true}

    # The maximum number of results to return. Valid values are from 1 to
    # 500.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListNetworkScopePrincipalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the principals.
    member network_scope_principals : ::Array(AWS::NetworkManager::NetworkScopePrincipal), "NetworkScopePrincipals", required: true

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListNetworkScopesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return. Valid values are from 1 to
    # 500.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListNetworkScopesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the network scopes.
    member network_scopes : ::Array(AWS::NetworkManager::NetworkScopeSummary), "NetworkScopes", required: true

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOrganizationServiceAccessStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListOrganizationServiceAccessStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Displays the status of an Amazon Web Services Organization.
    member organization_status : AWS::NetworkManager::OrganizationStatus, "OrganizationStatus"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPeeringsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, http: {location: :query, wire: "coreNetworkId"}

    # Returns a list of a peering requests.
    member peering_type : (AWS::NetworkManager::PeeringType | ::String), "PeeringType", converter: AWS::NetworkManager::Converters::PeeringType, ignore_serialize: true, http: {location: :query, wire: "peeringType"}

    # Returns a list edge locations for the
    member edge_location : ::String, "EdgeLocation", ignore_serialize: true, http: {location: :query, wire: "edgeLocation"}

    # Returns a list of the peering request states.
    member state : (AWS::NetworkManager::PeeringState | ::String), "State", converter: AWS::NetworkManager::Converters::PeeringState, ignore_serialize: true, http: {location: :query, wire: "state"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPeeringsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the transit gateway peerings for the `ListPeerings` request.
    member peerings : ::Array(AWS::NetworkManager::Peering), "Peerings"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSSERegionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SSE provider.
    member sse_vendor : ::String, "SseVendor", ignore_serialize: true, required: true, http: {location: :query, wire: "sseVendor"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSSERegionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Regions where the SSE provider is available.
    member regions : ::Array(::String), "Regions", required: true

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSseConnectTransitGatewayAttachmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of an SSE connect. If you specify this parameter, only the
    # attachments of this SSE connect are returned.
    member sse_connect_id : ::String, "SseConnectId", ignore_serialize: true, http: {location: :query, wire: "sseConnectId"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSseConnectTransitGatewayAttachmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The SSE connect transit gateway attachments.
    member sse_connect_transit_gateway_attachments : ::Array(AWS::NetworkManager::SseConnectTransitGatewayAttachment), "SseConnectTransitGatewayAttachments", required: true

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSseConnectsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSseConnectsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The SSE connects.
    member sse_connects : ::Array(AWS::NetworkManager::SseConnect), "SseConnects", required: true

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, nonblank: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods

    def context_params : ::AWS::NetworkManager::Client::EndpointParams
      ::AWS::NetworkManager::Client::EndpointParams.new(
        resource_arn: @resource_arn,
      )
    end
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags.
    member tag_list : ::Array(AWS::NetworkManager::Tag), "TagList"

    define_shape_methods
  end

  # Describes a location.
  class Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The physical address.
    member address : ::String, "Address"

    # The latitude.
    member latitude : ::String, "Latitude"

    # The longitude.
    member longitude : ::String, "Longitude"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " address="
      io << "[REDACTED]"
      io << ", latitude="
      io << "[REDACTED]"
      io << ", longitude="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about a change in multipath resilience.
  class MultipathResilienceChangeValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The mode (best-effort/disabled) of multipath resilience.
    member mode : (AWS::NetworkManager::MultipathResilienceMode | ::String), "Mode", converter: AWS::NetworkManager::Converters::MultipathResilienceMode

    # A set of two edge locations.
    member edge_sets : ::Array(::Array(::String)), "EdgeSets"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::MultipathResilienceMode, MultipathResilienceMode,
    {BestEffort, "best-effort", ""},
    {Disabled, "disabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::NatGatewaySupportState, NatGatewaySupportState,
    {Enabled, "ENABLED", ""},
    {Enabling, "ENABLING", ""},
    {Disabled, "DISABLED", ""},
    {Disabling, "DISABLING", ""},
    {PendingAttachmentAcceptance, "PENDING_ATTACHMENT_ACCEPTANCE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::NatGatewaySupportValue, NatGatewaySupportValue,
    {Enable, "ENABLE", ""},
    {Disable, "DISABLE", ""},
  )

  # Describes a NAT rule of an attachment.
  class NatRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rule number. Rule numbers identify the rules of an attachment and
    # don't set the order in which rules are evaluated.
    member rule_number : ::Int32, "RuleNumber"

    # The source CIDR block that the rule matches for traffic from the
    # attachment.
    member match_source_cidr : ::String, "MatchSourceCidr"

    # The CIDR block that matching source addresses are translated to.
    member nat_cidr : ::String, "NatCidr"

    # The state of the NAT rule. The possible values are the following:
    #
    # - `CREATING`: The rule is being created.
    # - `MODIFYING`: The rule is being modified.
    # - `DELETING`: The rule is being deleted.
    # - `ACTIVATING`: NAT gateway support is being enabled, and the rule is
    #   being applied.
    # - `ACTIVATED`: NAT gateway support is enabled, and the rule is
    #   applied.
    # - `DEACTIVATING`: NAT gateway support is being disabled, and the rule
    #   is being removed from use.
    # - `DEACTIVATED`: NAT gateway support is disabled, and the rule isn't
    #   applied.
    # - `FAILED`: The attachment failed to be created, and the rule isn't
    #   applied.
    # - `PENDING_ATTACHMENT_ACCEPTANCE`: The attachment is pending
    #   acceptance. The rule is applied after the attachment is accepted.
    member state : (AWS::NetworkManager::NatRuleState | ::String), "State", converter: AWS::NetworkManager::Converters::NatRuleState

    define_shape_methods
  end

  # Describes a NAT rule to configure on an attachment. Source addresses in
  # the source CIDR block of traffic from the attachment are translated to
  # the same host addresses in the NAT CIDR block. Traffic to an address in
  # the NAT CIDR block is translated back to the matching address in the
  # source CIDR block.
  class NatRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The rule number, from 1 to 32766. Each rule number must be unique for
    # the attachment.
    member rule_number : ::Int32, "RuleNumber", required: true

    # **Required.**
    # The IPv4 CIDR block to match against the source address of traffic
    # from the attachment. The CIDR block can't overlap with the multicast
    # range (224.0.0.0/4).
    member match_source_cidr : ::String, "MatchSourceCidr", required: true

    # **Required.**
    # The IPv4 CIDR block to translate matching source addresses to. The
    # prefix length must be the same as the prefix length of
    # `MatchSourceCidr`. The CIDR block must be within a private (RFC 1918)
    # or shared address space (RFC 6598) range. The CIDR blocks of the NAT
    # rules of an attachment can't overlap with each other.
    member nat_cidr : ::String, "NatCidr", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::NatRuleState, NatRuleState,
    {Creating, "CREATING", ""},
    {Modifying, "MODIFYING", ""},
    {Deleting, "DELETING", ""},
    {Activated, "ACTIVATED", ""},
    {Activating, "ACTIVATING", ""},
    {Deactivated, "DEACTIVATED", ""},
    {Deactivating, "DEACTIVATING", ""},
    {Failed, "FAILED", ""},
    {PendingAttachmentAcceptance, "PENDING_ATTACHMENT_ACCEPTANCE", ""},
  )

  # Describes a network function group for service insertion.
  class NetworkFunctionGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the network function group.
    member name : ::String, "Name"

    define_shape_methods
  end

  # Describes a network resource.
  class NetworkResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the gateway.
    member registered_gateway_arn : ::String, "RegisteredGatewayArn"

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId"

    # The Amazon Web Services Region.
    member aws_region : ::String, "AwsRegion"

    # The Amazon Web Services account ID.
    member account_id : ::String, "AccountId"

    # The resource type.
    #
    # The following are the supported resource types for Direct Connect:
    #
    # - `dxcon`
    # - `dx-gateway`
    # - `dx-vif`
    #
    # The following are the supported resource types for Network Manager:
    #
    # - `attachment`
    # - `connect-peer`
    # - `connection`
    # - `core-network`
    # - `device`
    # - `link`
    # - `peering`
    # - `site`
    #
    # The following are the supported resource types for Amazon VPC:
    #
    # - `customer-gateway`
    # - `transit-gateway`
    # - `transit-gateway-attachment`
    # - `transit-gateway-connect-peer`
    # - `transit-gateway-route-table`
    # - `vpn-connection`
    member resource_type : ::String, "ResourceType"

    # The ID of the resource.
    member resource_id : ::String, "ResourceId"

    # The ARN of the resource.
    member resource_arn : ::String, "ResourceArn"

    # Information about the resource, in JSON format. Network Manager gets
    # this information by describing the resource using its Describe API
    # call.
    member definition : ::String, "Definition"

    # The time that the resource definition was retrieved.
    member definition_timestamp : ::Time, "DefinitionTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The tags.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # The resource metadata.
    member metadata : ::Hash(::String, ::String), "Metadata"

    define_shape_methods
  end

  # Describes a resource count.
  class NetworkResourceCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource type.
    member resource_type : ::String, "ResourceType"

    # The resource count.
    member count : ::Int32, "Count"

    define_shape_methods
  end

  # Describes a network resource.
  class NetworkResourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the gateway.
    member registered_gateway_arn : ::String, "RegisteredGatewayArn"

    # The ARN of the resource.
    member resource_arn : ::String, "ResourceArn"

    # The resource type.
    member resource_type : ::String, "ResourceType"

    # Information about the resource, in JSON format. Network Manager gets
    # this information by describing the resource using its Describe API
    # call.
    member definition : ::String, "Definition"

    # The value for the Name tag.
    member name_tag : ::String, "NameTag"

    # Indicates whether this is a middlebox appliance.
    member is_middlebox : ::Bool, "IsMiddlebox", default: false

    define_shape_methods
  end

  # Describes a network route.
  class NetworkRoute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the route, such as a CIDR block.
    member destination_cidr_block : ::String, "DestinationCidrBlock"

    # The destinations.
    member destinations : ::Array(AWS::NetworkManager::NetworkRouteDestination), "Destinations"

    # The ID of the prefix list.
    member prefix_list_id : ::String, "PrefixListId"

    # The route state. The possible values are `ACTIVE`, `BLACKHOLE`, and
    # `PENDING_DEPLOYMENT`.
    #
    # `PENDING_DEPLOYMENT` - The route might not be installed, because
    # routing policies or service insertion act on an overlapping CIDR
    # block. The route is resolved only after the policy version is
    # deployed. Only `ListCoreNetworkDryRunRoutes` returns this value.
    member state : (AWS::NetworkManager::RouteState | ::String), "State", converter: AWS::NetworkManager::Converters::RouteState

    # The route type. The possible values are `PROPAGATED`, `STATIC`, and
    # `SYSTEM`. A `SYSTEM` route is installed by the core network for the
    # NAT CIDR block of an attachment's NAT rule.
    member type_ : (AWS::NetworkManager::RouteType | ::String), "Type", converter: AWS::NetworkManager::Converters::RouteType

    # Indicates whether the route overlaps with another route, so that the
    # route used to forward traffic can't be determined. Only
    # `ListCoreNetworkDryRunRoutes` returns this value.
    member is_overlapping_route : ::Bool, "IsOverlappingRoute", default: false

    # How the route changes when the policy version is applied, compared to
    # the current routes of the core network. Only
    # `ListCoreNetworkDryRunRoutes` returns this value.
    #
    # Possible values:
    #
    # `ADDED` - The policy version adds the route.
    #
    # `REMOVED` - The policy version removes the route.
    #
    # `UPDATED` - The policy version changes the route.
    #
    # `NO_CHANGES` - The policy version doesn't change the route.
    member dry_run_change_state : (AWS::NetworkManager::DryRunChangeState | ::String), "DryRunChangeState", converter: AWS::NetworkManager::Converters::DryRunChangeState

    define_shape_methods
  end

  # Describes the destination of a network route.
  class NetworkRouteDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a core network attachment.
    member core_network_attachment_id : ::String, "CoreNetworkAttachmentId"

    # The ID of the transit gateway attachment.
    member transit_gateway_attachment_id : ::String, "TransitGatewayAttachmentId"

    # The name of the segment.
    member segment_name : ::String, "SegmentName"

    # The network function group name associated with the destination.
    member network_function_group_name : ::String, "NetworkFunctionGroupName"

    # The edge location for the network destination.
    member edge_location : ::String, "EdgeLocation"

    # The resource type.
    member resource_type : ::String, "ResourceType"

    # The ID of the resource.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # Describes a network scope.
  class NetworkScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the network scope.
    member network_scope_id : ::String, "NetworkScopeId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the network scope.
    member network_scope_arn : ::String, "NetworkScopeArn", required: true

    # **Required.**
    # The name of the network scope.
    member name : ::String, "Name", required: true

    # **Required.**
    # How the network scope admits principals. Each principal must be the ID
    # of an AWS account that has the AWS Network Manager service-linked
    # role. With `ACCOUNTS`, the account can be any AWS account. With
    # `ORGANIZATIONS`, the account that owns the network scope must be the
    # management account or a delegated administrator for AWS Network
    # Manager in its organization, and each principal must be an active
    # member account of that organization. A delegated administrator can't
    # add the management account. You choose the access mode when you create
    # the network scope, and you can't change it.
    member access_mode : (AWS::NetworkManager::NetworkScopeAccessMode | ::String), "AccessMode", converter: AWS::NetworkManager::Converters::NetworkScopeAccessMode, required: true

    # **Required.**
    # The AWS Regions that the network scope covers.
    member network_scope_regions : ::Array(::String), "NetworkScopeRegions", required: true

    # **Required.**
    # The state of the network scope. The possible values are the following:
    #
    # - `PENDING`: The network scope is being created.
    # - `AVAILABLE`: The network scope is ready to use.
    # - `UPDATING`: A change to the Regions of the network scope is being
    #   applied.
    # - `DELETING`: The network scope is being deleted.
    # - `DELETED`: The network scope is deleted. `GetNetworkScope` and
    #   `ListNetworkScopes` return it for 2 hours.
    # - `FAILED`: A prerequisite that you must complete blocked the creation
    #   or the deletion of the network scope. The network scope isn't in
    #   use, `StateReason` describes what to complete, and deleting the
    #   network scope is the only way to leave this state. A change that's
    #   blocked by a prerequisite that you must complete leaves the network
    #   scope `AVAILABLE` with a `StateReason`. If a change fails for
    #   another reason, the network scope stays `UPDATING` while the change
    #   is retried.
    member state : (AWS::NetworkManager::NetworkScopeState | ::String), "State", converter: AWS::NetworkManager::Converters::NetworkScopeState, required: true

    # **Required.**
    # The date and time that the network scope was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The reason for the current state of the network scope. A `FAILED`
    # network scope always has a reason. An `AVAILABLE` network scope has a
    # reason when there's a prerequisite that you must complete. For an
    # `AVAILABLE` network scope, the reason clears after you resolve the
    # cause and the network scope is next checked. A `FAILED` network scope
    # keeps its reason until you delete it.
    member state_reason : AWS::NetworkManager::NetworkScopeStateReason, "StateReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::NetworkScopeAccessMode, NetworkScopeAccessMode,
    {Accounts, "ACCOUNTS", ""},
    {Organizations, "ORGANIZATIONS", ""},
  )

  # Describes a principal associated with a network scope.
  class NetworkScopePrincipal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the network scope.
    member network_scope_id : ::String, "NetworkScopeId", required: true

    # **Required.**
    # The principal.
    member principal : ::String, "Principal", required: true

    # **Required.**
    # The AWS Regions of the network scope. A principal always has all of
    # the Regions of the network scope. If the account isn't covered in a
    # Region for a reason that you must fix, `StateReason` says so.
    member principal_regions : ::Array(::String), "PrincipalRegions", required: true

    # **Required.**
    # The state of the principal. The possible values are the following:
    #
    # - `ASSOCIATING`: The principal is being associated with the network
    #   scope.
    # - `ASSOCIATED`: The principal is associated with the network scope.
    # - `FAILED`: The principal isn't covered in any Region of the network
    #   scope. If you must fix the cause, `StateReason` describes it. The
    #   association is retried, and the principal becomes `ASSOCIATED` when
    #   it's covered in at least one Region.
    # - `DISASSOCIATING`: The principal is being disassociated from the
    #   network scope.
    # - `DISASSOCIATED`: The principal is disassociated from the network
    #   scope. The network scope then removes the principal, so
    #   `ListNetworkScopePrincipals` no longer returns it.
    # - `INACTIVE`: The principal no longer qualifies for the network scope,
    #   because the account left the organization or the network scope's
    #   owner lost its standing in the organization. The network scope keeps
    #   the principal but doesn't cover it, and `StateReason` describes the
    #   cause. The principal returns to `ASSOCIATING` when the cause is
    #   resolved. This state applies only to network scopes with the
    #   `ORGANIZATIONS` access mode.
    member state : (AWS::NetworkManager::NetworkScopePrincipalState | ::String), "State", converter: AWS::NetworkManager::Converters::NetworkScopePrincipalState, required: true

    # The reason for the current state of the principal. A reason is always
    # returned for a principal in the `INACTIVE` state. For a principal in
    # the `FAILED` state, or in the `ASSOCIATED` state when it covers only
    # some of the Regions of the network scope, a reason is returned when
    # the cause is one that you must fix. A reason is also returned for a
    # principal in the `DISASSOCIATING` state when you must complete a
    # prerequisite to finish removing it.
    member state_reason : AWS::NetworkManager::NetworkScopePrincipalStateReason, "StateReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::NetworkScopePrincipalState, NetworkScopePrincipalState,
    {Associating, "ASSOCIATING", ""},
    {Associated, "ASSOCIATED", ""},
    {Failed, "FAILED", ""},
    {Disassociating, "DISASSOCIATING", ""},
    {Disassociated, "DISASSOCIATED", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Contains a code and a message that describe why a network scope
  # principal is in its current state, for example why the account isn't
  # covered in a Region of the network scope.
  class NetworkScopePrincipalStateReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A stable code that identifies why the resource is in its current
    # state. Branch on this value rather than on `Message`.
    member code : (AWS::NetworkManager::NetworkScopePrincipalStateReasonCode | ::String), "Code", converter: AWS::NetworkManager::Converters::NetworkScopePrincipalStateReasonCode

    # A human-readable description of the reason, including details such as
    # the action that was denied, the account, or the Region. Don't parse
    # this value to determine state.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::NetworkScopePrincipalStateReasonCode, NetworkScopePrincipalStateReasonCode,
    {OrganizationAccessLost, "ORGANIZATION_ACCESS_LOST", ""},
    {ScopeOwnerNotOrganizationMember, "SCOPE_OWNER_NOT_ORGANIZATION_MEMBER", ""},
    {NetworkManagerServiceAccessNotEnabled, "NETWORK_MANAGER_SERVICE_ACCESS_NOT_ENABLED", ""},
    {ScopeOwnerNotNetworkManagerDelegatedAdministrator, "SCOPE_OWNER_NOT_NETWORK_MANAGER_DELEGATED_ADMINISTRATOR", ""},
    {NotInOwnerOrganization, "NOT_IN_OWNER_ORGANIZATION", ""},
    {OrganizationalUnitDeleted, "ORGANIZATIONAL_UNIT_DELETED", ""},
    {NetworkManagerServiceLinkedRoleNotAssumable, "NETWORK_MANAGER_SERVICE_LINKED_ROLE_NOT_ASSUMABLE", ""},
    {RegionNotEnabled, "REGION_NOT_ENABLED", ""},
    {NetworkSecurityAnalysisPolicyManagementNotDelegated, "NETWORK_SECURITY_ANALYSIS_POLICY_MANAGEMENT_NOT_DELEGATED", ""},
    {NetworkSecurityAnalysisPolicyAttachmentLimitExceeded, "NETWORK_SECURITY_ANALYSIS_POLICY_ATTACHMENT_LIMIT_EXCEEDED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::NetworkScopeState, NetworkScopeState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
  )

  # Contains a code and a message that describe why a network scope is in
  # its current state.
  class NetworkScopeStateReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A stable code that identifies why the resource is in its current
    # state. Branch on this value rather than on `Message`.
    member code : (AWS::NetworkManager::NetworkScopeStateReasonCode | ::String), "Code", converter: AWS::NetworkManager::Converters::NetworkScopeStateReasonCode

    # A human-readable description of the reason, including details such as
    # the action that was denied, the account, or the Region. Don't parse
    # this value to determine state.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::NetworkScopeStateReasonCode, NetworkScopeStateReasonCode,
    {ScopeOwnerNotOrganizationMember, "SCOPE_OWNER_NOT_ORGANIZATION_MEMBER", ""},
    {NetworkManagerServiceAccessNotEnabled, "NETWORK_MANAGER_SERVICE_ACCESS_NOT_ENABLED", ""},
    {ScopeOwnerNotNetworkManagerDelegatedAdministrator, "SCOPE_OWNER_NOT_NETWORK_MANAGER_DELEGATED_ADMINISTRATOR", ""},
    {NetworkSecurityAnalysisServiceAccessNotEnabled, "NETWORK_SECURITY_ANALYSIS_SERVICE_ACCESS_NOT_ENABLED", ""},
    {NetworkSecurityAnalysisPolicyTypeNotEnabled, "NETWORK_SECURITY_ANALYSIS_POLICY_TYPE_NOT_ENABLED", ""},
    {NetworkSecurityAnalysisPolicyManagementNotDelegated, "NETWORK_SECURITY_ANALYSIS_POLICY_MANAGEMENT_NOT_DELEGATED", ""},
    {PrincipalsNotFullyCovered, "PRINCIPALS_NOT_FULLY_COVERED", ""},
  )

  # Describes a network scope returned by `ListNetworkScopes`.
  class NetworkScopeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the network scope.
    member network_scope_id : ::String, "NetworkScopeId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the network scope.
    member network_scope_arn : ::String, "NetworkScopeArn", required: true

    # **Required.**
    # The name of the network scope.
    member name : ::String, "Name", required: true

    # **Required.**
    # How the network scope admits principals. Each principal must be the ID
    # of an AWS account that has the AWS Network Manager service-linked
    # role. With `ACCOUNTS`, the account can be any AWS account. With
    # `ORGANIZATIONS`, the account that owns the network scope must be the
    # management account or a delegated administrator for AWS Network
    # Manager in its organization, and each principal must be an active
    # member account of that organization. A delegated administrator can't
    # add the management account. You choose the access mode when you create
    # the network scope, and you can't change it.
    member access_mode : (AWS::NetworkManager::NetworkScopeAccessMode | ::String), "AccessMode", converter: AWS::NetworkManager::Converters::NetworkScopeAccessMode, required: true

    # **Required.**
    # The state of the network scope. To see the Regions of the network
    # scope, call `GetNetworkScope`.
    member state : (AWS::NetworkManager::NetworkScopeState | ::String), "State", converter: AWS::NetworkManager::Converters::NetworkScopeState, required: true

    # **Required.**
    # The date and time that the network scope was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The reason for the current state of the network scope, if a reason
    # applies.
    member state_reason : AWS::NetworkManager::NetworkScopeStateReason, "StateReason"

    define_shape_methods
  end

  # Describes the telemetry information for a resource.
  class NetworkTelemetry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the gateway.
    member registered_gateway_arn : ::String, "RegisteredGatewayArn"

    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId"

    # The Amazon Web Services Region.
    member aws_region : ::String, "AwsRegion"

    # The Amazon Web Services account ID.
    member account_id : ::String, "AccountId"

    # The resource type.
    member resource_type : ::String, "ResourceType"

    # The ID of the resource.
    member resource_id : ::String, "ResourceId"

    # The ARN of the resource.
    member resource_arn : ::String, "ResourceArn"

    # The address.
    member address : ::String, "Address"

    # The connection health.
    member health : AWS::NetworkManager::ConnectionHealth, "Health"

    define_shape_methods
  end

  # The status of an Amazon Web Services Organization and the accounts
  # within that organization.
  class OrganizationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of an Amazon Web Services Organization.
    member organization_id : ::String, "OrganizationId"

    # The status of the organization's AWS service access. This will be
    # `ENABLED` or `DISABLED`.
    member organization_aws_service_access_status : ::String, "OrganizationAwsServiceAccessStatus"

    # The status of the SLR deployment for the account. This will be either
    # `SUCCEEDED` or `IN_PROGRESS`.
    member slr_deployment_status : ::String, "SLRDeploymentStatus"

    # The current service-linked role (SLR) deployment status for an Amazon
    # Web Services Organization's accounts. This will be either `SUCCEEDED`
    # or `IN_PROGRESS`.
    member account_status_list : ::Array(AWS::NetworkManager::AccountStatus), "AccountStatusList"

    define_shape_methods
  end

  # Describes a path component.
  class PathComponent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sequence number in the path. The destination is 0.
    member sequence : ::Int32, "Sequence"

    # The resource.
    member resource : AWS::NetworkManager::NetworkResourceSummary, "Resource"

    # The destination CIDR block in the route table.
    member destination_cidr_block : ::String, "DestinationCidrBlock"

    define_shape_methods
  end

  # Describes a peering connection.
  class Peering
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the core network for the peering request.
    member core_network_id : ::String, "CoreNetworkId"

    # The ARN of a core network.
    member core_network_arn : ::String, "CoreNetworkArn"

    # The ID of the peering attachment.
    member peering_id : ::String, "PeeringId"

    # The ID of the account owner.
    member owner_account_id : ::String, "OwnerAccountId"

    # The type of peering. This will be `TRANSIT_GATEWAY`.
    member peering_type : (AWS::NetworkManager::PeeringType | ::String), "PeeringType", converter: AWS::NetworkManager::Converters::PeeringType

    # The current state of the peering connection.
    member state : (AWS::NetworkManager::PeeringState | ::String), "State", converter: AWS::NetworkManager::Converters::PeeringState

    # The edge location for the peer.
    member edge_location : ::String, "EdgeLocation"

    # The resource ARN of the peer.
    member resource_arn : ::String, "ResourceArn"

    # The list of key-value tags associated with the peering.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # The timestamp when the attachment peer was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Describes the error associated with the peering request.
    member last_modification_errors : ::Array(AWS::NetworkManager::PeeringError), "LastModificationErrors"

    define_shape_methods
  end

  # Describes an error associated with a peering request.
  class PeeringError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code for the peering request.
    member code : (AWS::NetworkManager::PeeringErrorCode | ::String), "Code", converter: AWS::NetworkManager::Converters::PeeringErrorCode

    # The message associated with the error `code`.
    member message : ::String, "Message"

    # The ARN of the requested peering resource.
    member resource_arn : ::String, "ResourceArn"

    # The ID of the Peering request.
    member request_id : ::String, "RequestId"

    # Provides additional information about missing permissions for the
    # peering error.
    member missing_permissions_context : AWS::NetworkManager::PermissionsErrorContext, "MissingPermissionsContext"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::PeeringErrorCode, PeeringErrorCode,
    {TransitGatewayNotFound, "TRANSIT_GATEWAY_NOT_FOUND", ""},
    {TransitGatewayPeersLimitExceeded, "TRANSIT_GATEWAY_PEERS_LIMIT_EXCEEDED", ""},
    {MissingRequiredPermissions, "MISSING_PERMISSIONS", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {EdgeLocationPeerDuplicate, "EDGE_LOCATION_PEER_DUPLICATE", ""},
    {InvalidTransitGatewayState, "INVALID_TRANSIT_GATEWAY_STATE", ""},
    {TransitGatewayEncryptionNotSupported, "TRANSIT_GATEWAY_ENCRYPTION_NOT_SUPPORTED", ""},
    {CreationFailed, "CREATION_FAILED", ""},
    {DeletionFailed, "DELETION_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::PeeringState, PeeringState,
    {Creating, "CREATING", ""},
    {Failed, "FAILED", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::PeeringType, PeeringType,
    {TransitGateway, "TRANSIT_GATEWAY", ""},
  )

  # Describes additional information about missing permissions.
  class PermissionsErrorContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The missing permissions.
    member missing_permission : ::String, "MissingPermission"

    define_shape_methods
  end

  # Information about a prefix list association with a core network.
  class PrefixListAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the core network in the association.
    member core_network_id : ::String, "CoreNetworkId"

    # The ARN of the prefix list in the association.
    member prefix_list_arn : ::String, "PrefixListArn"

    # The alias of the prefix list in the association.
    member prefix_list_alias : ::String, "PrefixListAlias"

    define_shape_methods
  end

  # Describes proposed changes to a network function group.
  class ProposedNetworkFunctionGroupChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of proposed changes to the key-value tags associated with the
    # network function group.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # The proposed new attachment policy rule number for the network
    # function group.
    member attachment_policy_rule_number : ::Int32, "AttachmentPolicyRuleNumber"

    # The proposed name change for the network function group name.
    member network_function_group_name : ::String, "NetworkFunctionGroupName"

    define_shape_methods
  end

  # Describes a proposed segment change. In some cases, the segment change
  # must first be evaluated and accepted.
  class ProposedSegmentChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of key-value tags that changed for the segment.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    # The rule number in the policy document that applies to this change.
    member attachment_policy_rule_number : ::Int32, "AttachmentPolicyRuleNumber"

    # The name of the segment to change.
    member segment_name : ::String, "SegmentName"

    define_shape_methods
  end

  class PutAttachmentRoutingPolicyLabelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core network containing the attachment.
    member core_network_id : ::String, "CoreNetworkId", required: true

    # **Required.**
    # The ID of the attachment to apply the routing policy label to.
    member attachment_id : ::String, "AttachmentId", required: true

    # **Required.**
    # The routing policy label to apply to the attachment.
    member routing_policy_label : ::String, "RoutingPolicyLabel", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PutAttachmentRoutingPolicyLabelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the core network containing the attachment.
    member core_network_id : ::String, "CoreNetworkId"

    # The ID of the attachment that received the routing policy label.
    member attachment_id : ::String, "AttachmentId"

    # The routing policy label that was applied to the attachment.
    member routing_policy_label : ::String, "RoutingPolicyLabel"

    define_shape_methods
  end

  class PutCoreNetworkPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # **Required.**
    # The policy document.
    member policy_document : ::String, "PolicyDocument", required: true

    # a core network policy description.
    member description : ::String, "Description"

    # The ID of a core network policy.
    member latest_version_id : ::Int32, "LatestVersionId"

    # The client token associated with the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PutCoreNetworkPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the changed core network policy.
    member core_network_policy : AWS::NetworkManager::CoreNetworkPolicy, "CoreNetworkPolicy"

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The JSON resource policy document.
    member policy_document : ::String, "PolicyDocument", required: true

    # **Required.**
    # The ARN of the resource policy.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RegisterTransitGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the transit gateway.
    member transit_gateway_arn : ::String, "TransitGatewayArn", required: true

    define_shape_methods
  end

  class RegisterTransitGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the transit gateway registration.
    member transit_gateway_registration : AWS::NetworkManager::TransitGatewayRegistration, "TransitGatewayRegistration"

    define_shape_methods
  end

  class RejectAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the attachment.
    member attachment_id : ::String, "AttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttachmentId"}

    define_shape_methods
  end

  class RejectAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the rejected attachment request.
    member attachment : AWS::NetworkManager::Attachment, "Attachment"

    define_shape_methods
  end

  # Describes a resource relationship.
  class Relationship
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the resource.
    member from : ::String, "From"

    # The ARN of the resource.
    member to : ::String, "To"

    define_shape_methods
  end

  class RemoveAttachmentRoutingPolicyLabelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core network containing the attachment.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # **Required.**
    # The ID of the attachment to remove the routing policy label from.
    member attachment_id : ::String, "AttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttachmentId"}

    define_shape_methods
  end

  class RemoveAttachmentRoutingPolicyLabelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the core network containing the attachment.
    member core_network_id : ::String, "CoreNetworkId"

    # The ID of the attachment from which the routing policy label was
    # removed.
    member attachment_id : ::String, "AttachmentId"

    # The routing policy label that was removed from the attachment.
    member routing_policy_label : ::String, "RoutingPolicyLabel"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The resource type.
    member resource_type : ::String, "ResourceType"

    # The specified resource could not be found.
    member context : ::Hash(::String, ::String), "Context"

    define_shape_methods
  end

  # The specified resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class RestoreCoreNetworkPolicyVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # **Required.**
    # The ID of the policy version to restore.
    member policy_version_id : ::Int32, "PolicyVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "PolicyVersionId"}

    define_shape_methods
  end

  class RestoreCoreNetworkPolicyVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the restored core network policy.
    member core_network_policy : AWS::NetworkManager::CoreNetworkPolicy, "CoreNetworkPolicy"

    define_shape_methods
  end

  # Describes a route analysis.
  class RouteAnalysis
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId"

    # The ID of the AWS account that created the route analysis.
    member owner_account_id : ::String, "OwnerAccountId"

    # The ID of the route analysis.
    member route_analysis_id : ::String, "RouteAnalysisId"

    # The time that the analysis started.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The status of the route analysis.
    member status : (AWS::NetworkManager::RouteAnalysisStatus | ::String), "Status", converter: AWS::NetworkManager::Converters::RouteAnalysisStatus

    # The source.
    member source : AWS::NetworkManager::RouteAnalysisEndpointOptions, "Source"

    # The destination.
    member destination : AWS::NetworkManager::RouteAnalysisEndpointOptions, "Destination"

    # Indicates whether to analyze the return path. The return path is not
    # analyzed if the forward path analysis does not succeed.
    member include_return_path : ::Bool, "IncludeReturnPath", default: false

    # Indicates whether to include the location of middlebox appliances in
    # the route analysis.
    member use_middleboxes : ::Bool, "UseMiddleboxes", default: false

    # The forward path.
    member forward_path : AWS::NetworkManager::RouteAnalysisPath, "ForwardPath"

    # The return path.
    member return_path : AWS::NetworkManager::RouteAnalysisPath, "ReturnPath"

    define_shape_methods
  end

  # Describes the status of an analysis at completion.
  class RouteAnalysisCompletion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The result of the analysis. If the status is `NOT_CONNECTED`, check
    # the reason code.
    member result_code : (AWS::NetworkManager::RouteAnalysisCompletionResultCode | ::String), "ResultCode", converter: AWS::NetworkManager::Converters::RouteAnalysisCompletionResultCode

    # The reason code. Available only if a connection is not found.
    #
    # - `BLACKHOLE_ROUTE_FOR_DESTINATION_FOUND` - Found a black hole route
    #   with the destination CIDR block.
    # - `CYCLIC_PATH_DETECTED` - Found the same resource multiple times
    #   while traversing the path.
    # - `INACTIVE_ROUTE_FOR_DESTINATION_FOUND` - Found an inactive route
    #   with the destination CIDR block.
    # - `MAX_HOPS_EXCEEDED` - Analysis exceeded 64 hops without finding the
    #   destination.
    # - `ROUTE_NOT_FOUND` - Cannot find a route table with the destination
    #   CIDR block.
    # - `TGW_ATTACH_ARN_NO_MATCH` - Found an attachment, but not with the
    #   correct destination ARN.
    # - `TGW_ATTACH_NOT_FOUND` - Cannot find an attachment.
    # - `TGW_ATTACH_NOT_IN_TGW` - Found an attachment, but not to the
    #   correct transit gateway.
    # - `TGW_ATTACH_STABLE_ROUTE_TABLE_NOT_FOUND` - The state of the route
    #   table association is not associated.
    member reason_code : (AWS::NetworkManager::RouteAnalysisCompletionReasonCode | ::String), "ReasonCode", converter: AWS::NetworkManager::Converters::RouteAnalysisCompletionReasonCode

    # Additional information about the path. Available only if a connection
    # is not found.
    member reason_context : ::Hash(::String, ::String), "ReasonContext"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::RouteAnalysisCompletionReasonCode, RouteAnalysisCompletionReasonCode,
    {TransitGatewayAttachmentNotFound, "TRANSIT_GATEWAY_ATTACHMENT_NOT_FOUND", ""},
    {TransitGatewayAttachmentNotInTransitGateway, "TRANSIT_GATEWAY_ATTACHMENT_NOT_IN_TRANSIT_GATEWAY", ""},
    {CyclicPathDetected, "CYCLIC_PATH_DETECTED", ""},
    {TransitGatewayAttachmentStableRouteTableNotFound, "TRANSIT_GATEWAY_ATTACHMENT_STABLE_ROUTE_TABLE_NOT_FOUND", ""},
    {RouteNotFound, "ROUTE_NOT_FOUND", ""},
    {BlackholeRouteForDestinationFound, "BLACKHOLE_ROUTE_FOR_DESTINATION_FOUND", ""},
    {InactiveRouteForDestinationFound, "INACTIVE_ROUTE_FOR_DESTINATION_FOUND", ""},
    {TransitGatewayAttachment, "TRANSIT_GATEWAY_ATTACHMENT_ATTACH_ARN_NO_MATCH", ""},
    {MaxHopsExceeded, "MAX_HOPS_EXCEEDED", ""},
    {PossibleMiddlebox, "POSSIBLE_MIDDLEBOX", ""},
    {NoDestinationArnProvided, "NO_DESTINATION_ARN_PROVIDED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::RouteAnalysisCompletionResultCode, RouteAnalysisCompletionResultCode,
    {Connected, "CONNECTED", ""},
    {NotConnected, "NOT_CONNECTED", ""},
  )

  # Describes a source or a destination.
  class RouteAnalysisEndpointOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the transit gateway attachment.
    member transit_gateway_attachment_arn : ::String, "TransitGatewayAttachmentArn"

    # The ARN of the transit gateway.
    member transit_gateway_arn : ::String, "TransitGatewayArn"

    # The IP address.
    member ip_address : ::String, "IpAddress"

    define_shape_methods
  end

  # Describes a source or a destination.
  class RouteAnalysisEndpointOptionsSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the transit gateway attachment.
    member transit_gateway_attachment_arn : ::String, "TransitGatewayAttachmentArn"

    # The IP address.
    member ip_address : ::String, "IpAddress"

    define_shape_methods
  end

  # Describes a route analysis path.
  class RouteAnalysisPath
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the analysis at completion.
    member completion_status : AWS::NetworkManager::RouteAnalysisCompletion, "CompletionStatus"

    # The route analysis path.
    member path : ::Array(AWS::NetworkManager::PathComponent), "Path"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::RouteAnalysisStatus, RouteAnalysisStatus,
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::RouteState, RouteState,
    {Active, "ACTIVE", ""},
    {Blackhole, "BLACKHOLE", ""},
    {PendingDeployment, "PENDING_DEPLOYMENT", ""},
  )

  # Describes a route table.
  class RouteTableIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the transit gateway route table for the attachment request.
    # For example, `"TransitGatewayRouteTableArn":
    # "arn:aws:ec2:us-west-2:123456789012:transit-gateway-route-table/tgw-rtb-9876543210123456"`.
    member transit_gateway_route_table_arn : ::String, "TransitGatewayRouteTableArn"

    # The segment edge in a core network.
    member core_network_segment_edge : AWS::NetworkManager::CoreNetworkSegmentEdgeIdentifier, "CoreNetworkSegmentEdge"

    # The route table identifier associated with the network function group.
    member core_network_network_function_group : AWS::NetworkManager::CoreNetworkNetworkFunctionGroupIdentifier, "CoreNetworkNetworkFunctionGroup"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::RouteTableType, RouteTableType,
    {TransitGatewayRouteTable, "TRANSIT_GATEWAY_ROUTE_TABLE", ""},
    {CoreNetworkSegment, "CORE_NETWORK_SEGMENT", ""},
    {NetworkFunctionGroup, "NETWORK_FUNCTION_GROUP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::RouteType, RouteType,
    {Propagated, "PROPAGATED", ""},
    {Static, "STATIC", ""},
    {System, "SYSTEM", ""},
  )

  # Information about the next hop for a route in the core network.
  class RoutingInformationNextHop
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP address of the next hop.
    member ip_address : ::String, "IpAddress"

    # The ID of the core network attachment for the next hop.
    member core_network_attachment_id : ::String, "CoreNetworkAttachmentId"

    # The ID of the resource for the next hop.
    member resource_id : ::String, "ResourceId"

    # The type of resource for the next hop.
    member resource_type : ::String, "ResourceType"

    # The name of the segment for the next hop.
    member segment_name : ::String, "SegmentName"

    # The edge location for the next hop.
    member edge_location : ::String, "EdgeLocation"

    define_shape_methods
  end

  # Information about a routing policy association.
  class RoutingPolicyAssociationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of the routing policies in the association.
    member routing_policy_names : ::Array(::String), "RoutingPolicyNames"

    # The names of the segments that are shared with each other in the
    # association.
    member shared_segments : ::Array(::String), "SharedSegments"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::RoutingPolicyDirection, RoutingPolicyDirection,
    {Inbound, "inbound", ""},
    {Outbound, "outbound", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::SegmentActionServiceInsertion, SegmentActionServiceInsertion,
    {SendVia, "send-via", ""},
    {SendTo, "send-to", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::SendViaMode, SendViaMode,
    {DualHop, "dual-hop", ""},
    {SingleHop, "single-hop", ""},
  )

  # Describes the action that the service insertion will take for any
  # segments associated with it.
  class ServiceInsertionAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The action the service insertion takes for traffic. `send-via` sends
    # east-west traffic between attachments. `send-to` sends north-south
    # traffic to the security appliance, and then from that to either the
    # Internet or to an on-premesis location.
    member action : (AWS::NetworkManager::SegmentActionServiceInsertion | ::String), "Action", converter: AWS::NetworkManager::Converters::SegmentActionServiceInsertion

    # Describes the mode packets take for the `send-via` action. This is not
    # used when the action is `send-to`. `dual-hop` packets traverse
    # attachments in both the source to the destination core network edges.
    # This mode requires that an inspection attachment must be present in
    # all Regions of the service insertion-enabled segments. For
    # `single-hop`, packets traverse a single intermediate inserted
    # attachment. You can use `EdgeOverride` to specify a specific edge to
    # use.
    member mode : (AWS::NetworkManager::SendViaMode | ::String), "Mode", converter: AWS::NetworkManager::Converters::SendViaMode

    # The list of destination segments if the service insertion action is
    # `send-via`.
    member when_sent_to : AWS::NetworkManager::WhenSentTo, "WhenSentTo"

    # The list of network function groups and any edge overrides for the
    # chosen service insertion action. Used for both `send-to` or
    # `send-via`.
    member via : AWS::NetworkManager::Via, "Via"

    define_shape_methods
  end

  # Describes the segments associated with the service insertion action.
  class ServiceInsertionSegments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of segments associated with the `send-via` action.
    member send_via : ::Array(::String), "SendVia"

    # The list of segments associated with the `send-to` action.
    member send_to : ::Array(::String), "SendTo"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error message.
    member message : ::String, "Message"

    # **Required.**
    # The limit code.
    member limit_code : ::String, "LimitCode"

    # **Required.**
    # The service code.
    member service_code : ::String, "ServiceCode"

    # The ID of the resource.
    member resource_id : ::String, "ResourceId"

    # The resource type.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # A service limit was exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Describes a site.
  class Site
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the site.
    member site_id : ::String, "SiteId"

    # The Amazon Resource Name (ARN) of the site.
    member site_arn : ::String, "SiteArn"

    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId"

    # The description of the site.
    member description : ::String, "Description"

    # The location of the site.
    member location : AWS::NetworkManager::Location, "Location"

    # The date and time that the site was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The state of the site.
    member state : (AWS::NetworkManager::SiteState | ::String), "State", converter: AWS::NetworkManager::Converters::SiteState

    # The tags for the site.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " site_id="
      @site_id.inspect(io)
      io << ", site_arn="
      @site_arn.inspect(io)
      io << ", global_network_id="
      @global_network_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", location="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::SiteState, SiteState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
  )

  # Creates a site-to-site VPN attachment.
  class SiteToSiteVpnAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides details about a site-to-site VPN attachment.
    member attachment : AWS::NetworkManager::Attachment, "Attachment"

    # The ARN of the site-to-site VPN attachment.
    member vpn_connection_arn : ::String, "VpnConnectionArn"

    define_shape_methods
  end

  # Describes an SSE connect, which connects your transit gateways or core
  # network to an SSE provider.
  class SseConnect
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the SSE connect.
    member sse_connect_id : ::String, "SseConnectId"

    # The ARN of the SSE connect.
    member sse_connect_arn : ::String, "SseConnectArn"

    # The description of the SSE connect.
    member description : ::String, "Description"

    # The Regions where the SSE connect peers with the SSE provider, and the
    # peer health in each Region.
    member sse_regions : ::Array(AWS::NetworkManager::SseConnectSseRegion), "SseRegions"

    # The Regions where the SSE connect has attachments.
    member attachment_regions : ::Array(AWS::NetworkManager::SseConnectAttachmentRegion), "AttachmentRegions"

    # The SSE provider.
    member sse_vendor : ::String, "SseVendor"

    # The state of the SSE connect. Valid values:
    #
    # - `CREATING` – The SSE connect is being created.
    # - `AVAILABLE` – The SSE connect is available for use.
    # - `UPDATING` – An update is in progress.
    # - `FAILED` – The operation didn't complete.
    # - `DELETING` – The SSE connect is being deleted.
    # - `DELETED` – The SSE connect was deleted.
    member state : (AWS::NetworkManager::SseConnectState | ::String), "State", converter: AWS::NetworkManager::Converters::SseConnectState

    # The status of the link between the SSE connect and your account with
    # the SSE provider. The link status is separate from the state of the
    # SSE connect. Link the SSE connect before you add attachments.
    #
    # - `PENDING` – Account linking is in progress.
    # - `LINKED` – Account linking is complete.
    # - `NOT_LINKED` – The SSE connect isn't linked to an account with the
    #   SSE provider.
    member partner_link_status : (AWS::NetworkManager::SseConnectPartnerLinkStatus | ::String), "PartnerLinkStatus", converter: AWS::NetworkManager::Converters::SseConnectPartnerLinkStatus

    # The timestamp when the SSE connect was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the SSE connect was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The tags associated with the SSE connect.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods
  end

  # Describes an attachment between an SSE connect and a Cloud WAN core
  # network.
  class SseConnectAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attachment details.
    member attachment : AWS::NetworkManager::Attachment, "Attachment"

    # The ARN of the SSE connect.
    member sse_connect_arn : ::String, "SseConnectArn"

    define_shape_methods
  end

  # Describes a Region where an SSE connect has attachments.
  class SseConnectAttachmentRegion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Region.
    member region_name : ::String, "RegionName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::SseConnectPartnerLinkStatus, SseConnectPartnerLinkStatus,
    {Pending, "PENDING", ""},
    {Linked, "LINKED", ""},
    {NotLinked, "NOT_LINKED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::SseConnectPeerHealthStatus, SseConnectPeerHealthStatus,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
  )

  # Describes a route of an SSE connect.
  class SseConnectRoute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The destination CIDR block of the route.
    member destination_cidr_block : ::String, "DestinationCidrBlock"

    # The destinations of the route.
    member destinations : ::Array(AWS::NetworkManager::SseConnectRouteDestination), "Destinations"

    # The source of the traffic that this route applies to. Valid values:
    #
    # - `SSE` – Traffic that the SSE connect receives from the SSE
    #   provider.
    # - `ATTACHED_NETWORK` – Traffic that the SSE connect receives from an
    #   attached transit gateway or core network.
    member source : (AWS::NetworkManager::SseConnectRouteSource | ::String), "Source", converter: AWS::NetworkManager::Converters::SseConnectRouteSource

    define_shape_methods
  end

  # Describes a destination of an SSE connect route. Exactly one of the
  # members is set.
  class SseConnectRouteDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SSE provider destination, if the route points to the SSE provider.
    member sse_destination : AWS::NetworkManager::SseRouteSseDestination, "SseDestination"

    # The transit gateway destination, if the route points to an SSE connect
    # transit gateway attachment.
    member transit_gateway_destination : AWS::NetworkManager::SseRouteTransitGatewayDestination, "TransitGatewayDestination"

    # The core network destination, if the route points to an SSE connect
    # core network attachment.
    member core_network_destination : AWS::NetworkManager::SseRouteCoreNetworkDestination, "CoreNetworkDestination"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::SseConnectRouteSource, SseConnectRouteSource,
    {Sse, "SSE", ""},
    {AttachedNetwork, "ATTACHED_NETWORK", ""},
  )

  # Describes a Region where an SSE connect peers with the SSE provider.
  class SseConnectSseRegion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Region.
    member region_name : ::String, "RegionName"

    # The health of the connection between the SSE connect and the SSE
    # provider in the Region.
    member peer_health_status : (AWS::NetworkManager::SseConnectPeerHealthStatus | ::String), "PeerHealthStatus", converter: AWS::NetworkManager::Converters::SseConnectPeerHealthStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::SseConnectState, SseConnectState,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {Updating, "UPDATING", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Describes an attachment between an SSE connect and a transit gateway.
  class SseConnectTransitGatewayAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the SSE connect transit gateway attachment.
    member sse_connect_transit_gateway_attachment_id : ::String, "SseConnectTransitGatewayAttachmentId"

    # The ARN of the SSE connect transit gateway attachment.
    member sse_connect_transit_gateway_attachment_arn : ::String, "SseConnectTransitGatewayAttachmentArn"

    # The ID of the SSE connect.
    member sse_connect_id : ::String, "SseConnectId"

    # The ID of the account that owns the attachment.
    member owner_account_id : ::String, "OwnerAccountId"

    # The ARN of the transit gateway.
    member transit_gateway_arn : ::String, "TransitGatewayArn"

    # The ID of the underlying transit gateway attachment. Use this ID to
    # accept or reject the attachment and to configure transit gateway route
    # table association and propagation.
    member transit_gateway_attachment_id : ::String, "TransitGatewayAttachmentId"

    # The state of the attachment. Valid values:
    #
    # - `CREATING` – The attachment is being created.
    # - `PENDING_ATTACHMENT_ACCEPTANCE` – The transit gateway owner must
    #   accept the attachment.
    # - `AVAILABLE` – The attachment is available for routing.
    # - `UPDATING` – An update is in progress.
    # - `FAILED` – The attachment couldn't be created or updated.
    # - `REJECTED` – The transit gateway owner rejected the attachment.
    # - `DELETING` – The attachment is being deleted.
    # - `DELETED` – The attachment was deleted.
    member state : (AWS::NetworkManager::SseConnectTransitGatewayAttachmentState | ::String), "State", converter: AWS::NetworkManager::Converters::SseConnectTransitGatewayAttachmentState

    # The reason for the current state of the attachment, if available.
    member state_reason : AWS::NetworkManager::SseConnectTransitGatewayAttachmentStateReason, "StateReason"

    # The timestamp when the attachment was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the attachment was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The tags associated with the attachment.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::SseConnectTransitGatewayAttachmentState, SseConnectTransitGatewayAttachmentState,
    {Creating, "CREATING", ""},
    {PendingAttachmentAcceptance, "PENDING_ATTACHMENT_ACCEPTANCE", ""},
    {Available, "AVAILABLE", ""},
    {Updating, "UPDATING", ""},
    {Failed, "FAILED", ""},
    {Rejected, "REJECTED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Describes the reason for the state of an SSE connect transit gateway
  # attachment.
  class SseConnectTransitGatewayAttachmentStateReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reason code. `TRANSIT_GATEWAY_OWNER_REJECTED` means that the
    # transit gateway owner rejected the attachment.
    member code : (AWS::NetworkManager::SseConnectTransitGatewayAttachmentStateReasonCode | ::String), "Code", converter: AWS::NetworkManager::Converters::SseConnectTransitGatewayAttachmentStateReasonCode

    # A message that describes the reason for the state.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::SseConnectTransitGatewayAttachmentStateReasonCode, SseConnectTransitGatewayAttachmentStateReasonCode,
    {TransitGatewayOwnerRejected, "TRANSIT_GATEWAY_OWNER_REJECTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::SseLicenseModel, SseLicenseModel,
    {BringYourOwnLicense, "BRING_YOUR_OWN_LICENSE", ""},
    {AwsMarketplace, "AWS_MARKETPLACE", ""},
  )

  # Describes a core network route destination.
  class SseRouteCoreNetworkDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the SSE connect core network attachment.
    member sse_connect_core_network_attachment_id : ::String, "SseConnectCoreNetworkAttachmentId"

    define_shape_methods
  end

  # Describes an SSE provider route destination.
  class SseRouteSseDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Region of the SSE provider destination.
    member sse_region : ::String, "SseRegion"

    # The SSE provider.
    member sse_vendor : ::String, "SseVendor"

    # The type of SSE provider route. Valid values:
    #
    # - `DEFAULT` – A default route that sends traffic from your network
    #   to the SSE provider.
    # - `SNAT` – A route for the source NAT (SNAT) prefixes that the SSE
    #   provider assigned to your account.
    member sse_route_type : (AWS::NetworkManager::SseRouteType | ::String), "SseRouteType", converter: AWS::NetworkManager::Converters::SseRouteType

    define_shape_methods
  end

  # Describes a transit gateway route destination.
  class SseRouteTransitGatewayDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the SSE connect transit gateway attachment.
    member sse_connect_transit_gateway_attachment_id : ::String, "SseConnectTransitGatewayAttachmentId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::SseRouteType, SseRouteType,
    {Snat, "SNAT", ""},
    {Default, "DEFAULT", ""},
  )

  class StartCoreNetworkPolicyDryRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # **Required.**
    # The ID of the policy version for which to start the dry run.
    member policy_version_id : ::Int32, "PolicyVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "PolicyVersionId"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If a dry run is already in the `PENDING`
    # state for the policy version, the service returns the current
    # `DryRunState` of that dry run and doesn't start another dry run.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartCoreNetworkPolicyDryRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the core network.
    member core_network_id : ::String, "CoreNetworkId"

    # The ID of the policy version.
    member policy_version_id : ::Int32, "PolicyVersionId"

    # The state of the dry run.
    member dry_run_state : (AWS::NetworkManager::DryRunState | ::String), "DryRunState", converter: AWS::NetworkManager::Converters::DryRunState

    define_shape_methods
  end

  class StartOrganizationServiceAccessUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action to take for the update request. This can be either `ENABLE`
    # or `DISABLE`.
    member action : ::String, "Action", required: true

    define_shape_methods
  end

  class StartOrganizationServiceAccessUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the service access update request for an Amazon Web
    # Services Organization.
    member organization_status : AWS::NetworkManager::OrganizationStatus, "OrganizationStatus"

    define_shape_methods
  end

  class StartRouteAnalysisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The source from which traffic originates.
    member source : AWS::NetworkManager::RouteAnalysisEndpointOptionsSpecification, "Source", required: true

    # **Required.**
    # The destination.
    member destination : AWS::NetworkManager::RouteAnalysisEndpointOptionsSpecification, "Destination", required: true

    # Indicates whether to analyze the return path. The default is `false`.
    member include_return_path : ::Bool, "IncludeReturnPath"

    # Indicates whether to include the location of middlebox appliances in
    # the route analysis. The default is `false`.
    member use_middleboxes : ::Bool, "UseMiddleboxes"

    define_shape_methods
  end

  class StartRouteAnalysisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The route analysis.
    member route_analysis : AWS::NetworkManager::RouteAnalysis, "RouteAnalysis"

    define_shape_methods
  end

  # Describes a tag.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tag key.
    #
    # Constraints: Maximum length of 128 characters.
    member key : ::String, "Key"

    # The tag value.
    #
    # Constraints: Maximum length of 256 characters.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, nonblank: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tags to apply to the specified resource.
    member tags : ::Array(AWS::NetworkManager::Tag), "Tags", required: true

    define_shape_methods

    def context_params : ::AWS::NetworkManager::Client::EndpointParams
      ::AWS::NetworkManager::Client::EndpointParams.new(
        resource_arn: @resource_arn,
      )
    end
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "Message"

    # Indicates when to retry the request.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message", http: true
  end

  # Describes a transit gateway Connect peer association.
  class TransitGatewayConnectPeerAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the transit gateway Connect peer.
    member transit_gateway_connect_peer_arn : ::String, "TransitGatewayConnectPeerArn"

    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId"

    # The ID of the device.
    member device_id : ::String, "DeviceId"

    # The ID of the link.
    member link_id : ::String, "LinkId"

    # The state of the association.
    member state : (AWS::NetworkManager::TransitGatewayConnectPeerAssociationState | ::String), "State", converter: AWS::NetworkManager::Converters::TransitGatewayConnectPeerAssociationState

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::TransitGatewayConnectPeerAssociationState, TransitGatewayConnectPeerAssociationState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Describes a transit gateway peering attachment.
  class TransitGatewayPeering
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes a transit gateway peer connection.
    member peering : AWS::NetworkManager::Peering, "Peering"

    # The ARN of the transit gateway.
    member transit_gateway_arn : ::String, "TransitGatewayArn"

    # The ID of the transit gateway peering attachment.
    member transit_gateway_peering_attachment_id : ::String, "TransitGatewayPeeringAttachmentId"

    define_shape_methods
  end

  # Describes the registration of a transit gateway to a global network.
  class TransitGatewayRegistration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId"

    # The Amazon Resource Name (ARN) of the transit gateway.
    member transit_gateway_arn : ::String, "TransitGatewayArn"

    # The state of the transit gateway registration.
    member state : AWS::NetworkManager::TransitGatewayRegistrationStateReason, "State"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::TransitGatewayRegistrationState, TransitGatewayRegistrationState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
  )

  # Describes the status of a transit gateway registration.
  class TransitGatewayRegistrationStateReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code for the state reason.
    member code : (AWS::NetworkManager::TransitGatewayRegistrationState | ::String), "Code", converter: AWS::NetworkManager::Converters::TransitGatewayRegistrationState

    # The message for the state reason.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Describes a transit gateway route table attachment.
  class TransitGatewayRouteTableAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member attachment : AWS::NetworkManager::Attachment, "Attachment"

    # The ID of the peering attachment.
    member peering_id : ::String, "PeeringId"

    # The ARN of the transit gateway attachment route table. For example,
    # `"TransitGatewayRouteTableArn":
    # "arn:aws:ec2:us-west-2:123456789012:transit-gateway-route-table/tgw-rtb-9876543210123456"`.
    member transit_gateway_route_table_arn : ::String, "TransitGatewayRouteTableArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::TunnelProtocol, TunnelProtocol,
    {Gre, "GRE", ""},
    {NoEncap, "NO_ENCAP", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, nonblank: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tag keys to remove from the specified resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods

    def context_params : ::AWS::NetworkManager::Client::EndpointParams
      ::AWS::NetworkManager::Client::EndpointParams.new(
        resource_arn: @resource_arn,
      )
    end
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAttachmentNatConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the attachment to update the NAT configuration for.
    member attachment_id : ::String, "AttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttachmentId"}

    # Specifies whether to enable or disable NAT gateway support on the
    # attachment. When you disable NAT gateway support, the attachment keeps
    # its NAT rules but doesn't apply them. To enable NAT gateway support,
    # the attachment must have at least one NAT rule, either specified in
    # this request or already configured on the attachment. If you omit this
    # parameter, NAT gateway support is unchanged.
    member nat_gateway_support : (AWS::NetworkManager::NatGatewaySupportValue | ::String), "NatGatewaySupport", converter: AWS::NetworkManager::Converters::NatGatewaySupportValue

    # Specifies whether the core network installs system routes for the NAT
    # CIDR blocks of the attachment's NAT rules. System routes have a route
    # type of `SYSTEM`. NAT is applied to traffic whether or not this option
    # is enabled. If you omit this parameter, the current value is
    # unchanged.
    member nat_system_route_support : ::Bool, "NatSystemRouteSupport"

    # The complete set of NAT rules for the attachment, up to 50 rules. The
    # rules that you specify replace the existing rules of the attachment,
    # matched by rule number. Existing rules that aren't included in the
    # request are deleted. To delete all NAT rules, specify an empty list.
    # You can delete all NAT rules only when NAT gateway support is
    # disabled, or when you disable it in the same request. If you omit this
    # parameter, the existing rules are unchanged.
    member nat_gateway_rules : ::Array(AWS::NetworkManager::NatRuleRequest), "NatGatewayRules"

    # The client token associated with the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateAttachmentNatConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the attachment.
    member attachment_id : ::String, "AttachmentId"

    # The state of NAT gateway support on the attachment. The transitional
    # states `ENABLING` and `DISABLING` change to `ENABLED` or `DISABLED`
    # after the update is applied. The state is
    # `PENDING_ATTACHMENT_ACCEPTANCE` when NAT gateway support is enabled on
    # an attachment that is pending acceptance.
    member nat_gateway_support : (AWS::NetworkManager::NatGatewaySupportState | ::String), "NatGatewaySupport", converter: AWS::NetworkManager::Converters::NatGatewaySupportState

    # Indicates whether the core network installs system routes for the NAT
    # CIDR blocks of the attachment's NAT rules.
    member nat_system_route_support : ::Bool, "NatSystemRouteSupport"

    # The NAT rules of the attachment, including rules that are being
    # deleted.
    member nat_gateway_rules : ::Array(AWS::NetworkManager::NatRule), "NatGatewayRules"

    define_shape_methods
  end

  class UpdateConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the connection.
    member connection_id : ::String, "ConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectionId"}

    # The ID of the link for the first device in the connection.
    member link_id : ::String, "LinkId"

    # The ID of the link for the second device in the connection.
    member connected_link_id : ::String, "ConnectedLinkId"

    # A description of the connection.
    #
    # Length Constraints: Maximum length of 256 characters.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the connection.
    member connection : AWS::NetworkManager::Connection, "Connection"

    define_shape_methods
  end

  class UpdateContextStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the context store.
    member context_store_id : ::String, "ContextStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "ContextStoreId"}

    # The new description of the context store.
    #
    # Constraints: Maximum length of 256 characters. Only printable ASCII
    # characters are allowed.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateContextStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the context store.
    member context_store : AWS::NetworkManager::ContextStore, "ContextStore"

    define_shape_methods
  end

  class UpdateCoreNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a core network.
    member core_network_id : ::String, "CoreNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreNetworkId"}

    # The description of the update.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateCoreNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns information about a core network update.
    member core_network : AWS::NetworkManager::CoreNetwork, "CoreNetwork"

    define_shape_methods
  end

  class UpdateDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the device.
    member device_id : ::String, "DeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeviceId"}

    # The Amazon Web Services location of the device, if applicable. For an
    # on-premises device, you can omit this parameter.
    member aws_location : AWS::NetworkManager::AWSLocation, "AWSLocation"

    # A description of the device.
    #
    # Constraints: Maximum length of 256 characters.
    member description : ::String, "Description"

    # The type of the device.
    member type_ : ::String, "Type"

    # The vendor of the device.
    #
    # Constraints: Maximum length of 128 characters.
    member vendor : ::String, "Vendor"

    # The model of the device.
    #
    # Constraints: Maximum length of 128 characters.
    member model : ::String, "Model"

    # The serial number of the device.
    #
    # Constraints: Maximum length of 128 characters.
    member serial_number : ::String, "SerialNumber"

    member location : AWS::NetworkManager::Location, "Location"

    # The ID of the site.
    member site_id : ::String, "SiteId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " global_network_id="
      @global_network_id.inspect(io)
      io << ", device_id="
      @device_id.inspect(io)
      io << ", aws_location="
      @aws_location.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", vendor="
      @vendor.inspect(io)
      io << ", model="
      @model.inspect(io)
      io << ", serial_number="
      @serial_number.inspect(io)
      io << ", location="
      io << "[REDACTED]"
      io << ", site_id="
      @site_id.inspect(io)
      io << ">"
    end
  end

  class UpdateDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the device.
    member device : AWS::NetworkManager::Device, "Device"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateDirectConnectGatewayAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Direct Connect gateway attachment for the updated edge
    # locations.
    member attachment_id : ::String, "AttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttachmentId"}

    # One or more edge locations to update for the Direct Connect gateway
    # attachment. The updated array of edge locations overwrites the
    # previous array of locations. `EdgeLocations` is only used for Direct
    # Connect gateway attachments.
    member edge_locations : ::Array(::String), "EdgeLocations"

    define_shape_methods
  end

  class UpdateDirectConnectGatewayAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns details of the Direct Connect gateway attachment with the
    # updated edge locations.
    member direct_connect_gateway_attachment : AWS::NetworkManager::DirectConnectGatewayAttachment, "DirectConnectGatewayAttachment"

    define_shape_methods
  end

  class UpdateGlobalNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of your global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # A description of the global network.
    #
    # Constraints: Maximum length of 256 characters.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateGlobalNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the global network object.
    member global_network : AWS::NetworkManager::GlobalNetwork, "GlobalNetwork"

    define_shape_methods
  end

  class UpdateLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of the link.
    member link_id : ::String, "LinkId", ignore_serialize: true, required: true, http: {location: :label, wire: "LinkId"}

    # A description of the link.
    #
    # Constraints: Maximum length of 256 characters.
    member description : ::String, "Description"

    # The type of the link.
    #
    # Constraints: Maximum length of 128 characters.
    member type_ : ::String, "Type"

    # The upload and download speed in Mbps.
    member bandwidth : AWS::NetworkManager::Bandwidth, "Bandwidth"

    # The provider of the link.
    #
    # Constraints: Maximum length of 128 characters.
    member provider : ::String, "Provider"

    define_shape_methods
  end

  class UpdateLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the link.
    member link : AWS::NetworkManager::Link, "Link"

    define_shape_methods
  end

  class UpdateNetworkResourceMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The resource metadata.
    member metadata : ::Hash(::String, ::String), "Metadata", required: true

    define_shape_methods
  end

  class UpdateNetworkResourceMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the resource.
    member resource_arn : ::String, "ResourceArn"

    # The updated resource metadata.
    member metadata : ::Hash(::String, ::String), "Metadata"

    define_shape_methods
  end

  class UpdateNetworkScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the network scope to update.
    member network_scope_id : ::String, "NetworkScopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkScopeId"}

    # The new name of the network scope. The name can be up to 128
    # characters long and can contain letters, numbers, and spaces, as well
    # as the following characters: . _ : / + = @ -. If you omit this
    # parameter, the name is unchanged.
    member name : ::String, "Name"

    # The complete set of AWS Regions for the network scope. The Regions
    # that you specify replace the existing Regions of the network scope.
    # Each Region must be one where AWS Ops Agent for networking is
    # available. If you omit this parameter, the Regions are unchanged.
    member network_scope_regions : ::Array(::String), "NetworkScopeRegions"

    define_shape_methods
  end

  class UpdateNetworkScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the network scope.
    member network_scope : AWS::NetworkManager::NetworkScope, "NetworkScope", required: true

    define_shape_methods
  end

  class UpdateSiteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the global network.
    member global_network_id : ::String, "GlobalNetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "GlobalNetworkId"}

    # **Required.**
    # The ID of your site.
    member site_id : ::String, "SiteId", ignore_serialize: true, required: true, http: {location: :label, wire: "SiteId"}

    # A description of your site.
    #
    # Constraints: Maximum length of 256 characters.
    member description : ::String, "Description"

    # The site location:
    #
    # - `Address`: The physical address of the site.
    # - `Latitude`: The latitude of the site.
    # - `Longitude`: The longitude of the site.
    member location : AWS::NetworkManager::Location, "Location"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " global_network_id="
      @global_network_id.inspect(io)
      io << ", site_id="
      @site_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", location="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSiteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the site.
    member site : AWS::NetworkManager::Site, "Site"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " site="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSseConnectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the SSE connect to update.
    member sse_connect_id : ::String, "SseConnectId", ignore_serialize: true, required: true, http: {location: :label, wire: "SseConnectId"}

    # The complete list of Regions where the SSE connect peers with the SSE
    # provider. This list replaces the current Regions. You must specify at
    # least two Regions, and the SSE provider must be available in each
    # Region. If you omit this parameter, the Regions are unchanged.
    member sse_regions : ::Array(::String), "SseRegions"

    # The new description of the SSE connect. If you omit this parameter,
    # the description is unchanged.
    member description : ::String, "Description"

    # Checks whether you have the required permissions for the action,
    # without actually making the request, and provides an error response.
    # If you have the required permissions, the error response is
    # `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class UpdateSseConnectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the SSE connect.
    member sse_connect : AWS::NetworkManager::SseConnect, "SseConnect"

    define_shape_methods
  end

  class UpdateVpcAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the attachment.
    member attachment_id : ::String, "AttachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttachmentId"}

    # Adds a subnet ARN to the VPC attachment.
    member add_subnet_arns : ::Array(::String), "AddSubnetArns"

    # Removes a subnet ARN from the attachment.
    member remove_subnet_arns : ::Array(::String), "RemoveSubnetArns"

    # Additional options for updating the VPC attachment.
    member options : AWS::NetworkManager::VpcOptions, "Options"

    define_shape_methods
  end

  class UpdateVpcAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the updated VPC attachment.
    member vpc_attachment : AWS::NetworkManager::VpcAttachment, "VpcAttachment"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The reason for the error.
    member reason : (AWS::NetworkManager::ValidationExceptionReason | ::String), "Reason", converter: AWS::NetworkManager::Converters::ValidationExceptionReason

    # The fields that caused the error, if applicable.
    member fields : ::Array(AWS::NetworkManager::ValidationExceptionField), "Fields"

    # A prerequisite that you must complete before you retry the request.
    # Only the network scope operations return this value. Branch on this
    # value rather than on `Message`. These are the same codes that a
    # network scope and a network scope principal carry in `StateReason`, so
    # a prerequisite that is missing when you make the request and one that
    # is found to be missing later are reported the same way.
    member reason_code : (AWS::NetworkManager::ErrorReasonCode | ::String), "ReasonCode", converter: AWS::NetworkManager::Converters::ErrorReasonCode

    define_shape_methods
  end

  # The input fails to satisfy the constraints.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # Describes a validation exception for a field.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field.
    member name : ::String, "Name", required: true

    # **Required.**
    # The message for the field.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkManager::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UnknownOperation", ""},
    {CannotParse, "CannotParse", ""},
    {FieldValidationFailed, "FieldValidationFailed", ""},
    {Other, "Other", ""},
  )

  # The list of network function groups and edge overrides for the service
  # insertion action. Used for both the `send-to` and `send-via` actions.
  class Via
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of network function groups associated with the service
    # insertion action.
    member network_function_groups : ::Array(AWS::NetworkManager::NetworkFunctionGroup), "NetworkFunctionGroups"

    # Describes any edge overrides. An edge override is a specific edge to
    # be used for traffic.
    member with_edge_overrides : ::Array(AWS::NetworkManager::EdgeOverride), "WithEdgeOverrides"

    define_shape_methods
  end

  # Describes a VPC attachment.
  class VpcAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides details about the VPC attachment.
    member attachment : AWS::NetworkManager::Attachment, "Attachment"

    # The subnet ARNs.
    member subnet_arns : ::Array(::String), "SubnetArns"

    # Provides details about the VPC attachment.
    member options : AWS::NetworkManager::VpcOptions, "Options"

    define_shape_methods
  end

  # Describes the VPC options.
  class VpcOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether IPv6 is supported.
    member ipv6_support : ::Bool, "Ipv6Support", default: false

    # Indicates whether appliance mode is supported. If enabled, traffic
    # flow between a source and destination use the same Availability Zone
    # for the VPC attachment for the lifetime of that flow. The default
    # value is `false`.
    member appliance_mode_support : ::Bool, "ApplianceModeSupport", default: false

    # Indicates whether DNS is supported.
    member dns_support : ::Bool, "DnsSupport", default: false

    # Indicates whether security group referencing is enabled for this VPC
    # attachment. The default is `true`. However, at the core network
    # policy-level the default is set to `false`.
    member security_group_referencing_support : ::Bool, "SecurityGroupReferencingSupport", default: false

    define_shape_methods
  end

  # Displays a list of the destination segments. Used only when the service
  # insertion action is `send-to`.
  class WhenSentTo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of destination segments when the service insertion action is
    # `send-to`.
    member when_sent_to_segments_list : ::Array(::String), "WhenSentToSegmentsList"

    define_shape_methods
  end
end
