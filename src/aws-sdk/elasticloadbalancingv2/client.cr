require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::ElasticLoadBalancingV2
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("elasticloadbalancing", "2015-12-01", config, sdk_id: "Elastic Load Balancing v2")
    end

    # Adds the specified SSL server certificate to the certificate list for
    # the specified HTTPS or TLS listener.
    #
    # If the certificate in already in the certificate list, the call is
    # successful but the certificate is not added again.
    #
    # For more information, see [SSL
    # certificates](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/https-listener-certificates.html)
    # in the *Application Load Balancers Guide* or [Server
    # certificates](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/tls-listener-certificates.html)
    # in the *Network Load Balancers Guide*.
    query_operation add_listener_certificates, "AddListenerCertificates", ::AWS::ElasticLoadBalancingV2::AddListenerCertificatesRequest, ::AWS::ElasticLoadBalancingV2::AddListenerCertificatesResponse,
      errors: [{CertificateNotFoundException, "CertificateNotFound", "CertificateNotFoundException"}, {ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}, {TooManyCertificatesException, "TooManyCertificates", "TooManyCertificatesException"}]

    # Adds the specified tags to the specified Elastic Load Balancing
    # resource. You can tag your Application Load Balancers, Network Load
    # Balancers, Gateway Load Balancers, target groups, trust stores,
    # listeners, and rules.
    #
    # Each tag consists of a key and an optional value. If a resource
    # already has a tag with the same key, `AddTags` updates its value.
    query_operation add_tags, "AddTags", ::AWS::ElasticLoadBalancingV2::AddTagsRequest, ::AWS::ElasticLoadBalancingV2::AddTagsResponse,
      errors: [{DuplicateTagKeysException, "DuplicateTagKeys", "DuplicateTagKeysException"}, {ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}, {LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}, {RuleNotFoundException, "RuleNotFound", "RuleNotFoundException"}, {TargetGroupNotFoundException, "TargetGroupNotFound", "TargetGroupNotFoundException"}, {TooManyTagsException, "TooManyTags", "TooManyTagsException"}, {TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}]

    # Adds the specified revocation file to the specified trust store.
    query_operation add_trust_store_revocations, "AddTrustStoreRevocations", ::AWS::ElasticLoadBalancingV2::AddTrustStoreRevocationsRequest, ::AWS::ElasticLoadBalancingV2::AddTrustStoreRevocationsResponse,
      errors: [{InvalidRevocationContentException, "InvalidRevocationContent", "InvalidRevocationContentException"}, {RevocationContentNotFoundException, "RevocationContentNotFound", "RevocationContentNotFoundException"}, {TooManyTrustStoreRevocationEntriesException, "TooManyTrustStoreRevocationEntries", "TooManyTrustStoreRevocationEntriesException"}, {TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}]

    # Creates a listener for the specified Application Load Balancer,
    # Network Load Balancer, or Gateway Load Balancer.
    #
    # For more information, see the following:
    #
    # - [Listeners for your Application Load
    #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/load-balancer-listeners.html)
    # - [Listeners for your Network Load
    #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/load-balancer-listeners.html)
    # - [Listeners for your Gateway Load
    #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/gateway/gateway-listeners.html)
    #
    # This operation is idempotent, which means that it completes at most
    # one time. If you attempt to create multiple listeners with the same
    # settings, each call succeeds.
    query_operation create_listener, "CreateListener", ::AWS::ElasticLoadBalancingV2::CreateListenerRequest, ::AWS::ElasticLoadBalancingV2::CreateListenerResponse,
      errors: [{ALPNPolicyNotSupportedException, "ALPNPolicyNotFound", "ALPNPolicyNotSupportedException"}, {CertificateNotFoundException, "CertificateNotFound", "CertificateNotFoundException"}, {DuplicateListenerException, "DuplicateListener", "DuplicateListenerException"}, {IncompatibleProtocolsException, "IncompatibleProtocols", "IncompatibleProtocolsException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {InvalidLoadBalancerActionException, "InvalidLoadBalancerAction", "InvalidLoadBalancerActionException"}, {LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}, {SSLPolicyNotFoundException, "SSLPolicyNotFound", "SSLPolicyNotFoundException"}, {TargetGroupAssociationLimitException, "TargetGroupAssociationLimit", "TargetGroupAssociationLimitException"}, {TargetGroupNotFoundException, "TargetGroupNotFound", "TargetGroupNotFoundException"}, {TooManyActionsException, "TooManyActions", "TooManyActionsException"}, {TooManyCertificatesException, "TooManyCertificates", "TooManyCertificatesException"}, {TooManyListenersException, "TooManyListeners", "TooManyListenersException"}, {TooManyRegistrationsForTargetIdException, "TooManyRegistrationsForTargetId", "TooManyRegistrationsForTargetIdException"}, {TooManyTagsException, "TooManyTags", "TooManyTagsException"}, {TooManyTargetsException, "TooManyTargets", "TooManyTargetsException"}, {TooManyUniqueTargetGroupsPerLoadBalancerException, "TooManyUniqueTargetGroupsPerLoadBalancer", "TooManyUniqueTargetGroupsPerLoadBalancerException"}, {TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}, {TrustStoreNotReadyException, "TrustStoreNotReady", "TrustStoreNotReadyException"}, {UnsupportedProtocolException, "UnsupportedProtocol", "UnsupportedProtocolException"}]

    # Creates an Application Load Balancer, Network Load Balancer, or
    # Gateway Load Balancer.
    #
    # For more information, see the following:
    #
    # - [Application Load
    #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/application-load-balancers.html)
    # - [Network Load
    #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/network-load-balancers.html)
    # - [Gateway Load
    #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/gateway/gateway-load-balancers.html)
    #
    # This operation is idempotent, which means that it completes at most
    # one time. If you attempt to create multiple load balancers with the
    # same settings, each call succeeds.
    query_operation create_load_balancer, "CreateLoadBalancer", ::AWS::ElasticLoadBalancingV2::CreateLoadBalancerRequest, ::AWS::ElasticLoadBalancingV2::CreateLoadBalancerResponse,
      errors: [{AllocationIdNotFoundException, "AllocationIdNotFound", "AllocationIdNotFoundException"}, {AvailabilityZoneNotSupportedException, "AvailabilityZoneNotSupported", "AvailabilityZoneNotSupportedException"}, {DuplicateLoadBalancerNameException, "DuplicateLoadBalancerName", "DuplicateLoadBalancerNameException"}, {DuplicateTagKeysException, "DuplicateTagKeys", "DuplicateTagKeysException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {InvalidSchemeException, "InvalidScheme", "InvalidSchemeException"}, {InvalidSecurityGroupException, "InvalidSecurityGroup", "InvalidSecurityGroupException"}, {InvalidSubnetException, "InvalidSubnet", "InvalidSubnetException"}, {OperationNotPermittedException, "OperationNotPermitted", "OperationNotPermittedException"}, {ResourceInUseException, "ResourceInUse", "ResourceInUseException"}, {SubnetNotFoundException, "SubnetNotFound", "SubnetNotFoundException"}, {TooManyLoadBalancersException, "TooManyLoadBalancers", "TooManyLoadBalancersException"}, {TooManyTagsException, "TooManyTags", "TooManyTagsException"}]

    # Creates a rule for the specified listener. The listener must be
    # associated with an Application Load Balancer or a dual-stack Network
    # Load Balancer.
    #
    # Each rule consists of a priority, one or more actions, and one or more
    # conditions. Rules are evaluated in priority order, from the lowest
    # value to the highest value. When the conditions for a rule are met,
    # its actions are performed. If the conditions for no rules are met, the
    # actions for the default rule are performed. For more information, see
    # [Listener
    # rules](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/load-balancer-listeners.html#listener-rules)
    # in the *Application Load Balancers Guide* or [Listener
    # rules](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/load-balancer-listeners.html#listener-rules)
    # in the *Network Load Balancers Guide*.
    query_operation create_rule, "CreateRule", ::AWS::ElasticLoadBalancingV2::CreateRuleRequest, ::AWS::ElasticLoadBalancingV2::CreateRuleResponse,
      errors: [{IncompatibleProtocolsException, "IncompatibleProtocols", "IncompatibleProtocolsException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {InvalidLoadBalancerActionException, "InvalidLoadBalancerAction", "InvalidLoadBalancerActionException"}, {ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}, {PriorityInUseException, "PriorityInUse", "PriorityInUseException"}, {TargetGroupAssociationLimitException, "TargetGroupAssociationLimit", "TargetGroupAssociationLimitException"}, {TargetGroupNotFoundException, "TargetGroupNotFound", "TargetGroupNotFoundException"}, {TooManyActionsException, "TooManyActions", "TooManyActionsException"}, {TooManyRegistrationsForTargetIdException, "TooManyRegistrationsForTargetId", "TooManyRegistrationsForTargetIdException"}, {TooManyRulesException, "TooManyRules", "TooManyRulesException"}, {TooManyTagsException, "TooManyTags", "TooManyTagsException"}, {TooManyTargetGroupsException, "TooManyTargetGroups", "TooManyTargetGroupsException"}, {TooManyTargetsException, "TooManyTargets", "TooManyTargetsException"}, {TooManyUniqueTargetGroupsPerLoadBalancerException, "TooManyUniqueTargetGroupsPerLoadBalancer", "TooManyUniqueTargetGroupsPerLoadBalancerException"}, {UnsupportedProtocolException, "UnsupportedProtocol", "UnsupportedProtocolException"}]

    # Creates a target group.
    #
    # For more information, see the following:
    #
    # - [Target groups for your Application Load
    #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/load-balancer-target-groups.html)
    # - [Target groups for your Network Load
    #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/load-balancer-target-groups.html)
    # - [Target groups for your Gateway Load
    #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/gateway/target-groups.html)
    #
    # This operation is idempotent, which means that it completes at most
    # one time. If you attempt to create multiple target groups with the
    # same settings, each call succeeds.
    query_operation create_target_group, "CreateTargetGroup", ::AWS::ElasticLoadBalancingV2::CreateTargetGroupRequest, ::AWS::ElasticLoadBalancingV2::CreateTargetGroupResponse,
      errors: [{DuplicateTargetGroupNameException, "DuplicateTargetGroupName", "DuplicateTargetGroupNameException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {TooManyTagsException, "TooManyTags", "TooManyTagsException"}, {TooManyTargetGroupsException, "TooManyTargetGroups", "TooManyTargetGroupsException"}]

    # Creates a trust store.
    #
    # For more information, see [Mutual TLS for Application Load
    # Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/mutual-authentication.html)
    # or [Mutual TLS for Network Load
    # Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/mutual-authentication.html).
    query_operation create_trust_store, "CreateTrustStore", ::AWS::ElasticLoadBalancingV2::CreateTrustStoreRequest, ::AWS::ElasticLoadBalancingV2::CreateTrustStoreResponse,
      errors: [{CaCertificatesBundleNotFoundException, "CaCertificatesBundleNotFound", "CaCertificatesBundleNotFoundException"}, {DuplicateTagKeysException, "DuplicateTagKeys", "DuplicateTagKeysException"}, {DuplicateTrustStoreNameException, "DuplicateTrustStoreName", "DuplicateTrustStoreNameException"}, {InvalidCaCertificatesBundleException, "InvalidCaCertificatesBundle", "InvalidCaCertificatesBundleException"}, {TooManyTagsException, "TooManyTags", "TooManyTagsException"}, {TooManyTrustStoresException, "TooManyTrustStores", "TooManyTrustStoresException"}]

    # Deletes the specified listener.
    #
    # Alternatively, your listener is deleted when you delete the load
    # balancer to which it is attached.
    query_operation delete_listener, "DeleteListener", ::AWS::ElasticLoadBalancingV2::DeleteListenerRequest, ::AWS::ElasticLoadBalancingV2::DeleteListenerResponse,
      errors: [{ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}, {ResourceInUseException, "ResourceInUse", "ResourceInUseException"}]

    # Deletes the specified Application Load Balancer, Network Load
    # Balancer, or Gateway Load Balancer. Deleting a load balancer also
    # deletes its listeners.
    #
    # You can't delete a load balancer if deletion protection is enabled. If
    # the load balancer does not exist or has already been deleted, the call
    # succeeds.
    #
    # Deleting a load balancer does not affect its registered targets. For
    # example, your EC2 instances continue to run and are still registered
    # to their target groups. If you no longer need these EC2 instances, you
    # can stop or terminate them.
    query_operation delete_load_balancer, "DeleteLoadBalancer", ::AWS::ElasticLoadBalancingV2::DeleteLoadBalancerRequest, ::AWS::ElasticLoadBalancingV2::DeleteLoadBalancerResponse,
      errors: [{LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}, {OperationNotPermittedException, "OperationNotPermitted", "OperationNotPermittedException"}, {ResourceInUseException, "ResourceInUse", "ResourceInUseException"}]

    # Deletes the specified rule.
    #
    # You can't delete the default rule.
    query_operation delete_rule, "DeleteRule", ::AWS::ElasticLoadBalancingV2::DeleteRuleRequest, ::AWS::ElasticLoadBalancingV2::DeleteRuleResponse,
      errors: [{OperationNotPermittedException, "OperationNotPermitted", "OperationNotPermittedException"}, {RuleNotFoundException, "RuleNotFound", "RuleNotFoundException"}]

    # Deletes a shared trust store association.
    query_operation delete_shared_trust_store_association, "DeleteSharedTrustStoreAssociation", ::AWS::ElasticLoadBalancingV2::DeleteSharedTrustStoreAssociationRequest, ::AWS::ElasticLoadBalancingV2::DeleteSharedTrustStoreAssociationResponse,
      errors: [{DeleteAssociationSameAccountException, "DeleteAssociationSameAccount", "DeleteAssociationSameAccountException"}, {TrustStoreAssociationNotFoundException, "AssociationNotFound", "TrustStoreAssociationNotFoundException"}, {TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}]

    # Deletes the specified target group.
    #
    # You can delete a target group if it is not referenced by any actions.
    # Deleting a target group also deletes any associated health checks.
    # Deleting a target group does not affect its registered targets. For
    # example, any EC2 instances continue to run until you stop or terminate
    # them.
    query_operation delete_target_group, "DeleteTargetGroup", ::AWS::ElasticLoadBalancingV2::DeleteTargetGroupRequest, ::AWS::ElasticLoadBalancingV2::DeleteTargetGroupResponse,
      errors: [{ResourceInUseException, "ResourceInUse", "ResourceInUseException"}]

    # Deletes a trust store.
    query_operation delete_trust_store, "DeleteTrustStore", ::AWS::ElasticLoadBalancingV2::DeleteTrustStoreRequest, ::AWS::ElasticLoadBalancingV2::DeleteTrustStoreResponse,
      errors: [{TrustStoreInUseException, "TrustStoreInUse", "TrustStoreInUseException"}, {TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}]

    # Deregisters the specified targets from the specified target group.
    # After the targets are deregistered, they no longer receive traffic
    # from the load balancer.
    #
    # The load balancer stops sending requests to targets that are
    # deregistering, but uses connection draining to ensure that in-flight
    # traffic completes on the existing connections. This deregistration
    # delay is configured by default but can be updated for each target
    # group.
    #
    # For more information, see the following:
    #
    # - [Deregistration
    #   delay](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/edit-target-group-attributes.html#deregistration-delay)
    #   in the *Application Load Balancers User Guide*
    # - [Deregistration
    #   delay](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/edit-target-group-attributes.html#deregistration-delay)
    #   in the *Network Load Balancers User Guide*
    # - [Deregistration
    #   delay](https://docs.aws.amazon.com/elasticloadbalancing/latest/gateway/edit-target-group-attributes.html#deregistration-delay)
    #   in the *Gateway Load Balancers User Guide*
    #
    # Note: If the specified target does not exist, the action returns
    # successfully.
    query_operation deregister_targets, "DeregisterTargets", ::AWS::ElasticLoadBalancingV2::DeregisterTargetsRequest, ::AWS::ElasticLoadBalancingV2::DeregisterTargetsResponse,
      errors: [{InvalidTargetException, "InvalidTarget", "InvalidTargetException"}, {TargetGroupNotFoundException, "TargetGroupNotFound", "TargetGroupNotFoundException"}]

    # Describes the current Elastic Load Balancing resource limits for your
    # Amazon Web Services account.
    #
    # For more information, see the following:
    #
    # - [Quotas for your Application Load
    #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/load-balancer-limits.html)
    # - [Quotas for your Network Load
    #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/load-balancer-limits.html)
    # - [Quotas for your Gateway Load
    #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/gateway/quotas-limits.html)
    query_operation describe_account_limits, "DescribeAccountLimits", ::AWS::ElasticLoadBalancingV2::DescribeAccountLimitsRequest, ::AWS::ElasticLoadBalancingV2::DescribeAccountLimitsResponse

    # Describes the capacity reservation status for the specified load
    # balancer.
    query_operation describe_capacity_reservation, "DescribeCapacityReservation", ::AWS::ElasticLoadBalancingV2::DescribeCapacityReservationRequest, ::AWS::ElasticLoadBalancingV2::DescribeCapacityReservationResponse,
      errors: [{LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}]

    # Describes the attributes for the specified listener.
    query_operation describe_listener_attributes, "DescribeListenerAttributes", ::AWS::ElasticLoadBalancingV2::DescribeListenerAttributesRequest, ::AWS::ElasticLoadBalancingV2::DescribeListenerAttributesResponse,
      errors: [{ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}]

    # Describes the default certificate and the certificate list for the
    # specified HTTPS or TLS listener.
    #
    # If the default certificate is also in the certificate list, it appears
    # twice in the results (once with `IsDefault` set to true and once with
    # `IsDefault` set to false).
    #
    # For more information, see [SSL
    # certificates](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/https-listener-certificates.html)
    # in the *Application Load Balancers Guide* or [Server
    # certificates](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/tls-listener-certificates.html)
    # in the *Network Load Balancers Guide*.
    query_operation describe_listener_certificates, "DescribeListenerCertificates", ::AWS::ElasticLoadBalancingV2::DescribeListenerCertificatesRequest, ::AWS::ElasticLoadBalancingV2::DescribeListenerCertificatesResponse,
      errors: [{ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}]

    # Describes the specified listeners or the listeners for the specified
    # Application Load Balancer, Network Load Balancer, or Gateway Load
    # Balancer. You must specify either a load balancer or one or more
    # listeners.
    query_operation describe_listeners, "DescribeListeners", ::AWS::ElasticLoadBalancingV2::DescribeListenersRequest, ::AWS::ElasticLoadBalancingV2::DescribeListenersResponse,
      errors: [{ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}, {LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}, {UnsupportedProtocolException, "UnsupportedProtocol", "UnsupportedProtocolException"}]

    # Describes the attributes for the specified Application Load Balancer,
    # Network Load Balancer, or Gateway Load Balancer.
    #
    # For more information, see the following:
    #
    # - [Load balancer
    #   attributes](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/application-load-balancers.html#load-balancer-attributes)
    #   in the *Application Load Balancers Guide*
    # - [Load balancer
    #   attributes](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/network-load-balancers.html#load-balancer-attributes)
    #   in the *Network Load Balancers Guide*
    # - [Load balancer
    #   attributes](https://docs.aws.amazon.com/elasticloadbalancing/latest/gateway/gateway-load-balancers.html#load-balancer-attributes)
    #   in the *Gateway Load Balancers Guide*
    query_operation describe_load_balancer_attributes, "DescribeLoadBalancerAttributes", ::AWS::ElasticLoadBalancingV2::DescribeLoadBalancerAttributesRequest, ::AWS::ElasticLoadBalancingV2::DescribeLoadBalancerAttributesResponse,
      errors: [{LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}]

    # Describes the specified load balancers or all of your load balancers.
    query_operation describe_load_balancers, "DescribeLoadBalancers", ::AWS::ElasticLoadBalancingV2::DescribeLoadBalancersRequest, ::AWS::ElasticLoadBalancingV2::DescribeLoadBalancersResponse,
      errors: [{LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}]

    # Describes the specified rules or the rules for the specified listener.
    # You must specify either a listener or rules.
    query_operation describe_rules, "DescribeRules", ::AWS::ElasticLoadBalancingV2::DescribeRulesRequest, ::AWS::ElasticLoadBalancingV2::DescribeRulesResponse,
      errors: [{ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}, {RuleNotFoundException, "RuleNotFound", "RuleNotFoundException"}, {UnsupportedProtocolException, "UnsupportedProtocol", "UnsupportedProtocolException"}]

    # Describes the specified policies or all policies used for SSL
    # negotiation.
    #
    # For more information, see [Security
    # policies](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/describe-ssl-policies.html)
    # in the *Application Load Balancers Guide* and [Security
    # policies](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/describe-ssl-policies.html)
    # in the *Network Load Balancers Guide*.
    query_operation describe_ssl_policies, "DescribeSSLPolicies", ::AWS::ElasticLoadBalancingV2::DescribeSSLPoliciesRequest, ::AWS::ElasticLoadBalancingV2::DescribeSSLPoliciesResponse,
      errors: [{SSLPolicyNotFoundException, "SSLPolicyNotFound", "SSLPolicyNotFoundException"}]

    # Describes the tags for the specified Elastic Load Balancing resources.
    # You can describe the tags for one or more Application Load Balancers,
    # Network Load Balancers, Gateway Load Balancers, target groups,
    # listeners, or rules.
    query_operation describe_tags, "DescribeTags", ::AWS::ElasticLoadBalancingV2::DescribeTagsRequest, ::AWS::ElasticLoadBalancingV2::DescribeTagsResponse,
      errors: [{ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}, {LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}, {RuleNotFoundException, "RuleNotFound", "RuleNotFoundException"}, {TargetGroupNotFoundException, "TargetGroupNotFound", "TargetGroupNotFoundException"}, {TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}]

    # Describes the attributes for the specified target group.
    #
    # For more information, see the following:
    #
    # - [Target group
    #   attributes](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/load-balancer-target-groups.html#target-group-attributes)
    #   in the *Application Load Balancers Guide*
    # - [Target group
    #   attributes](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/load-balancer-target-groups.html#target-group-attributes)
    #   in the *Network Load Balancers Guide*
    # - [Target group
    #   attributes](https://docs.aws.amazon.com/elasticloadbalancing/latest/gateway/target-groups.html#target-group-attributes)
    #   in the *Gateway Load Balancers Guide*
    query_operation describe_target_group_attributes, "DescribeTargetGroupAttributes", ::AWS::ElasticLoadBalancingV2::DescribeTargetGroupAttributesRequest, ::AWS::ElasticLoadBalancingV2::DescribeTargetGroupAttributesResponse,
      errors: [{TargetGroupNotFoundException, "TargetGroupNotFound", "TargetGroupNotFoundException"}]

    # Describes the specified target groups or all of your target groups. By
    # default, all target groups are described. Alternatively, you can
    # specify one of the following to filter the results: the ARN of the
    # load balancer, the names of one or more target groups, or the ARNs of
    # one or more target groups.
    query_operation describe_target_groups, "DescribeTargetGroups", ::AWS::ElasticLoadBalancingV2::DescribeTargetGroupsRequest, ::AWS::ElasticLoadBalancingV2::DescribeTargetGroupsResponse,
      errors: [{LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}, {TargetGroupNotFoundException, "TargetGroupNotFound", "TargetGroupNotFoundException"}]

    # Describes the health of the specified targets or all of your targets.
    query_operation describe_target_health, "DescribeTargetHealth", ::AWS::ElasticLoadBalancingV2::DescribeTargetHealthRequest, ::AWS::ElasticLoadBalancingV2::DescribeTargetHealthResponse,
      errors: [{HealthUnavailableException, "HealthUnavailable", "HealthUnavailableException"}, {InvalidTargetException, "InvalidTarget", "InvalidTargetException"}, {TargetGroupNotFoundException, "TargetGroupNotFound", "TargetGroupNotFoundException"}]

    # Describes all resources associated with the specified trust store.
    query_operation describe_trust_store_associations, "DescribeTrustStoreAssociations", ::AWS::ElasticLoadBalancingV2::DescribeTrustStoreAssociationsRequest, ::AWS::ElasticLoadBalancingV2::DescribeTrustStoreAssociationsResponse,
      errors: [{TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}]

    # Describes the revocation files in use by the specified trust store or
    # revocation files.
    query_operation describe_trust_store_revocations, "DescribeTrustStoreRevocations", ::AWS::ElasticLoadBalancingV2::DescribeTrustStoreRevocationsRequest, ::AWS::ElasticLoadBalancingV2::DescribeTrustStoreRevocationsResponse,
      errors: [{RevocationIdNotFoundException, "RevocationIdNotFound", "RevocationIdNotFoundException"}, {TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}]

    # Describes all trust stores for the specified account.
    query_operation describe_trust_stores, "DescribeTrustStores", ::AWS::ElasticLoadBalancingV2::DescribeTrustStoresRequest, ::AWS::ElasticLoadBalancingV2::DescribeTrustStoresResponse,
      errors: [{TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}]

    # Retrieves the resource policy for a specified resource.
    query_operation get_resource_policy, "GetResourcePolicy", ::AWS::ElasticLoadBalancingV2::GetResourcePolicyRequest, ::AWS::ElasticLoadBalancingV2::GetResourcePolicyResponse,
      errors: [{ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}]

    # Retrieves the ca certificate bundle.
    #
    # This action returns a pre-signed S3 URI which is active for ten
    # minutes.
    query_operation get_trust_store_ca_certificates_bundle, "GetTrustStoreCaCertificatesBundle", ::AWS::ElasticLoadBalancingV2::GetTrustStoreCaCertificatesBundleRequest, ::AWS::ElasticLoadBalancingV2::GetTrustStoreCaCertificatesBundleResponse,
      errors: [{TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}]

    # Retrieves the specified revocation file.
    #
    # This action returns a pre-signed S3 URI which is active for ten
    # minutes.
    query_operation get_trust_store_revocation_content, "GetTrustStoreRevocationContent", ::AWS::ElasticLoadBalancingV2::GetTrustStoreRevocationContentRequest, ::AWS::ElasticLoadBalancingV2::GetTrustStoreRevocationContentResponse,
      errors: [{RevocationIdNotFoundException, "RevocationIdNotFound", "RevocationIdNotFoundException"}, {TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}]

    # Modifies the capacity reservation of the specified load balancer.
    #
    # When modifying capacity reservation, you must include at least one
    # `MinimumLoadBalancerCapacity` or `ResetCapacityReservation`.
    query_operation modify_capacity_reservation, "ModifyCapacityReservation", ::AWS::ElasticLoadBalancingV2::ModifyCapacityReservationRequest, ::AWS::ElasticLoadBalancingV2::ModifyCapacityReservationResponse,
      errors: [{CapacityDecreaseRequestsLimitExceededException, "CapacityDecreaseRequestLimitExceeded", "CapacityDecreaseRequestsLimitExceededException"}, {CapacityReservationPendingException, "CapacityReservationPending", "CapacityReservationPendingException"}, {CapacityUnitsLimitExceededException, "CapacityUnitsLimitExceeded", "CapacityUnitsLimitExceededException"}, {InsufficientCapacityException, "InsufficientCapacity", "InsufficientCapacityException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}, {OperationNotPermittedException, "OperationNotPermitted", "OperationNotPermittedException"}, {PriorRequestNotCompleteException, "PriorRequestNotComplete", "PriorRequestNotCompleteException"}]

    # [Application Load Balancers] Modify the IP pool associated to a load
    # balancer.
    query_operation modify_ip_pools, "ModifyIpPools", ::AWS::ElasticLoadBalancingV2::ModifyIpPoolsRequest, ::AWS::ElasticLoadBalancingV2::ModifyIpPoolsResponse,
      errors: [{LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}]

    # Replaces the specified properties of the specified listener. Any
    # properties that you do not specify remain unchanged.
    #
    # Changing the protocol from HTTPS to HTTP, or from TLS to TCP, removes
    # the security policy and default certificate properties. If you change
    # the protocol from HTTP to HTTPS, or from TCP to TLS, you must add the
    # security policy and default certificate properties.
    #
    # To add an item to a list, remove an item from a list, or update an
    # item in a list, you must provide the entire list. For example, to add
    # an action, specify a list with the current actions plus the new
    # action.
    query_operation modify_listener, "ModifyListener", ::AWS::ElasticLoadBalancingV2::ModifyListenerRequest, ::AWS::ElasticLoadBalancingV2::ModifyListenerResponse,
      errors: [{ALPNPolicyNotSupportedException, "ALPNPolicyNotFound", "ALPNPolicyNotSupportedException"}, {CertificateNotFoundException, "CertificateNotFound", "CertificateNotFoundException"}, {DuplicateListenerException, "DuplicateListener", "DuplicateListenerException"}, {IncompatibleProtocolsException, "IncompatibleProtocols", "IncompatibleProtocolsException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {InvalidLoadBalancerActionException, "InvalidLoadBalancerAction", "InvalidLoadBalancerActionException"}, {ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}, {SSLPolicyNotFoundException, "SSLPolicyNotFound", "SSLPolicyNotFoundException"}, {TargetGroupAssociationLimitException, "TargetGroupAssociationLimit", "TargetGroupAssociationLimitException"}, {TargetGroupNotFoundException, "TargetGroupNotFound", "TargetGroupNotFoundException"}, {TooManyActionsException, "TooManyActions", "TooManyActionsException"}, {TooManyCertificatesException, "TooManyCertificates", "TooManyCertificatesException"}, {TooManyListenersException, "TooManyListeners", "TooManyListenersException"}, {TooManyRegistrationsForTargetIdException, "TooManyRegistrationsForTargetId", "TooManyRegistrationsForTargetIdException"}, {TooManyTargetsException, "TooManyTargets", "TooManyTargetsException"}, {TooManyUniqueTargetGroupsPerLoadBalancerException, "TooManyUniqueTargetGroupsPerLoadBalancer", "TooManyUniqueTargetGroupsPerLoadBalancerException"}, {TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}, {TrustStoreNotReadyException, "TrustStoreNotReady", "TrustStoreNotReadyException"}, {UnsupportedProtocolException, "UnsupportedProtocol", "UnsupportedProtocolException"}]

    # Modifies the specified attributes of the specified listener.
    query_operation modify_listener_attributes, "ModifyListenerAttributes", ::AWS::ElasticLoadBalancingV2::ModifyListenerAttributesRequest, ::AWS::ElasticLoadBalancingV2::ModifyListenerAttributesResponse,
      errors: [{InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}]

    # Modifies the specified attributes of the specified Application Load
    # Balancer, Network Load Balancer, or Gateway Load Balancer.
    #
    # If any of the specified attributes can't be modified as requested, the
    # call fails. Any existing attributes that you do not modify retain
    # their current values.
    query_operation modify_load_balancer_attributes, "ModifyLoadBalancerAttributes", ::AWS::ElasticLoadBalancingV2::ModifyLoadBalancerAttributesRequest, ::AWS::ElasticLoadBalancingV2::ModifyLoadBalancerAttributesResponse,
      errors: [{InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}]

    # Replaces the specified properties of the specified rule. Any
    # properties that you do not specify are unchanged.
    #
    # To add an item to a list, remove an item from a list, or update an
    # item in a list, you must provide the entire list. For example, to add
    # an action, specify a list with the current actions plus the new
    # action.
    query_operation modify_rule, "ModifyRule", ::AWS::ElasticLoadBalancingV2::ModifyRuleRequest, ::AWS::ElasticLoadBalancingV2::ModifyRuleResponse,
      errors: [{IncompatibleProtocolsException, "IncompatibleProtocols", "IncompatibleProtocolsException"}, {InvalidLoadBalancerActionException, "InvalidLoadBalancerAction", "InvalidLoadBalancerActionException"}, {OperationNotPermittedException, "OperationNotPermitted", "OperationNotPermittedException"}, {RuleNotFoundException, "RuleNotFound", "RuleNotFoundException"}, {TargetGroupAssociationLimitException, "TargetGroupAssociationLimit", "TargetGroupAssociationLimitException"}, {TargetGroupNotFoundException, "TargetGroupNotFound", "TargetGroupNotFoundException"}, {TooManyActionsException, "TooManyActions", "TooManyActionsException"}, {TooManyRegistrationsForTargetIdException, "TooManyRegistrationsForTargetId", "TooManyRegistrationsForTargetIdException"}, {TooManyTargetsException, "TooManyTargets", "TooManyTargetsException"}, {TooManyUniqueTargetGroupsPerLoadBalancerException, "TooManyUniqueTargetGroupsPerLoadBalancer", "TooManyUniqueTargetGroupsPerLoadBalancerException"}, {UnsupportedProtocolException, "UnsupportedProtocol", "UnsupportedProtocolException"}]

    # Modifies the health checks used when evaluating the health state of
    # the targets in the specified target group.
    query_operation modify_target_group, "ModifyTargetGroup", ::AWS::ElasticLoadBalancingV2::ModifyTargetGroupRequest, ::AWS::ElasticLoadBalancingV2::ModifyTargetGroupResponse,
      errors: [{InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {TargetGroupNotFoundException, "TargetGroupNotFound", "TargetGroupNotFoundException"}]

    # Modifies the specified attributes of the specified target group.
    query_operation modify_target_group_attributes, "ModifyTargetGroupAttributes", ::AWS::ElasticLoadBalancingV2::ModifyTargetGroupAttributesRequest, ::AWS::ElasticLoadBalancingV2::ModifyTargetGroupAttributesResponse,
      errors: [{InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {TargetGroupNotFoundException, "TargetGroupNotFound", "TargetGroupNotFoundException"}]

    # Update the ca certificate bundle for the specified trust store.
    query_operation modify_trust_store, "ModifyTrustStore", ::AWS::ElasticLoadBalancingV2::ModifyTrustStoreRequest, ::AWS::ElasticLoadBalancingV2::ModifyTrustStoreResponse,
      errors: [{CaCertificatesBundleNotFoundException, "CaCertificatesBundleNotFound", "CaCertificatesBundleNotFoundException"}, {InvalidCaCertificatesBundleException, "InvalidCaCertificatesBundle", "InvalidCaCertificatesBundleException"}, {TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}]

    # Registers the specified targets with the specified target group.
    #
    # If the target is an EC2 instance, it must be in the `running` state
    # when you register it.
    #
    # By default, the load balancer routes requests to registered targets
    # using the protocol and port for the target group. Alternatively, you
    # can override the port for a target when you register it. You can
    # register each EC2 instance or IP address with the same target group
    # multiple times using different ports.
    #
    # For more information, see the following:
    #
    # - [Register targets for your Application Load
    #   Balancer](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/target-group-register-targets.html)
    # - [Register targets for your Network Load
    #   Balancer](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/target-group-register-targets.html)
    # - [Register targets for your Gateway Load
    #   Balancer](https://docs.aws.amazon.com/elasticloadbalancing/latest/gateway/target-group-register-targets.html)
    query_operation register_targets, "RegisterTargets", ::AWS::ElasticLoadBalancingV2::RegisterTargetsRequest, ::AWS::ElasticLoadBalancingV2::RegisterTargetsResponse,
      errors: [{InvalidTargetException, "InvalidTarget", "InvalidTargetException"}, {TargetGroupNotFoundException, "TargetGroupNotFound", "TargetGroupNotFoundException"}, {TooManyRegistrationsForTargetIdException, "TooManyRegistrationsForTargetId", "TooManyRegistrationsForTargetIdException"}, {TooManyTargetsException, "TooManyTargets", "TooManyTargetsException"}]

    # Removes the specified certificate from the certificate list for the
    # specified HTTPS or TLS listener.
    query_operation remove_listener_certificates, "RemoveListenerCertificates", ::AWS::ElasticLoadBalancingV2::RemoveListenerCertificatesRequest, ::AWS::ElasticLoadBalancingV2::RemoveListenerCertificatesResponse,
      errors: [{ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}, {OperationNotPermittedException, "OperationNotPermitted", "OperationNotPermittedException"}]

    # Removes the specified tags from the specified Elastic Load Balancing
    # resources. You can remove the tags for one or more Application Load
    # Balancers, Network Load Balancers, Gateway Load Balancers, target
    # groups, listeners, or rules.
    query_operation remove_tags, "RemoveTags", ::AWS::ElasticLoadBalancingV2::RemoveTagsRequest, ::AWS::ElasticLoadBalancingV2::RemoveTagsResponse,
      errors: [{ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}, {LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}, {RuleNotFoundException, "RuleNotFound", "RuleNotFoundException"}, {TargetGroupNotFoundException, "TargetGroupNotFound", "TargetGroupNotFoundException"}, {TooManyTagsException, "TooManyTags", "TooManyTagsException"}, {TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}]

    # Removes the specified revocation file from the specified trust store.
    query_operation remove_trust_store_revocations, "RemoveTrustStoreRevocations", ::AWS::ElasticLoadBalancingV2::RemoveTrustStoreRevocationsRequest, ::AWS::ElasticLoadBalancingV2::RemoveTrustStoreRevocationsResponse,
      errors: [{RevocationIdNotFoundException, "RevocationIdNotFound", "RevocationIdNotFoundException"}, {TrustStoreNotFoundException, "TrustStoreNotFound", "TrustStoreNotFoundException"}]

    # Sets the type of IP addresses used by the subnets of the specified
    # load balancer.
    query_operation set_ip_address_type, "SetIpAddressType", ::AWS::ElasticLoadBalancingV2::SetIpAddressTypeRequest, ::AWS::ElasticLoadBalancingV2::SetIpAddressTypeResponse,
      errors: [{InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {InvalidSubnetException, "InvalidSubnet", "InvalidSubnetException"}, {LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}]

    # Sets the priorities of the specified rules.
    #
    # You can reorder the rules as long as there are no priority conflicts
    # in the new order. Any existing rules that you do not specify retain
    # their current priority.
    query_operation set_rule_priorities, "SetRulePriorities", ::AWS::ElasticLoadBalancingV2::SetRulePrioritiesRequest, ::AWS::ElasticLoadBalancingV2::SetRulePrioritiesResponse,
      errors: [{OperationNotPermittedException, "OperationNotPermitted", "OperationNotPermittedException"}, {PriorityInUseException, "PriorityInUse", "PriorityInUseException"}, {RuleNotFoundException, "RuleNotFound", "RuleNotFoundException"}]

    # Associates the specified security groups with the specified
    # Application Load Balancer or Network Load Balancer. The specified
    # security groups override the previously associated security groups.
    #
    # You can't perform this operation on a Network Load Balancer unless you
    # specified a security group for the load balancer when you created it.
    #
    # You can't associate a security group with a Gateway Load Balancer.
    query_operation set_security_groups, "SetSecurityGroups", ::AWS::ElasticLoadBalancingV2::SetSecurityGroupsRequest, ::AWS::ElasticLoadBalancingV2::SetSecurityGroupsResponse,
      errors: [{InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {InvalidSecurityGroupException, "InvalidSecurityGroup", "InvalidSecurityGroupException"}, {LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}]

    # Enables the Availability Zones for the specified public subnets for
    # the specified Application Load Balancer, Network Load Balancer or
    # Gateway Load Balancer. The specified subnets replace the previously
    # enabled subnets.
    query_operation set_subnets, "SetSubnets", ::AWS::ElasticLoadBalancingV2::SetSubnetsRequest, ::AWS::ElasticLoadBalancingV2::SetSubnetsResponse,
      errors: [{AllocationIdNotFoundException, "AllocationIdNotFound", "AllocationIdNotFoundException"}, {AvailabilityZoneNotSupportedException, "AvailabilityZoneNotSupported", "AvailabilityZoneNotSupportedException"}, {CapacityReservationPendingException, "CapacityReservationPending", "CapacityReservationPendingException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {InvalidSubnetException, "InvalidSubnet", "InvalidSubnetException"}, {LoadBalancerNotFoundException, "LoadBalancerNotFound", "LoadBalancerNotFoundException"}, {SubnetNotFoundException, "SubnetNotFound", "SubnetNotFoundException"}]

    def describe_account_limits_pages(input : DescribeAccountLimitsRequest) : ::Iterator(DescribeAccountLimitsResponse)
      Paginators::DescribeAccountLimits.new(self, input)
    end

    define_kwargs_overload(:describe_account_limits_pages, DescribeAccountLimitsRequest, ::Iterator(DescribeAccountLimitsResponse))

    def describe_account_limits_each_item(input : DescribeAccountLimitsRequest) : ::Iterator(Limit)
      describe_account_limits_pages(input).flat_map do |page|
        page.limits || ::Array(Limit?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_account_limits_each_item, DescribeAccountLimitsRequest, ::Iterator(Limit))

    def describe_listener_certificates_pages(input : DescribeListenerCertificatesRequest) : ::Iterator(DescribeListenerCertificatesResponse)
      Paginators::DescribeListenerCertificates.new(self, input)
    end

    define_kwargs_overload(:describe_listener_certificates_pages, DescribeListenerCertificatesRequest, ::Iterator(DescribeListenerCertificatesResponse))

    def describe_listener_certificates_each_item(input : DescribeListenerCertificatesRequest) : ::Iterator(Certificate)
      describe_listener_certificates_pages(input).flat_map do |page|
        page.certificates || ::Array(Certificate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_listener_certificates_each_item, DescribeListenerCertificatesRequest, ::Iterator(Certificate))

    def describe_listeners_pages(input : DescribeListenersRequest) : ::Iterator(DescribeListenersResponse)
      Paginators::DescribeListeners.new(self, input)
    end

    define_kwargs_overload(:describe_listeners_pages, DescribeListenersRequest, ::Iterator(DescribeListenersResponse))

    def describe_listeners_each_item(input : DescribeListenersRequest) : ::Iterator(Listener)
      describe_listeners_pages(input).flat_map do |page|
        page.listeners || ::Array(Listener?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_listeners_each_item, DescribeListenersRequest, ::Iterator(Listener))

    def describe_load_balancers_pages(input : DescribeLoadBalancersRequest) : ::Iterator(DescribeLoadBalancersResponse)
      Paginators::DescribeLoadBalancers.new(self, input)
    end

    define_kwargs_overload(:describe_load_balancers_pages, DescribeLoadBalancersRequest, ::Iterator(DescribeLoadBalancersResponse))

    def describe_load_balancers_each_item(input : DescribeLoadBalancersRequest) : ::Iterator(LoadBalancer)
      describe_load_balancers_pages(input).flat_map do |page|
        page.load_balancers || ::Array(LoadBalancer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_load_balancers_each_item, DescribeLoadBalancersRequest, ::Iterator(LoadBalancer))

    def describe_rules_pages(input : DescribeRulesRequest) : ::Iterator(DescribeRulesResponse)
      Paginators::DescribeRules.new(self, input)
    end

    define_kwargs_overload(:describe_rules_pages, DescribeRulesRequest, ::Iterator(DescribeRulesResponse))

    def describe_rules_each_item(input : DescribeRulesRequest) : ::Iterator(Rule)
      describe_rules_pages(input).flat_map do |page|
        page.rules || ::Array(Rule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_rules_each_item, DescribeRulesRequest, ::Iterator(Rule))

    def describe_target_groups_pages(input : DescribeTargetGroupsRequest) : ::Iterator(DescribeTargetGroupsResponse)
      Paginators::DescribeTargetGroups.new(self, input)
    end

    define_kwargs_overload(:describe_target_groups_pages, DescribeTargetGroupsRequest, ::Iterator(DescribeTargetGroupsResponse))

    def describe_target_groups_each_item(input : DescribeTargetGroupsRequest) : ::Iterator(TargetGroup)
      describe_target_groups_pages(input).flat_map do |page|
        page.target_groups || ::Array(TargetGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_target_groups_each_item, DescribeTargetGroupsRequest, ::Iterator(TargetGroup))

    def describe_trust_store_associations_pages(input : DescribeTrustStoreAssociationsRequest) : ::Iterator(DescribeTrustStoreAssociationsResponse)
      Paginators::DescribeTrustStoreAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_trust_store_associations_pages, DescribeTrustStoreAssociationsRequest, ::Iterator(DescribeTrustStoreAssociationsResponse))

    def describe_trust_store_associations_each_item(input : DescribeTrustStoreAssociationsRequest) : ::Iterator(TrustStoreAssociation)
      describe_trust_store_associations_pages(input).flat_map do |page|
        page.trust_store_associations || ::Array(TrustStoreAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_trust_store_associations_each_item, DescribeTrustStoreAssociationsRequest, ::Iterator(TrustStoreAssociation))

    def describe_trust_store_revocations_pages(input : DescribeTrustStoreRevocationsRequest) : ::Iterator(DescribeTrustStoreRevocationsResponse)
      Paginators::DescribeTrustStoreRevocations.new(self, input)
    end

    define_kwargs_overload(:describe_trust_store_revocations_pages, DescribeTrustStoreRevocationsRequest, ::Iterator(DescribeTrustStoreRevocationsResponse))

    def describe_trust_store_revocations_each_item(input : DescribeTrustStoreRevocationsRequest) : ::Iterator(DescribeTrustStoreRevocation)
      describe_trust_store_revocations_pages(input).flat_map do |page|
        page.trust_store_revocations || ::Array(DescribeTrustStoreRevocation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_trust_store_revocations_each_item, DescribeTrustStoreRevocationsRequest, ::Iterator(DescribeTrustStoreRevocation))

    def describe_trust_stores_pages(input : DescribeTrustStoresRequest) : ::Iterator(DescribeTrustStoresResponse)
      Paginators::DescribeTrustStores.new(self, input)
    end

    define_kwargs_overload(:describe_trust_stores_pages, DescribeTrustStoresRequest, ::Iterator(DescribeTrustStoresResponse))

    def describe_trust_stores_each_item(input : DescribeTrustStoresRequest) : ::Iterator(TrustStore)
      describe_trust_stores_pages(input).flat_map do |page|
        page.trust_stores || ::Array(TrustStore?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_trust_stores_each_item, DescribeTrustStoresRequest, ::Iterator(TrustStore))

    def wait_until_load_balancer_available(input : DescribeLoadBalancersRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeLoadBalancersResponse
      AWS::Waiters.poll(
        waiter_name: "LoadBalancerAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeLoadBalancersResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_load_balancers(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.load_balancers).try(&.map { |__el| __el.try(&.state) }).try(&.map { |__el| __el.try(&.code) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "active" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.load_balancers).try(&.map { |__el| __el.try(&.state) }).try(&.map { |__el| __el.try(&.code) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "provisioning" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "LoadBalancerNotFound" || __error_code == "LoadBalancerNotFoundException")))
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
      end.as(DescribeLoadBalancersResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_load_balancer_available, DescribeLoadBalancersRequest, DescribeLoadBalancersResponse)

    def wait_until_load_balancer_exists(input : DescribeLoadBalancersRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeLoadBalancersResponse
      AWS::Waiters.poll(
        waiter_name: "LoadBalancerExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeLoadBalancersResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_load_balancers(input)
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
        if __matched_state.nil? && ((!__succeeded && (__error_code == "LoadBalancerNotFound" || __error_code == "LoadBalancerNotFoundException")))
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
      end.as(DescribeLoadBalancersResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_load_balancer_exists, DescribeLoadBalancersRequest, DescribeLoadBalancersResponse)

    def wait_until_load_balancers_deleted(input : DescribeLoadBalancersRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "LoadBalancersDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeLoadBalancersResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_load_balancers(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.load_balancers).try(&.map { |__el| __el.try(&.state) }).try(&.map { |__el| __el.try(&.code) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "active" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "LoadBalancerNotFound" || __error_code == "LoadBalancerNotFoundException")))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_load_balancers_deleted, DescribeLoadBalancersRequest, ::Nil)

    def wait_until_target_deregistered(input : DescribeTargetHealthRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeTargetHealthResponse?
      AWS::Waiters.poll(
        waiter_name: "TargetDeregistered",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeTargetHealthResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_target_health(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && (__error_code == "InvalidTarget" || __error_code == "InvalidTargetException")))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.target_health_descriptions).try(&.map { |__el| __el.try(&.target_health) }).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "unused" }))))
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
      end.as(DescribeTargetHealthResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_target_deregistered, DescribeTargetHealthRequest, DescribeTargetHealthResponse?)

    def wait_until_target_in_service(input : DescribeTargetHealthRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeTargetHealthResponse
      AWS::Waiters.poll(
        waiter_name: "TargetInService",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeTargetHealthResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_target_health(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.target_health_descriptions).try(&.map { |__el| __el.try(&.target_health) }).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "healthy" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvalidInstance"))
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
      end.as(DescribeTargetHealthResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_target_in_service, DescribeTargetHealthRequest, DescribeTargetHealthResponse)
    OPERATIONS = {
      {name: :add_listener_certificates, input: AddListenerCertificatesRequest, output: AddListenerCertificatesResponse, kind: :request},
      {name: :add_tags, input: AddTagsRequest, output: AddTagsResponse, kind: :request},
      {name: :add_trust_store_revocations, input: AddTrustStoreRevocationsRequest, output: AddTrustStoreRevocationsResponse, kind: :request},
      {name: :create_listener, input: CreateListenerRequest, output: CreateListenerResponse, kind: :request},
      {name: :create_load_balancer, input: CreateLoadBalancerRequest, output: CreateLoadBalancerResponse, kind: :request},
      {name: :create_rule, input: CreateRuleRequest, output: CreateRuleResponse, kind: :request},
      {name: :create_target_group, input: CreateTargetGroupRequest, output: CreateTargetGroupResponse, kind: :request},
      {name: :create_trust_store, input: CreateTrustStoreRequest, output: CreateTrustStoreResponse, kind: :request},
      {name: :delete_listener, input: DeleteListenerRequest, output: DeleteListenerResponse, kind: :request},
      {name: :delete_load_balancer, input: DeleteLoadBalancerRequest, output: DeleteLoadBalancerResponse, kind: :request},
      {name: :delete_rule, input: DeleteRuleRequest, output: DeleteRuleResponse, kind: :request},
      {name: :delete_shared_trust_store_association, input: DeleteSharedTrustStoreAssociationRequest, output: DeleteSharedTrustStoreAssociationResponse, kind: :request},
      {name: :delete_target_group, input: DeleteTargetGroupRequest, output: DeleteTargetGroupResponse, kind: :request},
      {name: :delete_trust_store, input: DeleteTrustStoreRequest, output: DeleteTrustStoreResponse, kind: :request},
      {name: :deregister_targets, input: DeregisterTargetsRequest, output: DeregisterTargetsResponse, kind: :request},
      {name: :describe_account_limits, input: DescribeAccountLimitsRequest, output: DescribeAccountLimitsResponse, kind: :request},
      {name: :describe_capacity_reservation, input: DescribeCapacityReservationRequest, output: DescribeCapacityReservationResponse, kind: :request},
      {name: :describe_listener_attributes, input: DescribeListenerAttributesRequest, output: DescribeListenerAttributesResponse, kind: :request},
      {name: :describe_listener_certificates, input: DescribeListenerCertificatesRequest, output: DescribeListenerCertificatesResponse, kind: :request},
      {name: :describe_listeners, input: DescribeListenersRequest, output: DescribeListenersResponse, kind: :request},
      {name: :describe_load_balancer_attributes, input: DescribeLoadBalancerAttributesRequest, output: DescribeLoadBalancerAttributesResponse, kind: :request},
      {name: :describe_load_balancers, input: DescribeLoadBalancersRequest, output: DescribeLoadBalancersResponse, kind: :request},
      {name: :describe_rules, input: DescribeRulesRequest, output: DescribeRulesResponse, kind: :request},
      {name: :describe_ssl_policies, input: DescribeSSLPoliciesRequest, output: DescribeSSLPoliciesResponse, kind: :request},
      {name: :describe_tags, input: DescribeTagsRequest, output: DescribeTagsResponse, kind: :request},
      {name: :describe_target_group_attributes, input: DescribeTargetGroupAttributesRequest, output: DescribeTargetGroupAttributesResponse, kind: :request},
      {name: :describe_target_groups, input: DescribeTargetGroupsRequest, output: DescribeTargetGroupsResponse, kind: :request},
      {name: :describe_target_health, input: DescribeTargetHealthRequest, output: DescribeTargetHealthResponse, kind: :request},
      {name: :describe_trust_store_associations, input: DescribeTrustStoreAssociationsRequest, output: DescribeTrustStoreAssociationsResponse, kind: :request},
      {name: :describe_trust_store_revocations, input: DescribeTrustStoreRevocationsRequest, output: DescribeTrustStoreRevocationsResponse, kind: :request},
      {name: :describe_trust_stores, input: DescribeTrustStoresRequest, output: DescribeTrustStoresResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :get_trust_store_ca_certificates_bundle, input: GetTrustStoreCaCertificatesBundleRequest, output: GetTrustStoreCaCertificatesBundleResponse, kind: :request},
      {name: :get_trust_store_revocation_content, input: GetTrustStoreRevocationContentRequest, output: GetTrustStoreRevocationContentResponse, kind: :request},
      {name: :modify_capacity_reservation, input: ModifyCapacityReservationRequest, output: ModifyCapacityReservationResponse, kind: :request},
      {name: :modify_ip_pools, input: ModifyIpPoolsRequest, output: ModifyIpPoolsResponse, kind: :request},
      {name: :modify_listener, input: ModifyListenerRequest, output: ModifyListenerResponse, kind: :request},
      {name: :modify_listener_attributes, input: ModifyListenerAttributesRequest, output: ModifyListenerAttributesResponse, kind: :request},
      {name: :modify_load_balancer_attributes, input: ModifyLoadBalancerAttributesRequest, output: ModifyLoadBalancerAttributesResponse, kind: :request},
      {name: :modify_rule, input: ModifyRuleRequest, output: ModifyRuleResponse, kind: :request},
      {name: :modify_target_group, input: ModifyTargetGroupRequest, output: ModifyTargetGroupResponse, kind: :request},
      {name: :modify_target_group_attributes, input: ModifyTargetGroupAttributesRequest, output: ModifyTargetGroupAttributesResponse, kind: :request},
      {name: :modify_trust_store, input: ModifyTrustStoreRequest, output: ModifyTrustStoreResponse, kind: :request},
      {name: :register_targets, input: RegisterTargetsRequest, output: RegisterTargetsResponse, kind: :request},
      {name: :remove_listener_certificates, input: RemoveListenerCertificatesRequest, output: RemoveListenerCertificatesResponse, kind: :request},
      {name: :remove_tags, input: RemoveTagsRequest, output: RemoveTagsResponse, kind: :request},
      {name: :remove_trust_store_revocations, input: RemoveTrustStoreRevocationsRequest, output: RemoveTrustStoreRevocationsResponse, kind: :request},
      {name: :set_ip_address_type, input: SetIpAddressTypeRequest, output: SetIpAddressTypeResponse, kind: :request},
      {name: :set_rule_priorities, input: SetRulePrioritiesRequest, output: SetRulePrioritiesResponse, kind: :request},
      {name: :set_security_groups, input: SetSecurityGroupsRequest, output: SetSecurityGroupsResponse, kind: :request},
      {name: :set_subnets, input: SetSubnetsRequest, output: SetSubnetsResponse, kind: :request},
    }
  end
end
