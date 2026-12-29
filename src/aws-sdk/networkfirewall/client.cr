require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::NetworkFirewall
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("NetworkFirewall_20201112", "network-firewall", config, sdk_id: "Network Firewall")
    end

    # Accepts a transit gateway attachment request for Network Firewall.
    # When you accept the attachment request, Network Firewall creates the
    # necessary routing components to enable traffic flow between the
    # transit gateway and firewall endpoints.
    #
    # You must accept a transit gateway attachment to complete the creation
    # of a transit gateway-attached firewall, unless auto-accept is enabled
    # on the transit gateway. After acceptance, use DescribeFirewall to
    # verify the firewall status.
    #
    # To reject an attachment instead of accepting it, use
    # RejectNetworkFirewallTransitGatewayAttachment.
    #
    # **Note:**
    #
    # It can take several minutes for the attachment acceptance to complete
    # and the firewall to become available.
    cbor_operation accept_network_firewall_transit_gateway_attachment, "AcceptNetworkFirewallTransitGatewayAttachment", ::AWS::NetworkFirewall::AcceptNetworkFirewallTransitGatewayAttachmentRequest, ::AWS::NetworkFirewall::AcceptNetworkFirewallTransitGatewayAttachmentResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Associates the specified Availability Zones with a transit
    # gateway-attached firewall. For each Availability Zone, Network
    # Firewall creates a firewall endpoint to process traffic. You can
    # specify one or more Availability Zones where you want to deploy the
    # firewall.
    #
    # After adding Availability Zones, you must update your transit gateway
    # route tables to direct traffic through the new firewall endpoints. Use
    # DescribeFirewall to monitor the status of the new endpoints.
    cbor_operation associate_availability_zones, "AssociateAvailabilityZones", ::AWS::NetworkFirewall::AssociateAvailabilityZonesRequest, ::AWS::NetworkFirewall::AssociateAvailabilityZonesResponse,
      errors: [InsufficientCapacityException, InternalServerError, InvalidOperationException, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ThrottlingException]

    # Associates a FirewallPolicy to a Firewall.
    #
    # A firewall policy defines how to monitor and manage your VPC network
    # traffic, using a collection of inspection rule groups and other
    # settings. Each firewall requires one firewall policy association, and
    # you can use the same firewall policy for multiple firewalls.
    cbor_operation associate_firewall_policy, "AssociateFirewallPolicy", ::AWS::NetworkFirewall::AssociateFirewallPolicyRequest, ::AWS::NetworkFirewall::AssociateFirewallPolicyResponse,
      errors: [InternalServerError, InvalidOperationException, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ThrottlingException]

    # Associates the specified subnets in the Amazon VPC to the firewall.
    # You can specify one subnet for each of the Availability Zones that the
    # VPC spans.
    #
    # This request creates an Network Firewall firewall endpoint in each of
    # the subnets. To enable the firewall's protections, you must also
    # modify the VPC's route tables for each subnet's Availability Zone, to
    # redirect the traffic that's coming into and going out of the zone
    # through the firewall endpoint.
    #
    # For a proxy mode firewall, use this operation to add Availability
    # Zones to the firewall. For each subnet, specify a NAT gateway in
    # `NatGatewayCreateMappings` in the same Availability Zone. You can't
    # add an Availability Zone that the firewall already uses. The firewall
    # keeps working in its other Availability Zones while Network Firewall
    # sets up the new one. If Network Firewall can't set up the new
    # Availability Zone, it removes the Availability Zone from the firewall.
    # It also deletes the NAT gateway that it created there. The
    # Availability Zone's `Attachment` status shows the reason. You can then
    # add the Availability Zone again.
    cbor_operation associate_subnets, "AssociateSubnets", ::AWS::NetworkFirewall::AssociateSubnetsRequest, ::AWS::NetworkFirewall::AssociateSubnetsResponse,
      errors: [InsufficientCapacityException, InternalServerError, InvalidOperationException, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ThrottlingException]

    # Creates a Network Firewall container association. The association
    # monitors container lifecycle events in your Amazon ECS or Amazon EKS
    # clusters and resolves running container addresses for use in firewall
    # rules.
    cbor_operation create_container_association, "CreateContainerAssociation", ::AWS::NetworkFirewall::CreateContainerAssociationRequest, ::AWS::NetworkFirewall::CreateContainerAssociationResponse,
      errors: [InsufficientCapacityException, InternalServerError, InvalidRequestException, LimitExceededException, ThrottlingException]

    # Creates an Network Firewall Firewall and accompanying FirewallStatus
    # for a VPC.
    #
    # The firewall defines the configuration settings for an Network
    # Firewall firewall. The settings that you can define at creation
    # include the firewall policy, the subnets in your VPC to use for the
    # firewall endpoints, and any tags that are attached to the firewall
    # Amazon Web Services resource.
    #
    # After you create a firewall, you can provide additional settings, like
    # the logging configuration.
    #
    # To update the settings for a firewall, you use the operations that
    # apply to the settings themselves, for example
    # UpdateLoggingConfiguration, AssociateSubnets, and
    # UpdateFirewallDeleteProtection.
    #
    # To manage a firewall's tags, use the standard Amazon Web Services
    # resource tagging operations, ListTagsForResource, TagResource, and
    # UntagResource.
    #
    # To retrieve information about firewalls, use ListFirewalls and
    # DescribeFirewall.
    #
    # To generate a report on the last 30 days of traffic monitored by a
    # firewall, use StartAnalysisReport.
    #
    # To create a proxy mode firewall, specify `VpcEndpoint` and
    # `NatGatewayCreateMappings` instead of `VpcId` and `SubnetMappings`. A
    # proxy mode firewall is an explicit forward proxy. Your clients send
    # HTTP and HTTPS proxy requests to the firewall's proxy DNS name, which
    # `DescribeFirewall` returns in each Availability Zone's `Attachment`.
    # The firewall evaluates proxy traffic with the stateful rules in its
    # firewall policy, and sends allowed traffic out through the NAT gateway
    # in the same Availability Zone. Your clients don't need route table
    # changes. In each Availability Zone, the firewall has one endpoint and
    # one NAT gateway, which Network Firewall creates for you.
    cbor_operation create_firewall, "CreateFirewall", ::AWS::NetworkFirewall::CreateFirewallRequest, ::AWS::NetworkFirewall::CreateFirewallResponse,
      errors: [InsufficientCapacityException, InternalServerError, InvalidOperationException, InvalidRequestException, LimitExceededException, ThrottlingException]

    # Creates the firewall policy for the firewall according to the
    # specifications.
    #
    # An Network Firewall firewall policy defines the behavior of a
    # firewall, in a collection of stateless and stateful rule groups and
    # other settings. You can use one firewall policy for multiple
    # firewalls.
    cbor_operation create_firewall_policy, "CreateFirewallPolicy", ::AWS::NetworkFirewall::CreateFirewallPolicyRequest, ::AWS::NetworkFirewall::CreateFirewallPolicyResponse,
      errors: [InsufficientCapacityException, InternalServerError, InvalidOperationException, InvalidRequestException, LimitExceededException, ThrottlingException]

    # Creates a Next Generation policy according to the specifications.
    #
    # A Next Generation policy defines the behavior of a firewall in a
    # collection of firewall engine and IPS engine rule groups and other
    # settings. You can use one firewall policy for multiple firewalls. For
    # more information, see [Next Generation
    # policies](https://docs.aws.amazon.com/network-firewall/latest/developerguide/firewall-policies-v2.html)
    # in the *Network Firewall Developer Guide*.
    cbor_operation create_firewall_policy_v2, "CreateFirewallPolicyV2", ::AWS::NetworkFirewall::CreateFirewallPolicyV2Request, ::AWS::NetworkFirewall::CreateFirewallPolicyV2Response,
      errors: [InsufficientCapacityException, InternalServerError, InvalidOperationException, InvalidRequestException, LimitExceededException, ThrottlingException]

    # Creates the specified stateless or stateful rule group, which includes
    # the rules for network traffic inspection, a capacity setting, and
    # tags.
    #
    # You provide your rule group specification in your request using either
    # `RuleGroup` or `Rules`.
    cbor_operation create_rule_group, "CreateRuleGroup", ::AWS::NetworkFirewall::CreateRuleGroupRequest, ::AWS::NetworkFirewall::CreateRuleGroupResponse,
      errors: [InsufficientCapacityException, InternalServerError, InvalidRequestException, LimitExceededException, ThrottlingException]

    # Creates an Network Firewall TLS inspection configuration. Network
    # Firewall uses TLS inspection configurations to decrypt your firewall's
    # inbound and outbound SSL/TLS traffic. After decryption, Network
    # Firewall inspects the traffic according to your firewall policy's
    # stateful rules, and then re-encrypts it before sending it to its
    # destination. You can enable inspection of your firewall's inbound
    # traffic, outbound traffic, or both. To use TLS inspection with your
    # firewall, you must first import or provision certificates using ACM,
    # create a TLS inspection configuration, add that configuration to a new
    # firewall policy, and then associate that policy with your firewall.
    #
    # To update the settings for a TLS inspection configuration, use
    # UpdateTLSInspectionConfiguration.
    #
    # To manage a TLS inspection configuration's tags, use the standard
    # Amazon Web Services resource tagging operations, ListTagsForResource,
    # TagResource, and UntagResource.
    #
    # To retrieve information about TLS inspection configurations, use
    # ListTLSInspectionConfigurations and
    # DescribeTLSInspectionConfiguration.
    #
    # For more information about TLS inspection configurations, see
    # [Inspecting SSL/TLS traffic with TLS inspection
    # configurations](https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection.html)
    # in the *Network Firewall Developer Guide*.
    cbor_operation create_tls_inspection_configuration, "CreateTLSInspectionConfiguration", ::AWS::NetworkFirewall::CreateTLSInspectionConfigurationRequest, ::AWS::NetworkFirewall::CreateTLSInspectionConfigurationResponse,
      errors: [InsufficientCapacityException, InternalServerError, InvalidRequestException, LimitExceededException, ThrottlingException]

    # Creates a firewall endpoint for an Network Firewall firewall. This
    # type of firewall endpoint is independent of the firewall endpoints
    # that you specify in the `Firewall` itself, and you define it in
    # addition to those endpoints after the firewall has been created. You
    # can define a VPC endpoint association using a different VPC than the
    # one you used in the firewall specifications.
    cbor_operation create_vpc_endpoint_association, "CreateVpcEndpointAssociation", ::AWS::NetworkFirewall::CreateVpcEndpointAssociationRequest, ::AWS::NetworkFirewall::CreateVpcEndpointAssociationResponse,
      errors: [InsufficientCapacityException, InternalServerError, InvalidOperationException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Deletes a container association. The resource transitions to a
    # `DELETING` state. Deletion is asynchronous - Network Firewall returns
    # immediately while cleanup proceeds in the background. You can't delete
    # a container association while a rule group references it.
    cbor_operation delete_container_association, "DeleteContainerAssociation", ::AWS::NetworkFirewall::DeleteContainerAssociationRequest, ::AWS::NetworkFirewall::DeleteContainerAssociationResponse,
      errors: [InternalServerError, InvalidOperationException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes the specified Firewall and its FirewallStatus. This operation
    # requires the firewall's `DeleteProtection` flag to be `FALSE`. You
    # can't revert this operation.
    #
    # You can check whether a firewall is in use by reviewing the route
    # tables for the Availability Zones where you have firewall subnet
    # mappings. Retrieve the subnet mappings by calling DescribeFirewall.
    # You define and update the route tables through Amazon VPC. As needed,
    # update the route tables for the zones to remove the firewall
    # endpoints. When the route tables no longer use the firewall endpoints,
    # you can remove the firewall safely.
    #
    # To delete a firewall, remove the delete protection if you need to
    # using UpdateFirewallDeleteProtection, then delete the firewall by
    # calling DeleteFirewall.
    #
    # Deleting a proxy mode firewall detaches its NAT gateways. To also
    # delete the NAT gateways that Network Firewall created for the
    # firewall, specify `DeleteAssociatedNatGateways`.
    cbor_operation delete_firewall, "DeleteFirewall", ::AWS::NetworkFirewall::DeleteFirewallRequest, ::AWS::NetworkFirewall::DeleteFirewallResponse,
      errors: [InternalServerError, InvalidOperationException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnsupportedOperationException]

    # Deletes the specified FirewallPolicy.
    cbor_operation delete_firewall_policy, "DeleteFirewallPolicy", ::AWS::NetworkFirewall::DeleteFirewallPolicyRequest, ::AWS::NetworkFirewall::DeleteFirewallPolicyResponse,
      errors: [InternalServerError, InvalidOperationException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnsupportedOperationException]

    # Deletes the specified FirewallPolicyV2.
    cbor_operation delete_firewall_policy_v2, "DeleteFirewallPolicyV2", ::AWS::NetworkFirewall::DeleteFirewallPolicyV2Request, ::AWS::NetworkFirewall::DeleteFirewallPolicyV2Response,
      errors: [InternalServerError, InvalidOperationException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnsupportedOperationException]

    # Deletes a transit gateway attachment from a Network Firewall. Either
    # the firewall owner or the transit gateway owner can delete the
    # attachment.
    #
    # **Important:**
    #
    # After you delete a transit gateway attachment, traffic will no longer
    # flow through the firewall endpoints.
    #
    # After you initiate the delete operation, use DescribeFirewall to
    # monitor the deletion status.
    cbor_operation delete_network_firewall_transit_gateway_attachment, "DeleteNetworkFirewallTransitGatewayAttachment", ::AWS::NetworkFirewall::DeleteNetworkFirewallTransitGatewayAttachmentRequest, ::AWS::NetworkFirewall::DeleteNetworkFirewallTransitGatewayAttachmentResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes the specified proxy.
    #
    # Detaches a Proxy configuration from a NAT Gateway.
    cbor_operation delete_proxy, "DeleteProxy", ::AWS::NetworkFirewall::DeleteProxyRequest, ::AWS::NetworkFirewall::DeleteProxyResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnsupportedOperationException]

    # Deletes a resource policy that you created in a PutResourcePolicy
    # request.
    cbor_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::NetworkFirewall::DeleteResourcePolicyRequest, ::AWS::NetworkFirewall::DeleteResourcePolicyResponse,
      errors: [InternalServerError, InvalidRequestException, InvalidResourcePolicyException, ResourceNotFoundException, ThrottlingException]

    # Deletes the specified RuleGroup.
    cbor_operation delete_rule_group, "DeleteRuleGroup", ::AWS::NetworkFirewall::DeleteRuleGroupRequest, ::AWS::NetworkFirewall::DeleteRuleGroupResponse,
      errors: [InternalServerError, InvalidOperationException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnsupportedOperationException]

    # Deletes the specified TLSInspectionConfiguration.
    cbor_operation delete_tls_inspection_configuration, "DeleteTLSInspectionConfiguration", ::AWS::NetworkFirewall::DeleteTLSInspectionConfigurationRequest, ::AWS::NetworkFirewall::DeleteTLSInspectionConfigurationResponse,
      errors: [InternalServerError, InvalidOperationException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes the specified VpcEndpointAssociation.
    #
    # You can check whether an endpoint association is in use by reviewing
    # the route tables for the Availability Zones where you have the
    # endpoint subnet mapping. You can retrieve the subnet mapping by
    # calling DescribeVpcEndpointAssociation. You define and update the
    # route tables through Amazon VPC. As needed, update the route tables
    # for the Availability Zone to remove the firewall endpoint for the
    # association. When the route tables no longer use the firewall
    # endpoint, you can remove the endpoint association safely.
    cbor_operation delete_vpc_endpoint_association, "DeleteVpcEndpointAssociation", ::AWS::NetworkFirewall::DeleteVpcEndpointAssociationRequest, ::AWS::NetworkFirewall::DeleteVpcEndpointAssociationResponse,
      errors: [InternalServerError, InvalidOperationException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the configuration and status of a container association.
    cbor_operation describe_container_association, "DescribeContainerAssociation", ::AWS::NetworkFirewall::DescribeContainerAssociationRequest, ::AWS::NetworkFirewall::DescribeContainerAssociationResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns the data objects for the specified firewall.
    cbor_operation describe_firewall, "DescribeFirewall", ::AWS::NetworkFirewall::DescribeFirewallRequest, ::AWS::NetworkFirewall::DescribeFirewallResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns the high-level information about a firewall, including the
    # Availability Zones where the Firewall is currently in use.
    cbor_operation describe_firewall_metadata, "DescribeFirewallMetadata", ::AWS::NetworkFirewall::DescribeFirewallMetadataRequest, ::AWS::NetworkFirewall::DescribeFirewallMetadataResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns the data objects for the specified firewall policy.
    cbor_operation describe_firewall_policy, "DescribeFirewallPolicy", ::AWS::NetworkFirewall::DescribeFirewallPolicyRequest, ::AWS::NetworkFirewall::DescribeFirewallPolicyResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns the data objects for the specified Next Generation policy.
    cbor_operation describe_firewall_policy_v2, "DescribeFirewallPolicyV2", ::AWS::NetworkFirewall::DescribeFirewallPolicyV2Request, ::AWS::NetworkFirewall::DescribeFirewallPolicyV2Response,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns key information about a specific flow operation.
    cbor_operation describe_flow_operation, "DescribeFlowOperation", ::AWS::NetworkFirewall::DescribeFlowOperationRequest, ::AWS::NetworkFirewall::DescribeFlowOperationResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns the logging configuration for the specified firewall.
    cbor_operation describe_logging_configuration, "DescribeLoggingConfiguration", ::AWS::NetworkFirewall::DescribeLoggingConfigurationRequest, ::AWS::NetworkFirewall::DescribeLoggingConfigurationResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns the data objects for the specified proxy.
    cbor_operation describe_proxy, "DescribeProxy", ::AWS::NetworkFirewall::DescribeProxyRequest, ::AWS::NetworkFirewall::DescribeProxyResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves a resource policy that you created in a PutResourcePolicy
    # request.
    cbor_operation describe_resource_policy, "DescribeResourcePolicy", ::AWS::NetworkFirewall::DescribeResourcePolicyRequest, ::AWS::NetworkFirewall::DescribeResourcePolicyResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns the data objects for the specified rule group.
    cbor_operation describe_rule_group, "DescribeRuleGroup", ::AWS::NetworkFirewall::DescribeRuleGroupRequest, ::AWS::NetworkFirewall::DescribeRuleGroupResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # High-level information about a rule group, returned by operations like
    # create and describe. You can use the information provided in the
    # metadata to retrieve and manage a rule group. You can retrieve all
    # objects for a rule group by calling DescribeRuleGroup.
    cbor_operation describe_rule_group_metadata, "DescribeRuleGroupMetadata", ::AWS::NetworkFirewall::DescribeRuleGroupMetadataRequest, ::AWS::NetworkFirewall::DescribeRuleGroupMetadataResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns detailed information for a stateful rule group.
    #
    # For active threat defense Amazon Web Services managed rule groups,
    # this operation provides insight into the protections enabled by the
    # rule group, based on Suricata rule metadata fields. Summaries are
    # available for rule groups you manage and for active threat defense
    # Amazon Web Services managed rule groups.
    #
    # To modify how threat information appears in summaries, use the
    # `SummaryConfiguration` parameter in UpdateRuleGroup.
    cbor_operation describe_rule_group_summary, "DescribeRuleGroupSummary", ::AWS::NetworkFirewall::DescribeRuleGroupSummaryRequest, ::AWS::NetworkFirewall::DescribeRuleGroupSummaryResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns the data objects for the specified TLS inspection
    # configuration.
    cbor_operation describe_tls_inspection_configuration, "DescribeTLSInspectionConfiguration", ::AWS::NetworkFirewall::DescribeTLSInspectionConfigurationRequest, ::AWS::NetworkFirewall::DescribeTLSInspectionConfigurationResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns the data object for the specified VPC endpoint association.
    cbor_operation describe_vpc_endpoint_association, "DescribeVpcEndpointAssociation", ::AWS::NetworkFirewall::DescribeVpcEndpointAssociationRequest, ::AWS::NetworkFirewall::DescribeVpcEndpointAssociationResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Removes the specified Availability Zone associations from a transit
    # gateway-attached firewall. This removes the firewall endpoints from
    # these Availability Zones and stops traffic filtering in those zones.
    # Before removing an Availability Zone, ensure you've updated your
    # transit gateway route tables to redirect traffic appropriately.
    #
    # **Note:**
    #
    # If `AvailabilityZoneChangeProtection` is enabled, you must first
    # disable it using UpdateAvailabilityZoneChangeProtection.
    #
    # To verify the status of your Availability Zone changes, use
    # DescribeFirewall.
    cbor_operation disassociate_availability_zones, "DisassociateAvailabilityZones", ::AWS::NetworkFirewall::DisassociateAvailabilityZonesRequest, ::AWS::NetworkFirewall::DisassociateAvailabilityZonesResponse,
      errors: [InternalServerError, InvalidOperationException, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ThrottlingException]

    # Removes the specified subnet associations from the firewall. This
    # removes the firewall endpoints from the subnets and removes any
    # network filtering protections that the endpoints were providing.
    #
    # For a proxy mode firewall, this also removes the firewall's proxy DNS
    # record in the Availability Zone and detaches the Availability Zone's
    # NAT gateway from the firewall. Network Firewall keeps the NAT gateway.
    # You can't remove the firewall's last Availability Zone. To do that,
    # delete the firewall. If a VPC endpoint association exists in the
    # Availability Zone, delete it first.
    cbor_operation disassociate_subnets, "DisassociateSubnets", ::AWS::NetworkFirewall::DisassociateSubnetsRequest, ::AWS::NetworkFirewall::DisassociateSubnetsResponse,
      errors: [InternalServerError, InvalidOperationException, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ThrottlingException]

    # The results of a `COMPLETED` analysis report generated with
    # StartAnalysisReport.
    #
    # For more information, see AnalysisTypeReportResult.
    cbor_operation get_analysis_report_results, "GetAnalysisReportResults", ::AWS::NetworkFirewall::GetAnalysisReportResultsRequest, ::AWS::NetworkFirewall::GetAnalysisReportResultsResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns a list of all traffic analysis reports generated within the
    # last 30 days.
    cbor_operation list_analysis_reports, "ListAnalysisReports", ::AWS::NetworkFirewall::ListAnalysisReportsRequest, ::AWS::NetworkFirewall::ListAnalysisReportsResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the container associations in your account and Region. Use the
    # `NextToken` parameter in subsequent requests to retrieve additional
    # results.
    cbor_operation list_container_associations, "ListContainerAssociations", ::AWS::NetworkFirewall::ListContainerAssociationsRequest, ::AWS::NetworkFirewall::ListContainerAssociationsResponse,
      errors: [InternalServerError, InvalidRequestException, ThrottlingException]

    # Lists the active context stores that are associated with your
    # firewalls. A context store records network resources that can be used
    # to evaluate context-aware rules. You can list the following resource
    # types: VPCs, subnets, security groups, and transit gateway
    # attachments.
    #
    # When using a small page size, a single call might not return the full
    # list. A response can contain fewer than `MaxResults` results, or none,
    # and still include a `NextToken`. Keep making requests until the
    # response does not include a `NextToken`.
    cbor_operation list_context_stores, "ListContextStores", ::AWS::NetworkFirewall::ListContextStoresRequest, ::AWS::NetworkFirewall::ListContextStoresResponse,
      errors: [InternalServerError, InvalidRequestException, ThrottlingException]

    # Retrieves the metadata for the firewall policies that you have
    # defined. Depending on your setting for max results and the number of
    # firewall policies, a single call might not return the full list.
    cbor_operation list_firewall_policies, "ListFirewallPolicies", ::AWS::NetworkFirewall::ListFirewallPoliciesRequest, ::AWS::NetworkFirewall::ListFirewallPoliciesResponse,
      errors: [InternalServerError, InvalidRequestException, ThrottlingException]

    # Retrieves the metadata for the Next Generation policies that you have
    # defined. Depending on your setting for max results and the number of
    # firewall policies, a single call might not return the full list.
    cbor_operation list_firewall_policies_v2, "ListFirewallPoliciesV2", ::AWS::NetworkFirewall::ListFirewallPoliciesV2Request, ::AWS::NetworkFirewall::ListFirewallPoliciesV2Response,
      errors: [InternalServerError, InvalidRequestException, ThrottlingException]

    # Retrieves the metadata for the firewalls that you have defined. If you
    # provide VPC identifiers in your request, this returns only the
    # firewalls for those VPCs.
    #
    # Depending on your setting for max results and the number of firewalls,
    # a single call might not return the full list.
    cbor_operation list_firewalls, "ListFirewalls", ::AWS::NetworkFirewall::ListFirewallsRequest, ::AWS::NetworkFirewall::ListFirewallsResponse,
      errors: [InternalServerError, InvalidRequestException, ThrottlingException]

    # Returns the results of a specific flow operation.
    #
    # Flow operations let you manage the flows tracked in the flow table,
    # also known as the firewall table.
    #
    # A flow is network traffic that is monitored by a firewall, either by
    # stateful or stateless rules. For traffic to be considered part of a
    # flow, it must share Destination, DestinationPort, Direction, Protocol,
    # Source, and SourcePort.
    cbor_operation list_flow_operation_results, "ListFlowOperationResults", ::AWS::NetworkFirewall::ListFlowOperationResultsRequest, ::AWS::NetworkFirewall::ListFlowOperationResultsResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns a list of all flow operations ran in a specific firewall. You
    # can optionally narrow the request scope by specifying the operation
    # type or Availability Zone associated with a firewall's flow
    # operations.
    #
    # Flow operations let you manage the flows tracked in the flow table,
    # also known as the firewall table.
    #
    # A flow is network traffic that is monitored by a firewall, either by
    # stateful or stateless rules. For traffic to be considered part of a
    # flow, it must share Destination, DestinationPort, Direction, Protocol,
    # Source, and SourcePort.
    cbor_operation list_flow_operations, "ListFlowOperations", ::AWS::NetworkFirewall::ListFlowOperationsRequest, ::AWS::NetworkFirewall::ListFlowOperationsResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the resources that a context store records. The context store
    # must be associated with a transit gateway that your firewall is
    # attached to. You can filter the results by Region, resource type, or
    # both.
    #
    # When using a small page size, a single call might not return the full
    # list. A response can contain fewer than `MaxResults` results, or none,
    # and still include a `NextToken`. Keep making requests until the
    # response does not include a `NextToken`.
    cbor_operation list_resources_in_context_store, "ListResourcesInContextStore", ::AWS::NetworkFirewall::ListResourcesInContextStoreRequest, ::AWS::NetworkFirewall::ListResourcesInContextStoreResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the metadata for the rule groups that you have defined.
    # Depending on your setting for max results and the number of rule
    # groups, a single call might not return the full list.
    cbor_operation list_rule_groups, "ListRuleGroups", ::AWS::NetworkFirewall::ListRuleGroupsRequest, ::AWS::NetworkFirewall::ListRuleGroupsResponse,
      errors: [InternalServerError, InvalidRequestException, ThrottlingException]

    # Retrieves the tags associated with the specified resource. Tags are
    # key:value pairs that you can use to categorize and manage your
    # resources, for purposes like billing. For example, you might set the
    # tag key to "customer" and the value to the customer name or ID. You
    # can specify one or more tags to add to each Amazon Web Services
    # resource, up to 50 tags for a resource.
    #
    # You can tag the Amazon Web Services resources that you manage through
    # Network Firewall: firewalls, firewall policies, and rule groups.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::NetworkFirewall::ListTagsForResourceRequest, ::AWS::NetworkFirewall::ListTagsForResourceResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the metadata for the TLS inspection configurations that you
    # have defined. Depending on your setting for max results and the number
    # of TLS inspection configurations, a single call might not return the
    # full list.
    cbor_operation list_tls_inspection_configurations, "ListTLSInspectionConfigurations", ::AWS::NetworkFirewall::ListTLSInspectionConfigurationsRequest, ::AWS::NetworkFirewall::ListTLSInspectionConfigurationsResponse,
      errors: [InternalServerError, InvalidRequestException, ThrottlingException]

    # Retrieves the metadata for the VPC endpoint associations that you have
    # defined. If you specify a fireawll, this returns only the endpoint
    # associations for that firewall.
    #
    # Depending on your setting for max results and the number of
    # associations, a single call might not return the full list.
    cbor_operation list_vpc_endpoint_associations, "ListVpcEndpointAssociations", ::AWS::NetworkFirewall::ListVpcEndpointAssociationsRequest, ::AWS::NetworkFirewall::ListVpcEndpointAssociationsResponse,
      errors: [InternalServerError, InvalidRequestException, ThrottlingException]

    # Creates or updates an IAM policy for your rule group, firewall policy,
    # or firewall. Use this to share these resources between accounts. This
    # operation works in conjunction with the Amazon Web Services Resource
    # Access Manager (RAM) service to manage resource sharing for Network
    # Firewall.
    #
    # For information about using sharing with Network Firewall resources,
    # see [Sharing Network Firewall
    # resources](https://docs.aws.amazon.com/network-firewall/latest/developerguide/sharing.html)
    # in the *Network Firewall Developer Guide*.
    #
    # Use this operation to create or update a resource policy for your
    # Network Firewall rule group, firewall policy, or firewall. In the
    # resource policy, you specify the accounts that you want to share the
    # Network Firewall resource with and the operations that you want the
    # accounts to be able to perform.
    #
    # When you add an account in the resource policy, you then run the
    # following Resource Access Manager (RAM) operations to access and
    # accept the shared resource.
    #
    # - [GetResourceShareInvitations](https://docs.aws.amazon.com/ram/latest/APIReference/API_GetResourceShareInvitations.html)
    #   - Returns the Amazon Resource Names (ARNs) of the resource share
    #   invitations.
    # - [AcceptResourceShareInvitation](https://docs.aws.amazon.com/ram/latest/APIReference/API_AcceptResourceShareInvitation.html)
    #   - Accepts the share invitation for a specified resource share.
    #
    # For additional information about resource sharing using RAM, see
    # [Resource Access Manager User
    # Guide](https://docs.aws.amazon.com/ram/latest/userguide/what-is.html).
    cbor_operation put_resource_policy, "PutResourcePolicy", ::AWS::NetworkFirewall::PutResourcePolicyRequest, ::AWS::NetworkFirewall::PutResourcePolicyResponse,
      errors: [InternalServerError, InvalidRequestException, InvalidResourcePolicyException, ResourceNotFoundException, ThrottlingException]

    # Rejects a transit gateway attachment request for Network Firewall.
    # When you reject the attachment request, Network Firewall cancels the
    # creation of routing components between the transit gateway and
    # firewall endpoints.
    #
    # Only the transit gateway owner can reject the attachment. After
    # rejection, no traffic will flow through the firewall endpoints for
    # this attachment.
    #
    # Use DescribeFirewall to monitor the rejection status. To accept the
    # attachment instead of rejecting it, use
    # AcceptNetworkFirewallTransitGatewayAttachment.
    #
    # **Note:**
    #
    # Once rejected, you cannot reverse this action. To establish
    # connectivity, you must create a new transit gateway-attached firewall.
    cbor_operation reject_network_firewall_transit_gateway_attachment, "RejectNetworkFirewallTransitGatewayAttachment", ::AWS::NetworkFirewall::RejectNetworkFirewallTransitGatewayAttachmentRequest, ::AWS::NetworkFirewall::RejectNetworkFirewallTransitGatewayAttachmentResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Generates a traffic analysis report for the timeframe and traffic type
    # you specify.
    #
    # For information on the contents of a traffic analysis report, see
    # AnalysisReport.
    cbor_operation start_analysis_report, "StartAnalysisReport", ::AWS::NetworkFirewall::StartAnalysisReportRequest, ::AWS::NetworkFirewall::StartAnalysisReportResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Begins capturing the flows in a firewall, according to the filters you
    # define. Captures are similar, but not identical to snapshots. Capture
    # operations provide visibility into flows that are not closed and are
    # tracked by a firewall's flow table. Unlike snapshots, captures are a
    # time-boxed view.
    #
    # A flow is network traffic that is monitored by a firewall, either by
    # stateful or stateless rules. For traffic to be considered part of a
    # flow, it must share Destination, DestinationPort, Direction, Protocol,
    # Source, and SourcePort.
    #
    # **Note:**
    #
    # To avoid encountering operation limits, you should avoid starting
    # captures with broad filters, like wide IP ranges. Instead, we
    # recommend you define more specific criteria with `FlowFilters`, like
    # narrow IP ranges, ports, or protocols.
    cbor_operation start_flow_capture, "StartFlowCapture", ::AWS::NetworkFirewall::StartFlowCaptureRequest, ::AWS::NetworkFirewall::StartFlowCaptureResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Begins the flushing of traffic from the firewall, according to the
    # filters you define. When the operation starts, impacted flows are
    # temporarily marked as timed out before the Suricata engine prunes, or
    # flushes, the flows from the firewall table.
    #
    # **Important:**
    #
    # While the flush completes, impacted flows are processed as midstream
    # traffic. This may result in a temporary increase in midstream traffic
    # metrics. We recommend that you double check your stream exception
    # policy before you perform a flush operation.
    cbor_operation start_flow_flush, "StartFlowFlush", ::AWS::NetworkFirewall::StartFlowFlushRequest, ::AWS::NetworkFirewall::StartFlowFlushResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Adds the specified tags to the specified resource. Tags are key:value
    # pairs that you can use to categorize and manage your resources, for
    # purposes like billing. For example, you might set the tag key to
    # "customer" and the value to the customer name or ID. You can specify
    # one or more tags to add to each Amazon Web Services resource, up to 50
    # tags for a resource.
    #
    # You can tag the Amazon Web Services resources that you manage through
    # Network Firewall: firewalls, firewall policies, and rule groups.
    cbor_operation tag_resource, "TagResource", ::AWS::NetworkFirewall::TagResourceRequest, ::AWS::NetworkFirewall::TagResourceResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Removes the tags with the specified keys from the specified resource.
    # Tags are key:value pairs that you can use to categorize and manage
    # your resources, for purposes like billing. For example, you might set
    # the tag key to "customer" and the value to the customer name or ID.
    # You can specify one or more tags to add to each Amazon Web Services
    # resource, up to 50 tags for a resource.
    #
    # You can manage tags for the Amazon Web Services resources that you
    # manage through Network Firewall: firewalls, firewall policies, and
    # rule groups.
    cbor_operation untag_resource, "UntagResource", ::AWS::NetworkFirewall::UntagResourceRequest, ::AWS::NetworkFirewall::UntagResourceResponse,
      errors: [InternalServerError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Modifies the `AvailabilityZoneChangeProtection` setting for a transit
    # gateway-attached firewall. When enabled, this setting prevents
    # accidental changes to the firewall's Availability Zone configuration.
    # This helps protect against disrupting traffic flow in production
    # environments.
    #
    # When enabled, you must disable this protection before using
    # AssociateAvailabilityZones or DisassociateAvailabilityZones to modify
    # the firewall's Availability Zone configuration.
    cbor_operation update_availability_zone_change_protection, "UpdateAvailabilityZoneChangeProtection", ::AWS::NetworkFirewall::UpdateAvailabilityZoneChangeProtectionRequest, ::AWS::NetworkFirewall::UpdateAvailabilityZoneChangeProtectionResponse,
      errors: [InternalServerError, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ResourceOwnerCheckException, ThrottlingException]

    # Updates the monitoring configurations and description of a container
    # association. You can't change the container type after creation.
    # Provide an update token to enable optimistic concurrency control.
    cbor_operation update_container_association, "UpdateContainerAssociation", ::AWS::NetworkFirewall::UpdateContainerAssociationRequest, ::AWS::NetworkFirewall::UpdateContainerAssociationResponse,
      errors: [InternalServerError, InvalidRequestException, InvalidTokenException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Enables specific types of firewall analysis on a specific firewall you
    # define.
    cbor_operation update_firewall_analysis_settings, "UpdateFirewallAnalysisSettings", ::AWS::NetworkFirewall::UpdateFirewallAnalysisSettingsRequest, ::AWS::NetworkFirewall::UpdateFirewallAnalysisSettingsResponse,
      errors: [InternalServerError, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ThrottlingException]

    # Modifies the flag, `DeleteProtection`, which indicates whether it is
    # possible to delete the firewall. If the flag is set to `TRUE`, the
    # firewall is protected against deletion. This setting helps protect
    # against accidentally deleting a firewall that's in use.
    cbor_operation update_firewall_delete_protection, "UpdateFirewallDeleteProtection", ::AWS::NetworkFirewall::UpdateFirewallDeleteProtectionRequest, ::AWS::NetworkFirewall::UpdateFirewallDeleteProtectionResponse,
      errors: [InternalServerError, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ResourceOwnerCheckException, ThrottlingException]

    # Modifies the description for the specified firewall. Use the
    # description to help you identify the firewall when you're working with
    # it.
    cbor_operation update_firewall_description, "UpdateFirewallDescription", ::AWS::NetworkFirewall::UpdateFirewallDescriptionRequest, ::AWS::NetworkFirewall::UpdateFirewallDescriptionResponse,
      errors: [InternalServerError, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ThrottlingException]

    # A complex type that contains settings for encryption of your firewall
    # resources.
    cbor_operation update_firewall_encryption_configuration, "UpdateFirewallEncryptionConfiguration", ::AWS::NetworkFirewall::UpdateFirewallEncryptionConfigurationRequest, ::AWS::NetworkFirewall::UpdateFirewallEncryptionConfigurationResponse,
      errors: [InternalServerError, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ResourceOwnerCheckException, ThrottlingException]

    # Updates the properties of the specified firewall policy.
    cbor_operation update_firewall_policy, "UpdateFirewallPolicy", ::AWS::NetworkFirewall::UpdateFirewallPolicyRequest, ::AWS::NetworkFirewall::UpdateFirewallPolicyResponse,
      errors: [InternalServerError, InvalidOperationException, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ThrottlingException]

    # Modifies the flag, `ChangeProtection`, which indicates whether it is
    # possible to change the firewall. If the flag is set to `TRUE`, the
    # firewall is protected from changes. This setting helps protect against
    # accidentally changing a firewall that's in use.
    cbor_operation update_firewall_policy_change_protection, "UpdateFirewallPolicyChangeProtection", ::AWS::NetworkFirewall::UpdateFirewallPolicyChangeProtectionRequest, ::AWS::NetworkFirewall::UpdateFirewallPolicyChangeProtectionResponse,
      errors: [InternalServerError, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ResourceOwnerCheckException, ThrottlingException]

    # Updates the properties of the specified Next Generation policy.
    cbor_operation update_firewall_policy_v2, "UpdateFirewallPolicyV2", ::AWS::NetworkFirewall::UpdateFirewallPolicyV2Request, ::AWS::NetworkFirewall::UpdateFirewallPolicyV2Response,
      errors: [InternalServerError, InvalidOperationException, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ThrottlingException]

    # Sets the logging configuration for the specified firewall.
    #
    # To change the logging configuration, retrieve the LoggingConfiguration
    # by calling DescribeLoggingConfiguration, then change it and provide
    # the modified object to this update call. You must change the logging
    # configuration one LogDestinationConfig at a time inside the retrieved
    # LoggingConfiguration object.
    #
    # You can perform only one of the following actions in any call to
    # `UpdateLoggingConfiguration`:
    #
    # - Create a new log destination object by adding a single
    #   `LogDestinationConfig` array element to `LogDestinationConfigs`.
    # - Delete a log destination object by removing a single
    #   `LogDestinationConfig` array element from `LogDestinationConfigs`.
    # - Change the `LogDestination` setting in a single
    #   `LogDestinationConfig` array element.
    #
    # You can't change the `LogDestinationType` or `LogType` in a
    # `LogDestinationConfig`. To change these settings, delete the existing
    # `LogDestinationConfig` object and create a new one, using two separate
    # calls to this update operation.
    cbor_operation update_logging_configuration, "UpdateLoggingConfiguration", ::AWS::NetworkFirewall::UpdateLoggingConfigurationRequest, ::AWS::NetworkFirewall::UpdateLoggingConfigurationResponse,
      errors: [InternalServerError, InvalidRequestException, InvalidTokenException, LogDestinationPermissionException, ResourceNotFoundException, ThrottlingException]

    # Modifies the proxy settings of a proxy mode firewall. Use this
    # operation to change the ports and protocols on which the firewall's
    # proxy listens for traffic. The new listeners take effect without
    # recreating the firewall.
    #
    # The `ProxySettings` that you provide replace the firewall's current
    # proxy settings. If you created the firewall with your own
    # `CertificateArn` and `DomainName`, you must specify the same values in
    # every request. You can't change or remove them.
    cbor_operation update_proxy_settings, "UpdateProxySettings", ::AWS::NetworkFirewall::UpdateProxySettingsRequest, ::AWS::NetworkFirewall::UpdateProxySettingsResponse,
      errors: [InternalServerError, InvalidOperationException, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ResourceOwnerCheckException, ThrottlingException]

    # Updates the rule settings for the specified rule group. You use a rule
    # group by reference in one or more firewall policies. When you modify a
    # rule group, you modify all firewall policies that use the rule group.
    #
    # To update a rule group, first call DescribeRuleGroup to retrieve the
    # current RuleGroup object, update the object as needed, and then
    # provide the updated object to this call.
    cbor_operation update_rule_group, "UpdateRuleGroup", ::AWS::NetworkFirewall::UpdateRuleGroupRequest, ::AWS::NetworkFirewall::UpdateRuleGroupResponse,
      errors: [InternalServerError, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ThrottlingException]

    cbor_operation update_subnet_change_protection, "UpdateSubnetChangeProtection", ::AWS::NetworkFirewall::UpdateSubnetChangeProtectionRequest, ::AWS::NetworkFirewall::UpdateSubnetChangeProtectionResponse,
      errors: [InternalServerError, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ResourceOwnerCheckException, ThrottlingException]

    # Updates the TLS inspection configuration settings for the specified
    # TLS inspection configuration. You use a TLS inspection configuration
    # by referencing it in one or more firewall policies. When you modify a
    # TLS inspection configuration, you modify all firewall policies that
    # use the TLS inspection configuration.
    #
    # To update a TLS inspection configuration, first call
    # DescribeTLSInspectionConfiguration to retrieve the current
    # TLSInspectionConfiguration object, update the object as needed, and
    # then provide the updated object to this call.
    cbor_operation update_tls_inspection_configuration, "UpdateTLSInspectionConfiguration", ::AWS::NetworkFirewall::UpdateTLSInspectionConfigurationRequest, ::AWS::NetworkFirewall::UpdateTLSInspectionConfigurationResponse,
      errors: [InternalServerError, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ThrottlingException]

    def get_analysis_report_results_pages(input : GetAnalysisReportResultsRequest) : ::Iterator(GetAnalysisReportResultsResponse)
      Paginators::GetAnalysisReportResults.new(self, input)
    end

    define_kwargs_overload(:get_analysis_report_results_pages, GetAnalysisReportResultsRequest, ::Iterator(GetAnalysisReportResultsResponse))

    def get_analysis_report_results_each_item(input : GetAnalysisReportResultsRequest) : ::Iterator(AnalysisTypeReportResult)
      get_analysis_report_results_pages(input).flat_map do |page|
        page.analysis_report_results || ::Array(AnalysisTypeReportResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_analysis_report_results_each_item, GetAnalysisReportResultsRequest, ::Iterator(AnalysisTypeReportResult))

    def list_analysis_reports_pages(input : ListAnalysisReportsRequest) : ::Iterator(ListAnalysisReportsResponse)
      Paginators::ListAnalysisReports.new(self, input)
    end

    define_kwargs_overload(:list_analysis_reports_pages, ListAnalysisReportsRequest, ::Iterator(ListAnalysisReportsResponse))

    def list_analysis_reports_each_item(input : ListAnalysisReportsRequest) : ::Iterator(AnalysisReport)
      list_analysis_reports_pages(input).flat_map do |page|
        page.analysis_reports || ::Array(AnalysisReport?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_analysis_reports_each_item, ListAnalysisReportsRequest, ::Iterator(AnalysisReport))

    def list_container_associations_pages(input : ListContainerAssociationsRequest) : ::Iterator(ListContainerAssociationsResponse)
      Paginators::ListContainerAssociations.new(self, input)
    end

    define_kwargs_overload(:list_container_associations_pages, ListContainerAssociationsRequest, ::Iterator(ListContainerAssociationsResponse))

    def list_container_associations_each_item(input : ListContainerAssociationsRequest) : ::Iterator(ContainerAssociationSummary)
      list_container_associations_pages(input).flat_map do |page|
        page.container_associations || ::Array(ContainerAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_container_associations_each_item, ListContainerAssociationsRequest, ::Iterator(ContainerAssociationSummary))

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

    def list_firewall_policies_pages(input : ListFirewallPoliciesRequest) : ::Iterator(ListFirewallPoliciesResponse)
      Paginators::ListFirewallPolicies.new(self, input)
    end

    define_kwargs_overload(:list_firewall_policies_pages, ListFirewallPoliciesRequest, ::Iterator(ListFirewallPoliciesResponse))

    def list_firewall_policies_each_item(input : ListFirewallPoliciesRequest) : ::Iterator(FirewallPolicyMetadata)
      list_firewall_policies_pages(input).flat_map do |page|
        page.firewall_policies || ::Array(FirewallPolicyMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_firewall_policies_each_item, ListFirewallPoliciesRequest, ::Iterator(FirewallPolicyMetadata))

    def list_firewall_policies_v2_pages(input : ListFirewallPoliciesV2Request) : ::Iterator(ListFirewallPoliciesV2Response)
      Paginators::ListFirewallPoliciesV2.new(self, input)
    end

    define_kwargs_overload(:list_firewall_policies_v2_pages, ListFirewallPoliciesV2Request, ::Iterator(ListFirewallPoliciesV2Response))

    def list_firewall_policies_v2_each_item(input : ListFirewallPoliciesV2Request) : ::Iterator(FirewallPolicyV2Metadata)
      list_firewall_policies_v2_pages(input).flat_map do |page|
        page.firewall_policies_v2 || ::Array(FirewallPolicyV2Metadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_firewall_policies_v2_each_item, ListFirewallPoliciesV2Request, ::Iterator(FirewallPolicyV2Metadata))

    def list_firewalls_pages(input : ListFirewallsRequest) : ::Iterator(ListFirewallsResponse)
      Paginators::ListFirewalls.new(self, input)
    end

    define_kwargs_overload(:list_firewalls_pages, ListFirewallsRequest, ::Iterator(ListFirewallsResponse))

    def list_firewalls_each_item(input : ListFirewallsRequest) : ::Iterator(FirewallMetadata)
      list_firewalls_pages(input).flat_map do |page|
        page.firewalls || ::Array(FirewallMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_firewalls_each_item, ListFirewallsRequest, ::Iterator(FirewallMetadata))

    def list_flow_operation_results_pages(input : ListFlowOperationResultsRequest) : ::Iterator(ListFlowOperationResultsResponse)
      Paginators::ListFlowOperationResults.new(self, input)
    end

    define_kwargs_overload(:list_flow_operation_results_pages, ListFlowOperationResultsRequest, ::Iterator(ListFlowOperationResultsResponse))

    def list_flow_operation_results_each_item(input : ListFlowOperationResultsRequest) : ::Iterator(Flow)
      list_flow_operation_results_pages(input).flat_map do |page|
        page.flows || ::Array(Flow?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flow_operation_results_each_item, ListFlowOperationResultsRequest, ::Iterator(Flow))

    def list_flow_operations_pages(input : ListFlowOperationsRequest) : ::Iterator(ListFlowOperationsResponse)
      Paginators::ListFlowOperations.new(self, input)
    end

    define_kwargs_overload(:list_flow_operations_pages, ListFlowOperationsRequest, ::Iterator(ListFlowOperationsResponse))

    def list_flow_operations_each_item(input : ListFlowOperationsRequest) : ::Iterator(FlowOperationMetadata)
      list_flow_operations_pages(input).flat_map do |page|
        page.flow_operations || ::Array(FlowOperationMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flow_operations_each_item, ListFlowOperationsRequest, ::Iterator(FlowOperationMetadata))

    def list_resources_in_context_store_pages(input : ListResourcesInContextStoreRequest) : ::Iterator(ListResourcesInContextStoreResponse)
      Paginators::ListResourcesInContextStore.new(self, input)
    end

    define_kwargs_overload(:list_resources_in_context_store_pages, ListResourcesInContextStoreRequest, ::Iterator(ListResourcesInContextStoreResponse))

    def list_resources_in_context_store_each_item(input : ListResourcesInContextStoreRequest) : ::Iterator(ResourceContext)
      list_resources_in_context_store_pages(input).flat_map do |page|
        page.resource_contexts || ::Array(ResourceContext?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resources_in_context_store_each_item, ListResourcesInContextStoreRequest, ::Iterator(ResourceContext))

    def list_rule_groups_pages(input : ListRuleGroupsRequest) : ::Iterator(ListRuleGroupsResponse)
      Paginators::ListRuleGroups.new(self, input)
    end

    define_kwargs_overload(:list_rule_groups_pages, ListRuleGroupsRequest, ::Iterator(ListRuleGroupsResponse))

    def list_rule_groups_each_item(input : ListRuleGroupsRequest) : ::Iterator(RuleGroupMetadata)
      list_rule_groups_pages(input).flat_map do |page|
        page.rule_groups || ::Array(RuleGroupMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rule_groups_each_item, ListRuleGroupsRequest, ::Iterator(RuleGroupMetadata))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))

    def list_tls_inspection_configurations_pages(input : ListTLSInspectionConfigurationsRequest) : ::Iterator(ListTLSInspectionConfigurationsResponse)
      Paginators::ListTLSInspectionConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_tls_inspection_configurations_pages, ListTLSInspectionConfigurationsRequest, ::Iterator(ListTLSInspectionConfigurationsResponse))

    def list_tls_inspection_configurations_each_item(input : ListTLSInspectionConfigurationsRequest) : ::Iterator(TLSInspectionConfigurationMetadata)
      list_tls_inspection_configurations_pages(input).flat_map do |page|
        page.tls_inspection_configurations || ::Array(TLSInspectionConfigurationMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tls_inspection_configurations_each_item, ListTLSInspectionConfigurationsRequest, ::Iterator(TLSInspectionConfigurationMetadata))

    def list_vpc_endpoint_associations_pages(input : ListVpcEndpointAssociationsRequest) : ::Iterator(ListVpcEndpointAssociationsResponse)
      Paginators::ListVpcEndpointAssociations.new(self, input)
    end

    define_kwargs_overload(:list_vpc_endpoint_associations_pages, ListVpcEndpointAssociationsRequest, ::Iterator(ListVpcEndpointAssociationsResponse))

    def list_vpc_endpoint_associations_each_item(input : ListVpcEndpointAssociationsRequest) : ::Iterator(VpcEndpointAssociationMetadata)
      list_vpc_endpoint_associations_pages(input).flat_map do |page|
        page.vpc_endpoint_associations || ::Array(VpcEndpointAssociationMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vpc_endpoint_associations_each_item, ListVpcEndpointAssociationsRequest, ::Iterator(VpcEndpointAssociationMetadata))

    def wait_until_firewall_policy_active(input : DescribeFirewallPolicyRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeFirewallPolicyResponse
      AWS::Waiters.poll(
        waiter_name: "FirewallPolicyActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeFirewallPolicyResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_firewall_policy(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.firewall_policy_response).try(&.firewall_policy_status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.firewall_policy_response).try(&.firewall_policy_status).try { |__v| __v.to_s == "ERROR" }))))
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
      end.as(DescribeFirewallPolicyResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_firewall_policy_active, DescribeFirewallPolicyRequest, DescribeFirewallPolicyResponse)
    OPERATIONS = {
      {name: :accept_network_firewall_transit_gateway_attachment, input: AcceptNetworkFirewallTransitGatewayAttachmentRequest, output: AcceptNetworkFirewallTransitGatewayAttachmentResponse, kind: :request},
      {name: :associate_availability_zones, input: AssociateAvailabilityZonesRequest, output: AssociateAvailabilityZonesResponse, kind: :request},
      {name: :associate_firewall_policy, input: AssociateFirewallPolicyRequest, output: AssociateFirewallPolicyResponse, kind: :request},
      {name: :associate_subnets, input: AssociateSubnetsRequest, output: AssociateSubnetsResponse, kind: :request},
      {name: :create_container_association, input: CreateContainerAssociationRequest, output: CreateContainerAssociationResponse, kind: :request},
      {name: :create_firewall, input: CreateFirewallRequest, output: CreateFirewallResponse, kind: :request},
      {name: :create_firewall_policy, input: CreateFirewallPolicyRequest, output: CreateFirewallPolicyResponse, kind: :request},
      {name: :create_firewall_policy_v2, input: CreateFirewallPolicyV2Request, output: CreateFirewallPolicyV2Response, kind: :request},
      {name: :create_rule_group, input: CreateRuleGroupRequest, output: CreateRuleGroupResponse, kind: :request},
      {name: :create_tls_inspection_configuration, input: CreateTLSInspectionConfigurationRequest, output: CreateTLSInspectionConfigurationResponse, kind: :request},
      {name: :create_vpc_endpoint_association, input: CreateVpcEndpointAssociationRequest, output: CreateVpcEndpointAssociationResponse, kind: :request},
      {name: :delete_container_association, input: DeleteContainerAssociationRequest, output: DeleteContainerAssociationResponse, kind: :request},
      {name: :delete_firewall, input: DeleteFirewallRequest, output: DeleteFirewallResponse, kind: :request},
      {name: :delete_firewall_policy, input: DeleteFirewallPolicyRequest, output: DeleteFirewallPolicyResponse, kind: :request},
      {name: :delete_firewall_policy_v2, input: DeleteFirewallPolicyV2Request, output: DeleteFirewallPolicyV2Response, kind: :request},
      {name: :delete_network_firewall_transit_gateway_attachment, input: DeleteNetworkFirewallTransitGatewayAttachmentRequest, output: DeleteNetworkFirewallTransitGatewayAttachmentResponse, kind: :request},
      {name: :delete_proxy, input: DeleteProxyRequest, output: DeleteProxyResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_rule_group, input: DeleteRuleGroupRequest, output: DeleteRuleGroupResponse, kind: :request},
      {name: :delete_tls_inspection_configuration, input: DeleteTLSInspectionConfigurationRequest, output: DeleteTLSInspectionConfigurationResponse, kind: :request},
      {name: :delete_vpc_endpoint_association, input: DeleteVpcEndpointAssociationRequest, output: DeleteVpcEndpointAssociationResponse, kind: :request},
      {name: :describe_container_association, input: DescribeContainerAssociationRequest, output: DescribeContainerAssociationResponse, kind: :request},
      {name: :describe_firewall, input: DescribeFirewallRequest, output: DescribeFirewallResponse, kind: :request},
      {name: :describe_firewall_metadata, input: DescribeFirewallMetadataRequest, output: DescribeFirewallMetadataResponse, kind: :request},
      {name: :describe_firewall_policy, input: DescribeFirewallPolicyRequest, output: DescribeFirewallPolicyResponse, kind: :request},
      {name: :describe_firewall_policy_v2, input: DescribeFirewallPolicyV2Request, output: DescribeFirewallPolicyV2Response, kind: :request},
      {name: :describe_flow_operation, input: DescribeFlowOperationRequest, output: DescribeFlowOperationResponse, kind: :request},
      {name: :describe_logging_configuration, input: DescribeLoggingConfigurationRequest, output: DescribeLoggingConfigurationResponse, kind: :request},
      {name: :describe_proxy, input: DescribeProxyRequest, output: DescribeProxyResponse, kind: :request},
      {name: :describe_resource_policy, input: DescribeResourcePolicyRequest, output: DescribeResourcePolicyResponse, kind: :request},
      {name: :describe_rule_group, input: DescribeRuleGroupRequest, output: DescribeRuleGroupResponse, kind: :request},
      {name: :describe_rule_group_metadata, input: DescribeRuleGroupMetadataRequest, output: DescribeRuleGroupMetadataResponse, kind: :request},
      {name: :describe_rule_group_summary, input: DescribeRuleGroupSummaryRequest, output: DescribeRuleGroupSummaryResponse, kind: :request},
      {name: :describe_tls_inspection_configuration, input: DescribeTLSInspectionConfigurationRequest, output: DescribeTLSInspectionConfigurationResponse, kind: :request},
      {name: :describe_vpc_endpoint_association, input: DescribeVpcEndpointAssociationRequest, output: DescribeVpcEndpointAssociationResponse, kind: :request},
      {name: :disassociate_availability_zones, input: DisassociateAvailabilityZonesRequest, output: DisassociateAvailabilityZonesResponse, kind: :request},
      {name: :disassociate_subnets, input: DisassociateSubnetsRequest, output: DisassociateSubnetsResponse, kind: :request},
      {name: :get_analysis_report_results, input: GetAnalysisReportResultsRequest, output: GetAnalysisReportResultsResponse, kind: :request},
      {name: :list_analysis_reports, input: ListAnalysisReportsRequest, output: ListAnalysisReportsResponse, kind: :request},
      {name: :list_container_associations, input: ListContainerAssociationsRequest, output: ListContainerAssociationsResponse, kind: :request},
      {name: :list_context_stores, input: ListContextStoresRequest, output: ListContextStoresResponse, kind: :request},
      {name: :list_firewall_policies, input: ListFirewallPoliciesRequest, output: ListFirewallPoliciesResponse, kind: :request},
      {name: :list_firewall_policies_v2, input: ListFirewallPoliciesV2Request, output: ListFirewallPoliciesV2Response, kind: :request},
      {name: :list_firewalls, input: ListFirewallsRequest, output: ListFirewallsResponse, kind: :request},
      {name: :list_flow_operation_results, input: ListFlowOperationResultsRequest, output: ListFlowOperationResultsResponse, kind: :request},
      {name: :list_flow_operations, input: ListFlowOperationsRequest, output: ListFlowOperationsResponse, kind: :request},
      {name: :list_resources_in_context_store, input: ListResourcesInContextStoreRequest, output: ListResourcesInContextStoreResponse, kind: :request},
      {name: :list_rule_groups, input: ListRuleGroupsRequest, output: ListRuleGroupsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_tls_inspection_configurations, input: ListTLSInspectionConfigurationsRequest, output: ListTLSInspectionConfigurationsResponse, kind: :request},
      {name: :list_vpc_endpoint_associations, input: ListVpcEndpointAssociationsRequest, output: ListVpcEndpointAssociationsResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :reject_network_firewall_transit_gateway_attachment, input: RejectNetworkFirewallTransitGatewayAttachmentRequest, output: RejectNetworkFirewallTransitGatewayAttachmentResponse, kind: :request},
      {name: :start_analysis_report, input: StartAnalysisReportRequest, output: StartAnalysisReportResponse, kind: :request},
      {name: :start_flow_capture, input: StartFlowCaptureRequest, output: StartFlowCaptureResponse, kind: :request},
      {name: :start_flow_flush, input: StartFlowFlushRequest, output: StartFlowFlushResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_availability_zone_change_protection, input: UpdateAvailabilityZoneChangeProtectionRequest, output: UpdateAvailabilityZoneChangeProtectionResponse, kind: :request},
      {name: :update_container_association, input: UpdateContainerAssociationRequest, output: UpdateContainerAssociationResponse, kind: :request},
      {name: :update_firewall_analysis_settings, input: UpdateFirewallAnalysisSettingsRequest, output: UpdateFirewallAnalysisSettingsResponse, kind: :request},
      {name: :update_firewall_delete_protection, input: UpdateFirewallDeleteProtectionRequest, output: UpdateFirewallDeleteProtectionResponse, kind: :request},
      {name: :update_firewall_description, input: UpdateFirewallDescriptionRequest, output: UpdateFirewallDescriptionResponse, kind: :request},
      {name: :update_firewall_encryption_configuration, input: UpdateFirewallEncryptionConfigurationRequest, output: UpdateFirewallEncryptionConfigurationResponse, kind: :request},
      {name: :update_firewall_policy, input: UpdateFirewallPolicyRequest, output: UpdateFirewallPolicyResponse, kind: :request},
      {name: :update_firewall_policy_change_protection, input: UpdateFirewallPolicyChangeProtectionRequest, output: UpdateFirewallPolicyChangeProtectionResponse, kind: :request},
      {name: :update_firewall_policy_v2, input: UpdateFirewallPolicyV2Request, output: UpdateFirewallPolicyV2Response, kind: :request},
      {name: :update_logging_configuration, input: UpdateLoggingConfigurationRequest, output: UpdateLoggingConfigurationResponse, kind: :request},
      {name: :update_proxy_settings, input: UpdateProxySettingsRequest, output: UpdateProxySettingsResponse, kind: :request},
      {name: :update_rule_group, input: UpdateRuleGroupRequest, output: UpdateRuleGroupResponse, kind: :request},
      {name: :update_subnet_change_protection, input: UpdateSubnetChangeProtectionRequest, output: UpdateSubnetChangeProtectionResponse, kind: :request},
      {name: :update_tls_inspection_configuration, input: UpdateTLSInspectionConfigurationRequest, output: UpdateTLSInspectionConfigurationResponse, kind: :request},
    }
  end
end
