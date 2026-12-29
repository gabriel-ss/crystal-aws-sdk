require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::NetworkFirewall
  # The status of the firewall endpoint defined by a
  # `VpcEndpointAssociation`.
  class AZSyncState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member attachment : AWS::NetworkFirewall::Attachment, "Attachment"

    define_shape_methods
  end

  class AcceptNetworkFirewallTransitGatewayAttachmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Required. The unique identifier of the transit gateway attachment to
    # accept. This ID is returned in the response when creating a transit
    # gateway-attached firewall.
    member transit_gateway_attachment_id : ::String, "TransitGatewayAttachmentId", required: true

    define_shape_methods
  end

  class AcceptNetworkFirewallTransitGatewayAttachmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the transit gateway attachment that was
    # accepted.
    member transit_gateway_attachment_id : ::String, "TransitGatewayAttachmentId", required: true

    # **Required.**
    # The current status of the transit gateway attachment. Valid values
    # are:
    #
    # - `CREATING` - The attachment is being created
    # - `DELETING` - The attachment is being deleted
    # - `DELETED` - The attachment has been deleted
    # - `FAILED` - The attachment creation has failed and cannot be
    #   recovered
    # - `ERROR` - The attachment is in an error state that might be
    #   recoverable
    # - `READY` - The attachment is active and processing traffic
    # - `PENDING_ACCEPTANCE` - The attachment is waiting to be accepted
    # - `REJECTING` - The attachment is in the process of being rejected
    # - `REJECTED` - The attachment has been rejected
    member transit_gateway_attachment_status : (AWS::NetworkFirewall::TransitGatewayAttachmentStatus | ::String), "TransitGatewayAttachmentStatus", converter: AWS::NetworkFirewall::Converters::TransitGatewayAttachmentStatus, required: true

    define_shape_methods
  end

  # A custom action to use in stateless rule actions settings. This is used
  # in CustomAction.
  class ActionDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Stateless inspection criteria that publishes the specified metrics to
    # Amazon CloudWatch for the matching packet. This setting defines a
    # CloudWatch dimension value to be published.
    #
    # You can pair this custom action with any of the standard stateless
    # rule actions. For example, you could pair this in a rule action with
    # the standard action that forwards the packet for stateful inspection.
    # Then, when a packet matches the rule, Network Firewall publishes
    # metrics for the packet and forwards it.
    member publish_metric_action : AWS::NetworkFirewall::PublishMetricAction, "PublishMetricAction"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::ActionScope, ActionScope,
    {Flow, "FLOW", ""},
    {Tx, "TX", ""},
    {Hook, "HOOK", ""},
    {Packet, "PACKET", ""},
  )

  # A single IP address specification. This is used in the MatchAttributes
  # source and destination specifications.
  class Address
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specify an IP address or a block of IP addresses in Classless
    # Inter-Domain Routing (CIDR) notation. Network Firewall supports all
    # address ranges for IPv4 and IPv6.
    #
    # Examples:
    #
    # - To configure Network Firewall to inspect for the IP address
    #   192.0.2.44, specify `192.0.2.44/32`.
    # - To configure Network Firewall to inspect for IP addresses from
    #   192.0.2.0 to 192.0.2.255, specify `192.0.2.0/24`.
    # - To configure Network Firewall to inspect for the IP address
    #   1111:0000:0000:0000:0000:0000:0000:0111, specify
    #   `1111:0000:0000:0000:0000:0000:0000:0111/128`.
    # - To configure Network Firewall to inspect for IP addresses from
    #   1111:0000:0000:0000:0000:0000:0000:0000 to
    #   1111:0000:0000:0000:ffff:ffff:ffff:ffff, specify
    #   `1111:0000:0000:0000:0000:0000:0000:0000/64`.
    #
    # For more information about CIDR notation, see the Wikipedia entry
    # [Classless Inter-Domain
    # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing).
    member address_definition : ::String, "AddressDefinition", required: true

    define_shape_methods
  end

  # The public IP addresses that an internet gateway firewall uses for
  # network address translation in one Availability Zone. Resources that
  # don't have a public IP address reach the internet through these
  # addresses. Network Firewall manages the addresses for you: it allocates
  # them in your account and adds or removes addresses automatically based
  # on traffic.
  class AddressTranslations
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The public IPv6 addresses that the internet gateway firewall uses for
    # network address translation in this Availability Zone.
    member public_i_pv6_addresses : ::Array(::String), "PublicIPv6Addresses"

    # The public IPv4 addresses that the internet gateway firewall uses for
    # network address translation in this Availability Zone.
    member public_i_pv4_addresses : ::Array(::String), "PublicIPv4Addresses"

    define_shape_methods
  end

  # A report that captures key activity from the last 30 days of network
  # traffic monitored by your firewall.
  #
  # You can generate up to one report per traffic type, per 30 day period.
  # For example, when you successfully create an HTTP traffic report, you
  # cannot create another HTTP traffic report until 30 days pass.
  # Alternatively, if you generate a report that combines metrics on both
  # HTTP and HTTPS traffic, you cannot create another report for either
  # traffic type until 30 days pass.
  class AnalysisReport
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of the query that ran when you requested an analysis
    # report.
    member analysis_report_id : ::String, "AnalysisReportId"

    # The type of traffic that will be used to generate a report.
    member analysis_type : (AWS::NetworkFirewall::EnabledAnalysisType | ::String), "AnalysisType", converter: AWS::NetworkFirewall::Converters::EnabledAnalysisType

    # The date and time the analysis report was ran.
    member report_time : ::Time, "ReportTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the analysis report you specify. Statuses include
    # `RUNNING`, `COMPLETED`, or `FAILED`.
    member status : ::String, "Status"

    define_shape_methods
  end

  # The analysis result for Network Firewall's stateless rule group
  # analyzer. Every time you call CreateRuleGroup, UpdateRuleGroup, or
  # DescribeRuleGroup on a stateless rule group, Network Firewall analyzes
  # the stateless rule groups in your account and identifies the rules that
  # might adversely effect your firewall's functionality. For example, if
  # Network Firewall detects a rule that's routing traffic asymmetrically,
  # which impacts the service's ability to properly process traffic, the
  # service includes the rule in a list of analysis results.
  #
  # The `AnalysisResult` data type is not related to traffic analysis
  # reports you generate using StartAnalysisReport. For information on
  # traffic analysis report results, see AnalysisTypeReportResult.
  class AnalysisResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The priority number of the stateless rules identified in the analysis.
    member identified_rule_ids : ::Array(::String), "IdentifiedRuleIds"

    # The types of rule configurations that Network Firewall analyzes your
    # rule groups for. Network Firewall analyzes stateless rule groups for
    # the following types of rule configurations:
    #
    # - `STATELESS_RULE_FORWARDING_ASYMMETRICALLY` Cause: One or more
    #   stateless rules with the action `pass` or `forward` are forwarding
    #   traffic asymmetrically. Specifically, the rule's set of source IP
    #   addresses or their associated port numbers, don't match the set of
    #   destination IP addresses or their associated port numbers. To
    #   mitigate: Make sure that there's an existing return path. For
    #   example, if the rule allows traffic from source 10.1.0.0/24 to
    #   destination 20.1.0.0/24, you should allow return traffic from source
    #   20.1.0.0/24 to destination 10.1.0.0/24.
    # - `STATELESS_RULE_CONTAINS_TCP_FLAGS` Cause: At least one stateless
    #   rule with the action `pass` or`forward` contains TCP flags that are
    #   inconsistent in the forward and return directions. To mitigate:
    #   Prevent asymmetric routing issues caused by TCP flags by following
    #   these actions: Remove unnecessary TCP flag inspections from the
    #   rules.
    # - If you need to inspect TCP flags, check that the rules correctly
    #   account for changes in TCP flags throughout the TCP connection
    #   cycle, for example `SYN` and `ACK` flags used in a 3-way TCP
    #   handshake.
    member identified_type : (AWS::NetworkFirewall::IdentifiedType | ::String), "IdentifiedType", converter: AWS::NetworkFirewall::Converters::IdentifiedType

    # Provides analysis details for the identified rule.
    member analysis_detail : ::String, "AnalysisDetail"

    define_shape_methods
  end

  # The results of a `COMPLETED` analysis report generated with
  # StartAnalysisReport.
  #
  # For an example of traffic analysis report results, see the response
  # syntax of GetAnalysisReportResults.
  class AnalysisTypeReportResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of traffic captured by the analysis report.
    member protocol : ::String, "Protocol"

    # The date and time any domain was first accessed (within the last 30
    # day period).
    member first_accessed : ::Time, "FirstAccessed", converter: AWS::JSON::EpochSecondsConverter

    # The date and time any domain was last accessed (within the last 30 day
    # period).
    member last_accessed : ::Time, "LastAccessed", converter: AWS::JSON::EpochSecondsConverter

    # The most frequently accessed domains.
    member domain : ::String, "Domain"

    # The number of attempts made to access a observed domain.
    member hits : AWS::NetworkFirewall::Hits, "Hits"

    # The number of unique source IP addresses that connected to a domain.
    member unique_sources : AWS::NetworkFirewall::UniqueSources, "UniqueSources"

    define_shape_methods
  end

  class AssociateAvailabilityZonesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # **Required.**
    # Required. The Availability Zones where you want to create firewall
    # endpoints. You must specify at least one Availability Zone.
    member availability_zone_mappings : ::Array(AWS::NetworkFirewall::AvailabilityZoneMapping), "AvailabilityZoneMappings", required: true

    # The type of firewall that the request targets. Network Firewall
    # supports the following firewall types:
    #
    # - `IGW_FIREWALL` - An internet gateway firewall, which Amazon Web
    #   Services Network Security Manager creates and manages for a VPC.
    # - `FIREWALL` - A standard Network Firewall firewall.
    #
    # If you specify the firewall ARN, the type must match the resource type
    # in the ARN. If you specify only the firewall name, Network Firewall
    # uses this value to identify the firewall. If you don't specify a type,
    # the default is `FIREWALL`.
    member firewall_type : (AWS::NetworkFirewall::FirewallType | ::String), "FirewallType", converter: AWS::NetworkFirewall::Converters::FirewallType

    define_shape_methods
  end

  class AssociateAvailabilityZonesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    # The Availability Zones where Network Firewall created firewall
    # endpoints. Each mapping specifies an Availability Zone where the
    # firewall processes traffic.
    member availability_zone_mappings : ::Array(AWS::NetworkFirewall::AvailabilityZoneMapping), "AvailabilityZoneMappings"

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    define_shape_methods
  end

  class AssociateFirewallPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # **Required.**
    # The Amazon Resource Name (ARN) of the firewall policy.
    member firewall_policy_arn : ::String, "FirewallPolicyArn", required: true

    # The type of firewall that the request targets. Network Firewall
    # supports the following firewall types:
    #
    # - `IGW_FIREWALL` - An internet gateway firewall, which Amazon Web
    #   Services Network Security Manager creates and manages for a VPC.
    # - `FIREWALL` - A standard Network Firewall firewall.
    #
    # If you specify the firewall ARN, the type must match the resource type
    # in the ARN. If you specify only the firewall name, Network Firewall
    # uses this value to identify the firewall. If you don't specify a type,
    # the default is `FIREWALL`.
    member firewall_type : (AWS::NetworkFirewall::FirewallType | ::String), "FirewallType", converter: AWS::NetworkFirewall::Converters::FirewallType

    define_shape_methods
  end

  class AssociateFirewallPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    # The Amazon Resource Name (ARN) of the firewall policy.
    member firewall_policy_arn : ::String, "FirewallPolicyArn"

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    define_shape_methods
  end

  class AssociateSubnetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # **Required.**
    # The IDs of the subnets that you want to associate with the firewall.
    member subnet_mappings : ::Array(AWS::NetworkFirewall::SubnetMapping), "SubnetMappings", required: true

    # The NAT gateways that Network Firewall creates for the Availability
    # Zones that you add to a proxy mode firewall. For a proxy mode
    # firewall, you must specify one mapping for each Availability Zone in
    # `SubnetMappings`, and no other Availability Zones. Each NAT gateway
    # subnet must be in the firewall's VPC and can't be one of the firewall
    # endpoint subnets.
    #
    # You can't specify this for a firewall that isn't a proxy mode
    # firewall.
    member nat_gateway_create_mappings : ::Array(AWS::NetworkFirewall::NatGatewayCreateMapping), "NatGatewayCreateMappings"

    define_shape_methods
  end

  class AssociateSubnetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    # The IDs of the subnets that are associated with the firewall.
    member subnet_mappings : ::Array(AWS::NetworkFirewall::SubnetMapping), "SubnetMappings"

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    define_shape_methods
  end

  # The definition and status of the firewall endpoint for a single subnet.
  # In each configured subnet, Network Firewall instantiates a firewall
  # endpoint to handle network traffic.
  #
  # This data type is used for any firewall endpoint type:
  #
  # - For `Firewall.SubnetMappings`, this `Attachment` is part of the
  #   `FirewallStatus` sync states information. You define firewall subnets
  #   using `CreateFirewall` and `AssociateSubnets`.
  # - For `VpcEndpointAssociation`, this `Attachment` is part of the
  #   `VpcEndpointAssociationStatus` sync states information. You define
  #   these subnets using `CreateVpcEndpointAssociation`.
  class Attachment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the subnet that you've specified to be used
    # for a firewall endpoint.
    member subnet_id : ::String, "SubnetId"

    # The identifier of the firewall endpoint that Network Firewall has
    # instantiated in the subnet. You use this to identify the firewall
    # endpoint in the VPC route tables, when you redirect the VPC traffic
    # through the endpoint.
    member endpoint_id : ::String, "EndpointId"

    # The current status of the firewall endpoint instantiation in the
    # subnet.
    #
    # When this value is `READY`, the endpoint is available to handle
    # network traffic. Otherwise, this value reflects its state, for example
    # `CREATING` or `DELETING`.
    #
    # For an internet gateway firewall, `STANDBY` indicates an Availability
    # Zone that has no resources yet. Network Firewall provisions the
    # endpoint there when the first resource is launched in that
    # Availability Zone.
    member status : (AWS::NetworkFirewall::AttachmentStatus | ::String), "Status", converter: AWS::NetworkFirewall::Converters::AttachmentStatus

    # If Network Firewall fails to create or delete the firewall endpoint in
    # the subnet, it populates this with the reason for the error or failure
    # and how to resolve it. A `FAILED` status indicates a non-recoverable
    # state, and a `ERROR` status indicates an issue that you can fix.
    # Depending on the error, it can take as many as 15 minutes to populate
    # this field. For more information about the causes for failiure or
    # errors and solutions available for this field, see [Troubleshooting
    # firewall endpoint
    # failures](https://docs.aws.amazon.com/network-firewall/latest/developerguide/firewall-troubleshooting-endpoint-failures.html)
    # in the *Network Firewall Developer Guide*.
    member status_message : ::String, "StatusMessage"

    # The proxy DNS name of a proxy mode firewall. Your clients send proxy
    # requests to the firewall at this name. It's your `ProxySettings`
    # `DomainName` if you specified one, or a name that Network Firewall
    # generates in the format `proxy-id.nfw.region.amazonaws.com`.
    #
    # The firewall has one proxy DNS name for every Availability Zone and
    # VPC that it serves. In each Availability Zone, the name resolves to
    # the firewall endpoint in that Availability Zone, so traffic stays in
    # your client's Availability Zone. Your clients must use the VPC's Route
    # 53 Resolver.
    member dns_name : ::String, "DnsName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::AttachmentStatus, AttachmentStatus,
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Error, "ERROR", ""},
    {Scaling, "SCALING", ""},
    {Ready, "READY", ""},
    {Standby, "STANDBY", ""},
  )

  # Defines the mapping between an Availability Zone and a firewall endpoint
  # for a transit gateway-attached firewall. Each mapping represents where
  # the firewall can process traffic. You use these mappings when calling
  # `CreateFirewall`, `AssociateAvailabilityZones`, and
  # `DisassociateAvailabilityZones`.
  #
  # To retrieve the current Availability Zone mappings for a firewall, use
  # `DescribeFirewall`.
  class AvailabilityZoneMapping
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Availability Zone where the firewall endpoint is
    # located. For example, `us-east-2a`. The Availability Zone must be in
    # the same Region as the transit gateway.
    member availability_zone : ::String, "AvailabilityZone", required: true

    define_shape_methods
  end

  # High-level information about an Availability Zone where the firewall has
  # an endpoint defined.
  class AvailabilityZoneMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IP address type of the Firewall subnet in the Availability Zone.
    # You can't change the IP address type after you create the subnet.
    member ip_address_type : (AWS::NetworkFirewall::IPAddressType | ::String), "IPAddressType", converter: AWS::NetworkFirewall::Converters::IPAddressType

    define_shape_methods
  end

  # Summarizes the CIDR blocks used by the IP set references in a firewall.
  # Network Firewall calculates the number of CIDRs by taking an aggregated
  # count of all CIDRs used by the IP sets you are referencing.
  class CIDRSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of CIDR blocks available for use by the IP set references
    # in a firewall.
    member available_cidr_count : ::Int32, "AvailableCIDRCount"

    # The number of CIDR blocks used by the IP set references in a firewall.
    member utilized_cidr_count : ::Int32, "UtilizedCIDRCount"

    # The list of the IP set references used by a firewall.
    member ip_set_references : ::Hash(::String, AWS::NetworkFirewall::IPSetMetadata), "IPSetReferences"

    define_shape_methods
  end

  # The capacity usage summary of the resources used by the ReferenceSets in
  # a firewall.
  class CapacityUsageSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the capacity usage of the CIDR blocks used by the IP set
    # references in a firewall.
    member cid_rs : AWS::NetworkFirewall::CIDRSummary, "CIDRs"

    define_shape_methods
  end

  # Defines the actions to take on the SSL/TLS connection if the certificate
  # presented by the server in the connection has a revoked or unknown
  # status.
  class CheckCertificateRevocationStatusActions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Configures how Network Firewall processes traffic when it determines
    # that the certificate presented by the server in the SSL/TLS connection
    # has a revoked status.
    #
    # - **PASS** - Allow the connection to continue, and pass subsequent
    #   packets to the stateful engine for inspection.
    # - **DROP** - Network Firewall closes the connection and drops
    #   subsequent packets for that connection.
    # - **REJECT** - Network Firewall sends a TCP reject packet back to your
    #   client. The service closes the connection and drops subsequent
    #   packets for that connection. `REJECT` is available only for TCP
    #   traffic.
    member revoked_status_action : (AWS::NetworkFirewall::RevocationCheckAction | ::String), "RevokedStatusAction", converter: AWS::NetworkFirewall::Converters::RevocationCheckAction

    # Configures how Network Firewall processes traffic when it determines
    # that the certificate presented by the server in the SSL/TLS connection
    # has an unknown status, or a status that cannot be determined for any
    # other reason, including when the service is unable to connect to the
    # OCSP and CRL endpoints for the certificate.
    #
    # - **PASS** - Allow the connection to continue, and pass subsequent
    #   packets to the stateful engine for inspection.
    # - **DROP** - Network Firewall closes the connection and drops
    #   subsequent packets for that connection.
    # - **REJECT** - Network Firewall sends a TCP reject packet back to your
    #   client. The service closes the connection and drops subsequent
    #   packets for that connection. `REJECT` is available only for TCP
    #   traffic.
    member unknown_status_action : (AWS::NetworkFirewall::RevocationCheckAction | ::String), "UnknownStatusAction", converter: AWS::NetworkFirewall::Converters::RevocationCheckAction

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::ConfigurationSyncState, ConfigurationSyncState,
    {Pending, "PENDING", ""},
    {InSync, "IN_SYNC", ""},
    {CapacityConstrained, "CAPACITY_CONSTRAINED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::ContainerAssociationStatus, ContainerAssociationStatus,
    {Active, "ACTIVE", ""},
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
  )

  # The metadata for a container association returned by
  # `ListContainerAssociations`. Contains the ARN and name that you use to
  # identify the container association in other operations.
  class ContainerAssociationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the container association.
    member arn : ::String, "Arn"

    # The descriptive name of the container association.
    member name : ::String, "Name"

    define_shape_methods
  end

  # A key-value filter pair used in container association monitoring
  # configurations to narrow which containers are tracked. The key must
  # match exactly. The value can be an exact value or a wildcard pattern.
  class ContainerAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The attribute key to filter on. For Amazon EKS, specify `namespace` to
    # filter by namespace, or specify a Kubernetes label key. For Amazon
    # ECS, specify a container instance attribute name. Keys don't support
    # wildcards.
    #
    # Valid characters are letters, numbers, spaces, hyphens (`-`),
    # underscores (`_`), periods (`.`), forward slashes (`/`), and colons
    # (`:`).
    member key : ::String, "Key", required: true

    # **Required.**
    # The attribute value to match. You can specify an exact value, such as
    # `payments-api`, or a wildcard pattern, such as `payments-*`.
    #
    # Valid characters are letters, numbers, spaces, hyphens (`-`),
    # underscores (`_`), periods (`.`), forward slashes (`/`), colons (`:`),
    # asterisks (`*`), and backslashes (`\`).
    #
    # Network Firewall evaluates the value using the following rules:
    #
    # - An asterisk (`*`) matches zero or more characters. For example,
    #   `payments-*` matches `payments-`, `payments-api`, and
    #   `payments-api-v2`, and `*-prod` matches `web-prod`.
    # - The pattern must match the entire value. For example, `payments-*`
    #   doesn't match `my-payments-api`. To match a value that contains
    #   `payments` anywhere, use `*payments*`.
    # - Matching is case sensitive. For example, `Payments-*` doesn't match
    #   `payments-api`.
    # - To match a literal asterisk, escape it with a backslash (`\*`). To
    #   match a literal backslash, use `\\`. A backslash followed by any
    #   other character matches a literal backslash followed by that
    #   character.
    # - A wildcard pattern matches only containers that have the attribute.
    #   For example, a filter with key `app` and value `*` matches every
    #   container that has an `app` label, but doesn't match a container
    #   without an `app` label.
    # - A value that doesn't contain `*` or `\` matches only that exact
    #   value.
    #
    # A value can contain at most 10 unescaped asterisks. Escaped asterisks
    # (`\*`) don't count toward this limit. A value can't end with a single
    # unescaped backslash.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # A group of key-value filters used in container association monitoring
  # configurations to narrow which containers are tracked. A container
  # matches the group only if it matches every filter in the group.
  class ContainerAttributeFilterGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The filters in this group. A container matches the group only if it
    # matches every filter in the list. You can specify 1 to 10 filters.
    member attribute_filters : ::Array(AWS::NetworkFirewall::ContainerAttributePredicate), "AttributeFilters"

    define_shape_methods
  end

  # A key-value filter pair used in container association filter groups to
  # narrow which containers are tracked. The key must match exactly. The
  # value can be an exact value or a wildcard pattern. To exclude containers
  # that match the value, set `Negated` to `true`.
  class ContainerAttributePredicate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The attribute key to filter on. For Amazon EKS, specify `namespace` to
    # filter by namespace, or specify a Kubernetes label key. For Amazon
    # ECS, specify a container instance attribute name. Keys don't support
    # wildcards.
    #
    # Valid characters are letters, numbers, spaces, hyphens (`-`),
    # underscores (`_`), periods (`.`), forward slashes (`/`), and colons
    # (`:`).
    member key : ::String, "Key", required: true

    # **Required.**
    # The attribute value to match. You can specify an exact value, such as
    # `payments-api`, or a wildcard pattern, such as `payments-*`.
    #
    # Valid characters are letters, numbers, spaces, hyphens (`-`),
    # underscores (`_`), periods (`.`), forward slashes (`/`), colons (`:`),
    # asterisks (`*`), and backslashes (`\`).
    #
    # Network Firewall evaluates the value using the following rules:
    #
    # - An asterisk (`*`) matches zero or more characters. For example,
    #   `payments-*` matches `payments-`, `payments-api`, and
    #   `payments-api-v2`, and `*-prod` matches `web-prod`.
    # - The pattern must match the entire value. For example, `payments-*`
    #   doesn't match `my-payments-api`. To match a value that contains
    #   `payments` anywhere, use `*payments*`.
    # - Matching is case sensitive. For example, `Payments-*` doesn't match
    #   `payments-api`.
    # - To match a literal asterisk, escape it with a backslash (`\*`). To
    #   match a literal backslash, use `\\`. A backslash followed by any
    #   other character matches a literal backslash followed by that
    #   character.
    # - A wildcard pattern matches only containers that have the attribute.
    #   For example, a filter with key `app` and value `*` matches every
    #   container that has an `app` label, but doesn't match a container
    #   without an `app` label.
    # - A value that doesn't contain `*` or `\` matches only that exact
    #   value.
    #
    # A value can contain at most 10 unescaped asterisks. Escaped asterisks
    # (`\*`) don't count toward this limit. A value can't end with a single
    # unescaped backslash.
    member value : ::String, "Value", required: true

    # Specifies whether to exclude containers that match the filter. If
    # `false`, a container matches when it has the attribute key and its
    # value matches `Value`. If `true`, a container matches when it has the
    # attribute key and its value doesn't match `Value`. The default is
    # `false`.
    #
    # A container that doesn't have the attribute key doesn't match the
    # filter, whether or not the filter is negated. For example, a container
    # without an `app` label matches neither `app` equal to `payments` nor
    # `app` not equal to `payments`.
    #
    # You can't use a negated filter to match containers that don't have an
    # attribute. For example, a negated filter with key `app` and value `*`
    # doesn't match any containers.
    member negated : ::Bool, "Negated"

    define_shape_methods
  end

  # Contains the monitoring configuration for a single cluster in a
  # container association. Specifies the cluster ARN and either optional
  # attribute filters or optional attribute filter groups to narrow which
  # containers are tracked.
  class ContainerMonitoringConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the Amazon ECS or Amazon EKS cluster to monitor. The
    # cluster must be in the same Region and account as the container
    # association.
    member cluster_arn : ::String, "ClusterArn", required: true

    # Specifies key-value pairs that filter which containers Network
    # Firewall tracks. Network Firewall tracks a container only if it
    # matches every filter in the list. You can specify either
    # `AttributeFilters` or `AttributeFilterGroups`, but not both. For
    # Amazon EKS, you can filter by namespace and Kubernetes labels. For
    # Amazon ECS, you can filter by container instance attributes (EC2
    # launch type only).
    #
    # Attribute values can contain wildcard patterns, for example
    # `payments-*`. Attribute keys must match exactly.
    member attribute_filters : ::Array(AWS::NetworkFirewall::ContainerAttribute), "AttributeFilters"

    # Specifies groups of key-value filters that select which containers
    # Network Firewall tracks. Network Firewall tracks a container if it
    # matches every filter in at least one group. You can specify up to 10
    # groups. You can specify either `AttributeFilters` or
    # `AttributeFilterGroups`, but not both. For Amazon EKS, you can filter
    # by namespace and Kubernetes labels. For Amazon ECS, you can filter by
    # container instance attributes (EC2 launch type only).
    #
    # Attribute values can contain wildcard patterns, for example
    # `payments-*`. Attribute keys must match exactly.
    member attribute_filter_groups : ::Array(AWS::NetworkFirewall::ContainerAttributeFilterGroup), "AttributeFilterGroups"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::ContainerMonitoringType, ContainerMonitoringType,
    {Ecs, "ECS", ""},
    {Eks, "EKS", ""},
  )

  # Filters for `ListResourcesInContextStore`. Both filters are optional. If
  # you specify both, Network Firewall returns only the resources that match
  # both.
  class ContextFilters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services Region of the resources to return, for example
    # `us-east-1`.
    member region : ::String, "Region"

    # The type of resource to return. Each resource type corresponds to the
    # `ContextType` that Network Firewall reports for the resource:
    #
    # - `SecurityGroup` - Security groups. Reported with the `SegmentId`
    #   context type.
    # - `VPC` - VPCs. Reported with the `ResourceId` context type.
    # - `Subnet` - Subnets. Reported with the `Subnet` context type.
    # - `TGWAttachment` - Transit gateway attachments. Reported with the
    #   `Attachment` context type.
    member resource_type : (AWS::NetworkFirewall::ResourceType | ::String), "ResourceType", converter: AWS::NetworkFirewall::Converters::ResourceType

    define_shape_methods
  end

  # A list of resource identifiers from the context store that is associated
  # with the firewall. Use a context set to write stateful rules against
  # Amazon Web Services resources instead of IP addresses. This is part of a
  # RuleVariables.
  class ContextSet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of resource identifiers. Each entry is the ID of a resource
    # that the context store records, for example `vpc-1234567890abcdef0`,
    # `subnet-1234567890abcdef0`, `sg-1234567890abcdef0`, or
    # `tgw-attach-1234567890abcdef0`. You can specify 1-1,000 entries.
    member definition : ::Array(::String), "Definition", required: true

    define_shape_methods
  end

  # Contains details about a context store, including its unique identifier
  # and the account that owns it.
  class ContextStore
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the context store. Use this value in
    # `ListResourcesInContextStore` to list the resources that the context
    # store records.
    member context_store_id : ::String, "ContextStoreId", required: true

    # **Required.**
    # The ID of the Amazon Web Services account that owns the context store.
    member context_store_owner_account_id : ::String, "ContextStoreOwnerAccountId", required: true

    define_shape_methods
  end

  # The synchronization state of a firewall's context sets with its context
  # store. This indicates whether the resource identifiers in the firewall's
  # context sets resolve to resources that the context store records.
  class ContextStoreSyncState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The synchronization status of the firewall's context sets. Valid
    # values:
    #
    # - `SYNCING` - The firewall is applying the latest context store data.
    # - `FULLY_RESOLVED` - All resource identifiers in the firewall's
    #   context sets resolve to resources in the context store.
    # - `PARTIALLY_RESOLVED` - Some resource identifiers in the firewall's
    #   context sets don't resolve to resources in the context store.
    # - `SYNC_FAILED` - The firewall couldn't sync with the context store.
    #   For details, see `StatusMessage`.
    member sync_status : (AWS::NetworkFirewall::ContextStoreSyncStatus | ::String), "SyncStatus", converter: AWS::NetworkFirewall::Converters::ContextStoreSyncStatus

    # A message that provides additional information about the
    # synchronization status, particularly when the status is not
    # `FULLY_RESOLVED`.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::ContextStoreSyncStatus, ContextStoreSyncStatus,
    {Syncing, "SYNCING", ""},
    {PartiallyResolved, "PARTIALLY_RESOLVED", ""},
    {FullyResolved, "FULLY_RESOLVED", ""},
    {SyncFailed, "SYNC_FAILED", ""},
    {Unresolved, "UNRESOLVED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::ContextType, ContextType,
    {ResourceId, "ResourceId", ""},
    {SegmentId, "SegmentId", ""},
    {Subnet, "Subnet", ""},
    {Attachment, "Attachment", ""},
  )

  class CreateContainerAssociationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The descriptive name of the container association. You can't change
    # the name of a container association after you create it.
    member container_association_name : ::String, "ContainerAssociationName", required: true

    # A description of the container association.
    member description : ::String, "Description"

    # **Required.**
    # The type of containers to monitor. You can't change the container type
    # after creation. Valid values:
    #
    # - `ECS` - Amazon Elastic Container Service
    # - `EKS` - Amazon Elastic Kubernetes Service
    member type_ : (AWS::NetworkFirewall::ContainerMonitoringType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::ContainerMonitoringType, required: true

    # **Required.**
    # The monitoring configurations for the container association. Each
    # configuration specifies an Amazon ECS or Amazon EKS cluster to monitor
    # and optional attribute filters to narrow which containers are tracked.
    member container_monitoring_configurations : ::Array(AWS::NetworkFirewall::ContainerMonitoringConfiguration), "ContainerMonitoringConfigurations", required: true

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    define_shape_methods
  end

  class CreateContainerAssociationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the container association.
    member container_association_name : ::String, "ContainerAssociationName"

    # The Amazon Resource Name (ARN) of the container association.
    member container_association_arn : ::String, "ContainerAssociationArn"

    # A description of the container association.
    member description : ::String, "Description"

    # The container type. Valid values:
    #
    # - `ECS` - Amazon Elastic Container Service
    # - `EKS` - Amazon Elastic Kubernetes Service
    member type_ : (AWS::NetworkFirewall::ContainerMonitoringType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::ContainerMonitoringType

    # The monitoring configurations for the container association.
    member container_monitoring_configurations : ::Array(AWS::NetworkFirewall::ContainerMonitoringConfiguration), "ContainerMonitoringConfigurations"

    # The current status of the container association. For a new container
    # association, the status is `CREATING`.
    member status : (AWS::NetworkFirewall::ContainerAssociationStatus | ::String), "Status", converter: AWS::NetworkFirewall::Converters::ContainerAssociationStatus

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the container association. The token
    # marks the state of the container association resource at the time of
    # the request.
    #
    # To make changes to the container association, you provide the token in
    # your request. Network Firewall uses the token to ensure that the
    # container association hasn't changed since you last retrieved it. If
    # it has changed, the operation fails with an `InvalidTokenException`.
    # If this happens, retrieve the container association again to get a
    # current copy of it with a current token. Reapply your changes as
    # needed, then try the operation again using the new token.
    member update_token : ::String, "UpdateToken"

    define_shape_methods
  end

  class CreateFirewallPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The descriptive name of the firewall policy. You can't change the name
    # of a firewall policy after you create it.
    member firewall_policy_name : ::String, "FirewallPolicyName", required: true

    # **Required.**
    # The rule groups and policy actions to use in the firewall policy.
    member firewall_policy : AWS::NetworkFirewall::FirewallPolicy, "FirewallPolicy", required: true

    # A description of the firewall policy.
    member description : ::String, "Description"

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    # Indicates whether you want Network Firewall to just check the validity
    # of the request, rather than run the request.
    #
    # If set to `TRUE`, Network Firewall checks whether the request can run
    # successfully, but doesn't actually make the requested changes. The
    # call returns the value that the request would return if you ran it
    # with dry run set to `FALSE`, but doesn't make additions or changes to
    # your resources. This option allows you to make sure that you have the
    # required permissions to run the request and that your request
    # parameters are valid.
    #
    # If set to `FALSE`, Network Firewall makes the requested changes to
    # your resources.
    member dry_run : ::Bool, "DryRun"

    # A complex type that contains settings for encryption of your firewall
    # policy resources.
    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  class CreateFirewallPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the firewall policy. The token marks the
    # state of the policy resource at the time of the request.
    #
    # To make changes to the policy, you provide the token in your request.
    # Network Firewall uses the token to ensure that the policy hasn't
    # changed since you last retrieved it. If it has changed, the operation
    # fails with an `InvalidTokenException`. If this happens, retrieve the
    # firewall policy again to get a current copy of it with current token.
    # Reapply your changes as needed, then try the operation again using the
    # new token.
    member update_token : ::String, "UpdateToken", required: true

    # **Required.**
    # The high-level properties of a firewall policy. This, along with the
    # FirewallPolicy, define the policy. You can retrieve all objects for a
    # firewall policy by calling DescribeFirewallPolicy.
    member firewall_policy_response : AWS::NetworkFirewall::FirewallPolicyResponse, "FirewallPolicyResponse", required: true

    define_shape_methods
  end

  class CreateFirewallPolicyV2Request
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The descriptive name of the Next Generation policy. You can't change
    # the name of a firewall policy after you create it.
    member firewall_policy_v2_name : ::String, "FirewallPolicyV2Name", required: true

    # **Required.**
    # The rule groups and other settings that define the Next Generation
    # policy.
    member firewall_policy_v2 : AWS::NetworkFirewall::FirewallPolicyV2, "FirewallPolicyV2", required: true

    # A description of the firewall policy.
    member description : ::String, "Description"

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    # Indicates whether you want Network Firewall to just check the validity
    # of the request, rather than run the request.
    #
    # If set to `TRUE`, Network Firewall checks whether the request can run
    # successfully, but doesn't actually make the requested changes. The
    # call returns the value that the request would return if you ran it
    # with dry run set to `FALSE`, but doesn't make additions or changes to
    # your resources. This option allows you to make sure that you have the
    # required permissions to run the request and that your request
    # parameters are valid.
    #
    # If set to `FALSE`, Network Firewall makes the requested changes to
    # your resources.
    member dry_run : ::Bool, "DryRun"

    # A complex type that contains settings for encryption of your firewall
    # policy resources.
    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  class CreateFirewallPolicyV2Response
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the firewall policy. The token marks the
    # state of the policy resource at the time of the request.
    #
    # To make changes to the policy, you provide the token in your request.
    # Network Firewall uses the token to ensure that the policy hasn't
    # changed since you last retrieved it. If it has changed, the operation
    # fails with an `InvalidTokenException`. If this happens, retrieve the
    # firewall policy again to get a current copy of it with current token.
    # Reapply your changes as needed, then try the operation again using the
    # new token.
    member update_token : ::String, "UpdateToken", required: true

    # **Required.**
    # The high-level properties of the Next Generation policy. This, along
    # with the FirewallPolicyV2, define the policy. You can retrieve all
    # objects for a Next Generation policy by calling
    # DescribeFirewallPolicyV2.
    member firewall_policy_v2_response : AWS::NetworkFirewall::FirewallPolicyV2Response, "FirewallPolicyV2Response", required: true

    define_shape_methods
  end

  class CreateFirewallRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the FirewallPolicy that you want to
    # use for the firewall.
    member firewall_policy_arn : ::String, "FirewallPolicyArn", required: true

    # The unique identifier of the VPC where Network Firewall should create
    # the firewall.
    #
    # You can't change this setting after you create the firewall.
    member vpc_id : ::String, "VpcId"

    # The public subnets to use for your Network Firewall firewalls. Each
    # subnet must belong to a different Availability Zone in the VPC.
    # Network Firewall creates a firewall endpoint in each subnet.
    member subnet_mappings : ::Array(AWS::NetworkFirewall::SubnetMapping), "SubnetMappings"

    # A flag indicating whether it is possible to delete the firewall. A
    # setting of `TRUE` indicates that the firewall is protected against
    # deletion. Use this setting to protect against accidentally deleting a
    # firewall that is in use. When you create a firewall, the operation
    # initializes this flag to `TRUE`.
    member delete_protection : ::Bool, "DeleteProtection"

    # A setting indicating whether the firewall is protected against changes
    # to the subnet associations. Use this setting to protect against
    # accidentally modifying the subnet associations for a firewall that is
    # in use. When you create a firewall, the operation initializes this
    # setting to `TRUE`.
    member subnet_change_protection : ::Bool, "SubnetChangeProtection"

    # A setting indicating whether the firewall is protected against a
    # change to the firewall policy association. Use this setting to protect
    # against accidentally modifying the firewall policy for a firewall that
    # is in use. When you create a firewall, the operation initializes this
    # setting to `TRUE`.
    member firewall_policy_change_protection : ::Bool, "FirewallPolicyChangeProtection"

    # A description of the firewall.
    member description : ::String, "Description"

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    # A complex type that contains settings for encryption of your firewall
    # resources.
    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    # An optional setting indicating the specific traffic analysis types to
    # enable on the firewall.
    member enabled_analysis_types : ::Array((AWS::NetworkFirewall::EnabledAnalysisType | ::String)), "EnabledAnalysisTypes", converter: ::JSON::ArrayConverter(AWS::NetworkFirewall::Converters::EnabledAnalysisType)

    # Required when creating a transit gateway-attached firewall. The unique
    # identifier of the transit gateway to attach to this firewall. You can
    # provide either a transit gateway from your account or one that has
    # been shared with you through Resource Access Manager.
    #
    # **Important:**
    #
    # After creating the firewall, you cannot change the transit gateway
    # association. To use a different transit gateway, you must create a new
    # firewall.
    #
    # For information about creating firewalls, see CreateFirewall. For
    # specific guidance about transit gateway-attached firewalls, see
    # [Considerations for transit gateway-attached
    # firewalls](https://docs.aws.amazon.com/network-firewall/latest/developerguide/tgw-firewall-considerations.html)
    # in the *Network Firewall Developer Guide*.
    member transit_gateway_id : ::String, "TransitGatewayId"

    # Required. The Availability Zones where you want to create firewall
    # endpoints for a transit gateway-attached firewall. You must specify at
    # least one Availability Zone. Consider enabling the firewall in every
    # Availability Zone where you have workloads to maintain Availability
    # Zone isolation.
    #
    # You can modify Availability Zones later using
    # AssociateAvailabilityZones or DisassociateAvailabilityZones, but this
    # may briefly disrupt traffic. The `AvailabilityZoneChangeProtection`
    # setting controls whether you can make these modifications.
    member availability_zone_mappings : ::Array(AWS::NetworkFirewall::AvailabilityZoneMapping), "AvailabilityZoneMappings"

    # Optional. A setting indicating whether the firewall is protected
    # against changes to its Availability Zone configuration. When set to
    # `TRUE`, you cannot add or remove Availability Zones without first
    # disabling this protection using
    # UpdateAvailabilityZoneChangeProtection.
    #
    # Default value: `FALSE`
    member availability_zone_change_protection : ::Bool, "AvailabilityZoneChangeProtection"

    # Settings that make this firewall an internet gateway firewall. An
    # internet gateway firewall inspects all traffic between a VPC and its
    # internet gateway, without changes to your subnets or route tables.
    # Amazon Web Services Network Security Manager creates and manages
    # internet gateway firewalls on your behalf, so you don't include this
    # setting when you create a standard Network Firewall firewall.
    #
    # When this setting is present, `FirewallName` must equal the `VpcId`,
    # `AvailabilityZoneMappings` is required and must use Availability Zone
    # IDs, and you can't specify `SubnetMappings` or a transit gateway.
    member igw_firewall_configuration : AWS::NetworkFirewall::IgwFirewallConfiguration, "IgwFirewallConfiguration"

    # The NAT gateways that Network Firewall creates for a proxy mode
    # firewall, one for each Availability Zone. When you specify this, you
    # create a proxy mode firewall. Destinations see the IP address of the
    # NAT gateway in the client's Availability Zone as the source of the
    # traffic.
    #
    # Specify one mapping for each Availability Zone in `VpcEndpoint`, and
    # no other Availability Zones. Each NAT gateway subnet must be in the
    # `VpcEndpoint` VPC and can't be one of the firewall endpoint subnets.
    #
    # You need permission to call the Amazon EC2 `CreateNatGateway` action.
    #
    # If Network Firewall can't set up an Availability Zone, for example
    # because Amazon EC2 rejects the NAT gateway, it removes the
    # Availability Zone from the firewall. It also deletes the NAT gateway
    # that it created there. The Availability Zone's `Attachment` status is
    # `FAILED`, and its status message explains why. You can add the
    # Availability Zone again with `AssociateSubnets`. If no Availability
    # Zone can be set up, the firewall status is `FAILED`.
    member nat_gateway_create_mappings : ::Array(AWS::NetworkFirewall::NatGatewayCreateMapping), "NatGatewayCreateMappings"

    # The proxy settings for a proxy mode firewall: the ports and protocols
    # on which the firewall's proxy listens for traffic, and optionally your
    # own domain name and certificate. If you don't specify listeners, the
    # firewall listens for HTTP on port 3128 and HTTPS on port 8443.
    #
    # To change the listeners later, use `UpdateProxySettings`.
    member proxy_settings : AWS::NetworkFirewall::ProxySettings, "ProxySettings"

    # The VPC and subnets for the endpoints of a proxy mode firewall.
    # Network Firewall creates a firewall endpoint in each subnet that you
    # specify. It also creates the firewall's NAT gateways in this VPC, in
    # the subnets that you specify in `NatGatewayCreateMappings`.
    #
    # To create a proxy mode firewall, you must specify `VpcEndpoint` and
    # `NatGatewayCreateMappings`, and you must not specify the top-level
    # `VpcId` and `SubnetMappings`. Specify one subnet for each Availability
    # Zone where you want to use the firewall.
    member vpc_endpoint : AWS::NetworkFirewall::VpcEndpoint, "VpcEndpoint"

    # How a proxy mode firewall handles traffic that isn't sent to its proxy
    # listener. If you don't specify a value, the firewall uses `NAT_ALL`.
    # You can choose from the following values:
    #
    # - `NAT_ALL` - After inspection, the firewall sends this traffic out
    #   through its NAT gateway, which translates the source address.
    # - `NAT_NONE` - After inspection, the firewall returns this traffic to
    #   the firewall endpoint without address translation.
    #
    # You can specify this only for a proxy mode firewall, and you can't
    # change it after you create the firewall.
    member transparent_filtering_nat_scope : (AWS::NetworkFirewall::TransparentFilteringNatScope | ::String), "TransparentFilteringNatScope", converter: AWS::NetworkFirewall::Converters::TransparentFilteringNatScope

    define_shape_methods
  end

  class CreateFirewallResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The configuration settings for the firewall. These settings include
    # the firewall policy and the subnets in your VPC to use for the
    # firewall endpoints.
    member firewall : AWS::NetworkFirewall::Firewall, "Firewall"

    # Detailed information about the current status of a Firewall. You can
    # retrieve this for a firewall by calling DescribeFirewall and providing
    # the firewall name and ARN.
    #
    # The firewall status indicates a combined status. It indicates whether
    # all subnets are up-to-date with the latest firewall configurations,
    # which is based on the sync states config values, and also whether all
    # subnets have their endpoints fully enabled, based on their sync states
    # attachment values.
    member firewall_status : AWS::NetworkFirewall::FirewallStatus, "FirewallStatus"

    define_shape_methods
  end

  class CreateRuleGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The descriptive name of the rule group. You can't change the name of a
    # rule group after you create it.
    member rule_group_name : ::String, "RuleGroupName", required: true

    # An object that defines the rule group rules.
    #
    # **Note:**
    #
    # You must provide either this rule group setting or a `Rules` setting,
    # but not both.
    member rule_group : AWS::NetworkFirewall::RuleGroup, "RuleGroup"

    # An object that defines the rules in a firewall engine rule group, for
    # use in a Next Generation policy.
    member firewall_rule_group : AWS::NetworkFirewall::FirewallRuleGroup, "FirewallRuleGroup"

    # An object that defines the rules in an IPS engine rule group, for use
    # in a Next Generation policy.
    member ips_rule_group : AWS::NetworkFirewall::IpsRuleGroup, "IpsRuleGroup"

    # A string containing stateful rule group rules specifications in
    # Suricata flat format, with one rule per line. Use this to import your
    # existing Suricata compatible rule groups.
    #
    # **Note:**
    #
    # You must provide either this rules setting or a populated `RuleGroup`
    # setting, but not both.
    #
    # You can provide your rule group specification in Suricata flat format
    # through this setting when you create or update your rule group. The
    # call response returns a RuleGroup object that Network Firewall has
    # populated from your string.
    member rules : ::String, "Rules"

    # **Required.**
    # Indicates the type of the rule group. Valid values are:
    #
    # - `STATELESS` - Stateless rules, for use in a Classic Network Firewall
    #   policy.
    # - `STATEFUL` - Stateful rules, for use in a Classic Network Firewall
    #   policy.
    # - `FIREWALL` - Firewall engine rules, for use in a Next Generation
    #   policy.
    # - `IPS` - IPS engine rules, for use in a Next Generation policy.
    member type_ : (AWS::NetworkFirewall::RuleGroupType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::RuleGroupType, required: true

    # A description of the rule group.
    member description : ::String, "Description"

    # **Required.**
    # The maximum operating resources that this rule group can use. Rule
    # group capacity is fixed at creation. When you update a rule group, you
    # are limited to this capacity. When you reference a rule group from a
    # firewall policy, Network Firewall reserves this capacity for the rule
    # group.
    #
    # You can retrieve the capacity that would be required for a rule group
    # before you create the rule group by calling CreateRuleGroup with
    # `DryRun` set to `TRUE`.
    #
    # **Note:**
    #
    # You can't change or exceed this capacity when you update the rule
    # group, so leave room for your rule group to grow.
    #
    # **Capacity for a stateless rule group**
    #
    # For a stateless rule group, the capacity required is the sum of the
    # capacity requirements of the individual rules that you expect to have
    # in the rule group.
    #
    # To calculate the capacity requirement of a single rule, multiply the
    # capacity requirement values of each of the rule's match settings:
    #
    # - A match setting with no criteria specified has a value of 1.
    # - A match setting with `Any` specified has a value of 1.
    # - All other match settings have a value equal to the number of
    #   elements provided in the setting. For example, a protocol setting
    #   ["UDP"] and a source setting ["10.0.0.0/24"] each have a value of 1.
    #   A protocol setting ["UDP","TCP"] has a value of 2. A source setting
    #   ["10.0.0.0/24","10.0.0.1/24","10.0.0.2/24"] has a value of 3.
    #
    # A rule with no criteria specified in any of its match settings has a
    # capacity requirement of 1. A rule with protocol setting ["UDP","TCP"],
    # source setting ["10.0.0.0/24","10.0.0.1/24","10.0.0.2/24"], and a
    # single specification or no specification for each of the other match
    # settings has a capacity requirement of 6.
    #
    # **Capacity for a stateful rule group**
    #
    # For a stateful rule group, the minimum capacity required is the number
    # of individual rules that you expect to have in the rule group.
    member capacity : ::Int32, "Capacity", required: true

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    # Indicates whether you want Network Firewall to just check the validity
    # of the request, rather than run the request.
    #
    # If set to `TRUE`, Network Firewall checks whether the request can run
    # successfully, but doesn't actually make the requested changes. The
    # call returns the value that the request would return if you ran it
    # with dry run set to `FALSE`, but doesn't make additions or changes to
    # your resources. This option allows you to make sure that you have the
    # required permissions to run the request and that your request
    # parameters are valid.
    #
    # If set to `FALSE`, Network Firewall makes the requested changes to
    # your resources.
    member dry_run : ::Bool, "DryRun"

    # A complex type that contains settings for encryption of your rule
    # group resources.
    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    # A complex type that contains metadata about the rule group that your
    # own rule group is copied from. You can use the metadata to keep track
    # of updates made to the originating rule group.
    member source_metadata : AWS::NetworkFirewall::SourceMetadata, "SourceMetadata"

    # Indicates whether you want Network Firewall to analyze the stateless
    # rules in the rule group for rule behavior such as asymmetric routing.
    # If set to `TRUE`, Network Firewall runs the analysis and then creates
    # the rule group for you. To run the stateless rule group analyzer
    # without creating the rule group, set `DryRun` to `TRUE`.
    member analyze_rule_group : ::Bool, "AnalyzeRuleGroup"

    # An object that contains a `RuleOptions` array of strings. You use
    # `RuleOptions` to determine which of the following RuleSummary values
    # are returned in response to `DescribeRuleGroupSummary`.
    #
    # - `Metadata` - returns
    # - `Msg`
    # - `SID`
    member summary_configuration : AWS::NetworkFirewall::SummaryConfiguration, "SummaryConfiguration"

    define_shape_methods
  end

  class CreateRuleGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the rule group. The token marks the state
    # of the rule group resource at the time of the request.
    #
    # To make changes to the rule group, you provide the token in your
    # request. Network Firewall uses the token to ensure that the rule group
    # hasn't changed since you last retrieved it. If it has changed, the
    # operation fails with an `InvalidTokenException`. If this happens,
    # retrieve the rule group again to get a current copy of it with a
    # current token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken", required: true

    # **Required.**
    # The high-level properties of a rule group. This, along with the
    # RuleGroup, define the rule group. You can retrieve all objects for a
    # rule group by calling DescribeRuleGroup.
    member rule_group_response : AWS::NetworkFirewall::RuleGroupResponse, "RuleGroupResponse", required: true

    define_shape_methods
  end

  class CreateTLSInspectionConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The descriptive name of the TLS inspection configuration. You can't
    # change the name of a TLS inspection configuration after you create it.
    member tls_inspection_configuration_name : ::String, "TLSInspectionConfigurationName", required: true

    # **Required.**
    # The object that defines a TLS inspection configuration. This, along
    # with TLSInspectionConfigurationResponse, define the TLS inspection
    # configuration. You can retrieve all objects for a TLS inspection
    # configuration by calling DescribeTLSInspectionConfiguration.
    #
    # Network Firewall uses a TLS inspection configuration to decrypt
    # traffic. Network Firewall re-encrypts the traffic before sending it to
    # its destination.
    #
    # To use a TLS inspection configuration, you add it to a new Network
    # Firewall firewall policy, then you apply the firewall policy to a
    # firewall. Network Firewall acts as a proxy service to decrypt and
    # inspect the traffic traveling through your firewalls. You can
    # reference a TLS inspection configuration from more than one firewall
    # policy, and you can use a firewall policy in more than one firewall.
    # For more information about using TLS inspection configurations, see
    # [Inspecting SSL/TLS traffic with TLS inspection
    # configurations](https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection.html)
    # in the *Network Firewall Developer Guide*.
    member tls_inspection_configuration : AWS::NetworkFirewall::TLSInspectionConfiguration, "TLSInspectionConfiguration", required: true

    # A description of the TLS inspection configuration.
    member description : ::String, "Description"

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  class CreateTLSInspectionConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the TLS inspection configuration. The
    # token marks the state of the TLS inspection configuration resource at
    # the time of the request.
    #
    # To make changes to the TLS inspection configuration, you provide the
    # token in your request. Network Firewall uses the token to ensure that
    # the TLS inspection configuration hasn't changed since you last
    # retrieved it. If it has changed, the operation fails with an
    # `InvalidTokenException`. If this happens, retrieve the TLS inspection
    # configuration again to get a current copy of it with a current token.
    # Reapply your changes as needed, then try the operation again using the
    # new token.
    member update_token : ::String, "UpdateToken", required: true

    # **Required.**
    # The high-level properties of a TLS inspection configuration. This,
    # along with the TLSInspectionConfiguration, define the TLS inspection
    # configuration. You can retrieve all objects for a TLS inspection
    # configuration by calling DescribeTLSInspectionConfiguration.
    member tls_inspection_configuration_response : AWS::NetworkFirewall::TLSInspectionConfigurationResponse, "TLSInspectionConfigurationResponse", required: true

    define_shape_methods
  end

  class CreateVpcEndpointAssociationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn", required: true

    # **Required.**
    # The unique identifier of the VPC where you want to create a firewall
    # endpoint.
    member vpc_id : ::String, "VpcId", required: true

    # **Required.**
    member subnet_mapping : AWS::NetworkFirewall::SubnetMapping, "SubnetMapping", required: true

    # A description of the VPC endpoint association.
    member description : ::String, "Description"

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    define_shape_methods
  end

  class CreateVpcEndpointAssociationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The configuration settings for the VPC endpoint association. These
    # settings include the firewall and the VPC and subnet to use for the
    # firewall endpoint.
    member vpc_endpoint_association : AWS::NetworkFirewall::VpcEndpointAssociation, "VpcEndpointAssociation"

    # Detailed information about the current status of a
    # VpcEndpointAssociation. You can retrieve this by calling
    # DescribeVpcEndpointAssociation and providing the VPC endpoint
    # association ARN.
    member vpc_endpoint_association_status : AWS::NetworkFirewall::VpcEndpointAssociationStatus, "VpcEndpointAssociationStatus"

    define_shape_methods
  end

  # An optional, non-standard action to use for stateless packet handling.
  # You can define this in addition to the standard action that you must
  # specify.
  #
  # You define and name the custom actions that you want to be able to use,
  # and then you reference them by name in your actions settings.
  #
  # You can use custom actions in the following places:
  #
  # - In a rule group's StatelessRulesAndCustomActions specification. The
  #   custom actions are available for use by name inside the
  #   `StatelessRulesAndCustomActions` where you define them. You can use
  #   them for your stateless rule actions to specify what to do with a
  #   packet that matches the rule's match attributes.
  # - In a FirewallPolicy specification, in `StatelessCustomActions`. The
  #   custom actions are available for use inside the policy where you
  #   define them. You can use them for the policy's default stateless
  #   actions settings to specify what to do with packets that don't match
  #   any of the policy's stateless rules.
  class CustomAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The descriptive name of the custom action. You can't change the name
    # of a custom action after you create it.
    member action_name : ::String, "ActionName", required: true

    # **Required.**
    # The custom action associated with the action name.
    member action_definition : AWS::NetworkFirewall::ActionDefinition, "ActionDefinition", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::DNSExpiryExceptionPolicy, DNSExpiryExceptionPolicy,
    {Reject, "REJECT", ""},
    {Drop, "DROP", ""},
    {Continue, "CONTINUE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::DecryptionAction, DecryptionAction,
    {Decrypt, "DECRYPT", ""},
    {Bypass, "BYPASS", ""},
  )

  class DeleteContainerAssociationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the container association.
    #
    # You must specify the ARN or the name, and you can specify both.
    member container_association_name : ::String, "ContainerAssociationName"

    # The Amazon Resource Name (ARN) of the container association.
    #
    # You must specify the ARN or the name, and you can specify both.
    member container_association_arn : ::String, "ContainerAssociationArn"

    define_shape_methods
  end

  class DeleteContainerAssociationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the container association.
    member container_association_name : ::String, "ContainerAssociationName"

    # The Amazon Resource Name (ARN) of the container association.
    member container_association_arn : ::String, "ContainerAssociationArn"

    # The current status of the container association. After deletion is
    # initiated, the status is `DELETING`.
    member status : (AWS::NetworkFirewall::ContainerAssociationStatus | ::String), "Status", converter: AWS::NetworkFirewall::Converters::ContainerAssociationStatus

    define_shape_methods
  end

  class DeleteFirewallPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the firewall policy. You can't change the name
    # of a firewall policy after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_policy_name : ::String, "FirewallPolicyName"

    # The Amazon Resource Name (ARN) of the firewall policy.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_policy_arn : ::String, "FirewallPolicyArn"

    define_shape_methods
  end

  class DeleteFirewallPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The object containing the definition of the FirewallPolicyResponse
    # that you asked to delete.
    member firewall_policy_response : AWS::NetworkFirewall::FirewallPolicyResponse, "FirewallPolicyResponse", required: true

    define_shape_methods
  end

  class DeleteFirewallPolicyV2Request
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the Next Generation policy.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_policy_v2_arn : ::String, "FirewallPolicyV2Arn"

    # The descriptive name of the Next Generation policy. You can't change
    # the name of a firewall policy after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_policy_v2_name : ::String, "FirewallPolicyV2Name"

    define_shape_methods
  end

  class DeleteFirewallPolicyV2Response
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The high-level properties of the Next Generation policy that you asked
    # to delete.
    member firewall_policy_v2_response : AWS::NetworkFirewall::FirewallPolicyV2Response, "FirewallPolicyV2Response", required: true

    define_shape_methods
  end

  class DeleteFirewallRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The type of firewall that the request targets. Network Firewall
    # supports the following firewall types:
    #
    # - `IGW_FIREWALL` - An internet gateway firewall, which Amazon Web
    #   Services Network Security Manager creates and manages for a VPC.
    # - `FIREWALL` - A standard Network Firewall firewall.
    #
    # If you specify the firewall ARN, the type must match the resource type
    # in the ARN. If you specify only the firewall name, Network Firewall
    # uses this value to identify the firewall. If you don't specify a type,
    # the default is `FIREWALL`.
    member firewall_type : (AWS::NetworkFirewall::FirewallType | ::String), "FirewallType", converter: AWS::NetworkFirewall::Converters::FirewallType

    # Specifies whether to delete the NAT gateways that Network Firewall
    # created for a proxy mode firewall when you delete the firewall. You
    # can choose from the following values:
    #
    # - `FALSE` - Network Firewall detaches the NAT gateways from the
    #   firewall and keeps them. This is the default.
    # - `TRUE` - Network Firewall also deletes the NAT gateways. The
    #   firewall status stays `DELETING` until they're deleted. You need
    #   permission to call the Amazon EC2 `DeleteNatGateway` action.
    #
    # You can't specify `TRUE` for a firewall that isn't a proxy mode
    # firewall.
    member delete_associated_nat_gateways : ::Bool, "DeleteAssociatedNatGateways"

    define_shape_methods
  end

  class DeleteFirewallResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member firewall : AWS::NetworkFirewall::Firewall, "Firewall"

    member firewall_status : AWS::NetworkFirewall::FirewallStatus, "FirewallStatus"

    define_shape_methods
  end

  class DeleteNetworkFirewallTransitGatewayAttachmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Required. The unique identifier of the transit gateway attachment to
    # delete.
    member transit_gateway_attachment_id : ::String, "TransitGatewayAttachmentId", required: true

    define_shape_methods
  end

  class DeleteNetworkFirewallTransitGatewayAttachmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the transit gateway attachment that was deleted.
    member transit_gateway_attachment_id : ::String, "TransitGatewayAttachmentId", required: true

    # **Required.**
    # The current status of the transit gateway attachment deletion process.
    #
    # Valid values are:
    #
    # - `CREATING` - The attachment is being created
    # - `DELETING` - The attachment is being deleted
    # - `DELETED` - The attachment has been deleted
    # - `FAILED` - The attachment creation has failed and cannot be
    #   recovered
    # - `ERROR` - The attachment is in an error state that might be
    #   recoverable
    # - `READY` - The attachment is active and processing traffic
    # - `PENDING_ACCEPTANCE` - The attachment is waiting to be accepted
    # - `REJECTING` - The attachment is in the process of being rejected
    # - `REJECTED` - The attachment has been rejected
    member transit_gateway_attachment_status : (AWS::NetworkFirewall::TransitGatewayAttachmentStatus | ::String), "TransitGatewayAttachmentStatus", converter: AWS::NetworkFirewall::Converters::TransitGatewayAttachmentStatus, required: true

    define_shape_methods
  end

  class DeleteProxyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The NAT Gateway the proxy is attached to.
    member nat_gateway_id : ::String, "NatGatewayId", required: true

    # The descriptive name of the proxy. You can't change the name of a
    # proxy after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member proxy_name : ::String, "ProxyName"

    # The Amazon Resource Name (ARN) of a proxy.
    #
    # You must specify the ARN or the name, and you can specify both.
    member proxy_arn : ::String, "ProxyArn"

    define_shape_methods
  end

  class DeleteProxyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The NAT Gateway the Proxy was attached to.
    member nat_gateway_id : ::String, "NatGatewayId"

    # The descriptive name of the proxy. You can't change the name of a
    # proxy after you create it.
    member proxy_name : ::String, "ProxyName"

    # The Amazon Resource Name (ARN) of a proxy.
    member proxy_arn : ::String, "ProxyArn"

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule group or firewall policy
    # whose resource policy you want to delete.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteRuleGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the rule group. You can't change the name of a
    # rule group after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member rule_group_name : ::String, "RuleGroupName"

    # The Amazon Resource Name (ARN) of the rule group.
    #
    # You must specify the ARN or the name, and you can specify both.
    member rule_group_arn : ::String, "RuleGroupArn"

    # Indicates the type of the rule group. Valid values are:
    #
    # - `STATELESS` - Stateless rules, for use in a Classic Network Firewall
    #   policy.
    # - `STATEFUL` - Stateful rules, for use in a Classic Network Firewall
    #   policy.
    # - `FIREWALL` - Firewall engine rules, for use in a Next Generation
    #   policy.
    # - `IPS` - IPS engine rules, for use in a Next Generation policy.
    #
    # **Note:**
    #
    # This setting is required for requests that do not include the
    # `RuleGroupARN`.
    member type_ : (AWS::NetworkFirewall::RuleGroupType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::RuleGroupType

    define_shape_methods
  end

  class DeleteRuleGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The high-level properties of a rule group. This, along with the
    # RuleGroup, define the rule group. You can retrieve all objects for a
    # rule group by calling DescribeRuleGroup.
    member rule_group_response : AWS::NetworkFirewall::RuleGroupResponse, "RuleGroupResponse", required: true

    define_shape_methods
  end

  class DeleteTLSInspectionConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the TLS inspection configuration.
    #
    # You must specify the ARN or the name, and you can specify both.
    member tls_inspection_configuration_arn : ::String, "TLSInspectionConfigurationArn"

    # The descriptive name of the TLS inspection configuration. You can't
    # change the name of a TLS inspection configuration after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member tls_inspection_configuration_name : ::String, "TLSInspectionConfigurationName"

    define_shape_methods
  end

  class DeleteTLSInspectionConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The high-level properties of a TLS inspection configuration. This,
    # along with the TLSInspectionConfiguration, define the TLS inspection
    # configuration. You can retrieve all objects for a TLS inspection
    # configuration by calling DescribeTLSInspectionConfiguration.
    member tls_inspection_configuration_response : AWS::NetworkFirewall::TLSInspectionConfigurationResponse, "TLSInspectionConfigurationResponse", required: true

    define_shape_methods
  end

  class DeleteVpcEndpointAssociationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of a VPC endpoint association.
    member vpc_endpoint_association_arn : ::String, "VpcEndpointAssociationArn", required: true

    define_shape_methods
  end

  class DeleteVpcEndpointAssociationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The configuration settings for the VPC endpoint association. These
    # settings include the firewall and the VPC and subnet to use for the
    # firewall endpoint.
    member vpc_endpoint_association : AWS::NetworkFirewall::VpcEndpointAssociation, "VpcEndpointAssociation"

    # Detailed information about the current status of a
    # VpcEndpointAssociation. You can retrieve this by calling
    # DescribeVpcEndpointAssociation and providing the VPC endpoint
    # association ARN.
    member vpc_endpoint_association_status : AWS::NetworkFirewall::VpcEndpointAssociationStatus, "VpcEndpointAssociationStatus"

    define_shape_methods
  end

  class DescribeContainerAssociationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the container association.
    #
    # You must specify the ARN or the name, and you can specify both.
    member container_association_name : ::String, "ContainerAssociationName"

    # The Amazon Resource Name (ARN) of the container association.
    #
    # You must specify the ARN or the name, and you can specify both.
    member container_association_arn : ::String, "ContainerAssociationArn"

    define_shape_methods
  end

  class DescribeContainerAssociationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the container association.
    member container_association_name : ::String, "ContainerAssociationName"

    # The Amazon Resource Name (ARN) of the container association.
    member container_association_arn : ::String, "ContainerAssociationArn"

    # A description of the container association.
    member description : ::String, "Description"

    # The container type. Valid values:
    #
    # - `ECS` - Amazon Elastic Container Service
    # - `EKS` - Amazon Elastic Kubernetes Service
    member type_ : (AWS::NetworkFirewall::ContainerMonitoringType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::ContainerMonitoringType

    # The monitoring configurations for the container association.
    member container_monitoring_configurations : ::Array(AWS::NetworkFirewall::ContainerMonitoringConfiguration), "ContainerMonitoringConfigurations"

    # The current status of the container association.
    member status : (AWS::NetworkFirewall::ContainerAssociationStatus | ::String), "Status", converter: AWS::NetworkFirewall::Converters::ContainerAssociationStatus

    # The number of CIDR blocks resolved from the monitored containers.
    member resolved_cidr_count : ::Int32, "ResolvedCidrCount"

    # The most recent time that Network Firewall updated the container
    # association.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the container association. The token
    # marks the state of the container association resource at the time of
    # the request.
    #
    # To make changes to the container association, you provide the token in
    # your request. Network Firewall uses the token to ensure that the
    # container association hasn't changed since you last retrieved it. If
    # it has changed, the operation fails with an `InvalidTokenException`.
    # If this happens, retrieve the container association again to get a
    # current copy of it with a current token. Reapply your changes as
    # needed, then try the operation again using the new token.
    member update_token : ::String, "UpdateToken"

    define_shape_methods
  end

  class DescribeFirewallMetadataRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    define_shape_methods
  end

  class DescribeFirewallMetadataResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The Amazon Resource Name (ARN) of the firewall policy.
    member firewall_policy_arn : ::String, "FirewallPolicyArn"

    # A description of the firewall.
    member description : ::String, "Description"

    # The readiness of the configured firewall to handle network traffic
    # across all of the Availability Zones where you have it configured.
    # This setting is `READY` only when the `ConfigurationSyncStateSummary`
    # value is `IN_SYNC` and the `Attachment` `Status` values for all of the
    # configured subnets are `READY`.
    #
    # For an internet gateway firewall, this setting is `STANDBY` while no
    # Availability Zone in the VPC has resources that need the firewall.
    # Network Firewall provisions the firewall in an Availability Zone when
    # the first resource is launched there.
    member status : (AWS::NetworkFirewall::FirewallStatusValue | ::String), "Status", converter: AWS::NetworkFirewall::Converters::FirewallStatusValue

    # The Availability Zones that the firewall currently supports. This
    # includes all Availability Zones for which the firewall has a subnet
    # defined.
    member supported_availability_zones : ::Hash(::String, AWS::NetworkFirewall::AvailabilityZoneMetadata), "SupportedAvailabilityZones"

    # The unique identifier of the transit gateway attachment associated
    # with this firewall. This field is only present for transit
    # gateway-attached firewalls.
    member transit_gateway_attachment_id : ::String, "TransitGatewayAttachmentId"

    define_shape_methods
  end

  class DescribeFirewallPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the firewall policy. You can't change the name
    # of a firewall policy after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_policy_name : ::String, "FirewallPolicyName"

    # The Amazon Resource Name (ARN) of the firewall policy.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_policy_arn : ::String, "FirewallPolicyArn"

    define_shape_methods
  end

  class DescribeFirewallPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the firewall policy. The token marks the
    # state of the policy resource at the time of the request.
    #
    # To make changes to the policy, you provide the token in your request.
    # Network Firewall uses the token to ensure that the policy hasn't
    # changed since you last retrieved it. If it has changed, the operation
    # fails with an `InvalidTokenException`. If this happens, retrieve the
    # firewall policy again to get a current copy of it with current token.
    # Reapply your changes as needed, then try the operation again using the
    # new token.
    member update_token : ::String, "UpdateToken", required: true

    # **Required.**
    # The high-level properties of a firewall policy. This, along with the
    # FirewallPolicy, define the policy. You can retrieve all objects for a
    # firewall policy by calling DescribeFirewallPolicy.
    member firewall_policy_response : AWS::NetworkFirewall::FirewallPolicyResponse, "FirewallPolicyResponse", required: true

    # The policy for the specified firewall policy.
    member firewall_policy : AWS::NetworkFirewall::FirewallPolicy, "FirewallPolicy"

    define_shape_methods
  end

  class DescribeFirewallPolicyV2Request
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the Next Generation policy.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_policy_v2_arn : ::String, "FirewallPolicyV2Arn"

    # The descriptive name of the Next Generation policy. You can't change
    # the name of a firewall policy after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_policy_v2_name : ::String, "FirewallPolicyV2Name"

    # The format in which to return the rules of any firewall engine rule
    # groups that are embedded in the policy. Specify `FIREWALL_RULES` for
    # structured `FirewallRule` objects or `RULES_STRING` for a
    # Suricata-compatible firewall-mode rule string. If you don't specify a
    # format, Network Firewall returns each embedded rule group in the
    # format you provided it in. Referenced rule groups aren't affected.
    member rule_output_format : (AWS::NetworkFirewall::RuleOutputFormat | ::String), "RuleOutputFormat", converter: AWS::NetworkFirewall::Converters::RuleOutputFormat

    define_shape_methods
  end

  class DescribeFirewallPolicyV2Response
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the firewall policy. The token marks the
    # state of the policy resource at the time of the request.
    #
    # To make changes to the policy, you provide the token in your request.
    # Network Firewall uses the token to ensure that the policy hasn't
    # changed since you last retrieved it. If it has changed, the operation
    # fails with an `InvalidTokenException`. If this happens, retrieve the
    # firewall policy again to get a current copy of it with current token.
    # Reapply your changes as needed, then try the operation again using the
    # new token.
    member update_token : ::String, "UpdateToken", required: true

    # **Required.**
    # The high-level properties of the Next Generation policy. This, along
    # with the FirewallPolicyV2, define the policy.
    member firewall_policy_v2_response : AWS::NetworkFirewall::FirewallPolicyV2Response, "FirewallPolicyV2Response", required: true

    # The rule groups and other settings that define the specified Next
    # Generation policy.
    member firewall_policy_v2 : AWS::NetworkFirewall::FirewallPolicyV2, "FirewallPolicyV2"

    define_shape_methods
  end

  class DescribeFirewallRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The type of firewall that the request targets. Network Firewall
    # supports the following firewall types:
    #
    # - `IGW_FIREWALL` - An internet gateway firewall, which Amazon Web
    #   Services Network Security Manager creates and manages for a VPC.
    # - `FIREWALL` - A standard Network Firewall firewall.
    #
    # If you specify the firewall ARN, the type must match the resource type
    # in the ARN. If you specify only the firewall name, Network Firewall
    # uses this value to identify the firewall. If you don't specify a type,
    # the default is `FIREWALL`.
    member firewall_type : (AWS::NetworkFirewall::FirewallType | ::String), "FirewallType", converter: AWS::NetworkFirewall::Converters::FirewallType

    define_shape_methods
  end

  class DescribeFirewallResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The configuration settings for the firewall. These settings include
    # the firewall policy and the subnets in your VPC to use for the
    # firewall endpoints.
    member firewall : AWS::NetworkFirewall::Firewall, "Firewall"

    # Detailed information about the current status of a Firewall. You can
    # retrieve this for a firewall by calling DescribeFirewall and providing
    # the firewall name and ARN.
    #
    # The firewall status indicates a combined status. It indicates whether
    # all subnets are up-to-date with the latest firewall configurations,
    # which is based on the sync states config values, and also whether all
    # subnets have their endpoints fully enabled, based on their sync states
    # attachment values.
    member firewall_status : AWS::NetworkFirewall::FirewallStatus, "FirewallStatus"

    define_shape_methods
  end

  class DescribeFlowOperationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn", required: true

    # The name of the Availability Zone where the firewall is located. For
    # example, `us-east-2a`.
    #
    # Defines the scope a flow operation. You can use up to 20 filters to
    # configure a single flow operation.
    member availability_zone : ::String, "AvailabilityZone"

    # The ID of the Availability Zone where the firewall is located. For
    # example, `use2-az1`. Availability Zone IDs are the same in every
    # Amazon Web Services account, so use this parameter when you coordinate
    # resources across accounts. Specify either `AvailabilityZone` or
    # `AvailabilityZoneId`, not both. If you specify both, the request
    # fails.
    member availability_zone_id : ::String, "AvailabilityZoneId"

    # The Amazon Resource Name (ARN) of a VPC endpoint association.
    member vpc_endpoint_association_arn : ::String, "VpcEndpointAssociationArn"

    # A unique identifier for the primary endpoint associated with a
    # firewall.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # **Required.**
    # A unique identifier for the flow operation. This ID is returned in the
    # responses to start and list commands. You provide to describe
    # commands.
    member flow_operation_id : ::String, "FlowOperationId", required: true

    define_shape_methods
  end

  class DescribeFlowOperationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The name of the Availability Zone where the firewall is located. For
    # example, `us-east-2a`.
    #
    # Defines the scope a flow operation. You can use up to 20 filters to
    # configure a single flow operation.
    member availability_zone : ::String, "AvailabilityZone"

    # The ID of the Availability Zone where the firewall is located. For
    # example, `use2-az1`.
    member availability_zone_id : ::String, "AvailabilityZoneId"

    # The Amazon Resource Name (ARN) of a VPC endpoint association.
    member vpc_endpoint_association_arn : ::String, "VpcEndpointAssociationArn"

    # A unique identifier for the primary endpoint associated with a
    # firewall.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # A unique identifier for the flow operation. This ID is returned in the
    # responses to start and list commands. You provide to describe
    # commands.
    member flow_operation_id : ::String, "FlowOperationId"

    # Defines the type of `FlowOperation`.
    member flow_operation_type : (AWS::NetworkFirewall::FlowOperationType | ::String), "FlowOperationType", converter: AWS::NetworkFirewall::Converters::FlowOperationType

    # Returns the status of the flow operation. This string is returned in
    # the responses to start, list, and describe commands.
    #
    # If the status is `COMPLETED_WITH_ERRORS`, results may be returned with
    # any number of `Flows` missing from the response. If the status is
    # `FAILED`, `Flows` returned will be empty.
    member flow_operation_status : (AWS::NetworkFirewall::FlowOperationStatus | ::String), "FlowOperationStatus", converter: AWS::NetworkFirewall::Converters::FlowOperationStatus

    # If the asynchronous operation fails, Network Firewall populates this
    # with the reason for the error or failure. Options include `Flow
    # operation error` and `Flow timeout`.
    member status_message : ::String, "StatusMessage"

    # A timestamp indicating when the Suricata engine identified flows
    # impacted by an operation.
    member flow_request_timestamp : ::Time, "FlowRequestTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Returns key information about a flow operation, such as related
    # statuses, unique identifiers, and all filters defined in the
    # operation.
    member flow_operation : AWS::NetworkFirewall::FlowOperation, "FlowOperation"

    define_shape_methods
  end

  class DescribeLoggingConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # The type of firewall that the request targets. Network Firewall
    # supports the following firewall types:
    #
    # - `IGW_FIREWALL` - An internet gateway firewall, which Amazon Web
    #   Services Network Security Manager creates and manages for a VPC.
    # - `FIREWALL` - A standard Network Firewall firewall.
    #
    # If you specify the firewall ARN, the type must match the resource type
    # in the ARN. If you specify only the firewall name, Network Firewall
    # uses this value to identify the firewall. If you don't specify a type,
    # the default is `FIREWALL`.
    member firewall_type : (AWS::NetworkFirewall::FirewallType | ::String), "FirewallType", converter: AWS::NetworkFirewall::Converters::FirewallType

    define_shape_methods
  end

  class DescribeLoggingConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    member logging_configuration : AWS::NetworkFirewall::LoggingConfiguration, "LoggingConfiguration"

    # A boolean that reflects whether or not the firewall monitoring
    # dashboard is enabled on a firewall.
    #
    # Returns `TRUE` when the firewall monitoring dashboard is enabled on
    # the firewall. Returns `FALSE` when the firewall monitoring dashboard
    # is not enabled on the firewall.
    member enable_monitoring_dashboard : ::Bool, "EnableMonitoringDashboard"

    define_shape_methods
  end

  class DescribeProxyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the proxy. You can't change the name of a
    # proxy after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member proxy_name : ::String, "ProxyName"

    # The Amazon Resource Name (ARN) of a proxy.
    #
    # You must specify the ARN or the name, and you can specify both.
    member proxy_arn : ::String, "ProxyArn"

    define_shape_methods
  end

  # Proxy attached to a NAT gateway.
  class DescribeProxyResource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the proxy. You can't change the name of a
    # proxy after you create it.
    member proxy_name : ::String, "ProxyName"

    # The Amazon Resource Name (ARN) of a proxy.
    member proxy_arn : ::String, "ProxyArn"

    # The descriptive name of the proxy configuration. You can't change the
    # name of a proxy configuration after you create it.
    member proxy_configuration_name : ::String, "ProxyConfigurationName"

    # The Amazon Resource Name (ARN) of a proxy configuration.
    member proxy_configuration_arn : ::String, "ProxyConfigurationArn"

    # The NAT Gateway for the proxy.
    member nat_gateway_id : ::String, "NatGatewayId"

    # Current attachment/detachment status of the Proxy.
    member proxy_state : (AWS::NetworkFirewall::ProxyState | ::String), "ProxyState", converter: AWS::NetworkFirewall::Converters::ProxyState

    # Current modification status of the Proxy.
    member proxy_modify_state : (AWS::NetworkFirewall::ProxyModifyState | ::String), "ProxyModifyState", converter: AWS::NetworkFirewall::Converters::ProxyModifyState

    # Listener properties for HTTP and HTTPS traffic.
    member listener_properties : ::Array(AWS::NetworkFirewall::ListenerProperty), "ListenerProperties"

    # TLS decryption on traffic to filter on attributes in the HTTP header.
    member tls_intercept_properties : AWS::NetworkFirewall::TlsInterceptProperties, "TlsInterceptProperties"

    # The service endpoint created in the VPC.
    member vpc_endpoint_service_name : ::String, "VpcEndpointServiceName"

    # The private DNS name of the Proxy.
    member private_dns_name : ::String, "PrivateDNSName"

    # Time the Proxy was created.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter

    # Time the Proxy was deleted.
    member delete_time : ::Time, "DeleteTime", converter: AWS::JSON::EpochSecondsConverter

    # Time the Proxy was updated.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # Failure code for cases when the Proxy fails to attach or update.
    member failure_code : ::String, "FailureCode"

    # Failure message for cases when the Proxy fails to attach or update.
    member failure_message : ::String, "FailureMessage"

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    define_shape_methods
  end

  class DescribeProxyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Proxy attached to a NAT gateway.
    member proxy : AWS::NetworkFirewall::DescribeProxyResource, "Proxy"

    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the proxy. The token marks the state of
    # the proxy resource at the time of the request.
    #
    # To make changes to the proxy, you provide the token in your request.
    # Network Firewall uses the token to ensure that the proxy hasn't
    # changed since you last retrieved it. If it has changed, the operation
    # fails with an `InvalidTokenException`. If this happens, retrieve the
    # proxy again to get a current copy of it with a current token. Reapply
    # your changes as needed, then try the operation again using the new
    # token.
    member update_token : ::String, "UpdateToken"

    define_shape_methods
  end

  class DescribeResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule group or firewall policy
    # whose resource policy you want to retrieve.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DescribeResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IAM policy for the resource.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class DescribeRuleGroupMetadataRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the rule group. You can't change the name of a
    # rule group after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member rule_group_name : ::String, "RuleGroupName"

    # The descriptive name of the rule group. You can't change the name of a
    # rule group after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member rule_group_arn : ::String, "RuleGroupArn"

    # Indicates the type of the rule group. Valid values are:
    #
    # - `STATELESS` - Stateless rules, for use in a Classic Network Firewall
    #   policy.
    # - `STATEFUL` - Stateful rules, for use in a Classic Network Firewall
    #   policy.
    # - `FIREWALL` - Firewall engine rules, for use in a Next Generation
    #   policy.
    # - `IPS` - IPS engine rules, for use in a Next Generation policy.
    #
    # **Note:**
    #
    # This setting is required for requests that do not include the
    # `RuleGroupARN`.
    member type_ : (AWS::NetworkFirewall::RuleGroupType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::RuleGroupType

    define_shape_methods
  end

  class DescribeRuleGroupMetadataResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The descriptive name of the rule group. You can't change the name of a
    # rule group after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member rule_group_arn : ::String, "RuleGroupArn", required: true

    # **Required.**
    # The descriptive name of the rule group. You can't change the name of a
    # rule group after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member rule_group_name : ::String, "RuleGroupName", required: true

    # Returns the metadata objects for the specified rule group.
    member description : ::String, "Description"

    # Indicates the type of the rule group. Valid values are:
    #
    # - `STATELESS` - Stateless rules, for use in a Classic Network Firewall
    #   policy.
    # - `STATEFUL` - Stateful rules, for use in a Classic Network Firewall
    #   policy.
    # - `FIREWALL` - Firewall engine rules, for use in a Next Generation
    #   policy.
    # - `IPS` - IPS engine rules, for use in a Next Generation policy.
    #
    # **Note:**
    #
    # This setting is required for requests that do not include the
    # `RuleGroupARN`.
    member type_ : (AWS::NetworkFirewall::RuleGroupType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::RuleGroupType

    # The maximum operating resources that this rule group can use. Rule
    # group capacity is fixed at creation. When you update a rule group, you
    # are limited to this capacity. When you reference a rule group from a
    # firewall policy, Network Firewall reserves this capacity for the rule
    # group.
    #
    # You can retrieve the capacity that would be required for a rule group
    # before you create the rule group by calling CreateRuleGroup with
    # `DryRun` set to `TRUE`.
    member capacity : ::Int32, "Capacity"

    member stateful_rule_options : AWS::NetworkFirewall::StatefulRuleOptions, "StatefulRuleOptions"

    # A timestamp indicating when the rule group was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the Amazon Web Services Marketplace vendor that provides
    # this rule group.
    member vendor_name : ::String, "VendorName"

    # The unique identifier for the product listing associated with this
    # rule group.
    member product_id : ::String, "ProductId"

    # The display name of the product listing for this rule group.
    member listing_name : ::String, "ListingName"

    define_shape_methods
  end

  class DescribeRuleGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the rule group. You can't change the name of a
    # rule group after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member rule_group_name : ::String, "RuleGroupName"

    # The Amazon Resource Name (ARN) of the rule group.
    #
    # You must specify the ARN or the name, and you can specify both.
    member rule_group_arn : ::String, "RuleGroupArn"

    # Indicates the type of the rule group. Valid values are:
    #
    # - `STATELESS` - Stateless rules, for use in a Classic Network Firewall
    #   policy.
    # - `STATEFUL` - Stateful rules, for use in a Classic Network Firewall
    #   policy.
    # - `FIREWALL` - Firewall engine rules, for use in a Next Generation
    #   policy.
    # - `IPS` - IPS engine rules, for use in a Next Generation policy.
    #
    # **Note:**
    #
    # This setting is required for requests that do not include the
    # `RuleGroupARN`.
    member type_ : (AWS::NetworkFirewall::RuleGroupType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::RuleGroupType

    # Indicates whether you want Network Firewall to analyze the stateless
    # rules in the rule group for rule behavior such as asymmetric routing.
    # If set to `TRUE`, Network Firewall runs the analysis.
    member analyze_rule_group : ::Bool, "AnalyzeRuleGroup"

    # For a firewall engine rule group, the format in which to return the
    # rules. Specify one of the following values:
    #
    # - `FIREWALL_RULES` - Returns the rules as structured `FirewallRule`
    #   objects.
    # - `RULES_STRING` - Returns the rules as a Suricata-compatible
    #   firewall-mode rule string.
    #
    # If you don't specify a format, Network Firewall returns the rules in
    # the format you provided them in. This setting applies only to
    # `FIREWALL` and `IPS` rule groups; IPS engine rule groups support only
    # `RULES_STRING`.
    member rule_output_format : (AWS::NetworkFirewall::RuleOutputFormat | ::String), "RuleOutputFormat", converter: AWS::NetworkFirewall::Converters::RuleOutputFormat

    define_shape_methods
  end

  class DescribeRuleGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the rule group. The token marks the state
    # of the rule group resource at the time of the request.
    #
    # To make changes to the rule group, you provide the token in your
    # request. Network Firewall uses the token to ensure that the rule group
    # hasn't changed since you last retrieved it. If it has changed, the
    # operation fails with an `InvalidTokenException`. If this happens,
    # retrieve the rule group again to get a current copy of it with a
    # current token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken", required: true

    # **Required.**
    # The high-level properties of a rule group. This, along with the
    # RuleGroup, define the rule group. You can retrieve all objects for a
    # rule group by calling DescribeRuleGroup.
    member rule_group_response : AWS::NetworkFirewall::RuleGroupResponse, "RuleGroupResponse", required: true

    # The object that defines the rules in a rule group. This, along with
    # RuleGroupResponse, define the rule group. You can retrieve all objects
    # for a rule group by calling DescribeRuleGroup.
    #
    # Network Firewall uses a rule group to inspect and control network
    # traffic. You define stateless rule groups to inspect individual
    # packets and you define stateful rule groups to inspect packets in the
    # context of their traffic flow.
    #
    # To use a rule group, you include it by reference in an Network
    # Firewall firewall policy, then you use the policy in a firewall. You
    # can reference a rule group from more than one firewall policy, and you
    # can use a firewall policy in more than one firewall.
    member rule_group : AWS::NetworkFirewall::RuleGroup, "RuleGroup"

    # The object that defines the rules in a firewall engine rule group, for
    # use in a Next Generation policy.
    member firewall_rule_group : AWS::NetworkFirewall::FirewallRuleGroup, "FirewallRuleGroup"

    # The object that defines the rules in an IPS engine rule group, for use
    # in a Next Generation policy.
    member ips_rule_group : AWS::NetworkFirewall::IpsRuleGroup, "IpsRuleGroup"

    define_shape_methods
  end

  class DescribeRuleGroupSummaryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the rule group. You can't change the name of a
    # rule group after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member rule_group_name : ::String, "RuleGroupName"

    # Required. The Amazon Resource Name (ARN) of the rule group.
    #
    # You must specify the ARN or the name, and you can specify both.
    member rule_group_arn : ::String, "RuleGroupArn"

    # The type of rule group you want a summary for. This is a required
    # field.
    #
    # Valid value: `STATEFUL`
    #
    # Note that `STATELESS` exists but is not currently supported. If you
    # provide `STATELESS`, an exception is returned.
    member type_ : (AWS::NetworkFirewall::RuleGroupType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::RuleGroupType

    define_shape_methods
  end

  class DescribeRuleGroupSummaryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The descriptive name of the rule group. You can't change the name of a
    # rule group after you create it.
    member rule_group_name : ::String, "RuleGroupName", required: true

    # A description of the rule group.
    member description : ::String, "Description"

    # A complex type that contains rule information based on the rule
    # group's configured summary settings. The content varies depending on
    # the fields that you specified to extract in your SummaryConfiguration.
    # When you haven't configured any summary settings, this returns an
    # empty array. The response might include:
    #
    # - Rule identifiers
    # - Rule descriptions
    # - Any metadata fields that you specified in your SummaryConfiguration
    member summary : AWS::NetworkFirewall::Summary, "Summary"

    define_shape_methods
  end

  class DescribeTLSInspectionConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the TLS inspection configuration.
    #
    # You must specify the ARN or the name, and you can specify both.
    member tls_inspection_configuration_arn : ::String, "TLSInspectionConfigurationArn"

    # The descriptive name of the TLS inspection configuration. You can't
    # change the name of a TLS inspection configuration after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member tls_inspection_configuration_name : ::String, "TLSInspectionConfigurationName"

    define_shape_methods
  end

  class DescribeTLSInspectionConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the TLS inspection configuration. The
    # token marks the state of the TLS inspection configuration resource at
    # the time of the request.
    #
    # To make changes to the TLS inspection configuration, you provide the
    # token in your request. Network Firewall uses the token to ensure that
    # the TLS inspection configuration hasn't changed since you last
    # retrieved it. If it has changed, the operation fails with an
    # `InvalidTokenException`. If this happens, retrieve the TLS inspection
    # configuration again to get a current copy of it with a current token.
    # Reapply your changes as needed, then try the operation again using the
    # new token.
    member update_token : ::String, "UpdateToken", required: true

    # **Required.**
    # The high-level properties of a TLS inspection configuration. This,
    # along with the TLSInspectionConfiguration, define the TLS inspection
    # configuration. You can retrieve all objects for a TLS inspection
    # configuration by calling DescribeTLSInspectionConfiguration.
    member tls_inspection_configuration_response : AWS::NetworkFirewall::TLSInspectionConfigurationResponse, "TLSInspectionConfigurationResponse", required: true

    # The object that defines a TLS inspection configuration. This, along
    # with TLSInspectionConfigurationResponse, define the TLS inspection
    # configuration. You can retrieve all objects for a TLS inspection
    # configuration by calling DescribeTLSInspectionConfiguration.
    #
    # Network Firewall uses a TLS inspection configuration to decrypt
    # traffic. Network Firewall re-encrypts the traffic before sending it to
    # its destination.
    #
    # To use a TLS inspection configuration, you add it to a new Network
    # Firewall firewall policy, then you apply the firewall policy to a
    # firewall. Network Firewall acts as a proxy service to decrypt and
    # inspect the traffic traveling through your firewalls. You can
    # reference a TLS inspection configuration from more than one firewall
    # policy, and you can use a firewall policy in more than one firewall.
    # For more information about using TLS inspection configurations, see
    # [Inspecting SSL/TLS traffic with TLS inspection
    # configurations](https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection.html)
    # in the *Network Firewall Developer Guide*.
    member tls_inspection_configuration : AWS::NetworkFirewall::TLSInspectionConfiguration, "TLSInspectionConfiguration"

    define_shape_methods
  end

  class DescribeVpcEndpointAssociationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of a VPC endpoint association.
    member vpc_endpoint_association_arn : ::String, "VpcEndpointAssociationArn", required: true

    define_shape_methods
  end

  class DescribeVpcEndpointAssociationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The configuration settings for the VPC endpoint association. These
    # settings include the firewall and the VPC and subnet to use for the
    # firewall endpoint.
    member vpc_endpoint_association : AWS::NetworkFirewall::VpcEndpointAssociation, "VpcEndpointAssociation"

    # Detailed information about the current status of a
    # VpcEndpointAssociation. You can retrieve this by calling
    # DescribeVpcEndpointAssociation and providing the VPC endpoint
    # association ARN.
    member vpc_endpoint_association_status : AWS::NetworkFirewall::VpcEndpointAssociationStatus, "VpcEndpointAssociationStatus"

    define_shape_methods
  end

  # The value to use in an Amazon CloudWatch custom metric dimension. This
  # is used in the `PublishMetrics` CustomAction. A CloudWatch custom metric
  # dimension is a name/value pair that's part of the identity of a metric.
  #
  # Network Firewall sets the dimension name to `CustomAction` and you
  # provide the dimension value.
  #
  # For more information about CloudWatch custom metric dimensions, see
  # [Publishing Custom
  # Metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/publishingMetrics.html#usingDimensions)
  # in the [Amazon CloudWatch User
  # Guide](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/WhatIsCloudWatch.html).
  class Dimension
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The value to use in the custom metric dimension.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class DisassociateAvailabilityZonesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # **Required.**
    # Required. The Availability Zones to remove from the firewall's
    # configuration.
    member availability_zone_mappings : ::Array(AWS::NetworkFirewall::AvailabilityZoneMapping), "AvailabilityZoneMappings", required: true

    # The type of firewall that the request targets. Network Firewall
    # supports the following firewall types:
    #
    # - `IGW_FIREWALL` - An internet gateway firewall, which Amazon Web
    #   Services Network Security Manager creates and manages for a VPC.
    # - `FIREWALL` - A standard Network Firewall firewall.
    #
    # If you specify the firewall ARN, the type must match the resource type
    # in the ARN. If you specify only the firewall name, Network Firewall
    # uses this value to identify the firewall. If you don't specify a type,
    # the default is `FIREWALL`.
    member firewall_type : (AWS::NetworkFirewall::FirewallType | ::String), "FirewallType", converter: AWS::NetworkFirewall::Converters::FirewallType

    define_shape_methods
  end

  class DisassociateAvailabilityZonesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    # The remaining Availability Zones where the firewall has endpoints
    # after the disassociation.
    member availability_zone_mappings : ::Array(AWS::NetworkFirewall::AvailabilityZoneMapping), "AvailabilityZoneMappings"

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    define_shape_methods
  end

  class DisassociateSubnetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # **Required.**
    # The unique identifiers for the subnets that you want to disassociate.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    define_shape_methods
  end

  class DisassociateSubnetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    # The IDs of the subnets that are associated with the firewall.
    member subnet_mappings : ::Array(AWS::NetworkFirewall::SubnetMapping), "SubnetMappings"

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    define_shape_methods
  end

  # The domains that a ServerCertificateScope matches for SSL/TLS inspection
  # on a proxy mode firewall.
  class DomainMatch
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The domains to match. You can specify an exact domain, such as
    # `example.com`, or a domain with a single leading wildcard label, such
    # as `*.example.com`. You can specify from 1 to 50 domains, and each
    # domain can be up to 255 characters long.
    member domains : ::Array(::String), "Domains", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::EnabledAnalysisType, EnabledAnalysisType,
    {TlsSni, "TLS_SNI", ""},
    {HttpHost, "HTTP_HOST", ""},
  )

  # A complex type that contains optional Amazon Web Services Key Management
  # Service (KMS) encryption settings for your Network Firewall resources.
  # Your data is encrypted by default with an Amazon Web Services owned key
  # that Amazon Web Services owns and manages for you. You can use either
  # the Amazon Web Services owned key, or provide your own customer managed
  # key. To learn more about KMS encryption of your Network Firewall
  # resources, see [Encryption at rest with Amazon Web Services Key
  # Managment
  # Service](https://docs.aws.amazon.com/kms/latest/developerguide/kms-encryption-at-rest.html)
  # in the *Network Firewall Developer Guide*.
  class EncryptionConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of Amazon Web Services KMS key to use for encryption of your
    # Network Firewall resources.
    member type_ : (AWS::NetworkFirewall::EncryptionType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::EncryptionType, required: true

    # The ID of the Amazon Web Services Key Management Service (KMS)
    # customer managed key. You can use any of the key identifiers that KMS
    # supports, unless you're using a key that's managed by another account.
    # If you're using a key managed by another account, then specify the key
    # ARN. For more information, see [Key
    # ID](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id)
    # in the *Amazon Web Services KMS Developer Guide*.
    member key_id : ::String, "KeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::EncryptionType, EncryptionType,
    {CustomerKms, "CUSTOMER_KMS", ""},
    {AwsOwnedKmsKey, "AWS_OWNED_KMS_KEY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::EnforcementMode, EnforcementMode,
    {PolicyControlled, "POLICY_CONTROLLED", ""},
  )

  # A firewall defines the behavior of a firewall, the main VPC where the
  # firewall is used, the Availability Zones where the firewall can be used,
  # and one subnet to use for a firewall endpoint within each of the
  # Availability Zones. The Availability Zones are defined implicitly in the
  # subnet specifications.
  #
  # In addition to the firewall endpoints that you define in this `Firewall`
  # specification, you can create firewall endpoints in
  # `VpcEndpointAssociation` resources for any VPC, in any Availability Zone
  # where the firewall is already in use.
  #
  # The status of the firewall, for example whether it's ready to filter
  # network traffic, is provided in the corresponding FirewallStatus. You
  # can retrieve both the firewall and firewall status by calling
  # DescribeFirewall.
  class Firewall
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the firewall policy.
    #
    # The relationship of firewall to firewall policy is many to one. Each
    # firewall requires one firewall policy association, and you can use the
    # same firewall policy for multiple firewalls.
    member firewall_policy_arn : ::String, "FirewallPolicyArn", required: true

    # **Required.**
    # The unique identifier of the VPC where the firewall is in use.
    member vpc_id : ::String, "VpcId", required: true

    # **Required.**
    # The primary public subnets that Network Firewall is using for the
    # firewall. Network Firewall creates a firewall endpoint in each subnet.
    # Create a subnet mapping for each Availability Zone where you want to
    # use the firewall.
    #
    # These subnets are all defined for a single, primary VPC, and each must
    # belong to a different Availability Zone. Each of these subnets
    # establishes the availability of the firewall in its Availability Zone.
    #
    # In addition to these subnets, you can define other endpoints for the
    # firewall in `VpcEndpointAssociation` resources. You can define these
    # additional endpoints for any VPC, and for any of the Availability
    # Zones where the firewall resource already has a subnet mapping. VPC
    # endpoint associations give you the ability to protect multiple VPCs
    # using a single firewall, and to define multiple firewall endpoints for
    # a VPC in a single Availability Zone.
    member subnet_mappings : ::Array(AWS::NetworkFirewall::SubnetMapping), "SubnetMappings", required: true

    # **Required.**
    # The unique identifier for the firewall.
    member firewall_id : ::String, "FirewallId", required: true

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # A flag indicating whether it is possible to delete the firewall. A
    # setting of `TRUE` indicates that the firewall is protected against
    # deletion. Use this setting to protect against accidentally deleting a
    # firewall that is in use. When you create a firewall, the operation
    # initializes this flag to `TRUE`.
    member delete_protection : ::Bool, "DeleteProtection", default: false

    # A setting indicating whether the firewall is protected against changes
    # to the subnet associations. Use this setting to protect against
    # accidentally modifying the subnet associations for a firewall that is
    # in use. When you create a firewall, the operation initializes this
    # setting to `TRUE`.
    member subnet_change_protection : ::Bool, "SubnetChangeProtection", default: false

    # A setting indicating whether the firewall is protected against a
    # change to the firewall policy association. Use this setting to protect
    # against accidentally modifying the firewall policy for a firewall that
    # is in use. When you create a firewall, the operation initializes this
    # setting to `TRUE`.
    member firewall_policy_change_protection : ::Bool, "FirewallPolicyChangeProtection", default: false

    # A description of the firewall.
    member description : ::String, "Description"

    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    # A complex type that contains the Amazon Web Services KMS encryption
    # configuration settings for your firewall.
    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    # The number of `VpcEndpointAssociation` resources that use this
    # firewall.
    member number_of_associations : ::Int32, "NumberOfAssociations"

    # An optional setting indicating the specific traffic analysis types to
    # enable on the firewall.
    member enabled_analysis_types : ::Array((AWS::NetworkFirewall::EnabledAnalysisType | ::String)), "EnabledAnalysisTypes", converter: ::JSON::ArrayConverter(AWS::NetworkFirewall::Converters::EnabledAnalysisType)

    # The unique identifier of the transit gateway associated with this
    # firewall. This field is only present for transit gateway-attached
    # firewalls.
    member transit_gateway_id : ::String, "TransitGatewayId"

    # The Amazon Web Services account ID that owns the transit gateway. This
    # may be different from the firewall owner's account ID when using a
    # shared transit gateway.
    member transit_gateway_owner_account_id : ::String, "TransitGatewayOwnerAccountId"

    # The Availability Zones where the firewall endpoints are created for a
    # transit gateway-attached firewall. Each mapping specifies an
    # Availability Zone where the firewall processes traffic.
    member availability_zone_mappings : ::Array(AWS::NetworkFirewall::AvailabilityZoneMapping), "AvailabilityZoneMappings"

    # A setting indicating whether the firewall is protected against changes
    # to its Availability Zone configuration. When set to `TRUE`, you must
    # first disable this protection before adding or removing Availability
    # Zones.
    member availability_zone_change_protection : ::Bool, "AvailabilityZoneChangeProtection", default: false

    # Contains the settings that configure an internet gateway firewall,
    # which Amazon Web Services Network Security Manager creates and manages
    # for a VPC. Network Firewall returns this setting only for an internet
    # gateway firewall. For a standard firewall, this setting isn't present.
    member igw_firewall_configuration : AWS::NetworkFirewall::IgwFirewallConfiguration, "IgwFirewallConfiguration"

    # The NAT gateways that you specified for Network Firewall to create for
    # a proxy mode firewall. To get the IDs and status of the NAT gateways
    # that are attached to the firewall, see `NatGatewayAttachments` in the
    # firewall's `SyncStates`.
    member nat_gateway_create_mappings : ::Array(AWS::NetworkFirewall::NatGatewayCreateMapping), "NatGatewayCreateMappings"

    # The proxy settings of a proxy mode firewall: its listeners and, if you
    # specified them, your own `CertificateArn` and `DomainName`.
    member proxy_settings : AWS::NetworkFirewall::ProxySettings, "ProxySettings"

    # The VPC and subnets for the endpoints of a proxy mode firewall.
    member vpc_endpoint : AWS::NetworkFirewall::VpcEndpoint, "VpcEndpoint"

    # The unique identifier of the context store that the firewall uses to
    # resolve context sets in its rule groups. Network Firewall discovers
    # the context store from the transit gateway association in Network
    # Manager. This field is only present for transit gateway-attached
    # firewalls whose transit gateway is associated with a context store.
    member context_store_id : ::String, "ContextStoreId"

    # The Amazon Web Services account ID that owns the context store. This
    # may be different from the firewall owner's account ID.
    member context_store_owner_account_id : ::String, "ContextStoreOwnerAccountId"

    # How a proxy mode firewall handles traffic that isn't sent to its proxy
    # listener. `NAT_ALL` sends this traffic out through the firewall's NAT
    # gateway after inspection. `NAT_NONE` returns it to the firewall
    # endpoint without address translation.
    member transparent_filtering_nat_scope : (AWS::NetworkFirewall::TransparentFilteringNatScope | ::String), "TransparentFilteringNatScope", converter: AWS::NetworkFirewall::Converters::TransparentFilteringNatScope

    define_shape_methods
  end

  # High-level information about a firewall, returned by operations like
  # create and describe. You can use the information provided in the
  # metadata to retrieve and manage a firewall.
  class FirewallMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The unique identifier of the transit gateway attachment associated
    # with this firewall. This field is only present for transit
    # gateway-attached firewalls.
    member transit_gateway_attachment_id : ::String, "TransitGatewayAttachmentId"

    define_shape_methods
  end

  # The firewall policy defines the behavior of a firewall using a
  # collection of stateless and stateful rule groups and other settings. You
  # can use one firewall policy for multiple firewalls.
  #
  # This, along with FirewallPolicyResponse, define the policy. You can
  # retrieve all objects for a firewall policy by calling
  # DescribeFirewallPolicy.
  class FirewallPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The actions to take on a packet if it doesn't match any of the
    # stateless rules in the policy. If you want non-matching packets to be
    # forwarded for stateful inspection, specify `aws:forward_to_sfe`.
    #
    # You must specify one of the standard actions: `aws:pass`, `aws:drop`,
    # or `aws:forward_to_sfe`. In addition, you can specify custom actions
    # that are compatible with your standard section choice.
    #
    # For example, you could specify `["aws:pass"]` or you could specify
    # `["aws:pass", “customActionName”]`. For information about
    # compatibility, see the custom action descriptions under CustomAction.
    member stateless_default_actions : ::Array(::String), "StatelessDefaultActions", required: true

    # **Required.**
    # The actions to take on a fragmented UDP packet if it doesn't match any
    # of the stateless rules in the policy. Network Firewall only manages
    # UDP packet fragments and silently drops packet fragments for other
    # protocols. If you want non-matching fragmented UDP packets to be
    # forwarded for stateful inspection, specify `aws:forward_to_sfe`.
    #
    # You must specify one of the standard actions: `aws:pass`, `aws:drop`,
    # or `aws:forward_to_sfe`. In addition, you can specify custom actions
    # that are compatible with your standard section choice.
    #
    # For example, you could specify `["aws:pass"]` or you could specify
    # `["aws:pass", “customActionName”]`. For information about
    # compatibility, see the custom action descriptions under CustomAction.
    member stateless_fragment_default_actions : ::Array(::String), "StatelessFragmentDefaultActions", required: true

    # References to the stateless rule groups that are used in the policy.
    # These define the matching criteria in stateless rules.
    member stateless_rule_group_references : ::Array(AWS::NetworkFirewall::StatelessRuleGroupReference), "StatelessRuleGroupReferences"

    # The custom action definitions that are available for use in the
    # firewall policy's `StatelessDefaultActions` setting. You name each
    # custom action that you define, and then you can use it by name in your
    # default actions specifications.
    member stateless_custom_actions : ::Array(AWS::NetworkFirewall::CustomAction), "StatelessCustomActions"

    # References to the stateful rule groups that are used in the policy.
    # These define the inspection criteria in stateful rules.
    member stateful_rule_group_references : ::Array(AWS::NetworkFirewall::StatefulRuleGroupReference), "StatefulRuleGroupReferences"

    # The default actions to take on a packet that doesn't match any
    # stateful rules. The stateful default action is optional, and is only
    # valid when using the strict rule order.
    #
    # Valid values of the stateful default action:
    #
    # - aws:drop_strict
    # - aws:drop_established
    # - aws:alert_strict
    # - aws:alert_established
    # - aws:drop_established_app_layer
    # - aws:alert_established_app_layer
    # - aws:drop_established_app_layer_to_server
    # - aws:alert_established_app_layer_to_server
    #
    # For more information, see [Strict evaluation
    # order](https://docs.aws.amazon.com/network-firewall/latest/developerguide/suricata-rule-evaluation-order.html#suricata-strict-rule-evaluation-order.html)
    # in the *Network Firewall Developer Guide*.
    member stateful_default_actions : ::Array(::String), "StatefulDefaultActions"

    # Additional options governing how Network Firewall handles stateful
    # rules. The stateful rule groups that you use in your policy must have
    # stateful rule options settings that are compatible with these
    # settings.
    member stateful_engine_options : AWS::NetworkFirewall::StatefulEngineOptions, "StatefulEngineOptions"

    # The Amazon Resource Name (ARN) of the TLS inspection configuration.
    member tls_inspection_configuration_arn : ::String, "TLSInspectionConfigurationArn"

    # Contains variables that you can use to override default Suricata
    # settings in your firewall policy.
    member policy_variables : AWS::NetworkFirewall::PolicyVariables, "PolicyVariables"

    # When true, prevents TCP and TLS packets from reaching destination
    # servers until TLS Inspection has evaluated Server Name Indication
    # (SNI) rules. Requires an associated TLS Inspection configuration.
    member enable_tls_session_holding : ::Bool, "EnableTLSSessionHolding"

    # The settings that enable resolved IP validation for the policy.
    # Resolved IP validation verifies that a connection's destination IP
    # address is one that the Amazon Route 53 Resolver returned in a DNS
    # response for a domain. A VPC that's associated with the Route 53
    # Resolver DNS Firewall rule group that you specify must send the
    # response. This checks how the destination IP address was obtained,
    # instead of relying only on the domain that the client asserts in its
    # TLS Server Name Indication (SNI) or HTTP `Host` header. For more
    # information, see Route53ResolvedIPValidation.
    member route53_resolved_ip_validation : AWS::NetworkFirewall::Route53ResolvedIPValidation, "Route53ResolvedIPValidation"

    define_shape_methods
  end

  # A configuration error that Network Firewall detected for a firewall
  # policy.
  class FirewallPolicyError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The error code identifies the type of error. Valid values are the
    # following:
    #
    # - `DNS_FIREWALL_RULE_GROUP_UNAVAILABLE` – The Amazon Route 53
    #   Resolver DNS Firewall rule group that resolved IP validation
    #   references is unavailable, for example, because it was deleted or is
    #   no longer accessible from your account. Update the rule group ID or
    #   remove the resolved IP validation configuration.
    # - `ROUTE53_RESOLVED_IP_VALIDATION_MISSING` – An associated stateful
    #   rule group uses the `aws_route_53_resolved_domain` keyword, but the
    #   policy doesn't have resolved IP validation configured. The affected
    #   rules are inactive until you add resolved IP validation to the
    #   policy or remove the keyword rules.
    member code : (AWS::NetworkFirewall::FirewallPolicyErrorCode | ::String), "Code", converter: AWS::NetworkFirewall::Converters::FirewallPolicyErrorCode, required: true

    # **Required.**
    # A description of the error and how to resolve it.
    member message : ::String, "Message", required: true

    # The ID of the resource that the error relates to, when applicable. For
    # example, for `DNS_FIREWALL_RULE_GROUP_UNAVAILABLE` this is the Amazon
    # Route 53 Resolver DNS Firewall rule group ID.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::FirewallPolicyErrorCode, FirewallPolicyErrorCode,
    {DnsFirewallRuleGroupUnavailable, "DNS_FIREWALL_RULE_GROUP_UNAVAILABLE", ""},
    {Route53ResolvedIpValidationMissing, "ROUTE53_RESOLVED_IP_VALIDATION_MISSING", ""},
  )

  # High-level information about a firewall policy, returned by operations
  # like create and describe. You can use the information provided in the
  # metadata to retrieve and manage a firewall policy. You can retrieve all
  # objects for a firewall policy by calling DescribeFirewallPolicy.
  class FirewallPolicyMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the firewall policy. You can't change the name
    # of a firewall policy after you create it.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the firewall policy.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # The high-level properties of a firewall policy. This, along with the
  # FirewallPolicy, define the policy. You can retrieve all objects for a
  # firewall policy by calling DescribeFirewallPolicy.
  class FirewallPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The descriptive name of the firewall policy. You can't change the name
    # of a firewall policy after you create it.
    member firewall_policy_name : ::String, "FirewallPolicyName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the firewall policy.
    #
    # **Note:**
    #
    # If this response is for a create request that had `DryRun` set to
    # `TRUE`, then this ARN is a placeholder that isn't attached to a valid
    # resource.
    member firewall_policy_arn : ::String, "FirewallPolicyArn", required: true

    # **Required.**
    # The unique identifier for the firewall policy.
    member firewall_policy_id : ::String, "FirewallPolicyId", required: true

    # A description of the firewall policy.
    member description : ::String, "Description"

    # The current status of the firewall policy. You can retrieve this for a
    # firewall policy by calling DescribeFirewallPolicy and providing the
    # firewall policy's name or ARN.
    member firewall_policy_status : (AWS::NetworkFirewall::ResourceStatus | ::String), "FirewallPolicyStatus", converter: AWS::NetworkFirewall::Converters::ResourceStatus

    # Additional detail about the firewall policy's current status, when
    # applicable. For example, while an Amazon Route 53 Resolver DNS
    # Firewall rule group change is in progress, the status is `UPDATING`
    # and this message is "A DNS Firewall rule group change is in progress."
    member status_message : ::String, "StatusMessage"

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    # The number of capacity units currently consumed by the policy's
    # stateless rules.
    member consumed_stateless_rule_capacity : ::Int32, "ConsumedStatelessRuleCapacity"

    # The number of capacity units currently consumed by the policy's
    # stateful rules.
    member consumed_stateful_rule_capacity : ::Int32, "ConsumedStatefulRuleCapacity"

    # The total number of domain name specifications across all domain list
    # rule groups in the firewall policy that use the
    # `stateful-domain-rulegroup` resource type.
    member consumed_stateful_domain_capacity : ::Int32, "ConsumedStatefulDomainCapacity"

    # The number of firewalls that are associated with this firewall policy.
    member number_of_associations : ::Int32, "NumberOfAssociations"

    # A complex type that contains the Amazon Web Services KMS encryption
    # configuration settings for your firewall policy.
    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    # Any configuration errors that apply to the firewall policy. Network
    # Firewall detects these errors asynchronously, after you create or
    # update the policy, so an error can appear after the request that
    # caused it has already succeeded. Each entry describes the problem and
    # how to resolve it, and Network Firewall clears it automatically after
    # you resolve the problem.
    member errors : ::Array(AWS::NetworkFirewall::FirewallPolicyError), "Errors"

    # The last time that the firewall policy was changed.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The object that defines a Next Generation policy. This, along with the
  # FirewallPolicyV2Response, define the policy.
  #
  # A Next Generation policy defines how the firewall engine and IPS engine
  # inspect and control your VPC network traffic. You define the policy as a
  # firewall section and an IPS section, each a collection of rule groups,
  # along with policy-wide settings such as the policy mode and default
  # actions. For more information, see [Next Generation
  # policies](https://docs.aws.amazon.com/network-firewall/latest/developerguide/firewall-policies-v2.html)
  # in the *Network Firewall Developer Guide*.
  class FirewallPolicyV2
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The firewall section of the policy—the rule groups that the firewall
    # engine evaluates. Each entry references an existing firewall engine
    # rule group or embeds a rule group directly in the policy, and each
    # entry has a unique priority that sets its evaluation order within the
    # section.
    member firewall_rule_group_entries : ::Array(AWS::NetworkFirewall::FirewallRuleGroupEntry), "FirewallRuleGroupEntries"

    # The IPS section of the policy—the rule groups that the IPS engine
    # evaluates. Each entry references an existing IPS engine rule group or
    # embeds a rule group directly in the policy. IPS section entries don't
    # use a priority.
    member ips_rule_group_entries : ::Array(AWS::NetworkFirewall::IpsRuleGroupEntry), "IpsRuleGroupEntries"

    # Indicates whether the policy's engines enforce their verdicts or only
    # report them. In `ENFORCE` mode, the firewall engine and IPS engine
    # apply their verdicts to traffic. In `MONITOR` mode, the engines
    # evaluate traffic and generate logs and metrics, but don't block
    # traffic, so you can observe how a policy would behave before you
    # enforce it. For more information, see [Next Generation
    # policies](https://docs.aws.amazon.com/network-firewall/latest/developerguide/firewall-policies-v2.html)
    # in the *Network Firewall Developer Guide*.
    member policy_mode : (AWS::NetworkFirewall::PolicyMode | ::String), "PolicyMode", converter: AWS::NetworkFirewall::Converters::PolicyMode

    # The action that the firewall engine takes on traffic that doesn't
    # match any firewall engine rule at a hook. The firewall engine is drop
    # by default. You can set the default action to one of the following:
    #
    # - `DROP` - Block the traffic.
    # - `ACCEPT` - Allow the traffic.
    # - `REJECT` - Block the traffic and send a TCP reset packet back to the
    #   client.
    # - `ALERT` - Allow the traffic and generate an alert log for the
    #   traffic that reaches the default action at every hook. This is
    #   distinct from setting the policy mode to `MONITOR`.
    #
    # For more information, see [Next Generation
    # policies](https://docs.aws.amazon.com/network-firewall/latest/developerguide/firewall-policies-v2.html)
    # in the *Network Firewall Developer Guide*.
    member firewall_default_action : (AWS::NetworkFirewall::PolicyDefaultAction | ::String), "FirewallDefaultAction", converter: AWS::NetworkFirewall::Converters::PolicyDefaultAction

    # Additional options governing how the engines handle stateful traffic,
    # such as the stream exception policy and flow timeouts.
    member stateful_engine_options : AWS::NetworkFirewall::StatefulEngineOptionsV2, "StatefulEngineOptions"

    # The Amazon Resource Name (ARN) of the TLS inspection configuration to
    # use to decrypt traffic for inspection. Next Generation policies
    # support session holding only. For more information, see [Inspecting
    # SSL/TLS traffic with TLS inspection
    # configurations](https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection.html)
    # in the *Network Firewall Developer Guide*.
    member tls_inspection_configuration_arn : ::String, "TLSInspectionConfigurationArn"

    # Contains variables that you can use to override default Suricata
    # settings in your Next Generation policy.
    member policy_variables : AWS::NetworkFirewall::PolicyVariables, "PolicyVariables"

    # The settings that enable resolved IP validation for the Next
    # Generation policy. Resolved IP validation verifies that a connection's
    # destination IP address is one that the Amazon Route 53 Resolver
    # returned in a DNS response for a domain. A VPC that's associated with
    # the Route 53 Resolver DNS Firewall rule group that you specify must
    # send the response. This checks how the destination IP address was
    # obtained, instead of relying only on the domain that the client
    # asserts in its TLS Server Name Indication (SNI) or HTTP `Host` header.
    # For more information, see Route53ResolvedIPValidation.
    member route53_resolved_ip_validation : AWS::NetworkFirewall::Route53ResolvedIPValidation, "Route53ResolvedIPValidation"

    define_shape_methods
  end

  # High-level information about a Next Generation policy, returned in a
  # list of policies. To retrieve the policy's full properties, rule groups,
  # and settings, use the Next Generation policy describe operation.
  class FirewallPolicyV2Metadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the Next Generation policy. You can't change
    # the name of a firewall policy after you create it.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the Next Generation policy.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # The high-level properties of a Next Generation policy. This includes the
  # policy's identity, status, consumed capacity, and association count.
  # Network Firewall returns this object in response to the Next Generation
  # policy operations. To retrieve the policy's rule groups and settings,
  # use the `FirewallPolicyV2` object.
  class FirewallPolicyV2Response
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The descriptive name of the Next Generation policy. You can't change
    # the name of a firewall policy after you create it.
    member firewall_policy_v2_name : ::String, "FirewallPolicyV2Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Next Generation policy.
    member firewall_policy_v2_arn : ::String, "FirewallPolicyV2Arn", required: true

    # **Required.**
    # The unique identifier of the Next Generation policy. Network Firewall
    # assigns this identifier when you create the policy.
    member firewall_policy_v2_id : ::String, "FirewallPolicyV2Id", required: true

    # A description of the Next Generation policy.
    member description : ::String, "Description"

    # The current status of the Next Generation policy. A policy must be in
    # the `ACTIVE` state before you can use it in a firewall.
    member firewall_policy_v2_status : (AWS::NetworkFirewall::ResourceStatus | ::String), "FirewallPolicyV2Status", converter: AWS::NetworkFirewall::Converters::ResourceStatus

    # Additional information about the current status of the Next Generation
    # policy.
    member status_message : ::String, "StatusMessage"

    # The key-value tag pairs that are associated with the Next Generation
    # policy.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    # The number of firewall engine rule capacity units that the policy's
    # firewall section currently consumes.
    member consumed_firewall_rule_capacity : ::Int32, "ConsumedFirewallRuleCapacity"

    # The number of IPS engine rule capacity units that the policy's IPS
    # section currently consumes.
    member consumed_ips_rule_capacity : ::Int32, "ConsumedIpsRuleCapacity"

    # The number of IPS domain list capacity units that the policy's IPS
    # section currently consumes.
    member consumed_ips_domain_capacity : ::Int32, "ConsumedIpsDomainCapacity"

    # The number of firewalls that are associated with the Next Generation
    # policy.
    member number_of_associations : ::Int32, "NumberOfAssociations"

    # A complex type that contains the Amazon Web Services KMS encryption
    # configuration settings for your Next Generation policy.
    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    # Any configuration errors that apply to the Next Generation policy.
    # Network Firewall detects these errors asynchronously, after you create
    # or update the policy, so an error can appear after the request that
    # caused it has already succeeded. Each entry describes the problem and
    # how to resolve it, and Network Firewall clears it automatically after
    # you resolve the problem.
    member errors : ::Array(AWS::NetworkFirewall::FirewallPolicyError), "Errors"

    # The last time that the Next Generation policy was changed.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A single structured firewall engine rule, for use in a firewall engine
  # rule group or as an embedded rule in a Next Generation policy. A
  # firewall rule accepts, drops, or rejects traffic at a connection-state
  # hook. For more information about authoring firewall engine rules, see
  # [Rule groups for a firewall using a Next Generation
  # policy](https://docs.aws.amazon.com/network-firewall/latest/developerguide/rule-groups-v2.html)
  # in the *Network Firewall Developer Guide*.
  class FirewallRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The action that the firewall engine takes on traffic that matches the
    # rule. The firewall engine supports the following actions:
    #
    # - `ACCEPT` - Allow the traffic.
    # - `DROP` - Block the traffic and discontinue inspection.
    # - `REJECT` - Block the traffic and send a TCP reset packet back to the
    #   client.
    # - `REJECT_DST` - Block the traffic and send a TCP reset packet to the
    #   destination.
    # - `REJECT_BOTH` - Block the traffic and send a TCP reset packet to
    #   both the client and the destination.
    #
    # You combine the action with an action scope, for example
    # `accept:flow`. To send accepted traffic straight to its destination
    # and skip the IPS engine, pair an accept action with the
    # `BypassIPSEnabled` setting. For more information, see [Rule groups for
    # a firewall using a Next Generation
    # policy](https://docs.aws.amazon.com/network-firewall/latest/developerguide/rule-groups-v2.html)
    # in the *Network Firewall Developer Guide*.
    member action : (AWS::NetworkFirewall::FirewallRuleAction | ::String), "Action", converter: AWS::NetworkFirewall::Converters::FirewallRuleAction, required: true

    # **Required.**
    # The scope that controls how much of the matched traffic the action
    # applies to. The valid scopes depend on the action: `ACCEPT` supports
    # all four scopes, and `DROP`, `REJECT`, `REJECT_DST`, and `REJECT_BOTH`
    # support only `PACKET` and `FLOW`.
    #
    # - `PACKET` - The current packet only.
    # - `HOOK` - The current hook only. The firewall engine evaluates the
    #   connection again at the next hook.
    # - `TX` - The current transaction. The firewall engine continues to
    #   evaluate later transactions on the connection.
    # - `FLOW` - The entire connection. For an accept action, the connection
    #   skips the firewall engine's remaining hooks and advances to the IPS
    #   engine.
    #
    # In a Suricata-compatible rule string, you write the scope in
    # lowercase, for example `accept:flow`.
    member action_scope : (AWS::NetworkFirewall::ActionScope | ::String), "ActionScope", converter: AWS::NetworkFirewall::Converters::ActionScope, required: true

    # **Required.**
    # The connection-state hook at which the firewall engine evaluates the
    # rule. The hook encodes both the protocol and the connection state, for
    # example a TCP hook or a TLS `client_hello` hook. For the hooks that
    # the firewall engine supports and how they map to the connection
    # lifecycle, see [Rule groups for a firewall using a Next Generation
    # policy](https://docs.aws.amazon.com/network-firewall/latest/developerguide/rule-groups-v2.html)
    # in the *Network Firewall Developer Guide* and the [Suricata firewall
    # mode
    # documentation](https://suricata.readthedocs.io/en/suricata-8.0.3/firewall/firewall-design.html).
    member hook : (AWS::NetworkFirewall::HookKey | ::String), "Hook", converter: AWS::NetworkFirewall::Converters::HookKey, required: true

    # **Required.**
    # The protocol of the rule's hook. The protocol is derived from the hook
    # and must match the hook's protocol prefix. Network Firewall rejects a
    # rule whose protocol doesn't match its hook.
    member protocol : (AWS::NetworkFirewall::FirewallRuleProtocol | ::String), "Protocol", converter: AWS::NetworkFirewall::Converters::FirewallRuleProtocol, required: true

    # The source IP addresses and address ranges to inspect for, in CIDR
    # notation. A firewall rule always compiles to a forward-direction rule,
    # so you express inbound compared to outbound traffic through the source
    # and destination addresses.
    member source_i_ps : ::String, "SourceIPs"

    # The destination IP addresses and address ranges to inspect for, in
    # CIDR notation. A firewall rule always compiles to a forward-direction
    # rule, so you express inbound compared to outbound traffic through the
    # source and destination addresses.
    member dest_i_ps : ::String, "DestIPs"

    # The source ports to inspect for.
    member source_ports : ::String, "SourcePorts"

    # The destination ports to inspect for.
    member dest_ports : ::String, "DestPorts"

    # Additional options for the rule. These are the Suricata `RuleOptions`
    # settings, such as the signature ID (`sid`) and match keywords.
    member rule_options : ::Array(AWS::NetworkFirewall::RuleOption), "RuleOptions"

    # Whether Network Firewall automatically accepts the earlier
    # application-layer hooks that a connection must pass to reach this
    # rule's hook. Because the firewall engine is drop by default, accepting
    # prior hooks lets you author a single rule for the hook you care about,
    # instead of also authoring a rule for each earlier hook. This setting
    # accepts the earlier application-layer hooks only; it doesn't accept
    # the TCP layer. For more information, see [Rule groups for a firewall
    # using a Next Generation
    # policy](https://docs.aws.amazon.com/network-firewall/latest/developerguide/rule-groups-v2.html)
    # in the *Network Firewall Developer Guide*.
    member accept_prior_hooks : ::Bool, "AcceptPriorHooks"

    # Specifies whether the rule also generates an alert log for the traffic
    # that it matches. Turning on alerting adds a secondary alert action to
    # the rule, so that Network Firewall logs the match in addition to
    # taking the rule's primary action.
    member alert_enabled : ::Bool, "AlertEnabled"

    # Specifies whether an accepted connection bypasses the IPS engine. By
    # default, traffic that the firewall engine accepts advances to the IPS
    # engine for threat inspection. When you turn on this setting for an
    # accept rule, the accepted traffic goes straight to its destination
    # without IPS inspection. You can set the bypass only on accept rules,
    # and it uses the same scope as the rule's accept action; only the
    # `flow` and `packet` scopes support a bypass. For more information, see
    # [Rule groups for a firewall using a Next Generation
    # policy](https://docs.aws.amazon.com/network-firewall/latest/developerguide/rule-groups-v2.html)
    # in the *Network Firewall Developer Guide*.
    member bypass_ips_enabled : ::Bool, "BypassIPSEnabled"

    # Optional metadata for the rule: whether the rule is enabled and a
    # description. Metadata doesn't change how the rule matches or acts on
    # traffic.
    member rule_metadata : AWS::NetworkFirewall::RuleMetadata, "RuleMetadata"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::FirewallRuleAction, FirewallRuleAction,
    {Accept, "ACCEPT", ""},
    {Drop, "DROP", ""},
    {Reject, "REJECT", ""},
    {RejectDst, "REJECT_DST", ""},
    {RejectBoth, "REJECT_BOTH", ""},
  )

  # The object that defines a firewall engine rule group, for use in a Next
  # Generation policy. A firewall engine rule group provides access-control
  # rules that the firewall engine evaluates at connection-state hooks. You
  # provide the rules as a Suricata-compatible rule string, as structured
  # firewall rules, or generated from a list of domain names. For more
  # information, see [Rule groups for a firewall using a Next Generation
  # policy](https://docs.aws.amazon.com/network-firewall/latest/developerguide/rule-groups-v2.html)
  # in the *Network Firewall Developer Guide*.
  class FirewallRuleGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The stateful inspection criteria for the firewall engine rule group.
    member rules_source : AWS::NetworkFirewall::FirewallRulesSource, "RulesSource", required: true

    # Settings that are available for use in the rules in the firewall
    # engine rule group, such as IP set and port variables that the rules
    # reference.
    member rule_variables : AWS::NetworkFirewall::RuleVariables, "RuleVariables"

    # The list of a rule group's reference sets. Firewall engine rule groups
    # don't support IP set references (reference sets); this setting applies
    # to IPS engine rule groups. To use CIDR ranges in firewall engine
    # rules, use rule variables instead.
    member reference_sets : AWS::NetworkFirewall::ReferenceSets, "ReferenceSets"

    define_shape_methods
  end

  # A single entry in the firewall section of a Next Generation policy. An
  # entry either references an existing firewall engine rule group by ARN or
  # embeds a rule group directly in the policy, and it carries the priority
  # that sets the rule group's evaluation order within the firewall section.
  class FirewallRuleGroupEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The priority of the rule group entry within the firewall section.
    # Network Firewall evaluates the firewall section's entries in order of
    # increasing priority value. Each entry in the firewall section must
    # have a unique priority.
    member priority : ::Int32, "Priority"

    # The Amazon Resource Name (ARN) of an existing firewall engine rule
    # group to reference in this entry. Provide either `ResourceArn` to
    # reference an existing rule group or `InlineRuleGroup` to embed a rule
    # group in the policy.
    member resource_arn : ::String, "ResourceArn"

    # A firewall engine rule group defined directly in the policy, instead
    # of referenced by ARN. Provide either `InlineRuleGroup` to embed a rule
    # group or `ResourceArn` to reference an existing rule group. An
    # embedded rule group can't use a domain list rules source; to filter on
    # a domain list, reference a standalone rule group by ARN instead.
    member inline_rule_group : AWS::NetworkFirewall::FirewallRuleGroup, "InlineRuleGroup"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::FirewallRuleProtocol, FirewallRuleProtocol,
    {Any, "IP", ""},
    {Tcp, "TCP", ""},
    {Udp, "UDP", ""},
    {Icmp, "ICMP", ""},
    {Http, "HTTP", ""},
    {Ftp, "FTP", ""},
    {Tls, "TLS", ""},
    {Smb, "SMB", ""},
    {Dns, "DNS", ""},
    {Dcerpc, "DCERPC", ""},
    {Ssh, "SSH", ""},
    {Smtp, "SMTP", ""},
    {Msn, "MSN", ""},
    {Krb5, "KRB5", ""},
    {Ikev2, "IKEV2", ""},
    {Tftp, "TFTP", ""},
    {Ntp, "NTP", ""},
    {Dhcp, "DHCP", ""},
    {Http2, "HTTP2", ""},
    {Quic, "QUIC", ""},
    {Icmpv4, "ICMPV4", ""},
    {Icmpv6, "ICMPV6", ""},
    {Sctp, "SCTP", ""},
    {Ipv4, "IPV4", ""},
    {Ipv6, "IPV6", ""},
    {Doh2, "DOH2", ""},
    {FtpData, "FTP_DATA", ""},
    {Nfs, "NFS", ""},
    {Rdp, "RDP", ""},
    {Rfb, "RFB", ""},
    {Mqtt, "MQTT", ""},
    {Pgsql, "PGSQL", ""},
    {Snmp, "SNMP", ""},
    {Telnet, "TELNET", ""},
    {Websocket, "WEBSOCKET", ""},
    {Ldap, "LDAP", ""},
    {Pop3, "POP3", ""},
    {Mdns, "MDNS", ""},
    {BittorrentDht, "BITTORRENT_DHT", ""},
    {Dnp3, "DNP3", ""},
  )

  # The source of the rules for a firewall engine rule group. You provide
  # the rules as a single Suricata-compatible rule string, as a list of
  # structured firewall rules, or as a list of domain names to generate
  # rules from.
  class FirewallRulesSource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Firewall engine rules, provided as a single Suricata-compatible rule
    # string in firewall mode. Use this to provide rules that you've already
    # written in the Suricata firewall-mode format. For the rule format, see
    # [Rule groups for a firewall using a Next Generation
    # policy](https://docs.aws.amazon.com/network-firewall/latest/developerguide/rule-groups-v2.html)
    # in the *Network Firewall Developer Guide*.
    member rules_string : ::String, "RulesString"

    # An array of individual firewall engine rules, provided as structured
    # rules rather than as a rule string.
    member firewall_rules : ::Array(AWS::NetworkFirewall::FirewallRule), "FirewallRules"

    # Stateful inspection criteria for a domain list, specified as the list
    # of domain names that Network Firewall generates firewall engine rules
    # from.
    member rules_source_list : AWS::NetworkFirewall::RulesSourceList, "RulesSourceList"

    define_shape_methods
  end

  # Detailed information about the current status of a Firewall. You can
  # retrieve this for a firewall by calling DescribeFirewall and providing
  # the firewall name and ARN.
  #
  # The firewall status indicates a combined status. It indicates whether
  # all subnets are up-to-date with the latest firewall configurations,
  # which is based on the sync states config values, and also whether all
  # subnets have their endpoints fully enabled, based on their sync states
  # attachment values.
  class FirewallStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The readiness of the configured firewall to handle network traffic
    # across all of the Availability Zones where you have it configured.
    # This setting is `READY` only when the `ConfigurationSyncStateSummary`
    # value is `IN_SYNC` and the `Attachment` `Status` values for all of the
    # configured subnets are `READY`.
    #
    # For an internet gateway firewall, this setting is `STANDBY` while no
    # Availability Zone in the VPC has resources that need the firewall.
    # Network Firewall provisions the firewall in an Availability Zone when
    # the first resource is launched there.
    member status : (AWS::NetworkFirewall::FirewallStatusValue | ::String), "Status", converter: AWS::NetworkFirewall::Converters::FirewallStatusValue, required: true

    # **Required.**
    # The configuration sync state for the firewall. This summarizes the
    # `Config` settings in the `SyncStates` for this firewall status object.
    #
    # When you create a firewall or update its configuration, for example by
    # adding a rule group to its firewall policy, Network Firewall
    # distributes the configuration changes to all Availability Zones that
    # have subnets defined for the firewall. This summary indicates whether
    # the configuration changes have been applied everywhere.
    #
    # This status must be `IN_SYNC` for the firewall to be ready for use,
    # but it doesn't indicate that the firewall is ready. The `Status`
    # setting indicates firewall readiness. It's based on this setting and
    # the readiness of the firewall endpoints to take traffic.
    member configuration_sync_state_summary : (AWS::NetworkFirewall::ConfigurationSyncState | ::String), "ConfigurationSyncStateSummary", converter: AWS::NetworkFirewall::Converters::ConfigurationSyncState, required: true

    # Status for the subnets that you've configured in the firewall. This
    # contains one array element per Availability Zone where you've
    # configured a subnet in the firewall.
    #
    # These objects provide detailed information for the settings
    # `ConfigurationSyncStateSummary` and `Status`.
    member sync_states : ::Hash(::String, AWS::NetworkFirewall::SyncState), "SyncStates"

    # Describes the capacity usage of the resources contained in a
    # firewall's reference sets. Network Firewall calculates the capacity
    # usage by taking an aggregated count of all of the resources used by
    # all of the reference sets in a firewall.
    member capacity_usage_summary : AWS::NetworkFirewall::CapacityUsageSummary, "CapacityUsageSummary"

    # The synchronization state of the transit gateway attachment. This
    # indicates whether the firewall's transit gateway configuration is
    # properly synchronized and operational. Use this to verify that your
    # transit gateway configuration changes have been applied.
    member transit_gateway_attachment_sync_state : AWS::NetworkFirewall::TransitGatewayAttachmentSyncState, "TransitGatewayAttachmentSyncState"

    # The synchronization state of the context sets in the firewall's rule
    # groups with the firewall's context store. This field is only present
    # when the firewall has a context store and its rule groups reference
    # context sets.
    member context_store_sync_state : AWS::NetworkFirewall::ContextStoreSyncState, "ContextStoreSyncState"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::FirewallStatusValue, FirewallStatusValue,
    {Provisioning, "PROVISIONING", ""},
    {Deleting, "DELETING", ""},
    {Ready, "READY", ""},
    {Failed, "FAILED", ""},
    {Standby, "STANDBY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::FirewallType, FirewallType,
    {Firewall, "FIREWALL", ""},
    {IgwFirewall, "IGW_FIREWALL", ""},
  )

  # Any number of arrays, where each array is a single flow identified in
  # the scope of the operation. If multiple flows were in the scope of the
  # operation, multiple `Flows` arrays are returned.
  class Flow
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member source_address : AWS::NetworkFirewall::Address, "SourceAddress"

    member destination_address : AWS::NetworkFirewall::Address, "DestinationAddress"

    # The source port to inspect for. You can specify an individual port,
    # for example `1994` and you can specify a port range, for example
    # `1990:1994`. To match with any port, specify `ANY`.
    member source_port : ::String, "SourcePort"

    # The destination port to inspect for. You can specify an individual
    # port, for example `1994` and you can specify a port range, for example
    # `1990:1994`. To match with any port, specify `ANY`.
    member destination_port : ::String, "DestinationPort"

    # The protocols to inspect for, specified using the assigned internet
    # protocol number (IANA) for each protocol. If not specified, this
    # matches with any protocol.
    member protocol : ::String, "Protocol"

    # Returned as info about age of the flows identified by the flow
    # operation.
    member age : ::Int32, "Age"

    # Returns the total number of data packets received or transmitted in a
    # flow.
    member packet_count : ::Int32, "PacketCount"

    # Returns the number of bytes received or transmitted in a specific
    # flow.
    member byte_count : ::Int64, "ByteCount", default: 0_i64

    define_shape_methods
  end

  # Defines the scope a flow operation. You can use up to 20 filters to
  # configure a single flow operation.
  class FlowFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member source_address : AWS::NetworkFirewall::Address, "SourceAddress"

    member destination_address : AWS::NetworkFirewall::Address, "DestinationAddress"

    # The source port to inspect for. You can specify an individual port,
    # for example `1994` and you can specify a port range, for example
    # `1990:1994`. To match with any port, specify `ANY`.
    member source_port : ::String, "SourcePort"

    # The destination port to inspect for. You can specify an individual
    # port, for example `1994` and you can specify a port range, for example
    # `1990:1994`. To match with any port, specify `ANY`.
    member destination_port : ::String, "DestinationPort"

    # The protocols to inspect for, specified using the assigned internet
    # protocol number (IANA) for each protocol. If not specified, this
    # matches with any protocol.
    member protocols : ::Array(::String), "Protocols"

    define_shape_methods
  end

  # Contains information about a flow operation, such as related statuses,
  # unique identifiers, and all filters defined in the operation.
  #
  # Flow operations let you manage the flows tracked in the flow table, also
  # known as the firewall table.
  #
  # A flow is network traffic that is monitored by a firewall, either by
  # stateful or stateless rules. For traffic to be considered part of a
  # flow, it must share Destination, DestinationPort, Direction, Protocol,
  # Source, and SourcePort.
  class FlowOperation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The reqested `FlowOperation` ignores flows with an age (in seconds)
    # lower than `MinimumFlowAgeInSeconds`. You provide this for start
    # commands.
    member minimum_flow_age_in_seconds : ::Int32, "MinimumFlowAgeInSeconds"

    # Defines the scope a flow operation. You can use up to 20 filters to
    # configure a single flow operation.
    member flow_filters : ::Array(AWS::NetworkFirewall::FlowFilter), "FlowFilters"

    define_shape_methods
  end

  # An array of objects with metadata about the requested `FlowOperation`.
  class FlowOperationMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the flow operation. This ID is returned in the
    # responses to start and list commands. You provide to describe
    # commands.
    member flow_operation_id : ::String, "FlowOperationId"

    # Defines the type of `FlowOperation`.
    member flow_operation_type : (AWS::NetworkFirewall::FlowOperationType | ::String), "FlowOperationType", converter: AWS::NetworkFirewall::Converters::FlowOperationType

    # A timestamp indicating when the Suricata engine identified flows
    # impacted by an operation.
    member flow_request_timestamp : ::Time, "FlowRequestTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Returns the status of the flow operation. This string is returned in
    # the responses to start, list, and describe commands.
    #
    # If the status is `COMPLETED_WITH_ERRORS`, results may be returned with
    # any number of `Flows` missing from the response. If the status is
    # `FAILED`, `Flows` returned will be empty.
    member flow_operation_status : (AWS::NetworkFirewall::FlowOperationStatus | ::String), "FlowOperationStatus", converter: AWS::NetworkFirewall::Converters::FlowOperationStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::FlowOperationStatus, FlowOperationStatus,
    {Completed, "COMPLETED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {CompletedWithErrors, "COMPLETED_WITH_ERRORS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::FlowOperationType, FlowOperationType,
    {FlowFlush, "FLOW_FLUSH", ""},
    {FlowCapture, "FLOW_CAPTURE", ""},
  )

  # Describes the amount of time that can pass without any traffic sent
  # through the firewall before the firewall determines that the connection
  # is idle and Network Firewall removes the flow entry from its flow table.
  # When you update this value, existing connections will be treated
  # according to your stream exception policy configuration.
  class FlowTimeouts
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of seconds that can pass without any TCP traffic sent
    # through the firewall before the firewall determines that the
    # connection is idle. After the idle timeout passes, data packets are
    # dropped, however, the next TCP SYN packet is considered a new flow and
    # is processed by the firewall. Clients or targets can use TCP keepalive
    # packets to reset the idle timeout.
    #
    # You can define the `TcpIdleTimeoutSeconds` value to be between 60 and
    # 6000 seconds. If no value is provided, it defaults to 350 seconds.
    member tcp_idle_timeout_seconds : ::Int32, "TcpIdleTimeoutSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::GeneratedRulesType, GeneratedRulesType,
    {Allowlist, "ALLOWLIST", ""},
    {Denylist, "DENYLIST", ""},
    {Rejectlist, "REJECTLIST", ""},
    {Alertlist, "ALERTLIST", ""},
  )

  class GetAnalysisReportResultsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # **Required.**
    # The unique ID of the query that ran when you requested an analysis
    # report.
    member analysis_report_id : ::String, "AnalysisReportId", required: true

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that you want Network Firewall to return
    # for this request. If more objects are available, in the response,
    # Network Firewall provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetAnalysisReportResultsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of the analysis report you specify. Statuses include
    # `RUNNING`, `COMPLETED`, or `FAILED`.
    member status : ::String, "Status"

    # The date and time within the last 30 days from which to start
    # retrieving analysis data, in UTC format (for example,
    # `YYYY-MM-DDTHH:MM:SSZ`.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time, up to the current date, from which to stop
    # retrieving analysis data, in UTC format (for example,
    # `YYYY-MM-DDTHH:MM:SSZ`).
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the analysis report was ran.
    member report_time : ::Time, "ReportTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of traffic that will be used to generate a report.
    member analysis_type : (AWS::NetworkFirewall::EnabledAnalysisType | ::String), "AnalysisType", converter: AWS::NetworkFirewall::Converters::EnabledAnalysisType

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # Retrieves the results of a traffic analysis report.
    member analysis_report_results : ::Array(AWS::NetworkFirewall::AnalysisTypeReportResult), "AnalysisReportResults"

    define_shape_methods
  end

  # The basic rule criteria for Network Firewall to use to inspect packet
  # headers in stateful traffic flow inspection. Traffic flows that match
  # the criteria are a match for the corresponding StatefulRule.
  class Header
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The protocol to inspect for. To specify all, you can use `IP`, because
    # all traffic on Amazon Web Services and on the internet is IP.
    member protocol : (AWS::NetworkFirewall::StatefulRuleProtocol | ::String), "Protocol", converter: AWS::NetworkFirewall::Converters::StatefulRuleProtocol, required: true

    # **Required.**
    # The source IP address or address range to inspect for, in CIDR
    # notation. To match with any address, specify `ANY`.
    #
    # Specify an IP address or a block of IP addresses in Classless
    # Inter-Domain Routing (CIDR) notation. Network Firewall supports all
    # address ranges for IPv4 and IPv6.
    #
    # Examples:
    #
    # - To configure Network Firewall to inspect for the IP address
    #   192.0.2.44, specify `192.0.2.44/32`.
    # - To configure Network Firewall to inspect for IP addresses from
    #   192.0.2.0 to 192.0.2.255, specify `192.0.2.0/24`.
    # - To configure Network Firewall to inspect for the IP address
    #   1111:0000:0000:0000:0000:0000:0000:0111, specify
    #   `1111:0000:0000:0000:0000:0000:0000:0111/128`.
    # - To configure Network Firewall to inspect for IP addresses from
    #   1111:0000:0000:0000:0000:0000:0000:0000 to
    #   1111:0000:0000:0000:ffff:ffff:ffff:ffff, specify
    #   `1111:0000:0000:0000:0000:0000:0000:0000/64`.
    #
    # For more information about CIDR notation, see the Wikipedia entry
    # [Classless Inter-Domain
    # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing).
    member source : ::String, "Source", required: true

    # **Required.**
    # The source port to inspect for. You can specify an individual port,
    # for example `1994` and you can specify a port range, for example
    # `1990:1994`. To match with any port, specify `ANY`.
    member source_port : ::String, "SourcePort", required: true

    # **Required.**
    # The direction of traffic flow to inspect. If set to `ANY`, the
    # inspection matches bidirectional traffic, both from the source to the
    # destination and from the destination to the source. If set to
    # `FORWARD`, the inspection only matches traffic going from the source
    # to the destination.
    member direction : (AWS::NetworkFirewall::StatefulRuleDirection | ::String), "Direction", converter: AWS::NetworkFirewall::Converters::StatefulRuleDirection, required: true

    # **Required.**
    # The destination IP address or address range to inspect for, in CIDR
    # notation. To match with any address, specify `ANY`.
    #
    # Specify an IP address or a block of IP addresses in Classless
    # Inter-Domain Routing (CIDR) notation. Network Firewall supports all
    # address ranges for IPv4 and IPv6.
    #
    # Examples:
    #
    # - To configure Network Firewall to inspect for the IP address
    #   192.0.2.44, specify `192.0.2.44/32`.
    # - To configure Network Firewall to inspect for IP addresses from
    #   192.0.2.0 to 192.0.2.255, specify `192.0.2.0/24`.
    # - To configure Network Firewall to inspect for the IP address
    #   1111:0000:0000:0000:0000:0000:0000:0111, specify
    #   `1111:0000:0000:0000:0000:0000:0000:0111/128`.
    # - To configure Network Firewall to inspect for IP addresses from
    #   1111:0000:0000:0000:0000:0000:0000:0000 to
    #   1111:0000:0000:0000:ffff:ffff:ffff:ffff, specify
    #   `1111:0000:0000:0000:0000:0000:0000:0000/64`.
    #
    # For more information about CIDR notation, see the Wikipedia entry
    # [Classless Inter-Domain
    # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing).
    member destination : ::String, "Destination", required: true

    # **Required.**
    # The destination port to inspect for. You can specify an individual
    # port, for example `1994` and you can specify a port range, for example
    # `1990:1994`. To match with any port, specify `ANY`.
    member destination_port : ::String, "DestinationPort", required: true

    define_shape_methods
  end

  # Attempts made to a access domain.
  class Hits
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of attempts made to access a domain.
    member count : ::Int32, "Count", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::HookKey, HookKey,
    {TcpAll, "TCP_ALL", ""},
    {TcpFlowStart, "TCP_FLOW_START", ""},
    {TcpPreFlow, "TCP_PRE_FLOW", ""},
    {TcpPreStream, "TCP_PRE_STREAM", ""},
    {SctpAll, "SCTP_ALL", ""},
    {SctpFlowStart, "SCTP_FLOW_START", ""},
    {SctpPreFlow, "SCTP_PRE_FLOW", ""},
    {SctpPreStream, "SCTP_PRE_STREAM", ""},
    {Ipv6All, "IPV6_ALL", ""},
    {Ipv6FlowStart, "IPV6_FLOW_START", ""},
    {Ipv6PreFlow, "IPV6_PRE_FLOW", ""},
    {Ipv6PreStream, "IPV6_PRE_STREAM", ""},
    {Icmpv6All, "ICMPV6_ALL", ""},
    {Icmpv6FlowStart, "ICMPV6_FLOW_START", ""},
    {Icmpv6PreFlow, "ICMPV6_PRE_FLOW", ""},
    {Icmpv6PreStream, "ICMPV6_PRE_STREAM", ""},
    {UdpAll, "UDP_ALL", ""},
    {UdpFlowStart, "UDP_FLOW_START", ""},
    {UdpPreFlow, "UDP_PRE_FLOW", ""},
    {UdpPreStream, "UDP_PRE_STREAM", ""},
    {IcmpAll, "ICMP_ALL", ""},
    {IcmpFlowStart, "ICMP_FLOW_START", ""},
    {IcmpPreFlow, "ICMP_PRE_FLOW", ""},
    {IcmpPreStream, "ICMP_PRE_STREAM", ""},
    {Icmpv4All, "ICMPV4_ALL", ""},
    {Icmpv4FlowStart, "ICMPV4_FLOW_START", ""},
    {Icmpv4PreFlow, "ICMPV4_PRE_FLOW", ""},
    {Icmpv4PreStream, "ICMPV4_PRE_STREAM", ""},
    {IpAll, "IP_ALL", ""},
    {IpFlowStart, "IP_FLOW_START", ""},
    {IpPreFlow, "IP_PRE_FLOW", ""},
    {IpPreStream, "IP_PRE_STREAM", ""},
    {Ipv4All, "IPV4_ALL", ""},
    {Ipv4FlowStart, "IPV4_FLOW_START", ""},
    {Ipv4PreFlow, "IPV4_PRE_FLOW", ""},
    {Ipv4PreStream, "IPV4_PRE_STREAM", ""},
    {TlsClientStarted, "TLS_CLIENT_STARTED", ""},
    {TlsClientHello, "TLS_CLIENT_HELLO", ""},
    {TlsClientCert, "TLS_CLIENT_CERT", ""},
    {TlsClientData, "TLS_CLIENT_DATA", ""},
    {TlsClientFinished, "TLS_CLIENT_FINISHED", ""},
    {TlsServerStarted, "TLS_SERVER_STARTED", ""},
    {TlsServerHello, "TLS_SERVER_HELLO", ""},
    {TlsServerCert, "TLS_SERVER_CERT", ""},
    {TlsServerData, "TLS_SERVER_DATA", ""},
    {TlsServerFinished, "TLS_SERVER_FINISHED", ""},
    {Http1RequestStarted, "HTTP1_REQUEST_STARTED", ""},
    {Http1RequestLine, "HTTP1_REQUEST_LINE", ""},
    {Http1RequestHeaders, "HTTP1_REQUEST_HEADERS", ""},
    {Http1RequestBody, "HTTP1_REQUEST_BODY", ""},
    {Http1RequestTrailer, "HTTP1_REQUEST_TRAILER", ""},
    {Http1RequestComplete, "HTTP1_REQUEST_COMPLETE", ""},
    {Http1ResponseStarted, "HTTP1_RESPONSE_STARTED", ""},
    {Http1ResponseLine, "HTTP1_RESPONSE_LINE", ""},
    {Http1ResponseHeaders, "HTTP1_RESPONSE_HEADERS", ""},
    {Http1ResponseBody, "HTTP1_RESPONSE_BODY", ""},
    {Http1ResponseTrailer, "HTTP1_RESPONSE_TRAILER", ""},
    {Http1ResponseComplete, "HTTP1_RESPONSE_COMPLETE", ""},
    {Http2StreamRequestStarted, "HTTP2_STREAM_REQUEST_STARTED", ""},
    {Http2StreamRequestHeaders, "HTTP2_STREAM_REQUEST_HEADERS", ""},
    {Http2StreamRequestData, "HTTP2_STREAM_REQUEST_DATA", ""},
    {Http2StreamRequestClosed, "HTTP2_STREAM_REQUEST_CLOSED", ""},
    {Http2StreamRequestComplete, "HTTP2_STREAM_REQUEST_COMPLETE", ""},
    {Http2StreamResponseStarted, "HTTP2_STREAM_RESPONSE_STARTED", ""},
    {Http2StreamResponseHeaders, "HTTP2_STREAM_RESPONSE_HEADERS", ""},
    {Http2StreamResponseData, "HTTP2_STREAM_RESPONSE_DATA", ""},
    {Http2StreamResponseClosed, "HTTP2_STREAM_RESPONSE_CLOSED", ""},
    {Http2StreamResponseComplete, "HTTP2_STREAM_RESPONSE_COMPLETE", ""},
    {Http2GlobalRequestStarted, "HTTP2_GLOBAL_REQUEST_STARTED", ""},
    {Http2GlobalRequestComplete, "HTTP2_GLOBAL_REQUEST_COMPLETE", ""},
    {Http2GlobalResponseStarted, "HTTP2_GLOBAL_RESPONSE_STARTED", ""},
    {Http2GlobalResponseComplete, "HTTP2_GLOBAL_RESPONSE_COMPLETE", ""},
    {Doh2StreamRequestStarted, "DOH2_STREAM_REQUEST_STARTED", ""},
    {Doh2StreamRequestHeaders, "DOH2_STREAM_REQUEST_HEADERS", ""},
    {Doh2StreamRequestData, "DOH2_STREAM_REQUEST_DATA", ""},
    {Doh2StreamRequestClosed, "DOH2_STREAM_REQUEST_CLOSED", ""},
    {Doh2StreamRequestComplete, "DOH2_STREAM_REQUEST_COMPLETE", ""},
    {Doh2StreamResponseStarted, "DOH2_STREAM_RESPONSE_STARTED", ""},
    {Doh2StreamResponseHeaders, "DOH2_STREAM_RESPONSE_HEADERS", ""},
    {Doh2StreamResponseData, "DOH2_STREAM_RESPONSE_DATA", ""},
    {Doh2StreamResponseClosed, "DOH2_STREAM_RESPONSE_CLOSED", ""},
    {Doh2StreamResponseComplete, "DOH2_STREAM_RESPONSE_COMPLETE", ""},
    {Doh2GlobalRequestStarted, "DOH2_GLOBAL_REQUEST_STARTED", ""},
    {Doh2GlobalRequestComplete, "DOH2_GLOBAL_REQUEST_COMPLETE", ""},
    {Doh2GlobalResponseStarted, "DOH2_GLOBAL_RESPONSE_STARTED", ""},
    {Doh2GlobalResponseComplete, "DOH2_GLOBAL_RESPONSE_COMPLETE", ""},
    {DnsRequestStarted, "DNS_REQUEST_STARTED", ""},
    {DnsRequestComplete, "DNS_REQUEST_COMPLETE", ""},
    {DnsResponseStarted, "DNS_RESPONSE_STARTED", ""},
    {DnsResponseComplete, "DNS_RESPONSE_COMPLETE", ""},
    {SmtpRequestStarted, "SMTP_REQUEST_STARTED", ""},
    {SmtpRequestData, "SMTP_REQUEST_DATA", ""},
    {SmtpRequestComplete, "SMTP_REQUEST_COMPLETE", ""},
    {SmtpResponseStarted, "SMTP_RESPONSE_STARTED", ""},
    {SmtpResponseData, "SMTP_RESPONSE_DATA", ""},
    {SmtpResponseComplete, "SMTP_RESPONSE_COMPLETE", ""},
    {FtpRequestStarted, "FTP_REQUEST_STARTED", ""},
    {FtpRequestComplete, "FTP_REQUEST_COMPLETE", ""},
    {FtpResponseStarted, "FTP_RESPONSE_STARTED", ""},
    {FtpResponseComplete, "FTP_RESPONSE_COMPLETE", ""},
    {FtpDataRequestStarted, "FTP_DATA_REQUEST_STARTED", ""},
    {FtpDataRequestComplete, "FTP_DATA_REQUEST_COMPLETE", ""},
    {FtpDataResponseStarted, "FTP_DATA_RESPONSE_STARTED", ""},
    {FtpDataResponseComplete, "FTP_DATA_RESPONSE_COMPLETE", ""},
    {SmbRequestStarted, "SMB_REQUEST_STARTED", ""},
    {SmbRequestComplete, "SMB_REQUEST_COMPLETE", ""},
    {SmbResponseStarted, "SMB_RESPONSE_STARTED", ""},
    {SmbResponseComplete, "SMB_RESPONSE_COMPLETE", ""},
    {DcerpcRequestStarted, "DCERPC_REQUEST_STARTED", ""},
    {DcerpcRequestComplete, "DCERPC_REQUEST_COMPLETE", ""},
    {DcerpcResponseStarted, "DCERPC_RESPONSE_STARTED", ""},
    {DcerpcResponseComplete, "DCERPC_RESPONSE_COMPLETE", ""},
    {NfsRequestStarted, "NFS_REQUEST_STARTED", ""},
    {NfsRequestComplete, "NFS_REQUEST_COMPLETE", ""},
    {NfsResponseStarted, "NFS_RESPONSE_STARTED", ""},
    {NfsResponseComplete, "NFS_RESPONSE_COMPLETE", ""},
    {Krb5RequestStarted, "KRB5_REQUEST_STARTED", ""},
    {Krb5RequestComplete, "KRB5_REQUEST_COMPLETE", ""},
    {Krb5ResponseStarted, "KRB5_RESPONSE_STARTED", ""},
    {Krb5ResponseComplete, "KRB5_RESPONSE_COMPLETE", ""},
    {IkeRequestStarted, "IKE_REQUEST_STARTED", ""},
    {IkeRequestComplete, "IKE_REQUEST_COMPLETE", ""},
    {IkeResponseStarted, "IKE_RESPONSE_STARTED", ""},
    {IkeResponseComplete, "IKE_RESPONSE_COMPLETE", ""},
    {TftpRequestStarted, "TFTP_REQUEST_STARTED", ""},
    {TftpRequestComplete, "TFTP_REQUEST_COMPLETE", ""},
    {TftpResponseStarted, "TFTP_RESPONSE_STARTED", ""},
    {TftpResponseComplete, "TFTP_RESPONSE_COMPLETE", ""},
    {DhcpRequestStarted, "DHCP_REQUEST_STARTED", ""},
    {DhcpRequestComplete, "DHCP_REQUEST_COMPLETE", ""},
    {DhcpResponseStarted, "DHCP_RESPONSE_STARTED", ""},
    {DhcpResponseComplete, "DHCP_RESPONSE_COMPLETE", ""},
    {QuicRequestStarted, "QUIC_REQUEST_STARTED", ""},
    {QuicRequestComplete, "QUIC_REQUEST_COMPLETE", ""},
    {QuicResponseStarted, "QUIC_RESPONSE_STARTED", ""},
    {QuicResponseComplete, "QUIC_RESPONSE_COMPLETE", ""},
    {RdpRequestStarted, "RDP_REQUEST_STARTED", ""},
    {RdpRequestComplete, "RDP_REQUEST_COMPLETE", ""},
    {RdpResponseStarted, "RDP_RESPONSE_STARTED", ""},
    {RdpResponseComplete, "RDP_RESPONSE_COMPLETE", ""},
    {RfbRequestStarted, "RFB_REQUEST_STARTED", ""},
    {RfbRequestComplete, "RFB_REQUEST_COMPLETE", ""},
    {RfbResponseStarted, "RFB_RESPONSE_STARTED", ""},
    {RfbResponseComplete, "RFB_RESPONSE_COMPLETE", ""},
    {MqttRequestStarted, "MQTT_REQUEST_STARTED", ""},
    {MqttRequestComplete, "MQTT_REQUEST_COMPLETE", ""},
    {MqttResponseStarted, "MQTT_RESPONSE_STARTED", ""},
    {MqttResponseComplete, "MQTT_RESPONSE_COMPLETE", ""},
    {PgsqlRequestStarted, "PGSQL_REQUEST_STARTED", ""},
    {PgsqlRequestComplete, "PGSQL_REQUEST_COMPLETE", ""},
    {PgsqlResponseStarted, "PGSQL_RESPONSE_STARTED", ""},
    {PgsqlResponseComplete, "PGSQL_RESPONSE_COMPLETE", ""},
    {SnmpRequestStarted, "SNMP_REQUEST_STARTED", ""},
    {SnmpRequestComplete, "SNMP_REQUEST_COMPLETE", ""},
    {SnmpResponseStarted, "SNMP_RESPONSE_STARTED", ""},
    {SnmpResponseComplete, "SNMP_RESPONSE_COMPLETE", ""},
    {NtpRequestStarted, "NTP_REQUEST_STARTED", ""},
    {NtpRequestComplete, "NTP_REQUEST_COMPLETE", ""},
    {NtpResponseStarted, "NTP_RESPONSE_STARTED", ""},
    {NtpResponseComplete, "NTP_RESPONSE_COMPLETE", ""},
    {TelnetRequestStarted, "TELNET_REQUEST_STARTED", ""},
    {TelnetRequestComplete, "TELNET_REQUEST_COMPLETE", ""},
    {TelnetResponseStarted, "TELNET_RESPONSE_STARTED", ""},
    {TelnetResponseComplete, "TELNET_RESPONSE_COMPLETE", ""},
    {WebsocketRequestStarted, "WEBSOCKET_REQUEST_STARTED", ""},
    {WebsocketRequestComplete, "WEBSOCKET_REQUEST_COMPLETE", ""},
    {WebsocketResponseStarted, "WEBSOCKET_RESPONSE_STARTED", ""},
    {WebsocketResponseComplete, "WEBSOCKET_RESPONSE_COMPLETE", ""},
    {LdapRequestStarted, "LDAP_REQUEST_STARTED", ""},
    {LdapRequestComplete, "LDAP_REQUEST_COMPLETE", ""},
    {LdapResponseStarted, "LDAP_RESPONSE_STARTED", ""},
    {LdapResponseComplete, "LDAP_RESPONSE_COMPLETE", ""},
    {Pop3RequestStarted, "POP3_REQUEST_STARTED", ""},
    {Pop3RequestComplete, "POP3_REQUEST_COMPLETE", ""},
    {Pop3ResponseStarted, "POP3_RESPONSE_STARTED", ""},
    {Pop3ResponseComplete, "POP3_RESPONSE_COMPLETE", ""},
    {MdnsRequestStarted, "MDNS_REQUEST_STARTED", ""},
    {MdnsRequestComplete, "MDNS_REQUEST_COMPLETE", ""},
    {MdnsResponseStarted, "MDNS_RESPONSE_STARTED", ""},
    {MdnsResponseComplete, "MDNS_RESPONSE_COMPLETE", ""},
    {BittorrentDhtRequestStarted, "BITTORRENT_DHT_REQUEST_STARTED", ""},
    {BittorrentDhtRequestComplete, "BITTORRENT_DHT_REQUEST_COMPLETE", ""},
    {BittorrentDhtResponseStarted, "BITTORRENT_DHT_RESPONSE_STARTED", ""},
    {BittorrentDhtResponseComplete, "BITTORRENT_DHT_RESPONSE_COMPLETE", ""},
    {Dnp3RequestStarted, "DNP3_REQUEST_STARTED", ""},
    {Dnp3RequestComplete, "DNP3_REQUEST_COMPLETE", ""},
    {Dnp3ResponseStarted, "DNP3_RESPONSE_STARTED", ""},
    {Dnp3ResponseComplete, "DNP3_RESPONSE_COMPLETE", ""},
    {SshRequestInProgress, "SSH_REQUEST_IN_PROGRESS", ""},
    {SshRequestBannerWaitEol, "SSH_REQUEST_BANNER_WAIT_EOL", ""},
    {SshRequestBannerDone, "SSH_REQUEST_BANNER_DONE", ""},
    {SshRequestFinished, "SSH_REQUEST_FINISHED", ""},
    {SshResponseInProgress, "SSH_RESPONSE_IN_PROGRESS", ""},
    {SshResponseBannerWaitEol, "SSH_RESPONSE_BANNER_WAIT_EOL", ""},
    {SshResponseBannerDone, "SSH_RESPONSE_BANNER_DONE", ""},
    {SshResponseFinished, "SSH_RESPONSE_FINISHED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::IPAddressType, IPAddressType,
    {Dualstack, "DUALSTACK", ""},
    {Ipv4, "IPV4", ""},
    {Ipv6, "IPV6", ""},
  )

  # A list of IP addresses and address ranges, in CIDR notation. This is
  # part of a RuleVariables.
  class IPSet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of IP addresses and address ranges, in CIDR notation.
    member definition : ::Array(::String), "Definition", required: true

    define_shape_methods
  end

  # General information about the IP set.
  class IPSetMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the total number of CIDR blocks currently in use by the IP
    # set references in a firewall. To determine how many CIDR blocks are
    # available for you to use in a firewall, you can call
    # `AvailableCIDRCount`.
    member resolved_cidr_count : ::Int32, "ResolvedCIDRCount"

    define_shape_methods
  end

  # Configures one or more IP set references for a Suricata-compatible rule
  # group. This is used in CreateRuleGroup or UpdateRuleGroup. An IP set
  # reference is a rule variable that references resources that you create
  # and manage in another Amazon Web Services service, such as an Amazon VPC
  # prefix list. Network Firewall IP set references enable you to
  # dynamically update the contents of your rules. When you create, update,
  # or delete the resource you are referencing in your rule, Network
  # Firewall automatically updates the rule's content with the changes. For
  # more information about IP set references in Network Firewall, see [Using
  # IP set
  # references](https://docs.aws.amazon.com/network-firewall/latest/developerguide/rule-groups-ip-set-references)
  # in the *Network Firewall Developer Guide*.
  #
  # Network Firewall currently supports [Amazon VPC prefix
  # lists](https://docs.aws.amazon.com/vpc/latest/userguide/managed-prefix-lists.html)
  # and [resource
  # groups](https://docs.aws.amazon.com/network-firewall/latest/developerguide/rule-groups-ip-set-references.html#rule-groups-referencing-resource-groups)
  # in IP set references.
  class IPSetReference
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the resource that you are
    # referencing in your rule group.
    member reference_arn : ::String, "ReferenceArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::IdentifiedType, IdentifiedType,
    {StatelessRuleForwardingAsymmetrically, "STATELESS_RULE_FORWARDING_ASYMMETRICALLY", ""},
    {StatelessRuleContainsTcpFlags, "STATELESS_RULE_CONTAINS_TCP_FLAGS", ""},
  )

  # Contains the settings that configure an internet gateway firewall. An
  # internet gateway firewall inspects all traffic between your VPC and its
  # internet gateway, without changes to your subnets or route tables. You
  # can describe and list internet gateway firewalls in Network Firewall,
  # but you can't create, modify, or delete them directly, because Amazon
  # Web Services Network Security Manager creates and manages them on your
  # behalf.
  class IgwFirewallConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # How the internet gateway firewall enforces its rules. The only
    # supported value is `POLICY_CONTROLLED`, which means that the
    # enforcement mode is set by the firewall policy that Amazon Web
    # Services Network Security Manager associates with the firewall.
    member enforcement_mode : (AWS::NetworkFirewall::EnforcementMode | ::String), "EnforcementMode", converter: AWS::NetworkFirewall::Converters::EnforcementMode, required: true

    define_shape_methods
  end

  struct InsufficientCapacityExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Amazon Web Services doesn't currently have enough available capacity to
  # fulfill your request. Try your request later.
  class InsufficientCapacityException < ServiceError
    cbor_error InsufficientCapacityExceptionPayload, message: message
  end

  struct InternalServerErrorPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Your request is valid, but Network Firewall couldn't perform the
  # operation because of a system problem. Retry your request.
  class InternalServerError < ServiceError
    cbor_error InternalServerErrorPayload, message: message
  end

  struct InvalidOperationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation failed because it's not valid. For example, you might have
  # tried to delete a rule group or firewall policy that's in use.
  class InvalidOperationException < ServiceError
    cbor_error InvalidOperationExceptionPayload, message: message
  end

  struct InvalidRequestExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation failed because of a problem with your request. Examples
  # include:
  #
  # - You specified an unsupported parameter name or value.
  # - You tried to update a property with a value that isn't among the
  #   available types.
  # - Your request references an ARN that is malformed, or corresponds to a
  #   resource that isn't valid in the context of the request.
  class InvalidRequestException < ServiceError
    cbor_error InvalidRequestExceptionPayload, message: message
  end

  struct InvalidResourcePolicyExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The policy statement failed validation.
  class InvalidResourcePolicyException < ServiceError
    cbor_error InvalidResourcePolicyExceptionPayload, message: message
  end

  struct InvalidTokenExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The token you provided is stale or isn't valid for the operation.
  class InvalidTokenException < ServiceError
    cbor_error InvalidTokenExceptionPayload, message: message
  end

  # The object that defines an IPS engine rule group, for use in a Next
  # Generation policy. An IPS engine rule group provides threat-detection
  # rules that the IPS engine evaluates in the context of the traffic flow.
  # You provide the rules as a Suricata-compatible rule string. For more
  # information, see [Rule groups for a firewall using a Next Generation
  # policy](https://docs.aws.amazon.com/network-firewall/latest/developerguide/rule-groups-v2.html)
  # in the *Network Firewall Developer Guide*.
  class IpsRuleGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The stateful inspection criteria for the IPS engine rule group.
    member rules_source : AWS::NetworkFirewall::IpsRulesSource, "RulesSource", required: true

    # Settings that are available for use in the rules in the IPS engine
    # rule group.
    member rule_variables : AWS::NetworkFirewall::RuleVariables, "RuleVariables"

    # The list of a rule group's reference sets.
    member reference_sets : AWS::NetworkFirewall::ReferenceSets, "ReferenceSets"

    define_shape_methods
  end

  # A single entry in the IPS section of a Next Generation policy. An entry
  # either references an existing IPS engine rule group by ARN or embeds a
  # rule group directly in the policy. IPS section entries don't use a
  # priority.
  class IpsRuleGroupEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of an existing IPS engine rule group to
    # reference in this entry. Provide either `ResourceArn` to reference an
    # existing rule group or `InlineRuleGroup` to embed a rule group in the
    # policy.
    member resource_arn : ::String, "ResourceArn"

    # An IPS engine rule group defined directly in the policy, instead of
    # referenced by ARN. Provide either `InlineRuleGroup` to embed a rule
    # group or `ResourceArn` to reference an existing rule group.
    member inline_rule_group : AWS::NetworkFirewall::IpsRuleGroup, "InlineRuleGroup"

    # The setting that allows the policy owner to change the behavior of the
    # IPS engine rule group within this policy, such as changing a managed
    # rule group's action from `DROP` to `ALERT`.
    member override : AWS::NetworkFirewall::IpsRuleGroupOverride, "Override"

    define_shape_methods
  end

  # The setting that allows the policy owner to change the behavior of an
  # IPS engine rule group within a Next Generation policy.
  class IpsRuleGroupOverride
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The action that changes the rule group from `DROP` to `ALERT`. This
    # only applies to managed rule groups.
    member action : (AWS::NetworkFirewall::OverrideAction | ::String), "Action", converter: AWS::NetworkFirewall::Converters::OverrideAction

    define_shape_methods
  end

  # The source of the rules for an IPS engine rule group.
  class IpsRulesSource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # IPS engine rules, provided as a single Suricata-compatible rule
    # string. For the rule format, see [Rules
    # Format](https://suricata.readthedocs.io/en/suricata-8.0.3/rules/intro.html)
    # on the Suricata website.
    member rules_string : ::String, "RulesString"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Unable to perform the operation because doing so would violate a limit
  # setting.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  class ListAnalysisReportsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that you want Network Firewall to return
    # for this request. If more objects are available, in the response,
    # Network Firewall provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAnalysisReportsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The `id` and `ReportTime` associated with a requested analysis report.
    # Does not provide the status of the analysis report.
    member analysis_reports : ::Array(AWS::NetworkFirewall::AnalysisReport), "AnalysisReports"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListContainerAssociationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of objects that you want Network Firewall to return
    # for this request. If more objects are available, in the response,
    # Network Firewall provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListContainerAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The container association metadata objects for the account and Region.
    member container_associations : ::Array(AWS::NetworkFirewall::ContainerAssociationSummary), "ContainerAssociations"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListContextStoresRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that you want Network Firewall to return
    # for this request. If more objects are available, in the response,
    # Network Firewall provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListContextStoresResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The context stores that are associated with your firewalls.
    member context_stores : ::Array(AWS::NetworkFirewall::ContextStore), "ContextStores", required: true

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFirewallPoliciesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that you want Network Firewall to return
    # for this request. If more objects are available, in the response,
    # Network Firewall provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListFirewallPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The metadata for the firewall policies. Depending on your setting for
    # max results and the number of firewall policies that you have, this
    # might not be the full list.
    member firewall_policies : ::Array(AWS::NetworkFirewall::FirewallPolicyMetadata), "FirewallPolicies"

    define_shape_methods
  end

  class ListFirewallPoliciesV2Request
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that you want Network Firewall to return
    # for this request. If more objects are available, in the response,
    # Network Firewall provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListFirewallPoliciesV2Response
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The metadata for the Next Generation policies. Depending on your
    # setting for max results and the number of firewall policies that you
    # have, this might not be the full list.
    member firewall_policies_v2 : ::Array(AWS::NetworkFirewall::FirewallPolicyV2Metadata), "FirewallPoliciesV2", required: true

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFirewallsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The unique identifiers of the VPCs that you want Network Firewall to
    # retrieve the firewalls for. Leave this blank to retrieve all firewalls
    # that you have defined.
    member vpc_ids : ::Array(::String), "VpcIds"

    # The maximum number of objects that you want Network Firewall to return
    # for this request. If more objects are available, in the response,
    # Network Firewall provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    # Specifies the firewall type to filter the results by. You can specify
    # one of the following values:
    #
    # - `IGW_FIREWALL` - Returns only internet gateway firewalls, which
    #   Amazon Web Services Network Security Manager creates and manages for
    #   your VPCs.
    # - `FIREWALL` - Returns only standard Network Firewall firewalls.
    #
    # If you don't specify a type, the default is to return firewalls of
    # both types.
    member firewall_type : (AWS::NetworkFirewall::FirewallType | ::String), "FirewallType", converter: AWS::NetworkFirewall::Converters::FirewallType

    define_shape_methods
  end

  class ListFirewallsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The firewall metadata objects for the VPCs that you specified.
    # Depending on your setting for max results and the number of firewalls
    # you have, a single call might not be the full list.
    member firewalls : ::Array(AWS::NetworkFirewall::FirewallMetadata), "Firewalls"

    define_shape_methods
  end

  class ListFlowOperationResultsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn", required: true

    # **Required.**
    # A unique identifier for the flow operation. This ID is returned in the
    # responses to start and list commands. You provide to describe
    # commands.
    member flow_operation_id : ::String, "FlowOperationId", required: true

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that you want Network Firewall to return
    # for this request. If more objects are available, in the response,
    # Network Firewall provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    # The name of the Availability Zone where the firewall is located. For
    # example, `us-east-2a`.
    #
    # Defines the scope a flow operation. You can use up to 20 filters to
    # configure a single flow operation.
    member availability_zone : ::String, "AvailabilityZone"

    # The ID of the Availability Zone where the firewall is located. For
    # example, `use2-az1`. Availability Zone IDs are the same in every
    # Amazon Web Services account, so use this parameter when you coordinate
    # resources across accounts. Specify either `AvailabilityZone` or
    # `AvailabilityZoneId`, not both. If you specify both, the request
    # fails.
    member availability_zone_id : ::String, "AvailabilityZoneId"

    # A unique identifier for the primary endpoint associated with a
    # firewall.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # The Amazon Resource Name (ARN) of a VPC endpoint association.
    member vpc_endpoint_association_arn : ::String, "VpcEndpointAssociationArn"

    define_shape_methods
  end

  class ListFlowOperationResultsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The name of the Availability Zone where the firewall is located. For
    # example, `us-east-2a`.
    #
    # Defines the scope a flow operation. You can use up to 20 filters to
    # configure a single flow operation.
    member availability_zone : ::String, "AvailabilityZone"

    # The ID of the Availability Zone where the firewall is located. For
    # example, `use2-az1`.
    member availability_zone_id : ::String, "AvailabilityZoneId"

    member vpc_endpoint_association_arn : ::String, "VpcEndpointAssociationArn"

    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # A unique identifier for the flow operation. This ID is returned in the
    # responses to start and list commands. You provide to describe
    # commands.
    member flow_operation_id : ::String, "FlowOperationId"

    # Returns the status of the flow operation. This string is returned in
    # the responses to start, list, and describe commands.
    #
    # If the status is `COMPLETED_WITH_ERRORS`, results may be returned with
    # any number of `Flows` missing from the response. If the status is
    # `FAILED`, `Flows` returned will be empty.
    member flow_operation_status : (AWS::NetworkFirewall::FlowOperationStatus | ::String), "FlowOperationStatus", converter: AWS::NetworkFirewall::Converters::FlowOperationStatus

    # If the asynchronous operation fails, Network Firewall populates this
    # with the reason for the error or failure. Options include `Flow
    # operation error` and `Flow timeout`.
    member status_message : ::String, "StatusMessage"

    # A timestamp indicating when the Suricata engine identified flows
    # impacted by an operation.
    member flow_request_timestamp : ::Time, "FlowRequestTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Any number of arrays, where each array is a single flow identified in
    # the scope of the operation. If multiple flows were in the scope of the
    # operation, multiple `Flows` arrays are returned.
    member flows : ::Array(AWS::NetworkFirewall::Flow), "Flows"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFlowOperationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn", required: true

    # The name of the Availability Zone where the firewall is located. For
    # example, `us-east-2a`.
    #
    # Defines the scope a flow operation. You can use up to 20 filters to
    # configure a single flow operation.
    member availability_zone : ::String, "AvailabilityZone"

    # The ID of the Availability Zone where the firewall is located. For
    # example, `use2-az1`. Availability Zone IDs are the same in every
    # Amazon Web Services account, so use this parameter when you coordinate
    # resources across accounts. Specify either `AvailabilityZone` or
    # `AvailabilityZoneId`, not both. If you specify both, the request
    # fails.
    member availability_zone_id : ::String, "AvailabilityZoneId"

    # The Amazon Resource Name (ARN) of a VPC endpoint association.
    member vpc_endpoint_association_arn : ::String, "VpcEndpointAssociationArn"

    # A unique identifier for the primary endpoint associated with a
    # firewall.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # An optional string that defines whether any or all operation types are
    # returned.
    member flow_operation_type : (AWS::NetworkFirewall::FlowOperationType | ::String), "FlowOperationType", converter: AWS::NetworkFirewall::Converters::FlowOperationType

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that you want Network Firewall to return
    # for this request. If more objects are available, in the response,
    # Network Firewall provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListFlowOperationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Flow operations let you manage the flows tracked in the flow table,
    # also known as the firewall table.
    #
    # A flow is network traffic that is monitored by a firewall, either by
    # stateful or stateless rules. For traffic to be considered part of a
    # flow, it must share Destination, DestinationPort, Direction, Protocol,
    # Source, and SourcePort.
    member flow_operations : ::Array(AWS::NetworkFirewall::FlowOperationMetadata), "FlowOperations"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourcesInContextStoreRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the context store. To get the identifiers of
    # the context stores that are associated with your firewalls, call
    # `ListContextStores`.
    member context_store_id : ::String, "ContextStoreId", required: true

    # Optional filters that limit the results to resources in a specific
    # Region, of a specific resource type, or both. If you specify both
    # filters, Network Firewall returns only the resources that match both.
    member filters : AWS::NetworkFirewall::ContextFilters, "Filters"

    # The maximum number of objects that you want Network Firewall to return
    # for this request. If more objects are available, in the response,
    # Network Firewall provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    #
    # A token is valid only for the same `ContextStoreId` and filters as the
    # request that returned it.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourcesInContextStoreResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resources that the context store records and that match your
    # filters.
    member resource_contexts : ::Array(AWS::NetworkFirewall::ResourceContext), "ResourceContexts", required: true

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRuleGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that you want Network Firewall to return
    # for this request. If more objects are available, in the response,
    # Network Firewall provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    # The scope of the request. The default setting of `ACCOUNT` or a
    # setting of `NULL` returns all of the rule groups in your account. A
    # setting of `MANAGED` returns all available managed rule groups.
    member scope : (AWS::NetworkFirewall::ResourceManagedStatus | ::String), "Scope", converter: AWS::NetworkFirewall::Converters::ResourceManagedStatus

    # Indicates the general category of the Amazon Web Services managed rule
    # group.
    member managed_type : (AWS::NetworkFirewall::ResourceManagedType | ::String), "ManagedType", converter: AWS::NetworkFirewall::Converters::ResourceManagedType

    # Filters the results to show only rule groups with the specified
    # subscription status. Use this to find subscribed or unsubscribed rule
    # groups.
    member subscription_status : (AWS::NetworkFirewall::SubscriptionStatus | ::String), "SubscriptionStatus", converter: AWS::NetworkFirewall::Converters::SubscriptionStatus

    # Indicates whether the rule group is stateless or stateful. If the rule
    # group is stateless, it contains stateless rules. If it is stateful, it
    # contains stateful rules.
    member type_ : (AWS::NetworkFirewall::RuleGroupType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::RuleGroupType

    define_shape_methods
  end

  class ListRuleGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The rule group metadata objects that you've defined. Depending on your
    # setting for max results and the number of rule groups, this might not
    # be the full list.
    member rule_groups : ::Array(AWS::NetworkFirewall::RuleGroupMetadata), "RuleGroups"

    define_shape_methods
  end

  class ListTLSInspectionConfigurationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that you want Network Firewall to return
    # for this request. If more objects are available, in the response,
    # Network Firewall provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTLSInspectionConfigurationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The TLS inspection configuration metadata objects that you've defined.
    # Depending on your setting for max results and the number of TLS
    # inspection configurations, this might not be the full list.
    member tls_inspection_configurations : ::Array(AWS::NetworkFirewall::TLSInspectionConfigurationMetadata), "TLSInspectionConfigurations"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that you want Network Firewall to return
    # for this request. If more objects are available, in the response,
    # Network Firewall provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The tags that are associated with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    define_shape_methods
  end

  class ListVpcEndpointAssociationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that you want Network Firewall to return
    # for this request. If more objects are available, in the response,
    # Network Firewall provides a `NextToken` value that you can use in a
    # subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # If you don't specify this, Network Firewall retrieves all VPC endpoint
    # associations that you have defined.
    member firewall_arn : ::String, "FirewallArn"

    define_shape_methods
  end

  class ListVpcEndpointAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Network Firewall returns a `NextToken` value in
    # the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    # The VPC endpoint assocation metadata objects for the firewall that you
    # specified. If you didn't specify a firewall, this is all VPC endpoint
    # associations that you have defined.
    #
    # Depending on your setting for max results and the number of firewalls
    # you have, a single call might not be the full list.
    member vpc_endpoint_associations : ::Array(AWS::NetworkFirewall::VpcEndpointAssociationMetadata), "VpcEndpointAssociations"

    define_shape_methods
  end

  # Open port for taking HTTP or HTTPS traffic.
  class ListenerProperty
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Port for processing traffic.
    member port : ::Int32, "Port"

    # Selection of HTTP or HTTPS traffic.
    member type_ : (AWS::NetworkFirewall::ListenerPropertyType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::ListenerPropertyType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::ListenerPropertyType, ListenerPropertyType,
    {Http, "HTTP", ""},
    {Https, "HTTPS", ""},
  )

  # Defines where Network Firewall sends logs for the firewall for one log
  # type. This is used in LoggingConfiguration. You can send each type of
  # log to an Amazon S3 bucket, a CloudWatch log group, or a Firehose
  # delivery stream.
  #
  # Network Firewall generates logs for stateful rule groups. You can save
  # alert, flow, and TLS log types.
  class LogDestinationConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of log to record. You can record the following types of logs
    # from your Network Firewall stateful engine.
    #
    # - `ALERT` - Logs for traffic that matches your stateful rules and that
    #   have an action that sends an alert. A stateful rule sends alerts for
    #   the rule actions DROP, ALERT, and REJECT. For more information, see
    #   StatefulRule.
    # - `FLOW` - Standard network traffic flow logs. The stateful rules
    #   engine records flow logs for all network traffic that it receives.
    #   Each flow log record captures the network flow for a specific
    #   standard stateless rule group.
    # - `TLS` - Logs for events that are related to TLS inspection. For more
    #   information, see [Inspecting SSL/TLS traffic with TLS inspection
    #   configurations](https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection-configurations.html)
    #   in the *Network Firewall Developer Guide*.
    member log_type : (AWS::NetworkFirewall::LogType | ::String), "LogType", converter: AWS::NetworkFirewall::Converters::LogType, required: true

    # **Required.**
    # The type of storage destination to send these logs to. You can send
    # logs to an Amazon S3 bucket, a CloudWatch log group, or a Firehose
    # delivery stream.
    member log_destination_type : (AWS::NetworkFirewall::LogDestinationType | ::String), "LogDestinationType", converter: AWS::NetworkFirewall::Converters::LogDestinationType, required: true

    # **Required.**
    # The named location for the logs, provided in a key:value mapping that
    # is specific to the chosen destination type.
    #
    # - For an Amazon S3 bucket, provide the name of the bucket, with key
    #   `bucketName`, and optionally provide a prefix, with key `prefix`.
    #   The following example specifies an Amazon S3 bucket named
    #   `DOC-EXAMPLE-BUCKET` and the prefix `alerts`: `"LogDestination": {
    #   "bucketName": "DOC-EXAMPLE-BUCKET", "prefix": "alerts" }`
    # - For a CloudWatch log group, provide the name of the CloudWatch log
    #   group, with key `logGroup`. The following example specifies a log
    #   group named `alert-log-group`: `"LogDestination": { "logGroup":
    #   "alert-log-group" }`
    # - For a Firehose delivery stream, provide the name of the delivery
    #   stream, with key `deliveryStream`. The following example specifies a
    #   delivery stream named `alert-delivery-stream`: `"LogDestination": {
    #   "deliveryStream": "alert-delivery-stream" }`
    member log_destination : ::Hash(::String, ::String), "LogDestination", required: true

    define_shape_methods
  end

  struct LogDestinationPermissionExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Unable to send logs to a configured logging destination.
  class LogDestinationPermissionException < ServiceError
    cbor_error LogDestinationPermissionExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::LogDestinationType, LogDestinationType,
    {S3, "S3", ""},
    {CloudwatchLogs, "CloudWatchLogs", ""},
    {KinesisDataFirehose, "KinesisDataFirehose", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::LogType, LogType,
    {Alert, "ALERT", ""},
    {Flow, "FLOW", ""},
    {Tls, "TLS", ""},
  )

  # Defines how Network Firewall performs logging for a Firewall.
  class LoggingConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Defines the logging destinations for the logs for a firewall. Network
    # Firewall generates logs for stateful rule groups.
    member log_destination_configs : ::Array(AWS::NetworkFirewall::LogDestinationConfig), "LogDestinationConfigs", required: true

    define_shape_methods
  end

  # Criteria for Network Firewall to use to inspect an individual packet in
  # stateless rule inspection. Each match attributes set can include one or
  # more items such as IP address, CIDR range, port number, protocol, and
  # TCP flags.
  class MatchAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The source IP addresses and address ranges to inspect for, in CIDR
    # notation. If not specified, this matches with any source address.
    member sources : ::Array(AWS::NetworkFirewall::Address), "Sources"

    # The destination IP addresses and address ranges to inspect for, in
    # CIDR notation. If not specified, this matches with any destination
    # address.
    member destinations : ::Array(AWS::NetworkFirewall::Address), "Destinations"

    # The source port to inspect for. You can specify an individual port,
    # for example `1994` and you can specify a port range, for example
    # `1990:1994`. To match with any port, specify `ANY`.
    #
    # If not specified, this matches with any source port.
    #
    # This setting is only used for protocols 6 (TCP) and 17 (UDP).
    member source_ports : ::Array(AWS::NetworkFirewall::PortRange), "SourcePorts"

    # The destination port to inspect for. You can specify an individual
    # port, for example `1994` and you can specify a port range, for example
    # `1990:1994`. To match with any port, specify `ANY`.
    #
    # This setting is only used for protocols 6 (TCP) and 17 (UDP).
    member destination_ports : ::Array(AWS::NetworkFirewall::PortRange), "DestinationPorts"

    # The protocols to inspect for, specified using the assigned internet
    # protocol number (IANA) for each protocol. If not specified, this
    # matches with any protocol.
    member protocols : ::Array(::Int32), "Protocols"

    # The TCP flags and masks to inspect for. If not specified, this matches
    # with any settings. This setting is only used for protocol 6 (TCP).
    member tcp_flags : ::Array(AWS::NetworkFirewall::TCPFlagField), "TCPFlags"

    define_shape_methods
  end

  # The NAT gateway that's attached to a proxy mode firewall in an
  # Availability Zone, and the status of the attachment. Traffic that the
  # firewall allows in the Availability Zone leaves through this NAT
  # gateway.
  class NatGatewayAttachment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the NAT gateway.
    member nat_gateway_id : ::String, "NatGatewayId", required: true

    # **Required.**
    # The status of the NAT gateway attachment. `READY` means that the NAT
    # gateway is attached and the firewall can send traffic through it.
    # Other values are `CREATING`, `UPDATING`, `DELETING`, and `FAILED`.
    member status : (AWS::NetworkFirewall::NatGatewayAttachmentStatus | ::String), "Status", converter: AWS::NetworkFirewall::Converters::NatGatewayAttachmentStatus, required: true

    # The reason that Network Firewall couldn't create or attach the NAT
    # gateway, if it couldn't.
    member status_message : ::String, "StatusMessage"

    # The proxy DNS name of the firewall in this Availability Zone. This is
    # the same as the `DnsName` of the firewall's `Attachment`.
    member dns_name : ::String, "DnsName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::NatGatewayAttachmentStatus, NatGatewayAttachmentStatus,
    {Creating, "CREATING", ""},
    {Ready, "READY", ""},
    {Updating, "UPDATING", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
  )

  # A NAT gateway that Network Firewall creates for a proxy mode firewall in
  # one Availability Zone. You use this in `CreateFirewall` and
  # `AssociateSubnets`.
  #
  # To create a public NAT gateway, specify `AllocationIds`, and one
  # `PrivateIps` address for each Elastic IP address. To create a private
  # NAT gateway, specify only `PrivateIps`. You must specify at least one of
  # them. Each Elastic IP address and private IP address can appear only
  # once in a request.
  #
  # The NAT gateway is a resource in your account. To change its IP
  # addresses, use Amazon EC2 NAT gateway actions.
  class NatGatewayCreateMapping
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the subnet where Network Firewall creates the NAT gateway.
    # The subnet must be in the firewall's VPC and can't be one of the
    # firewall endpoint subnets. Each mapping must be in a different
    # Availability Zone.
    member subnet_id : ::String, "SubnetId", required: true

    # The allocation IDs of the Elastic IP addresses for a public NAT
    # gateway, from 1 to 8. For each allocation ID, specify one address in
    # `PrivateIps`. If you don't specify this, Network Firewall creates a
    # private NAT gateway.
    member allocation_ids : ::Array(::String), "AllocationIds"

    # The private IPv4 addresses of the NAT gateway. The addresses must be
    # in the subnet that you specify and can't be the subnet's reserved
    # addresses.
    #
    # For a public NAT gateway, you must specify exactly one address for
    # each Elastic IP address in `AllocationIds`, even if you specify only
    # one. For a private NAT gateway, specify from 1 to 8 addresses. The
    # first address is the primary address.
    member private_ips : ::Array(::String), "PrivateIps"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::OverrideAction, OverrideAction,
    {DropToAlert, "DROP_TO_ALERT", ""},
  )

  # Provides configuration status for a single policy or rule group that is
  # used for a firewall endpoint. Network Firewall provides each endpoint
  # with the rules that are configured in the firewall policy. Each time you
  # add a subnet or modify the associated firewall policy, Network Firewall
  # synchronizes the rules in the endpoint, so it can properly filter
  # network traffic. This is part of a SyncState for a firewall.
  class PerObjectStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether this object is in sync with the version indicated in
    # the update token.
    member sync_status : (AWS::NetworkFirewall::PerObjectSyncStatus | ::String), "SyncStatus", converter: AWS::NetworkFirewall::Converters::PerObjectSyncStatus

    # The current version of the object that is either in sync or pending
    # synchronization.
    member update_token : ::String, "UpdateToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::PerObjectSyncStatus, PerObjectSyncStatus,
    {Pending, "PENDING", ""},
    {InSync, "IN_SYNC", ""},
    {CapacityConstrained, "CAPACITY_CONSTRAINED", ""},
    {NotSubscribed, "NOT_SUBSCRIBED", ""},
    {Deprecated, "DEPRECATED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::PolicyDefaultAction, PolicyDefaultAction,
    {Drop, "DROP", ""},
    {Accept, "ACCEPT", ""},
    {Reject, "REJECT", ""},
    {Alert, "ALERT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::PolicyMode, PolicyMode,
    {Enforce, "ENFORCE", ""},
    {Monitor, "MONITOR", ""},
  )

  # Contains variables that you can use to override default Suricata
  # settings in your firewall policy.
  class PolicyVariables
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IPv4 or IPv6 addresses in CIDR notation to use for the Suricata
    # `HOME_NET` variable. If your firewall uses an inspection VPC, you
    # might want to override the `HOME_NET` variable with the CIDRs of your
    # home networks. If you don't override `HOME_NET` with your own CIDRs,
    # Network Firewall by default uses the CIDR of your inspection VPC.
    member rule_variables : ::Hash(::String, AWS::NetworkFirewall::IPSet), "RuleVariables"

    define_shape_methods
  end

  # A single port range specification. This is used for source and
  # destination port ranges in the stateless rule MatchAttributes,
  # `SourcePorts`, and `DestinationPorts` settings.
  class PortRange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The lower limit of the port range. This must be less than or equal to
    # the `ToPort` specification.
    member from_port : ::Int32, "FromPort", default: 0, required: true

    # **Required.**
    # The upper limit of the port range. This must be greater than or equal
    # to the `FromPort` specification.
    member to_port : ::Int32, "ToPort", default: 0, required: true

    define_shape_methods
  end

  # A set of port ranges for use in the rules in a rule group.
  class PortSet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The set of port ranges.
    member definition : ::Array(::String), "Definition"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::ProxyModifyState, ProxyModifyState,
    {Modifying, "MODIFYING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # The proxy settings of a proxy mode firewall: the ports and protocols on
  # which the firewall's proxy listens for traffic, and optionally your own
  # domain name and certificate.
  class ProxySettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The listeners of the firewall's proxy. Specify at least one listener,
    # and at most one HTTP listener and one HTTPS listener. Each listener
    # needs a port from 1 to 65535, and the two listeners must use different
    # ports.
    #
    # If you don't specify listeners when you create the firewall, the
    # firewall listens for HTTP on port 3128 and HTTPS on port 8443.
    member listener_properties : ::Array(AWS::NetworkFirewall::ListenerProperty), "ListenerProperties", required: true

    # The Amazon Resource Name (ARN) of the certificate that the firewall's
    # HTTPS proxy listener presents to clients. The certificate must be an
    # Certificate Manager (ACM) certificate in the same account and Region
    # as the firewall. Its subject alternative names must cover
    # `DomainName`, either exactly or with a wildcard that matches exactly
    # one label. For example, `*.example.com` covers `proxy.example.com`. If
    # you don't specify this, Network Firewall uses a certificate that it
    # manages for a domain name that it generates.
    #
    # You manage and renew the certificate in ACM, and Network Firewall uses
    # renewed certificates automatically. While the firewall uses the
    # certificate, you can't delete it from ACM. Your clients must trust the
    # certificate's certificate authority.
    #
    # If you specify `CertificateArn`, you must also specify `DomainName`.
    # You can set them only when you create the firewall. When you call
    # `UpdateProxySettings`, specify the same values.
    member certificate_arn : ::String, "CertificateArn"

    # The domain name that your clients use to reach the firewall's proxy.
    # The name must have at least two labels and at most 253 characters. It
    # can't contain a wildcard or use the
    # `proxy-id.nfw.region.amazonaws.com` format, and the certificate in
    # `CertificateArn` must cover it. If you don't specify this, Network
    # Firewall generates a domain name.
    #
    # Network Firewall creates the Route 53 private hosted zones that
    # resolve this name to the firewall endpoints, so you don't need to
    # configure DNS. A VPC can have only one private hosted zone with a
    # given name. If a VPC that the firewall serves already has one with
    # this name, Network Firewall can't set up the Availability Zones in
    # that VPC.
    #
    # If you specify `DomainName`, you must also specify `CertificateArn`.
    # You can set them only when you create the firewall. When you call
    # `UpdateProxySettings`, specify the same values.
    member domain_name : ::String, "DomainName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::ProxyState, ProxyState,
    {Attaching, "ATTACHING", ""},
    {Attached, "ATTACHED", ""},
    {Detaching, "DETACHING", ""},
    {Detached, "DETACHED", ""},
    {AttachFailed, "ATTACH_FAILED", ""},
    {DetachFailed, "DETACH_FAILED", ""},
  )

  # Stateless inspection criteria that publishes the specified metrics to
  # Amazon CloudWatch for the matching packet. This setting defines a
  # CloudWatch dimension value to be published.
  class PublishMetricAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member dimensions : ::Array(AWS::NetworkFirewall::Dimension), "Dimensions", required: true

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the account that you want to share
    # your Network Firewall resources with.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The IAM policy statement that lists the accounts that you want to
    # share your Network Firewall resources with and the operations that you
    # want the accounts to be able to perform.
    #
    # For a rule group resource, you can specify the following operations in
    # the Actions section of the statement:
    #
    # - network-firewall:CreateFirewallPolicy
    # - network-firewall:UpdateFirewallPolicy
    # - network-firewall:ListRuleGroups
    #
    # For a firewall policy resource, you can specify the following
    # operations in the Actions section of the statement:
    #
    # - network-firewall:AssociateFirewallPolicy
    # - network-firewall:ListFirewallPolicies
    #
    # For a firewall resource, you can specify the following operations in
    # the Actions section of the statement:
    #
    # - network-firewall:CreateVpcEndpointAssociation
    # - network-firewall:DescribeFirewallMetadata
    # - network-firewall:ListFirewalls
    #
    # In the Resource section of the statement, you specify the ARNs for the
    # Network Firewall resources that you want to share with the account
    # that you specified in `Arn`.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Contains a set of IP set references.
  class ReferenceSets
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of IP set references.
    member ip_set_references : ::Hash(::String, AWS::NetworkFirewall::IPSetReference), "IPSetReferences"

    define_shape_methods
  end

  class RejectNetworkFirewallTransitGatewayAttachmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Required. The unique identifier of the transit gateway attachment to
    # reject. This ID is returned in the response when creating a transit
    # gateway-attached firewall.
    member transit_gateway_attachment_id : ::String, "TransitGatewayAttachmentId", required: true

    define_shape_methods
  end

  class RejectNetworkFirewallTransitGatewayAttachmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the transit gateway attachment that was
    # rejected.
    member transit_gateway_attachment_id : ::String, "TransitGatewayAttachmentId", required: true

    # **Required.**
    # The current status of the transit gateway attachment. Valid values
    # are:
    #
    # - `CREATING` - The attachment is being created
    # - `DELETING` - The attachment is being deleted
    # - `DELETED` - The attachment has been deleted
    # - `FAILED` - The attachment creation has failed and cannot be
    #   recovered
    # - `ERROR` - The attachment is in an error state that might be
    #   recoverable
    # - `READY` - The attachment is active and processing traffic
    # - `PENDING_ACCEPTANCE` - The attachment is waiting to be accepted
    # - `REJECTING` - The attachment is in the process of being rejected
    # - `REJECTED` - The attachment has been rejected
    #
    # For information about troubleshooting endpoint failures, see
    # [Troubleshooting firewall endpoint
    # failures](https://docs.aws.amazon.com/network-firewall/latest/developerguide/firewall-troubleshooting-endpoint-failures.html)
    # in the *Network Firewall Developer Guide*.
    member transit_gateway_attachment_status : (AWS::NetworkFirewall::TransitGatewayAttachmentStatus | ::String), "TransitGatewayAttachmentStatus", converter: AWS::NetworkFirewall::Converters::TransitGatewayAttachmentStatus, required: true

    define_shape_methods
  end

  # A resource that a context store records, which
  # `ListResourcesInContextStore` returns.
  class ResourceContext
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the resource, for example `vpc-1234567890abcdef0`,
    # `subnet-1234567890abcdef0`, `sg-1234567890abcdef0`, or
    # `tgw-attach-1234567890abcdef0`.
    member public_id : ::String, "PublicId", required: true

    # The kind of context that the context store records for the resource.
    # Valid values:
    #
    # - `ResourceId` - A VPC.
    # - `SegmentId` - A security group.
    # - `Subnet` - A subnet.
    # - `Attachment` - A transit gateway attachment.
    member context_type : (AWS::NetworkFirewall::ContextType | ::String), "ContextType", converter: AWS::NetworkFirewall::Converters::ContextType

    # The Amazon Web Services Region of the resource.
    member region : ::String, "Region"

    # The Availability Zone of the resource. Present for subnets.
    member availability_zone : ::String, "AvailabilityZone"

    # The type of the transit gateway attachment. Present for attachments.
    member attachment_type : ::String, "AttachmentType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::ResourceManagedStatus, ResourceManagedStatus,
    {Managed, "MANAGED", ""},
    {Account, "ACCOUNT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::ResourceManagedType, ResourceManagedType,
    {AwsManagedThreatSignatures, "AWS_MANAGED_THREAT_SIGNATURES", ""},
    {AwsManagedDomainLists, "AWS_MANAGED_DOMAIN_LISTS", ""},
    {ActiveThreatDefense, "ACTIVE_THREAT_DEFENSE", ""},
    {PartnerManaged, "PARTNER_MANAGED", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Unable to locate a resource using the parameters that you provided.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  struct ResourceOwnerCheckExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Unable to change the resource because your account doesn't own it.
  class ResourceOwnerCheckException < ServiceError
    cbor_error ResourceOwnerCheckExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::ResourceStatus, ResourceStatus,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Error, "ERROR", ""},
    {Updating, "UPDATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::ResourceType, ResourceType,
    {SecurityGroup, "SecurityGroup", ""},
    {Vpc, "VPC", ""},
    {Subnet, "Subnet", ""},
    {TgwAttachment, "TGWAttachment", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::RevocationCheckAction, RevocationCheckAction,
    {Pass, "PASS", ""},
    {Drop, "DROP", ""},
    {Reject, "REJECT", ""},
  )

  # The policy-level configuration for resolved IP validation. When you set
  # this on a firewall policy, you require that the destination IP address
  # of a connection is one that the Amazon Route 53 Resolver returned in a
  # DNS response for a domain. The Route 53 Resolver must have returned the
  # response in a VPC that's associated with the Route 53 Resolver DNS
  # Firewall rule group identified by `DNSFirewallRuleGroupId`. At the
  # policy level, this verifies that the destination IP address was resolved
  # for some domain. To match specific domains, also configure stateful rule
  # groups that use the `AWS_ROUTE_53_RESOLVED_DOMAIN` target type or the
  # `aws_route_53_resolved_domain` rule keyword.
  #
  # **Important:**
  #
  # Enabling or disabling resolved IP validation, or changing
  # `DNSFirewallRuleGroupId`, may require a restart of the stateful engine
  # in order to apply the change. When this occurs, existing connections
  # will be treated according to your stream exception policy configuration.
  # Changes to `Action`, `DNSExpiryExceptionPolicy`, `SourceIPRanges`, and
  # `BypassDestinationValidationIPRanges` don't require a restart.
  class Route53ResolvedIPValidation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The action that Network Firewall takes for a connection whose
    # destination IP address fails resolved IP validation. A destination IP
    # address fails validation when the Route 53 Resolver didn't return it
    # in a DNS response in an associated VPC. Valid values are the
    # following:
    #
    # - `ALERT` – Tags the matching connection in the firewall's flow logs
    #   without blocking it, when you enable logging. Use this to observe
    #   the effect of resolved IP validation before you enforce it.
    # - `DROP` – Silently blocks the connection without sending any
    #   response to the client.
    # - `REJECT` – Blocks the connection and sends a TCP reset (RST) to
    #   the client. Because a TCP reset applies only to TCP connections,
    #   Network Firewall drops non-TCP traffic instead of resetting it.
    member action : (AWS::NetworkFirewall::Route53ResolvedIPValidationAction | ::String), "Action", converter: AWS::NetworkFirewall::Converters::Route53ResolvedIPValidationAction, required: true

    # **Required.**
    # The ID of the Route 53 Resolver DNS Firewall rule group that
    # determines which VPCs' DNS resolutions count for resolved IP
    # validation. A destination IP address counts as resolved for a domain
    # only when the Route 53 Resolver returned it in a DNS response within a
    # VPC that's associated with this rule group. Associate the rule group
    # with the VPCs that send traffic to the firewall. The ID must match the
    # pattern `^rslvr-frg-[0-9a-f]+$`. It must also exist and be accessible
    # from your account. Network Firewall validates this when you create or
    # update the policy.
    #
    # Changing this value swaps the managed rule group association. Network
    # Firewall processes the swap asynchronously. Each policy can have only
    # one managed Route 53 Resolver DNS Firewall association. While a swap
    # is in progress, Network Firewall rejects further changes to this
    # setting. Wait until the swap completes, then retry. The change may
    # also require a restart of the stateful engine. When this occurs,
    # existing connections will be treated according to your stream
    # exception policy configuration.
    member dns_firewall_rule_group_id : ::String, "DNSFirewallRuleGroupId", required: true

    # **Required.**
    # The action that Network Firewall takes when the DNS resolution
    # recorded for a destination IP address has expired from the resolved IP
    # cache. This applies when Network Firewall still sees traffic to that
    # IP address after the expiry. Network Firewall keeps a resolution for
    # longer than the DNS record's time to live (TTL). Valid values are the
    # following:
    #
    # - `CONTINUE` – Treats the expired resolution as still valid and
    #   doesn't block the connection because of expiry.
    # - `DROP` – Silently blocks traffic to the IP address after its
    #   resolution has expired, without sending any response to the client.
    # - `REJECT` – Blocks traffic to the IP address after its resolution
    #   has expired and sends a TCP reset (RST) to the client. Network
    #   Firewall drops non-TCP traffic instead of resetting it.
    member dns_expiry_exception_policy : (AWS::NetworkFirewall::DNSExpiryExceptionPolicy | ::String), "DNSExpiryExceptionPolicy", converter: AWS::NetworkFirewall::Converters::DNSExpiryExceptionPolicy, required: true

    # The destination IP address ranges that are exempt from the
    # policy-level resolved IP check. Network Firewall doesn't apply the
    # `Action` in this configuration to a connection whose destination falls
    # in these ranges, even if the Route 53 Resolver didn't return that IP
    # address in an associated VPC. Specify each entry as an IPv4 or IPv6
    # address or CIDR range, up to 100 entries.
    #
    # This exemption applies only to the policy-level check. Stateful rules
    # that use the `AWS_ROUTE_53_RESOLVED_DOMAIN` target type or the
    # `aws_route_53_resolved_domain` keyword still evaluate connections to
    # these destinations and match them independently of this list.
    member bypass_destination_validation_ip_ranges : ::Array(AWS::NetworkFirewall::Address), "BypassDestinationValidationIPRanges"

    # The client source IP address ranges whose connections are subject to
    # resolved IP validation. Specify each entry as an IPv4 or IPv6 address
    # or CIDR range, up to 100 entries. If you omit this field, resolved IP
    # validation applies to the CIDR ranges of the firewall's VPC and of any
    # additional VPCs attached to the firewall. Specifying an empty list is
    # not the same as omitting the field: an empty list means that Network
    # Firewall doesn't validate any source addresses.
    #
    # This scope applies to the policy-level check only. Stateful rules that
    # use the `AWS_ROUTE_53_RESOLVED_DOMAIN` target type or the
    # `aws_route_53_resolved_domain` keyword still evaluate their
    # destinations regardless of `SourceIPRanges`.
    member source_ip_ranges : ::Array(AWS::NetworkFirewall::Address), "SourceIPRanges"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::Route53ResolvedIPValidationAction, Route53ResolvedIPValidationAction,
    {Reject, "REJECT", ""},
    {Drop, "DROP", ""},
    {Alert, "ALERT", ""},
  )

  # The inspection criteria and action for a single stateless rule. Network
  # Firewall inspects each packet for the specified matching criteria. When
  # a packet matches the criteria, Network Firewall performs the rule's
  # actions on the packet.
  class RuleDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Criteria for Network Firewall to use to inspect an individual packet
    # in stateless rule inspection. Each match attributes set can include
    # one or more items such as IP address, CIDR range, port number,
    # protocol, and TCP flags.
    member match_attributes : AWS::NetworkFirewall::MatchAttributes, "MatchAttributes", required: true

    # **Required.**
    # The actions to take on a packet that matches one of the stateless rule
    # definition's match attributes. You must specify a standard action and
    # you can add custom actions.
    #
    # **Note:**
    #
    # Network Firewall only forwards a packet for stateful rule inspection
    # if you specify `aws:forward_to_sfe` for a rule that the packet
    # matches, or if the packet doesn't match any stateless rule and you
    # specify `aws:forward_to_sfe` for the `StatelessDefaultActions` setting
    # for the FirewallPolicy.
    #
    # For every rule, you must specify exactly one of the following standard
    # actions.
    #
    # - **aws:pass** - Discontinues all inspection of the packet and permits
    #   it to go to its intended destination.
    # - **aws:drop** - Discontinues all inspection of the packet and blocks
    #   it from going to its intended destination.
    # - **aws:forward_to_sfe** - Discontinues stateless inspection of the
    #   packet and forwards it to the stateful rule engine for inspection.
    #
    # Additionally, you can specify a custom action. To do this, you define
    # a custom action by name and type, then provide the name you've
    # assigned to the action in this `Actions` setting. For information
    # about the options, see CustomAction.
    #
    # To provide more than one action in this setting, separate the settings
    # with a comma. For example, if you have a custom `PublishMetrics`
    # action that you've named `MyMetricsAction`, then you could specify the
    # standard action `aws:pass` and the custom action with
    # `[“aws:pass”, “MyMetricsAction”]`.
    member actions : ::Array(::String), "Actions", required: true

    define_shape_methods
  end

  # The object that defines the rules in a rule group. This, along with
  # RuleGroupResponse, define the rule group. You can retrieve all objects
  # for a rule group by calling DescribeRuleGroup.
  #
  # Network Firewall uses a rule group to inspect and control network
  # traffic. You define stateless rule groups to inspect individual packets
  # and you define stateful rule groups to inspect packets in the context of
  # their traffic flow.
  #
  # To use a rule group, you include it by reference in an Network Firewall
  # firewall policy, then you use the policy in a firewall. You can
  # reference a rule group from more than one firewall policy, and you can
  # use a firewall policy in more than one firewall.
  class RuleGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The stateful rules or stateless rules for the rule group.
    member rules_source : AWS::NetworkFirewall::RulesSource, "RulesSource", required: true

    # Settings that are available for use in the rules in the rule group.
    # You can only use these for stateful rule groups.
    member rule_variables : AWS::NetworkFirewall::RuleVariables, "RuleVariables"

    # The list of a rule group's reference sets.
    member reference_sets : AWS::NetworkFirewall::ReferenceSets, "ReferenceSets"

    # Additional options governing how Network Firewall handles stateful
    # rules. The policies where you use your stateful rule group must have
    # stateful rule options settings that are compatible with these
    # settings. Some limitations apply; for more information, see [Strict
    # evaluation
    # order](https://docs.aws.amazon.com/network-firewall/latest/developerguide/suricata-limitations-caveats.html)
    # in the *Network Firewall Developer Guide*.
    member stateful_rule_options : AWS::NetworkFirewall::StatefulRuleOptions, "StatefulRuleOptions"

    define_shape_methods
  end

  # High-level information about a rule group, returned by ListRuleGroups.
  # You can use the information provided in the metadata to retrieve and
  # manage a rule group.
  class RuleGroupMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the rule group. You can't change the name of a
    # rule group after you create it.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the rule group.
    member arn : ::String, "Arn"

    # The name of the Amazon Web Services Marketplace seller that provides
    # this rule group.
    member vendor_name : ::String, "VendorName"

    define_shape_methods
  end

  # The high-level properties of a rule group. This, along with the
  # RuleGroup, define the rule group. You can retrieve all objects for a
  # rule group by calling DescribeRuleGroup.
  class RuleGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule group.
    #
    # **Note:**
    #
    # If this response is for a create request that had `DryRun` set to
    # `TRUE`, then this ARN is a placeholder that isn't attached to a valid
    # resource.
    member rule_group_arn : ::String, "RuleGroupArn", required: true

    # **Required.**
    # The descriptive name of the rule group. You can't change the name of a
    # rule group after you create it.
    member rule_group_name : ::String, "RuleGroupName", required: true

    # **Required.**
    # The unique identifier for the rule group.
    member rule_group_id : ::String, "RuleGroupId", required: true

    # A description of the rule group.
    member description : ::String, "Description"

    # Indicates the type of the rule group. Valid values are:
    #
    # - `STATELESS` - Stateless rules, for use in a Classic Network Firewall
    #   policy.
    # - `STATEFUL` - Stateful rules, for use in a Classic Network Firewall
    #   policy.
    # - `FIREWALL` - Firewall engine rules, for use in a Next Generation
    #   policy.
    # - `IPS` - IPS engine rules, for use in a Next Generation policy.
    member type_ : (AWS::NetworkFirewall::RuleGroupType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::RuleGroupType

    # The maximum operating resources that this rule group can use. Rule
    # group capacity is fixed at creation. When you update a rule group, you
    # are limited to this capacity. When you reference a rule group from a
    # firewall policy, Network Firewall reserves this capacity for the rule
    # group.
    #
    # You can retrieve the capacity that would be required for a rule group
    # before you create the rule group by calling CreateRuleGroup with
    # `DryRun` set to `TRUE`.
    member capacity : ::Int32, "Capacity"

    # Detailed information about the current status of a rule group.
    member rule_group_status : (AWS::NetworkFirewall::ResourceStatus | ::String), "RuleGroupStatus", converter: AWS::NetworkFirewall::Converters::ResourceStatus

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    # The number of capacity units currently consumed by the rule group
    # rules.
    member consumed_capacity : ::Int32, "ConsumedCapacity"

    # The number of firewall policies that use this rule group.
    member number_of_associations : ::Int32, "NumberOfAssociations"

    # A complex type that contains the Amazon Web Services KMS encryption
    # configuration settings for your rule group.
    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    # A complex type that contains metadata about the rule group that your
    # own rule group is copied from. You can use the metadata to track the
    # version updates made to the originating rule group.
    member source_metadata : AWS::NetworkFirewall::SourceMetadata, "SourceMetadata"

    # The Amazon Resource Name (ARN) of the Amazon Simple Notification
    # Service SNS topic that's used to record changes to the managed rule
    # group. You can subscribe to the SNS topic to receive notifications
    # when the managed rule group is modified, such as for new versions and
    # for version expiration. For more information, see the [Amazon Simple
    # Notification Service Developer
    # Guide.](https://docs.aws.amazon.com/sns/latest/dg/welcome.html).
    member sns_topic : ::String, "SnsTopic"

    # The last time that the rule group was changed.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The list of analysis results for `AnalyzeRuleGroup`. If you set
    # `AnalyzeRuleGroup` to `TRUE` in CreateRuleGroup, UpdateRuleGroup, or
    # DescribeRuleGroup, Network Firewall analyzes the rule group and
    # identifies the rules that might adversely effect your firewall's
    # functionality. For example, if Network Firewall detects a rule that's
    # routing traffic asymmetrically, which impacts the service's ability to
    # properly process traffic, the service includes the rule in the list of
    # analysis results.
    member analysis_results : ::Array(AWS::NetworkFirewall::AnalysisResult), "AnalysisResults"

    # A complex type containing the currently selected rule option fields
    # that will be displayed for rule summarization returned by
    # DescribeRuleGroupSummary.
    #
    # - The `RuleOptions` specified in SummaryConfiguration
    # - Rule metadata organization preferences
    member summary_configuration : AWS::NetworkFirewall::SummaryConfiguration, "SummaryConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::RuleGroupType, RuleGroupType,
    {Stateless, "STATELESS", ""},
    {Stateful, "STATEFUL", ""},
    {StatefulDomain, "STATEFUL_DOMAIN", ""},
    {Firewall, "FIREWALL", ""},
    {Ips, "IPS", ""},
  )

  # Metadata for a single firewall engine rule. Use it to disable a rule
  # without removing it and to attach a description. When you describe a
  # rule group in `RULES_STRING` format, Network Firewall renders a disabled
  # rule and its description as `#` comment lines above the rule.
  class RuleMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies whether the rule is active. The default is `TRUE`. When you
    # set this to `FALSE`, Network Firewall keeps the rule in the rule group
    # but doesn't evaluate it against traffic and doesn't count it toward
    # the rule group's consumed capacity.
    member rule_enabled : ::Bool, "RuleEnabled"

    # A description of the rule, up to 512 characters. The description can
    # span multiple lines. A description line can't itself look like a
    # firewall rule; to disable a rule, set `RuleEnabled` to `FALSE`
    # instead.
    member rule_description : ::String, "RuleDescription"

    define_shape_methods
  end

  # Additional settings for a stateful rule. This is part of the
  # StatefulRule configuration.
  class RuleOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The keyword for the Suricata compatible rule option. You must include
    # a `sid` (signature ID), and can optionally include other keywords. For
    # information about Suricata compatible keywords, see [Rule
    # options](https://suricata.readthedocs.io/en/suricata-8.0.3/rules/intro.html#rule-options)
    # in the Suricata documentation.
    member keyword : ::String, "Keyword", required: true

    # The settings of the Suricata compatible rule option. Rule options have
    # zero or more setting values, and the number of possible and required
    # settings depends on the `Keyword`. For more information about the
    # settings for specific options, see [Rule
    # options](https://suricata.readthedocs.io/en/suricata-8.0.3/rules/intro.html#rule-options).
    member settings : ::Array(::String), "Settings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::RuleOrder, RuleOrder,
    {DefaultActionOrder, "DEFAULT_ACTION_ORDER", ""},
    {StrictOrder, "STRICT_ORDER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::RuleOutputFormat, RuleOutputFormat,
    {FirewallRules, "FIREWALL_RULES", ""},
    {RulesString, "RULES_STRING", ""},
  )

  # A complex type containing details about a Suricata rule. Contains:
  #
  # - `SID`
  # - `Msg`
  # - `Metadata`
  #
  # Summaries are available for rule groups you manage and for active threat
  # defense Amazon Web Services managed rule groups.
  class RuleSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier (Signature ID) of the Suricata rule.
    member sid : ::String, "SID"

    # The contents taken from the rule's msg field.
    member msg : ::String, "Msg"

    # The contents of the rule's metadata.
    member metadata : ::String, "Metadata"

    define_shape_methods
  end

  # Settings that are available for use in the rules in the RuleGroup where
  # this is defined. See CreateRuleGroup or UpdateRuleGroup for usage.
  class RuleVariables
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of IP addresses and address ranges, in CIDR notation.
    member ip_sets : ::Hash(::String, AWS::NetworkFirewall::IPSet), "IPSets"

    # A list of port ranges.
    member port_sets : ::Hash(::String, AWS::NetworkFirewall::PortSet), "PortSets"

    # A list of context sets. Each context set lists resources from the
    # context store that is associated with the firewall.
    member context_sets : ::Hash(::String, AWS::NetworkFirewall::ContextSet), "ContextSets"

    define_shape_methods
  end

  # The stateless or stateful rules definitions for use in a single rule
  # group. Each rule group requires a single `RulesSource`. You can use an
  # instance of this for either stateless rules or stateful rules.
  class RulesSource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Stateful inspection criteria, provided in Suricata compatible rules.
    # Suricata is an open-source threat detection framework that includes a
    # standard rule-based language for network traffic inspection.
    #
    # These rules contain the inspection criteria and the action to take for
    # traffic that matches the criteria, so this type of rule group doesn't
    # have a separate action setting.
    #
    # **Note:**
    #
    # You can't use the `priority` keyword if the `RuleOrder` option in
    # StatefulRuleOptions is set to `STRICT_ORDER`.
    member rules_string : ::String, "RulesString"

    # Stateful inspection criteria for a domain list rule group.
    member rules_source_list : AWS::NetworkFirewall::RulesSourceList, "RulesSourceList"

    # An array of individual stateful rules inspection criteria to be used
    # together in a stateful rule group. Use this option to specify simple
    # Suricata rules with protocol, source and destination, ports,
    # direction, and rule options. For information about the Suricata
    # `Rules` format, see [Rules
    # Format](https://suricata.readthedocs.io/en/suricata-8.0.3/rules/intro.html)
    # on the Suricata website.
    member stateful_rules : ::Array(AWS::NetworkFirewall::StatefulRule), "StatefulRules"

    # Stateless inspection criteria to be used in a stateless rule group.
    member stateless_rules_and_custom_actions : AWS::NetworkFirewall::StatelessRulesAndCustomActions, "StatelessRulesAndCustomActions"

    define_shape_methods
  end

  # Stateful inspection criteria for a domain list rule group.
  #
  # For HTTPS traffic, domain filtering is SNI-based. It uses the server
  # name indicator extension of the TLS handshake.
  #
  # By default, Network Firewall domain list inspection only includes
  # traffic coming from the VPC where you deploy the firewall. To inspect
  # traffic from IP addresses outside of the deployment VPC, you set the
  # `HOME_NET` rule variable to include the CIDR range of the deployment VPC
  # plus the other CIDR ranges. For more information, see RuleVariables in
  # this guide and [Stateful domain list rule groups in Network
  # Firewall](https://docs.aws.amazon.com/network-firewall/latest/developerguide/stateful-rule-groups-domain-names.html)
  # in the *Network Firewall Developer Guide*.
  class RulesSourceList
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The domains that you want to inspect for in your traffic flows. Valid
    # domain specifications are the following:
    #
    # - Explicit names. For example, `abc.example.com` matches only the
    #   domain `abc.example.com`.
    # - Names that use a domain wildcard, which you indicate with an initial
    #   '`.`'. For example,`.example.com` matches `example.com` and matches
    #   all subdomains of `example.com`, such as `abc.example.com` and
    #   `www.example.com`.
    member targets : ::Array(::String), "Targets", required: true

    # **Required.**
    # The types of matching to perform against the domains in `Targets`. You
    # can specify any combination of the following:
    #
    # - `AWS_ROUTE_53_RESOLVED_DOMAIN` – Match the domain against the
    #   domain that the Amazon Route 53 Resolver resolved the connection's
    #   destination IP address for.
    # - `HTTP_HOST` – Match the domain against the `Host` header of HTTP
    #   traffic.
    # - `TLS_SNI` – Match the domain against the Server Name Indication
    #   (SNI) of HTTPS traffic.
    #
    # `AWS_ROUTE_53_RESOLVED_DOMAIN` matches on how the destination IP
    # address was resolved, rather than on the domain that the client
    # asserts in its TLS SNI or HTTP `Host` header. This target type takes
    # effect when you configure resolved IP validation on the firewall
    # policy. For more information, see the `Route53ResolvedIPValidation`
    # firewall policy setting.
    #
    # Whether you include `AWS_ROUTE_53_RESOLVED_DOMAIN` changes what the
    # generated rules match, together with `GeneratedRulesType`:
    #
    # - In an `ALLOWLIST`, combining `AWS_ROUTE_53_RESOLVED_DOMAIN` with
    #   `TLS_SNI` or `HTTP_HOST` requires both conditions to match: the SNI
    #   or `Host` header matches the domain, **and** the Route 53 Resolver
    #   resolved the destination IP address for that domain. Network
    #   Firewall allows the traffic only when both conditions match, so it
    #   blocks traffic that matches just one—for example, a spoofed `Host`
    #   header sent to an unresolved IP address.
    # - In a `DENYLIST`, or when `AWS_ROUTE_53_RESOLVED_DOMAIN` is the only
    #   target type, Network Firewall evaluates each condition
    #   independently: a match on either the domain (SNI or `Host`) or the
    #   resolved destination IP address triggers the rule.
    # - When you don't include `AWS_ROUTE_53_RESOLVED_DOMAIN`, the generated
    #   rules match only on the SNI or `Host` header, without checking how
    #   the destination IP address was resolved.
    #
    # An `ALLOWLIST` whose only target type is
    # `AWS_ROUTE_53_RESOLVED_DOMAIN` is additive: it allows matching traffic
    # but doesn't generate a default rule that drops non-matching traffic.
    # Only the `TLS_SNI` and `HTTP_HOST` target types generate that default
    # drop. To allow only the resolved domains and drop all other traffic,
    # include a protocol target type as well.
    member target_types : ::Array((AWS::NetworkFirewall::TargetType | ::String)), "TargetTypes", converter: ::JSON::ArrayConverter(AWS::NetworkFirewall::Converters::TargetType), required: true

    # **Required.**
    # Whether you want to apply allow, reject, alert, or drop behavior to
    # the domains in your target list.
    #
    # **Note:**
    #
    # When logging is enabled and you choose Alert, traffic that matches the
    # domain specifications generates an alert in the firewall's logs. Then,
    # traffic either passes, is rejected, or drops based on other rules in
    # the firewall policy.
    member generated_rules_type : (AWS::NetworkFirewall::GeneratedRulesType | ::String), "GeneratedRulesType", converter: AWS::NetworkFirewall::Converters::GeneratedRulesType, required: true

    define_shape_methods
  end

  # Any Certificate Manager (ACM) Secure Sockets Layer/Transport Layer
  # Security (SSL/TLS) server certificate that's associated with a
  # ServerCertificateConfiguration. Used in a TLSInspectionConfiguration for
  # inspection of inbound traffic to your firewall. You must request or
  # import a SSL/TLS certificate into ACM for each domain Network Firewall
  # needs to decrypt and inspect. Network Firewall uses the SSL/TLS
  # certificates to decrypt specified inbound SSL/TLS traffic going to your
  # firewall. For information about working with certificates in Certificate
  # Manager, see [Request a public
  # certificate](https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-request-public.html)
  # or [Importing
  # certificates](https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html)
  # in the *Certificate Manager User Guide*.
  class ServerCertificate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the Certificate Manager SSL/TLS
    # server certificate that's used for inbound SSL/TLS inspection.
    member resource_arn : ::String, "ResourceArn"

    define_shape_methods
  end

  # Configures the Certificate Manager certificates and scope that Network
  # Firewall uses to decrypt and re-encrypt traffic using a
  # TLSInspectionConfiguration. You can configure `ServerCertificates` for
  # inbound SSL/TLS inspection, a `CertificateAuthorityArn` for outbound
  # SSL/TLS inspection, or both. For information about working with
  # certificates for TLS inspection, see [Using SSL/TLS server certficiates
  # with TLS inspection
  # configurations](https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection-certificate-requirements.html)
  # in the *Network Firewall Developer Guide*.
  #
  # **Note:**
  #
  # If a server certificate that's associated with your
  # TLSInspectionConfiguration is revoked, deleted, or expired it can result
  # in client-side TLS errors.
  class ServerCertificateConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of server certificates to use for inbound SSL/TLS inspection.
    member server_certificates : ::Array(AWS::NetworkFirewall::ServerCertificate), "ServerCertificates"

    # A list of scopes.
    member scopes : ::Array(AWS::NetworkFirewall::ServerCertificateScope), "Scopes"

    # The Amazon Resource Name (ARN) of the imported certificate authority
    # (CA) certificate within Certificate Manager (ACM) to use for outbound
    # SSL/TLS inspection.
    #
    # The following limitations apply:
    #
    # - You can use CA certificates that you imported into ACM, but you
    #   can't generate CA certificates with ACM.
    # - You can't use certificates issued by Private Certificate Authority.
    #
    # For more information about configuring certificates for outbound
    # inspection, see [Using SSL/TLS certificates with TLS inspection
    # configurations](https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection-certificate-requirements.html)
    # in the *Network Firewall Developer Guide*.
    #
    # For information about working with certificates in ACM, see [Importing
    # certificates](https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html)
    # in the *Certificate Manager User Guide*.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn"

    # When enabled, Network Firewall checks if the server certificate
    # presented by the server in the SSL/TLS connection has a revoked or
    # unkown status. If the certificate has an unknown or revoked status,
    # you must specify the actions that Network Firewall takes on outbound
    # traffic. To check the certificate revocation status, you must also
    # specify a `CertificateAuthorityArn` in ServerCertificateConfiguration.
    member check_certificate_revocation_status : AWS::NetworkFirewall::CheckCertificateRevocationStatusActions, "CheckCertificateRevocationStatus"

    # What the firewall does with SSL/TLS traffic that doesn't match any
    # scope in this server certificate configuration. This setting applies
    # only to proxy mode firewalls. If you don't specify a value, the
    # firewall uses `BYPASS`. You can choose from the following values:
    #
    # - `BYPASS` - The firewall doesn't decrypt the traffic.
    # - `DECRYPT` - The firewall decrypts the traffic for inspection. You
    #   can use `DECRYPT` only if every scope in the configuration sets
    #   `DeploymentMode` to `EXPLICIT_PROXY_ONLY`.
    member default_decryption_behavior : (AWS::NetworkFirewall::DecryptionAction | ::String), "DefaultDecryptionBehavior", converter: AWS::NetworkFirewall::Converters::DecryptionAction

    define_shape_methods
  end

  # Settings that define the Secure Sockets Layer/Transport Layer Security
  # (SSL/TLS) traffic that Network Firewall should decrypt for inspection by
  # the stateful rule engine.
  class ServerCertificateScope
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The source IP addresses and address ranges to decrypt for inspection,
    # in CIDR notation. If not specified, this matches with any source
    # address.
    member sources : ::Array(AWS::NetworkFirewall::Address), "Sources"

    # The destination IP addresses and address ranges to decrypt for
    # inspection, in CIDR notation. If not specified, this matches with any
    # destination address.
    member destinations : ::Array(AWS::NetworkFirewall::Address), "Destinations"

    # The source ports to decrypt for inspection, in Transmission Control
    # Protocol (TCP) format. If not specified, this matches with any source
    # port.
    #
    # You can specify individual ports, for example `1994`, and you can
    # specify port ranges, such as `1990:1994`.
    member source_ports : ::Array(AWS::NetworkFirewall::PortRange), "SourcePorts"

    # The destination ports to decrypt for inspection, in Transmission
    # Control Protocol (TCP) format. If not specified, this matches with any
    # destination port.
    #
    # You can specify individual ports, for example `1994`, and you can
    # specify port ranges, such as `1990:1994`.
    member destination_ports : ::Array(AWS::NetworkFirewall::PortRange), "DestinationPorts"

    # The protocols to inspect for, specified using the assigned internet
    # protocol number (IANA) for each protocol. If not specified, this
    # matches with any protocol.
    #
    # Network Firewall currently supports only TCP.
    member protocols : ::Array(::Int32), "Protocols"

    # The domains that this scope matches, based on the host name in the
    # client's HTTP CONNECT request. Domain matching applies only to proxy
    # mode firewalls. If you specify `DomainMatch`, you must set
    # `DeploymentMode` to `EXPLICIT_PROXY_ONLY`. If you don't specify
    # `DomainMatch`, the scope matches traffic by its source, destination,
    # ports, and protocols only.
    member domain_match : AWS::NetworkFirewall::DomainMatch, "DomainMatch"

    # Whether the firewall decrypts traffic that matches this scope. You can
    # choose from the following values:
    #
    # - `DECRYPT` - The firewall decrypts the traffic for inspection.
    # - `BYPASS` - The firewall doesn't decrypt the traffic.
    member decryption_action : (AWS::NetworkFirewall::DecryptionAction | ::String), "DecryptionAction", converter: AWS::NetworkFirewall::Converters::DecryptionAction

    # The type of firewall that this scope applies to. If you don't specify
    # a value, the scope applies to both types, the same as `ALL`. You can
    # choose from the following values:
    #
    # - `ALL` - The scope applies to both transparent firewalls and proxy
    #   mode firewalls.
    # - `TRANSPARENT_FIREWALL_ONLY` - The scope applies only to transparent
    #   firewalls.
    # - `EXPLICIT_PROXY_ONLY` - The scope applies only to proxy mode
    #   firewalls. A scope that specifies `DomainMatch` must use this value.
    member deployment_mode : (AWS::NetworkFirewall::TLSInspectionScopeDeploymentMode | ::String), "DeploymentMode", converter: AWS::NetworkFirewall::Converters::TLSInspectionScopeDeploymentMode

    define_shape_methods
  end

  # High-level information about the managed rule group that your own rule
  # group is copied from. You can use the the metadata to track version
  # updates made to the originating rule group. You can retrieve all objects
  # for a rule group by calling
  # [DescribeRuleGroup](https://docs.aws.amazon.com/network-firewall/latest/APIReference/API_DescribeRuleGroup.html).
  class SourceMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the rule group that your own rule
    # group is copied from.
    member source_arn : ::String, "SourceArn"

    # The update token of the Amazon Web Services managed rule group that
    # your own rule group is copied from. To determine the update token for
    # the managed rule group, call
    # [DescribeRuleGroup](https://docs.aws.amazon.com/network-firewall/latest/APIReference/API_DescribeRuleGroup.html#networkfirewall-DescribeRuleGroup-response-UpdateToken).
    member source_update_token : ::String, "SourceUpdateToken"

    define_shape_methods
  end

  class StartAnalysisReportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # **Required.**
    # The type of traffic that will be used to generate a report.
    member analysis_type : (AWS::NetworkFirewall::EnabledAnalysisType | ::String), "AnalysisType", converter: AWS::NetworkFirewall::Converters::EnabledAnalysisType, required: true

    define_shape_methods
  end

  class StartAnalysisReportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the query that ran when you requested an analysis
    # report.
    member analysis_report_id : ::String, "AnalysisReportId", required: true

    define_shape_methods
  end

  class StartFlowCaptureRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn", required: true

    # The name of the Availability Zone where the firewall is located. For
    # example, `us-east-2a`.
    #
    # Defines the scope a flow operation. You can use up to 20 filters to
    # configure a single flow operation.
    member availability_zone : ::String, "AvailabilityZone"

    # The ID of the Availability Zone where the firewall is located. For
    # example, `use2-az1`. Availability Zone IDs are the same in every
    # Amazon Web Services account, so use this parameter when you coordinate
    # resources across accounts. Specify either `AvailabilityZone` or
    # `AvailabilityZoneId`, not both. If you specify both, the request
    # fails.
    member availability_zone_id : ::String, "AvailabilityZoneId"

    # The Amazon Resource Name (ARN) of a VPC endpoint association.
    member vpc_endpoint_association_arn : ::String, "VpcEndpointAssociationArn"

    # A unique identifier for the primary endpoint associated with a
    # firewall.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # The reqested `FlowOperation` ignores flows with an age (in seconds)
    # lower than `MinimumFlowAgeInSeconds`. You provide this for start
    # commands.
    #
    # **Note:**
    #
    # We recommend setting this value to at least 1 minute (60 seconds) to
    # reduce chance of capturing flows that are not yet established.
    member minimum_flow_age_in_seconds : ::Int32, "MinimumFlowAgeInSeconds"

    # **Required.**
    # Defines the scope a flow operation. You can use up to 20 filters to
    # configure a single flow operation.
    member flow_filters : ::Array(AWS::NetworkFirewall::FlowFilter), "FlowFilters", required: true

    define_shape_methods
  end

  class StartFlowCaptureResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # A unique identifier for the flow operation. This ID is returned in the
    # responses to start and list commands. You provide to describe
    # commands.
    member flow_operation_id : ::String, "FlowOperationId"

    # Returns the status of the flow operation. This string is returned in
    # the responses to start, list, and describe commands.
    #
    # If the status is `COMPLETED_WITH_ERRORS`, results may be returned with
    # any number of `Flows` missing from the response. If the status is
    # `FAILED`, `Flows` returned will be empty.
    member flow_operation_status : (AWS::NetworkFirewall::FlowOperationStatus | ::String), "FlowOperationStatus", converter: AWS::NetworkFirewall::Converters::FlowOperationStatus

    define_shape_methods
  end

  class StartFlowFlushRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn", required: true

    # The name of the Availability Zone where the firewall is located. For
    # example, `us-east-2a`.
    #
    # Defines the scope a flow operation. You can use up to 20 filters to
    # configure a single flow operation.
    member availability_zone : ::String, "AvailabilityZone"

    # The ID of the Availability Zone where the firewall is located. For
    # example, `use2-az1`. Availability Zone IDs are the same in every
    # Amazon Web Services account, so use this parameter when you coordinate
    # resources across accounts. Specify either `AvailabilityZone` or
    # `AvailabilityZoneId`, not both. If you specify both, the request
    # fails.
    member availability_zone_id : ::String, "AvailabilityZoneId"

    # The Amazon Resource Name (ARN) of a VPC endpoint association.
    member vpc_endpoint_association_arn : ::String, "VpcEndpointAssociationArn"

    # A unique identifier for the primary endpoint associated with a
    # firewall.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # The reqested `FlowOperation` ignores flows with an age (in seconds)
    # lower than `MinimumFlowAgeInSeconds`. You provide this for start
    # commands.
    member minimum_flow_age_in_seconds : ::Int32, "MinimumFlowAgeInSeconds"

    # **Required.**
    # Defines the scope a flow operation. You can use up to 20 filters to
    # configure a single flow operation.
    member flow_filters : ::Array(AWS::NetworkFirewall::FlowFilter), "FlowFilters", required: true

    define_shape_methods
  end

  class StartFlowFlushResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # A unique identifier for the flow operation. This ID is returned in the
    # responses to start and list commands. You provide to describe
    # commands.
    member flow_operation_id : ::String, "FlowOperationId"

    # Returns the status of the flow operation. This string is returned in
    # the responses to start, list, and describe commands.
    #
    # If the status is `COMPLETED_WITH_ERRORS`, results may be returned with
    # any number of `Flows` missing from the response. If the status is
    # `FAILED`, `Flows` returned will be empty.
    member flow_operation_status : (AWS::NetworkFirewall::FlowOperationStatus | ::String), "FlowOperationStatus", converter: AWS::NetworkFirewall::Converters::FlowOperationStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::StatefulAction, StatefulAction,
    {Pass, "PASS", ""},
    {Drop, "DROP", ""},
    {Alert, "ALERT", ""},
    {Reject, "REJECT", ""},
  )

  # Configuration settings for the handling of the stateful rule groups in a
  # firewall policy.
  #
  # **Important:**
  #
  # Updating any setting in `StatefulEngineOptions` may require a restart of
  # the stateful engine in order to apply the changes. When this occurs,
  # existing connections will be treated according to your stream exception
  # policy configuration.
  class StatefulEngineOptions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates how to manage the order of stateful rule evaluation for the
    # policy. `STRICT_ORDER` is the recommended option, but
    # `DEFAULT_ACTION_ORDER` is the default option. With `STRICT_ORDER`,
    # provide your rules in the order that you want them to be evaluated.
    # You can then choose one or more default actions for packets that don't
    # match any rules. Choose `STRICT_ORDER` to have the stateful rules
    # engine determine the evaluation order of your rules. The default
    # action for this rule order is `PASS`, followed by `DROP`, `REJECT`,
    # and `ALERT` actions. Stateful rules are provided to the rule engine as
    # Suricata compatible strings, and Suricata evaluates them based on your
    # settings. For more information, see [Evaluation order for stateful
    # rules](https://docs.aws.amazon.com/network-firewall/latest/developerguide/suricata-rule-evaluation-order.html)
    # in the *Network Firewall Developer Guide*.
    member rule_order : (AWS::NetworkFirewall::RuleOrder | ::String), "RuleOrder", converter: AWS::NetworkFirewall::Converters::RuleOrder

    # Configures how Network Firewall processes traffic when a network
    # connection breaks midstream. Network connections can break due to
    # disruptions in external networks or within the firewall itself.
    #
    # - `DROP` - Network Firewall fails closed and drops all subsequent
    #   traffic going to the firewall. This is the default behavior.
    # - `CONTINUE` - Network Firewall continues to apply rules to the
    #   subsequent traffic without context from traffic before the break.
    #   This impacts the behavior of rules that depend on this context. For
    #   example, if you have a stateful rule to `drop http` traffic, Network
    #   Firewall won't match the traffic for this rule because the service
    #   won't have the context from session initialization defining the
    #   application layer protocol as HTTP. However, this behavior is rule
    #   dependent—a TCP-layer rule using a `flow:stateless` rule would
    #   still match, as would the `aws:drop_strict` default action.
    # - `REJECT` - Network Firewall fails closed and drops all subsequent
    #   traffic going to the firewall. Network Firewall also sends a TCP
    #   reject packet back to your client so that the client can immediately
    #   establish a new session. Network Firewall will have context about
    #   the new session and will apply rules to the subsequent traffic.
    member stream_exception_policy : (AWS::NetworkFirewall::StreamExceptionPolicy | ::String), "StreamExceptionPolicy", converter: AWS::NetworkFirewall::Converters::StreamExceptionPolicy

    # Configures the amount of time that can pass without any traffic sent
    # through the firewall before the firewall determines that the
    # connection is idle.
    member flow_timeouts : AWS::NetworkFirewall::FlowTimeouts, "FlowTimeouts"

    define_shape_methods
  end

  # Configuration settings for the handling of stateful traffic in a Next
  # Generation policy.
  class StatefulEngineOptionsV2
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # How Network Firewall handles traffic on a network connection that
    # breaks midstream. A Next Generation policy supports `DROP` and
    # `REJECT`. For more information, see [Stream exception policy options
    # in your firewall
    # policy](https://docs.aws.amazon.com/network-firewall/latest/developerguide/stream-exception-policy.html)
    # in the *Network Firewall Developer Guide*.
    member stream_exception_policy : (AWS::NetworkFirewall::StreamExceptionPolicyV2 | ::String), "StreamExceptionPolicy", converter: AWS::NetworkFirewall::Converters::StreamExceptionPolicyV2

    # The amount of time that can pass without any traffic sent through the
    # firewall before the firewall determines that the connection is idle.
    member flow_timeouts : AWS::NetworkFirewall::FlowTimeouts, "FlowTimeouts"

    define_shape_methods
  end

  # A single Suricata rules specification, for use in a stateful rule group.
  # Use this option to specify a simple Suricata rule with protocol, source
  # and destination, ports, direction, and rule options. For information
  # about the Suricata `Rules` format, see [Rules
  # Format](https://suricata.readthedocs.io/en/suricata-8.0.3/rules/intro.html)
  # on the Suricata website.
  class StatefulRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Defines what Network Firewall should do with the packets in a traffic
    # flow when the flow matches the stateful rule criteria. For all
    # actions, Network Firewall performs the specified action and
    # discontinues stateful inspection of the traffic flow.
    #
    # The actions for a stateful rule are defined as follows:
    #
    # - **PASS** - Permits the packets to go to the intended destination.
    # - **DROP** - Blocks the packets from going to the intended destination
    #   and sends an alert log message, if alert logging is configured in
    #   the Firewall LoggingConfiguration.
    # - **ALERT** - Sends an alert log message, if alert logging is
    #   configured in the Firewall LoggingConfiguration. You can use this
    #   action to test a rule that you intend to use to drop traffic. You
    #   can enable the rule with `ALERT` action, verify in the logs that the
    #   rule is filtering as you want, then change the action to `DROP`.
    # - **REJECT** - Drops traffic that matches the conditions of the
    #   stateful rule, and sends a TCP reset packet back to sender of the
    #   packet. A TCP reset packet is a packet with no payload and an RST
    #   bit contained in the TCP header flags. REJECT is available only for
    #   TCP traffic. This option doesn't support FTP or IMAP protocols.
    member action : (AWS::NetworkFirewall::StatefulAction | ::String), "Action", converter: AWS::NetworkFirewall::Converters::StatefulAction, required: true

    # **Required.**
    # The stateful inspection criteria for this rule, used to inspect
    # traffic flows.
    member header : AWS::NetworkFirewall::Header, "Header", required: true

    # **Required.**
    # Additional options for the rule. These are the Suricata `RuleOptions`
    # settings.
    member rule_options : ::Array(AWS::NetworkFirewall::RuleOption), "RuleOptions", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::StatefulRuleDirection, StatefulRuleDirection,
    {Forward, "FORWARD", ""},
    {Any, "ANY", ""},
  )

  # The setting that allows the policy owner to change the behavior of the
  # rule group within a policy.
  class StatefulRuleGroupOverride
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The action that changes the rule group from `DROP` to `ALERT`. This
    # only applies to managed rule groups.
    member action : (AWS::NetworkFirewall::OverrideAction | ::String), "Action", converter: AWS::NetworkFirewall::Converters::OverrideAction

    define_shape_methods
  end

  # Identifier for a single stateful rule group, used in a firewall policy
  # to refer to a rule group.
  class StatefulRuleGroupReference
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the stateful rule group.
    member resource_arn : ::String, "ResourceArn", required: true

    # An integer setting that indicates the order in which to run the
    # stateful rule groups in a single FirewallPolicy. This setting only
    # applies to firewall policies that specify the `STRICT_ORDER` rule
    # order in the stateful engine options settings.
    #
    # Network Firewall evalutes each stateful rule group against a packet
    # starting with the group that has the lowest priority setting. You must
    # ensure that the priority settings are unique within each policy.
    #
    # You can change the priority settings of your rule groups at any time.
    # To make it easier to insert rule groups later, number them so there's
    # a wide range in between, for example use 100, 200, and so on.
    member priority : ::Int32, "Priority"

    # The action that allows the policy owner to override the behavior of
    # the rule group within a policy.
    member override : AWS::NetworkFirewall::StatefulRuleGroupOverride, "Override"

    # Network Firewall plans to augment the active threat defense managed
    # rule group with an additional deep threat inspection capability. When
    # this capability is released, Amazon Web Services will analyze service
    # logs of network traffic processed by these rule groups to identify
    # threat indicators across customers. Amazon Web Services will use these
    # threat indicators to improve the active threat defense managed rule
    # groups and protect the security of Amazon Web Services customers and
    # services.
    #
    # **Note:**
    #
    # Customers can opt-out of deep threat inspection at any time through
    # the Network Firewall console or API. When customers opt out, Network
    # Firewall will not use the network traffic processed by those
    # customers' active threat defense rule groups for rule group
    # improvement.
    member deep_threat_inspection : ::Bool, "DeepThreatInspection"

    define_shape_methods
  end

  # Additional options governing how Network Firewall handles the rule
  # group. You can only use these for stateful rule groups.
  class StatefulRuleOptions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates how to manage the order of the rule evaluation for the rule
    # group. `DEFAULT_ACTION_ORDER` is the default behavior. Stateful rules
    # are provided to the rule engine as Suricata compatible strings, and
    # Suricata evaluates them based on certain settings. For more
    # information, see [Evaluation order for stateful
    # rules](https://docs.aws.amazon.com/network-firewall/latest/developerguide/suricata-rule-evaluation-order.html)
    # in the *Network Firewall Developer Guide*.
    member rule_order : (AWS::NetworkFirewall::RuleOrder | ::String), "RuleOrder", converter: AWS::NetworkFirewall::Converters::RuleOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::StatefulRuleProtocol, StatefulRuleProtocol,
    {Any, "IP", ""},
    {Tcp, "TCP", ""},
    {Udp, "UDP", ""},
    {Icmp, "ICMP", ""},
    {Http, "HTTP", ""},
    {Ftp, "FTP", ""},
    {Tls, "TLS", ""},
    {Smb, "SMB", ""},
    {Dns, "DNS", ""},
    {Dcerpc, "DCERPC", ""},
    {Ssh, "SSH", ""},
    {Smtp, "SMTP", ""},
    {Imap, "IMAP", ""},
    {Msn, "MSN", ""},
    {Krb5, "KRB5", ""},
    {Ikev2, "IKEV2", ""},
    {Tftp, "TFTP", ""},
    {Ntp, "NTP", ""},
    {Dhcp, "DHCP", ""},
    {Http2, "HTTP2", ""},
    {Quic, "QUIC", ""},
  )

  # A single stateless rule. This is used in StatelessRulesAndCustomActions.
  class StatelessRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Defines the stateless 5-tuple packet inspection criteria and the
    # action to take on a packet that matches the criteria.
    member rule_definition : AWS::NetworkFirewall::RuleDefinition, "RuleDefinition", required: true

    # **Required.**
    # Indicates the order in which to run this rule relative to all of the
    # rules that are defined for a stateless rule group. Network Firewall
    # evaluates the rules in a rule group starting with the lowest priority
    # setting. You must ensure that the priority settings are unique for the
    # rule group.
    #
    # Each stateless rule group uses exactly one
    # `StatelessRulesAndCustomActions` object, and each
    # `StatelessRulesAndCustomActions` contains exactly one `StatelessRules`
    # object. To ensure unique priority settings for your rule groups, set
    # unique priorities for the stateless rules that you define inside any
    # single `StatelessRules` object.
    #
    # You can change the priority settings of your rules at any time. To
    # make it easier to insert rules later, number them so there's a wide
    # range in between, for example use 100, 200, and so on.
    member priority : ::Int32, "Priority", required: true

    define_shape_methods
  end

  # Identifier for a single stateless rule group, used in a firewall policy
  # to refer to the rule group.
  class StatelessRuleGroupReference
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the stateless rule group.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # An integer setting that indicates the order in which to run the
    # stateless rule groups in a single FirewallPolicy. Network Firewall
    # applies each stateless rule group to a packet starting with the group
    # that has the lowest priority setting. You must ensure that the
    # priority settings are unique within each policy.
    member priority : ::Int32, "Priority", required: true

    define_shape_methods
  end

  # Stateless inspection criteria. Each stateless rule group uses exactly
  # one of these data types to define its stateless rules.
  class StatelessRulesAndCustomActions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Defines the set of stateless rules for use in a stateless rule group.
    member stateless_rules : ::Array(AWS::NetworkFirewall::StatelessRule), "StatelessRules", required: true

    # Defines an array of individual custom action definitions that are
    # available for use by the stateless rules in this
    # `StatelessRulesAndCustomActions` specification. You name each custom
    # action that you define, and then you can use it by name in your
    # StatelessRule RuleDefinition `Actions` specification.
    member custom_actions : ::Array(AWS::NetworkFirewall::CustomAction), "CustomActions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::StreamExceptionPolicy, StreamExceptionPolicy,
    {Drop, "DROP", ""},
    {Continue, "CONTINUE", ""},
    {Reject, "REJECT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::StreamExceptionPolicyV2, StreamExceptionPolicyV2,
    {Drop, "DROP", ""},
    {Reject, "REJECT", ""},
  )

  # The ID for a subnet that's used in an association with a firewall. This
  # is used in `CreateFirewall`, `AssociateSubnets`, and
  # `CreateVpcEndpointAssociation`. Network Firewall creates an instance of
  # the associated firewall in each subnet that you specify, to filter
  # traffic in the subnet's Availability Zone.
  class SubnetMapping
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for the subnet.
    member subnet_id : ::String, "SubnetId", required: true

    # The subnet's IP address type. You can't change the IP address type
    # after you create the subnet.
    member ip_address_type : (AWS::NetworkFirewall::IPAddressType | ::String), "IPAddressType", converter: AWS::NetworkFirewall::Converters::IPAddressType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::SubscriptionStatus, SubscriptionStatus,
    {NotSubscribed, "NOT_SUBSCRIBED", ""},
    {Subscribed, "SUBSCRIBED", ""},
  )

  # A complex type containing summaries of security protections provided by
  # a rule group.
  #
  # Network Firewall extracts this information from selected fields in the
  # rule group's Suricata rules, based on your SummaryConfiguration
  # settings.
  class Summary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of RuleSummary objects containing individual rule details
    # that had been configured by the rulegroup's SummaryConfiguration.
    member rule_summaries : ::Array(AWS::NetworkFirewall::RuleSummary), "RuleSummaries"

    define_shape_methods
  end

  # A complex type that specifies which Suricata rule metadata fields to use
  # when displaying threat information. Contains:
  #
  # - `RuleOptions` - The Suricata rule options fields to extract and
  #   display
  #
  # These settings affect how threat information appears in both the console
  # and API responses. Summaries are available for rule groups you manage
  # and for active threat defense Amazon Web Services managed rule groups.
  class SummaryConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the selected rule options returned by
    # DescribeRuleGroupSummary.
    member rule_options : ::Array((AWS::NetworkFirewall::SummaryRuleOption | ::String)), "RuleOptions", converter: ::JSON::ArrayConverter(AWS::NetworkFirewall::Converters::SummaryRuleOption)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::SummaryRuleOption, SummaryRuleOption,
    {Sid, "SID", ""},
    {Msg, "MSG", ""},
    {Metadata, "METADATA", ""},
  )

  # The status of the firewall endpoint and firewall policy configuration
  # for a single VPC subnet. This is part of the FirewallStatus.
  #
  # For each VPC subnet that you associate with a firewall, Network Firewall
  # does the following:
  #
  # - Instantiates a firewall endpoint in the subnet, ready to take traffic.
  # - Configures the endpoint with the current firewall policy settings, to
  #   provide the filtering behavior for the endpoint.
  #
  # When you update a firewall, for example to add a subnet association or
  # change a rule group in the firewall policy, the affected sync states
  # reflect out-of-sync or not ready status until the changes are complete.
  class SyncState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The configuration and status for a single firewall subnet. For each
    # configured subnet, Network Firewall creates the attachment by
    # instantiating the firewall endpoint in the subnet so that it's ready
    # to take traffic.
    member attachment : AWS::NetworkFirewall::Attachment, "Attachment"

    # The configuration status of the firewall endpoint in a single VPC
    # subnet. Network Firewall provides each endpoint with the rules that
    # are configured in the firewall policy. Each time you add a subnet or
    # modify the associated firewall policy, Network Firewall synchronizes
    # the rules in the endpoint, so it can properly filter network traffic.
    member config : ::Hash(::String, AWS::NetworkFirewall::PerObjectStatus), "Config"

    # The public IP addresses that an internet gateway firewall uses for
    # network address translation in this Availability Zone. Network
    # Firewall allocates these addresses in your account and adds or removes
    # addresses automatically based on traffic. This setting is only present
    # for an internet gateway firewall.
    member address_translations : AWS::NetworkFirewall::AddressTranslations, "AddressTranslations"

    # The NAT gateway that's attached to a proxy mode firewall in the
    # Availability Zone, and the status of the attachment. To get NAT
    # gateway details, such as IP addresses, use the Amazon EC2
    # `DescribeNatGateways` action.
    #
    # A proxy mode firewall is `READY` when at least one Availability Zone's
    # firewall endpoint and NAT gateway attachment are `READY`.
    member nat_gateway_attachments : ::Array(AWS::NetworkFirewall::NatGatewayAttachment), "NatGatewayAttachments"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::TCPFlag, TCPFlag,
    {Fin, "FIN", ""},
    {Syn, "SYN", ""},
    {Rst, "RST", ""},
    {Psh, "PSH", ""},
    {Ack, "ACK", ""},
    {Urg, "URG", ""},
    {Ece, "ECE", ""},
    {Cwr, "CWR", ""},
  )

  # TCP flags and masks to inspect packets for, used in stateless rules
  # MatchAttributes settings.
  class TCPFlagField
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Used in conjunction with the `Masks` setting to define the flags that
    # must be set and flags that must not be set in order for the packet to
    # match. This setting can only specify values that are also specified in
    # the `Masks` setting.
    #
    # For the flags that are specified in the masks setting, the following
    # must be true for the packet to match:
    #
    # - The ones that are set in this flags setting must be set in the
    #   packet.
    # - The ones that are not set in this flags setting must also not be set
    #   in the packet.
    member flags : ::Array((AWS::NetworkFirewall::TCPFlag | ::String)), "Flags", converter: ::JSON::ArrayConverter(AWS::NetworkFirewall::Converters::TCPFlag), required: true

    # The set of flags to consider in the inspection. To inspect all flags
    # in the valid values list, leave this with no setting.
    member masks : ::Array((AWS::NetworkFirewall::TCPFlag | ::String)), "Masks", converter: ::JSON::ArrayConverter(AWS::NetworkFirewall::Converters::TCPFlag)

    define_shape_methods
  end

  # The object that defines a TLS inspection configuration. This, along with
  # TLSInspectionConfigurationResponse, define the TLS inspection
  # configuration. You can retrieve all objects for a TLS inspection
  # configuration by calling DescribeTLSInspectionConfiguration.
  #
  # Network Firewall uses a TLS inspection configuration to decrypt traffic.
  # Network Firewall re-encrypts the traffic before sending it to its
  # destination.
  #
  # To use a TLS inspection configuration, you add it to a new Network
  # Firewall firewall policy, then you apply the firewall policy to a
  # firewall. Network Firewall acts as a proxy service to decrypt and
  # inspect the traffic traveling through your firewalls. You can reference
  # a TLS inspection configuration from more than one firewall policy, and
  # you can use a firewall policy in more than one firewall. For more
  # information about using TLS inspection configurations, see [Inspecting
  # SSL/TLS traffic with TLS inspection
  # configurations](https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection.html)
  # in the *Network Firewall Developer Guide*.
  class TLSInspectionConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Lists the server certificate configurations that are associated with
    # the TLS configuration.
    member server_certificate_configurations : ::Array(AWS::NetworkFirewall::ServerCertificateConfiguration), "ServerCertificateConfigurations"

    define_shape_methods
  end

  # High-level information about a TLS inspection configuration, returned by
  # `ListTLSInspectionConfigurations`. You can use the information provided
  # in the metadata to retrieve and manage a TLS configuration.
  class TLSInspectionConfigurationMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the TLS inspection configuration. You can't
    # change the name of a TLS inspection configuration after you create it.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the TLS inspection configuration.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # The high-level properties of a TLS inspection configuration. This, along
  # with the `TLSInspectionConfiguration`, define the TLS inspection
  # configuration. You can retrieve all objects for a TLS inspection
  # configuration by calling `DescribeTLSInspectionConfiguration`.
  class TLSInspectionConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the TLS inspection configuration.
    member tls_inspection_configuration_arn : ::String, "TLSInspectionConfigurationArn", required: true

    # **Required.**
    # The descriptive name of the TLS inspection configuration. You can't
    # change the name of a TLS inspection configuration after you create it.
    member tls_inspection_configuration_name : ::String, "TLSInspectionConfigurationName", required: true

    # **Required.**
    # A unique identifier for the TLS inspection configuration. This ID is
    # returned in the responses to create and list commands. You provide it
    # to operations such as update and delete.
    member tls_inspection_configuration_id : ::String, "TLSInspectionConfigurationId", required: true

    # Detailed information about the current status of a
    # TLSInspectionConfiguration. You can retrieve this for a TLS inspection
    # configuration by calling DescribeTLSInspectionConfiguration and
    # providing the TLS inspection configuration name and ARN.
    member tls_inspection_configuration_status : (AWS::NetworkFirewall::ResourceStatus | ::String), "TLSInspectionConfigurationStatus", converter: AWS::NetworkFirewall::Converters::ResourceStatus

    # A description of the TLS inspection configuration.
    member description : ::String, "Description"

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    # The last time that the TLS inspection configuration was changed.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The number of firewall policies that use this TLS inspection
    # configuration.
    member number_of_associations : ::Int32, "NumberOfAssociations"

    # A complex type that contains the Amazon Web Services KMS encryption
    # configuration settings for your TLS inspection configuration.
    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    # A list of the certificates associated with the TLS inspection
    # configuration.
    member certificates : ::Array(AWS::NetworkFirewall::TlsCertificateData), "Certificates"

    member certificate_authority : AWS::NetworkFirewall::TlsCertificateData, "CertificateAuthority"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::TLSInspectionScopeDeploymentMode, TLSInspectionScopeDeploymentMode,
    {TransparentFirewallOnly, "TRANSPARENT_FIREWALL_ONLY", ""},
    {ExplicitProxyOnly, "EXPLICIT_PROXY_ONLY", ""},
    {All, "ALL", ""},
  )

  # A key:value pair associated with an Amazon Web Services resource. The
  # key:value pair can be anything you define. Typically, the tag key
  # represents a category (such as "environment") and the tag value
  # represents a specific value within that category (such as "test,"
  # "development," or "production"). You can add up to 50 tags to each
  # Amazon Web Services resource.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The part of the key:value pair that defines a tag. You can use a tag
    # key to describe a category of information, such as "customer." Tag
    # keys are case-sensitive.
    member key : ::String, "Key", required: true

    # **Required.**
    # The part of the key:value pair that defines a tag. You can use a tag
    # value to describe a specific value within a category, such as
    # "companyA" or "companyB." Tag values are case-sensitive.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::TargetType, TargetType,
    {TlsSni, "TLS_SNI", ""},
    {HttpHost, "HTTP_HOST", ""},
    {AwsRoute53ResolvedDomain, "AWS_ROUTE_53_RESOLVED_DOMAIN", ""},
  )

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Unable to process the request due to throttling limitations.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  # Contains metadata about an Certificate Manager certificate.
  class TlsCertificateData
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the certificate.
    member certificate_arn : ::String, "CertificateArn"

    # The serial number of the certificate.
    member certificate_serial : ::String, "CertificateSerial"

    # The status of the certificate.
    member status : ::String, "Status"

    # Contains details about the certificate status, including information
    # about certificate errors.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::TlsInterceptMode, TlsInterceptMode,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # TLS decryption on traffic to filter on attributes in the HTTP header.
  class TlsInterceptProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Private Certificate Authority (PCA) used to issue private TLS
    # certificates so that the proxy can present PCA-signed certificates
    # which applications trust through the same root, establishing a secure
    # and consistent trust model for encrypted communication.
    member pca_arn : ::String, "PcaArn"

    # Specifies whether to enable or disable TLS Intercept Mode.
    member tls_intercept_mode : (AWS::NetworkFirewall::TlsInterceptMode | ::String), "TlsInterceptMode", converter: AWS::NetworkFirewall::Converters::TlsInterceptMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::TransitGatewayAttachmentStatus, TransitGatewayAttachmentStatus,
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
    {Error, "ERROR", ""},
    {Ready, "READY", ""},
    {PendingAcceptance, "PENDING_ACCEPTANCE", ""},
    {Rejecting, "REJECTING", ""},
    {Rejected, "REJECTED", ""},
  )

  # Contains information about the synchronization state of a transit
  # gateway attachment, including its current status and any error messages.
  # Network Firewall uses this to track the state of your transit gateway
  # configuration changes.
  class TransitGatewayAttachmentSyncState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the transit gateway attachment.
    member attachment_id : ::String, "AttachmentId"

    # The current status of the transit gateway attachment.
    #
    # Valid values are:
    #
    # - `CREATING` - The attachment is being created
    # - `DELETING` - The attachment is being deleted
    # - `DELETED` - The attachment has been deleted
    # - `FAILED` - The attachment creation has failed and cannot be
    #   recovered
    # - `ERROR` - The attachment is in an error state that might be
    #   recoverable
    # - `READY` - The attachment is active and processing traffic
    # - `PENDING_ACCEPTANCE` - The attachment is waiting to be accepted
    # - `REJECTING` - The attachment is in the process of being rejected
    # - `REJECTED` - The attachment has been rejected
    member transit_gateway_attachment_status : (AWS::NetworkFirewall::TransitGatewayAttachmentStatus | ::String), "TransitGatewayAttachmentStatus", converter: AWS::NetworkFirewall::Converters::TransitGatewayAttachmentStatus

    # A message providing additional information about the current status,
    # particularly useful when the transit gateway attachment is in a
    # non-`READY` state.
    #
    # Valid values are:
    #
    # - `CREATING` - The attachment is being created
    # - `DELETING` - The attachment is being deleted
    # - `DELETED` - The attachment has been deleted
    # - `FAILED` - The attachment creation has failed and cannot be
    #   recovered
    # - `ERROR` - The attachment is in an error state that might be
    #   recoverable
    # - `READY` - The attachment is active and processing traffic
    # - `PENDING_ACCEPTANCE` - The attachment is waiting to be accepted
    # - `REJECTING` - The attachment is in the process of being rejected
    # - `REJECTED` - The attachment has been rejected
    #
    # For information about troubleshooting endpoint failures, see
    # [Troubleshooting firewall endpoint
    # failures](https://docs.aws.amazon.com/network-firewall/latest/developerguide/firewall-troubleshooting-endpoint-failures.html)
    # in the *Network Firewall Developer Guide*.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFirewall::TransparentFilteringNatScope, TransparentFilteringNatScope,
    {NatAll, "NAT_ALL", ""},
    {NatNone, "NAT_NONE", ""},
  )

  # A unique source IP address that connected to a domain.
  class UniqueSources
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of unique source IP addresses that connected to a domain.
    member count : ::Int32, "Count", default: 0

    define_shape_methods
  end

  struct UnsupportedOperationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation you requested isn't supported by Network Firewall.
  class UnsupportedOperationException < ServiceError
    cbor_error UnsupportedOperationExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateAvailabilityZoneChangeProtectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # **Required.**
    # A setting indicating whether the firewall is protected against changes
    # to the subnet associations. Use this setting to protect against
    # accidentally modifying the subnet associations for a firewall that is
    # in use. When you create a firewall, the operation initializes this
    # setting to `TRUE`.
    member availability_zone_change_protection : ::Bool, "AvailabilityZoneChangeProtection", required: true

    define_shape_methods
  end

  class UpdateAvailabilityZoneChangeProtectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    # A setting indicating whether the firewall is protected against changes
    # to the subnet associations. Use this setting to protect against
    # accidentally modifying the subnet associations for a firewall that is
    # in use. When you create a firewall, the operation initializes this
    # setting to `TRUE`.
    member availability_zone_change_protection : ::Bool, "AvailabilityZoneChangeProtection", default: false

    define_shape_methods
  end

  class UpdateContainerAssociationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the container association.
    #
    # You must specify the ARN or the name, and you can specify both.
    member container_association_name : ::String, "ContainerAssociationName"

    # The Amazon Resource Name (ARN) of the container association.
    #
    # You must specify the ARN or the name, and you can specify both.
    member container_association_arn : ::String, "ContainerAssociationArn"

    # A description of the container association. When omitted, the existing
    # description remains unchanged. To clear the description, pass an empty
    # string.
    member description : ::String, "Description"

    # **Required.**
    # The container type. This value must match the existing type and can't
    # be changed. Valid values:
    #
    # - `ECS` - Amazon Elastic Container Service
    # - `EKS` - Amazon Elastic Kubernetes Service
    member type_ : (AWS::NetworkFirewall::ContainerMonitoringType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::ContainerMonitoringType, required: true

    # **Required.**
    # The updated monitoring configurations for the container association.
    # Each configuration specifies an Amazon ECS or Amazon EKS cluster to
    # monitor and optional attribute filters.
    member container_monitoring_configurations : ::Array(AWS::NetworkFirewall::ContainerMonitoringConfiguration), "ContainerMonitoringConfigurations", required: true

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the container association. The token
    # marks the state of the container association resource at the time of
    # the request.
    #
    # To make changes to the container association, you provide the token in
    # your request. Network Firewall uses the token to ensure that the
    # container association hasn't changed since you last retrieved it. If
    # it has changed, the operation fails with an `InvalidTokenException`.
    # If this happens, retrieve the container association again to get a
    # current copy of it with a current token. Reapply your changes as
    # needed, then try the operation again using the new token.
    member update_token : ::String, "UpdateToken", required: true

    define_shape_methods
  end

  class UpdateContainerAssociationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The descriptive name of the container association.
    member container_association_name : ::String, "ContainerAssociationName"

    # The Amazon Resource Name (ARN) of the container association.
    member container_association_arn : ::String, "ContainerAssociationArn"

    # A description of the container association.
    member description : ::String, "Description"

    # The container type. Valid values:
    #
    # - `ECS` - Amazon Elastic Container Service
    # - `EKS` - Amazon Elastic Kubernetes Service
    member type_ : (AWS::NetworkFirewall::ContainerMonitoringType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::ContainerMonitoringType

    # The monitoring configurations for the container association.
    member container_monitoring_configurations : ::Array(AWS::NetworkFirewall::ContainerMonitoringConfiguration), "ContainerMonitoringConfigurations"

    # The current status of the container association.
    member status : (AWS::NetworkFirewall::ContainerAssociationStatus | ::String), "Status", converter: AWS::NetworkFirewall::Converters::ContainerAssociationStatus

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the container association. The token
    # marks the state of the container association resource at the time of
    # the request.
    #
    # To make changes to the container association, you provide the token in
    # your request. Network Firewall uses the token to ensure that the
    # container association hasn't changed since you last retrieved it. If
    # it has changed, the operation fails with an `InvalidTokenException`.
    # If this happens, retrieve the container association again to get a
    # current copy of it with a current token. Reapply your changes as
    # needed, then try the operation again using the new token.
    member update_token : ::String, "UpdateToken"

    define_shape_methods
  end

  class UpdateFirewallAnalysisSettingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional setting indicating the specific traffic analysis types to
    # enable on the firewall.
    member enabled_analysis_types : ::Array((AWS::NetworkFirewall::EnabledAnalysisType | ::String)), "EnabledAnalysisTypes", converter: ::JSON::ArrayConverter(AWS::NetworkFirewall::Converters::EnabledAnalysisType)

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The type of firewall that the request targets. Network Firewall
    # supports the following firewall types:
    #
    # - `IGW_FIREWALL` - An internet gateway firewall, which Amazon Web
    #   Services Network Security Manager creates and manages for a VPC.
    # - `FIREWALL` - A standard Network Firewall firewall.
    #
    # If you specify the firewall ARN, the type must match the resource type
    # in the ARN. If you specify only the firewall name, Network Firewall
    # uses this value to identify the firewall. If you don't specify a type,
    # the default is `FIREWALL`.
    member firewall_type : (AWS::NetworkFirewall::FirewallType | ::String), "FirewallType", converter: AWS::NetworkFirewall::Converters::FirewallType

    define_shape_methods
  end

  class UpdateFirewallAnalysisSettingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional setting indicating the specific traffic analysis types to
    # enable on the firewall.
    member enabled_analysis_types : ::Array((AWS::NetworkFirewall::EnabledAnalysisType | ::String)), "EnabledAnalysisTypes", converter: ::JSON::ArrayConverter(AWS::NetworkFirewall::Converters::EnabledAnalysisType)

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    define_shape_methods
  end

  class UpdateFirewallDeleteProtectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # **Required.**
    # A flag indicating whether it is possible to delete the firewall. A
    # setting of `TRUE` indicates that the firewall is protected against
    # deletion. Use this setting to protect against accidentally deleting a
    # firewall that is in use. When you create a firewall, the operation
    # initializes this flag to `TRUE`.
    member delete_protection : ::Bool, "DeleteProtection", required: true

    # The type of firewall that the request targets. Network Firewall
    # supports the following firewall types:
    #
    # - `IGW_FIREWALL` - An internet gateway firewall, which Amazon Web
    #   Services Network Security Manager creates and manages for a VPC.
    # - `FIREWALL` - A standard Network Firewall firewall.
    #
    # If you specify the firewall ARN, the type must match the resource type
    # in the ARN. If you specify only the firewall name, Network Firewall
    # uses this value to identify the firewall. If you don't specify a type,
    # the default is `FIREWALL`.
    member firewall_type : (AWS::NetworkFirewall::FirewallType | ::String), "FirewallType", converter: AWS::NetworkFirewall::Converters::FirewallType

    define_shape_methods
  end

  class UpdateFirewallDeleteProtectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    # A flag indicating whether it is possible to delete the firewall. A
    # setting of `TRUE` indicates that the firewall is protected against
    # deletion. Use this setting to protect against accidentally deleting a
    # firewall that is in use. When you create a firewall, the operation
    # initializes this flag to `TRUE`.
    member delete_protection : ::Bool, "DeleteProtection", default: false

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    define_shape_methods
  end

  class UpdateFirewallDescriptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # The new description for the firewall. If you omit this setting,
    # Network Firewall removes the description for the firewall.
    member description : ::String, "Description"

    # The type of firewall that the request targets. Network Firewall
    # supports the following firewall types:
    #
    # - `IGW_FIREWALL` - An internet gateway firewall, which Amazon Web
    #   Services Network Security Manager creates and manages for a VPC.
    # - `FIREWALL` - A standard Network Firewall firewall.
    #
    # If you specify the firewall ARN, the type must match the resource type
    # in the ARN. If you specify only the firewall name, Network Firewall
    # uses this value to identify the firewall. If you don't specify a type,
    # the default is `FIREWALL`.
    member firewall_type : (AWS::NetworkFirewall::FirewallType | ::String), "FirewallType", converter: AWS::NetworkFirewall::Converters::FirewallType

    define_shape_methods
  end

  class UpdateFirewallDescriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    # A description of the firewall.
    member description : ::String, "Description"

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    define_shape_methods
  end

  class UpdateFirewallEncryptionConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    # The type of firewall that the request targets. Network Firewall
    # supports the following firewall types:
    #
    # - `IGW_FIREWALL` - An internet gateway firewall, which Amazon Web
    #   Services Network Security Manager creates and manages for a VPC.
    # - `FIREWALL` - A standard Network Firewall firewall.
    #
    # If you specify the firewall ARN, the type must match the resource type
    # in the ARN. If you specify only the firewall name, Network Firewall
    # uses this value to identify the firewall. If you don't specify a type,
    # the default is `FIREWALL`.
    member firewall_type : (AWS::NetworkFirewall::FirewallType | ::String), "FirewallType", converter: AWS::NetworkFirewall::Converters::FirewallType

    define_shape_methods
  end

  class UpdateFirewallEncryptionConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  class UpdateFirewallPolicyChangeProtectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # **Required.**
    # A setting indicating whether the firewall is protected against a
    # change to the firewall policy association. Use this setting to protect
    # against accidentally modifying the firewall policy for a firewall that
    # is in use. When you create a firewall, the operation initializes this
    # setting to `TRUE`.
    member firewall_policy_change_protection : ::Bool, "FirewallPolicyChangeProtection", required: true

    # The type of firewall that the request targets. Network Firewall
    # supports the following firewall types:
    #
    # - `IGW_FIREWALL` - An internet gateway firewall, which Amazon Web
    #   Services Network Security Manager creates and manages for a VPC.
    # - `FIREWALL` - A standard Network Firewall firewall.
    #
    # If you specify the firewall ARN, the type must match the resource type
    # in the ARN. If you specify only the firewall name, Network Firewall
    # uses this value to identify the firewall. If you don't specify a type,
    # the default is `FIREWALL`.
    member firewall_type : (AWS::NetworkFirewall::FirewallType | ::String), "FirewallType", converter: AWS::NetworkFirewall::Converters::FirewallType

    define_shape_methods
  end

  class UpdateFirewallPolicyChangeProtectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    # A setting indicating whether the firewall is protected against a
    # change to the firewall policy association. Use this setting to protect
    # against accidentally modifying the firewall policy for a firewall that
    # is in use. When you create a firewall, the operation initializes this
    # setting to `TRUE`.
    member firewall_policy_change_protection : ::Bool, "FirewallPolicyChangeProtection", default: false

    define_shape_methods
  end

  class UpdateFirewallPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the firewall policy. The token marks the
    # state of the policy resource at the time of the request.
    #
    # To make changes to the policy, you provide the token in your request.
    # Network Firewall uses the token to ensure that the policy hasn't
    # changed since you last retrieved it. If it has changed, the operation
    # fails with an `InvalidTokenException`. If this happens, retrieve the
    # firewall policy again to get a current copy of it with current token.
    # Reapply your changes as needed, then try the operation again using the
    # new token.
    member update_token : ::String, "UpdateToken", required: true

    # The Amazon Resource Name (ARN) of the firewall policy.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_policy_arn : ::String, "FirewallPolicyArn"

    # The descriptive name of the firewall policy. You can't change the name
    # of a firewall policy after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_policy_name : ::String, "FirewallPolicyName"

    # **Required.**
    # The updated firewall policy to use for the firewall. You can't add or
    # remove a TLSInspectionConfiguration after you create a firewall
    # policy. However, you can replace an existing TLS inspection
    # configuration with another `TLSInspectionConfiguration`.
    member firewall_policy : AWS::NetworkFirewall::FirewallPolicy, "FirewallPolicy", required: true

    # A description of the firewall policy.
    member description : ::String, "Description"

    # Indicates whether you want Network Firewall to just check the validity
    # of the request, rather than run the request.
    #
    # If set to `TRUE`, Network Firewall checks whether the request can run
    # successfully, but doesn't actually make the requested changes. The
    # call returns the value that the request would return if you ran it
    # with dry run set to `FALSE`, but doesn't make additions or changes to
    # your resources. This option allows you to make sure that you have the
    # required permissions to run the request and that your request
    # parameters are valid.
    #
    # If set to `FALSE`, Network Firewall makes the requested changes to
    # your resources.
    member dry_run : ::Bool, "DryRun"

    # A complex type that contains settings for encryption of your firewall
    # policy resources.
    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  class UpdateFirewallPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the firewall policy. The token marks the
    # state of the policy resource at the time of the request.
    #
    # To make changes to the policy, you provide the token in your request.
    # Network Firewall uses the token to ensure that the policy hasn't
    # changed since you last retrieved it. If it has changed, the operation
    # fails with an `InvalidTokenException`. If this happens, retrieve the
    # firewall policy again to get a current copy of it with current token.
    # Reapply your changes as needed, then try the operation again using the
    # new token.
    member update_token : ::String, "UpdateToken", required: true

    # **Required.**
    # The high-level properties of a firewall policy. This, along with the
    # FirewallPolicy, define the policy. You can retrieve all objects for a
    # firewall policy by calling DescribeFirewallPolicy.
    member firewall_policy_response : AWS::NetworkFirewall::FirewallPolicyResponse, "FirewallPolicyResponse", required: true

    define_shape_methods
  end

  class UpdateFirewallPolicyV2Request
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the firewall policy. The token marks the
    # state of the policy resource at the time of the request.
    #
    # To make changes to the policy, you provide the token in your request.
    # Network Firewall uses the token to ensure that the policy hasn't
    # changed since you last retrieved it. If it has changed, the operation
    # fails with an `InvalidTokenException`. If this happens, retrieve the
    # firewall policy again to get a current copy of it with current token.
    # Reapply your changes as needed, then try the operation again using the
    # new token.
    member update_token : ::String, "UpdateToken", required: true

    # The Amazon Resource Name (ARN) of the Next Generation policy.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_policy_v2_arn : ::String, "FirewallPolicyV2Arn"

    # The descriptive name of the Next Generation policy. You can't change
    # the name of a firewall policy after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_policy_v2_name : ::String, "FirewallPolicyV2Name"

    # **Required.**
    # The updated rule groups and other settings that define the Next
    # Generation policy.
    member firewall_policy_v2 : AWS::NetworkFirewall::FirewallPolicyV2, "FirewallPolicyV2", required: true

    # A description of the firewall policy.
    member description : ::String, "Description"

    # Indicates whether you want Network Firewall to just check the validity
    # of the request, rather than run the request.
    #
    # If set to `TRUE`, Network Firewall checks whether the request can run
    # successfully, but doesn't actually make the requested changes. The
    # call returns the value that the request would return if you ran it
    # with dry run set to `FALSE`, but doesn't make additions or changes to
    # your resources. This option allows you to make sure that you have the
    # required permissions to run the request and that your request
    # parameters are valid.
    #
    # If set to `FALSE`, Network Firewall makes the requested changes to
    # your resources.
    member dry_run : ::Bool, "DryRun"

    # A complex type that contains settings for encryption of your firewall
    # policy resources.
    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  class UpdateFirewallPolicyV2Response
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the firewall policy. The token marks the
    # state of the policy resource at the time of the request.
    #
    # To make changes to the policy, you provide the token in your request.
    # Network Firewall uses the token to ensure that the policy hasn't
    # changed since you last retrieved it. If it has changed, the operation
    # fails with an `InvalidTokenException`. If this happens, retrieve the
    # firewall policy again to get a current copy of it with current token.
    # Reapply your changes as needed, then try the operation again using the
    # new token.
    member update_token : ::String, "UpdateToken", required: true

    # **Required.**
    # The high-level properties of the Next Generation policy. This, along
    # with the FirewallPolicyV2, define the policy. You can retrieve all
    # objects for a Next Generation policy by calling
    # DescribeFirewallPolicyV2.
    member firewall_policy_v2_response : AWS::NetworkFirewall::FirewallPolicyV2Response, "FirewallPolicyV2Response", required: true

    define_shape_methods
  end

  class UpdateLoggingConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # The type of firewall that the request targets. Network Firewall
    # supports the following firewall types:
    #
    # - `IGW_FIREWALL` - An internet gateway firewall, which Amazon Web
    #   Services Network Security Manager creates and manages for a VPC.
    # - `FIREWALL` - A standard Network Firewall firewall.
    #
    # If you specify the firewall ARN, the type must match the resource type
    # in the ARN. If you specify only the firewall name, Network Firewall
    # uses this value to identify the firewall. If you don't specify a type,
    # the default is `FIREWALL`.
    member firewall_type : (AWS::NetworkFirewall::FirewallType | ::String), "FirewallType", converter: AWS::NetworkFirewall::Converters::FirewallType

    # Defines how Network Firewall performs logging for a firewall. If you
    # omit this setting, Network Firewall disables logging for the firewall.
    member logging_configuration : AWS::NetworkFirewall::LoggingConfiguration, "LoggingConfiguration"

    # A boolean that lets you enable or disable the detailed firewall
    # monitoring dashboard on the firewall.
    #
    # The monitoring dashboard provides comprehensive visibility into your
    # firewall's flow logs and alert logs. After you enable detailed
    # monitoring, you can access these dashboards directly from the
    # **Monitoring** page of the Network Firewall console.
    #
    # Specify `TRUE` to enable the the detailed monitoring dashboard on the
    # firewall. Specify `FALSE` to disable the the detailed monitoring
    # dashboard on the firewall.
    member enable_monitoring_dashboard : ::Bool, "EnableMonitoringDashboard"

    define_shape_methods
  end

  class UpdateLoggingConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    member logging_configuration : AWS::NetworkFirewall::LoggingConfiguration, "LoggingConfiguration"

    # A boolean that reflects whether or not the firewall monitoring
    # dashboard is enabled on a firewall.
    #
    # Returns `TRUE` when the firewall monitoring dashboard is enabled on
    # the firewall. Returns `FALSE` when the firewall monitoring dashboard
    # is not enabled on the firewall.
    member enable_monitoring_dashboard : ::Bool, "EnableMonitoringDashboard"

    define_shape_methods
  end

  class UpdateProxySettingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The proxy settings to set on the firewall. These replace the current
    # proxy settings. Specify at least one listener, and at most one HTTP
    # listener and one HTTPS listener, on different ports. If the firewall
    # uses your own `CertificateArn` and `DomainName`, specify the same
    # values that you used to create the firewall.
    member proxy_settings : AWS::NetworkFirewall::ProxySettings, "ProxySettings"

    define_shape_methods
  end

  class UpdateProxySettingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The updated proxy settings for the firewall.
    member proxy_settings : AWS::NetworkFirewall::ProxySettings, "ProxySettings"

    define_shape_methods
  end

  class UpdateRuleGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the rule group. The token marks the state
    # of the rule group resource at the time of the request.
    #
    # To make changes to the rule group, you provide the token in your
    # request. Network Firewall uses the token to ensure that the rule group
    # hasn't changed since you last retrieved it. If it has changed, the
    # operation fails with an `InvalidTokenException`. If this happens,
    # retrieve the rule group again to get a current copy of it with a
    # current token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken", required: true

    # The Amazon Resource Name (ARN) of the rule group.
    #
    # You must specify the ARN or the name, and you can specify both.
    member rule_group_arn : ::String, "RuleGroupArn"

    # The descriptive name of the rule group. You can't change the name of a
    # rule group after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member rule_group_name : ::String, "RuleGroupName"

    # An object that defines the rule group rules.
    #
    # **Note:**
    #
    # You must provide either this rule group setting or a `Rules` setting,
    # but not both.
    member rule_group : AWS::NetworkFirewall::RuleGroup, "RuleGroup"

    # An object that defines the rules in a firewall engine rule group, for
    # use in a Next Generation policy.
    member firewall_rule_group : AWS::NetworkFirewall::FirewallRuleGroup, "FirewallRuleGroup"

    # An object that defines the rules in an IPS engine rule group, for use
    # in a Next Generation policy.
    member ips_rule_group : AWS::NetworkFirewall::IpsRuleGroup, "IpsRuleGroup"

    # A string containing stateful rule group rules specifications in
    # Suricata flat format, with one rule per line. Use this to import your
    # existing Suricata compatible rule groups.
    #
    # **Note:**
    #
    # You must provide either this rules setting or a populated `RuleGroup`
    # setting, but not both.
    #
    # You can provide your rule group specification in Suricata flat format
    # through this setting when you create or update your rule group. The
    # call response returns a RuleGroup object that Network Firewall has
    # populated from your string.
    member rules : ::String, "Rules"

    # Indicates the type of the rule group. Valid values are:
    #
    # - `STATELESS` - Stateless rules, for use in a Classic Network Firewall
    #   policy.
    # - `STATEFUL` - Stateful rules, for use in a Classic Network Firewall
    #   policy.
    # - `FIREWALL` - Firewall engine rules, for use in a Next Generation
    #   policy.
    # - `IPS` - IPS engine rules, for use in a Next Generation policy.
    #
    # **Note:**
    #
    # This setting is required for requests that do not include the
    # `RuleGroupARN`.
    member type_ : (AWS::NetworkFirewall::RuleGroupType | ::String), "Type", converter: AWS::NetworkFirewall::Converters::RuleGroupType

    # A description of the rule group.
    member description : ::String, "Description"

    # Indicates whether you want Network Firewall to just check the validity
    # of the request, rather than run the request.
    #
    # If set to `TRUE`, Network Firewall checks whether the request can run
    # successfully, but doesn't actually make the requested changes. The
    # call returns the value that the request would return if you ran it
    # with dry run set to `FALSE`, but doesn't make additions or changes to
    # your resources. This option allows you to make sure that you have the
    # required permissions to run the request and that your request
    # parameters are valid.
    #
    # If set to `FALSE`, Network Firewall makes the requested changes to
    # your resources.
    member dry_run : ::Bool, "DryRun"

    # A complex type that contains settings for encryption of your rule
    # group resources.
    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    # A complex type that contains metadata about the rule group that your
    # own rule group is copied from. You can use the metadata to keep track
    # of updates made to the originating rule group.
    member source_metadata : AWS::NetworkFirewall::SourceMetadata, "SourceMetadata"

    # Indicates whether you want Network Firewall to analyze the stateless
    # rules in the rule group for rule behavior such as asymmetric routing.
    # If set to `TRUE`, Network Firewall runs the analysis and then updates
    # the rule group for you. To run the stateless rule group analyzer
    # without updating the rule group, set `DryRun` to `TRUE`.
    member analyze_rule_group : ::Bool, "AnalyzeRuleGroup"

    # Updates the selected summary configuration for a rule group.
    #
    # Changes affect subsequent responses from DescribeRuleGroupSummary.
    member summary_configuration : AWS::NetworkFirewall::SummaryConfiguration, "SummaryConfiguration"

    define_shape_methods
  end

  class UpdateRuleGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the rule group. The token marks the state
    # of the rule group resource at the time of the request.
    #
    # To make changes to the rule group, you provide the token in your
    # request. Network Firewall uses the token to ensure that the rule group
    # hasn't changed since you last retrieved it. If it has changed, the
    # operation fails with an `InvalidTokenException`. If this happens,
    # retrieve the rule group again to get a current copy of it with a
    # current token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken", required: true

    # **Required.**
    # The high-level properties of a rule group. This, along with the
    # RuleGroup, define the rule group. You can retrieve all objects for a
    # rule group by calling DescribeRuleGroup.
    member rule_group_response : AWS::NetworkFirewall::RuleGroupResponse, "RuleGroupResponse", required: true

    define_shape_methods
  end

  class UpdateSubnetChangeProtectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The Amazon Resource Name (ARN) of the firewall.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    #
    # You must specify the ARN or the name, and you can specify both.
    member firewall_name : ::String, "FirewallName"

    # **Required.**
    # A setting indicating whether the firewall is protected against changes
    # to the subnet associations. Use this setting to protect against
    # accidentally modifying the subnet associations for a firewall that is
    # in use. When you create a firewall, the operation initializes this
    # setting to `TRUE`.
    member subnet_change_protection : ::Bool, "SubnetChangeProtection", required: true

    define_shape_methods
  end

  class UpdateSubnetChangeProtectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token that you can use for optimistic locking. Network
    # Firewall returns a token to your requests that access the firewall.
    # The token marks the state of the firewall resource at the time of the
    # request.
    #
    # To make an unconditional change to the firewall, omit the token in
    # your update request. Without the token, Network Firewall performs your
    # updates regardless of whether the firewall has changed since you last
    # retrieved it.
    #
    # To make a conditional change to the firewall, provide the token in
    # your update request. Network Firewall uses the token to ensure that
    # the firewall hasn't changed since you last retrieved it. If it has
    # changed, the operation fails with an `InvalidTokenException`. If this
    # happens, retrieve the firewall again to get a current copy of it with
    # a new token. Reapply your changes as needed, then try the operation
    # again using the new token.
    member update_token : ::String, "UpdateToken"

    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn"

    # The descriptive name of the firewall. You can't change the name of a
    # firewall after you create it.
    member firewall_name : ::String, "FirewallName"

    # A setting indicating whether the firewall is protected against changes
    # to the subnet associations. Use this setting to protect against
    # accidentally modifying the subnet associations for a firewall that is
    # in use. When you create a firewall, the operation initializes this
    # setting to `TRUE`.
    member subnet_change_protection : ::Bool, "SubnetChangeProtection", default: false

    define_shape_methods
  end

  class UpdateTLSInspectionConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the TLS inspection configuration.
    member tls_inspection_configuration_arn : ::String, "TLSInspectionConfigurationArn"

    # The descriptive name of the TLS inspection configuration. You can't
    # change the name of a TLS inspection configuration after you create it.
    member tls_inspection_configuration_name : ::String, "TLSInspectionConfigurationName"

    # **Required.**
    # The object that defines a TLS inspection configuration. This, along
    # with TLSInspectionConfigurationResponse, define the TLS inspection
    # configuration. You can retrieve all objects for a TLS inspection
    # configuration by calling DescribeTLSInspectionConfiguration.
    #
    # Network Firewall uses a TLS inspection configuration to decrypt
    # traffic. Network Firewall re-encrypts the traffic before sending it to
    # its destination.
    #
    # To use a TLS inspection configuration, you add it to a new Network
    # Firewall firewall policy, then you apply the firewall policy to a
    # firewall. Network Firewall acts as a proxy service to decrypt and
    # inspect the traffic traveling through your firewalls. You can
    # reference a TLS inspection configuration from more than one firewall
    # policy, and you can use a firewall policy in more than one firewall.
    # For more information about using TLS inspection configurations, see
    # [Inspecting SSL/TLS traffic with TLS inspection
    # configurations](https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection.html)
    # in the *Network Firewall Developer Guide*.
    member tls_inspection_configuration : AWS::NetworkFirewall::TLSInspectionConfiguration, "TLSInspectionConfiguration", required: true

    # A description of the TLS inspection configuration.
    member description : ::String, "Description"

    # A complex type that contains the Amazon Web Services KMS encryption
    # configuration settings for your TLS inspection configuration.
    member encryption_configuration : AWS::NetworkFirewall::EncryptionConfiguration, "EncryptionConfiguration"

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the TLS inspection configuration. The
    # token marks the state of the TLS inspection configuration resource at
    # the time of the request.
    #
    # To make changes to the TLS inspection configuration, you provide the
    # token in your request. Network Firewall uses the token to ensure that
    # the TLS inspection configuration hasn't changed since you last
    # retrieved it. If it has changed, the operation fails with an
    # `InvalidTokenException`. If this happens, retrieve the TLS inspection
    # configuration again to get a current copy of it with a current token.
    # Reapply your changes as needed, then try the operation again using the
    # new token.
    member update_token : ::String, "UpdateToken", required: true

    define_shape_methods
  end

  class UpdateTLSInspectionConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A token used for optimistic locking. Network Firewall returns a token
    # to your requests that access the TLS inspection configuration. The
    # token marks the state of the TLS inspection configuration resource at
    # the time of the request.
    #
    # To make changes to the TLS inspection configuration, you provide the
    # token in your request. Network Firewall uses the token to ensure that
    # the TLS inspection configuration hasn't changed since you last
    # retrieved it. If it has changed, the operation fails with an
    # `InvalidTokenException`. If this happens, retrieve the TLS inspection
    # configuration again to get a current copy of it with a current token.
    # Reapply your changes as needed, then try the operation again using the
    # new token.
    member update_token : ::String, "UpdateToken", required: true

    # **Required.**
    # The high-level properties of a TLS inspection configuration. This,
    # along with the TLSInspectionConfiguration, define the TLS inspection
    # configuration. You can retrieve all objects for a TLS inspection
    # configuration by calling DescribeTLSInspectionConfiguration.
    member tls_inspection_configuration_response : AWS::NetworkFirewall::TLSInspectionConfigurationResponse, "TLSInspectionConfigurationResponse", required: true

    define_shape_methods
  end

  # The VPC and subnets for the endpoints of a proxy mode firewall. You use
  # this in `CreateFirewall`. Network Firewall creates the firewall
  # endpoints and the firewall's NAT gateways in this VPC.
  #
  # This differs from `VpcEndpointAssociation`, which defines additional
  # endpoints for a firewall in other VPCs.
  class VpcEndpoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the VPC where Network Firewall creates the endpoints and NAT
    # gateways of a proxy mode firewall.
    member vpc_id : ::String, "VpcId", required: true

    # **Required.**
    # The subnets where Network Firewall creates the firewall endpoints of a
    # proxy mode firewall. Specify one subnet for each Availability Zone,
    # and a NAT gateway mapping in each of those Availability Zones.
    member subnet_mappings : ::Array(AWS::NetworkFirewall::SubnetMapping), "SubnetMappings", required: true

    define_shape_methods
  end

  # A VPC endpoint association defines a single subnet to use for a firewall
  # endpoint for a `Firewall`. You can define VPC endpoint associations only
  # in the Availability Zones that already have a subnet mapping defined in
  # the `Firewall` resource.
  #
  # **Note:**
  #
  # You can retrieve the list of Availability Zones that are available for
  # use by calling `DescribeFirewallMetadata`.
  #
  # To manage firewall endpoints, first, in the `Firewall` specification,
  # you specify a single VPC and one subnet for each of the Availability
  # Zones where you want to use the firewall. Then you can define additional
  # endpoints as VPC endpoint associations.
  #
  # You can use VPC endpoint associations to expand the protections of the
  # firewall as follows:
  #
  # - **Protect multiple VPCs with a single firewall** - You can use the
  #   firewall to protect other VPCs, either in your account or in accounts
  #   where the firewall is shared. You can only specify Availability Zones
  #   that already have a firewall endpoint defined in the `Firewall` subnet
  #   mappings.
  # - **Define multiple firewall endpoints for a VPC in an Availability
  #   Zone** - You can create additional firewall endpoints for the VPC that
  #   you have defined in the firewall, in any Availability Zone that
  #   already has an endpoint defined in the `Firewall` subnet mappings. You
  #   can create multiple VPC endpoint associations for any other VPC where
  #   you use the firewall.
  #
  # You can use Resource Access Manager to share a `Firewall` that you own
  # with other accounts, which gives them the ability to use the firewall to
  # create VPC endpoint associations. For information about sharing a
  # firewall, see `PutResourcePolicy` in this guide and see [Sharing Network
  # Firewall
  # resources](https://docs.aws.amazon.com/network-firewall/latest/developerguide/sharing.html)
  # in the *Network Firewall Developer Guide*.
  #
  # The status of the VPC endpoint association, which indicates whether it's
  # ready to filter network traffic, is provided in the corresponding
  # VpcEndpointAssociationStatus. You can retrieve both the association and
  # its status by calling DescribeVpcEndpointAssociation.
  class VpcEndpointAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of a VPC endpoint association.
    member vpc_endpoint_association_arn : ::String, "VpcEndpointAssociationArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the firewall.
    member firewall_arn : ::String, "FirewallArn", required: true

    # **Required.**
    # The unique identifier of the VPC for the endpoint association.
    member vpc_id : ::String, "VpcId", required: true

    # **Required.**
    member subnet_mapping : AWS::NetworkFirewall::SubnetMapping, "SubnetMapping", required: true

    # The unique identifier of the VPC endpoint association.
    member vpc_endpoint_association_id : ::String, "VpcEndpointAssociationId"

    # A description of the VPC endpoint association.
    member description : ::String, "Description"

    # The key:value pairs to associate with the resource.
    member tags : ::Array(AWS::NetworkFirewall::Tag), "Tags"

    define_shape_methods
  end

  # High-level information about a VPC endpoint association, returned by
  # `ListVpcEndpointAssociations`. You can use the information provided in
  # the metadata to retrieve and manage a VPC endpoint association.
  class VpcEndpointAssociationMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of a VPC endpoint association.
    member vpc_endpoint_association_arn : ::String, "VpcEndpointAssociationArn"

    define_shape_methods
  end

  # Detailed information about the current status of a
  # VpcEndpointAssociation. You can retrieve this by calling
  # DescribeVpcEndpointAssociation and providing the VPC endpoint
  # association ARN.
  class VpcEndpointAssociationStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The readiness of the configured firewall endpoint to handle network
    # traffic.
    member status : (AWS::NetworkFirewall::FirewallStatusValue | ::String), "Status", converter: AWS::NetworkFirewall::Converters::FirewallStatusValue, required: true

    # The list of the Availability Zone sync states for all subnets that are
    # defined by the firewall.
    member association_sync_state : ::Hash(::String, AWS::NetworkFirewall::AZSyncState), "AssociationSyncState"

    define_shape_methods
  end
end
