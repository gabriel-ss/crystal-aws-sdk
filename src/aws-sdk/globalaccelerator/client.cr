require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::GlobalAccelerator
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("GlobalAccelerator_V20180706", "globalaccelerator", "1.1", config, sdk_id: "Global Accelerator")
    end

    # Associate a virtual private cloud (VPC) subnet endpoint with your
    # custom routing accelerator.
    #
    # The listener port range must be large enough to support the number of
    # IP addresses that can be 		specified in your subnet. The number of
    # ports required is: subnet size times the number 		of ports per
    # destination EC2 instances. For example, a subnet defined as /24
    # requires a listener 		port range of at least 255 ports.
    #
    # Note: You must have enough remaining listener ports available to 		map
    # to the subnet ports, or the call will fail with a
    # LimitExceededException.
    #
    # By default, all destinations in a subnet in a custom routing
    # accelerator cannot receive traffic. To enable all 			destinations to
    # receive traffic, or to specify individual port mappings that can
    # receive 			traffic, see the
    # [AllowCustomRoutingTraffic](https://docs.aws.amazon.com/global-accelerator/latest/api/API_AllowCustomRoutingTraffic.html)
    # operation.
    json_operation add_custom_routing_endpoints, "AddCustomRoutingEndpoints", ::AWS::GlobalAccelerator::AddCustomRoutingEndpointsRequest, ::AWS::GlobalAccelerator::AddCustomRoutingEndpointsResponse,
      errors: [AccessDeniedException, ConflictException, EndpointAlreadyExistsException, EndpointGroupNotFoundException, InternalServiceErrorException, InvalidArgumentException, LimitExceededException]

    # Add endpoints to an endpoint group. The `AddEndpoints` API operation
    # is the recommended option for adding endpoints. The 			alternative
    # options are to add endpoints when you create an endpoint group (with
    # the
    # 			[CreateEndpointGroup](https://docs.aws.amazon.com/global-accelerator/latest/api/API_CreateEndpointGroup.html)
    # API) 			or when you update an endpoint group (with the
    # 			[UpdateEndpointGroup](https://docs.aws.amazon.com/global-accelerator/latest/api/API_UpdateEndpointGroup.html)
    # API).
    #
    # There are two advantages to using `AddEndpoints` to add endpoints in
    # Global Accelerator:
    #
    # - It's faster, because Global Accelerator only has to resolve the new
    #   endpoints that you're adding, rather than resolving new and existing
    #   endpoints.
    # - It's more convenient, because you don't need to specify the current
    #   endpoints that are already in the endpoint group, in addition to the
    #   new endpoints that you want to add.
    #
    # For information about endpoint types and requirements for endpoints
    # that you can add 			to Global Accelerator, see [Endpoints for standard
    # accelerators](https://docs.aws.amazon.com/global-accelerator/latest/dg/about-endpoints.html)
    # in the *Global Accelerator Developer Guide*.
    json_operation add_endpoints, "AddEndpoints", ::AWS::GlobalAccelerator::AddEndpointsRequest, ::AWS::GlobalAccelerator::AddEndpointsResponse,
      errors: [AccessDeniedException, EndpointGroupNotFoundException, InternalServiceErrorException, InvalidArgumentException, LimitExceededException, TransactionInProgressException]

    # Advertises an IPv4 address range that is provisioned for use with your
    # Amazon Web Services resources 			through bring your own IP addresses
    # (BYOIP). It can take a few minutes before traffic to 			the specified
    # addresses starts routing to Amazon Web Services because of propagation
    # delays.
    #
    # To stop advertising the BYOIP address range, use
    # [WithdrawByoipCidr](https://docs.aws.amazon.com/global-accelerator/latest/api/WithdrawByoipCidr.html).
    #
    # For more information, see [Bring your own 		 IP addresses
    # (BYOIP)](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.html)
    # in the *Global Accelerator Developer Guide*.
    json_operation advertise_byoip_cidr, "AdvertiseByoipCidr", ::AWS::GlobalAccelerator::AdvertiseByoipCidrRequest, ::AWS::GlobalAccelerator::AdvertiseByoipCidrResponse,
      errors: [AccessDeniedException, ByoipCidrNotFoundException, IncorrectCidrStateException, InternalServiceErrorException, InvalidArgumentException]

    # Specify the Amazon EC2 instance (destination) IP addresses and ports
    # for a VPC subnet endpoint that can receive traffic 			for a custom
    # routing accelerator. You can allow traffic to all destinations in the
    # subnet endpoint, or allow traffic to a 			specified list of
    # destination IP addresses and ports in the subnet. Note that you cannot
    # specify IP addresses or ports 			outside of the range that you
    # configured for the endpoint group.
    #
    # After you make changes, you can verify that the updates are complete
    # by checking the status of your 			accelerator: the status changes from
    # IN_PROGRESS to DEPLOYED.
    json_operation allow_custom_routing_traffic, "AllowCustomRoutingTraffic", ::AWS::GlobalAccelerator::AllowCustomRoutingTrafficRequest, nil, return_type: Nil,
      errors: [EndpointGroupNotFoundException, InternalServiceErrorException, InvalidArgumentException]

    # Create an accelerator. An accelerator includes one or more listeners
    # that process inbound connections and direct traffic 			to one or more
    # endpoint groups, each of which includes endpoints, such as Network
    # Load Balancers.
    #
    # **Important:**
    #
    # Global Accelerator is a global service that supports endpoints in
    # multiple Amazon Web Services Regions but you must specify the 				US
    # West (Oregon) Region to create, update, or otherwise work with
    # accelerators. That is, for example, specify `--region us-west-2`
    # 				on Amazon Web Services CLI commands.
    json_operation create_accelerator, "CreateAccelerator", ::AWS::GlobalAccelerator::CreateAcceleratorRequest, ::AWS::GlobalAccelerator::CreateAcceleratorResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidArgumentException, LimitExceededException, TransactionInProgressException],
      idempotency_token: true

    # Create a cross-account attachment in Global Accelerator. You create a
    # cross-account attachment to 			specify the *principals* who have
    # permission to work with *resources* 			in accelerators in their own
    # account. You specify, in the same attachment, the resources that are
    # shared.
    #
    # A principal can be an Amazon Web Services account number or the Amazon
    # Resource Name (ARN) for an 			accelerator. For account numbers that
    # are listed as principals, to work with a resource listed in the
    # attachment, 			you must sign in to an account specified as a
    # principal. Then, you can work with resources that are listed, 			with
    # any of your accelerators. If an accelerator ARN is listed in the
    # cross-account attachment as a principal, 			anyone with permission to
    # make updates to the accelerator can work with resources that are
    # listed in the 			attachment.
    #
    # Specify each principal and resource separately. To specify two CIDR
    # address pools, list 			them individually under `Resources`, and so on.
    # For a command line operation, for example, 			you might use a
    # statement like the following:
    #
    # `"Resources": [{"Cidr": "169.254.60.0/24"},{"Cidr":
    # "169.254.59.0/24"}]`
    #
    # For more information, see [Working with cross-account attachments and
    # resources in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/cross-account-resources.html)
    # in the *Global Accelerator Developer Guide*.
    json_operation create_cross_account_attachment, "CreateCrossAccountAttachment", ::AWS::GlobalAccelerator::CreateCrossAccountAttachmentRequest, ::AWS::GlobalAccelerator::CreateCrossAccountAttachmentResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidArgumentException, LimitExceededException, TransactionInProgressException],
      idempotency_token: true

    # Create a custom routing accelerator. A custom routing accelerator
    # directs traffic to one of possibly thousands 	 of Amazon EC2 instance
    # destinations running in a single or multiple virtual private clouds
    # (VPC) subnet endpoints.
    #
    # Be aware that, by default, all destination EC2 instances in a VPC
    # subnet endpoint cannot receive 			traffic. To enable all destinations
    # to receive traffic, or to specify individual port 			mappings that can
    # receive traffic, see the
    # [AllowCustomRoutingTraffic](https://docs.aws.amazon.com/global-accelerator/latest/api/API_AllowCustomRoutingTraffic.html)
    # operation.
    #
    # **Important:**
    #
    # Global Accelerator is a global service that supports endpoints in
    # multiple Amazon Web Services Regions but you must specify the 			US
    # West (Oregon) Region to create, update, or otherwise work with
    # accelerators. That is, for example, specify `--region us-west-2` 			on
    # Amazon Web Services CLI commands.
    json_operation create_custom_routing_accelerator, "CreateCustomRoutingAccelerator", ::AWS::GlobalAccelerator::CreateCustomRoutingAcceleratorRequest, ::AWS::GlobalAccelerator::CreateCustomRoutingAcceleratorResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidArgumentException, LimitExceededException, TransactionInProgressException],
      idempotency_token: true

    # Create an endpoint group for the specified listener for a custom
    # routing accelerator. 	 An endpoint group is a collection of endpoints
    # in one Amazon Web Services 		Region.
    json_operation create_custom_routing_endpoint_group, "CreateCustomRoutingEndpointGroup", ::AWS::GlobalAccelerator::CreateCustomRoutingEndpointGroupRequest, ::AWS::GlobalAccelerator::CreateCustomRoutingEndpointGroupResponse,
      errors: [AcceleratorNotFoundException, AccessDeniedException, EndpointGroupAlreadyExistsException, InternalServiceErrorException, InvalidArgumentException, InvalidPortRangeException, LimitExceededException, ListenerNotFoundException],
      idempotency_token: true

    # Create a listener to process inbound connections from clients to a
    # custom routing accelerator. 			Connections arrive to assigned static
    # IP addresses on the port range that you specify.
    json_operation create_custom_routing_listener, "CreateCustomRoutingListener", ::AWS::GlobalAccelerator::CreateCustomRoutingListenerRequest, ::AWS::GlobalAccelerator::CreateCustomRoutingListenerResponse,
      errors: [AcceleratorNotFoundException, InternalServiceErrorException, InvalidArgumentException, InvalidPortRangeException, LimitExceededException],
      idempotency_token: true

    # Create an endpoint group for the specified listener. An endpoint group
    # is a collection of endpoints in one Amazon Web Services 			Region. A
    # resource must be valid and active when you add it as an endpoint.
    #
    # For more information about endpoint types and requirements for
    # endpoints that you can add 				to Global Accelerator, see [Endpoints
    # for standard
    # accelerators](https://docs.aws.amazon.com/global-accelerator/latest/dg/about-endpoints.html)
    # in the *Global Accelerator Developer Guide*.
    json_operation create_endpoint_group, "CreateEndpointGroup", ::AWS::GlobalAccelerator::CreateEndpointGroupRequest, ::AWS::GlobalAccelerator::CreateEndpointGroupResponse,
      errors: [AcceleratorNotFoundException, AccessDeniedException, EndpointGroupAlreadyExistsException, InternalServiceErrorException, InvalidArgumentException, LimitExceededException, ListenerNotFoundException],
      idempotency_token: true

    # Create a listener to process inbound connections from clients to an
    # accelerator. Connections arrive to assigned static 			IP addresses on
    # a port, port range, or list of port ranges that you specify.
    json_operation create_listener, "CreateListener", ::AWS::GlobalAccelerator::CreateListenerRequest, ::AWS::GlobalAccelerator::CreateListenerResponse,
      errors: [AcceleratorNotFoundException, InternalServiceErrorException, InvalidArgumentException, InvalidPortRangeException, LimitExceededException],
      idempotency_token: true

    # Delete an accelerator. Before you can delete an accelerator, you must
    # disable it and remove all dependent resources 			(listeners and
    # endpoint groups). To disable the accelerator, update the accelerator
    # to set `Enabled` to false.
    #
    # **Important:**
    #
    # When you create an accelerator, by default, Global Accelerator
    # provides you with a set of two static IP addresses. 	 Alternatively,
    # you can bring your own IP address ranges to Global Accelerator and
    # assign IP addresses from those ranges.
    #
    # The IP addresses are assigned to your accelerator for as long as it
    # exists, even if you disable the accelerator and 			it no longer
    # accepts or routes traffic. However, when you *delete* an accelerator,
    # you lose the 			static IP addresses that are assigned to the
    # accelerator, so you can no longer route traffic by using them. 			As a
    # best practice, ensure that you have permissions in place to avoid
    # inadvertently deleting accelerators. You 			can use IAM policies with
    # Global Accelerator to limit the users who have permissions to delete
    # an accelerator. For more information, 			see [Identity and access
    # management](https://docs.aws.amazon.com/global-accelerator/latest/dg/auth-and-access-control.html)
    # in 		 the *Global Accelerator Developer Guide*.
    json_operation delete_accelerator, "DeleteAccelerator", ::AWS::GlobalAccelerator::DeleteAcceleratorRequest, nil, return_type: Nil,
      errors: [AcceleratorNotDisabledException, AcceleratorNotFoundException, AssociatedListenerFoundException, InternalServiceErrorException, InvalidArgumentException, TransactionInProgressException]

    # Delete a cross-account attachment. When you delete an attachment,
    # Global Accelerator revokes the permission 			to use the resources in
    # the attachment from all principals in the list of principals. Global
    # Accelerator 			revokes the permission for specific resources.
    #
    # For more information, see [Working with cross-account attachments and
    # resources in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/cross-account-resources.html)
    # in the *Global Accelerator Developer Guide*.
    json_operation delete_cross_account_attachment, "DeleteCrossAccountAttachment", ::AWS::GlobalAccelerator::DeleteCrossAccountAttachmentRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, AttachmentNotFoundException, InternalServiceErrorException, InvalidArgumentException, TransactionInProgressException]

    # Delete a custom routing accelerator. Before you can delete an
    # accelerator, you must disable it and remove all dependent resources
    # 		(listeners and endpoint groups). To disable the accelerator, update
    # the accelerator to set `Enabled` to false.
    #
    # **Important:**
    #
    # When you create a custom routing accelerator, by default, Global
    # Accelerator provides you with a set of two static IP addresses.
    #
    # The IP 			addresses are assigned to your accelerator for as long as it
    # exists, even if you disable the accelerator and 			it no longer
    # accepts or routes traffic. However, when you *delete* an accelerator,
    # you lose the 			static IP addresses that are assigned to the
    # accelerator, so you can no longer route traffic by using them. 			As a
    # best practice, ensure that you have permissions in place to avoid
    # inadvertently deleting accelerators. You 			can use IAM policies with
    # Global Accelerator to limit the users who have permissions to delete
    # an accelerator. For more information, 			see [Identity and access
    # management](https://docs.aws.amazon.com/global-accelerator/latest/dg/auth-and-access-control.html)
    # in 		 the *Global Accelerator Developer Guide*.
    json_operation delete_custom_routing_accelerator, "DeleteCustomRoutingAccelerator", ::AWS::GlobalAccelerator::DeleteCustomRoutingAcceleratorRequest, nil, return_type: Nil,
      errors: [AcceleratorNotDisabledException, AcceleratorNotFoundException, AssociatedListenerFoundException, InternalServiceErrorException, InvalidArgumentException, TransactionInProgressException]

    # Delete an endpoint group from a listener for a custom routing
    # accelerator.
    json_operation delete_custom_routing_endpoint_group, "DeleteCustomRoutingEndpointGroup", ::AWS::GlobalAccelerator::DeleteCustomRoutingEndpointGroupRequest, nil, return_type: Nil,
      errors: [EndpointGroupNotFoundException, InternalServiceErrorException, InvalidArgumentException]

    # Delete a listener for a custom routing accelerator.
    json_operation delete_custom_routing_listener, "DeleteCustomRoutingListener", ::AWS::GlobalAccelerator::DeleteCustomRoutingListenerRequest, nil, return_type: Nil,
      errors: [AssociatedEndpointGroupFoundException, InternalServiceErrorException, InvalidArgumentException, ListenerNotFoundException]

    # Delete an endpoint group from a listener.
    json_operation delete_endpoint_group, "DeleteEndpointGroup", ::AWS::GlobalAccelerator::DeleteEndpointGroupRequest, nil, return_type: Nil,
      errors: [EndpointGroupNotFoundException, InternalServiceErrorException, InvalidArgumentException]

    # Delete a listener from an accelerator.
    json_operation delete_listener, "DeleteListener", ::AWS::GlobalAccelerator::DeleteListenerRequest, nil, return_type: Nil,
      errors: [AssociatedEndpointGroupFoundException, InternalServiceErrorException, InvalidArgumentException, ListenerNotFoundException]

    # Specify the Amazon EC2 instance (destination) IP addresses and ports
    # for a VPC subnet endpoint that cannot receive traffic 			for a custom
    # routing accelerator. You can deny traffic to all destinations in the
    # VPC endpoint, or deny traffic to a 			specified list of destination IP
    # addresses and ports. Note that you cannot specify IP addresses 			or
    # ports outside of the range that you configured for the endpoint group.
    #
    # After you make changes, you can verify that the updates are complete
    # by checking the status of your 			accelerator: the status changes from
    # IN_PROGRESS to DEPLOYED.
    json_operation deny_custom_routing_traffic, "DenyCustomRoutingTraffic", ::AWS::GlobalAccelerator::DenyCustomRoutingTrafficRequest, nil, return_type: Nil,
      errors: [EndpointGroupNotFoundException, InternalServiceErrorException, InvalidArgumentException]

    # Releases the specified address range that you provisioned to use with
    # your Amazon Web Services resources 			through bring your own IP
    # addresses (BYOIP) and deletes the corresponding address pool.
    #
    # Before you can release an address range, you must stop advertising it
    # by using
    # [WithdrawByoipCidr](https://docs.aws.amazon.com/global-accelerator/latest/api/WithdrawByoipCidr.html)
    # and you must not have 			any accelerators that are using static IP
    # addresses allocated from its address range.
    #
    # For more information, see [Bring 			your own IP addresses
    # (BYOIP)](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.html)
    # in the *Global Accelerator Developer Guide*.
    json_operation deprovision_byoip_cidr, "DeprovisionByoipCidr", ::AWS::GlobalAccelerator::DeprovisionByoipCidrRequest, ::AWS::GlobalAccelerator::DeprovisionByoipCidrResponse,
      errors: [AccessDeniedException, ByoipCidrNotFoundException, IncorrectCidrStateException, InternalServiceErrorException, InvalidArgumentException]

    # Describe an accelerator.
    json_operation describe_accelerator, "DescribeAccelerator", ::AWS::GlobalAccelerator::DescribeAcceleratorRequest, ::AWS::GlobalAccelerator::DescribeAcceleratorResponse,
      errors: [AcceleratorNotFoundException, InternalServiceErrorException, InvalidArgumentException]

    # Describe the attributes of an accelerator.
    json_operation describe_accelerator_attributes, "DescribeAcceleratorAttributes", ::AWS::GlobalAccelerator::DescribeAcceleratorAttributesRequest, ::AWS::GlobalAccelerator::DescribeAcceleratorAttributesResponse,
      errors: [AcceleratorNotFoundException, InternalServiceErrorException, InvalidArgumentException]

    # Gets configuration information about a cross-account attachment.
    json_operation describe_cross_account_attachment, "DescribeCrossAccountAttachment", ::AWS::GlobalAccelerator::DescribeCrossAccountAttachmentRequest, ::AWS::GlobalAccelerator::DescribeCrossAccountAttachmentResponse,
      errors: [AccessDeniedException, AttachmentNotFoundException, InternalServiceErrorException, InvalidArgumentException]

    # Describe a custom routing accelerator.
    json_operation describe_custom_routing_accelerator, "DescribeCustomRoutingAccelerator", ::AWS::GlobalAccelerator::DescribeCustomRoutingAcceleratorRequest, ::AWS::GlobalAccelerator::DescribeCustomRoutingAcceleratorResponse,
      errors: [AcceleratorNotFoundException, InternalServiceErrorException, InvalidArgumentException]

    # Describe the attributes of a custom routing accelerator.
    json_operation describe_custom_routing_accelerator_attributes, "DescribeCustomRoutingAcceleratorAttributes", ::AWS::GlobalAccelerator::DescribeCustomRoutingAcceleratorAttributesRequest, ::AWS::GlobalAccelerator::DescribeCustomRoutingAcceleratorAttributesResponse,
      errors: [AcceleratorNotFoundException, InternalServiceErrorException, InvalidArgumentException]

    # Describe an endpoint group for a custom routing accelerator.
    json_operation describe_custom_routing_endpoint_group, "DescribeCustomRoutingEndpointGroup", ::AWS::GlobalAccelerator::DescribeCustomRoutingEndpointGroupRequest, ::AWS::GlobalAccelerator::DescribeCustomRoutingEndpointGroupResponse,
      errors: [EndpointGroupNotFoundException, InternalServiceErrorException, InvalidArgumentException]

    # The description of a listener for a custom routing accelerator.
    json_operation describe_custom_routing_listener, "DescribeCustomRoutingListener", ::AWS::GlobalAccelerator::DescribeCustomRoutingListenerRequest, ::AWS::GlobalAccelerator::DescribeCustomRoutingListenerResponse,
      errors: [InternalServiceErrorException, InvalidArgumentException, ListenerNotFoundException]

    # Describe an endpoint group.
    json_operation describe_endpoint_group, "DescribeEndpointGroup", ::AWS::GlobalAccelerator::DescribeEndpointGroupRequest, ::AWS::GlobalAccelerator::DescribeEndpointGroupResponse,
      errors: [EndpointGroupNotFoundException, InternalServiceErrorException, InvalidArgumentException]

    # Describe a listener.
    json_operation describe_listener, "DescribeListener", ::AWS::GlobalAccelerator::DescribeListenerRequest, ::AWS::GlobalAccelerator::DescribeListenerResponse,
      errors: [InternalServiceErrorException, InvalidArgumentException, ListenerNotFoundException]

    # List the accelerators for an Amazon Web Services account.
    json_operation list_accelerators, "ListAccelerators", ::AWS::GlobalAccelerator::ListAcceleratorsRequest, ::AWS::GlobalAccelerator::ListAcceleratorsResponse,
      errors: [InternalServiceErrorException, InvalidArgumentException, InvalidNextTokenException]

    # Lists the IP address ranges that were specified in calls to
    # [ProvisionByoipCidr](https://docs.aws.amazon.com/global-accelerator/latest/api/ProvisionByoipCidr.html),
    # including 			the current state and a history of state changes.
    json_operation list_byoip_cidrs, "ListByoipCidrs", ::AWS::GlobalAccelerator::ListByoipCidrsRequest, ::AWS::GlobalAccelerator::ListByoipCidrsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidArgumentException, InvalidNextTokenException]

    # List the cross-account attachments that have been created in Global
    # Accelerator.
    json_operation list_cross_account_attachments, "ListCrossAccountAttachments", ::AWS::GlobalAccelerator::ListCrossAccountAttachmentsRequest, ::AWS::GlobalAccelerator::ListCrossAccountAttachmentsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidArgumentException, InvalidNextTokenException]

    # List the accounts that have cross-account resources.
    #
    # For more information, see [Working with cross-account attachments and
    # resources in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/cross-account-resources.html)
    # in the *Global Accelerator Developer Guide*.
    json_operation list_cross_account_resource_accounts, "ListCrossAccountResourceAccounts", ::AWS::GlobalAccelerator::ListCrossAccountResourceAccountsRequest, ::AWS::GlobalAccelerator::ListCrossAccountResourceAccountsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException]

    # List the cross-account resources available to work with.
    json_operation list_cross_account_resources, "ListCrossAccountResources", ::AWS::GlobalAccelerator::ListCrossAccountResourcesRequest, ::AWS::GlobalAccelerator::ListCrossAccountResourcesResponse,
      errors: [AcceleratorNotFoundException, AccessDeniedException, InternalServiceErrorException, InvalidArgumentException, InvalidNextTokenException]

    # List the custom routing accelerators for an Amazon Web Services
    # account.
    json_operation list_custom_routing_accelerators, "ListCustomRoutingAccelerators", ::AWS::GlobalAccelerator::ListCustomRoutingAcceleratorsRequest, ::AWS::GlobalAccelerator::ListCustomRoutingAcceleratorsResponse,
      errors: [InternalServiceErrorException, InvalidArgumentException, InvalidNextTokenException]

    # List the endpoint groups that are associated with a listener for a
    # custom routing accelerator.
    json_operation list_custom_routing_endpoint_groups, "ListCustomRoutingEndpointGroups", ::AWS::GlobalAccelerator::ListCustomRoutingEndpointGroupsRequest, ::AWS::GlobalAccelerator::ListCustomRoutingEndpointGroupsResponse,
      errors: [InternalServiceErrorException, InvalidArgumentException, InvalidNextTokenException, ListenerNotFoundException]

    # List the listeners for a custom routing accelerator.
    json_operation list_custom_routing_listeners, "ListCustomRoutingListeners", ::AWS::GlobalAccelerator::ListCustomRoutingListenersRequest, ::AWS::GlobalAccelerator::ListCustomRoutingListenersResponse,
      errors: [AcceleratorNotFoundException, InternalServiceErrorException, InvalidArgumentException, InvalidNextTokenException]

    # Provides a complete mapping from the public accelerator IP address and
    # port to destination EC2 instance 		IP addresses and ports in the
    # virtual private cloud (VPC) subnet endpoint for a custom routing
    # accelerator. 		For each subnet endpoint that you add, Global
    # Accelerator creates a new static port mapping for the accelerator. The
    # port 	 mappings don't change after Global Accelerator generates them,
    # so you can retrieve and cache the full mapping on your servers.
    #
    # If you remove a subnet from your accelerator, Global Accelerator
    # removes (reclaims) the port mappings. If you add a subnet to your
    # accelerator, Global Accelerator creates new port mappings (the
    # existing ones don't change). If you add or remove EC2 instances in
    # your subnet, the port mappings don't change, because the mappings are
    # created when you add the subnet to Global Accelerator.
    #
    # The mappings also include a flag for each destination denoting which
    # destination IP addresses and 		ports are allowed or denied traffic.
    json_operation list_custom_routing_port_mappings, "ListCustomRoutingPortMappings", ::AWS::GlobalAccelerator::ListCustomRoutingPortMappingsRequest, ::AWS::GlobalAccelerator::ListCustomRoutingPortMappingsResponse,
      errors: [AcceleratorNotFoundException, EndpointGroupNotFoundException, InternalServiceErrorException, InvalidArgumentException, InvalidNextTokenException]

    # List the port mappings for a specific EC2 instance (destination) in a
    # VPC subnet endpoint. The 			response is the mappings for one
    # destination IP address. This is useful when your subnet endpoint has
    # mappings that 			span multiple custom routing accelerators in your
    # account, or for scenarios where you only want to 			list the port
    # mappings for a specific destination instance.
    json_operation list_custom_routing_port_mappings_by_destination, "ListCustomRoutingPortMappingsByDestination", ::AWS::GlobalAccelerator::ListCustomRoutingPortMappingsByDestinationRequest, ::AWS::GlobalAccelerator::ListCustomRoutingPortMappingsByDestinationResponse,
      errors: [EndpointNotFoundException, InternalServiceErrorException, InvalidArgumentException, InvalidNextTokenException]

    # List the endpoint groups that are associated with a listener.
    json_operation list_endpoint_groups, "ListEndpointGroups", ::AWS::GlobalAccelerator::ListEndpointGroupsRequest, ::AWS::GlobalAccelerator::ListEndpointGroupsResponse,
      errors: [InternalServiceErrorException, InvalidArgumentException, InvalidNextTokenException, ListenerNotFoundException]

    # List the listeners for an accelerator.
    json_operation list_listeners, "ListListeners", ::AWS::GlobalAccelerator::ListListenersRequest, ::AWS::GlobalAccelerator::ListListenersResponse,
      errors: [AcceleratorNotFoundException, InternalServiceErrorException, InvalidArgumentException, InvalidNextTokenException]

    # List all tags for an accelerator.
    #
    # For more information, see [Tagging 		 in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/tagging-in-global-accelerator.html)
    # in the *Global Accelerator Developer Guide*.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::GlobalAccelerator::ListTagsForResourceRequest, ::AWS::GlobalAccelerator::ListTagsForResourceResponse,
      errors: [AcceleratorNotFoundException, AttachmentNotFoundException, EndpointGroupNotFoundException, InternalServiceErrorException, InvalidArgumentException, ListenerNotFoundException]

    # Provisions an IP address range to use with your Amazon Web Services
    # resources through bring your own IP 			addresses (BYOIP) and creates a
    # corresponding address pool. After the address range is provisioned,
    # 			it is ready to be advertised using
    # [AdvertiseByoipCidr](https://docs.aws.amazon.com/global-accelerator/latest/api/AdvertiseByoipCidr.html).
    #
    # For more information, see [Bring your own 			IP addresses
    # (BYOIP)](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.html)
    # in the *Global Accelerator Developer Guide*.
    json_operation provision_byoip_cidr, "ProvisionByoipCidr", ::AWS::GlobalAccelerator::ProvisionByoipCidrRequest, ::AWS::GlobalAccelerator::ProvisionByoipCidrResponse,
      errors: [AccessDeniedException, IncorrectCidrStateException, InternalServiceErrorException, InvalidArgumentException, LimitExceededException]

    # Remove endpoints from a custom routing accelerator.
    json_operation remove_custom_routing_endpoints, "RemoveCustomRoutingEndpoints", ::AWS::GlobalAccelerator::RemoveCustomRoutingEndpointsRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, EndpointGroupNotFoundException, EndpointNotFoundException, InternalServiceErrorException, InvalidArgumentException]

    # Remove endpoints from an endpoint group.
    #
    # The `RemoveEndpoints` API operation is the recommended option for
    # removing endpoints. The alternative is to remove 			endpoints by
    # updating an endpoint group by using the
    # 			[UpdateEndpointGroup](https://docs.aws.amazon.com/global-accelerator/latest/api/API_UpdateEndpointGroup.html)
    # 			API operation. There are two advantages to using `RemoveEndpoints`
    # to remove endpoints instead:
    #
    # - It's more convenient, because you only need to specify the endpoints
    #   that you want to remove. With the `UpdateEndpointGroup` API
    #   operation, you must specify all of the endpoints in the endpoint
    #   group except the ones that you want to remove from the group.
    # - It's faster, because Global Accelerator doesn't need to resolve any
    #   endpoints. With the `UpdateEndpointGroup` API operation, Global
    #   Accelerator must resolve all of the endpoints that remain in the
    #   group.
    json_operation remove_endpoints, "RemoveEndpoints", ::AWS::GlobalAccelerator::RemoveEndpointsRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, EndpointGroupNotFoundException, InternalServiceErrorException, InvalidArgumentException, TransactionInProgressException]

    # Add tags to an accelerator resource.
    #
    # For more information, see [Tagging 		 in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/tagging-in-global-accelerator.html)
    # in the *Global Accelerator Developer Guide*.
    json_operation tag_resource, "TagResource", ::AWS::GlobalAccelerator::TagResourceRequest, ::AWS::GlobalAccelerator::TagResourceResponse,
      errors: [AcceleratorNotFoundException, InternalServiceErrorException, InvalidArgumentException]

    # Remove tags from a Global Accelerator resource. When you specify a tag
    # key, the action removes both that key and its associated value. 			The
    # operation succeeds even if you attempt to remove tags from an
    # accelerator that was already removed.
    #
    # For more information, see [Tagging 		 in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/tagging-in-global-accelerator.html)
    # in the *Global Accelerator Developer Guide*.
    json_operation untag_resource, "UntagResource", ::AWS::GlobalAccelerator::UntagResourceRequest, ::AWS::GlobalAccelerator::UntagResourceResponse,
      errors: [AcceleratorNotFoundException, InternalServiceErrorException, InvalidArgumentException]

    # Update an accelerator to make changes, such as the following:
    #
    # - Change the name of the accelerator.
    # - Disable the accelerator so that it no longer accepts or routes
    #   traffic, or so that you can delete it.
    # - Enable the accelerator, if it is disabled.
    # - Change the IP address type to dual-stack if it is IPv4, or change
    #   the IP address type to IPv4 if it's dual-stack.
    #
    # Be aware that static IP addresses remain assigned to your accelerator
    # for as long as it exists, even if you disable the accelerator and it
    # no 			longer accepts or routes traffic. However, when you delete the
    # accelerator, you lose the static IP addresses that are assigned to it,
    # so you 			can no longer route traffic by using them.
    #
    # **Important:**
    #
    # Global Accelerator is a global service that supports endpoints in
    # multiple Amazon Web Services Regions but you must specify the 				US
    # West (Oregon) Region to create, update, or otherwise work with
    # accelerators. That is, for example, specify `--region us-west-2`
    # 				on Amazon Web Services CLI commands.
    json_operation update_accelerator, "UpdateAccelerator", ::AWS::GlobalAccelerator::UpdateAcceleratorRequest, ::AWS::GlobalAccelerator::UpdateAcceleratorResponse,
      errors: [AcceleratorNotFoundException, AccessDeniedException, ConflictException, InternalServiceErrorException, InvalidArgumentException, TransactionInProgressException]

    # Update the attributes for an accelerator.
    json_operation update_accelerator_attributes, "UpdateAcceleratorAttributes", ::AWS::GlobalAccelerator::UpdateAcceleratorAttributesRequest, ::AWS::GlobalAccelerator::UpdateAcceleratorAttributesResponse,
      errors: [AcceleratorNotFoundException, AccessDeniedException, InternalServiceErrorException, InvalidArgumentException, TransactionInProgressException]

    # Update a cross-account attachment to add or remove principals or
    # resources. When you update 			an attachment to remove a principal
    # (account ID or accelerator) or a resource, Global Accelerator
    # 			revokes the permission for specific resources.
    #
    # For more information, see [Working with cross-account attachments and
    # resources in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/cross-account-resources.html)
    # in the *Global Accelerator Developer Guide*.
    json_operation update_cross_account_attachment, "UpdateCrossAccountAttachment", ::AWS::GlobalAccelerator::UpdateCrossAccountAttachmentRequest, ::AWS::GlobalAccelerator::UpdateCrossAccountAttachmentResponse,
      errors: [AccessDeniedException, AttachmentNotFoundException, InternalServiceErrorException, InvalidArgumentException, LimitExceededException, TransactionInProgressException]

    # Update a custom routing accelerator.
    json_operation update_custom_routing_accelerator, "UpdateCustomRoutingAccelerator", ::AWS::GlobalAccelerator::UpdateCustomRoutingAcceleratorRequest, ::AWS::GlobalAccelerator::UpdateCustomRoutingAcceleratorResponse,
      errors: [AcceleratorNotFoundException, ConflictException, InternalServiceErrorException, InvalidArgumentException, TransactionInProgressException]

    # Update the attributes for a custom routing accelerator.
    json_operation update_custom_routing_accelerator_attributes, "UpdateCustomRoutingAcceleratorAttributes", ::AWS::GlobalAccelerator::UpdateCustomRoutingAcceleratorAttributesRequest, ::AWS::GlobalAccelerator::UpdateCustomRoutingAcceleratorAttributesResponse,
      errors: [AcceleratorNotFoundException, AccessDeniedException, InternalServiceErrorException, InvalidArgumentException, TransactionInProgressException]

    # Update a listener for a custom routing accelerator.
    json_operation update_custom_routing_listener, "UpdateCustomRoutingListener", ::AWS::GlobalAccelerator::UpdateCustomRoutingListenerRequest, ::AWS::GlobalAccelerator::UpdateCustomRoutingListenerResponse,
      errors: [InternalServiceErrorException, InvalidArgumentException, InvalidPortRangeException, LimitExceededException, ListenerNotFoundException]

    # Update an endpoint group. A resource must be valid and active when you
    # add it as an endpoint.
    json_operation update_endpoint_group, "UpdateEndpointGroup", ::AWS::GlobalAccelerator::UpdateEndpointGroupRequest, ::AWS::GlobalAccelerator::UpdateEndpointGroupResponse,
      errors: [AccessDeniedException, EndpointGroupNotFoundException, InternalServiceErrorException, InvalidArgumentException, LimitExceededException]

    # Update a listener.
    json_operation update_listener, "UpdateListener", ::AWS::GlobalAccelerator::UpdateListenerRequest, ::AWS::GlobalAccelerator::UpdateListenerResponse,
      errors: [InternalServiceErrorException, InvalidArgumentException, InvalidPortRangeException, LimitExceededException, ListenerNotFoundException]

    # Stops advertising an address range that is provisioned as an address
    # pool. 			You can perform this operation at most once every 10 seconds,
    # even if you specify different address 			ranges each time.
    #
    # It can take a few minutes before traffic to the specified addresses
    # stops routing to Amazon Web Services because of 			propagation delays.
    #
    # For more information, see [Bring your own 			IP addresses
    # (BYOIP)](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.html)
    # in the *Global Accelerator Developer Guide*.
    json_operation withdraw_byoip_cidr, "WithdrawByoipCidr", ::AWS::GlobalAccelerator::WithdrawByoipCidrRequest, ::AWS::GlobalAccelerator::WithdrawByoipCidrResponse,
      errors: [AccessDeniedException, ByoipCidrNotFoundException, IncorrectCidrStateException, InternalServiceErrorException, InvalidArgumentException]

    def list_accelerators_pages(input : ListAcceleratorsRequest) : ::Iterator(ListAcceleratorsResponse)
      Paginators::ListAccelerators.new(self, input)
    end

    define_kwargs_overload(:list_accelerators_pages, ListAcceleratorsRequest, ::Iterator(ListAcceleratorsResponse))

    def list_accelerators_each_item(input : ListAcceleratorsRequest) : ::Iterator(Accelerator)
      list_accelerators_pages(input).flat_map do |page|
        page.accelerators || ::Array(Accelerator?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_accelerators_each_item, ListAcceleratorsRequest, ::Iterator(Accelerator))

    def list_byoip_cidrs_pages(input : ListByoipCidrsRequest) : ::Iterator(ListByoipCidrsResponse)
      Paginators::ListByoipCidrs.new(self, input)
    end

    define_kwargs_overload(:list_byoip_cidrs_pages, ListByoipCidrsRequest, ::Iterator(ListByoipCidrsResponse))

    def list_byoip_cidrs_each_item(input : ListByoipCidrsRequest) : ::Iterator(ByoipCidr)
      list_byoip_cidrs_pages(input).flat_map do |page|
        page.byoip_cidrs || ::Array(ByoipCidr?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_byoip_cidrs_each_item, ListByoipCidrsRequest, ::Iterator(ByoipCidr))

    def list_cross_account_attachments_pages(input : ListCrossAccountAttachmentsRequest) : ::Iterator(ListCrossAccountAttachmentsResponse)
      Paginators::ListCrossAccountAttachments.new(self, input)
    end

    define_kwargs_overload(:list_cross_account_attachments_pages, ListCrossAccountAttachmentsRequest, ::Iterator(ListCrossAccountAttachmentsResponse))

    def list_cross_account_attachments_each_item(input : ListCrossAccountAttachmentsRequest) : ::Iterator(Attachment)
      list_cross_account_attachments_pages(input).flat_map do |page|
        page.cross_account_attachments || ::Array(Attachment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cross_account_attachments_each_item, ListCrossAccountAttachmentsRequest, ::Iterator(Attachment))

    def list_cross_account_resources_pages(input : ListCrossAccountResourcesRequest) : ::Iterator(ListCrossAccountResourcesResponse)
      Paginators::ListCrossAccountResources.new(self, input)
    end

    define_kwargs_overload(:list_cross_account_resources_pages, ListCrossAccountResourcesRequest, ::Iterator(ListCrossAccountResourcesResponse))

    def list_cross_account_resources_each_item(input : ListCrossAccountResourcesRequest) : ::Iterator(CrossAccountResource)
      list_cross_account_resources_pages(input).flat_map do |page|
        page.cross_account_resources || ::Array(CrossAccountResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cross_account_resources_each_item, ListCrossAccountResourcesRequest, ::Iterator(CrossAccountResource))

    def list_custom_routing_accelerators_pages(input : ListCustomRoutingAcceleratorsRequest) : ::Iterator(ListCustomRoutingAcceleratorsResponse)
      Paginators::ListCustomRoutingAccelerators.new(self, input)
    end

    define_kwargs_overload(:list_custom_routing_accelerators_pages, ListCustomRoutingAcceleratorsRequest, ::Iterator(ListCustomRoutingAcceleratorsResponse))

    def list_custom_routing_accelerators_each_item(input : ListCustomRoutingAcceleratorsRequest) : ::Iterator(CustomRoutingAccelerator)
      list_custom_routing_accelerators_pages(input).flat_map do |page|
        page.accelerators || ::Array(CustomRoutingAccelerator?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_routing_accelerators_each_item, ListCustomRoutingAcceleratorsRequest, ::Iterator(CustomRoutingAccelerator))

    def list_custom_routing_endpoint_groups_pages(input : ListCustomRoutingEndpointGroupsRequest) : ::Iterator(ListCustomRoutingEndpointGroupsResponse)
      Paginators::ListCustomRoutingEndpointGroups.new(self, input)
    end

    define_kwargs_overload(:list_custom_routing_endpoint_groups_pages, ListCustomRoutingEndpointGroupsRequest, ::Iterator(ListCustomRoutingEndpointGroupsResponse))

    def list_custom_routing_endpoint_groups_each_item(input : ListCustomRoutingEndpointGroupsRequest) : ::Iterator(CustomRoutingEndpointGroup)
      list_custom_routing_endpoint_groups_pages(input).flat_map do |page|
        page.endpoint_groups || ::Array(CustomRoutingEndpointGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_routing_endpoint_groups_each_item, ListCustomRoutingEndpointGroupsRequest, ::Iterator(CustomRoutingEndpointGroup))

    def list_custom_routing_listeners_pages(input : ListCustomRoutingListenersRequest) : ::Iterator(ListCustomRoutingListenersResponse)
      Paginators::ListCustomRoutingListeners.new(self, input)
    end

    define_kwargs_overload(:list_custom_routing_listeners_pages, ListCustomRoutingListenersRequest, ::Iterator(ListCustomRoutingListenersResponse))

    def list_custom_routing_listeners_each_item(input : ListCustomRoutingListenersRequest) : ::Iterator(CustomRoutingListener)
      list_custom_routing_listeners_pages(input).flat_map do |page|
        page.listeners || ::Array(CustomRoutingListener?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_routing_listeners_each_item, ListCustomRoutingListenersRequest, ::Iterator(CustomRoutingListener))

    def list_custom_routing_port_mappings_pages(input : ListCustomRoutingPortMappingsRequest) : ::Iterator(ListCustomRoutingPortMappingsResponse)
      Paginators::ListCustomRoutingPortMappings.new(self, input)
    end

    define_kwargs_overload(:list_custom_routing_port_mappings_pages, ListCustomRoutingPortMappingsRequest, ::Iterator(ListCustomRoutingPortMappingsResponse))

    def list_custom_routing_port_mappings_each_item(input : ListCustomRoutingPortMappingsRequest) : ::Iterator(PortMapping)
      list_custom_routing_port_mappings_pages(input).flat_map do |page|
        page.port_mappings || ::Array(PortMapping?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_routing_port_mappings_each_item, ListCustomRoutingPortMappingsRequest, ::Iterator(PortMapping))

    def list_custom_routing_port_mappings_by_destination_pages(input : ListCustomRoutingPortMappingsByDestinationRequest) : ::Iterator(ListCustomRoutingPortMappingsByDestinationResponse)
      Paginators::ListCustomRoutingPortMappingsByDestination.new(self, input)
    end

    define_kwargs_overload(:list_custom_routing_port_mappings_by_destination_pages, ListCustomRoutingPortMappingsByDestinationRequest, ::Iterator(ListCustomRoutingPortMappingsByDestinationResponse))

    def list_custom_routing_port_mappings_by_destination_each_item(input : ListCustomRoutingPortMappingsByDestinationRequest) : ::Iterator(DestinationPortMapping)
      list_custom_routing_port_mappings_by_destination_pages(input).flat_map do |page|
        page.destination_port_mappings || ::Array(DestinationPortMapping?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_routing_port_mappings_by_destination_each_item, ListCustomRoutingPortMappingsByDestinationRequest, ::Iterator(DestinationPortMapping))

    def list_endpoint_groups_pages(input : ListEndpointGroupsRequest) : ::Iterator(ListEndpointGroupsResponse)
      Paginators::ListEndpointGroups.new(self, input)
    end

    define_kwargs_overload(:list_endpoint_groups_pages, ListEndpointGroupsRequest, ::Iterator(ListEndpointGroupsResponse))

    def list_endpoint_groups_each_item(input : ListEndpointGroupsRequest) : ::Iterator(EndpointGroup)
      list_endpoint_groups_pages(input).flat_map do |page|
        page.endpoint_groups || ::Array(EndpointGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_endpoint_groups_each_item, ListEndpointGroupsRequest, ::Iterator(EndpointGroup))

    def list_listeners_pages(input : ListListenersRequest) : ::Iterator(ListListenersResponse)
      Paginators::ListListeners.new(self, input)
    end

    define_kwargs_overload(:list_listeners_pages, ListListenersRequest, ::Iterator(ListListenersResponse))

    def list_listeners_each_item(input : ListListenersRequest) : ::Iterator(Listener)
      list_listeners_pages(input).flat_map do |page|
        page.listeners || ::Array(Listener?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_listeners_each_item, ListListenersRequest, ::Iterator(Listener))
    OPERATIONS = {
      {name: :add_custom_routing_endpoints, input: AddCustomRoutingEndpointsRequest, output: AddCustomRoutingEndpointsResponse, kind: :request},
      {name: :add_endpoints, input: AddEndpointsRequest, output: AddEndpointsResponse, kind: :request},
      {name: :advertise_byoip_cidr, input: AdvertiseByoipCidrRequest, output: AdvertiseByoipCidrResponse, kind: :request},
      {name: :allow_custom_routing_traffic, input: AllowCustomRoutingTrafficRequest, output: Nil, kind: :request},
      {name: :create_accelerator, input: CreateAcceleratorRequest, output: CreateAcceleratorResponse, kind: :request},
      {name: :create_cross_account_attachment, input: CreateCrossAccountAttachmentRequest, output: CreateCrossAccountAttachmentResponse, kind: :request},
      {name: :create_custom_routing_accelerator, input: CreateCustomRoutingAcceleratorRequest, output: CreateCustomRoutingAcceleratorResponse, kind: :request},
      {name: :create_custom_routing_endpoint_group, input: CreateCustomRoutingEndpointGroupRequest, output: CreateCustomRoutingEndpointGroupResponse, kind: :request},
      {name: :create_custom_routing_listener, input: CreateCustomRoutingListenerRequest, output: CreateCustomRoutingListenerResponse, kind: :request},
      {name: :create_endpoint_group, input: CreateEndpointGroupRequest, output: CreateEndpointGroupResponse, kind: :request},
      {name: :create_listener, input: CreateListenerRequest, output: CreateListenerResponse, kind: :request},
      {name: :delete_accelerator, input: DeleteAcceleratorRequest, output: Nil, kind: :request},
      {name: :delete_cross_account_attachment, input: DeleteCrossAccountAttachmentRequest, output: Nil, kind: :request},
      {name: :delete_custom_routing_accelerator, input: DeleteCustomRoutingAcceleratorRequest, output: Nil, kind: :request},
      {name: :delete_custom_routing_endpoint_group, input: DeleteCustomRoutingEndpointGroupRequest, output: Nil, kind: :request},
      {name: :delete_custom_routing_listener, input: DeleteCustomRoutingListenerRequest, output: Nil, kind: :request},
      {name: :delete_endpoint_group, input: DeleteEndpointGroupRequest, output: Nil, kind: :request},
      {name: :delete_listener, input: DeleteListenerRequest, output: Nil, kind: :request},
      {name: :deny_custom_routing_traffic, input: DenyCustomRoutingTrafficRequest, output: Nil, kind: :request},
      {name: :deprovision_byoip_cidr, input: DeprovisionByoipCidrRequest, output: DeprovisionByoipCidrResponse, kind: :request},
      {name: :describe_accelerator, input: DescribeAcceleratorRequest, output: DescribeAcceleratorResponse, kind: :request},
      {name: :describe_accelerator_attributes, input: DescribeAcceleratorAttributesRequest, output: DescribeAcceleratorAttributesResponse, kind: :request},
      {name: :describe_cross_account_attachment, input: DescribeCrossAccountAttachmentRequest, output: DescribeCrossAccountAttachmentResponse, kind: :request},
      {name: :describe_custom_routing_accelerator, input: DescribeCustomRoutingAcceleratorRequest, output: DescribeCustomRoutingAcceleratorResponse, kind: :request},
      {name: :describe_custom_routing_accelerator_attributes, input: DescribeCustomRoutingAcceleratorAttributesRequest, output: DescribeCustomRoutingAcceleratorAttributesResponse, kind: :request},
      {name: :describe_custom_routing_endpoint_group, input: DescribeCustomRoutingEndpointGroupRequest, output: DescribeCustomRoutingEndpointGroupResponse, kind: :request},
      {name: :describe_custom_routing_listener, input: DescribeCustomRoutingListenerRequest, output: DescribeCustomRoutingListenerResponse, kind: :request},
      {name: :describe_endpoint_group, input: DescribeEndpointGroupRequest, output: DescribeEndpointGroupResponse, kind: :request},
      {name: :describe_listener, input: DescribeListenerRequest, output: DescribeListenerResponse, kind: :request},
      {name: :list_accelerators, input: ListAcceleratorsRequest, output: ListAcceleratorsResponse, kind: :request},
      {name: :list_byoip_cidrs, input: ListByoipCidrsRequest, output: ListByoipCidrsResponse, kind: :request},
      {name: :list_cross_account_attachments, input: ListCrossAccountAttachmentsRequest, output: ListCrossAccountAttachmentsResponse, kind: :request},
      {name: :list_cross_account_resource_accounts, input: ListCrossAccountResourceAccountsRequest, output: ListCrossAccountResourceAccountsResponse, kind: :request},
      {name: :list_cross_account_resources, input: ListCrossAccountResourcesRequest, output: ListCrossAccountResourcesResponse, kind: :request},
      {name: :list_custom_routing_accelerators, input: ListCustomRoutingAcceleratorsRequest, output: ListCustomRoutingAcceleratorsResponse, kind: :request},
      {name: :list_custom_routing_endpoint_groups, input: ListCustomRoutingEndpointGroupsRequest, output: ListCustomRoutingEndpointGroupsResponse, kind: :request},
      {name: :list_custom_routing_listeners, input: ListCustomRoutingListenersRequest, output: ListCustomRoutingListenersResponse, kind: :request},
      {name: :list_custom_routing_port_mappings, input: ListCustomRoutingPortMappingsRequest, output: ListCustomRoutingPortMappingsResponse, kind: :request},
      {name: :list_custom_routing_port_mappings_by_destination, input: ListCustomRoutingPortMappingsByDestinationRequest, output: ListCustomRoutingPortMappingsByDestinationResponse, kind: :request},
      {name: :list_endpoint_groups, input: ListEndpointGroupsRequest, output: ListEndpointGroupsResponse, kind: :request},
      {name: :list_listeners, input: ListListenersRequest, output: ListListenersResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :provision_byoip_cidr, input: ProvisionByoipCidrRequest, output: ProvisionByoipCidrResponse, kind: :request},
      {name: :remove_custom_routing_endpoints, input: RemoveCustomRoutingEndpointsRequest, output: Nil, kind: :request},
      {name: :remove_endpoints, input: RemoveEndpointsRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_accelerator, input: UpdateAcceleratorRequest, output: UpdateAcceleratorResponse, kind: :request},
      {name: :update_accelerator_attributes, input: UpdateAcceleratorAttributesRequest, output: UpdateAcceleratorAttributesResponse, kind: :request},
      {name: :update_cross_account_attachment, input: UpdateCrossAccountAttachmentRequest, output: UpdateCrossAccountAttachmentResponse, kind: :request},
      {name: :update_custom_routing_accelerator, input: UpdateCustomRoutingAcceleratorRequest, output: UpdateCustomRoutingAcceleratorResponse, kind: :request},
      {name: :update_custom_routing_accelerator_attributes, input: UpdateCustomRoutingAcceleratorAttributesRequest, output: UpdateCustomRoutingAcceleratorAttributesResponse, kind: :request},
      {name: :update_custom_routing_listener, input: UpdateCustomRoutingListenerRequest, output: UpdateCustomRoutingListenerResponse, kind: :request},
      {name: :update_endpoint_group, input: UpdateEndpointGroupRequest, output: UpdateEndpointGroupResponse, kind: :request},
      {name: :update_listener, input: UpdateListenerRequest, output: UpdateListenerResponse, kind: :request},
      {name: :withdraw_byoip_cidr, input: WithdrawByoipCidrRequest, output: WithdrawByoipCidrResponse, kind: :request},
    }
  end
end
