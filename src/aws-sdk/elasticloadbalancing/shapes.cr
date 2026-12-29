require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ElasticLoadBalancing
  # Information about the `AccessLog` attribute.
  class AccessLog
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Specifies whether access logs are enabled for the load balancer.
    member enabled : ::Bool, "Enabled", default: false, required: true,
      query: {key: "Enabled", kind: :scalar},
      xml_read: {name: "Enabled", kind: :read_bool}

    # The name of the Amazon S3 bucket where the access logs are stored.
    member s3_bucket_name : ::String, "S3BucketName",
      query: {key: "S3BucketName", kind: :scalar},
      xml_read: {name: "S3BucketName", kind: :read_text}

    # The interval for publishing the access logs. You can specify an
    # interval of either 5 minutes or 60 minutes.
    #
    # Default: 60 minutes
    member emit_interval : ::Int32, "EmitInterval",
      query: {key: "EmitInterval", kind: :scalar},
      xml_read: {name: "EmitInterval", kind: :read_i32}

    # The logical hierarchy you created for your Amazon S3 bucket, for
    # example `my-bucket-prefix/prod`. If the prefix is not provided, the
    # log is placed at the root level of the bucket.
    member s3_bucket_prefix : ::String, "S3BucketPrefix",
      query: {key: "S3BucketPrefix", kind: :scalar},
      xml_read: {name: "S3BucketPrefix", kind: :read_text}

    define_shape_methods
  end

  # The specified load balancer does not exist.
  class AccessPointNotFoundException < ServiceError
    query_error
  end

  # Contains the parameters for EnableAvailabilityZonesForLoadBalancer.
  class AddAvailabilityZonesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The Availability Zones. These must be in the same region as the load
    # balancer.
    member availability_zones : ::Array(::String), "AvailabilityZones", required: true,
      query: {key: "AvailabilityZones", kind: :list}

    define_shape_methods
  end

  # Contains the output of EnableAvailabilityZonesForLoadBalancer.
  class AddAvailabilityZonesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The updated list of Availability Zones for the load balancer.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      xml_read: {name: "AvailabilityZones", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Contains the parameters for AddTags.
  class AddTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer. You can specify one load balancer only.
    member load_balancer_names : ::Array(::String), "LoadBalancerNames", required: true,
      query: {key: "LoadBalancerNames", kind: :list}

    # **Required.**
    # The tags.
    member tags : ::Array(AWS::ElasticLoadBalancing::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  # Contains the output of AddTags.
  class AddTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Information about additional load balancer attributes.
  class AdditionalAttribute
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the attribute.
    #
    # The following attribute is supported.
    #
    # - `elb.http.desyncmitigationmode` - Determines how the load balancer
    #   handles requests that might pose a security risk to your
    #   application. The possible values are `monitor`, `defensive`, and
    #   `strictest`. The default is `defensive`.
    member key : ::String, "Key",
      query: {key: "Key", kind: :scalar},
      xml_read: {name: "Key", kind: :read_text}

    # This value of the attribute.
    member value : ::String, "Value",
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  # Information about a policy for application-controlled session
  # stickiness.
  class AppCookieStickinessPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The mnemonic name for the policy being created. The name must be
    # unique within a set of policies for this load balancer.
    member policy_name : ::String, "PolicyName",
      xml_read: {name: "PolicyName", kind: :read_text}

    # The name of the application cookie used for stickiness.
    member cookie_name : ::String, "CookieName",
      xml_read: {name: "CookieName", kind: :read_text}

    define_shape_methods
  end

  # Contains the parameters for ApplySecurityGroupsToLoadBalancer.
  class ApplySecurityGroupsToLoadBalancerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The IDs of the security groups to associate with the load balancer.
    # Note that you cannot specify the name of the security group.
    member security_groups : ::Array(::String), "SecurityGroups", required: true,
      query: {key: "SecurityGroups", kind: :list}

    define_shape_methods
  end

  # Contains the output of ApplySecurityGroupsToLoadBalancer.
  class ApplySecurityGroupsToLoadBalancerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The IDs of the security groups associated with the load balancer.
    member security_groups : ::Array(::String), "SecurityGroups",
      xml_read: {name: "SecurityGroups", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Contains the parameters for AttachLoaBalancerToSubnets.
  class AttachLoadBalancerToSubnetsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The IDs of the subnets to add. You can add only one subnet per
    # Availability Zone.
    member subnets : ::Array(::String), "Subnets", required: true,
      query: {key: "Subnets", kind: :list}

    define_shape_methods
  end

  # Contains the output of AttachLoadBalancerToSubnets.
  class AttachLoadBalancerToSubnetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The IDs of the subnets attached to the load balancer.
    member subnets : ::Array(::String), "Subnets",
      xml_read: {name: "Subnets", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Information about the configuration of an EC2 instance.
  class BackendServerDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The port on which the EC2 instance is listening.
    member instance_port : ::Int32, "InstancePort",
      xml_read: {name: "InstancePort", kind: :read_i32}

    # The names of the policies enabled for the EC2 instance.
    member policy_names : ::Array(::String), "PolicyNames",
      xml_read: {name: "PolicyNames", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # The specified ARN does not refer to a valid SSL certificate in AWS
  # Identity and Access Management (IAM) or AWS Certificate Manager (ACM).
  # Note that if you recently uploaded the certificate to IAM, this error
  # might indicate that the certificate is not fully available yet.
  class CertificateNotFoundException < ServiceError
    query_error
  end

  # Contains the parameters for ConfigureHealthCheck.
  class ConfigureHealthCheckRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The configuration information.
    member health_check : AWS::ElasticLoadBalancing::HealthCheck, "HealthCheck", required: true,
      query: {key: "HealthCheck", kind: :nested}

    define_shape_methods
  end

  # Contains the output of ConfigureHealthCheck.
  class ConfigureHealthCheckResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The updated health check.
    member health_check : AWS::ElasticLoadBalancing::HealthCheck, "HealthCheck",
      xml_read: {name: "HealthCheck", kind: :struct}

    define_shape_methods
  end

  # Information about the `ConnectionDraining` attribute.
  class ConnectionDraining
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Specifies whether connection draining is enabled for the load
    # balancer.
    member enabled : ::Bool, "Enabled", default: false, required: true,
      query: {key: "Enabled", kind: :scalar},
      xml_read: {name: "Enabled", kind: :read_bool}

    # The maximum time, in seconds, to keep the existing connections open
    # before deregistering the instances.
    member timeout : ::Int32, "Timeout",
      query: {key: "Timeout", kind: :scalar},
      xml_read: {name: "Timeout", kind: :read_i32}

    define_shape_methods
  end

  # Information about the `ConnectionSettings` attribute.
  class ConnectionSettings
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The time, in seconds, that the connection is allowed to be idle (no
    # data has been sent over the connection) before it is closed by the
    # load balancer.
    member idle_timeout : ::Int32, "IdleTimeout", required: true,
      query: {key: "IdleTimeout", kind: :scalar},
      xml_read: {name: "IdleTimeout", kind: :read_i32}

    define_shape_methods
  end

  # Contains the parameters for CreateLoadBalancer.
  class CreateAccessPointRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    #
    # This name must be unique within your set of load balancers for the
    # region, must have a maximum of 32 characters, must contain only
    # alphanumeric characters or hyphens, and cannot begin or end with a
    # hyphen.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The listeners.
    #
    # For more information, see [Listeners for Your Classic Load
    # Balancer](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-listener-config.html)
    # in the *Classic Load Balancers Guide*.
    member listeners : ::Array(AWS::ElasticLoadBalancing::Listener), "Listeners", required: true,
      query: {key: "Listeners", kind: :list}

    # One or more Availability Zones from the same region as the load
    # balancer.
    #
    # You must specify at least one Availability Zone.
    #
    # You can add more Availability Zones after you create the load balancer
    # using EnableAvailabilityZonesForLoadBalancer.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      query: {key: "AvailabilityZones", kind: :list}

    # The IDs of the subnets in your VPC to attach to the load balancer.
    # Specify one subnet per Availability Zone specified in
    # `AvailabilityZones`.
    member subnets : ::Array(::String), "Subnets",
      query: {key: "Subnets", kind: :list}

    # The IDs of the security groups to assign to the load balancer.
    member security_groups : ::Array(::String), "SecurityGroups",
      query: {key: "SecurityGroups", kind: :list}

    # The type of a load balancer. Valid only for load balancers in a VPC.
    #
    # By default, Elastic Load Balancing creates an Internet-facing load
    # balancer with a DNS name that resolves to public IP addresses. For
    # more information about Internet-facing and Internal load balancers,
    # see [Load Balancer
    # Scheme](https://docs.aws.amazon.com/elasticloadbalancing/latest/userguide/how-elastic-load-balancing-works.html#load-balancer-scheme)
    # in the *Elastic Load Balancing User Guide*.
    #
    # Specify `internal` to create a load balancer with a DNS name that
    # resolves to private IP addresses.
    member scheme : ::String, "Scheme",
      query: {key: "Scheme", kind: :scalar}

    # A list of tags to assign to the load balancer.
    #
    # For more information about tagging your load balancer, see [Tag Your
    # Classic Load
    # Balancer](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/add-remove-tags.html)
    # in the *Classic Load Balancers Guide*.
    member tags : ::Array(AWS::ElasticLoadBalancing::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  # Contains the output for CreateLoadBalancer.
  class CreateAccessPointResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The DNS name of the load balancer.
    member dns_name : ::String, "DNSName",
      xml_read: {name: "DNSName", kind: :read_text}

    define_shape_methods
  end

  # Contains the parameters for CreateAppCookieStickinessPolicy.
  class CreateAppCookieStickinessPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The name of the policy being created. Policy names must consist of
    # alphanumeric characters and dashes (-). This name must be unique
    # within the set of policies for this load balancer.
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    # **Required.**
    # The name of the application cookie used for stickiness.
    member cookie_name : ::String, "CookieName", required: true,
      query: {key: "CookieName", kind: :scalar}

    define_shape_methods
  end

  # Contains the output for CreateAppCookieStickinessPolicy.
  class CreateAppCookieStickinessPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Contains the parameters for CreateLBCookieStickinessPolicy.
  class CreateLBCookieStickinessPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The name of the policy being created. Policy names must consist of
    # alphanumeric characters and dashes (-). This name must be unique
    # within the set of policies for this load balancer.
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    # The time period, in seconds, after which the cookie should be
    # considered stale. If you do not specify this parameter, the default
    # value is 0, which indicates that the sticky session should last for
    # the duration of the browser session.
    member cookie_expiration_period : ::Int64, "CookieExpirationPeriod",
      query: {key: "CookieExpirationPeriod", kind: :scalar}

    define_shape_methods
  end

  # Contains the output for CreateLBCookieStickinessPolicy.
  class CreateLBCookieStickinessPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Contains the parameters for CreateLoadBalancerListeners.
  class CreateLoadBalancerListenerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The listeners.
    member listeners : ::Array(AWS::ElasticLoadBalancing::Listener), "Listeners", required: true,
      query: {key: "Listeners", kind: :list}

    define_shape_methods
  end

  # Contains the parameters for CreateLoadBalancerListener.
  class CreateLoadBalancerListenerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Contains the parameters for CreateLoadBalancerPolicy.
  class CreateLoadBalancerPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The name of the load balancer policy to be created. This name must be
    # unique within the set of policies for this load balancer.
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    # **Required.**
    # The name of the base policy type. 	 To get the list of policy types,
    # use DescribeLoadBalancerPolicyTypes.
    member policy_type_name : ::String, "PolicyTypeName", required: true,
      query: {key: "PolicyTypeName", kind: :scalar}

    # The policy attributes.
    member policy_attributes : ::Array(AWS::ElasticLoadBalancing::PolicyAttribute), "PolicyAttributes",
      query: {key: "PolicyAttributes", kind: :list}

    define_shape_methods
  end

  # Contains the output of CreateLoadBalancerPolicy.
  class CreateLoadBalancerPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Information about the `CrossZoneLoadBalancing` attribute.
  class CrossZoneLoadBalancing
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Specifies whether cross-zone load balancing is enabled for the load
    # balancer.
    member enabled : ::Bool, "Enabled", default: false, required: true,
      query: {key: "Enabled", kind: :scalar},
      xml_read: {name: "Enabled", kind: :read_bool}

    define_shape_methods
  end

  # Contains the parameters for DeleteLoadBalancer.
  class DeleteAccessPointRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    define_shape_methods
  end

  # Contains the output of DeleteLoadBalancer.
  class DeleteAccessPointResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Contains the parameters for DeleteLoadBalancerListeners.
  class DeleteLoadBalancerListenerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The client port numbers of the listeners.
    member load_balancer_ports : ::Array(::Int32), "LoadBalancerPorts", required: true,
      query: {key: "LoadBalancerPorts", kind: :list}

    define_shape_methods
  end

  # Contains the output of DeleteLoadBalancerListeners.
  class DeleteLoadBalancerListenerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Contains the parameters for DeleteLoadBalancerPolicy.
  class DeleteLoadBalancerPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    define_shape_methods
  end

  # Contains the output of DeleteLoadBalancerPolicy.
  class DeleteLoadBalancerPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # A request made by Elastic Load Balancing to another service exceeds the
  # maximum request rate permitted for your account.
  class DependencyThrottleException < ServiceError
    query_error
  end

  # Contains the parameters for DeregisterInstancesFromLoadBalancer.
  class DeregisterEndPointsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The IDs of the instances.
    member instances : ::Array(AWS::ElasticLoadBalancing::Instance), "Instances", required: true,
      query: {key: "Instances", kind: :list}

    define_shape_methods
  end

  # Contains the output of DeregisterInstancesFromLoadBalancer.
  class DeregisterEndPointsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The remaining instances registered with the load balancer.
    member instances : ::Array(AWS::ElasticLoadBalancing::Instance), "Instances",
      xml_read: {name: "Instances", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains the parameters for DescribeLoadBalancers.
  class DescribeAccessPointsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The names of the load balancers.
    member load_balancer_names : ::Array(::String), "LoadBalancerNames",
      query: {key: "LoadBalancerNames", kind: :list}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of results to return with this call (a number from
    # 1 to 400). The default is 400.
    member page_size : ::Int32, "PageSize",
      query: {key: "PageSize", kind: :scalar}

    define_shape_methods
  end

  # Contains the parameters for DescribeLoadBalancers.
  class DescribeAccessPointsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the load balancers.
    member load_balancer_descriptions : ::Array(AWS::ElasticLoadBalancing::LoadBalancerDescription), "LoadBalancerDescriptions",
      xml_read: {name: "LoadBalancerDescriptions", kind: :list, elem: :struct}

    # The marker to use when requesting the next set of results. If there
    # are no additional results, the string is empty.
    member next_marker : ::String, "NextMarker",
      xml_read: {name: "NextMarker", kind: :read_text}

    define_shape_methods
  end

  class DescribeAccountLimitsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of results to return with this call.
    member page_size : ::Int32, "PageSize",
      query: {key: "PageSize", kind: :scalar}

    define_shape_methods
  end

  class DescribeAccountLimitsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the limits.
    member limits : ::Array(AWS::ElasticLoadBalancing::Limit), "Limits",
      xml_read: {name: "Limits", kind: :list, elem: :struct}

    # The marker to use when requesting the next set of results. If there
    # are no additional results, the string is empty.
    member next_marker : ::String, "NextMarker",
      xml_read: {name: "NextMarker", kind: :read_text}

    define_shape_methods
  end

  # Contains the parameters for DescribeInstanceHealth.
  class DescribeEndPointStateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # The IDs of the instances.
    member instances : ::Array(AWS::ElasticLoadBalancing::Instance), "Instances",
      query: {key: "Instances", kind: :list}

    define_shape_methods
  end

  # Contains the output for DescribeInstanceHealth.
  class DescribeEndPointStateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the health of the instances.
    member instance_states : ::Array(AWS::ElasticLoadBalancing::InstanceState), "InstanceStates",
      xml_read: {name: "InstanceStates", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains the parameters for DescribeLoadBalancerAttributes.
  class DescribeLoadBalancerAttributesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    define_shape_methods
  end

  # Contains the output of DescribeLoadBalancerAttributes.
  class DescribeLoadBalancerAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the load balancer attributes.
    member load_balancer_attributes : AWS::ElasticLoadBalancing::LoadBalancerAttributes, "LoadBalancerAttributes",
      xml_read: {name: "LoadBalancerAttributes", kind: :struct}

    define_shape_methods
  end

  # Contains the parameters for DescribeLoadBalancerPolicies.
  class DescribeLoadBalancerPoliciesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName",
      query: {key: "LoadBalancerName", kind: :scalar}

    # The names of the policies.
    member policy_names : ::Array(::String), "PolicyNames",
      query: {key: "PolicyNames", kind: :list}

    define_shape_methods
  end

  # Contains the output of DescribeLoadBalancerPolicies.
  class DescribeLoadBalancerPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the policies.
    member policy_descriptions : ::Array(AWS::ElasticLoadBalancing::PolicyDescription), "PolicyDescriptions",
      xml_read: {name: "PolicyDescriptions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains the parameters for DescribeLoadBalancerPolicyTypes.
  class DescribeLoadBalancerPolicyTypesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The names of the policy types. If no names are specified, describes
    # all policy types defined by Elastic Load Balancing.
    member policy_type_names : ::Array(::String), "PolicyTypeNames",
      query: {key: "PolicyTypeNames", kind: :list}

    define_shape_methods
  end

  # Contains the output of DescribeLoadBalancerPolicyTypes.
  class DescribeLoadBalancerPolicyTypesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the policy types.
    member policy_type_descriptions : ::Array(AWS::ElasticLoadBalancing::PolicyTypeDescription), "PolicyTypeDescriptions",
      xml_read: {name: "PolicyTypeDescriptions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains the parameters for DescribeTags.
  class DescribeTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The names of the load balancers.
    member load_balancer_names : ::Array(::String), "LoadBalancerNames", required: true,
      query: {key: "LoadBalancerNames", kind: :list}

    define_shape_methods
  end

  # Contains the output for DescribeTags.
  class DescribeTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the tags.
    member tag_descriptions : ::Array(AWS::ElasticLoadBalancing::TagDescription), "TagDescriptions",
      xml_read: {name: "TagDescriptions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains the parameters for DetachLoadBalancerFromSubnets.
  class DetachLoadBalancerFromSubnetsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The IDs of the subnets.
    member subnets : ::Array(::String), "Subnets", required: true,
      query: {key: "Subnets", kind: :list}

    define_shape_methods
  end

  # Contains the output of DetachLoadBalancerFromSubnets.
  class DetachLoadBalancerFromSubnetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The IDs of the remaining subnets for the load balancer.
    member subnets : ::Array(::String), "Subnets",
      xml_read: {name: "Subnets", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # The specified load balancer name already exists for this account.
  class DuplicateAccessPointNameException < ServiceError
    query_error
  end

  # A listener already exists for the specified load balancer name and port,
  # but with a different instance port, protocol, or SSL certificate.
  class DuplicateListenerException < ServiceError
    query_error
  end

  # A policy with the specified name already exists for this load balancer.
  class DuplicatePolicyNameException < ServiceError
    query_error
  end

  # A tag key was specified more than once.
  class DuplicateTagKeysException < ServiceError
    query_error
  end

  # Information about a health check.
  class HealthCheck
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The instance being checked. The protocol is either TCP, HTTP, HTTPS,
    # or SSL. The range of valid ports is one (1) through 65535.
    #
    # TCP is the default, specified as a TCP: port pair, for example
    # "TCP:5000". In this case, a health check simply attempts to open a TCP
    # connection to the instance on the specified port. Failure to connect
    # within the configured timeout is considered unhealthy.
    #
    # SSL is also specified as SSL: port pair, for example, SSL:5000.
    #
    # For HTTP/HTTPS, you must include a ping path in the string. HTTP is
    # specified as a HTTP:port;/;PathToPing; grouping, for example
    # "HTTP:80/weather/us/wa/seattle". In this case, a HTTP GET request is
    # issued to the instance on the given port and path. Any answer other
    # than "200 OK" within the timeout period is considered unhealthy.
    #
    # The total length of the HTTP ping target must be 1024 16-bit Unicode
    # characters or less.
    member target : ::String, "Target", required: true,
      query: {key: "Target", kind: :scalar},
      xml_read: {name: "Target", kind: :read_text}

    # **Required.**
    # The approximate interval, in seconds, between health checks of an
    # individual instance.
    member interval : ::Int32, "Interval", required: true,
      query: {key: "Interval", kind: :scalar},
      xml_read: {name: "Interval", kind: :read_i32}

    # **Required.**
    # The amount of time, in seconds, during which no response means a
    # failed health check.
    #
    # This value must be less than the `Interval` value.
    member timeout : ::Int32, "Timeout", required: true,
      query: {key: "Timeout", kind: :scalar},
      xml_read: {name: "Timeout", kind: :read_i32}

    # **Required.**
    # The number of consecutive health check failures required before moving
    # the instance to the `Unhealthy` state.
    member unhealthy_threshold : ::Int32, "UnhealthyThreshold", required: true,
      query: {key: "UnhealthyThreshold", kind: :scalar},
      xml_read: {name: "UnhealthyThreshold", kind: :read_i32}

    # **Required.**
    # The number of consecutive health checks successes required before
    # moving the instance to the `Healthy` state.
    member healthy_threshold : ::Int32, "HealthyThreshold", required: true,
      query: {key: "HealthyThreshold", kind: :scalar},
      xml_read: {name: "HealthyThreshold", kind: :read_i32}

    define_shape_methods
  end

  # The ID of an EC2 instance.
  class Instance
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The instance ID.
    member instance_id : ::String, "InstanceId",
      query: {key: "InstanceId", kind: :scalar},
      xml_read: {name: "InstanceId", kind: :read_text}

    define_shape_methods
  end

  # Information about the state of an EC2 instance.
  class InstanceState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the instance.
    member instance_id : ::String, "InstanceId",
      xml_read: {name: "InstanceId", kind: :read_text}

    # The current state of the instance.
    #
    # Valid values: `InService` | `OutOfService` | `Unknown`
    member state : ::String, "State",
      xml_read: {name: "State", kind: :read_text}

    # Information about the cause of `OutOfService` instances. Specifically,
    # whether the cause is Elastic Load Balancing or the instance.
    #
    # Valid values: `ELB` | `Instance` | `N/A`
    member reason_code : ::String, "ReasonCode",
      xml_read: {name: "ReasonCode", kind: :read_text}

    # A description of the instance state. This string can contain one or
    # more of the following messages.
    #
    # - `N/A`
    # - `A transient error occurred. Please try again later.`
    # - `Instance has failed at least the UnhealthyThreshold number of
    #   health checks consecutively.`
    # - `Instance has not passed the configured HealthyThreshold number of
    #   health checks consecutively.`
    # - `Instance registration is still in progress.`
    # - `Instance is in the EC2 Availability Zone for which LoadBalancer is
    #   not configured to route traffic to.`
    # - `Instance is not currently registered with the LoadBalancer.`
    # - `Instance deregistration currently in progress.`
    # - `Disable Availability Zone is currently in progress.`
    # - `Instance is in pending state.`
    # - `Instance is in stopped state.`
    # - `Instance is in terminated state.`
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    define_shape_methods
  end

  # The requested configuration change is not valid.
  class InvalidConfigurationRequestException < ServiceError
    query_error
  end

  # The specified endpoint is not valid.
  class InvalidEndPointException < ServiceError
    query_error
  end

  # The specified value for the schema is not valid. You can only specify a
  # scheme for load balancers in a VPC.
  class InvalidSchemeException < ServiceError
    query_error
  end

  # One or more of the specified security groups do not exist.
  class InvalidSecurityGroupException < ServiceError
    query_error
  end

  # The specified VPC has no associated Internet gateway.
  class InvalidSubnetException < ServiceError
    query_error
  end

  # Information about a policy for duration-based session stickiness.
  class LBCookieStickinessPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the policy. This name must be unique within the set of
    # policies for this load balancer.
    member policy_name : ::String, "PolicyName",
      xml_read: {name: "PolicyName", kind: :read_text}

    # The time period, in seconds, after which the cookie should be
    # considered stale. If this parameter is not specified, the stickiness
    # session lasts for the duration of the browser session.
    member cookie_expiration_period : ::Int64, "CookieExpirationPeriod",
      xml_read: {name: "CookieExpirationPeriod", kind: :read_i64}

    define_shape_methods
  end

  # Information about an Elastic Load Balancing resource limit for your AWS
  # account.
  class Limit
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the limit. The possible values are:
    #
    # - classic-listeners
    # - classic-load-balancers
    # - classic-registered-instances
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # The maximum value of the limit.
    member max : ::String, "Max",
      xml_read: {name: "Max", kind: :read_text}

    define_shape_methods
  end

  # Information about a listener.
  #
  # For information about the protocols and the ports supported by Elastic
  # Load Balancing, see [Listeners for Your Classic Load
  # Balancer](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-listener-config.html)
  # in the *Classic Load Balancers Guide*.
  class Listener
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The load balancer transport protocol to use for routing: HTTP, HTTPS,
    # TCP, or SSL.
    member protocol : ::String, "Protocol", required: true,
      query: {key: "Protocol", kind: :scalar},
      xml_read: {name: "Protocol", kind: :read_text}

    # **Required.**
    # The port on which the load balancer is listening. On EC2-VPC, you can
    # specify any port from the range 1-65535. On EC2-Classic, you can
    # specify any port from the following list: 25, 80, 443, 465, 587,
    # 1024-65535.
    member load_balancer_port : ::Int32, "LoadBalancerPort", default: 0, required: true,
      query: {key: "LoadBalancerPort", kind: :scalar},
      xml_read: {name: "LoadBalancerPort", kind: :read_i32}

    # **Required.**
    # The port on which the instance is listening.
    member instance_port : ::Int32, "InstancePort", required: true,
      query: {key: "InstancePort", kind: :scalar},
      xml_read: {name: "InstancePort", kind: :read_i32}

    # The protocol to use for routing traffic to instances: HTTP, HTTPS,
    # TCP, or SSL.
    #
    # If the front-end protocol is TCP or SSL, the back-end protocol must be
    # TCP or SSL. If the front-end protocol is HTTP or HTTPS, the back-end
    # protocol must be HTTP or HTTPS.
    #
    # If there is another listener with the same `InstancePort` whose
    # `InstanceProtocol` is secure, (HTTPS or SSL), the listener's
    # `InstanceProtocol` must also be secure.
    #
    # If there is another listener with the same `InstancePort` whose
    # `InstanceProtocol` is HTTP or TCP, the listener's `InstanceProtocol`
    # must be HTTP or TCP.
    member instance_protocol : ::String, "InstanceProtocol",
      query: {key: "InstanceProtocol", kind: :scalar},
      xml_read: {name: "InstanceProtocol", kind: :read_text}

    # The Amazon Resource Name (ARN) of the server certificate.
    member ssl_certificate_id : ::String, "SSLCertificateId",
      query: {key: "SSLCertificateId", kind: :scalar},
      xml_read: {name: "SSLCertificateId", kind: :read_text}

    define_shape_methods
  end

  # The policies enabled for a listener.
  class ListenerDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The listener.
    member listener : AWS::ElasticLoadBalancing::Listener, "Listener",
      xml_read: {name: "Listener", kind: :struct}

    # The policies. If there are no policies enabled, the list is empty.
    member policy_names : ::Array(::String), "PolicyNames",
      xml_read: {name: "PolicyNames", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # The load balancer does not have a listener configured at the specified
  # port.
  class ListenerNotFoundException < ServiceError
    query_error
  end

  # The specified load balancer attribute does not exist.
  class LoadBalancerAttributeNotFoundException < ServiceError
    query_error
  end

  # The attributes for a load balancer.
  class LoadBalancerAttributes
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # If enabled, the load balancer routes the request traffic evenly across
    # all instances regardless of the Availability Zones.
    #
    # For more information, see [Configure Cross-Zone Load
    # Balancing](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/enable-disable-crosszone-lb.html)
    # in the *Classic Load Balancers Guide*.
    member cross_zone_load_balancing : AWS::ElasticLoadBalancing::CrossZoneLoadBalancing, "CrossZoneLoadBalancing",
      query: {key: "CrossZoneLoadBalancing", kind: :nested},
      xml_read: {name: "CrossZoneLoadBalancing", kind: :struct}

    # If enabled, the load balancer captures detailed information of all
    # requests and delivers the information to the Amazon S3 bucket that you
    # specify.
    #
    # For more information, see [Enable Access
    # Logs](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/enable-access-logs.html)
    # in the *Classic Load Balancers Guide*.
    member access_log : AWS::ElasticLoadBalancing::AccessLog, "AccessLog",
      query: {key: "AccessLog", kind: :nested},
      xml_read: {name: "AccessLog", kind: :struct}

    # If enabled, the load balancer allows existing requests to complete
    # before the load balancer shifts traffic away from a deregistered or
    # unhealthy instance.
    #
    # For more information, see [Configure Connection
    # Draining](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/config-conn-drain.html)
    # in the *Classic Load Balancers Guide*.
    member connection_draining : AWS::ElasticLoadBalancing::ConnectionDraining, "ConnectionDraining",
      query: {key: "ConnectionDraining", kind: :nested},
      xml_read: {name: "ConnectionDraining", kind: :struct}

    # If enabled, the load balancer allows the connections to remain idle
    # (no data is sent over the connection) for the specified duration.
    #
    # By default, Elastic Load Balancing maintains a 60-second idle
    # connection timeout for both front-end and back-end connections of your
    # load balancer. For more information, see [Configure Idle Connection
    # Timeout](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/config-idle-timeout.html)
    # in the *Classic Load Balancers Guide*.
    member connection_settings : AWS::ElasticLoadBalancing::ConnectionSettings, "ConnectionSettings",
      query: {key: "ConnectionSettings", kind: :nested},
      xml_read: {name: "ConnectionSettings", kind: :struct}

    # Any additional attributes.
    member additional_attributes : ::Array(AWS::ElasticLoadBalancing::AdditionalAttribute), "AdditionalAttributes",
      query: {key: "AdditionalAttributes", kind: :list},
      xml_read: {name: "AdditionalAttributes", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Information about a load balancer.
  class LoadBalancerDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName",
      xml_read: {name: "LoadBalancerName", kind: :read_text}

    # The DNS name of the load balancer.
    member dns_name : ::String, "DNSName",
      xml_read: {name: "DNSName", kind: :read_text}

    # The DNS name of the load balancer.
    #
    # For more information, see [Configure a Custom Domain
    # Name](https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/using-domain-names-with-elb.html)
    # in the *Classic Load Balancers Guide*.
    member canonical_hosted_zone_name : ::String, "CanonicalHostedZoneName",
      xml_read: {name: "CanonicalHostedZoneName", kind: :read_text}

    # The ID of the Amazon Route 53 hosted zone for the load balancer.
    member canonical_hosted_zone_name_id : ::String, "CanonicalHostedZoneNameID",
      xml_read: {name: "CanonicalHostedZoneNameID", kind: :read_text}

    # The listeners for the load balancer.
    member listener_descriptions : ::Array(AWS::ElasticLoadBalancing::ListenerDescription), "ListenerDescriptions",
      xml_read: {name: "ListenerDescriptions", kind: :list, elem: :struct}

    # The policies defined for the load balancer.
    member policies : AWS::ElasticLoadBalancing::Policies, "Policies",
      xml_read: {name: "Policies", kind: :struct}

    # Information about your EC2 instances.
    member backend_server_descriptions : ::Array(AWS::ElasticLoadBalancing::BackendServerDescription), "BackendServerDescriptions",
      xml_read: {name: "BackendServerDescriptions", kind: :list, elem: :struct}

    # The Availability Zones for the load balancer.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      xml_read: {name: "AvailabilityZones", kind: :list, elem: :read_text}

    # The IDs of the subnets for the load balancer.
    member subnets : ::Array(::String), "Subnets",
      xml_read: {name: "Subnets", kind: :list, elem: :read_text}

    # The ID of the VPC for the load balancer.
    member vpc_id : ::String, "VPCId",
      xml_read: {name: "VPCId", kind: :read_text}

    # The IDs of the instances for the load balancer.
    member instances : ::Array(AWS::ElasticLoadBalancing::Instance), "Instances",
      xml_read: {name: "Instances", kind: :list, elem: :struct}

    # Information about the health checks conducted on the load balancer.
    member health_check : AWS::ElasticLoadBalancing::HealthCheck, "HealthCheck",
      xml_read: {name: "HealthCheck", kind: :struct}

    # The security group for the load balancer, which you can use as part of
    # your inbound rules for your registered instances. To only allow
    # traffic from load balancers, add a security group rule that specifies
    # this source security group as the inbound source.
    member source_security_group : AWS::ElasticLoadBalancing::SourceSecurityGroup, "SourceSecurityGroup",
      xml_read: {name: "SourceSecurityGroup", kind: :struct}

    # The security groups for the load balancer. Valid only for load
    # balancers in a VPC.
    member security_groups : ::Array(::String), "SecurityGroups",
      xml_read: {name: "SecurityGroups", kind: :list, elem: :read_text}

    # The date and time the load balancer was created.
    member created_time : ::Time, "CreatedTime",
      xml_read: {name: "CreatedTime", kind: :read_time}

    # The type of load balancer. Valid only for load balancers in a VPC.
    #
    # If `Scheme` is `internet-facing`, the load balancer has a public DNS
    # name that resolves to a public IP address.
    #
    # If `Scheme` is `internal`, the load balancer has a public DNS name
    # that resolves to a private IP address.
    member scheme : ::String, "Scheme",
      xml_read: {name: "Scheme", kind: :read_text}

    define_shape_methods
  end

  # Contains the parameters for ModifyLoadBalancerAttributes.
  class ModifyLoadBalancerAttributesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The attributes for the load balancer.
    member load_balancer_attributes : AWS::ElasticLoadBalancing::LoadBalancerAttributes, "LoadBalancerAttributes", required: true,
      query: {key: "LoadBalancerAttributes", kind: :nested}

    define_shape_methods
  end

  # Contains the output of ModifyLoadBalancerAttributes.
  class ModifyLoadBalancerAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName",
      xml_read: {name: "LoadBalancerName", kind: :read_text}

    # Information about the load balancer attributes.
    member load_balancer_attributes : AWS::ElasticLoadBalancing::LoadBalancerAttributes, "LoadBalancerAttributes",
      xml_read: {name: "LoadBalancerAttributes", kind: :struct}

    define_shape_methods
  end

  # This operation is not allowed.
  class OperationNotPermittedException < ServiceError
    query_error
  end

  # The policies for a load balancer.
  class Policies
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The stickiness policies created using CreateAppCookieStickinessPolicy.
    member app_cookie_stickiness_policies : ::Array(AWS::ElasticLoadBalancing::AppCookieStickinessPolicy), "AppCookieStickinessPolicies",
      xml_read: {name: "AppCookieStickinessPolicies", kind: :list, elem: :struct}

    # The stickiness policies created using CreateLBCookieStickinessPolicy.
    member lb_cookie_stickiness_policies : ::Array(AWS::ElasticLoadBalancing::LBCookieStickinessPolicy), "LBCookieStickinessPolicies",
      xml_read: {name: "LBCookieStickinessPolicies", kind: :list, elem: :struct}

    # The policies other than the stickiness policies.
    member other_policies : ::Array(::String), "OtherPolicies",
      xml_read: {name: "OtherPolicies", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Information about a policy attribute.
  class PolicyAttribute
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the attribute.
    member attribute_name : ::String, "AttributeName",
      query: {key: "AttributeName", kind: :scalar}

    # The value of the attribute.
    member attribute_value : ::String, "AttributeValue",
      query: {key: "AttributeValue", kind: :scalar}

    define_shape_methods
  end

  # Information about a policy attribute.
  class PolicyAttributeDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the attribute.
    member attribute_name : ::String, "AttributeName",
      xml_read: {name: "AttributeName", kind: :read_text}

    # The value of the attribute.
    member attribute_value : ::String, "AttributeValue",
      xml_read: {name: "AttributeValue", kind: :read_text}

    define_shape_methods
  end

  # Information about a policy attribute type.
  class PolicyAttributeTypeDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the attribute.
    member attribute_name : ::String, "AttributeName",
      xml_read: {name: "AttributeName", kind: :read_text}

    # The type of the attribute. For example, `Boolean` or `Integer`.
    member attribute_type : ::String, "AttributeType",
      xml_read: {name: "AttributeType", kind: :read_text}

    # A description of the attribute.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The default value of the attribute, if applicable.
    member default_value : ::String, "DefaultValue",
      xml_read: {name: "DefaultValue", kind: :read_text}

    # The cardinality of the attribute.
    #
    # Valid values:
    #
    # - ONE(1) : Single value required
    # - ZERO_OR_ONE(0..1) : Up to one value is allowed
    # - ZERO_OR_MORE(0..*) : Optional. Multiple values are allowed
    # - ONE_OR_MORE(1..*0) : Required. Multiple values are allowed
    member cardinality : ::String, "Cardinality",
      xml_read: {name: "Cardinality", kind: :read_text}

    define_shape_methods
  end

  # Information about a policy.
  class PolicyDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the policy.
    member policy_name : ::String, "PolicyName",
      xml_read: {name: "PolicyName", kind: :read_text}

    # The name of the policy type.
    member policy_type_name : ::String, "PolicyTypeName",
      xml_read: {name: "PolicyTypeName", kind: :read_text}

    # The policy attributes.
    member policy_attribute_descriptions : ::Array(AWS::ElasticLoadBalancing::PolicyAttributeDescription), "PolicyAttributeDescriptions",
      xml_read: {name: "PolicyAttributeDescriptions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # One or more of the specified policies do not exist.
  class PolicyNotFoundException < ServiceError
    query_error
  end

  # Information about a policy type.
  class PolicyTypeDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the policy type.
    member policy_type_name : ::String, "PolicyTypeName",
      xml_read: {name: "PolicyTypeName", kind: :read_text}

    # A description of the policy type.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The description of the policy attributes associated with the policies
    # defined by Elastic Load Balancing.
    member policy_attribute_type_descriptions : ::Array(AWS::ElasticLoadBalancing::PolicyAttributeTypeDescription), "PolicyAttributeTypeDescriptions",
      xml_read: {name: "PolicyAttributeTypeDescriptions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # One or more of the specified policy types do not exist.
  class PolicyTypeNotFoundException < ServiceError
    query_error
  end

  # Contains the parameters for RegisterInstancesWithLoadBalancer.
  class RegisterEndPointsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The IDs of the instances.
    member instances : ::Array(AWS::ElasticLoadBalancing::Instance), "Instances", required: true,
      query: {key: "Instances", kind: :list}

    define_shape_methods
  end

  # Contains the output of RegisterInstancesWithLoadBalancer.
  class RegisterEndPointsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The updated list of instances for the load balancer.
    member instances : ::Array(AWS::ElasticLoadBalancing::Instance), "Instances",
      xml_read: {name: "Instances", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains the parameters for DisableAvailabilityZonesForLoadBalancer.
  class RemoveAvailabilityZonesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The Availability Zones.
    member availability_zones : ::Array(::String), "AvailabilityZones", required: true,
      query: {key: "AvailabilityZones", kind: :list}

    define_shape_methods
  end

  # Contains the output for DisableAvailabilityZonesForLoadBalancer.
  class RemoveAvailabilityZonesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The remaining Availability Zones for the load balancer.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      xml_read: {name: "AvailabilityZones", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Contains the parameters for RemoveTags.
  class RemoveTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer. You can specify a maximum of one load
    # balancer name.
    member load_balancer_names : ::Array(::String), "LoadBalancerNames", required: true,
      query: {key: "LoadBalancerNames", kind: :list}

    # **Required.**
    # The list of tag keys to remove.
    member tags : ::Array(AWS::ElasticLoadBalancing::TagKeyOnly), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  # Contains the output of RemoveTags.
  class RemoveTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Contains the parameters for SetLoadBalancerListenerSSLCertificate.
  class SetLoadBalancerListenerSSLCertificateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The port that uses the specified SSL certificate.
    member load_balancer_port : ::Int32, "LoadBalancerPort", required: true,
      query: {key: "LoadBalancerPort", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the SSL certificate.
    member ssl_certificate_id : ::String, "SSLCertificateId", required: true,
      query: {key: "SSLCertificateId", kind: :scalar}

    define_shape_methods
  end

  # Contains the output of SetLoadBalancerListenerSSLCertificate.
  class SetLoadBalancerListenerSSLCertificateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Contains the parameters for SetLoadBalancerPoliciesForBackendServer.
  class SetLoadBalancerPoliciesForBackendServerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The port number associated with the EC2 instance.
    member instance_port : ::Int32, "InstancePort", required: true,
      query: {key: "InstancePort", kind: :scalar}

    # **Required.**
    # The names of the policies. If the list is empty, then all current
    # polices are removed from the EC2 instance.
    member policy_names : ::Array(::String), "PolicyNames", required: true,
      query: {key: "PolicyNames", kind: :list}

    define_shape_methods
  end

  # Contains the output of SetLoadBalancerPoliciesForBackendServer.
  class SetLoadBalancerPoliciesForBackendServerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Contains the parameters for SetLoadBalancePoliciesOfListener.
  class SetLoadBalancerPoliciesOfListenerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName", required: true,
      query: {key: "LoadBalancerName", kind: :scalar}

    # **Required.**
    # The external port of the load balancer.
    member load_balancer_port : ::Int32, "LoadBalancerPort", required: true,
      query: {key: "LoadBalancerPort", kind: :scalar}

    # **Required.**
    # The names of the policies. This list must include all policies to be
    # enabled. If you omit a policy that is currently enabled, it is
    # disabled. If the list is empty, all current policies are disabled.
    member policy_names : ::Array(::String), "PolicyNames", required: true,
      query: {key: "PolicyNames", kind: :list}

    define_shape_methods
  end

  # Contains the output of SetLoadBalancePoliciesOfListener.
  class SetLoadBalancerPoliciesOfListenerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Information about a source security group.
  class SourceSecurityGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The owner of the security group.
    member owner_alias : ::String, "OwnerAlias",
      xml_read: {name: "OwnerAlias", kind: :read_text}

    # The name of the security group.
    member group_name : ::String, "GroupName",
      xml_read: {name: "GroupName", kind: :read_text}

    define_shape_methods
  end

  # One or more of the specified subnets do not exist.
  class SubnetNotFoundException < ServiceError
    query_error
  end

  # Information about a tag.
  class Tag
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The key of the tag.
    member key : ::String, "Key", required: true,
      query: {key: "Key", kind: :scalar},
      xml_read: {name: "Key", kind: :read_text}

    # The value of the tag.
    member value : ::String, "Value",
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  # The tags associated with a load balancer.
  class TagDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName",
      xml_read: {name: "LoadBalancerName", kind: :read_text}

    # The tags.
    member tags : ::Array(AWS::ElasticLoadBalancing::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The key of a tag.
  class TagKeyOnly
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the key.
    member key : ::String, "Key",
      query: {key: "Key", kind: :scalar}

    define_shape_methods
  end

  # The quota for the number of load balancers has been reached.
  class TooManyAccessPointsException < ServiceError
    query_error
  end

  # The quota for the number of policies for this load balancer has been
  # reached.
  class TooManyPoliciesException < ServiceError
    query_error
  end

  # The quota for the number of tags that can be assigned to a load balancer
  # has been reached.
  class TooManyTagsException < ServiceError
    query_error
  end

  # The specified protocol or signature version is not supported.
  class UnsupportedProtocolException < ServiceError
    query_error
  end
end
