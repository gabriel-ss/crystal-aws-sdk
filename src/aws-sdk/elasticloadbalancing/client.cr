require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::ElasticLoadBalancing
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("elasticloadbalancing", "2012-06-01", config, sdk_id: "Elastic Load Balancing")
    end

    # Adds the specified tags to the specified load balancer. Each load
    # balancer can have a maximum of 10 tags.
    #
    # Each tag consists of a key and an optional value. If a tag with the
    # same key is already associated with the load balancer, `AddTags`
    # updates its value.
    #
    # For more information, see [Tag Your Classic Load
    # Balancer](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/add-remove-tags.html)
    # in the *Classic Load Balancers Guide*.
    query_operation add_tags, "AddTags", ::AWS::ElasticLoadBalancing::AddTagsRequest, ::AWS::ElasticLoadBalancing::AddTagsResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {DuplicateTagKeysException, "DuplicateTagKeys", "DuplicateTagKeysException"}, {TooManyTagsException, "TooManyTags", "TooManyTagsException"}]

    # Associates one or more security groups with your load balancer in a
    # virtual private cloud (VPC). The specified security groups override
    # the previously associated security groups.
    #
    # For more information, see [Security Groups for Load Balancers in a
    # VPC](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-security-groups.html#elb-vpc-security-groups)
    # in the *Classic Load Balancers Guide*.
    query_operation apply_security_groups_to_load_balancer, "ApplySecurityGroupsToLoadBalancer", ::AWS::ElasticLoadBalancing::ApplySecurityGroupsToLoadBalancerRequest, ::AWS::ElasticLoadBalancing::ApplySecurityGroupsToLoadBalancerResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {InvalidSecurityGroupException, "InvalidSecurityGroup", "InvalidSecurityGroupException"}]

    # Adds one or more subnets to the set of configured subnets for the
    # specified load balancer.
    #
    # The load balancer evenly distributes requests across all registered
    # subnets. For more information, see [Add or Remove Subnets for Your
    # Load Balancer in a
    # VPC](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-manage-subnets.html)
    # in the *Classic Load Balancers Guide*.
    query_operation attach_load_balancer_to_subnets, "AttachLoadBalancerToSubnets", ::AWS::ElasticLoadBalancing::AttachLoadBalancerToSubnetsRequest, ::AWS::ElasticLoadBalancing::AttachLoadBalancerToSubnetsResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {InvalidSubnetException, "InvalidSubnet", "InvalidSubnetException"}, {SubnetNotFoundException, "SubnetNotFound", "SubnetNotFoundException"}]

    # Specifies the health check settings to use when evaluating the health
    # state of your EC2 instances.
    #
    # For more information, see [Configure Health Checks for Your Load
    # Balancer](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-healthchecks.html)
    # in the *Classic Load Balancers Guide*.
    query_operation configure_health_check, "ConfigureHealthCheck", ::AWS::ElasticLoadBalancing::ConfigureHealthCheckRequest, ::AWS::ElasticLoadBalancing::ConfigureHealthCheckResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}]

    # Generates a stickiness policy with sticky session lifetimes that
    # follow that of an application-generated cookie. This policy can be
    # associated only with HTTP/HTTPS listeners.
    #
    # This policy is similar to the policy created by
    # CreateLBCookieStickinessPolicy, except that the lifetime of the
    # special Elastic Load Balancing cookie, `AWSELB`, follows the lifetime
    # of the application-generated cookie specified in the policy
    # configuration. The load balancer only inserts a new stickiness cookie
    # when the application response includes a new application cookie.
    #
    # If the application cookie is explicitly removed or expires, the
    # session stops being sticky until a new application cookie is issued.
    #
    # For more information, see [Application-Controlled Session
    # Stickiness](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-sticky-sessions.html#enable-sticky-sessions-application)
    # in the *Classic Load Balancers Guide*.
    query_operation create_app_cookie_stickiness_policy, "CreateAppCookieStickinessPolicy", ::AWS::ElasticLoadBalancing::CreateAppCookieStickinessPolicyRequest, ::AWS::ElasticLoadBalancing::CreateAppCookieStickinessPolicyResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {DuplicatePolicyNameException, "DuplicatePolicyName", "DuplicatePolicyNameException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {TooManyPoliciesException, "TooManyPolicies", "TooManyPoliciesException"}]

    # Generates a stickiness policy with sticky session lifetimes controlled
    # by the lifetime of the browser (user-agent) or a specified expiration
    # period. This policy can be associated only with HTTP/HTTPS listeners.
    #
    # When a load balancer implements this policy, the load balancer uses a
    # special cookie to track the instance for each request. When the load
    # balancer receives a request, it first checks to see if this cookie is
    # present in the request. If so, the load balancer sends the request to
    # the application server specified in the cookie. If not, the load
    # balancer sends the request to a server that is chosen based on the
    # existing load-balancing algorithm.
    #
    # A cookie is inserted into the response for binding subsequent requests
    # from the same user to that server. The validity of the cookie is based
    # on the cookie expiration time, which is specified in the policy
    # configuration.
    #
    # For more information, see [Duration-Based Session
    # Stickiness](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-sticky-sessions.html#enable-sticky-sessions-duration)
    # in the *Classic Load Balancers Guide*.
    query_operation create_lb_cookie_stickiness_policy, "CreateLBCookieStickinessPolicy", ::AWS::ElasticLoadBalancing::CreateLBCookieStickinessPolicyRequest, ::AWS::ElasticLoadBalancing::CreateLBCookieStickinessPolicyResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {DuplicatePolicyNameException, "DuplicatePolicyName", "DuplicatePolicyNameException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {TooManyPoliciesException, "TooManyPolicies", "TooManyPoliciesException"}]

    # Creates a Classic Load Balancer.
    #
    # You can add listeners, security groups, subnets, and tags when you
    # create your load balancer, or you can add them later using
    # CreateLoadBalancerListeners, ApplySecurityGroupsToLoadBalancer,
    # AttachLoadBalancerToSubnets, and AddTags.
    #
    # To describe your current load balancers, see DescribeLoadBalancers.
    # When you are finished with a load balancer, you can delete it using
    # DeleteLoadBalancer.
    #
    # You can create up to 20 load balancers per region per account. You can
    # request an increase for the number of load balancers for your account.
    # For more information, see [Limits for Your Classic Load
    # Balancer](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-limits.html)
    # in the *Classic Load Balancers Guide*.
    query_operation create_load_balancer, "CreateLoadBalancer", ::AWS::ElasticLoadBalancing::CreateAccessPointRequest, ::AWS::ElasticLoadBalancing::CreateAccessPointResponse,
      errors: [{CertificateNotFoundException, "CertificateNotFound", "CertificateNotFoundException"}, {DuplicateAccessPointNameException, "DuplicateLoadBalancerName", "DuplicateAccessPointNameException"}, {DuplicateTagKeysException, "DuplicateTagKeys", "DuplicateTagKeysException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {InvalidSchemeException, "InvalidScheme", "InvalidSchemeException"}, {InvalidSecurityGroupException, "InvalidSecurityGroup", "InvalidSecurityGroupException"}, {InvalidSubnetException, "InvalidSubnet", "InvalidSubnetException"}, {OperationNotPermittedException, "OperationNotPermitted", "OperationNotPermittedException"}, {SubnetNotFoundException, "SubnetNotFound", "SubnetNotFoundException"}, {TooManyAccessPointsException, "TooManyLoadBalancers", "TooManyAccessPointsException"}, {TooManyTagsException, "TooManyTags", "TooManyTagsException"}, {UnsupportedProtocolException, "UnsupportedProtocol", "UnsupportedProtocolException"}]

    # Creates one or more listeners for the specified load balancer. If a
    # listener with the specified port does not already exist, it is
    # created; otherwise, the properties of the new listener must match the
    # properties of the existing listener.
    #
    # For more information, see [Listeners for Your Classic Load
    # Balancer](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-listener-config.html)
    # in the *Classic Load Balancers Guide*.
    query_operation create_load_balancer_listeners, "CreateLoadBalancerListeners", ::AWS::ElasticLoadBalancing::CreateLoadBalancerListenerRequest, ::AWS::ElasticLoadBalancing::CreateLoadBalancerListenerResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {CertificateNotFoundException, "CertificateNotFound", "CertificateNotFoundException"}, {DuplicateListenerException, "DuplicateListener", "DuplicateListenerException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {UnsupportedProtocolException, "UnsupportedProtocol", "UnsupportedProtocolException"}]

    # Creates a policy with the specified attributes for the specified load
    # balancer.
    #
    # Policies are settings that are saved for your load balancer and that
    # can be applied to the listener or the application server, depending on
    # the policy type.
    query_operation create_load_balancer_policy, "CreateLoadBalancerPolicy", ::AWS::ElasticLoadBalancing::CreateLoadBalancerPolicyRequest, ::AWS::ElasticLoadBalancing::CreateLoadBalancerPolicyResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {DuplicatePolicyNameException, "DuplicatePolicyName", "DuplicatePolicyNameException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {PolicyTypeNotFoundException, "PolicyTypeNotFound", "PolicyTypeNotFoundException"}, {TooManyPoliciesException, "TooManyPolicies", "TooManyPoliciesException"}]

    # Deletes the specified load balancer.
    #
    # If you are attempting to recreate a load balancer, you must
    # reconfigure all settings. The DNS name associated with a deleted load
    # balancer are no longer usable. The name and associated DNS record of
    # the deleted load balancer no longer exist and traffic sent to any of
    # its IP addresses is no longer delivered to your instances.
    #
    # If the load balancer does not exist or has already been deleted, the
    # call to `DeleteLoadBalancer` still succeeds.
    query_operation delete_load_balancer, "DeleteLoadBalancer", ::AWS::ElasticLoadBalancing::DeleteAccessPointRequest, ::AWS::ElasticLoadBalancing::DeleteAccessPointResponse

    # Deletes the specified listeners from the specified load balancer.
    query_operation delete_load_balancer_listeners, "DeleteLoadBalancerListeners", ::AWS::ElasticLoadBalancing::DeleteLoadBalancerListenerRequest, ::AWS::ElasticLoadBalancing::DeleteLoadBalancerListenerResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}]

    # Deletes the specified policy from the specified load balancer. This
    # policy must not be enabled for any listeners.
    query_operation delete_load_balancer_policy, "DeleteLoadBalancerPolicy", ::AWS::ElasticLoadBalancing::DeleteLoadBalancerPolicyRequest, ::AWS::ElasticLoadBalancing::DeleteLoadBalancerPolicyResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}]

    # Deregisters the specified instances from the specified load balancer.
    # After the instance is deregistered, it no longer receives traffic from
    # the load balancer.
    #
    # You can use DescribeLoadBalancers to verify that the instance is
    # deregistered from the load balancer.
    #
    # For more information, see [Register or De-Register EC2
    # Instances](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-deregister-register-instances.html)
    # in the *Classic Load Balancers Guide*.
    query_operation deregister_instances_from_load_balancer, "DeregisterInstancesFromLoadBalancer", ::AWS::ElasticLoadBalancing::DeregisterEndPointsRequest, ::AWS::ElasticLoadBalancing::DeregisterEndPointsResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {InvalidEndPointException, "InvalidInstance", "InvalidEndPointException"}]

    # Describes the current Elastic Load Balancing resource limits for your
    # AWS account.
    #
    # For more information, see [Limits for Your Classic Load
    # Balancer](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-limits.html)
    # in the *Classic Load Balancers Guide*.
    query_operation describe_account_limits, "DescribeAccountLimits", ::AWS::ElasticLoadBalancing::DescribeAccountLimitsRequest, ::AWS::ElasticLoadBalancing::DescribeAccountLimitsResponse

    # Describes the state of the specified instances with respect to the
    # specified load balancer. If no instances are specified, the call
    # describes the state of all instances that are currently registered
    # with the load balancer. If instances are specified, their state is
    # returned even if they are no longer registered with the load balancer.
    # The state of terminated instances is not returned.
    query_operation describe_instance_health, "DescribeInstanceHealth", ::AWS::ElasticLoadBalancing::DescribeEndPointStateRequest, ::AWS::ElasticLoadBalancing::DescribeEndPointStateResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {InvalidEndPointException, "InvalidInstance", "InvalidEndPointException"}]

    # Describes the attributes for the specified load balancer.
    query_operation describe_load_balancer_attributes, "DescribeLoadBalancerAttributes", ::AWS::ElasticLoadBalancing::DescribeLoadBalancerAttributesRequest, ::AWS::ElasticLoadBalancing::DescribeLoadBalancerAttributesResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {LoadBalancerAttributeNotFoundException, "LoadBalancerAttributeNotFound", "LoadBalancerAttributeNotFoundException"}]

    # Describes the specified policies.
    #
    # If you specify a load balancer name, the action returns the
    # descriptions of all policies created for the load balancer. If you
    # specify a policy name associated with your load balancer, the action
    # returns the description of that policy. If you don't specify a load
    # balancer name, the action returns descriptions of the specified sample
    # policies, or descriptions of all sample policies. The names of the
    # sample policies have the `ELBSample-` prefix.
    query_operation describe_load_balancer_policies, "DescribeLoadBalancerPolicies", ::AWS::ElasticLoadBalancing::DescribeLoadBalancerPoliciesRequest, ::AWS::ElasticLoadBalancing::DescribeLoadBalancerPoliciesResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {PolicyNotFoundException, "PolicyNotFound", "PolicyNotFoundException"}]

    # Describes the specified load balancer policy types or all load
    # balancer policy types.
    #
    # The description of each type indicates how it can be used. For
    # example, some policies can be used only with layer 7 listeners, some
    # policies can be used only with layer 4 listeners, and some policies
    # can be used only with your EC2 instances.
    #
    # You can use CreateLoadBalancerPolicy to create a policy configuration
    # for any of these policy types. Then, depending on the policy type, use
    # either SetLoadBalancerPoliciesOfListener or
    # SetLoadBalancerPoliciesForBackendServer to set the policy.
    query_operation describe_load_balancer_policy_types, "DescribeLoadBalancerPolicyTypes", ::AWS::ElasticLoadBalancing::DescribeLoadBalancerPolicyTypesRequest, ::AWS::ElasticLoadBalancing::DescribeLoadBalancerPolicyTypesResponse,
      errors: [{PolicyTypeNotFoundException, "PolicyTypeNotFound", "PolicyTypeNotFoundException"}]

    # Describes the specified the load balancers. If no load balancers are
    # specified, the call describes all of your load balancers.
    query_operation describe_load_balancers, "DescribeLoadBalancers", ::AWS::ElasticLoadBalancing::DescribeAccessPointsRequest, ::AWS::ElasticLoadBalancing::DescribeAccessPointsResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {DependencyThrottleException, "DependencyThrottle", "DependencyThrottleException"}]

    # Describes the tags associated with the specified load balancers.
    query_operation describe_tags, "DescribeTags", ::AWS::ElasticLoadBalancing::DescribeTagsRequest, ::AWS::ElasticLoadBalancing::DescribeTagsResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}]

    # Removes the specified subnets from the set of configured subnets for
    # the load balancer.
    #
    # After a subnet is removed, all EC2 instances registered with the load
    # balancer in the removed subnet go into the `OutOfService` state. Then,
    # the load balancer balances the traffic among the remaining routable
    # subnets.
    query_operation detach_load_balancer_from_subnets, "DetachLoadBalancerFromSubnets", ::AWS::ElasticLoadBalancing::DetachLoadBalancerFromSubnetsRequest, ::AWS::ElasticLoadBalancing::DetachLoadBalancerFromSubnetsResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}]

    # Removes the specified Availability Zones from the set of Availability
    # Zones for the specified load balancer in EC2-Classic or a default VPC.
    #
    # For load balancers in a non-default VPC, use
    # DetachLoadBalancerFromSubnets.
    #
    # There must be at least one Availability Zone registered with a load
    # balancer at all times. After an Availability Zone is removed, all
    # instances registered with the load balancer that are in the removed
    # Availability Zone go into the `OutOfService` state. Then, the load
    # balancer attempts to equally balance the traffic among its remaining
    # Availability Zones.
    #
    # For more information, see [Add or Remove Availability
    # Zones](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/enable-disable-az.html)
    # in the *Classic Load Balancers Guide*.
    query_operation disable_availability_zones_for_load_balancer, "DisableAvailabilityZonesForLoadBalancer", ::AWS::ElasticLoadBalancing::RemoveAvailabilityZonesRequest, ::AWS::ElasticLoadBalancing::RemoveAvailabilityZonesResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}]

    # Adds the specified Availability Zones to the set of Availability Zones
    # for the specified load balancer in EC2-Classic or a default VPC.
    #
    # For load balancers in a non-default VPC, use
    # AttachLoadBalancerToSubnets.
    #
    # The load balancer evenly distributes requests across all its
    # registered Availability Zones that contain instances. For more
    # information, see [Add or Remove Availability
    # Zones](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/enable-disable-az.html)
    # in the *Classic Load Balancers Guide*.
    query_operation enable_availability_zones_for_load_balancer, "EnableAvailabilityZonesForLoadBalancer", ::AWS::ElasticLoadBalancing::AddAvailabilityZonesRequest, ::AWS::ElasticLoadBalancing::AddAvailabilityZonesResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}]

    # Modifies the attributes of the specified load balancer.
    #
    # You can modify the load balancer attributes, such as `AccessLogs`,
    # `ConnectionDraining`, and `CrossZoneLoadBalancing` by either enabling
    # or disabling them. Or, you can modify the load balancer attribute
    # `ConnectionSettings` by specifying an idle connection timeout value
    # for your load balancer.
    #
    # For more information, see the following in the *Classic Load Balancers
    # Guide*:
    #
    # - [Cross-Zone Load
    #   Balancing](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/enable-disable-crosszone-lb.html)
    # - [Connection
    #   Draining](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/config-conn-drain.html)
    # - [Access
    #   Logs](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/access-log-collection.html)
    # - [Idle Connection
    #   Timeout](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/config-idle-timeout.html)
    query_operation modify_load_balancer_attributes, "ModifyLoadBalancerAttributes", ::AWS::ElasticLoadBalancing::ModifyLoadBalancerAttributesRequest, ::AWS::ElasticLoadBalancing::ModifyLoadBalancerAttributesResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {LoadBalancerAttributeNotFoundException, "LoadBalancerAttributeNotFound", "LoadBalancerAttributeNotFoundException"}]

    # Adds the specified instances to the specified load balancer.
    #
    # The instance must be a running instance in the same network as the
    # load balancer (EC2-Classic or the same VPC). If you have EC2-Classic
    # instances and a load balancer in a VPC with ClassicLink enabled, you
    # can link the EC2-Classic instances to that VPC and then register the
    # linked EC2-Classic instances with the load balancer in the VPC.
    #
    # Note that `RegisterInstanceWithLoadBalancer` completes when the
    # request has been registered. Instance registration takes a little time
    # to complete. To check the state of the registered instances, use
    # DescribeLoadBalancers or DescribeInstanceHealth.
    #
    # After the instance is registered, it starts receiving traffic and
    # requests from the load balancer. Any instance that is not in one of
    # the Availability Zones registered for the load balancer is moved to
    # the `OutOfService` state. If an Availability Zone is added to the load
    # balancer later, any instances registered with the load balancer move
    # to the `InService` state.
    #
    # To deregister instances from a load balancer, use
    # DeregisterInstancesFromLoadBalancer.
    #
    # For more information, see [Register or De-Register EC2
    # Instances](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-deregister-register-instances.html)
    # in the *Classic Load Balancers Guide*.
    query_operation register_instances_with_load_balancer, "RegisterInstancesWithLoadBalancer", ::AWS::ElasticLoadBalancing::RegisterEndPointsRequest, ::AWS::ElasticLoadBalancing::RegisterEndPointsResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {InvalidEndPointException, "InvalidInstance", "InvalidEndPointException"}]

    # Removes one or more tags from the specified load balancer.
    query_operation remove_tags, "RemoveTags", ::AWS::ElasticLoadBalancing::RemoveTagsRequest, ::AWS::ElasticLoadBalancing::RemoveTagsResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}]

    # Sets the certificate that terminates the specified listener's SSL
    # connections. The specified certificate replaces any prior certificate
    # that was used on the same load balancer and port.
    #
    # For more information about updating your SSL certificate, see [Replace
    # the SSL Certificate for Your Load
    # Balancer](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-update-ssl-cert.html)
    # in the *Classic Load Balancers Guide*.
    query_operation set_load_balancer_listener_ssl_certificate, "SetLoadBalancerListenerSSLCertificate", ::AWS::ElasticLoadBalancing::SetLoadBalancerListenerSSLCertificateRequest, ::AWS::ElasticLoadBalancing::SetLoadBalancerListenerSSLCertificateResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {CertificateNotFoundException, "CertificateNotFound", "CertificateNotFoundException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}, {UnsupportedProtocolException, "UnsupportedProtocol", "UnsupportedProtocolException"}]

    # Replaces the set of policies associated with the specified port on
    # which the EC2 instance is listening with a new set of policies. At
    # this time, only the back-end server authentication policy type can be
    # applied to the instance ports; this policy type is composed of
    # multiple public key policies.
    #
    # Each time you use `SetLoadBalancerPoliciesForBackendServer` to enable
    # the policies, use the `PolicyNames` parameter to list the policies
    # that you want to enable.
    #
    # You can use DescribeLoadBalancers or DescribeLoadBalancerPolicies to
    # verify that the policy is associated with the EC2 instance.
    #
    # For more information about enabling back-end instance authentication,
    # see [Configure Back-end Instance
    # Authentication](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-create-https-ssl-load-balancer.html#configure_backendauth_clt)
    # in the *Classic Load Balancers Guide*. For more information about
    # Proxy Protocol, see [Configure Proxy Protocol
    # Support](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/enable-proxy-protocol.html)
    # in the *Classic Load Balancers Guide*.
    query_operation set_load_balancer_policies_for_backend_server, "SetLoadBalancerPoliciesForBackendServer", ::AWS::ElasticLoadBalancing::SetLoadBalancerPoliciesForBackendServerRequest, ::AWS::ElasticLoadBalancing::SetLoadBalancerPoliciesForBackendServerResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {PolicyNotFoundException, "PolicyNotFound", "PolicyNotFoundException"}]

    # Replaces the current set of policies for the specified load balancer
    # port with the specified set of policies.
    #
    # To enable back-end server authentication, use
    # SetLoadBalancerPoliciesForBackendServer.
    #
    # For more information about setting policies, see [Update the SSL
    # Negotiation
    # Configuration](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/ssl-config-update.html),
    # [Duration-Based Session
    # Stickiness](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-sticky-sessions.html#enable-sticky-sessions-duration),
    # and [Application-Controlled Session
    # Stickiness](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-sticky-sessions.html#enable-sticky-sessions-application)
    # in the *Classic Load Balancers Guide*.
    query_operation set_load_balancer_policies_of_listener, "SetLoadBalancerPoliciesOfListener", ::AWS::ElasticLoadBalancing::SetLoadBalancerPoliciesOfListenerRequest, ::AWS::ElasticLoadBalancing::SetLoadBalancerPoliciesOfListenerResponse,
      errors: [{AccessPointNotFoundException, "LoadBalancerNotFound", "AccessPointNotFoundException"}, {InvalidConfigurationRequestException, "InvalidConfigurationRequest", "InvalidConfigurationRequestException"}, {ListenerNotFoundException, "ListenerNotFound", "ListenerNotFoundException"}, {PolicyNotFoundException, "PolicyNotFound", "PolicyNotFoundException"}]

    def describe_load_balancers_pages(input : DescribeAccessPointsRequest) : ::Iterator(DescribeAccessPointsResponse)
      Paginators::DescribeLoadBalancers.new(self, input)
    end

    define_kwargs_overload(:describe_load_balancers_pages, DescribeAccessPointsRequest, ::Iterator(DescribeAccessPointsResponse))

    def describe_load_balancers_each_item(input : DescribeAccessPointsRequest) : ::Iterator(LoadBalancerDescription)
      describe_load_balancers_pages(input).flat_map do |page|
        page.load_balancer_descriptions || ::Array(LoadBalancerDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_load_balancers_each_item, DescribeAccessPointsRequest, ::Iterator(LoadBalancerDescription))

    def wait_until_any_instance_in_service(input : DescribeEndPointStateRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeEndPointStateResponse
      AWS::Waiters.poll(
        waiter_name: "AnyInstanceInService",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeEndPointStateResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_instance_health(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.instance_states).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "InService" }))))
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
      end.as(DescribeEndPointStateResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_any_instance_in_service, DescribeEndPointStateRequest, DescribeEndPointStateResponse)

    def wait_until_instance_deregistered(input : DescribeEndPointStateRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeEndPointStateResponse?
      AWS::Waiters.poll(
        waiter_name: "InstanceDeregistered",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeEndPointStateResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_instance_health(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.instance_states).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "OutOfService" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "InvalidInstance" || __error_code == "InvalidEndPointException")))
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
      end.as(DescribeEndPointStateResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_instance_deregistered, DescribeEndPointStateRequest, DescribeEndPointStateResponse?)

    def wait_until_instance_in_service(input : DescribeEndPointStateRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeEndPointStateResponse
      AWS::Waiters.poll(
        waiter_name: "InstanceInService",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeEndPointStateResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_instance_health(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.instance_states).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "InService" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "InvalidInstance" || __error_code == "InvalidEndPointException")))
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
      end.as(DescribeEndPointStateResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_instance_in_service, DescribeEndPointStateRequest, DescribeEndPointStateResponse)
    OPERATIONS = {
      {name: :add_tags, input: AddTagsRequest, output: AddTagsResponse, kind: :request},
      {name: :apply_security_groups_to_load_balancer, input: ApplySecurityGroupsToLoadBalancerRequest, output: ApplySecurityGroupsToLoadBalancerResponse, kind: :request},
      {name: :attach_load_balancer_to_subnets, input: AttachLoadBalancerToSubnetsRequest, output: AttachLoadBalancerToSubnetsResponse, kind: :request},
      {name: :configure_health_check, input: ConfigureHealthCheckRequest, output: ConfigureHealthCheckResponse, kind: :request},
      {name: :create_app_cookie_stickiness_policy, input: CreateAppCookieStickinessPolicyRequest, output: CreateAppCookieStickinessPolicyResponse, kind: :request},
      {name: :create_lb_cookie_stickiness_policy, input: CreateLBCookieStickinessPolicyRequest, output: CreateLBCookieStickinessPolicyResponse, kind: :request},
      {name: :create_load_balancer, input: CreateAccessPointRequest, output: CreateAccessPointResponse, kind: :request},
      {name: :create_load_balancer_listeners, input: CreateLoadBalancerListenerRequest, output: CreateLoadBalancerListenerResponse, kind: :request},
      {name: :create_load_balancer_policy, input: CreateLoadBalancerPolicyRequest, output: CreateLoadBalancerPolicyResponse, kind: :request},
      {name: :delete_load_balancer, input: DeleteAccessPointRequest, output: DeleteAccessPointResponse, kind: :request},
      {name: :delete_load_balancer_listeners, input: DeleteLoadBalancerListenerRequest, output: DeleteLoadBalancerListenerResponse, kind: :request},
      {name: :delete_load_balancer_policy, input: DeleteLoadBalancerPolicyRequest, output: DeleteLoadBalancerPolicyResponse, kind: :request},
      {name: :deregister_instances_from_load_balancer, input: DeregisterEndPointsRequest, output: DeregisterEndPointsResponse, kind: :request},
      {name: :describe_account_limits, input: DescribeAccountLimitsRequest, output: DescribeAccountLimitsResponse, kind: :request},
      {name: :describe_instance_health, input: DescribeEndPointStateRequest, output: DescribeEndPointStateResponse, kind: :request},
      {name: :describe_load_balancer_attributes, input: DescribeLoadBalancerAttributesRequest, output: DescribeLoadBalancerAttributesResponse, kind: :request},
      {name: :describe_load_balancer_policies, input: DescribeLoadBalancerPoliciesRequest, output: DescribeLoadBalancerPoliciesResponse, kind: :request},
      {name: :describe_load_balancer_policy_types, input: DescribeLoadBalancerPolicyTypesRequest, output: DescribeLoadBalancerPolicyTypesResponse, kind: :request},
      {name: :describe_load_balancers, input: DescribeAccessPointsRequest, output: DescribeAccessPointsResponse, kind: :request},
      {name: :describe_tags, input: DescribeTagsRequest, output: DescribeTagsResponse, kind: :request},
      {name: :detach_load_balancer_from_subnets, input: DetachLoadBalancerFromSubnetsRequest, output: DetachLoadBalancerFromSubnetsResponse, kind: :request},
      {name: :disable_availability_zones_for_load_balancer, input: RemoveAvailabilityZonesRequest, output: RemoveAvailabilityZonesResponse, kind: :request},
      {name: :enable_availability_zones_for_load_balancer, input: AddAvailabilityZonesRequest, output: AddAvailabilityZonesResponse, kind: :request},
      {name: :modify_load_balancer_attributes, input: ModifyLoadBalancerAttributesRequest, output: ModifyLoadBalancerAttributesResponse, kind: :request},
      {name: :register_instances_with_load_balancer, input: RegisterEndPointsRequest, output: RegisterEndPointsResponse, kind: :request},
      {name: :remove_tags, input: RemoveTagsRequest, output: RemoveTagsResponse, kind: :request},
      {name: :set_load_balancer_listener_ssl_certificate, input: SetLoadBalancerListenerSSLCertificateRequest, output: SetLoadBalancerListenerSSLCertificateResponse, kind: :request},
      {name: :set_load_balancer_policies_for_backend_server, input: SetLoadBalancerPoliciesForBackendServerRequest, output: SetLoadBalancerPoliciesForBackendServerResponse, kind: :request},
      {name: :set_load_balancer_policies_of_listener, input: SetLoadBalancerPoliciesOfListenerRequest, output: SetLoadBalancerPoliciesOfListenerResponse, kind: :request},
    }
  end
end
